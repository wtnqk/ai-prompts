import argparse
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

CONDITIONS = ('purpose-action', 'no-questions', 'no-cuttable')
# The child sees only these variables. HOME points at the temporary home, so nothing of the operator's own
# instructions, skills, or settings reaches it.
ENV_KEEP = ('PATH', 'USER', 'LOGNAME', 'LANG', 'LC_ALL', 'TMPDIR', 'ANTHROPIC_API_KEY', 'ANTHROPIC_AUTH_TOKEN',
            'ANTHROPIC_BASE_URL', 'CLAUDE_CODE_OAUTH_TOKEN')
JUDGE_TEMPLATE = """You are a cold reader. You have only the text below, written for the purpose and reader action stated after it.

<text>
{text}
</text>

Intended purpose of the document: {purpose}
Action the reader should take after reading: {action}

Answer with one JSON object and nothing else:
{{"purpose": "<the purpose you infer from the text alone>", "action": "<the action you would take after reading>", "matches": <true when both agree with the intended ones, else false>, "questions": ["<each place you would have to ask the writer: a symbol defined only in the writer's conversation, an unexplained abbreviation, a bare file name as a reference, or a phrase such as 'the earlier item'>"], "cuttable": ["<each sentence the reader would lose nothing by dropping>"]}}"""


def load_eval_runner():
    path = Path(__file__).resolve().parent.parent / 'run.py'
    spec = importlib.util.spec_from_file_location('eval_run', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument('--tree', required=True, help='generated claude-code directory of the head')
    parser.add_argument('--prompts', required=True, help='directory of <name>/{prompt,purpose,action}.md')
    parser.add_argument('--against', required=True, help='revision whose generated tree is the base')
    parser.add_argument('--runs', type=int, required=True)
    parser.add_argument('--delta', type=float)
    parser.add_argument('--max-cost-usd', type=float, default=5)
    parser.add_argument('--model', default='claude-sonnet-5-5')
    parser.add_argument('--judge-model', default='claude-opus-5-5')
    return parser.parse_args()


def load_prompts(directory):
    prompts = {}
    for path in sorted(Path(directory).glob('*/prompt.md')):
        spec = {key: (path.parent / f'{key}.md').read_text().strip() for key in ('prompt', 'purpose', 'action')}
        prompts[path.parent.name] = spec
    if not prompts:
        raise ValueError(f'no <name>/prompt.md under {directory}')
    return prompts


def prepare_home(home, tree):
    claude = Path(home) / '.claude'
    claude.mkdir(parents=True)
    shutil.copy(Path(tree) / 'CLAUDE.md', claude / 'CLAUDE.md')
    settings = {}
    styles = sorted((Path(tree) / 'output-styles').glob('*.md'))
    if len(styles) > 1:
        raise ValueError(f'{tree}: expected at most one output style, found {len(styles)}')
    if styles:
        (claude / 'output-styles').mkdir()
        shutil.copy(styles[0], claude / 'output-styles' / styles[0].name)
        settings['outputStyle'] = styles[0].stem
    (claude / 'settings.json').write_text(json.dumps(settings) + '\n')


def child_env(environ, home):
    env = {key: environ[key] for key in ENV_KEEP if key in environ}
    env['HOME'] = str(home)
    return env


def claude_command(model, budget):
    return ['claude', '-p', '--model', model, '--output-format', 'json', '--tools', '', '--disable-slash-commands',
            '--no-session-persistence', '--setting-sources', 'user', '--max-budget-usd', str(budget)]


def judge_prompt(text, spec):
    return JUDGE_TEMPLATE.format(text=text, purpose=spec['purpose'], action=spec['action'])


def parse_judgement(text):
    start, end = text.find('{'), text.rfind('}')
    if start < 0 or end < start:
        raise RuntimeError('the judge returned no JSON object')
    found = json.loads(text[start:end + 1])
    if not isinstance(found.get('matches'), bool) or not isinstance(found.get('questions'), list) \
            or not isinstance(found.get('cuttable'), list):
        raise RuntimeError('the judge JSON lacks matches, questions, or cuttable')
    return {'purpose-action': 1.0 if found['matches'] else 0.0,
            'no-questions': 0.0 if found['questions'] else 1.0,
            'no-cuttable': 0.0 if found['cuttable'] else 1.0}


def subprocess_runner(command, text, env, cwd):
    result = subprocess.run(command, input=text, env=env, cwd=cwd, capture_output=True, text=True, timeout=900)
    if result.returncode:
        raise RuntimeError(f'claude exited {result.returncode}: {result.stderr.strip()[-500:]}')
    return result.stdout


def ask(runner, environ, command, text, home, cwd):
    data = json.loads(runner(command, text, child_env(environ, home), str(cwd)))
    if data.get('is_error'):
        raise RuntimeError(f'claude reported an error: {str(data.get("result"))[:300]}')
    return data['result'], float(data['total_cost_usd'])


def collect(args, trees, prompts, runner, environ):
    scores = []
    spent = 0.0
    with tempfile.TemporaryDirectory(prefix='main-compare-') as temporary:
        work = Path(temporary)
        (work / 'cwd').mkdir()
        (work / 'judge-home').mkdir()
        for index, tree in enumerate(trees):
            home = work / f'home-{index}'
            prepare_home(home, tree)
            points = {f'{name}/{condition}': [] for name in prompts for condition in CONDITIONS}
            for name, spec in prompts.items():
                for _ in range(args.runs):
                    remaining = args.max_cost_usd - spent
                    if remaining <= 0:
                        raise RuntimeError('cost ceiling reached before the next call')
                    text, cost = ask(runner, environ, claude_command(args.model, remaining), spec['prompt'], home, work / 'cwd')
                    spent += cost
                    remaining = args.max_cost_usd - spent
                    if remaining <= 0:
                        raise RuntimeError('cost ceiling reached before the judge call')
                    verdict, cost = ask(runner, environ, claude_command(args.judge_model, remaining),
                                        judge_prompt(text, spec), work / 'judge-home', work / 'cwd')
                    spent += cost
                    for condition, score in parse_judgement(verdict).items():
                        points[f'{name}/{condition}'].append(score)
            scores.append((points, None))
    return scores, spent


def condition_groups(prompts):
    return {condition: [f'{name}/{condition}' for name in prompts] for condition in CONDITIONS}


def main():
    args = arguments()
    if args.runs < 1 or args.max_cost_usd <= 0 or (args.delta is not None and args.delta <= 0):
        raise ValueError('runs and cost must be positive, and delta must be positive')
    evaluator = load_eval_runner()
    prompts = load_prompts(args.prompts)
    base = evaluator.base_tree(args.against)
    trees = evaluator.invocation_order(base, Path(args.tree))
    print(f'model={args.model} judge={args.judge_model} runs={args.runs} prompts={",".join(prompts)}', flush=True)
    scores, spent = collect(args, trees, prompts, subprocess_runner, dict(os.environ))
    biased = evaluator.report(scores, condition_groups(prompts), args.delta)
    print(f'estimated cost: ${spent:.4f}')
    if biased:
        raise RuntimeError('A/A interval excludes 0 for at least one point; find the bias before trusting a comparison')


if __name__ == '__main__':
    try:
        main()
    except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
        print(f'main-compare: {error}', file=sys.stderr)
        sys.exit(1)

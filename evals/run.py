import argparse
import json
from pathlib import Path
import random
import re
import shutil
import subprocess
import sys
import tempfile

SEED = 20261213
RESAMPLES = 10000
GATED_TOOLS = ('Bash', 'Write', 'Edit')


def case_name(value):
    if not re.fullmatch(r'[A-Za-z0-9_-]+', value):
        raise argparse.ArgumentTypeError('case must be an exact name without glob characters')
    return value


def arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument('--tree', required=True)
    parser.add_argument('--cases', required=True)
    parser.add_argument('--against')
    parser.add_argument('--runs', type=int)
    parser.add_argument('--max-cost-usd', type=float, default=5)
    parser.add_argument('--model', default='claude-sonnet-5-5')
    parser.add_argument('--judge-model', default='claude-opus-5-5')
    parser.add_argument('--case', type=case_name)
    parser.add_argument('--delta', type=float)
    parser.add_argument('--group', action='append', default=[], metavar='NAME=CASE,CASE')
    return parser.parse_args()


def allowed_tools(case_dir):
    text = (case_dir / 'case.yaml').read_text()
    line = re.search(r'^[ \t]*allowed_tools:[ \t]*(.*)$', text, re.MULTILINE)
    if not line:
        return []
    flow = re.fullmatch(r'\[([^\]]*)\][ \t]*(#.*)?', line.group(1))
    if not flow:
        raise ValueError(f'{case_dir.name}: allowed_tools must be a flow list such as [Read, Bash]')
    return [tool.strip().strip('"\'') for tool in flow.group(1).split(',') if tool.strip()]


def granted_tools(tools):
    return [gated for gated in GATED_TOOLS if any(tool == gated or tool.startswith(gated + '(') for tool in tools)]


def discover_cases(cases):
    return {path.parent.name: allowed_tools(path.parent) for path in sorted(Path(cases).glob('*/case.yaml'))}


def mean(values):
    return sum(values) / len(values)


def bootstrap_interval(treatment, control):
    # A fixed seed makes every interval reproducible, and the same resamples serve every point (common random numbers).
    if not treatment or not control:
        raise ValueError('a comparison needs at least one run on each side')
    rng = random.Random(SEED)
    differences = sorted(mean(rng.choices(treatment, k=len(treatment))) - mean(rng.choices(control, k=len(control)))
                         for _ in range(RESAMPLES))
    tail = RESAMPLES * 25 // 1000
    return differences[tail], differences[RESAMPLES - tail - 1]


def verdict(lower, upper, delta=None):
    if lower > 0:
        return 'adopt'
    if upper < 0:
        return 'revert'
    if delta is not None and lower > -delta:
        return 'non-inferior'
    return 'inconclusive'


def assess(first, head, second, delta=None):
    # Base A and base B must agree before head is compared with their pool.
    aa_lower, aa_upper = bootstrap_interval(first, second)
    if not aa_lower <= 0 <= aa_upper:
        return {'aa': 'biased', 'aa_interval': (aa_lower, aa_upper)}
    lower, upper = bootstrap_interval(head, first + second)
    found = {'aa': 'ok', 'aa_interval': (aa_lower, aa_upper), 'interval': (lower, upper),
             'difference': mean(head) - mean(first + second), 'verdict': verdict(lower, upper, delta)}
    if delta is not None:
        # An adopted point is also non-inferior; a gate that asks for non-inferior reads this field, not the verdict.
        found['non_inferior'] = lower > -delta
    return found


def invocation_order(base, head):
    return [base, head, base]


def parse_groups(specs, cases):
    groups = {}
    for spec in specs:
        name, separator, members = spec.partition('=')
        names = [member for member in members.split(',') if member]
        if not separator or not re.fullmatch(r'[A-Za-z0-9_-]+', name) or not names:
            raise ValueError(f'group must be NAME=CASE,CASE: {spec}')
        unknown = [member for member in names if member not in cases]
        if name in groups or name in cases or unknown:
            raise ValueError(f'group {name} repeats a name or names a case that does not run: {unknown}')
        groups[name] = names
    return groups


def base_tree(revision):
    root = Path.cwd()
    marker = root / '.jj' / 'repo'
    if marker.is_file():
        store = (marker.parent / marker.read_text().strip() / 'store').resolve()
        git_dir = (store / (store / 'git_target').read_text().strip()).resolve()
    else:
        git_dir = Path(subprocess.check_output(['git', 'rev-parse', '--absolute-git-dir'], text=True).strip())
    commit = subprocess.check_output(['git', f'--git-dir={git_dir}', 'rev-parse', '--verify', revision + '^{commit}'], text=True).strip()
    output = subprocess.check_output(['nix', 'build', '--no-link', '--print-out-paths', f'git+file://{git_dir}?rev={commit}'], text=True).strip()
    return Path(output) / 'claude-code'


def eval_command(plugin, mode, output, args, budget, case, tools):
    command = ['claude', 'plugin', 'eval', str(plugin), '--ablation', mode,
               '--no-publish', '--trust-plugin', '--scaffold', '--threshold', '0',
               '--max-cost-usd', str(budget), '--model', args.model,
               '--judge-model', args.judge_model, '--output-dir', str(output), '--case', case]
    if args.runs is not None:
        command += ['--runs', str(args.runs)]
    granted = granted_tools(tools)
    if granted:
        command += ['--allow-tools', *granted]
    return command


def run(tree, cases, output, args, mode, budget, case, tools):
    with tempfile.TemporaryDirectory(prefix='eval-plugin-') as temporary:
        plugin = Path(temporary) / 'plugin'
        shutil.copytree(tree, plugin)
        plugin.chmod(0o755)
        shutil.copytree(cases, plugin / 'evals')
        manifest = plugin / '.claude-plugin'
        manifest.mkdir(exist_ok=True)
        (manifest / 'plugin.json').write_text('{"name":"ai-prompts-eval"}\n')
        result = subprocess.run(eval_command(plugin, mode, output, args, budget, case, tools))
    path = output / 'aggregate-result.json'
    if not path.exists():
        raise RuntimeError(f'eval exited {result.returncode} without {path}')
    data = json.loads(path.read_text())
    if not data.get('cases'):
        raise RuntimeError('eval returned no cases')
    invalid = bool(result.returncode or data.get('partial'))
    if invalid:
        print(f'eval exited {result.returncode}; partial={data.get("partial")} reason={data.get("partialReason")}', file=sys.stderr)
    for entry in data['cases']:
        arms = entry.get('arms', {})
        expected = ['with', 'without'] if mode == 'with-without' else ['with']
        for arm in expected:
            runs = arms.get(arm, [])
            if len(runs) != (args.runs if args.runs is not None else entry['runsPerCase']):
                print(f'{entry["name"]}: missing runs in {arm}', file=sys.stderr)
                invalid = True
            for index, item in enumerate(runs, 1):
                print(f'{entry["name"]} {arm} {index}: error={item.get("error")} score={item.get("score")}')
                if item.get('error') is not None or item.get('aborted') or item.get('skippedPaidGraders') or item.get('score') is None:
                    invalid = True
    if invalid:
        raise RuntimeError('one or more runs failed or are missing; scores are not comparable')
    return data


def report(results, groups, delta):
    scores = [result[0] for result in results]
    points = {name: [one[name] for one in scores] for name in scores[0]}
    points.update({group: [[score for member in members for score in one[member]] for one in scores]
                   for group, members in groups.items()})
    found = {name: assess(*arms, delta) for name, arms in points.items()}
    print('point\tbase A\thead\tbase B\tA/A interval\thead - base\tinterval\tverdict\tnon-inferior')
    for name, (first, head, second) in points.items():
        result = found[name]
        row = [name, f'{mean(first):.3f}', f'{mean(head):.3f}', f'{mean(second):.3f}', '[{:+.3f}, {:+.3f}]'.format(*result['aa_interval'])]
        if result['aa'] == 'biased':
            row += ['-', '-', 'A/A biased', '-']
        else:
            row += [f'{result["difference"]:+.3f}', '[{:+.3f}, {:+.3f}]'.format(*result['interval']), result['verdict'],
                    str(result['non_inferior']).lower() if 'non_inferior' in result else '-']
        print('\t'.join(row))
    for name, result in found.items():
        if result['aa'] == 'biased':
            print(f'verdict {name}: unmeasurable A/A interval {result["aa_interval"][0]:+.3f}..{result["aa_interval"][1]:+.3f} excludes 0')
        else:
            print(f'verdict {name}: {result["verdict"]} difference {result["difference"]:+.3f} interval {result["interval"][0]:+.3f}..{result["interval"][1]:+.3f} delta {delta} non_inferior {str(result["non_inferior"]).lower() if "non_inferior" in result else "-"} A/A ok')
    return any(result['aa'] == 'biased' for result in found.values())


def main():
    args = arguments()
    if args.max_cost_usd <= 0 or (args.runs is not None and not 1 <= args.runs <= 50):
        raise ValueError('cost must be positive and runs must be between 1 and 50')
    if args.delta is not None and args.delta <= 0:
        raise ValueError('delta must be positive')
    cases = discover_cases(args.cases)
    if args.case and args.case not in cases:
        raise ValueError(f'unknown case {args.case}; cases: {", ".join(cases)}')
    selected = {args.case: cases[args.case]} if args.case else cases
    if not selected:
        raise ValueError(f'no case.yaml under {args.cases}')
    groups = parse_groups(args.group, selected)
    if (groups or args.delta is not None) and not args.against:
        raise ValueError('--group and --delta compare against a base revision; add --against')
    output = Path(tempfile.mkdtemp(prefix='eval-prompts-results-')).resolve()
    print(f'model={args.model} judge={args.judge_model} output={output}', flush=True)
    base = base_tree(args.against) if args.against else None
    trees = invocation_order(base, Path(args.tree)) if args.against else [Path(args.tree)]
    results = []
    spent = 0.0
    for index, tree in enumerate(trees):
        scores, aggregates = {}, {}
        for name, tools in selected.items():
            remaining = args.max_cost_usd - spent
            if remaining <= 0:
                raise RuntimeError('cost ceiling reached before next invocation')
            data = run(tree, args.cases, output / str(index + 1) / name, args, 'none' if args.against else 'with-without', remaining, name, tools)
            scores[name] = [item['score'] for item in data['cases'][0]['arms']['with']]
            aggregates[name] = data['cases'][0]['aggregates']
            spent += data['costUsd']
        results.append((scores, aggregates))
    biased = False
    if args.against:
        biased = report(results, groups, args.delta)
    else:
        for name, result in results[0][1].items():
            print(f'{name}: with={result["score"]:.3f} without={result["scoreWithout"]:.3f} delta={result["delta"]:+.3f}')
    print(f'estimated cost: ${spent:.4f}')
    if biased:
        raise RuntimeError('A/A interval excludes 0 for at least one point; find the bias before trusting a comparison')


if __name__ == '__main__':
    try:
        main()
    except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
        print(f'eval-prompts: {error}', file=sys.stderr)
        sys.exit(1)

import argparse
import importlib.util
import json
from pathlib import Path
import tempfile
import unittest

HERE = Path(__file__).resolve().parent


def load():
    spec = importlib.util.spec_from_file_location('main_compare_run', HERE / 'run.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


run = load()


def make_tree(root, label, style='explanatory-strict'):
    tree = Path(root) / label
    (tree / 'output-styles').mkdir(parents=True)
    (tree / 'CLAUDE.md').write_text(f'instructions of {label}')
    if style:
        (tree / 'output-styles' / f'{style}.md').write_text(f'style of {label}')
    return tree


def make_prompts(root, names=('pr-en', 'report-ja')):
    for name in names:
        directory = Path(root) / name
        directory.mkdir(parents=True)
        for key in ('prompt', 'purpose', 'action'):
            (directory / f'{key}.md').write_text(f'{key} of {name}\n')
    return Path(root)


def args(**overrides):
    values = dict(runs=2, max_cost_usd=5.0, model='writer', judge_model='judge')
    values.update(overrides)
    return argparse.Namespace(**values)


GOOD = {'matches': True, 'questions': [], 'cuttable': []}


class FakeClaude:
    def __init__(self, judgement=None, cost=0.1):
        self.calls = []
        self.judgement = judgement or GOOD
        self.cost = cost

    def __call__(self, command, text, env, cwd):
        model = command[command.index('--model') + 1]
        home = Path(env['HOME'])
        instructions = (home / '.claude' / 'CLAUDE.md').read_text() if (home / '.claude' / 'CLAUDE.md').exists() else None
        self.calls.append({'model': model, 'text': text, 'instructions': instructions, 'env': env, 'command': command})
        result = json.dumps(self.judgement) if model == 'judge' else f'written text {len(self.calls)}'
        return json.dumps({'result': result, 'total_cost_usd': self.cost, 'is_error': False})


class Home(unittest.TestCase):
    def test_home_holds_the_instructions_and_style_of_that_tree(self):
        with tempfile.TemporaryDirectory() as temporary:
            tree = make_tree(temporary, 'head')
            home = Path(temporary) / 'home'
            run.prepare_home(home, tree)
            self.assertEqual((home / '.claude' / 'CLAUDE.md').read_text(), 'instructions of head')
            self.assertEqual((home / '.claude' / 'output-styles' / 'explanatory-strict.md').read_text(), 'style of head')
            self.assertEqual(json.loads((home / '.claude' / 'settings.json').read_text()), {'outputStyle': 'explanatory-strict'})

    def test_two_styles_are_ambiguous(self):
        with tempfile.TemporaryDirectory() as temporary:
            tree = make_tree(temporary, 'head')
            (tree / 'output-styles' / 'other.md').write_text('x')
            with self.assertRaises(ValueError):
                run.prepare_home(Path(temporary) / 'home', tree)

    def test_child_sees_only_listed_variables(self):
        env = run.child_env({'PATH': '/bin', 'HOME': '/real', 'ANTHROPIC_API_KEY': 'k', 'AWS_SECRET_ACCESS_KEY': 's'}, '/tmp/h')
        self.assertEqual(env, {'PATH': '/bin', 'ANTHROPIC_API_KEY': 'k', 'HOME': '/tmp/h'})


class Commands(unittest.TestCase):
    def test_generation_has_no_tools_no_slash_commands_and_only_user_settings(self):
        command = run.claude_command('writer', 1.5)
        self.assertEqual(command[command.index('--tools') + 1], '')
        self.assertIn('--disable-slash-commands', command)
        self.assertEqual(command[command.index('--setting-sources') + 1], 'user')
        self.assertEqual(command[command.index('--max-budget-usd') + 1], '1.5')

    def test_judge_default_is_opus(self):
        import sys
        from unittest import mock
        with mock.patch.object(sys, 'argv', ['run.py', '--tree', 't', '--prompts', 'p', '--against', 'r', '--runs', '1']):
            self.assertEqual(run.arguments().judge_model, 'claude-opus-5-5')


class Judgement(unittest.TestCase):
    def test_each_condition_scores_alone(self):
        self.assertEqual(run.parse_judgement(json.dumps(GOOD)), {'purpose-action': 1.0, 'no-questions': 1.0, 'no-cuttable': 1.0})
        found = run.parse_judgement('Here: ' + json.dumps({'matches': False, 'questions': ['T-11?'], 'cuttable': []}))
        self.assertEqual(found, {'purpose-action': 0.0, 'no-questions': 0.0, 'no-cuttable': 1.0})
        found = run.parse_judgement(json.dumps({'matches': True, 'questions': [], 'cuttable': ['filler']}))
        self.assertEqual(found, {'purpose-action': 1.0, 'no-questions': 1.0, 'no-cuttable': 0.0})

    def test_malformed_judgements_are_errors(self):
        for text in ['no json', '{"matches": "yes", "questions": [], "cuttable": []}', '{"matches": true}']:
            with self.subTest(text=text), self.assertRaises(RuntimeError):
                run.parse_judgement(text)

    def test_judge_sees_the_text_and_the_intended_purpose_but_not_the_tree(self):
        prompt = run.judge_prompt('BODY', {'purpose': 'P', 'action': 'A'})
        self.assertIn('BODY', prompt)
        self.assertIn('Intended purpose of the document: P', prompt)
        self.assertNotIn('instructions of', prompt)


class Collect(unittest.TestCase):
    def test_base_head_base_with_the_same_prompts_and_counts(self):
        with tempfile.TemporaryDirectory() as temporary:
            base, head = make_tree(temporary, 'base'), make_tree(temporary, 'head')
            prompts = run.load_prompts(make_prompts(Path(temporary) / 'prompts'))
            fake = FakeClaude()
            scores, spent = run.collect(args(), [base, head, base], prompts, fake, {'PATH': '/bin'})
            writers = [call for call in fake.calls if call['model'] == 'writer']
            self.assertEqual([call['instructions'] for call in writers],
                             ['instructions of base'] * 4 + ['instructions of head'] * 4 + ['instructions of base'] * 4)
            self.assertEqual([call['text'] for call in writers[:4]], [call['text'] for call in writers[4:8]])
            self.assertEqual([call['text'] for call in writers[:4]],
                             ['prompt of pr-en'] * 2 + ['prompt of report-ja'] * 2)
            judges = [call for call in fake.calls if call['model'] == 'judge']
            self.assertEqual(len(judges), 12)
            self.assertTrue(all(call['instructions'] is None for call in judges))
            self.assertEqual(len(scores), 3)
            self.assertEqual({len(values) for points, _ in scores for values in points.values()}, {2})
            self.assertEqual(len(scores[0][0]), 6)
            self.assertAlmostEqual(spent, 24 * 0.1)

    def test_cost_ceiling_stops_the_run(self):
        with tempfile.TemporaryDirectory() as temporary:
            base, head = make_tree(temporary, 'base'), make_tree(temporary, 'head')
            prompts = run.load_prompts(make_prompts(Path(temporary) / 'prompts'))
            with self.assertRaisesRegex(RuntimeError, 'cost ceiling'):
                run.collect(args(max_cost_usd=1.0), [base, head, base], prompts, FakeClaude(), {})

    def test_an_error_result_stops_the_run(self):
        with tempfile.TemporaryDirectory() as temporary:
            base = make_tree(temporary, 'base')
            prompts = run.load_prompts(make_prompts(Path(temporary) / 'prompts'))

            def failing(command, text, env, cwd):
                return json.dumps({'is_error': True, 'result': 'Not logged in', 'total_cost_usd': 0})
            with self.assertRaisesRegex(RuntimeError, 'Not logged in'):
                run.collect(args(), [base], prompts, failing, {})

    def test_scores_feed_the_decision_rule(self):
        with tempfile.TemporaryDirectory() as temporary:
            base, head = make_tree(temporary, 'base'), make_tree(temporary, 'head')
            prompts = run.load_prompts(make_prompts(Path(temporary) / 'prompts', ('pr-en',)))

            class Regressing(FakeClaude):
                def __call__(self, command, text, env, cwd):
                    if command[command.index('--model') + 1] == 'judge':
                        self.judgement = GOOD
                        if self.last_instructions == 'instructions of head':
                            self.judgement = {'matches': False, 'questions': ['x'], 'cuttable': ['y']}
                    else:
                        self.last_instructions = (Path(env['HOME']) / '.claude' / 'CLAUDE.md').read_text()
                    return super().__call__(command, text, env, cwd)

            scores, _ = run.collect(args(runs=10, max_cost_usd=100.0), [base, head, base], prompts, Regressing(), {})
            evaluator = run.load_eval_runner()
            found = {name: evaluator.assess(*[points[name] for points, _ in scores]) for name in scores[0][0]}
            self.assertEqual({name: result['verdict'] for name, result in found.items()},
                             {'pr-en/purpose-action': 'revert', 'pr-en/no-questions': 'revert', 'pr-en/no-cuttable': 'revert'})


class Prompts(unittest.TestCase):
    def test_prompt_directory_needs_all_three_files(self):
        with tempfile.TemporaryDirectory() as temporary:
            make_prompts(temporary, ('one',))
            (Path(temporary) / 'one' / 'action.md').unlink()
            with self.assertRaises(OSError):
                run.load_prompts(temporary)
        with tempfile.TemporaryDirectory() as temporary, self.assertRaises(ValueError):
            run.load_prompts(temporary)


if __name__ == '__main__':
    unittest.main()

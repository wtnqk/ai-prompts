import argparse
import importlib.util
from pathlib import Path
import sys
import tempfile
import types
import unittest
from unittest import mock

HERE = Path(__file__).resolve().parent
SOURCE = (HERE / 'run.py').read_text()


def load(source=SOURCE):
    module = types.ModuleType('run_under_test')
    exec(compile(source, str(HERE / 'run.py'), 'exec'), module.__dict__)
    module.RESAMPLES = 2000
    return module


def check_decisions(run):
    ones, zeros = [1.0] * 10, [0.0] * 10
    mixed, mirrored = [0.0, 1.0] * 10, [1.0, 0.0] * 10

    clearly_positive = run.assess(zeros, ones, zeros)
    assert clearly_positive['aa'] == 'ok' and clearly_positive['verdict'] == 'adopt', clearly_positive
    clearly_negative = run.assess(ones, zeros, ones)
    assert clearly_negative['aa'] == 'ok' and clearly_negative['verdict'] == 'revert', clearly_negative

    no_difference = run.assess(mixed, mixed, mirrored)
    assert no_difference['verdict'] == 'inconclusive', no_difference
    tolerated = run.assess(mixed, mixed, mirrored, delta=0.5)
    assert tolerated['verdict'] == 'non-inferior', tolerated
    too_strict = run.assess(mixed, mixed, mirrored, delta=0.05)
    assert too_strict['verdict'] == 'inconclusive', too_strict

    assert 'non_inferior' not in clearly_positive and 'non_inferior' not in no_difference
    adopted = run.assess(zeros, ones, zeros, delta=0.2)
    assert adopted['verdict'] == 'adopt' and adopted['non_inferior'] is True, adopted
    reverted = run.assess(ones, zeros, ones, delta=0.2)
    assert reverted['verdict'] == 'revert' and reverted['non_inferior'] is False, reverted
    assert tolerated['non_inferior'] is True and too_strict['non_inferior'] is False
    assert run.assess(mixed, mixed, mirrored, delta=0.0001)['non_inferior'] is False
    at_bound = run.assess(ones, zeros, ones, delta=1.0)
    assert at_bound['non_inferior'] is False, at_bound

    biased = run.assess(ones, ones, zeros)
    assert biased['aa'] == 'biased' and 'verdict' not in biased, biased
    identical = run.assess(ones, ones, ones)
    assert identical['aa'] == 'ok' and identical['verdict'] == 'inconclusive', identical
    constant_pair = run.assess(zeros, zeros, zeros, delta=0.1)
    assert constant_pair['aa'] == 'ok' and constant_pair['verdict'] == 'non-inferior', constant_pair

    assert run.verdict(0.0, 0.2) == 'inconclusive'
    assert run.verdict(0.001, 0.2) == 'adopt'
    assert run.verdict(-0.2, 0.0) == 'inconclusive'
    assert run.verdict(-0.2, -0.001) == 'revert'
    assert run.verdict(-0.1, 0.1, 0.1) == 'inconclusive'
    assert run.verdict(-0.099, 0.1, 0.1) == 'non-inferior'
    assert run.verdict(-0.099, 0.1) == 'inconclusive'


MUTANTS = [
    ('if lower > 0:', 'if lower >= 0:'),
    ('if upper < 0:', 'if upper <= 0:'),
    ('delta is not None and lower > -delta', 'delta is not None and lower >= -delta'),
    ('delta is not None and lower', 'delta is None and lower'),
    ("found['non_inferior'] = lower > -delta", "found['non_inferior'] = lower >= -delta"),
    ("found['non_inferior'] = lower > -delta", "found['non_inferior'] = upper > -delta"),
    ('    if delta is not None:\n        # An adopted', '    if delta is None:\n        # An adopted'),
    ('if not aa_lower <= 0 <= aa_upper:', 'if not aa_lower < 0 <= aa_upper:'),
    ('if not aa_lower <= 0 <= aa_upper:', 'if not aa_lower <= 0 < aa_upper:'),
]


class Decisions(unittest.TestCase):
    def test_decision_rule(self):
        check_decisions(load())

    def test_every_comparison_mutant_fails_the_decision_checks(self):
        for old, new in MUTANTS:
            with self.subTest(mutant=new):
                self.assertEqual(SOURCE.count(old), 1, f'{old!r} must occur once in run.py')
                with self.assertRaises(Exception):
                    check_decisions(load(SOURCE.replace(old, new)))

    def test_interval_is_reproducible(self):
        run = load()
        first = run.bootstrap_interval([0.0, 1.0, 1.0, 0.0, 1.0], [1.0, 1.0, 0.0, 0.0])
        self.assertEqual(first, run.bootstrap_interval([0.0, 1.0, 1.0, 0.0, 1.0], [1.0, 1.0, 0.0, 0.0]))
        self.assertLess(first[0], first[1])

    def test_empty_side_is_rejected(self):
        with self.assertRaises(ValueError):
            load().bootstrap_interval([], [1.0])

    def test_runs_go_base_head_base(self):
        self.assertEqual(load().invocation_order('base', 'head'), ['base', 'head', 'base'])

    def test_judge_model_defaults_to_opus(self):
        run = load()
        with mock.patch.object(sys, 'argv', ['run.py', '--tree', 't', '--cases', 'c']):
            self.assertEqual(run.arguments().judge_model, 'claude-opus-5-5')
            self.assertEqual(run.arguments().model, 'claude-sonnet-5-5')


class Groups(unittest.TestCase):
    def test_group_names_cases(self):
        run = load()
        cases = {'a': [], 'b': [], 'c': []}
        self.assertEqual(run.parse_groups(['H5=a,b'], cases), {'H5': ['a', 'b']})

    def test_bad_groups_are_rejected(self):
        run = load()
        cases = {'a': [], 'b': []}
        for spec in ['H5', 'H5=', 'H5=z', 'a=b']:
            with self.subTest(spec=spec), self.assertRaises(ValueError):
                run.parse_groups([spec], cases)
        with self.assertRaises(ValueError):
            run.parse_groups(['H5=a', 'H5=b'], cases)


class Tools(unittest.TestCase):
    ARGS = argparse.Namespace(runs=None, model='m', judge_model='j')

    def command(self, run, case, tools):
        return run.eval_command(Path('/plugin'), 'none', Path('/out'), self.ARGS, 1, case, tools)

    def test_bash_only_for_bash_cases(self):
        run = load()
        cases = run.discover_cases(HERE)
        self.assertIn('control', cases)
        self.assertTrue(any('Bash' in tools for tools in cases.values()))
        for name, tools in cases.items():
            with self.subTest(case=name):
                command = self.command(run, name, tools)
                self.assertEqual('Bash' in command, 'Bash' in tools)
                self.assertEqual(command[command.index('--case') + 1], name)
        self.assertNotIn('--allow-tools', self.command(run, 'control', cases['control']))

    def test_write_without_bash_grants_no_bash(self):
        run = load()
        command = self.command(run, 'edit-only', ['Read', 'Write'])
        self.assertEqual(command[command.index('--allow-tools') + 1:], ['Write'])

    def test_bash_with_a_pattern_counts_as_bash(self):
        self.assertEqual(load().granted_tools(['Read', 'Bash(git:*)']), ['Bash'])

    def test_allowed_tools_must_be_a_flow_list(self):
        run = load()
        with tempfile.TemporaryDirectory() as temporary:
            case = Path(temporary)
            (case / 'case.yaml').write_text('execution:\n  allowed_tools:\n    - Bash\n')
            with self.assertRaises(ValueError):
                run.allowed_tools(case)
            (case / 'case.yaml').write_text('execution:\n  allowed_tools: ["Read", Bash]  # tools\n')
            self.assertEqual(run.allowed_tools(case), ['Read', 'Bash'])
            (case / 'case.yaml').write_text('name: none\n')
            self.assertEqual(run.allowed_tools(case), [])


if __name__ == '__main__':
    unittest.main()

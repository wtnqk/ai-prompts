import os
from pathlib import Path
import subprocess
import tempfile
import unittest

SCRIPT = Path(__file__).resolve().parent / 'eval-prompts-env.sh'
FAKE_NIX = """#!/bin/sh
echo "nix $*"
if [ "${CLAUDE_CODE_OAUTH_TOKEN+set}" = set ]; then echo "token variable is set"; else echo "token variable is unset"; fi
"""
DUMMY = 'dummy-value-for-test'


class Wrapper(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        root = Path(self.temporary.name)
        self.config = root / 'config'
        (self.config / 'ai-prompts').mkdir(parents=True)
        bin_dir = root / 'bin'
        bin_dir.mkdir()
        (bin_dir / 'nix').write_text(FAKE_NIX)
        (bin_dir / 'nix').chmod(0o755)
        self.env = {'PATH': f'{bin_dir}:{os.environ["PATH"]}', 'XDG_CONFIG_HOME': str(self.config), 'HOME': str(root / 'home')}

    def write_settings(self, mode, text='CLAUDE_CODE_OAUTH_TOKEN=\n'):
        path = self.config / 'ai-prompts' / 'eval.env'
        path.write_text(text)
        path.chmod(mode)

    def run_wrapper(self, *arguments):
        return subprocess.run(['sh', str(SCRIPT), *arguments], env=self.env, capture_output=True, text=True)

    def test_missing_file_names_the_file_and_fails(self):
        result = self.run_wrapper()
        self.assertEqual(result.returncode, 1)
        self.assertIn('eval.env is missing', result.stderr)
        self.assertNotIn('nix', result.stdout)

    def test_loose_mode_fails_without_running_nix(self):
        for mode in (0o644, 0o660, 0o666, 0o700):
            with self.subTest(mode=oct(mode)):
                self.write_settings(mode, f'CLAUDE_CODE_OAUTH_TOKEN={DUMMY}\n')
                result = self.run_wrapper()
                self.assertEqual(result.returncode, 1)
                self.assertIn('mode 600', result.stderr)
                self.assertEqual(result.stdout, '')
                self.assertNotIn(DUMMY, result.stdout + result.stderr)

    def test_mode_600_loads_variables_for_the_child_only(self):
        self.write_settings(0o600, f'CLAUDE_CODE_OAUTH_TOKEN={DUMMY}\n')
        result = self.run_wrapper('--runs', '1')
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn('nix run path:.#eval-prompts -- --runs 1', result.stdout)
        self.assertIn('token variable is set', result.stdout)
        self.assertNotIn(DUMMY, result.stdout + result.stderr)
        self.assertNotIn('CLAUDE_CODE_OAUTH_TOKEN', os.environ)

    def test_empty_value_loads_and_prints_nothing_of_it(self):
        self.write_settings(0o600)
        result = self.run_wrapper()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn('token variable is set', result.stdout)
        self.assertEqual(result.stderr, '')

    def test_unreadable_content_fails_without_quoting_it(self):
        self.write_settings(0o600, f'{DUMMY} (\n')
        result = self.run_wrapper()
        self.assertEqual(result.returncode, 1)
        self.assertNotIn(DUMMY, result.stdout + result.stderr)

    def test_run_executes_the_command_with_the_variables(self):
        self.write_settings(0o600, f'CLAUDE_CODE_OAUTH_TOKEN={DUMMY}\n')
        result = self.run_wrapper('--run', 'nix', 'probe', 'x')
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn('nix probe x', result.stdout)
        self.assertNotIn('eval-prompts', result.stdout)
        self.assertIn('token variable is set', result.stdout)
        self.assertNotIn(DUMMY, result.stdout + result.stderr)
        self.assertNotIn('CLAUDE_CODE_OAUTH_TOKEN', os.environ)

    def test_run_checks_the_file_before_the_command(self):
        result = self.run_wrapper('--run', 'nix')
        self.assertEqual(result.returncode, 1)
        self.assertIn('eval.env is missing', result.stderr)
        self.assertEqual(result.stdout, '')

    def test_run_without_a_command_fails(self):
        self.write_settings(0o600)
        result = self.run_wrapper('--run')
        self.assertEqual(result.returncode, 1)
        self.assertIn('--run needs a command', result.stderr)


if __name__ == '__main__':
    unittest.main()

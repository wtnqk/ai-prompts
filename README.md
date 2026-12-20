# ai-prompts

[prompt-generator](https://github.com/nerima-lisp/prompt-generator) sources for the instructions, skills, commands, agents, and output style of Claude Code, Codex, pi, dsh, and Antigravity. See the [source format](https://nerima-lisp.github.io/prompt-generator/guide/source-format/). CI publishes generated Markdown to the `generated` branch, which [nixos-configuration](https://github.com/takeokunn/nixos-configuration) reads as the `ai-prompts` flake input.

The five commands are generated as skills for Codex, pi, dsh, and Antigravity. Commands that Claude Code prevents the model from invoking automatically use `agents/openai.yaml` for Codex and `disable-model-invocation` for pi, dsh, and Antigravity to enforce the same policy. Each `AGENTS.md` combines `src/instructions/main.lisp`, target instruction sources in path order, and the output style. `src/instructions/runtime-all.lisp` holds instructions shared by Codex, pi, dsh, and Antigravity.

## Changing a prompt

Edit `src/`, run `nix flake check path:.`, and push to `main`. Without `path:`, Nix sees only files Git tracks
and skips a new source until Git tracks it. `nix build path:.` writes the generated tree to `result/`.

For a claimed behavior change, run `nix run path:.#eval-prompts -- --against <previous-revision>` and record
the per-case results in the commit body. The static checks do not establish behavior. The eval covers skills,
not `CLAUDE.md` or the output style. It uses Claude credentials and incurs charges; `--max-cost-usd` defaults
to 5 for the entire `eval-prompts` invocation, including both base runs and the head run with `--against`.
A running case can exceed the ceiling. Use `--runs` to override the five runs per case,
and `--model` and `--judge-model` (default `claude-opus-5-5`, not the writer's model) to choose models. The output
directory is printed and stays outside the repo.

To pass the credential without typing it in a command, create `${XDG_CONFIG_HOME:-$HOME/.config}/ai-prompts/eval.env`
with mode 600 and one line that sets `CLAUDE_CODE_OAUTH_TOKEN`. Then run `evals/eval-prompts-env.sh` with the same
arguments as `nix run path:.#eval-prompts --`. It reads the file with `set -a`, hands the variables to that command
only, and prints neither the values nor the file's contents. It exits 1 when the file is missing, when its mode
is looser than 600, or when the file is not `KEY=value` lines. `evals/eval-prompts-env.sh --run COMMAND...` loads the
same file and runs COMMAND instead, for a paid command other than `eval-prompts`.

With `--against`, the eval runs base, head, base and reports fixed-seed 95% bootstrap intervals of head minus pooled base for each case and `--group NAME=CASE,CASE`. It reports `adopt` when the lower bound exceeds 0, `revert` when the upper bound is below 0, and `non-inferior` when `--delta` is set and the lower bound exceeds `-delta`; otherwise the result is `inconclusive`. The `non-inferior` field is also true for an `adopt` result when its bound exceeds `-delta`. If the base A minus base B interval excludes 0, the eval reports `unmeasurable` and exits 1. Bash, Write, and Edit are granted only when a case lists them in `allowed_tools`.

The diagnose, speedup, and regression cases use Bash and do not run on the maintainer's machine now: the eval's Bash
sandbox rejects a symbolic link in the GnuPG credential store. Their `max_turns` and `timeout_seconds` limits are
uncalibrated. The control case lists no Bash and gets none; select it with `--case control`.

Run the eval by hand; no CI workflow runs it. Paid runs total at most $10 across all invocations: with the default
`--max-cost-usd` 5, that is one `--against` run and one with/without run. When a run looks likely to pass the
ceiling, stop it and report; raising the ceiling needs the operator's approval again. `run.py` exits 1 when any run
has an `error`, is aborted, has no score, or is missing, and prints `<case> <arm> <n>: error=<error>` for each run,
so read the errors before comparing scores.

Prompt generation enforces the rules in `src/project.lisp` and the byte and line limits in `src/instructions/main.lisp`. Use `(ref :skill "testing" "Choosing the method")` to make section renames fail the build. The [mutant checks](https://nerima-lisp.github.io/prompt-generator/reference/cli/#mutants) fail if a seeded defect survives or has nowhere to go. `nix flake check` runs unit tests for `main-compare`, not a paid comparison.

The paid `main-compare` runner measures `CLAUDE.md` and the output style in base, head, base order. It accepts `--against <revision>`, `--prompts <dir of name/{prompt,purpose,action}.md>`, `--runs`, and `--max-cost-usd`. It runs `claude -p` in a temporary home containing only the generated instructions and output style. An uninstructed judge assesses three cold-read conditions; the runner uses the same decision rule as `eval-prompts`.

The flake sandbox has no network, so CI checks `claude-code/` URLs with `nix run .#check-links`. Link failures do not block publishing. nixos-configuration checks trusted GitHub owners and installed skills against each target’s copy.

## Deploying a change

CI publishes `generated` after the main checks pass. The daily nixos-configuration `update` workflow (02:00 JST) commits updated inputs only if its `nix flake check` passes. Machines receive changes at the next switch.

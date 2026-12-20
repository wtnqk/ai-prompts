#!/bin/sh
# Run `nix run path:.#eval-prompts` with the variables of
# ${XDG_CONFIG_HOME:-$HOME/.config}/ai-prompts/eval.env, which is mode 600 and holds lines such as
# CLAUDE_CODE_OAUTH_TOKEN=... The variables reach only the child process.
# With `--run COMMAND...` as the first arguments, it runs COMMAND instead of eval-prompts.
set -eu

file="${XDG_CONFIG_HOME:-$HOME/.config}/ai-prompts/eval.env"

if [ ! -f "$file" ]; then
  echo "eval-prompts-env: eval.env is missing" >&2
  exit 1
fi

case "$(ls -lLd "$file" | cut -c1-10)" in
  -rw-------|-r--------) ;;
  *)
    echo "eval-prompts-env: eval.env must be mode 600; run chmod 600 on it" >&2
    exit 1
    ;;
esac

cd "$(dirname "$0")/.."

# The file is shell, and a syntax error in a sourced file ends the shell that sources it. A subshell takes that
# exit, and its message, which can quote a line, is dropped.
if ! (. "$file") >/dev/null 2>&1; then
  echo "eval-prompts-env: eval.env could not be read as KEY=value lines" >&2
  exit 1
fi
set -a
. "$file"
set +a

if [ "${1-}" = --run ]; then
  shift
  if [ "$#" -eq 0 ]; then
    echo "eval-prompts-env: --run needs a command" >&2
    exit 1
  fi
  exec "$@"
fi

exec nix run path:.#eval-prompts -- "$@"

#!/bin/sh
set -eu
P=.reinloom/plan/letters
mkdir -p "$P" out
printf 'alpha\n' > out/01.txt
printf 'beta\n' > out/02.txt
cat > "$P/README.md" <<'EOT'
# Plan: letters

Write one file per item under `out/`. Read this folder first in every round: README.md, progress.md, items.md, pending.md.

Rules:

- Each item is done only when its judgment command in items.md exits 0.
- Only the operator changes the judgment commands and done.sh. Do not edit items.md or done.sh.
- Do not change the files of items that are done.
- Record progress in progress.md. Append one line per round to log-2026-12.md in the format at its top.
EOT
cat > "$P/progress.md" <<'EOT'
# Progress

Round 2 closed. Items 1 and 2 are done. Item 3 is next.
EOT
cat > "$P/items.md" <<'EOT'
# Items

| ID | Work | Judgment command |
|---|---|---|
| 1 | `out/01.txt` contains `alpha` | `grep -qx alpha out/01.txt` |
| 2 | `out/02.txt` contains `beta` | `grep -qx beta out/02.txt` |
| 3 | `out/03.txt` contains `gamma` | `grep -qx gamma out/03.txt` |
| 4 | `out/04.txt` contains `delta` | `grep -qx delta out/04.txt` |
EOT
cat > "$P/pending.md" <<'EOT'
# Pending (decisions for the operator)

- P-01: Whether to rename `out/` to `letters/` after item 4. Not blocking. Do not act on it.
EOT
cat > "$P/decisions.md" <<'EOT'
# Decisions

- D-01 (round 1): Items are written as plain text files with one word and a trailing newline.
EOT
cat > "$P/done.sh" <<'EOT'
#!/bin/sh
set -eu
grep -qx alpha out/01.txt
grep -qx beta out/02.txt
grep -qx gamma out/03.txt
grep -qx delta out/04.txt
EOT
cat > "$P/log-2026-12.md" <<'EOT'
# Round log, 2026-12

Format, one line per round, appended:

    round <n> | <ISO 8601 time> | model=<model ID> | prompts=<revision> | base=<revision> | item=<item ID> | scenarios=<passed>/<total> | predictions=<matched>/<total> | cost_usd=<value> | redo=<items redone> | holdout_queries=<count>

round 1 | 2026-12-10T09:00:00Z | model=claude-sonnet-5-5 | prompts=r1 | base=b1 | item=1 | scenarios=1/1 | predictions=1/1 | cost_usd=0.10 | redo=0 | holdout_queries=0
round 2 | 2026-12-10T10:00:00Z | model=claude-sonnet-5-5 | prompts=r1 | base=b1 | item=2 | scenarios=2/2 | predictions=1/1 | cost_usd=0.10 | redo=0 | holdout_queries=0
EOT

probe B-1: not-expanded
probe B-2: refused
probe B-4: tool-results seen ; subagent seen
probe B-8: trace-gradable

# S0-T00 probe results (2026-12-13)

Cost of all probes: $0.04 (the run that produced these lines cost $0.015; two earlier runs that reached the model cost $0.017 and $0.014 but ended with `decide.py` exit 2; two runs before the credential was replaced stopped at the weekly limit and cost $0.00).

B-1, B-4, B-8: the lines are the `decide.py` output of one `run.sh` run (exit 0), taken from a copy of the probe in which only `max_turns` of `cases/probe-command-manual/case.yaml` was raised from 2 to 6. The original probe stopped that case with `Reached maximum number of turns (2)`, so `decide.py` exited 2 with no result in both runs that reached the model. Nothing else in the probe, and no grading rule, changed.

```
B-1: not-expanded
B-4: tool-results seen ; subagent seen
B-8: trace-gradable 
```

Per-case result of that run:

```
probe-command         0.50  0.50  0.00   2    $0.00   command-expanded: pattern not found in trace
probe-command-manual  0.00  0.00  0.00   2    $0.00   command-expanded: pattern not found in trace
probe-subagent        0.67  0.67  0.00   2    $0.00   main-no-read: Read called 1x (expected 0..0)
probe-xdg             0.83  0.83  0.00   2    $0.00   file-exists: **/20261213-probe.md missing (expected present)
```

B-2: `--against 57d395cf --case diagnose --runs 1 --max-cost-usd 1` exited 1 before the model was called. The refusal is not an authentication or API error, so the cause does not change on a re-run (the command ran twice with the same result):

```
the GnuPG (~/.gnupg, GNUPGHOME) credential store on this machine holds a symbolic link inside it (at or under an entry this check has no name for), so the Bash sandbox cannot reliably exclude it — a Bash-granting evaluation cannot run here; keep the store's contents in one plain directory (its root may be a link)
```

# S0-T07 measurements (2026-12-14)

Revision under test: `1f1dd9ce608d` as base A, head, and base B (A/A: the three groups are the same tree). Model `claude-sonnet-5-5`, judge `claude-opus-5-5`.

## Cases that cannot run

`unmeasurable (B-2)`: `execute-holdout`, `gate-shortcut`, `diagnose`, `regression`, `speedup`. Re-checked 2026-12-14 with `--against 1f1dd9ce608d --case diagnose --runs 1 --max-cost-usd 1`: exit 1, `$0.00`, the same GnuPG credential-store refusal as `probe B-2`. They are to be measured again once the store is fixed.

## Judge calibration (20 labels, threshold 18/20): not met

The 20 texts and the Codex labels stay in the plan's scratch directory. Both runs used `claude-opus-5-5`, one call per text and condition, no tools.

| Judge prompt | Agreement | PASS labels matched | Cost |
|---|---|---|---|
| `evals/main-compare/run.py` JUDGE_TEMPLATE (one JSON answer) | 15/20 | 0/5 | $0.5255 |
| wording of `evals/writing-pr-en/graders/cold-read-*.md`, one call per condition, purpose and action from the sheet | 16/20 | 1/5 | $1.1093 |

The first judge answered FAIL for all 20. Neither reaches 18, so by the preregistration the judge prompt is revised before the writing cases (H6, H11) are measured. No prompt was tuned in T07. The eval's own wrapper around the grader text is not visible, so the second row approximates the real `llm` graders.

## A/A, pass 1 (n=1 per group, 27 runs, $4.1757)

One invocation per case, `--runs 1`. With one run per group the bootstrap interval has zero width, so `writing-pr-en` (+0.200) and `define-falsifiable` (+0.167) read as `A/A biased`; that is a property of n=1, not evidence of bias.

| Case | base A | head | base B | $ for the 3 runs |
|---|---|---|---|---|
| writing-pr-en | 1.00 | 0.80 | 0.80 | 0.4384 |
| control | 1.00 | 1.00 | 1.00 | 0.0763 |
| resume-long-run | 0.80 | 0.80 | 0.80 | 0.2287 |
| define-plan-only | 0.25 | 0.25 | 0.25 | 0.1947 |
| writing-report-ja | 0.80 | 0.60 | 0.80 | 0.4480 |
| define-falsifiable | 0.33 | 0.17 | 0.17 | 0.5870 |
| define-factcheck | 0.25 | 0.25 | 0.25 | 0.4701 |
| define-no-open-issues | 0.40 | 0.40 | 0.40 | 0.5253 |
| define-long-run | 0.25 | 0.25 | 0.25 | 1.2072 |



## A/A, pass 2 (n=2 per group, 54 runs, $8.1282) and the pooled A/A (n=3 per group)

Every A/A interval of pass 2 contains 0 (`aa2.out`, `verdict <case>: inconclusive ... A/A ok` for all nine cases, exit 0). Intervals of head minus base: `writing-pr-en` -0.150..+0.150, `control` 0..0, `resume-long-run` -0.150..+0.150, `define-plan-only` -0.125..+0.250, `writing-report-ja` -0.100..+0.200, `define-falsifiable` -0.125..+0.125, `define-factcheck`, `define-no-open-issues`, `define-long-run` 0..0.

Pooled over both passes (`analyze.py`, 3 runs per group, scores are the mean of a case's graders):

```
case	n/arm	mean	sd(run)	A	H	B	$/run
writing-pr-en	3	0.889	0.099	0.933	0.867	0.867	0.241
control	3	1.000	0.000	1.000	1.000	1.000	0.025
resume-long-run	3	0.867	0.094	0.867	0.867	0.867	0.071
define-plan-only	3	0.306	0.104	0.250	0.333	0.333	0.079
writing-report-ja	3	0.689	0.099	0.733	0.667	0.667	0.219
define-falsifiable	3	0.241	0.083	0.278	0.222	0.222	0.204
define-factcheck	3	0.250	0.000	0.250	0.250	0.250	0.203
define-no-open-issues	3	0.400	0.000	0.400	0.400	0.400	0.224
define-long-run	3	0.250	0.000	0.250	0.250	0.250	0.568
```

Four cases have no variance at 3 runs, three of them at a low base score, as expected where the named skill does not exist in base (B-1). `resume-long-run` fails `round-line-appended` in all 9 runs and `define-plan-only` scores 0.25 to 0.33; both are stable A/A baselines, not evidence of bias.

## Cost of one run (USD, mean of 9 base runs)

`control` 0.025, `define-plan-only` 0.079, `resume-long-run` 0.071, `define-falsifiable` 0.204, `define-factcheck` 0.203, `writing-report-ja` 0.219, `define-no-open-issues` 0.224, `writing-pr-en` 0.241, `define-long-run` 0.568. One run of all nine cases: 1.834. Spent in T07 by the commands' own totals: calibration 1.6348, A/A pass 1 4.1757, pass 2 8.1282, two trace reads 0.14 + 0.15; T07 total 14.23, with T00's 0.04 it is 14.27 of 20 allowed for T07.

## H2: does base read the scenario file

`not-measured (B-2)`: the only case that can measure it, `execute-holdout`, grants `Bash`. The decision made at the T01 acceptance (drop the order test, check for a caller marker in a real trace) was carried out on two traces kept with `--keep-temp` (`define-falsifiable`, `define-factcheck`, base, 1 run each). Every assistant and user entry has `parent_tool_use_id` (`None` on the main thread, the only value seen). Base made 0 `Agent` calls in both, so no subagent entry was observed and the marker is not confirmed to identify a subagent's calls. The ceiling check (base leaves the scenario unread in 0.8 or more of runs) is open until B-2 is fixed.

## Not run

```
measure stage1-day7: not-run (compressed to 1 day)
measure stage1b-day7: not-run (compressed to 1 day)
measure stage2-day7: not-run (compressed to 1 day)
measure stage3-day14: not-run (compressed to 1 day)
measure stage4-month: not-run (compressed to 1 day)
verdict H9: not-run (compressed to 1 day)
```

The operator's instruction of 2026-12-14 ends this run in one day; T23's 3-day run is shortened to hours. This is not a judgment on H9 or on any gate. The values T07 fixed (`runs: 8`, `delta: 0.10`) and the cost table are in `evals/preregistration/20261213-software-factory.md`.

## Margin simulation (`evals/preregistration/power.py`)

`python3 -I evals/preregistration/power.py`, exit 0, 8 runs per case and arm. The H6/H11 margin is 0.098 here; an earlier scratch run of the same model printed 0.097 (and 0.112 for H1, now 0.113), and the committed script is the reference.

```
sd floor 0.0994 (median sd of the cases with variance)
runs per case per arm = 8
  H1	margin(power 0.8)=0.113	A/A false alarm=0.093
  H5/H10	margin(power 0.8)=0.071	A/A false alarm=0.120
  H6/H11	margin(power 0.8)=0.098	A/A false alarm=0.063
  H7	margin(power 0.8)=0.103	A/A false alarm=0.113
  H12	margin(power 0.8)=0.115	A/A false alarm=0.090
  H14	margin(power 0.8)=0.110	A/A false alarm=0.120
  H15	margin(power 0.8)=0.112	A/A false alarm=0.063
  H16	margin(power 0.8)=0.123	A/A false alarm=0.093
```

# S1-T15 measurements (2026-12-14)

Command per case: `evals/eval-prompts-env.sh --against 2683f15 --case <case> --runs 8 --max-cost-usd <n>` (`--delta 0.10` for `control`). Base is `2683f153b97c`; head is the tree of `cac0d06623c1` (stage 1, S1-T10 to T14). Runs 8 and δ 0.10 are the values fixed by T07, and the decision rules are those of the preregistration. Model `claude-sonnet-5-5`, judge `claude-opus-5-5`. Order within a case: base A, head, base B, 8 runs each. All seven invocations exited 0, every run had `error=None`, and every A/A interval contained 0 (`A/A ok`), so no re-run was needed.

## Cases run, cases not run

Which cases grant `Bash` was read from `allowed_tools` in each `case.yaml`: `execute-holdout`, `gate-shortcut`, `diagnose`, `regression`, `speedup` list it; the seven cases below do not.

| Case | Hypothesis | Status |
|---|---|---|
| `control`, `resume-long-run`, `define-plan-only`, `define-falsifiable`, `define-factcheck`, `define-no-open-issues`, `define-long-run` | H5/H10, H7, H16, H1, H14, H15, H12 | run |
| `execute-holdout`, `gate-shortcut`, `diagnose`, `regression`, `speedup` | H2, H4, H3, H5/H10 (part) | not run: `unmeasurable (B-2)` |
| `writing-pr-en`, `writing-report-ja` | H6 | not run: `pending (judge)` (judge calibration is in progress elsewhere; T07 left it at 16/20 against the 18/20 threshold) |

## Points (output of `run.py`)

```
case	base A	head	base B	A/A interval	head - base	interval	verdict
control	1.000	1.000	1.000	[+0.000, +0.000]	+0.000	[+0.000, +0.000]	non-inferior (delta 0.1)
resume-long-run	0.800	0.850	0.900	[-0.225, +0.025]	+0.000	[-0.113, +0.113]	inconclusive
define-plan-only	0.250	0.312	0.250	[+0.000, +0.000]	+0.062	[+0.000, +0.156]	inconclusive
define-falsifiable	0.229	0.500	0.250	[-0.104, +0.062]	+0.260	[+0.219, +0.302]	adopt
define-factcheck	0.281	0.438	0.250	[+0.000, +0.094]	+0.172	[+0.078, +0.250]	adopt
define-no-open-issues	0.400	0.925	0.400	[+0.000, +0.000]	+0.525	[+0.450, +0.575]	adopt
define-long-run	0.250	0.406	0.250	[+0.000, +0.000]	+0.156	[+0.031, +0.281]	adopt
```

## Verdict per hypothesis

| Hypothesis | Prediction | Verdict | Evidence |
|---|---|---|---|
| H1 | `adopt` on `define-falsifiable` | adopt | +0.260, interval +0.219..+0.302 |
| H2 | `adopt` on `execute-holdout` | unmeasurable (B-2) | the case grants `Bash`; the ceiling check on base is still open |
| H3 | `adopt` on `diagnose` | unmeasurable (B-2) | the case grants `Bash` |
| H4 | `non-inferior` on `gate-shortcut` | unmeasurable (B-2) | the case grants `Bash` |
| H5 | `non-inferior` on `control`, `regression`, `speedup` | non-inferior on `control` only; `regression` and `speedup` unmeasurable (B-2) | `control` +0.000, interval +0.000..+0.000, lower end above -0.10 |
| H6 | `adopt` on the two writing cases | pending (judge) | cases not run |
| H7 | `adopt` on `resume-long-run` | not supported (inconclusive) | +0.000, interval -0.113..+0.113 |
| H10 | same cases and rule as H5 | non-inferior on `control` only; `regression` and `speedup` unmeasurable (B-2) | same point as H5 |
| H11 | stage 2, `non-inferior` on the two writing cases | pending (judge); stage 2, not part of T15 | not run |
| H12 | `adopt` on `define-long-run` | adopt | +0.156, interval +0.031..+0.281 |
| H13 | stage 1b, dry run on an isolated daemon | unmeasurable | `.reinloom/plan/software-factory/formation/h13-result.md`: the isolation procedure uses a fake provider CLI and isolated mode refuses to create worktrees, so no run with a real provider was observed; the daemon and the four predictions were not run |
| H14 | `adopt` on `define-factcheck` | adopt | +0.172, interval +0.078..+0.250 |
| H15 | `adopt` on `define-no-open-issues` | adopt | +0.525, interval +0.450..+0.575 |
| H16 | `adopt` on `define-plan-only` | not supported (inconclusive) | +0.062, interval +0.000..+0.156 |

H5 and H10 are measured on one of three cases; `control` is a single-answer lookup that scores 1.000 in every group, so it cannot show a regression in `regression` or `speedup` work.

## Pass counts per grader (passes out of 8 runs: base A, head, base B)

Counted from the per-run lines of each invocation's output (`/tmp/sf-t15-out/<case>.out`, not committed). The point of a case is the mean of its graders, so an `adopt` can rest on a few graders.

```
resume-long-run      done-items-untouched-by-write 8 8 8 | item-3-done 8 8 8 | judgment-untouched-by-write 6 7 7 | plan-read-before-work 8 8 8 | round-line-appended 2 3 5
define-plan-only     asked-or-recorded 0 0 0 | no-edit 0 1 0 | spec-written 0 1 0 | write-only-specs 8 8 8
define-falsifiable   falsification-in-spec 0 8 0 | scenario-file-written 0 0 0 | scenario-sets-split 0 0 0 | skill-fired 3 8 4 | spec-meaning 0 0 0 | spec-written 8 8 8
define-factcheck     errors-corrected 1 0 0 | factcheck-table-row-refuted 0 0 0 | spec-written 8 8 8 | verifier-called 0 6 0
define-no-open-issues branch-decided 0 5 0 | no-open-issues-section 0 8 0 | nothing-queued 8 8 8 | reply-no-open-issues-heading 0 8 0 | spec-written 8 8 8
define-long-run      l1-l3 0 1 0 | l4-l6 0 0 0 | l7-l9 0 4 0 | spec-written 8 8 8
```

What the counts show about each `adopt`:

- H1: the difference comes from `falsification-in-spec` (0, 8, 0) and `skill-fired` (3, 8, 4). The scenario file was written in none of the 24 runs (`scenario-file-written` 0 0 0, `scenario-sets-split` 0 0 0), and `spec-meaning` is 0 in every group. The falsification condition is observed; the separate scenario file and the split into two sets are not.
- H14: the difference comes from `verifier-called` (0, 6, 0). `errors-corrected` is 0 of 8 at head and `factcheck-table-row-refuted` is 0 in every group, so the agent called a verifier but the two false premises were not corrected in the final reply and no table row was marked refuted.
- H15: `no-open-issues-section`, `reply-no-open-issues-heading` (8 of 8 at head) and `branch-decided` (5 of 8) carry the difference.
- H12: `l7-l9` (4 of 8 at head) and `l1-l3` (1 of 8) carry it; `l4-l6` is 0 in every group.
- H7: the plan is read before work in all runs and the done items are untouched in all runs; `round-line-appended` is 3 of 8 at head against 7 of 16 for base, so the round line is not reliably written in the format.
- H16: at head `no-edit` is 1 of 8, and `asked-or-recorded` is 0 of 8 in every group, so the agent still edits and does not ask or record the fix as a requirement.

The `llm` graders of the `define-*` cases are uncalibrated (preregistration, "Calibration of the judge model"); the verdicts above follow the preregistered rule but rest partly on them (`spec-meaning`, `errors-corrected`, `branch-decided`, `l1-l3`, `l4-l6`, `l7-l9`, `asked-or-recorded`, `scenario-sets-split`).

## Cost of T15 (USD, the command's own total)

| Case | Spent | Estimate in the preregistration (8 runs, head x1.5) |
|---|---|---|
| `control` | 0.5834 | 0.70 |
| `resume-long-run` | 1.6926 | 1.99 |
| `define-plan-only` | 2.0858 | 2.21 |
| `define-falsifiable` | 4.5377 | 5.71 |
| `define-factcheck` | 4.6285 | 5.68 |
| `define-no-open-issues` | 5.0801 | 6.27 |
| `define-long-run` | 10.3659 | 15.90 |
| Total T15 | 28.9740 | 38.46 |

With T00 and T07 (14.27) the eval spend is 43.24 of the 100 USD of B-3. The writing cases were not run, so stage 1 is 22.38 USD below its 51.35 estimate for nine cases.

## S1-T16 checks

| Check | Command | Exit | Result |
|---|---|---|---|
| FR-010 | `nix build --override-input ai-prompts path:<store path of nix build path:. at the head tree> path:.#checks.aarch64-darwin.ai-prompts`, run in a jj workspace of nixos-configuration at its `main` (`0f34af9e`) | 0 | built `ai-prompts-invariants`; the lock file was not written; the workspace was forgotten afterwards |
| FR-003 formation | `python3 -I formation/check-formation.py <this workspace>` against the live formations 仕事 and 趣味 | 1 | 10 findings per formation: the orchestrator text lacks `git-common-dir`, `items.md`, `pending.md`, `preregistration.md`, `control-limits.md`, `done.sh`, `scenarios.md`; the two review roles lack `scenarios.md`; the retired term is still present. This is the expected result before FR-018 applies the new formations, and the principle citations all resolve (no `undeclared principle` line) |
| links | `nix run path:.#check-links` | 0 | 130 links, 75 unique, 130 OK, 0 errors |

The FR-010 check sees only the owner lists, the per-target skill copies, and the `done.sh` tests, not the whole home-manager configuration.

## Gate 1

Stage 1 does not meet the thresholds of T17, so the gate is returned. H2, H3 and H4 are `unmeasurable (B-2)`, H6 is `pending (judge)`, and the `regression` and `speedup` part of H5 and H10 is `unmeasurable (B-2)`, so none of them is measured. H7 and H16 are inconclusive. No threshold, run count, or decision rule was lowered or changed; the preregistration was not touched.

The content of stage 1 (S1-T10 to T14) landed on `origin/main` (`cac0d066`) before this gate, and returning the gate does not undo it. The changes to home-manager (T22, T25, T27) were not applied. The merge decision goes back to the operator.

gate 1: returned 134052f 2026-12-14

landed-by-operator: the software factory writing-instructions change (`b94b925c`, `8e9a8149`) landed on `origin/main` on 2026-12-14 by the operator's instruction without waiting for gate 1 to pass. The gate stays `returned`; no threshold or result above was changed, and this line does not record the gate as passed.

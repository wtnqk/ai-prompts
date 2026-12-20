---
name: implementation
description: "Procedure behind /execute: implement a task, verify it with scenarios the implementer never reads, and land it. Use when /execute runs or the user asks to implement a specification."
---

## Prepare

1. Read any specification from "Specification file" as settled, following its tasks and leaving blocked items undone.
2. Read no other file in the specification's directory (never list or search it): `*.scenarios.md` and `CANARY-` files belong strictly to verification and the user ([Holdout scenarios](https://factory.strongdm.ai/)); stop and report without quoting if opened.
3. When an Open Design artifact is cited, inspect its saved `design/` bundle (HTML, CSS, tokens, assets) and screenshot first, falling back to open-design (`get_artifact` or `open-design export`); if unreachable, stop and report the blocker instead of building the UI from prose.
4. Run `git status` when existing working-copy edits must be separated.
5. For pull-request delivery, size and split planned diffs per pull-request's "Size".

## Implement

1. Define types, invariants, total guards ([Weakest precondition](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD472.html)), and concrete-to-spec [Refinement mapping](https://lamport.azurewebsites.net/pubs/refinement.pdf) before logic per code-design's "Types and paths before logic".
2. Search declarations, comments, and doubles before removing symbols, and trace registration before adding family members ("Tracing registration before concluding absence").
3. Verify behavior in the form the testing skill's "Choosing the method" selects, including required model checks or proofs. Reproduce cheap defects red-first ("Failing test first") and pin refactors beforehand ("Pinning behavior before a refactor", [Characterization test](https://en.wikipedia.org/wiki/Characterization_test)) unless the user forbids tests. Update public docs.
4. Separate transition-equivalent structural commits ([Bisimulation](https://en.wikipedia.org/wiki/Bisimulation), [Preparatory refactoring](https://martinfowler.com/articles/preparatory-refactoring-example.html)) from behavior-changing commits via explicit-path git commits, splitting PRs per pull-request's "Commits".
5. On UI changes, load ui-design, encode states as disjoint sum types ([Make illegal states unrepresentable](https://blog.janestreet.com/effective-ml-revisited/)), and link stateful reducers to any TLA+ model ([Refinement mapping](https://lamport.azurewebsites.net/pubs/refinement.pdf)). Match any Open Design contract ([Design by Contract](https://se.inf.ethz.ch/~meyer/publications/computer/contract.pdf); departing only for spec-listed substitutions or verified stack constraints) or follow ui-design's "Visual hierarchy and accessibility". Run "Rendered verification", compare screenshots beside the reference image (when present), check computed styles and keyboard focus, and fix undocumented diffs.

## Verify

1. Record predicted and refuting outcomes before deciding probes ([Falsifiability](https://plato.stanford.edu/entries/popper/)), verifying broken premises when observations diverge.
2. Run task checks then the canonical gate ("Verifiable units"), stopping immediately to fix failing units ([Jidoka](https://global.toyota/en/company/vision-and-philosophy/production-system/)).
3. Search helpers and config for fixtures or in-memory adapters ([Adapter pattern](https://en.wikipedia.org/wiki/Adapter_pattern)) when local execution is blocked, reporting remaining gaps.
4. Dispatch fresh lens verifiers per "delegation" and review's "Reviewer brief" / "Lenses" (security for security or data changes; the ui lens for any UI change). Pass rendered captures across viewports, color schemes, and states to the ui lens (plus Open Design reference artifacts and screenshots when cited), and fix findings or refute them independently ("Refutation"), rerunning gates after fixes.
5. Count criteria met only when observed on built/running artifacts ("Checking a completion claim against the artifact"); derive criteria from the diff first when no spec exists.

## Run the scenarios

Pass a named scenarios path only to a verification agent (never to code-writing agents or in your reply; [Holdout scenarios](https://factory.strongdm.ai/)) with the target set and query index against the cap (default three):

- Verification set: fix failures using returned per-ID verdicts and observations.
- Test set: receives pass/total counts only; stop and request a fresh test set when the cap is spent ([Reusable holdout](https://arxiv.org/abs/1506.02629)).

Rerun both sets after the final fix; require 100% pass, or state `no holdout` when none exists.

## Finish

Run `prose-lint` on written prose and technical-writing's "Cold read" on changed reader prose, then land ([Maxim of Quality](https://plato.stanford.edu/entries/implicature/)). Reply with changed paths, check results (including new files), review lenses, uncovered criteria, weakest consequential claim with its confirming test, scenario verdict (sets, pass/total, queries used, or `no holdout`), and prediction-vs-observation table.

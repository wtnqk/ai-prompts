---
name: execution-workflow
description: Use when coordinating independent work, running long or unattended work, using git worktrees, branches and pushes, handling CI failures, or judging completion.
---

## Dispatch briefs

Check existing work first and isolate independent units. Specify objective, owned paths, prohibited file/VCS/external writes, secret rules, deliverable, verification command, decision/permission files with precedence, stop conditions, and post-compaction rereading ([Principle of least privilege](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)). Assign each concurrent writer a unique scratch path ([Least common mechanism](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)) and base revision, revalidating against drifted destinations ([Optimistic concurrency control](https://www.eecs.harvard.edu/~htk/publication/1981-tods-kung-robinson.pdf)). Evaluate every report; enforce scope with runtime restrictions rather than prompts alone ([Defense in depth](https://en.wikipedia.org/wiki/Defense_in_depth_(computing))).

Use review's brief for independent reviews. Give fresh fix agents the original brief and findings; resume an agent only when its in-memory state is required.

## Parallel shapes

Size worker groups to divisible work ([Brooks's law](https://en.wikipedia.org/wiki/Brooks%27s_law)): slices partition non-overlapping write sets; races compare alternatives in separate workspaces. Keep shared-file or multi-file atomic edits in one unit ([Atomic transaction](https://people.eecs.berkeley.edu/~brewer/cs262/SystemR.pdf)). Split caller and callee only after freezing their shared interface ([Conway's law](https://en.wikipedia.org/wiki/Conway%27s_law)). Avoid concurrent timing benchmarks under shared load.

## Reconciling reports

Verify reports against assigned questions and primary sources, resolving conflicts by testing artifacts rather than voting. Separate alternatives from composable edits, retry incomplete sub-questions within budget, and draw consequential conclusions from distinct evidence bases because shared-input personas share blind spots ([N-version programming](https://en.wikipedia.org/wiki/N-version_programming)).

## Verifiable units

State observable outcome, dependencies, and check before editing. Before irreversible migrations, establish affected resources, backups, compatibility, failure signals, and rollback; prefer staged expand-migrate-contract rollouts ([Parallel change](https://martinfowler.com/bliki/ParallelChange.html)). Freeze inputs before building shared artifacts ([Reproducible builds](https://reproducible-builds.org/docs/definition/)) without disturbing active sessions. Run the narrowest contract check first, then the canonical gate.

## Work selection and evidence

Flag requests contradicting source and confirm behavior is not already present. Complete in-scope work, touched same-kind defects, and review findings; report out-of-scope improvements and unreached limits honestly. Choose ideal reversible end states and note costs.

On tool failure, try one documented fallback before reporting the blocker. After partial external calls, inspect applied state before retrying ([Idempotence](https://www.rfc-editor.org/rfc/rfc9110#section-9.2.2)). Establish base pass/fail, loaded source, and isolated reruns before calling unexpected failures regressions; timeouts show only non-termination. Tag consequential and dismissed claims `verified`, `inferred`, or `assumed` with evidence, estimating effort only when asked from measured rates.

## Workspace isolation

Isolate concurrent checkouts ([Least common mechanism](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)) via "Workspace isolation with git", omitting Claude Code auto-worktree isolation when given an existing checkout. Inspect existing workspaces, base, and untracked files; establish the assigned workspace as project root and verify content as well as ancestry after squash merges.

Match each term to its exact property:

- workspace: One checkout of the repository that jj tracks, with its own `@` revision; `jj workspace add` makes one.
- worktree: A directory under a ghq clone's `.worktrees/`, or the separate checkout that Claude Code's worktree isolation creates.
- working copy: The files of one workspace on disk, which jj snapshots into that workspace's `@` revision.
- project root: The directory the task is confined to: the repository or workspace the user named, the workspace an orchestrator assigns, or a workspace the task has you create and use as the root.

## Workspace isolation with git

Create a worktree with `git worktree add <path> -b <branch> <base>` and list them with `git worktree list`; remove a merged one with `git worktree remove <path>` after verifying its content landed. Rebase a branch explicitly with `git rebase <base>` and preview with `git diff --stat` before rewriting ([Chesterton's fence](https://catholiclibrary.org/library/view?docId=%2FContemporary-EN%2FXCT.165.html&chunk.id=00000011)).

## Unattended git commands

Pass explicit paths and `-m` to `git commit`, and use `git add -p` or `git commit -- <paths>` so no editor blocks ([Poka-yoke](https://www.lean.org/lexicon-terms/poka-yoke/)). Query history with `git log --oneline <range>` and `git diff --stat`. Verify `git config user.email` and the signing key before the first write.

## Pushing with git

Inspect the remote and branch before pushing, run project checks locally ([Complete mediation](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)), preview with `git push --dry-run <remote> <branch>`, and never bypass conflict rejection or force-push a shared branch without approval.

## Concurrent sessions in one checkout

Skip whole-tree formatting during concurrent edits, audit lockfile changes, commit only owned paths ([Least common mechanism](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)), leave interleaved files untouched and reported, and confirm prior writers stopped before reassigning paths.

## Unattended loops

Fix an inductive no-regression invariant, checkable stop predicate, and strictly decreasing iteration bound before starting ([Hoare logic](https://en.wikipedia.org/wiki/Hoare_logic), [Loop variant](https://people.eecs.berkeley.edu/~necula/Papers/FloydMeaning.pdf)). Apply one change and measurement per iteration, discarding only non-advancing loop candidates without weakening the predicate.

## Long runs

Operate from the "Plan folder" under L1-L9, logging any missing template file added before the next round:

1. Reread the folder each round, test the first open item, execute, retest, and log one line so any stop resumes cleanly ([Crash-only software](https://www.usenix.org/legacy/events/hotos03/tech/full_papers/candea/candea.pdf)).
2. Never edit judgment commands or `done.sh`; log defective gates in `pending.md` ([Goodhart's law](https://www.rba.gov.au/publications/rdp/1983/pdf/rdp8301.pdf)).
3. Append dated entries rather than editing `preregistration.md` ([Preregistration](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)).
4. Halt adoption on out-of-control metrics ([Control chart](https://www.itl.nist.gov/div898/handbook/pmc/section3/pmc31.htm)) and halt new items on regression failures ([Jidoka](https://global.toyota/en/company/vision-and-philosophy/production-system/)).
5. Compare stage outcomes against predictions ([PDSA cycle](https://deming.org/explore/pdsa/)), keeping one change kind per stage ([Method of difference](https://www.gutenberg.org/cache/epub/27942/pg27942.txt)).

## Pausing and resuming a session

Persist objective, touched paths, decisions, check outputs, open work, and first resume step; on resume, reread decision/permission files and rederive key claims from live artifacts ([Crash-only software](https://www.usenix.org/legacy/events/hotos03/tech/full_papers/candea/candea.pdf)).

## CI failure triage

Pinpoint commit and job, check superseding runs, classify logs as product, harness, infra, or credentials ([5 Whys](https://www.lean.org/lexicon-terms/5-whys/)), treat bare retry passes as unproven ([Severe testing](https://errorstatistics.com/2018/10/16/tour-guide-mementos-excursion-1-tour-i-of-how-to-get-beyond-the-statistics-wars/)), and report permission blockers without retry loops.

## Cleaning up merged workspaces

Follow "hard_rules": verify ownership, landed content, inactivity, and preserved tracked/untracked/ignored work before removal ([Chesterton's fence](https://catholiclibrary.org/library/view?docId=%2FContemporary-EN%2FXCT.165.html&chunk.id=00000011)).

## Definition of done

Separate sound static guarantees ([Abstract interpretation](https://www.di.ens.fr/~cousot/COUSOTpapers/publications.www/CousotCousot-POPL-77-ACM-p238--252-1977.pdf)) from dynamic trace checks across load, local, and CI tiers. Name the canonical gate, verify generated bytes and test discovery ([Reproducible builds](https://reproducible-builds.org/docs/definition/)), and report unfinished work.

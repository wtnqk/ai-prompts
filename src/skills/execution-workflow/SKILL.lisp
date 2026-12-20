(skill "execution-workflow"
  :description "Use when coordinating independent work, running long or unattended work, using jj workspaces, commits, rewrites and pushes, handling CI failures, or judging completion."
  (section "Dispatch briefs"
    "Check existing work first and isolate independent units. Specify objective, owned paths, prohibited file/VCS/external writes, secret rules, deliverable, verification command, decision/permission files with precedence, stop conditions, and post-compaction rereading (" (principle "Principle of least privilege") "). Assign each concurrent writer a unique scratch path (" (principle "Least common mechanism") ") and base revision, revalidating against drifted destinations (" (principle "Optimistic concurrency control") "). Evaluate every report; enforce scope with runtime restrictions rather than prompts alone (" (principle "Defense in depth") ").

Use review's brief for independent reviews. Give fresh fix agents the original brief and findings; resume an agent only when its in-memory state is required.")
  (section "Parallel shapes"
    "Size worker groups to divisible work (" (principle "Brooks's law") "): slices partition non-overlapping write sets; races compare alternatives in separate workspaces. Keep shared-file or multi-file atomic edits in one unit (" (principle "Atomic transaction") "). Split caller and callee only after freezing their shared interface (" (principle "Conway's law") "). Avoid concurrent timing benchmarks under shared load.")
  (section "Reconciling reports"
    "Verify reports against assigned questions and primary sources, resolving conflicts by testing artifacts rather than voting. Separate alternatives from composable edits, retry incomplete sub-questions within budget, and draw consequential conclusions from distinct evidence bases because shared-input personas share blind spots (" (principle "N-version programming") ").")
  (section "Verifiable units"
    "State observable outcome, dependencies, and check before editing. Before irreversible migrations, establish affected resources, backups, compatibility, failure signals, and rollback; prefer staged expand-migrate-contract rollouts (" (principle "Parallel change") "). Freeze inputs before building shared artifacts (" (principle "Reproducible builds") ") without disturbing active sessions. Run the narrowest contract check first, then the canonical gate.")
  (section "Work selection and evidence"
    "Flag requests contradicting source and confirm behavior is not already present. Complete in-scope work, touched same-kind defects, and review findings; report out-of-scope improvements and unreached limits honestly. Choose ideal reversible end states and note costs.

On tool failure, try one documented fallback before reporting the blocker. After partial external calls, inspect applied state before retrying (" (principle "Idempotence") "). Establish base pass/fail, loaded source, and isolated reruns before calling unexpected failures regressions; timeouts show only non-termination. Tag consequential and dismissed claims `verified`, `inferred`, or `assumed` with evidence, estimating effort only when asked from measured rates.")
  (section "Workspace isolation"
    "Isolate concurrent checkouts (" (principle "Least common mechanism") ") via " (ref :skill "execution-workflow" "Workspaces with jj") ", omitting Claude Code auto-worktree isolation when given an existing checkout. Inspect existing workspaces, base, and untracked files; establish the assigned workspace as project root and verify content as well as ancestry after squash merges.

Match each term to its exact property:" (glossary "work locations"))
  (section "Workspaces with jj"
    "Verify `.jj` at the project root so commands do not fall back to a bare repo. List files via `jj file list --ignore-working-copy -r @`, create workspaces with `jj workspace add --no-colocate --sparse-patterns full`, and check `jj log --ignore-working-copy -r 'divergent()'` for concurrent rewrites (" (principle "Optimistic concurrency control") ").")
  (section "Unattended jj commands"
    "Pass explicit paths and `-m` (or `-u` on `jj squash`) to `jj commit`, `jj split`, and `jj squash` so no editor blocks (" (principle "Poka-yoke") "). Query history with `jj log --ignore-working-copy --no-graph -r <revset> -T <template>` and `--git`. Verify `jj config get user.email` and `signing.key` before first write.")
  (section "jj rewrites and recovery"
    "Scope rebases explicitly (`-r` single commit, `-s` with descendants, `-b` branch) using `exactly(<revset>, 1)` for singletons. Preview `jj diff --git` before `jj absorb <paths>` and `jj op show -p` after. Inspect `jj op log --ignore-working-copy` and `jj evolog --ignore-working-copy -r <change>` before path-scoped `jj restore --from <old> --into <change> <paths>` (" (principle "Chesterton's fence") ").")
  (section "jj conflicts"
    "Rewrites exit 0 on conflicts: check `jj log --ignore-working-copy --no-graph -r 'conflicts()'` immediately (" (principle "Fail fast") "). Check which side is which (`:ours` selects side 1, `:theirs` side 2) before `jj resolve -r <rev> --tool :ours|:theirs <path>`, or resolve markers and let the next jj command snapshot.")
  (section "Pushing with jj"
    "Inspect `trunk()` before using it, advance bookmarks via `jj bookmark set`, run project checks locally (jj runs no Git hooks; " (principle "Complete mediation") "), preview with `jj git push --remote <remote> --bookmark <bookmark> --dry-run`, and never bypass conflict rejection.")
  (section "Concurrent sessions in one checkout"
    "Skip whole-tree formatting during concurrent edits, audit lockfile changes, commit only owned paths (" (principle "Least common mechanism") "), leave interleaved files untouched and reported, and confirm prior writers stopped before reassigning paths.")
  (section "Unattended loops"
    "Fix an inductive no-regression invariant, checkable stop predicate, and strictly decreasing iteration bound before starting (" (principle "Hoare logic") ", " (principle "Loop variant") "). Apply one change and measurement per iteration, discarding only non-advancing loop candidates without weakening the predicate.")
  (section "Long runs"
    "Operate from the " (ref :skill "specification" "Plan folder") " under L1-L9, logging any missing template file added before the next round:"
    (ol
      (item "Reread the folder each round, test the first open item, execute, retest, and log one line so any stop resumes cleanly (" (principle "Crash-only software") ").")
      (item "Never edit judgment commands or `done.sh`; log defective gates in `pending.md` (" (principle "Goodhart's law") ").")
      (item "Append dated entries rather than editing `preregistration.md` (" (principle "Preregistration") ").")
      (item "Halt adoption on out-of-control metrics (" (principle "Control chart") ") and halt new items on regression failures (" (principle "Jidoka") ").")
      (item "Compare stage outcomes against predictions (" (principle "PDSA cycle") "), keeping one change kind per stage (" (principle "Method of difference") ").")))
  (section "Pausing and resuming a session"
    "Persist objective, touched paths, decisions, check outputs, open work, and first resume step; on resume, reread decision/permission files and rederive key claims from live artifacts (" (principle "Crash-only software") ").")
  (section "CI failure triage"
    "Pinpoint commit and job, check superseding runs, classify logs as product, harness, infra, or credentials (" (principle "5 Whys") "), treat bare retry passes as unproven (" (principle "Severe testing") "), and report permission blockers without retry loops.")
  (section "Cleaning up merged workspaces"
    "Follow " (ref :instructions "main" "hard_rules") ": verify ownership, landed content, inactivity, and preserved tracked/untracked/ignored work before removal (" (principle "Chesterton's fence") ").")
  (section "Definition of done"
    "Separate sound static guarantees (" (principle "Abstract interpretation") ") from dynamic trace checks across load, local, and CI tiers. Name the canonical gate, verify generated bytes and test discovery (" (principle "Reproducible builds") "), and report unfinished work."))

(skill "implementation"
  :description "Procedure behind /execute: implement a task, verify it with scenarios the implementer never reads, and land it. Use when /execute runs or the user asks to implement a specification."
  (section "Prepare"
    (ol
      (item "Read any specification from " (ref :skill "specification" "Specification file") " as settled, following its tasks and leaving blocked items undone.")
      (item "Read no other file in the specification's directory (never list or search it): `*.scenarios.md` and `CANARY-` files belong strictly to verification and the user (" (principle "Holdout scenarios") "); stop and report without quoting if opened.")
      "When an Open Design artifact is cited, inspect its saved `design/` bundle (HTML, CSS, tokens, assets) and screenshot first, falling back to open-design (`get_artifact` or `open-design export`); if unreachable, stop and report the blocker instead of building the UI from prose."
      "Run `git status` when existing working-copy edits must be separated."
      (item "For pull-request delivery, size and split planned diffs per pull-request's " (ref :skill "pull-request" "Size") ".")))
  (section "Implement"
    (ol
      (item "Define types, invariants, total guards (" (principle "Weakest precondition") "), and concrete-to-spec " (principle "Refinement mapping") " before logic per code-design's " (ref :skill "code-design" "Types and paths before logic") ".")
      (item "Search declarations, comments, and doubles before removing symbols, and trace registration before adding family members (" (ref :skill "investigation" "Tracing registration before concluding absence") ").")
      (item "Verify behavior in the form the testing skill's " (ref :skill "testing" "Choosing the method") " selects, including required model checks or proofs. Reproduce cheap defects red-first (" (ref :skill "testing" "Failing test first") ") and pin refactors beforehand (" (ref :skill "testing" "Pinning behavior before a refactor") ", " (principle "Characterization test") ") unless the user forbids tests. Update public docs.")
      (item "Separate transition-equivalent structural commits (" (principle "Bisimulation") ", " (principle "Preparatory refactoring") ") from behavior-changing commits via explicit-path git commits, splitting PRs per pull-request's " (ref :skill "pull-request" "Commits") ".")
      (item "On UI changes, load ui-design, encode states as disjoint sum types (" (principle "Make illegal states unrepresentable") "), and link stateful reducers to any TLA+ model (" (principle "Refinement mapping") "). Match any Open Design contract (" (principle "Design by Contract") "; departing only for spec-listed substitutions or verified stack constraints) or follow ui-design's " (ref :skill "ui-design" "Visual hierarchy and accessibility") ". Run " (ref :skill "ui-design" "Rendered verification") ", compare screenshots beside the reference image (when present), check computed styles and keyboard focus, and fix undocumented diffs.")))
  (section "Verify"
    (ol
      (item "Record predicted and refuting outcomes before deciding probes (" (principle "Falsifiability") "), verifying broken premises when observations diverge.")
      (item "Run task checks then the canonical gate (" (ref :skill "execution-workflow" "Verifiable units") "), stopping immediately to fix failing units (" (principle "Jidoka") ").")
      (item "Search helpers and config for fixtures or in-memory adapters (" (principle "Adapter pattern") ") when local execution is blocked, reporting remaining gaps.")
      (item "Dispatch fresh lens verifiers per " (ref :instructions "main" "delegation") " and review's " (ref :skill "review" "Reviewer brief") " / " (ref :skill "review" "Lenses") " (security for security or data changes; the ui lens for any UI change). Pass rendered captures across viewports, color schemes, and states to the ui lens (plus Open Design reference artifacts and screenshots when cited), and fix findings or refute them independently (" (ref :skill "review" "Refutation") "), rerunning gates after fixes.")
      (item "Count criteria met only when observed on built/running artifacts (" (ref :skill "investigation" "Checking a completion claim against the artifact") "); derive criteria from the diff first when no spec exists.")))
  (section "Run the scenarios"
    "Pass a named scenarios path only to a verification agent (never to code-writing agents or in your reply; " (principle "Holdout scenarios") ") with the target set and query index against the cap (default three):"
    (ul
      "Verification set: fix failures using returned per-ID verdicts and observations."
      (item "Test set: receives pass/total counts only; stop and request a fresh test set when the cap is spent (" (principle "Reusable holdout") ")."))
    "Rerun both sets after the final fix; require 100% pass, or state `no holdout` when none exists.")
  (section "Finish"
    "Run `prose-lint` on written prose and technical-writing's " (ref :skill "technical-writing" "Cold read") " on changed reader prose, then land (" (principle "Maxim of Quality") "). Reply with changed paths, check results (including new files), review lenses, uncovered criteria, weakest consequential claim with its confirming test, scenario verdict (sets, pass/total, queries used, or `no holdout`), and prediction-vs-observation table."))

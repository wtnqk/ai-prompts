(skill "testing"
  :description "Use when designing, running, or judging tests, properties, model checks, or proofs, including regression cases, fixtures, asynchronous behavior, and false-green suites."
  (section "Whether a test should exist"
    "Target one primary test at the observable contract boundary for a credible regression, adding layers only for distinct risks and preferring table rows over duplicate tests. Before deleting a test, inspect commit history (" (principle "Chesterton's fence") "), record caught failures, remaining coverage, and validation, and never drop sole public-contract or security protection for speed.")
  (section "What counts as evidence"
    "Count a check as evidence only when it would fail if the claim were false (" (principle "Severe testing") "): checks passing on unfixed code, missing changed paths, or unable to fail prove nothing (report inconclusive runs honestly). State each criterion's falsification (" (principle "Falsifiability") ") and watch its check fail on base first.")
  (section "Choosing the method"
    "Repository test policies (AGENTS.md, CONTRIBUTING.md) govern first. In a repository under your own GitHub owners (" (ref :instructions "main" "hard_rules") "), judged by the owner of the remote you push to, verify behavior with properties (generators, bounded exhaustive enumeration, state-machine exploration, or independent reference models), reserving example tests for invariant-free external samples.

In own repositories, model-check concurrent, retry, message-reordering, or crash-recovery protocol changes beforehand in TLA+ (" (principle "Temporal logic of actions") ", " (principle "Model checking") "), and check the invariants the requirement promises with TLC (`tlc` from `tlaplus` in nixpkgs) plus small-bound liveness. Tuning a constant such as a backoff interval does not qualify. Commit the model and check, and link code state-machine properties via a " (principle "Refinement mapping") ". Where multi-rule policy, routing, or arithmetic constraints interact combinatorially, check satisfiability and counterexamples with `z3` in nixpkgs (" (principle "Satisfiability modulo theories") ").

For costly pure cores (" (principle "Referential transparency") ": crypto, trusted codecs/parsers, compiler passes, auth decisions), state the contract in Lean 4 (`lean4` in nixpkgs) and prove it (" (principle "Propositions as types") "), linking executable Lean specs to code via properties (or reporting model-only scope). Defect fixes rerun proofs or add properties and report missing proofs.

In other owners', local-only, or upstream-targeted repositories, use existing tools: Add no test library, model, or proof tool unasked, noting where one would help. Apply " (ref :skill "testing" "Property strength") " everywhere.")
  (section "Failing test first"
    "Reproduce cheap bugs red-first on unfixed code (" (principle "Test-driven development") "; as a property against the unfixed broken variant where properties are default), fix, and verify green while reporting any unobserved red.")
  (section "Pinning behavior before a refactor"
    "Verify observable transition equivalence before and after refactoring (" (principle "Bisimulation") ", " (principle "Characterization test") "; comparing against the original implementation as a reference-model property where properties are default), naming deliberate behavior changes.")
  (section "Testing behavior, not implementation"
    "Assert observable outputs and effects using independent expected values or real consumer parsers, keeping tests behavior-sensitive and structure-insensitive (" (principle "Test Desiderata") ").")
  (section "Designing cases"
    "Partition normal, error, boundary, invariant, omission/null, and adversarial classes (" (principle "Equivalence partitioning") ") with stable case IDs, preserving unrelated records. Use bounded properties under " (ref :skill "testing" "Property strength") ", or check input-transformation invariants via a " (principle "Metamorphic relation") " when no oracle exists.

Assert operation-count growth across three or more input sizes (" (principle "Big O notation") ") rather than noisy wall times, and build declarative outputs to verify removals.")
  (section "Property strength"
    "Count a property, enumeration, exploration, or model check only after three proofs. First, write at least one named broken variant, the simplest implementation that violates only the rule under test (a dropped guard, an off-by-one bound, a skipped cleanup), and observe the property fail on each. Second, record hit counts across dependent input/state classes (" (principle "Equivalence partitioning") "): a state reached zero times is unchecked. Third, drive stateful subjects from preconditions on the model's current state across all legal response/fault interleavings, checking invariants at every state. Single-input domains, constant outputs, and a scripted phase sequence with per-phase expectations are example tests; report domain and depth bounds.")
  (section "Fixtures and doubles"
    "Meet path preconditions with distinct per-branch values, isolate persistence paths and scenario IDs (" (principle "Least common mechanism") "), and restore global state on cleanup. Substitute collaborators only at a production seam (" (principle "Test double") ") that honors the observable contract and matches non-empty production registry entries; otherwise drive real objects.")
  (section "Asynchrony"
    "Send stimuli once and poll authoritative state within a bounded wait (" (principle "Loop variant") "), retrying only when idempotent, deduplicated, or proven unapplied (" (principle "Idempotence") "). Strengthen durability barriers rather than loosening tolerances. Check concurrent shared-object call/return histories against a sequential reference model (" (principle "Linearizability") ").")
  (section "Whether a green suite proves anything"
    "Audit skips, early exits, worker statuses, manifests, and loaded source against pipeline masking. Reject tautologies, echoed inputs, weak substrings, self-derived oracles, and mocked subjects. When practical, apply " (principle "Mutation analysis") " by hand on isolated contract-breaking mutants (mandatory for properties via " (ref :skill "testing" "Property strength") ").")
  (section "Tooling traps"
    "Verify runner config, stale artifacts, port ownership, explicit UI readiness, and real build toolchains (" (principle "Reproducible builds") "), separating missing host prerequisites from project defects."))

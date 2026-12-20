(reference "review/tests"
  :title "Tests"
  "Apply testing (" (principle "Severe testing") "): audit test/CI diffs for dropped assertions, skips, or loosened tolerances. Flag a verification form the testing skill's " (ref :skill "testing" "Choosing the method") " does not select for the repository. That includes example tests where properties are default, missing TLA+/TLC, Lean 4, or `z3`/SMT checks when those rules apply (" (principle "Model checking") ", " (principle "Temporal logic of actions") ", " (principle "Propositions as types") "), and unrequested tools in others' repos.

For properties or state exploration, apply " (ref :skill "testing" "Property strength") ". Flag a property that section calls an example test, a missing broken variant, a broken variant that also breaks rules other than the one under test, and a named state with no reach count or zero hits, plus narrowed domains or depths.")

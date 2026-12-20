(skill "code-design"
  :description "Use when comparing design alternatives or shaping domain state, types, shared state, and idempotent operations before implementation."
  (section "Comparing design shapes"
    "Compare at least two viable shapes on requirements, ownership, failures, and evidence. Give each mutable state one owner (" (principle "DRY") "). Bound each volatile decision inside one module (" (principle "Information hiding") "). Trace real calls and data flows, counting all observable behavior consumers rely on (" (principle "Hyrum's Law") "). Name tradeoffs, unknowns, and a discriminating experiment, preferring the simpler equal shape (" (principle "Occam's razor") ").")
  (section "Types and paths before logic"
    "Define types, entrypoints, data paths, persistence, and outcomes before logic. Specify each operation's precondition, postcondition, invariants, total branch guards (" (principle "Design by Contract") ", " (principle "Weakest precondition") "), and concrete-to-abstract state map (" (principle "Refinement mapping") "); subtypes may only weaken preconditions or strengthen postconditions (" (principle "Liskov substitution principle") "). Assign retry, partial-failure, and recovery owners; an indeterminate outcome never proves non-execution.")
  (section "Modeling the domain"
    "Encode valid states and transitions statically (" (principle "Abstract interpretation") "). " (principle "Make illegal states unrepresentable") ": keep state-specific fields inside their state's variant.")
  (section "Parsing at the boundary"
    (principle "Parse, don't validate") ": return precise domain types at the boundary rather than checked raw copies, applying trust-boundaries for authority.")
  (section "Reader load"
    "Inline single-caller wrappers lacking an independent contract or name. Extract repeated patterns only at the third instance (" (principle "Rule of three") ").")
  (section "Removing code"
    "Inspect history and commit rationale before removing a guard, check, or unused definition, recording why its purpose no longer holds (" (principle "Chesterton's fence") ").")
  (section "Failures"
    "Surface failures immediately instead of masking them behind broad catches, defaults, or fabricated results (" (principle "Fail fast") ").")
  (section "Separating shared state"
    "Partition concurrent writers' state (" (principle "Least common mechanism") ") and merge via one owner. Where sharing is unavoidable, specify serialization, isolation, and crash recovery so readers never see invalid intermediate states. Order events by locks, messages, and joins rather than wall clocks (" (principle "Happens-before") ").")
  (section "Idempotent operations"
    "Derive updates from current observed state so retries converge after interruption or unknown outcomes (" (principle "Idempotence") "). Verify guarantees at the owning endpoints rather than trusting lower-layer retries or checksums (" (principle "End-to-end argument") "). Replace files by writing, validating, and atomically renaming a same-filesystem temp file (" (principle "Atomic transaction") "), defining cleanup and durability."))

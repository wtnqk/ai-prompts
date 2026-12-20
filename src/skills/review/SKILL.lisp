(skill "review"
  :description "Use when reviewing a diff or PR, refuting findings, or triaging review threads and automated comments."
  (section "Reviewer brief"
    "Restate intended behavior from request, commits, and history (examining conflicting interpretations). Dispatch independent reviewers with one lens (" (principle "Separation of concerns") "), false-positive rules, scratch probe directory, required proof tier, and exact base/diff, omitting author reasoning and sibling reports (" (principle "LLM-as-a-judge biases") ").")
  (section "Lenses"
    "Load only touched lens references: "
    (link (:reference "review/correctness") "correctness") ", "
    (link (:reference "review/security") "security") ", "
    (link (:reference "review/performance") "performance") ", "
    (link (:reference "review/tests") "tests") ", "
    (link (:reference "review/docs") "docs") ", "
    (link (:reference "review/infra") "infrastructure") ", "
    (link (:reference "review/design") "design") ", and "
    (link (:reference "review/ui") "ui")
    "; isolate lenses and report applied and excluded scope (" (principle "Separation of concerns") ").")
  (section "Proof tiers"
    "1: assertion; 2: `file:line`; 3: reachable failure trace (" (principle "Weakest precondition") "); 4: executed code/test proof; 5: live app reproduction. Critical/important correctness, security, and data findings require tier >=4 (command, actual, expected; read-only reviewers return commands), downgrading report status at most to warning as `Unproven` when lacking proof. Design, consistency, and docs need tier >=2. Prove 1-2 key safety premises (" (principle "Severe testing") ") and record non-defects as `Cleared`.")
  (section "What not to flag"
    "Report only actionable, evidenced regressions (" (principle "Maxim of Quantity") "); omit pre-existing defects, valid behavior, linter-caught or suppressed items, and style preferences. Zero findings is valid.")
  (section "Refutation"
    "Have a fresh checker rerun each critical/important proof command against stated intent (" (principle "Falsifiability") "), retaining reproducing intent violations and recording counterevidence or tier-2 design/doc checks otherwise.")
  (section "Merging and counting findings"
    "Deduplicate shared root causes keeping original IDs (" (principle "DRY") "), and report counts raised, dismissed by refutation, and moved to Unproven per lens (including 0).")
  (section "Pre-existing versus introduced"
    "Compare head against merge base (" (principle "Method of difference") "): unchanged base defects go to gaps without affecting status, whereas copied defects or newly exposed paths count as findings.")
  (section "Triage of review threads and bot findings"
    "Mark each open item `fix`, evidenced `dismiss`, or `ask` (sent back to parent), routing sensitive auth, security, privacy, data-migration, idempotency, and concurrency threads to full examination (" (principle "Fail-safe defaults") ").")
  (section "Comment review"
    "Follow " (ref :instructions "main" "output_discipline") " (" (principle "DRY") "), fixing code defects behind workaround notes while keeping necessary external-constraint notes.")
  (section "Code tells"
    "Flag unreachable guards, catch-and-rethrow, single-case abstractions (" (principle "YAGNI") "), signature-restating docstrings, placeholders, unproved casts, and dead shims after tracing callers and test seams. Preserve fail-closed boundary checks (" (principle "Complete mediation") ") and untouched rationale comments (" (ref :skill "review" "Comment review") ").")
  (section "Cleaning a diff before review"
    "Audit changed hunks against merge base for code tells (" (principle "Lehman's laws") "), fixing in-scope defects and reporting others.")
  (section "Limits of same-model review"
    "Fresh context cuts anchoring, but same-model refuters share blind spots and self-enhancement bias (" (principle "LLM-as-a-judge biases") "); record that gap when applicable."))

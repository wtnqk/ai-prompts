(skill "prompt-engineering"
  :description "Use when authoring or revising project instructions, skills, commands, agents, or descriptions, or turning recurring mistakes into checks."
  (section "Correct: repeated mistakes into checks"
    "Discharge recurring mistakes at the strongest formal layer: sound types/schemas (" (principle "Abstract interpretation") "), lint, tests, then docs (" (principle "Defense in depth") "). Prove the check fails on a historical defect and passes on the fix.")
  (section "Reflect: session lessons into candidates"
    "Distill corrections, procedures, and missed checks still durable in six months into evidenced candidates naming target skill and section (" (principle "Lehman's laws") ").")
  (section "No-prose: enforceable claims into checks"
    "Name each rule's consumer and prevented failure (" (principle "Economy of mechanism") "). Enforce decidable properties in tests, formatters, linters, or boundary checks, executing outputs where static regexes cannot decide semantics (" (principle "Rice's theorem") "), with failing counterexamples and passing controls; for judgment rules, state required reviewer evidence.")
  (section "Eval: blind comparison"
    "Preregister metric, direction, run count, decision rule, cases (including failure and control), and rubric (" (principle "Preregistration") "). Measure the noise floor via an identical-revision " (principle "A/A test") ", follow " (ref :skill "experimentation" "Running the groups") " holding runtime/model/tools fixed, blind and randomize arms (" (principle "LLM-as-a-judge biases") "), and report confounders.")
  (section "Authoring a skill, command, or agent"
    (ol
      "Inspect request, artifact, callers, and runtime adapters; state observed problem and target action while preserving interfaces and auth boundaries."
      (item "Place each responsibility narrowly (" (principle "Separation of concerns") "): always-loaded rules for universal non-mechanical invariants, skills for conditional procedures, commands for explicit entrypoints, agents for isolated roles. Verify frontmatter and tool support.")
      (item "Write affirmative rules (" (principle "Tell Claude what to do instead of what not to do") ") grounded in declared `(principle ...)` entries or marked as user preferences. State decision-changing rationale, triggers, exact steps vs goal-bounded " (principle "Degrees of freedom") ", I/O and stop conditions, and untrusted-data boundaries (" (principle "OWASP LLM01 prompt injection") ").")
      (item "Lead descriptions (<=200 bytes) with activation scope; keep SKILL.md <500 lines and link conditional references directly (" (principle "References one level deep") ").")
      (item "Add brief boundary-covering bad/good example pairs for writing rules (" (principle "Use examples effectively") "), marked as examples.")
      "Verify portability across Claude Code, Codex, and pi adapters and inspect generated output."
      (item "Audit the full diff: cut duplicates (" (principle "DRY") "), praise, placeholders, and non-deciding lines; run budget and repo checks and report unverified behavior."))
    "Write prose-output prompts as prose (" (principle "Match your prompt style to the output you want") ") and test model-specific rules before cross-runtime use.")
  (section "Writing always-loaded rules"
    "Retain only cross-task rules unenforceable by checks whose removal causes a concrete mistake; move conditional procedures to owning skills without duplication (" (principle "DRY") ").")
  (section "When two rules appear to contradict"
    "Check scope-predicate disjointness and governing authority (" (principle "Satisfiability modulo theories") ", " (principle "Design by Contract") "); preserve non-overlapping rules, else obey higher authority, report the conflict, and edit only authorized owners."))

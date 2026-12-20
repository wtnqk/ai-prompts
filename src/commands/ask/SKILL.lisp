(command "ask"
  :targets ("claude-code" "codex" "pi" "dsh" "antigravity")
  :argument-hint "[question]"
  :description "Answer a question about the repository or diagnose a reported failure from evidence. Use when the user asks how or why something works or wants a root cause; read-only."
  "Answer from evidence without modifying files, VCS, or memory (" (principle "Command-Query Separation") "); return memory candidates instead."
  (section "Choose the method"
    "Follow investigation at the depth " (ref :skill "investigation" "Rigor tiers") " sets:"
    (ul
      (item "Current behavior: " (ref :skill "investigation" "Explaining how code works") ".")
      (item "Historical rationale: " (ref :skill "investigation" "Answering why from history") ".")
      (item "Failure root cause: " (ref :skill "investigation" "Diagnosing a failure") " plus " (ref :command "ask" "Diagnosis") ".")
      (item "Adoption, release, or tradeoff decisions: state criteria first, compare status quo and at least one alternative, attack the leading premise (" (ref :skill "investigation" "Attacking the premise") "), and report surviving counter-arguments and assumed constraints."))
    "Separate source facts from assumptions and judgments (" (principle "ICD 203 analytic standards") "). Keep unread runtime claims inferred unless cheaply probed in scratch. Before claiming absence, follow " (ref :skill "investigation" "Tracing registration before concluding absence") " (" (principle "Closed-world assumption") "); for external contracts, follow " (ref :skill "investigation" "Checking external claims") ".")
  (section "Diagnosis"
    (ol
      (item "Verify the executed binary or module path, build identity, and hash match current source across caches and containers (" (principle "Reproducible builds") "); stop and report mismatches.")
      (item "Reproduce in external scratch space; declare a cause established only when toggling it alone flips the outcome (" (principle "Method of difference") ").")
      (item "Derive reachability backwards (" (principle "Weakest precondition") ") and separate competing causes with a discriminating probe (" (principle "Strong inference") ", " (principle "Falsifiability") ").")
      "List every other site sharing the mechanism and recommend a fix with risks without applying it.")
    "Treat unusable delegated responses as gaps, never negative findings."))

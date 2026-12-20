(instructions "runtime-all"
  :targets ("codex" "pi" "dsh" "antigravity")
  (section "runtime_adapter"
    "Map Claude Code mechanisms through the next section's runtime equivalents by intent (" (principle "Adapter pattern") "), enforcing " (ref :instructions "main" "hard_rules") " yourself whenever a runtime lacks guard hooks (" (principle "Complete mediation") "). User instructions override conflicting skill rules."))

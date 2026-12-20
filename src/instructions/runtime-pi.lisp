(instructions "runtime-pi"
  :targets ("pi")
  (section "pi_runtime_adapter"
    (ul (item "pi runs without guard hooks or subagent isolation (" (principle "Economy of mechanism") ")."))
    (section "Tool mapping"
      "Report unrun independent or external checks explicitly (" (principle "Maxim of Quality") "):"
      (table :columns ("Claude Code mechanism" "pi equivalent")
        (row "Agent tool / sub-agents / subagent_type" "None; run locally and report unrun independent reviews.")
        (row "AskUserQuestion" "Ask a concise blocking question in the reply and stop.")
        (row "Skill tool" "`read` SKILL.md from the system prompt list (`/skill:<name>` forces one).")
        (row "Bash / run_in_background" "`bash`; detach long jobs, record PID/log, and check before finishing.")
        (row "Read / Edit / Write" "`read`, `edit`, `write`, or aitools via `bash`.")
        (row "WebSearch / WebFetch, Playwright MCP, gbrain MCP" "Unavailable; report gaps and return memory candidates.")))))

(instructions "runtime-codex"
  :targets ("codex")
  (section "codex_runtime_adapter"
    (ul (item "Bind Claude-only mechanisms to native Codex primitives (" (principle "Information hiding") ")."))
    (section "Tool mapping"
      "Never emulate unavailable role restrictions (" (principle "Fail-safe defaults") "):"
      (table :columns ("Claude Code mechanism" "Codex equivalent")
        (row "Agent tool / sub-agents / subagent_type"
             "`spawn_agent` + `wait_agent` (`send_message`, `followup_task`, `list_agents`, `interrupt_agent`); else run locally and report the gap.")
        (row "AskUserQuestion" "`request_user_input` when permitted, else a concise blocking question.")
        (row "run_in_background" "`exec_command`, polling its session ID via `write_stdin` or `wait` before finishing.")
        (row "Bash / Read" (cell "`exec_command`; follow " (ref :instructions "main" "environment_facts") " for file reads/searches."))
        (row "Edit / Write" "`apply_patch` or aitools write.")
        (row "WebSearch / WebFetch" "`web.run` for current external facts.")
        (row "Reading an image" "`view_image`.")
        (row "Playwright MCP" "Playwright MCP.")))
    (section "aitools forms"
      "Pass positional patterns/paths and exact guards; grep, find, and sed flags are rejected (" (principle "Poka-yoke") "):"
      (table :columns ("Task" "Form")
        (row "Read lines" "`aitools read <path> --range S:E --max-lines N` (no `--limit`, `--start-line`, `--offset`)")
        (row "List files" "`aitools find '<glob or substring>' [dir] --depth N --type file` (no `--name`, `--pattern`, `--max-depth`)")
        (row "Search" "`aitools search '<regex>' [path...] --glob '<glob>' --limit N`")
        (row "Replace" "`aitools replace '<regex>' '<replacement>' <path> --expect-count N`; `--fixed` literal, `--dry-run` reports N (no `--old`, `--new`, `--pattern`)")))))

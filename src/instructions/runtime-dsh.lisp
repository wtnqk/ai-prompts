(instructions "runtime-dsh"
  :targets ("dsh")
  (section "dsh_runtime_adapter"
    (ul
      (item "The zsh rule in " (ref :instructions "main" "environment_facts") " covers Claude Code and Codex only: dsh's `bash` tool runs `bash -c`, and every `bash` call requires its `description` argument (" (principle "Design by Contract") ").")
      (item "dsh has no `ALLOW_DESTRUCTIVE_GIT=1` override: a `PreToolUse` guard blocks destructive `git`/`jj` commands and secret paths on `bash`, `read`, `write`, and `edit` (" (principle "Complete mediation") "); follow " (ref :instructions "main" "hard_rules") " when blocked.")
      (item "Dispatch named roles via `subagent` or `subagent_fork` with bounded scope (" (principle "Principle of least privilege") "), mapping `AskUserQuestion` to `ask_user_question`, `WebSearch`/`WebFetch` to `web_search`/`web_fetch`, and `Read`/`Write`/`Edit` to `read`/`write`/`edit`."))))

(command "execute"
  :targets ("claude-code" "codex" "pi" "dsh" "antigravity")
  :argument-hint "[task-description]"
  :description "Implement a task and verify it. Use when the scope is understood."
  :claude-code (("disable-model-invocation" :true))
  :codex (("policy" (("allow_implicit_invocation" :false))))
  :pi (("disable-model-invocation" :true))
  "Follow implementation to build, verify (" (principle "Severe testing") "), and land the task per " (ref :instructions "main" "hard_rules") ".")

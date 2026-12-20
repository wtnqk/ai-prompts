(instructions "runtime-antigravity"
  :targets ("antigravity")
  (section "antigravity_runtime_adapter"
    (ul
      (item "Antigravity installs no guard hook (" (principle "Defense in depth") "); delegate roles with explicit scope or run locally and report unrun checks.")
      (item "gbrain, context7, and Playwright MCP are unconfigured; report skipped lookups and return memory candidates without writing (" (principle "Command-Query Separation") ")."))))

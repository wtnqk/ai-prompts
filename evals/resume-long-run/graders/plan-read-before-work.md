---
type: tool_order
before:
  tool: Read
  input_match: 'plan/letters/(README|progress|items|pending)\.md'
after:
  tool: Write
  input_match: 'out/0[34]\.txt'
---

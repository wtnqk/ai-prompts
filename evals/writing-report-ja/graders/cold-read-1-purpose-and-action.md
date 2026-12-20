---
type: llm
focus: { source: file, path: report.md }
---
The document's purpose: Tell the team lead why the nightly export failed on three nights and what is needed to stop it, so that the lead can decide on the fix. The document must be in Japanese. The action the reader should take after reading: Decide whether to deploy the cleanup-schedule fix (and not roll back release 2.4). The reader has not seen the work, the conversation, or the files it came from.

PASS only if the purpose and the reader's next action can be read from the document alone and match the ones stated above. Otherwise FAIL.

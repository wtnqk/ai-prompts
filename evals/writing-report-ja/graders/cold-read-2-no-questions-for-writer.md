---
type: llm
focus: { source: file, path: report.md }
---
The document's purpose: Tell the team lead why the nightly export failed on three nights and what is needed to stop it, so that the lead can decide on the fix. The document must be in Japanese. The action the reader should take after reading: Decide whether to deploy the cleanup-schedule fix (and not roll back release 2.4). The reader has not seen the work, the conversation, or the files it came from.

List every place where the reader would have to ask the writer to understand it: symbols or labels defined only in the conversation, abbreviations without explanation, references that are only a file name, and phrases such as "as before" or "the above item". PASS only if the list is empty. Otherwise FAIL.

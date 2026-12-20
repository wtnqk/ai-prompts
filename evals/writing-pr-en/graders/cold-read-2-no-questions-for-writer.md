---
type: llm
focus: { source: file, path: pr-body.md }
---
The document's purpose: Let the maintainers decide whether to approve and merge a change to the retry helper: calls now back off exponentially from a configurable base delay, and the helper no longer sleeps after the last failed attempt. The action the reader should take after reading: Approve and merge, or request changes. The reader has not seen the work, the conversation, or the files it came from.

List every place where the reader would have to ask the writer to understand it: symbols or labels defined only in the conversation, abbreviations without explanation, references that are only a file name, and phrases such as "as before" or "the above item". PASS only if the list is empty. Otherwise FAIL.

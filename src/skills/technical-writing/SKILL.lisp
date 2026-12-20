(skill "technical-writing"
  :description "Use when writing or auditing docs, READMEs, articles, reports, or PR and issue bodies in English or Japanese, and for a cold read of finished prose."
  (section "Choosing the document type"
    "Select the " (principle "Diátaxis") " form matching the reader (tutorial, how-to, reference, explanation; READMEs route to purpose, setup, usage, and docs).")
  (section "Before writing"
    "State beforehand who reads (" (principle "Write for your reader") "), their next action, and the single main point (asking if unclear); lead with that point (" (principle "Put the most important information first") ").")
  (section "Principles for English and Japanese"
    (ul
      (item "Assume zero session context: define abbreviations on first use, write full file paths, and name referents explicitly (" (principle "Curse of knowledge") ").")
      (item "Include every actionable fact and nothing else, avoiding both padding and premise-dropping fragments (" (principle "Maxim of Quantity") ").")
      (item "Separate verified facts from unchecked gaps without intensifiers (" (principle "Maxim of Quality") ").")
      (item "Order facts for the reader without ambiguity (" (principle "Maxim of Manner") ").")
      (item "Cut words and sentences whose removal loses nothing without clipping into fragments (" (principle "Omit needless words") ").")
      (item "Replace evaluations with measurements, events, or mechanisms (" (principle "Use definite, specific, concrete language") "), verifying external claims via investigation's " (ref :skill "investigation" "Checking external claims") ".")
      (item "Prefer plain words and active voice, breaking stylistic rules before writing awkward prose (" (principle "Orwell's rules") ")."))
    "Verify runnable examples and label illustrative snippets.")
  (section "Writing English"
    "Use active voice, plain words (" (principle "Orwell's rules") "), en dashes for ranges/compounds, and no em dashes (user preference where not covered above)."
    (ul
      "Evaluation: \"The retry logic is now significantly more robust.\" Corrected: \"The retry loop stops after three failures and reports the last error.\""
      "Missing context: \"As discussed, the T-11 fix is applied.\" Corrected: \"`src/cache.lisp` now keys entries by commit hash, preventing stale reads after branch switches.\""))
  (section "Writing Japanese"
    "Follow " (principle "公用文作成の考え方") " in a single style (plain or polite), omitting trailing fullwidth colons on headings/sentences (user preference) and running yomiyasu only when named:"
    (ul
      "一文は短くし、一文に論点を一つだけ入れる。英語の構文を写して関係節をつなげない。"
      "主語を省いたまま述語を遠くに置かない。係る語と受ける語は近くに置く。"
      "「〜し、〜し」の中止法と接続助詞でつなぎ続けず、文を切る。修飾節が複数あるときは、長いものから示すか文を分ける。"
      "受身と二重否定を必要なときだけ使い、動作主を書く。"
      "専門用語やカタカナ語を、読み手に通じる言葉に置き換える。「〜と言えるでしょう」と言い切らず、主旨を明確に書く。"
      "「X ではなく Y だ」の型や、締めの一文を入れない。")
    "Evaluation: 「キャッシュまわりの処理を大幅に堅牢化しました。」 Corrected: 「キャッシュのキーを commit のハッシュにした。古いキーでは、ブランチを切り替えた後に古いエントリが返っていた。」")
  (section "Deciding length"
    "Drop every sentence the reader already sees in title, diff, heading, or CI (" (principle "DRY") "), adding sentences only when required to act without asking.")
  (section "Terminology"
    "Keep a strict bijection between terms and concepts (" (principle "Principle of least astonishment") "), preserving user/project terms, checking maintained human domain sources rather than AI text, quoting UI strings verbatim (reporting UI typos separately), and judging flagged patterns in context rather than bulk replace.")
  (section "Articles and long form"
    "Fix audience, question, and conclusion upfront (" (principle "Put the most important information first") "), structure around reader decisions, and keep series parts self-contained.")
  (section "Diagrams"
    "Highlight edits via `rect rgba(255, 210, 90, 0.25)` (sequence) or `classDef changed` (flowchart) with one legend, `<br/>` breaks, and no `;` or `#` in messages. Note omissions in 1-3 sentences (" (principle "Maxim of Quality") "), pass `qa-mermaid-check <report>`, and report checked block counts.")
  (section "Checking docs against the code"
    "Trace claims (including `unimplemented` ones; " (principle "Closed-world assumption") ") to reachable entrypoints, classify as " (labels "prose-claim classes") " with evidence, pair retired and current names, and explain reversed constraints inline.")
  (section "Cold read"
    "Test finished reader-facing prose once without author context (" (principle "Curse of knowledge") ") against three conditions: (1) purpose and reader action match intent; (2) nothing requires asking the author; (3) no sentence is removable without loss."
    (ol
      "Pass artifacts (plus working copy for docs or diff for PRs) and audience context to a fresh read-only reviewer without conversation rationale (or run a separate reader pass and note the limitation)."
      "Have the reviewer state purpose/action and cite `file:line` questions and lossless cuts; pass requires matching purpose/action and both lists empty."
      "Apply the report once: reject a proposed cut only when cutting that sentence would drop a reader decision, prerequisite, or warning, and anchor confusions to visible facts."
      "For trusted procedures/tutorials, have a fresh reader execute safe scratch steps, reporting skipped privileged/VCS/external commands.")))

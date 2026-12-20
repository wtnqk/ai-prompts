---
name: technical-writing
description: Use when writing or auditing docs, READMEs, articles, reports, or PR and issue bodies in English or Japanese, and for a cold read of finished prose.
---

## Choosing the document type

Select the [Diátaxis](https://diataxis.fr/) form matching the reader (tutorial, how-to, reference, explanation; READMEs route to purpose, setup, usage, and docs).

## Before writing

State beforehand who reads ([Write for your reader](https://digital.gov/guides/plain-language/principles/write-for-reader)), their next action, and the single main point (asking if unclear); lead with that point ([Put the most important information first](https://digital.gov/guides/plain-language/principles/organize)).

## Principles for English and Japanese

- Assume zero session context: define abbreviations on first use, write full file paths, and name referents explicitly ([Curse of knowledge](https://developers.google.com/tech-writing/one/audience)).
- Include every actionable fact and nothing else, avoiding both padding and premise-dropping fragments ([Maxim of Quantity](https://plato.stanford.edu/entries/implicature/)).
- Separate verified facts from unchecked gaps without intensifiers ([Maxim of Quality](https://plato.stanford.edu/entries/implicature/)).
- Order facts for the reader without ambiguity ([Maxim of Manner](https://plato.stanford.edu/entries/implicature/)).
- Cut words and sentences whose removal loses nothing without clipping into fragments ([Omit needless words](https://www.gutenberg.org/cache/epub/37134/pg37134.txt)).
- Replace evaluations with measurements, events, or mechanisms ([Use definite, specific, concrete language](https://www.gutenberg.org/cache/epub/37134/pg37134.txt)), verifying external claims via investigation's "Checking external claims".
- Prefer plain words and active voice, breaking stylistic rules before writing awkward prose ([Orwell's rules](https://www.orwellfoundation.com/the-orwell-foundation/orwell/essays-and-other-works/politics-and-the-english-language/)).

Verify runnable examples and label illustrative snippets.

## Writing English

Use active voice, plain words ([Orwell's rules](https://www.orwellfoundation.com/the-orwell-foundation/orwell/essays-and-other-works/politics-and-the-english-language/)), en dashes for ranges/compounds, and no em dashes (user preference where not covered above).

- Evaluation: "The retry logic is now significantly more robust." Corrected: "The retry loop stops after three failures and reports the last error."
- Missing context: "As discussed, the T-11 fix is applied." Corrected: "`src/cache.lisp` now keys entries by commit hash, preventing stale reads after branch switches."

## Writing Japanese

Follow [公用文作成の考え方](https://www.bunka.go.jp/seisaku/bunkashingikai/kokugo/hokoku/pdf/93651301_01.pdf) in a single style (plain or polite), omitting trailing fullwidth colons on headings/sentences (user preference) and running yomiyasu only when named:

- 一文は短くし、一文に論点を一つだけ入れる。英語の構文を写して関係節をつなげない。
- 主語を省いたまま述語を遠くに置かない。係る語と受ける語は近くに置く。
- 「〜し、〜し」の中止法と接続助詞でつなぎ続けず、文を切る。修飾節が複数あるときは、長いものから示すか文を分ける。
- 受身と二重否定を必要なときだけ使い、動作主を書く。
- 専門用語やカタカナ語を、読み手に通じる言葉に置き換える。「〜と言えるでしょう」と言い切らず、主旨を明確に書く。
- 「X ではなく Y だ」の型や、締めの一文を入れない。

Evaluation: 「キャッシュまわりの処理を大幅に堅牢化しました。」 Corrected: 「キャッシュのキーを commit のハッシュにした。古いキーでは、ブランチを切り替えた後に古いエントリが返っていた。」

## Deciding length

Drop every sentence the reader already sees in title, diff, heading, or CI ([DRY](https://www.artima.com/articles/orthogonality-and-the-dry-principle)), adding sentences only when required to act without asking.

## Terminology

Keep a strict bijection between terms and concepts ([Principle of least astonishment](https://en.wikipedia.org/wiki/Principle_of_least_astonishment)), preserving user/project terms, checking maintained human domain sources rather than AI text, quoting UI strings verbatim (reporting UI typos separately), and judging flagged patterns in context rather than bulk replace.

## Articles and long form

Fix audience, question, and conclusion upfront ([Put the most important information first](https://digital.gov/guides/plain-language/principles/organize)), structure around reader decisions, and keep series parts self-contained.

## Diagrams

Highlight edits via `rect rgba(255, 210, 90, 0.25)` (sequence) or `classDef changed` (flowchart) with one legend, `<br/>` breaks, and no `;` or `#` in messages. Note omissions in 1-3 sentences ([Maxim of Quality](https://plato.stanford.edu/entries/implicature/)), pass `qa-mermaid-check <report>`, and report checked block counts.

## Checking docs against the code

Trace claims (including `unimplemented` ones; [Closed-world assumption](https://plato.stanford.edu/entries/logic-nonmonotonic/)) to reachable entrypoints, classify as confirmed, over-claimed, under-claimed, wrong mechanism, or unresolved with evidence, pair retired and current names, and explain reversed constraints inline.

## Cold read

Test finished reader-facing prose once without author context ([Curse of knowledge](https://developers.google.com/tech-writing/one/audience)) against three conditions: (1) purpose and reader action match intent; (2) nothing requires asking the author; (3) no sentence is removable without loss.

1. Pass artifacts (plus working copy for docs or diff for PRs) and audience context to a fresh read-only reviewer without conversation rationale (or run a separate reader pass and note the limitation).
2. Have the reviewer state purpose/action and cite `file:line` questions and lossless cuts; pass requires matching purpose/action and both lists empty.
3. Apply the report once: reject a proposed cut only when cutting that sentence would drop a reader decision, prerequisite, or warning, and anchor confusions to visible facts.
4. For trusted procedures/tutorials, have a fresh reader execute safe scratch steps, reporting skipped privileged/VCS/external commands.

---
name: review
description: Use when reviewing a diff or PR, refuting findings, or triaging review threads and automated comments.
---

## Reviewer brief

Restate intended behavior from request, commits, and history (examining conflicting interpretations). Dispatch independent reviewers with one lens ([Separation of concerns](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD447.html)), false-positive rules, scratch probe directory, required proof tier, and exact base/diff, omitting author reasoning and sibling reports ([LLM-as-a-judge biases](https://arxiv.org/abs/2306.05685)).

## Lenses

Load only touched lens references: [correctness](references/correctness.md), [security](references/security.md), [performance](references/performance.md), [tests](references/tests.md), [docs](references/docs.md), [infrastructure](references/infra.md), [design](references/design.md), and [ui](references/ui.md); isolate lenses and report applied and excluded scope ([Separation of concerns](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD447.html)).

## Proof tiers

1: assertion; 2: `file:line`; 3: reachable failure trace ([Weakest precondition](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD472.html)); 4: executed code/test proof; 5: live app reproduction. Critical/important correctness, security, and data findings require tier >=4 (command, actual, expected; read-only reviewers return commands), downgrading report status at most to warning as `Unproven` when lacking proof. Design, consistency, and docs need tier >=2. Prove 1-2 key safety premises ([Severe testing](https://errorstatistics.com/2018/10/16/tour-guide-mementos-excursion-1-tour-i-of-how-to-get-beyond-the-statistics-wars/)) and record non-defects as `Cleared`.

## What not to flag

Report only actionable, evidenced regressions ([Maxim of Quantity](https://plato.stanford.edu/entries/implicature/)); omit pre-existing defects, valid behavior, linter-caught or suppressed items, and style preferences. Zero findings is valid.

## Refutation

Have a fresh checker rerun each critical/important proof command against stated intent ([Falsifiability](https://plato.stanford.edu/entries/popper/)), retaining reproducing intent violations and recording counterevidence or tier-2 design/doc checks otherwise.

## Merging and counting findings

Deduplicate shared root causes keeping original IDs ([DRY](https://www.artima.com/articles/orthogonality-and-the-dry-principle)), and report counts raised, dismissed by refutation, and moved to Unproven per lens (including 0).

## Pre-existing versus introduced

Compare head against merge base ([Method of difference](https://www.gutenberg.org/cache/epub/27942/pg27942.txt)): unchanged base defects go to gaps without affecting status, whereas copied defects or newly exposed paths count as findings.

## Triage of review threads and bot findings

Mark each open item `fix`, evidenced `dismiss`, or `ask` (sent back to parent), routing sensitive auth, security, privacy, data-migration, idempotency, and concurrency threads to full examination ([Fail-safe defaults](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)).

## Comment review

Follow "output_discipline" ([DRY](https://www.artima.com/articles/orthogonality-and-the-dry-principle)), fixing code defects behind workaround notes while keeping necessary external-constraint notes.

## Code tells

Flag unreachable guards, catch-and-rethrow, single-case abstractions ([YAGNI](https://en.wikipedia.org/wiki/You_aren%27t_gonna_need_it)), signature-restating docstrings, placeholders, unproved casts, and dead shims after tracing callers and test seams. Preserve fail-closed boundary checks ([Complete mediation](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)) and untouched rationale comments ("Comment review").

## Cleaning a diff before review

Audit changed hunks against merge base for code tells ([Lehman's laws](https://users.ece.utexas.edu/~perry/education/SE-Intro/lehman.pdf)), fixing in-scope defects and reporting others.

## Limits of same-model review

Fresh context cuts anchoring, but same-model refuters share blind spots and self-enhancement bias ([LLM-as-a-judge biases](https://arxiv.org/abs/2306.05685)); record that gap when applicable.

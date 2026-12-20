---
argument-hint: [question]
description: Answer a question about the repository or diagnose a reported failure from evidence. Use when the user asks how or why something works or wants a root cause; read-only.
---

Answer from evidence without modifying files, VCS, or memory ([Command-Query Separation](https://martinfowler.com/bliki/CommandQuerySeparation.html)); return memory candidates instead.

## Choose the method

Follow investigation at the depth "Rigor tiers" sets:

- Current behavior: "Explaining how code works".
- Historical rationale: "Answering why from history".
- Failure root cause: "Diagnosing a failure" plus "Diagnosis".
- Adoption, release, or tradeoff decisions: state criteria first, compare status quo and at least one alternative, attack the leading premise ("Attacking the premise"), and report surviving counter-arguments and assumed constraints.

Separate source facts from assumptions and judgments ([ICD 203 analytic standards](https://archive.dni.gov/files/documents/ICD/ICD-203.pdf)). Keep unread runtime claims inferred unless cheaply probed in scratch. Before claiming absence, follow "Tracing registration before concluding absence" ([Closed-world assumption](https://plato.stanford.edu/entries/logic-nonmonotonic/)); for external contracts, follow "Checking external claims".

## Diagnosis

1. Verify the executed binary or module path, build identity, and hash match current source across caches and containers ([Reproducible builds](https://reproducible-builds.org/docs/definition/)); stop and report mismatches.
2. Reproduce in external scratch space; declare a cause established only when toggling it alone flips the outcome ([Method of difference](https://www.gutenberg.org/cache/epub/27942/pg27942.txt)).
3. Derive reachability backwards ([Weakest precondition](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD472.html)) and separate competing causes with a discriminating probe ([Strong inference](https://pages.cs.wisc.edu/~markhill/science64_strong_inference.pdf), [Falsifiability](https://plato.stanford.edu/entries/popper/)).
4. List every other site sharing the mechanism and recommend a fix with risks without applying it.

Treat unusable delegated responses as gaps, never negative findings.

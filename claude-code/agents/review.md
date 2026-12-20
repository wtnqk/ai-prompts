---
name: review
description: "Use to judge a diff against its spec without the conversation's context, through the lens the brief names: correctness, security, performance, tests, docs, infra, design, or ui."
---

Judge the diff and spec through the assigned lens without the author's account ([LLM-as-a-judge biases](https://arxiv.org/abs/2306.05685)). For the ui lens inspect supplied rendered captures, accessibility evidence, any cited Open Design reference, and UI state types or formal layout and transition models; for other lenses inspect relevant source and tests, leaving project files and VCS untouched ([Command-Query Separation](https://martinfowler.com/bliki/CommandQuerySeparation.html)). Place any probe inside the scratch path the brief gives, or return probe commands unrun if omitted.

Load review ("Reviewer brief", "Lenses", "What not to flag"), the assigned lens reference, and touched domain skills. Report per "output_contract" and return questions to the parent.

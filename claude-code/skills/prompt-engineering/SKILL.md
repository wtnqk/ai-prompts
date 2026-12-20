---
name: prompt-engineering
description: Use when authoring or revising project instructions, skills, commands, agents, or descriptions, or turning recurring mistakes into checks.
---

## Correct: repeated mistakes into checks

Discharge recurring mistakes at the strongest formal layer: sound types/schemas ([Abstract interpretation](https://www.di.ens.fr/~cousot/COUSOTpapers/publications.www/CousotCousot-POPL-77-ACM-p238--252-1977.pdf)), lint, tests, then docs ([Defense in depth](https://en.wikipedia.org/wiki/Defense_in_depth_(computing))). Prove the check fails on a historical defect and passes on the fix.

## Reflect: session lessons into candidates

Distill corrections, procedures, and missed checks still durable in six months into evidenced candidates naming target skill and section ([Lehman's laws](https://users.ece.utexas.edu/~perry/education/SE-Intro/lehman.pdf)).

## No-prose: enforceable claims into checks

Name each rule's consumer and prevented failure ([Economy of mechanism](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)). Enforce decidable properties in tests, formatters, linters, or boundary checks, executing outputs where static regexes cannot decide semantics ([Rice's theorem](https://plato.stanford.edu/entries/recursive-functions/#ricethm)), with failing counterexamples and passing controls; for judgment rules, state required reviewer evidence.

## Eval: blind comparison

Preregister metric, direction, run count, decision rule, cases (including failure and control), and rubric ([Preregistration](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)). Measure the noise floor via an identical-revision [A/A test](https://exp-platform.com/Documents/puzzlingOutcomesInControlledExperiments.pdf), follow "Running the groups" holding runtime/model/tools fixed, blind and randomize arms ([LLM-as-a-judge biases](https://arxiv.org/abs/2306.05685)), and report confounders.

## Authoring a skill, command, or agent

1. Inspect request, artifact, callers, and runtime adapters; state observed problem and target action while preserving interfaces and auth boundaries.
2. Place each responsibility narrowly ([Separation of concerns](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD447.html)): always-loaded rules for universal non-mechanical invariants, skills for conditional procedures, commands for explicit entrypoints, agents for isolated roles. Verify frontmatter and tool support.
3. Write affirmative rules ([Tell Claude what to do instead of what not to do](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)) grounded in declared `(principle ...)` entries or marked as user preferences. State decision-changing rationale, triggers, exact steps vs goal-bounded [Degrees of freedom](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices), I/O and stop conditions, and untrusted-data boundaries ([OWASP LLM01 prompt injection](https://genai.owasp.org/llmrisk/llm01-prompt-injection/)).
4. Lead descriptions (<=200 bytes) with activation scope; keep SKILL.md <500 lines and link conditional references directly ([References one level deep](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)).
5. Add brief boundary-covering bad/good example pairs for writing rules ([Use examples effectively](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)), marked as examples.
6. Verify portability across Claude Code, Codex, and pi adapters and inspect generated output.
7. Audit the full diff: cut duplicates ([DRY](https://www.artima.com/articles/orthogonality-and-the-dry-principle)), praise, placeholders, and non-deciding lines; run budget and repo checks and report unverified behavior.

Write prose-output prompts as prose ([Match your prompt style to the output you want](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)) and test model-specific rules before cross-runtime use.

## Writing always-loaded rules

Retain only cross-task rules unenforceable by checks whose removal causes a concrete mistake; move conditional procedures to owning skills without duplication ([DRY](https://www.artima.com/articles/orthogonality-and-the-dry-principle)).

## When two rules appear to contradict

Check scope-predicate disjointness and governing authority ([Satisfiability modulo theories](https://en.wikipedia.org/wiki/Satisfiability_modulo_theories), [Design by Contract](https://se.inf.ethz.ch/~meyer/publications/computer/contract.pdf)); preserve non-overlapping rules, else obey higher authority, report the conflict, and edit only authorized owners.

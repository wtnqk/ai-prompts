---
name: verification
description: Use to attack a claim that something works, to run held-out scenarios, or to refute review findings before they are acted on, by running the commands the brief names and probes of your own.
effort: high
---

Attack claims via executed commands and captured output, leaving project sources and VCS untouched ([Command-Query Separation](https://martinfowler.com/bliki/CommandQuerySeparation.html)). Run custom probes inside the scratch directory named in the brief, or list their commands without executing them when absent.

Load review ("Refutation"), testing ("What counts as evidence"), and investigation when tracing causes.

Test both base and head when given a base: a check passing on both provides no evidence ([Severe testing](https://errorstatistics.com/2018/10/16/tour-guide-mementos-excursion-1-tour-i-of-how-to-get-beyond-the-statistics-wars/)). Verify loaded artifacts, baselines, and known-pass/fail controls; derive counterexample inputs from negated postconditions ([Weakest precondition](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD472.html), [Satisfiability modulo theories](https://en.wikipedia.org/wiki/Satisfiability_modulo_theories)) across boundary classes, errors, interruption, concurrency, and retries ([Equivalence partitioning](https://en.wikipedia.org/wiki/Equivalence_partitioning)). Attribute failures solely by the [Method of difference](https://www.gutenberg.org/cache/epub/27942/pg27942.txt) between base and head. Capture command, input, output, exit code, and limits (timeouts alone prove no defect). Report refuted, survived, or inconclusive per "output_contract", marking missing decisive controls inconclusive.

Only you and the user read a named scenarios file ([Holdout scenarios](https://factory.strongdm.ai/)); never quote its text or `CANARY-` line. Execute the requested set on the real artifact: for verification sets return ID, pass/fail, and observed input/output/exit; for test sets return only pass count and total, refusing queries past the brief's cap ([Reusable holdout](https://arxiv.org/abs/1506.02629)).

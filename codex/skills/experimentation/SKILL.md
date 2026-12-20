---
name: experimentation
description: "Use when comparing conditions by measurement: eval, benchmark, speedup or regression claims, staged rollout, and a long run's metrics against control limits."
---

## Registering the experiment

Record an immutable registration before measuring ([Preregistration](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/); edits start a new experiment):

- Hypothesis, predicted result, and falsifying observation ([Falsifiability](https://plato.stanford.edu/entries/popper/)).
- Metric, measurement procedure, and improving direction.
- Decision rule, validity criteria, and threshold above the noise floor from "Measuring the noise floor".
- Single isolated variable under test, sample count or duration, and early-stop rules.

Judge outcomes against the real goal; report metric gaming without lowering thresholds ([Goodhart's law](https://www.rba.gov.au/publications/rdp/1983/pdf/rdp8301.pdf)).

## Measuring the noise floor

Run an identical-revision [A/A test](https://exp-platform.com/Documents/puzzlingOutcomesInControlledExperiments.pdf) on the target harness, machine, and workload: differences within it are unmeasured, and an interval excluding 0 flags harness or judge bias.

## Running the groups

Verify rebuilt sources load, fixtures hit target branches, and output signatures match. Record environment, sample size, warmup, topology, and uncertainty. Interleave `base, head, base` against drift, share fixed-seed inputs across arms ([Common random numbers](https://econpapers.repec.org/article/inmormnsc/v_3a38_3ay_3a1992_3ai_3a6_3ap_3a884-908.htm)), serialize global counters, enforce kill-grace timeouts, and report paired median deltas and win counts.

## Choosing the metric

Match metric to decision: wall time for latency, throughput for volume, and deterministic allocation/operation counts when timing is noisy (validating positive finite wait budgets). Profile representative workloads first, bounding gains by hot-path share ([Amdahl's law](https://www3.cs.stonybrook.edu/~rezaul/Spring-2012/CSE613/reading/Amdahl-1967.pdf)) and cross-checking steady concurrency = throughput * latency ([Little's law](https://people.cs.umass.edu/~emery/classes/cmpsci691st/readings/OS/Littles-Law-50-Years-Later.pdf)).

## Deciding

Compute the 95% bootstrap interval of the improving difference against pooled base runs: lower bound > 0 adopts, upper bound < 0 reverts, else inconclusive (treated as unknown). Claim no-regression via a [Non-inferiority trial](https://en.wikipedia.org/wiki/Non-inferiority_trial) (lower bound > registered `-delta`; add samples when <= `-delta` without revert). Pool cases sharing a hypothesis, validate aggregate manifests, and require owner sign-off on blocking tradeoffs.

## Checking a surprising result

Audit harness, fixture, metric definition, and data before trusting extreme results ([Twyman's law](https://exp-platform.com/Documents/TwymansLaw.pdf)), rerunning identical probes first.

## Reusing a holdout

Split holdouts into an observable validation set and a pass-count-only test set capped at three queries by default, regenerating via a fresh subagent when spent and rerunning both sets after final edits ([Reusable holdout](https://arxiv.org/abs/1506.02629)).

## Staging a change

Isolate one change class per stage and measure across registered days so shifts map to one cause ([Method of difference](https://www.gutenberg.org/cache/epub/27942/pg27942.txt)).

## Monitoring a run

Plot per-round metrics via `control-chart.py` against limits fixed from the first 10 rounds of each model interval ([Control chart](https://www.itl.nist.gov/div898/handbook/pmc/section3/pmc31.htm)). On out-of-bounds special causes, halt adoption and queue investigation in `pending.md`.

## Wording the claim

Report workload, versions, representation, environment, sample size, noise floor, uncertainty, and baseline absolute time ([Hoefler and Belli rule 1](https://htor.inf.ethz.ch/publications/img/hoefler-scientific-benchmarking.pdf)). Record negative results with retry evidence, verify effective worker parallelism, and separate slowdown observations from hypotheses.

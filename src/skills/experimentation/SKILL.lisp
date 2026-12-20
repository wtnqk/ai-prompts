(skill "experimentation"
  :description "Use when comparing conditions by measurement: eval, benchmark, speedup or regression claims, staged rollout, and a long run's metrics against control limits."
  (section "Registering the experiment"
    "Record an immutable registration before measuring (" (principle "Preregistration") "; edits start a new experiment):"
    (ul
      (item "Hypothesis, predicted result, and falsifying observation (" (principle "Falsifiability") ").")
      "Metric, measurement procedure, and improving direction."
      (item "Decision rule, validity criteria, and threshold above the noise floor from " (ref :skill "experimentation" "Measuring the noise floor") ".")
      "Single isolated variable under test, sample count or duration, and early-stop rules.")
    "Judge outcomes against the real goal; report metric gaming without lowering thresholds (" (principle "Goodhart's law") ").")
  (section "Measuring the noise floor"
    "Run an identical-revision " (principle "A/A test") " on the target harness, machine, and workload: differences within it are unmeasured, and an interval excluding 0 flags harness or judge bias.")
  (section "Running the groups"
    "Verify rebuilt sources load, fixtures hit target branches, and output signatures match. Record environment, sample size, warmup, topology, and uncertainty. Interleave `base, head, base` against drift, share fixed-seed inputs across arms (" (principle "Common random numbers") "), serialize global counters, enforce kill-grace timeouts, and report paired median deltas and win counts.")
  (section "Choosing the metric"
    "Match metric to decision: wall time for latency, throughput for volume, and deterministic allocation/operation counts when timing is noisy (validating positive finite wait budgets). Profile representative workloads first, bounding gains by hot-path share (" (principle "Amdahl's law") ") and cross-checking steady concurrency = throughput * latency (" (principle "Little's law") ").")
  (section "Deciding"
    "Compute the 95% bootstrap interval of the improving difference against pooled base runs: lower bound > 0 adopts, upper bound < 0 reverts, else inconclusive (treated as unknown). Claim no-regression via a " (principle "Non-inferiority trial") " (lower bound > registered `-delta`; add samples when <= `-delta` without revert). Pool cases sharing a hypothesis, validate aggregate manifests, and require owner sign-off on blocking tradeoffs.")
  (section "Checking a surprising result"
    "Audit harness, fixture, metric definition, and data before trusting extreme results (" (principle "Twyman's law") "), rerunning identical probes first.")
  (section "Reusing a holdout"
    "Split holdouts into an observable validation set and a pass-count-only test set capped at three queries by default, regenerating via a fresh subagent when spent and rerunning both sets after final edits (" (principle "Reusable holdout") ").")
  (section "Staging a change"
    "Isolate one change class per stage and measure across registered days so shifts map to one cause (" (principle "Method of difference") ").")
  (section "Monitoring a run"
    "Plot per-round metrics via `control-chart.py` against limits fixed from the first 10 rounds of each model interval (" (principle "Control chart") "). On out-of-bounds special causes, halt adoption and queue investigation in `pending.md`.")
  (section "Wording the claim"
    "Report workload, versions, representation, environment, sample size, noise floor, uncertainty, and baseline absolute time (" (principle "Hoefler and Belli rule 1") "). Record negative results with retry evidence, verify effective worker parallelism, and separate slowdown observations from hypotheses."))

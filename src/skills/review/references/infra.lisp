(reference "review/infra"
  :title "Infrastructure and data"
  "Audit resource diffs, locks, data loss, rollout compatibility, backups, and recovery. Model-check rollout state transitions where old and new versions coexist (" (principle "Model checking") ") and flag non-atomic incompatible changes lacking " (principle "Parallel change") " phases (" (principle "Atomic transaction") "). Back query claims with `EXPLAIN` (`EXPLAIN ANALYZE` only when authorized) and separate unobserved live state from safety proof.")

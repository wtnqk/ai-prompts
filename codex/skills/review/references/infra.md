# Infrastructure and data

Audit resource diffs, locks, data loss, rollout compatibility, backups, and recovery. Model-check rollout state transitions where old and new versions coexist ([Model checking](https://en.wikipedia.org/wiki/Model_checking)) and flag non-atomic incompatible changes lacking [Parallel change](https://martinfowler.com/bliki/ParallelChange.html) phases ([Atomic transaction](https://people.eecs.berkeley.edu/~brewer/cs262/SystemR.pdf)). Back query claims with `EXPLAIN` (`EXPLAIN ANALYZE` only when authorized) and separate unobserved live state from safety proof.

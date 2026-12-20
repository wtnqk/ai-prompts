---
name: testing
description: Use when designing, running, or judging tests, properties, model checks, or proofs, including regression cases, fixtures, asynchronous behavior, and false-green suites.
---

## Whether a test should exist

Target one primary test at the observable contract boundary for a credible regression, adding layers only for distinct risks and preferring table rows over duplicate tests. Before deleting a test, inspect commit history ([Chesterton's fence](https://catholiclibrary.org/library/view?docId=%2FContemporary-EN%2FXCT.165.html&chunk.id=00000011)), record caught failures, remaining coverage, and validation, and never drop sole public-contract or security protection for speed.

## What counts as evidence

Count a check as evidence only when it would fail if the claim were false ([Severe testing](https://errorstatistics.com/2018/10/16/tour-guide-mementos-excursion-1-tour-i-of-how-to-get-beyond-the-statistics-wars/)): checks passing on unfixed code, missing changed paths, or unable to fail prove nothing (report inconclusive runs honestly). State each criterion's falsification ([Falsifiability](https://plato.stanford.edu/entries/popper/)) and watch its check fail on base first.

## Choosing the method

Repository test policies (AGENTS.md, CONTRIBUTING.md) govern first. In a repository under your own GitHub owners ("hard_rules"), judged by the owner of the remote you push to, verify behavior with properties (generators, bounded exhaustive enumeration, state-machine exploration, or independent reference models), reserving example tests for invariant-free external samples.

In own repositories, model-check concurrent, retry, message-reordering, or crash-recovery protocol changes beforehand in TLA+ ([Temporal logic of actions](https://lamport.azurewebsites.net/pubs/lamport-actions.pdf), [Model checking](https://en.wikipedia.org/wiki/Model_checking)), and check the invariants the requirement promises with TLC (`tlc` from `tlaplus` in nixpkgs) plus small-bound liveness. Tuning a constant such as a backoff interval does not qualify. Commit the model and check, and link code state-machine properties via a [Refinement mapping](https://lamport.azurewebsites.net/pubs/refinement.pdf). Where multi-rule policy, routing, or arithmetic constraints interact combinatorially, check satisfiability and counterexamples with `z3` in nixpkgs ([Satisfiability modulo theories](https://en.wikipedia.org/wiki/Satisfiability_modulo_theories)).

For costly pure cores ([Referential transparency](https://en.wikipedia.org/wiki/Referential_transparency): crypto, trusted codecs/parsers, compiler passes, auth decisions), state the contract in Lean 4 (`lean4` in nixpkgs) and prove it ([Propositions as types](https://homepages.inf.ed.ac.uk/wadler/papers/propositions-as-types/propositions-as-types.pdf)), linking executable Lean specs to code via properties (or reporting model-only scope). Defect fixes rerun proofs or add properties and report missing proofs.

In other owners', local-only, or upstream-targeted repositories, use existing tools: Add no test library, model, or proof tool unasked, noting where one would help. Apply "Property strength" everywhere.

## Failing test first

Reproduce cheap bugs red-first on unfixed code ([Test-driven development](https://martinfowler.com/bliki/TestDrivenDevelopment.html); as a property against the unfixed broken variant where properties are default), fix, and verify green while reporting any unobserved red.

## Pinning behavior before a refactor

Verify observable transition equivalence before and after refactoring ([Bisimulation](https://en.wikipedia.org/wiki/Bisimulation), [Characterization test](https://en.wikipedia.org/wiki/Characterization_test); comparing against the original implementation as a reference-model property where properties are default), naming deliberate behavior changes.

## Testing behavior, not implementation

Assert observable outputs and effects using independent expected values or real consumer parsers, keeping tests behavior-sensitive and structure-insensitive ([Test Desiderata](https://testdesiderata.com/)).

## Designing cases

Partition normal, error, boundary, invariant, omission/null, and adversarial classes ([Equivalence partitioning](https://en.wikipedia.org/wiki/Equivalence_partitioning)) with stable case IDs, preserving unrelated records. Use bounded properties under "Property strength", or check input-transformation invariants via a [Metamorphic relation](https://www.cse.ust.hk/~scc/publ/CS98-01-metamorphictesting.pdf) when no oracle exists.

Assert operation-count growth across three or more input sizes ([Big O notation](https://xlinux.nist.gov/dads/HTML/bigOnotation.html)) rather than noisy wall times, and build declarative outputs to verify removals.

## Property strength

Count a property, enumeration, exploration, or model check only after three proofs. First, write at least one named broken variant, the simplest implementation that violates only the rule under test (a dropped guard, an off-by-one bound, a skipped cleanup), and observe the property fail on each. Second, record hit counts across dependent input/state classes ([Equivalence partitioning](https://en.wikipedia.org/wiki/Equivalence_partitioning)): a state reached zero times is unchecked. Third, drive stateful subjects from preconditions on the model's current state across all legal response/fault interleavings, checking invariants at every state. Single-input domains, constant outputs, and a scripted phase sequence with per-phase expectations are example tests; report domain and depth bounds.

## Fixtures and doubles

Meet path preconditions with distinct per-branch values, isolate persistence paths and scenario IDs ([Least common mechanism](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)), and restore global state on cleanup. Substitute collaborators only at a production seam ([Test double](https://martinfowler.com/bliki/TestDouble.html)) that honors the observable contract and matches non-empty production registry entries; otherwise drive real objects.

## Asynchrony

Send stimuli once and poll authoritative state within a bounded wait ([Loop variant](https://people.eecs.berkeley.edu/~necula/Papers/FloydMeaning.pdf)), retrying only when idempotent, deduplicated, or proven unapplied ([Idempotence](https://www.rfc-editor.org/rfc/rfc9110#section-9.2.2)). Strengthen durability barriers rather than loosening tolerances. Check concurrent shared-object call/return histories against a sequential reference model ([Linearizability](https://cs.brown.edu/people/mph/HerlihyW90/p463-herlihy.pdf)).

## Whether a green suite proves anything

Audit skips, early exits, worker statuses, manifests, and loaded source against pipeline masking. Reject tautologies, echoed inputs, weak substrings, self-derived oracles, and mocked subjects. When practical, apply [Mutation analysis](https://en.wikipedia.org/wiki/Mutation_testing) by hand on isolated contract-breaking mutants (mandatory for properties via "Property strength").

## Tooling traps

Verify runner config, stale artifacts, port ownership, explicit UI readiness, and real build toolchains ([Reproducible builds](https://reproducible-builds.org/docs/definition/)), separating missing host prerequisites from project defects.

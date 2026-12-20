---
name: code-design
description: Use when comparing design alternatives or shaping domain state, types, shared state, and idempotent operations before implementation.
---

## Comparing design shapes

Compare at least two viable shapes on requirements, ownership, failures, and evidence. Give each mutable state one owner ([DRY](https://www.artima.com/articles/orthogonality-and-the-dry-principle)). Bound each volatile decision inside one module ([Information hiding](https://en.wikipedia.org/wiki/Information_hiding)). Trace real calls and data flows, counting all observable behavior consumers rely on ([Hyrum's Law](https://www.hyrumslaw.com/)). Name tradeoffs, unknowns, and a discriminating experiment, preferring the simpler equal shape ([Occam's razor](https://plato.stanford.edu/entries/simplicity/)).

## Types and paths before logic

Define types, entrypoints, data paths, persistence, and outcomes before logic. Specify each operation's precondition, postcondition, invariants, total branch guards ([Design by Contract](https://se.inf.ethz.ch/~meyer/publications/computer/contract.pdf), [Weakest precondition](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD472.html)), and concrete-to-abstract state map ([Refinement mapping](https://lamport.azurewebsites.net/pubs/refinement.pdf)); subtypes may only weaken preconditions or strengthen postconditions ([Liskov substitution principle](https://en.wikipedia.org/wiki/Liskov_substitution_principle)). Assign retry, partial-failure, and recovery owners; an indeterminate outcome never proves non-execution.

## Modeling the domain

Encode valid states and transitions statically ([Abstract interpretation](https://www.di.ens.fr/~cousot/COUSOTpapers/publications.www/CousotCousot-POPL-77-ACM-p238--252-1977.pdf)). [Make illegal states unrepresentable](https://blog.janestreet.com/effective-ml-revisited/): keep state-specific fields inside their state's variant.

## Parsing at the boundary

[Parse, don't validate](https://lexi-lambda.github.io/blog/2019/11/05/parse-don-t-validate/): return precise domain types at the boundary rather than checked raw copies, applying trust-boundaries for authority.

## Reader load

Inline single-caller wrappers lacking an independent contract or name. Extract repeated patterns only at the third instance ([Rule of three](https://en.wikipedia.org/wiki/Rule_of_three_(computer_programming))).

## Removing code

Inspect history and commit rationale before removing a guard, check, or unused definition, recording why its purpose no longer holds ([Chesterton's fence](https://catholiclibrary.org/library/view?docId=%2FContemporary-EN%2FXCT.165.html&chunk.id=00000011)).

## Failures

Surface failures immediately instead of masking them behind broad catches, defaults, or fabricated results ([Fail fast](https://www.martinfowler.com/ieeeSoftware/failFast.pdf)).

## Separating shared state

Partition concurrent writers' state ([Least common mechanism](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)) and merge via one owner. Where sharing is unavoidable, specify serialization, isolation, and crash recovery so readers never see invalid intermediate states. Order events by locks, messages, and joins rather than wall clocks ([Happens-before](https://lamport.azurewebsites.net/pubs/time-clocks.pdf)).

## Idempotent operations

Derive updates from current observed state so retries converge after interruption or unknown outcomes ([Idempotence](https://www.rfc-editor.org/rfc/rfc9110#section-9.2.2)). Verify guarantees at the owning endpoints rather than trusting lower-layer retries or checksums ([End-to-end argument](https://web.mit.edu/Saltzer/www/publications/endtoend/endtoend.pdf)). Replace files by writing, validating, and atomically renaming a same-filesystem temp file ([Atomic transaction](https://people.eecs.berkeley.edu/~brewer/cs262/SystemR.pdf)), defining cleanup and durability.

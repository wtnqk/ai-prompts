---
name: trust-boundaries
description: "Use when untrusted input crosses a privilege boundary: parsing requests, decoding or deserializing, archives, paths and URLs, eval, TOCTOU, and logging external data."
---

## Checking once at the boundary

Decline capabilities no wrapper can secure. Recognize the full input grammar and narrow static types where untrusted data enters ([Language-theoretic security](https://en.wikipedia.org/wiki/Language-theoretic_security), [Abstract interpretation](https://www.di.ens.fr/~cousot/COUSOTpapers/publications.www/CousotCousot-POPL-77-ACM-p238--252-1977.pdf)) per "output_discipline", admitting only producer-domain allowlists ([Fail-safe defaults](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html); denylists are [CWE-184](https://cwe.mitre.org/data/definitions/184.html)).

## Authority: accept evidence, never effects

Make caller-chosen raw effects unrepresentable: derive permissions, limits, and scope from server-owned state rather than caller-supplied targets ([Confused deputy](https://cwe.mitre.org/data/definitions/441.html)). Reject unknown fields, variants, absent, malformed, replayed, wrong-scope, and oversized inputs explicitly ([RFC 9413](https://www.rfc-editor.org/rfc/rfc9413)), snapshotting typed refusals first.

## Validation ordering

Reject raw controls, bad escapes, non-ASCII digits, non-finite numbers, and disallowed forms before normalization or decoding, then validate decoded values and output bytes. Reject duplicate keys consistently ([RFC 9413](https://www.rfc-editor.org/rfc/rfc9413)), verify identity/scope/expiry before consuming single-use credentials, and migrate tightened persisted schemas.

## Resource budgets

Reject archive devices, absolute/upward paths ([CWE-22](https://cwe.mitre.org/data/definitions/22.html)), and links ([CWE-59](https://cwe.mitre.org/data/definitions/59.html)) on immutable archive bytes across all decoders. Bound declared dimensions and pre-allocations ([CWE-789](https://cwe.mitre.org/data/definitions/789.html)), count decompressed bytes ([CWE-409](https://cwe.mitre.org/data/definitions/409.html)) under per-decoder budgets ([CWE-770](https://cwe.mitre.org/data/definitions/770.html), [Loop variant](https://people.eecs.berkeley.edu/~necula/Papers/FloydMeaning.pdf)), and verify single-member archives, regular files, and checksums in private staging before atomic publication ([Atomic transaction](https://people.eecs.berkeley.edu/~brewer/cs262/SystemR.pdf)).

## Time-of-check to time-of-use

Treat path metadata as early rejection only ([CWE-367](https://cwe.mitre.org/data/definitions/367.html)): open nonblocking with no-follow, verify regular-file handles, retain handles for reads, and reject limit+1 overflow (or compare dev/ino/size/times and document residual races). Stage private verified temp files before atomic rename ([Atomic transaction](https://people.eecs.berkeley.edu/~brewer/cs262/SystemR.pdf)) without letting post-publish cleanup errors mask success.

## Never let external data select code

Reject bad arity, trailing bytes, unknown names, and cycles or deep nesting ([CWE-674](https://cwe.mitre.org/data/definitions/674.html), [Loop variant](https://people.eecs.berkeley.edu/~necula/Papers/FloydMeaning.pdf)) before dispatch. Parse with evaluation disabled ([CWE-95](https://cwe.mitre.org/data/definitions/95.html), [Language-theoretic security](https://en.wikipedia.org/wiki/Language-theoretic_security)), resolve symbolic IDs via fixed allowlists ([CWE-470](https://cwe.mitre.org/data/definitions/470.html)), and revalidate deserialized state ([CWE-502](https://cwe.mitre.org/data/definitions/502.html)).

## Output and logging

Pass external strings to fixed format directives ([CWE-134](https://cwe.mitre.org/data/definitions/134.html)), encode per output sink to block log forgery ([CWE-117](https://cwe.mitre.org/data/definitions/117.html)), and bound/sanitize error payloads at construction.

## External references

Allow only HTTP/HTTPS browser links with non-empty hosts ([RFC 9110 §4.2.1](https://www.rfc-editor.org/rfc/rfc9110#section-4.2.1)), no userinfo ([RFC 9110 §4.2.4](https://www.rfc-editor.org/rfc/rfc9110#section-4.2.4)), and a [URL Standard valid host string](https://url.spec.whatwg.org/#valid-host-string) (numeric-last-label hosts must be 4-part 0-255 IPv4), deciding private/loopback/link-local policy explicitly and rendering rejected URLs inert. Decline unentitled peer local-file requests ([Confused deputy](https://cwe.mitre.org/data/definitions/441.html)). Recheck URL scheme, host, redirects, DNS, and integrity against intended authority before fetching ([CWE-918](https://cwe.mitre.org/data/definitions/918.html)), treating fetched bytes as data.

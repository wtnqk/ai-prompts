---
name: ui-design
description: "Use when specifying, designing, implementing, or verifying a UI: task and object flow, screen boundaries, formal states, structural exploration, hierarchy, and accessibility."
---

## Task and object model

State in one sentence what the user knows or has completed upon leaving to select the single primary focal point ([Von Restorff effect](https://en.wikipedia.org/wiki/Von_Restorff_effect)). Show domain objects before actions when goals are undecided; inside a decided task, expose one entry and defer downstream steps ([Progressive disclosure](https://www.nngroup.com/articles/progressive-disclosure/), [Hick's law](https://en.wikipedia.org/wiki/Hick%27s_law)).

## Screen boundaries and navigation

- Cut screens by coherent user jobs rather than backend endpoints, tables, or PR slices ([Separation of concerns](https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD447.html)), walking a 20-item batch to count screen replacements and memorized values ([Recognition rather than recall](https://www.nngroup.com/articles/ten-usability-heuristics/)).
- Preserve list context via inline expansion or [List-detail layout](https://developer.android.com/develop/ui/compose/layouts/adaptive/list-detail) collapsing to one pane on narrow viewports; separate screens only for indivisible commits ([Atomic transaction](https://people.eecs.berkeley.edu/~brewer/cs262/SystemR.pdf)), cross-actor handoffs, rare setup, or sustained reading.
- Absorb irreducible complexity into defaults and computed constraints ([Tesler's law](https://www.nomodes.com/larry-tesler-consulting/complexity-law)); hide role-forbidden actions ([Principle of least privilege](https://web.mit.edu/Saltzer/www/publications/protection/Basic.html)) and disable precondition-blocked ones with the unmet condition inline ([Poka-yoke](https://www.lean.org/lexicon-terms/poka-yoke/)).

## Display and interaction states

- Specify empty (cause and primary action), loading matched to [Nielsen's response-time limits](https://www.nngroup.com/articles/response-times-3-important-limits/) (0.1 s, 1 s, 10 s progress and cancel), single-item, many-item (search, sort, pagination), permission-denied, and stress values. Explain error causes and recovery steps inline while keeping entered input on screen ([Help users recognize, diagnose, and recover from errors](https://www.nngroup.com/articles/ten-usability-heuristics/)).
- For mutations, block duplicate submission while pending ([Idempotence](https://www.rfc-editor.org/rfc/rfc9110#section-9.2.2)), provide undo instead of confirmation modals for reversible actions ([User control and freedom](https://www.nngroup.com/articles/ten-usability-heuristics/)), confirm explicit consequences on destructive actions, and recover partial failure or stale conflict.
- Encode states as disjoint sum types rather than independent boolean flags ([Make illegal states unrepresentable](https://blog.janestreet.com/effective-ml-revisited/)). When "Choosing the method" selects formal checks on async mutations, optimistic updates, retries, undo, wizards, or modal focus, model-check its state machine in TLA+ with TLC (`tlc`; [Temporal logic of actions](https://lamport.azurewebsites.net/pubs/lamport-actions.pdf), [Model checking](https://en.wikipedia.org/wiki/Model_checking)). Prove duplicate-submit blocking, stale-response rejection, input preservation, recovery reachability, and focus-trap freedom via a [Refinement mapping](https://lamport.azurewebsites.net/pubs/refinement.pdf).

## Structural exploration

On a new screen or undecided layout, compare two or three structurally distinct candidates differing in screen split, layout model, or disclosure sequence ([Method of difference](https://www.gutenberg.org/cache/epub/27942/pg27942.txt)) via Open Design runs or rendered scratch prototypes. Record rejected candidates and reasons before refining; on localized edits inside an established layout, refine one candidate.

## Visual hierarchy and accessibility

- Match existing product tokens, typography, shell, navigation, and component mappings ([Conceptual integrity](https://en.wikipedia.org/wiki/The_Mythical_Man-Month)) with real domain copy. Group via tighter internal spacing than external spacing ([Law of proximity](https://www.nngroup.com/articles/gestalt-proximity/)) rather than nested bordered cards, reserving strong visual salience for the focal point and alerts ([Von Restorff effect](https://en.wikipedia.org/wiki/Von_Restorff_effect)) without redundant headers above it.
- Place frequent controls near interaction loci, separate destructive controls, and keep pointer targets at least 24 by 24 CSS pixels or 24-pixel center spacing ([Fitts's law](https://www.nngroup.com/articles/fitts-law/), [WCAG 2.2 SC 2.5.8](https://www.w3.org/TR/WCAG22/#target-size-minimum)).
- Never convey state by color alone ([WCAG 2.2 SC 1.4.1](https://www.w3.org/TR/WCAG22/#use-of-color)), and hold 4.5:1 text (3:1 large) and 3:1 control or focus contrast across themes ([WCAG 2.2 SC 1.4.3](https://www.w3.org/TR/WCAG22/#contrast-minimum), [WCAG 2.2 SC 1.4.11](https://www.w3.org/TR/WCAG22/#non-text-contrast)). Reflow without two-dimensional scrolling ([WCAG 2.2 SC 1.4.10](https://www.w3.org/TR/WCAG22/#reflow)), and preserve keyboard operability and visible focus without traps ([WCAG 2.2 SC 2.1.1](https://www.w3.org/TR/WCAG22/#keyboard), [WCAG 2.2 SC 2.4.7](https://www.w3.org/TR/WCAG22/#focus-visible)).
- Where "Choosing the method" selects constraint checks across breakpoints, proximity spacing, target sizes, or theme tokens (320 to 2560 CSS pixels and zoom), verify the layout and contrast inequalities with `z3` ([Satisfiability modulo theories](https://en.wikipedia.org/wiki/Satisfiability_modulo_theories)).

## Rendered verification

Verify rendered output ([End-to-end argument](https://web.mit.edu/Saltzer/www/publications/endtoend/endtoend.pdf)): inspect desktop (1440×900) and narrow (390×844) viewports, supported color schemes (confirming computed background change), and changed states in viewport slices for zero horizontal overflow, clipped or overlapping text, post-load layout growth, or console errors, plus clean tab order and focus. Without interactive browser tools, run headless measurement or report exact uncaptured viewports and states ([Maxim of Quality](https://plato.stanford.edu/entries/implicature/)).

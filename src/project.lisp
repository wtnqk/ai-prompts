(project
  :targets ((:claude-code "claude-code")
            (:codex "codex" :output-style "explanatory-strict")
            (:pi "pi" :output-style "explanatory-strict")
            (:pi "dsh" :output-style "explanatory-strict")
            (:pi "antigravity" :output-style "explanatory-strict"))
  :constraints ((constraint "commands" :kinds (:command) :verdict :require
                  :subject (:documents "ask" "define" "execute" "explain" "qa")
                  "Users invoke these five commands by name; adding, removing, or renaming one changes how they start work.")
                (constraint "ask-entry" :kinds (:command) :ids ("ask") :verdict :require
                  :subject (:frontmatter "argument-hint") :values ("[question]")
                  "The argument hint is the command's entry point and stays as it is.")
                (constraint "define-entry" :kinds (:command) :ids ("define") :verdict :require
                  :subject (:frontmatter "argument-hint") :values ("[message]")
                  "The argument hint is the command's entry point and stays as it is.")
                (constraint "execute-entry" :kinds (:command) :ids ("execute") :verdict :require
                  :subject (:frontmatter "argument-hint") :values ("[task-description]")
                  "The argument hint is the command's entry point and stays as it is.")
                (constraint "explain-entry" :kinds (:command) :ids ("explain") :verdict :require
                  :subject (:frontmatter "argument-hint") :values ("[revset-pr-or-spec]")
                  "The argument hint is the command's entry point and stays as it is.")
                (constraint "no-model" :kinds (:agent :skill :command) :verdict :forbid
                  :subject (:frontmatter "model")
                  "Each agent, skill, and command runs on the model the session chose; a pinned model goes stale as models change.")
                (constraint "qa-entry" :kinds (:command) :ids ("qa") :verdict :require
                  :subject (:frontmatter "argument-hint") :values ("[pr-number-or-url]")
                  "The argument hint is the command's entry point and stays as it is."))
  :description-budget 4000
  :facts (("trusted-github-owners" ("takeokunn" "nerima-lisp" "nerima-games" "neriba-works" "miseura" "takeokunn-private")))
  :guarded-facts ("trusted-github-owners")
  :principles (("XY problem" "https://xyproblem.info/")
               ("Jobs to be done" "https://hbr.org/2016/09/know-your-customers-jobs-to-be-done")
               ("Goal-oriented requirements engineering" "https://doi.org/10.1109/ISRE.2001.948567")
               ("Kano model" "https://doi.org/10.20684/quality.14.2_147")
               ("Goal Question Metric" "https://en.wikipedia.org/wiki/GQM")
               ("5 Whys"
                "https://www.lean.org/lexicon-terms/5-whys/")
               ("A/A test"
                "https://exp-platform.com/Documents/puzzlingOutcomesInControlledExperiments.pdf")
               ("Analysis of Competing Hypotheses"
                "https://www.ialeia.org/docs/Psychology_of_Intelligence_Analysis.pdf")
               ("Chesterton's fence"
                "https://catholiclibrary.org/library/view?docId=%2FContemporary-EN%2FXCT.165.html&chunk.id=00000011")
               ("Conceptual integrity"
                "https://en.wikipedia.org/wiki/The_Mythical_Man-Month")
               ("Common random numbers"
                "https://econpapers.repec.org/article/inmormnsc/v_3a38_3ay_3a1992_3ai_3a6_3ap_3a884-908.htm")
               ("Complete mediation"
                "https://web.mit.edu/Saltzer/www/publications/protection/Basic.html")
               ("Control chart"
                "https://www.itl.nist.gov/div898/handbook/pmc/section3/pmc31.htm")
               ("Curse of knowledge"
                "https://developers.google.com/tech-writing/one/audience")
               ("Conventional Commits"
                "https://www.conventionalcommits.org/en/v1.0.0/")
               ("Crash-only software"
                "https://www.usenix.org/legacy/events/hotos03/tech/full_papers/candea/candea.pdf")
               ("CWE-22"
                "https://cwe.mitre.org/data/definitions/22.html")
               ("CWE-59"
                "https://cwe.mitre.org/data/definitions/59.html")
               ("CWE-95"
                "https://cwe.mitre.org/data/definitions/95.html")
               ("CWE-117"
                "https://cwe.mitre.org/data/definitions/117.html")
               ("CWE-134"
                "https://cwe.mitre.org/data/definitions/134.html")
               ("CWE-184"
                "https://cwe.mitre.org/data/definitions/184.html")
               ("CWE-367"
                "https://cwe.mitre.org/data/definitions/367.html")
               ("CWE-409"
                "https://cwe.mitre.org/data/definitions/409.html")
               ("CWE-470"
                "https://cwe.mitre.org/data/definitions/470.html")
               ("CWE-502"
                "https://cwe.mitre.org/data/definitions/502.html")
               ("CWE-674"
                "https://cwe.mitre.org/data/definitions/674.html")
               ("CWE-770"
                "https://cwe.mitre.org/data/definitions/770.html")
               ("CWE-789"
                "https://cwe.mitre.org/data/definitions/789.html")
               ("CWE-918"
                "https://cwe.mitre.org/data/definitions/918.html")
               ("Degrees of freedom"
                "https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices")
               ("Diátaxis"
                "https://diataxis.fr/")
               ("Fail fast"
                "https://www.martinfowler.com/ieeeSoftware/failFast.pdf")
               ("Fail-safe defaults"
                "https://web.mit.edu/Saltzer/www/publications/protection/Basic.html")
               ("Falsifiability"
                "https://plato.stanford.edu/entries/popper/")
               ("Goodhart's law"
                "https://www.rba.gov.au/publications/rdp/1983/pdf/rdp8301.pdf")
               ("Maxim of Manner"
                "https://plato.stanford.edu/entries/implicature/")
               ("Maxim of Quality"
                "https://plato.stanford.edu/entries/implicature/")
               ("Maxim of Quantity"
                "https://plato.stanford.edu/entries/implicature/")
               ("Match your prompt style to the output you want"
                "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices")
               ("Hoefler and Belli rule 1"
                "https://htor.inf.ethz.ch/publications/img/hoefler-scientific-benchmarking.pdf")
               ("Holdout scenarios"
                "https://factory.strongdm.ai/")
               ("Hyrum's Law"
                "https://www.hyrumslaw.com/")
               ("ICD 203 analytic standards"
                "https://archive.dni.gov/files/documents/ICD/ICD-203.pdf")
               ("Jidoka"
                "https://global.toyota/en/company/vision-and-philosophy/production-system/")
               ("Lateral reading"
                "https://stacks.stanford.edu/file/druid:yk133ht8603/Wineburg%20McGrew_Lateral%20Reading%20and%20the%20Nature%20of%20Expertise.pdf")
               ("LLM-as-a-judge biases"
                "https://arxiv.org/abs/2306.05685")
               ("Make illegal states unrepresentable"
                "https://blog.janestreet.com/effective-ml-revisited/")
               ("Metamorphic relation"
                "https://www.cse.ust.hk/~scc/publ/CS98-01-metamorphictesting.pdf")
               ("Method of difference"
                "https://www.gutenberg.org/cache/epub/27942/pg27942.txt")
               ("Mutation analysis"
                "https://en.wikipedia.org/wiki/Mutation_testing")
               ("Non-inferiority trial"
                "https://en.wikipedia.org/wiki/Non-inferiority_trial")
               ("Omit needless words"
                "https://www.gutenberg.org/cache/epub/37134/pg37134.txt")
               ("Poka-yoke" "https://www.lean.org/lexicon-terms/poka-yoke/")
               ("Words of estimative probability" "https://www.cia.gov/resources/csi/static/Words-of-Estimative-Probability.pdf")
               ("Occam's razor"
                "https://plato.stanford.edu/entries/simplicity/")
               ("Orwell's rules"
                "https://www.orwellfoundation.com/the-orwell-foundation/orwell/essays-and-other-works/politics-and-the-english-language/")
               ("OpenVEX"
                "https://github.com/openvex/spec/blob/main/OPENVEX-SPEC.md")
               ("OWASP LLM01 prompt injection"
                "https://genai.owasp.org/llmrisk/llm01-prompt-injection/")
               ("Parallel change"
                "https://martinfowler.com/bliki/ParallelChange.html")
               ("Parse, don't validate"
                "https://lexi-lambda.github.io/blog/2019/11/05/parse-don-t-validate/")
               ("PDSA cycle"
                "https://deming.org/explore/pdsa/")
               ("Put the most important information first"
                "https://digital.gov/guides/plain-language/principles/organize")
               ("Premortem"
                "https://hbr.org/2007/09/performing-a-project-premortem")
               ("Preregistration"
                "https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/")
               ("Principle of least privilege"
                "https://web.mit.edu/Saltzer/www/publications/protection/Basic.html")
               ("References one level deep"
                "https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices")
               ("Reusable holdout"
                "https://arxiv.org/abs/1506.02629")
               ("RFC 9110 §4.2.1"
                "https://www.rfc-editor.org/rfc/rfc9110#section-4.2.1")
               ("RFC 9110 §4.2.4"
                "https://www.rfc-editor.org/rfc/rfc9110#section-4.2.4")
               ("Rule of three"
                "https://en.wikipedia.org/wiki/Rule_of_three_(computer_programming)")
               ("Severe testing"
                "https://errorstatistics.com/2018/10/16/tour-guide-mementos-excursion-1-tour-i-of-how-to-get-beyond-the-statistics-wars/")
               ("Small CLs"
                "https://google.github.io/eng-practices/review/developer/small-cls.html")
               ("Strong inference"
                "https://pages.cs.wisc.edu/~markhill/science64_strong_inference.pdf")
               ("Tell Claude what to do instead of what not to do"
                "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices")
               ("Test Desiderata"
                "https://testdesiderata.com/")
               ("Twyman's law"
                "https://exp-platform.com/Documents/TwymansLaw.pdf")
               ("Use definite, specific, concrete language"
                "https://www.gutenberg.org/cache/epub/37134/pg37134.txt")
               ("Use examples effectively"
                "https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices")
               ("URL Standard valid host string"
                "https://url.spec.whatwg.org/#valid-host-string")
               ("Write for your reader"
                "https://digital.gov/guides/plain-language/principles/write-for-reader")
               ("公用文作成の考え方"
                "https://www.bunka.go.jp/seisaku/bunkashingikai/kokugo/hokoku/pdf/93651301_01.pdf")
               ("Hoare logic"
                "https://en.wikipedia.org/wiki/Hoare_logic")
               ("Delta debugging"
                "https://www.st.cs.uni-saarland.de/papers/tse2002/tse2002.pdf")
               ("Design by Contract"
                "https://se.inf.ethz.ch/~meyer/publications/computer/contract.pdf")
               ("Liskov substitution principle"
                "https://en.wikipedia.org/wiki/Liskov_substitution_principle")
               ("Information hiding"
                "https://en.wikipedia.org/wiki/Information_hiding")
               ("Happens-before"
                "https://lamport.azurewebsites.net/pubs/time-clocks.pdf")
               ("End-to-end argument"
                "https://web.mit.edu/Saltzer/www/publications/endtoend/endtoend.pdf")
               ("Linearizability"
                "https://cs.brown.edu/people/mph/HerlihyW90/p463-herlihy.pdf")
               ("Big O notation"
                "https://xlinux.nist.gov/dads/HTML/bigOnotation.html")
               ("Amdahl's law"
                "https://www3.cs.stonybrook.edu/~rezaul/Spring-2012/CSE613/reading/Amdahl-1967.pdf")
               ("Little's law"
                "https://people.cs.umass.edu/~emery/classes/cmpsci691st/readings/OS/Littles-Law-50-Years-Later.pdf")
               ("Abstract interpretation"
                "https://www.di.ens.fr/~cousot/COUSOTpapers/publications.www/CousotCousot-POPL-77-ACM-p238--252-1977.pdf")
               ("Bisimulation"
                "https://en.wikipedia.org/wiki/Bisimulation")
               ("Model checking"
                "https://en.wikipedia.org/wiki/Model_checking")
               ("Refinement mapping"
                "https://lamport.azurewebsites.net/pubs/refinement.pdf")
               ("Satisfiability modulo theories"
                "https://en.wikipedia.org/wiki/Satisfiability_modulo_theories")
               ("Weakest precondition"
                "https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD472.html")
               ("Adapter pattern"
                "https://en.wikipedia.org/wiki/Adapter_pattern")
               ("Brooks's law"
                "https://en.wikipedia.org/wiki/Brooks%27s_law")
               ("Economy of mechanism"
                "https://web.mit.edu/Saltzer/www/publications/protection/Basic.html")
               ("Lehman's laws"
                "https://users.ece.utexas.edu/~perry/education/SE-Intro/lehman.pdf")
               ("N-version programming"
                "https://en.wikipedia.org/wiki/N-version_programming")
               ("Principle of least astonishment"
                "https://en.wikipedia.org/wiki/Principle_of_least_astonishment")
               ("Rice's theorem"
                "https://plato.stanford.edu/entries/recursive-functions/#ricethm")
               ("Test-driven development"
                "https://martinfowler.com/bliki/TestDrivenDevelopment.html")
               ("Atomic transaction"
                "https://people.eecs.berkeley.edu/~brewer/cs262/SystemR.pdf")
               ("Characterization test"
                "https://en.wikipedia.org/wiki/Characterization_test")
               ("Closed-world assumption"
                "https://plato.stanford.edu/entries/logic-nonmonotonic/")
               ("Command-Query Separation"
                "https://martinfowler.com/bliki/CommandQuerySeparation.html")
               ("Confused deputy"
                "https://cwe.mitre.org/data/definitions/441.html")
               ("Conway's law"
                "https://en.wikipedia.org/wiki/Conway%27s_law")
               ("Defense in depth"
                "https://en.wikipedia.org/wiki/Defense_in_depth_(computing)")
               ("DRY"
                "https://www.artima.com/articles/orthogonality-and-the-dry-principle")
               ("Equivalence partitioning"
                "https://en.wikipedia.org/wiki/Equivalence_partitioning")
               ("Idempotence"
                "https://www.rfc-editor.org/rfc/rfc9110#section-9.2.2")
               ("Language-theoretic security"
                "https://en.wikipedia.org/wiki/Language-theoretic_security")
               ("Least common mechanism"
                "https://web.mit.edu/Saltzer/www/publications/protection/Basic.html")
               ("Loop variant"
                "https://people.eecs.berkeley.edu/~necula/Papers/FloydMeaning.pdf")
               ("RFC 9413"
                "https://www.rfc-editor.org/rfc/rfc9413")
               ("Optimistic concurrency control"
                "https://www.eecs.harvard.edu/~htk/publication/1981-tods-kung-robinson.pdf")
               ("Preparatory refactoring"
                "https://martinfowler.com/articles/preparatory-refactoring-example.html")
               ("Propositions as types"
                "https://homepages.inf.ed.ac.uk/wadler/papers/propositions-as-types/propositions-as-types.pdf")
               ("Referential transparency"
                "https://en.wikipedia.org/wiki/Referential_transparency")
               ("Reproducible builds"
                "https://reproducible-builds.org/docs/definition/")
               ("Separation of concerns"
                "https://www.cs.utexas.edu/~EWD/transcriptions/EWD04xx/EWD447.html")
               ("Temporal logic of actions"
                "https://lamport.azurewebsites.net/pubs/lamport-actions.pdf")
               ("Test double"
                "https://martinfowler.com/bliki/TestDouble.html")
               ("YAGNI"
                "https://en.wikipedia.org/wiki/You_aren%27t_gonna_need_it")
               ("Fitts's law"
                "https://www.nngroup.com/articles/fitts-law/")
               ("Help users recognize, diagnose, and recover from errors"
                "https://www.nngroup.com/articles/ten-usability-heuristics/")
               ("Hick's law"
                "https://en.wikipedia.org/wiki/Hick%27s_law")
               ("Law of proximity"
                "https://www.nngroup.com/articles/gestalt-proximity/")
               ("List-detail layout"
                "https://developer.android.com/develop/ui/compose/layouts/adaptive/list-detail")
               ("Nielsen's response-time limits"
                "https://www.nngroup.com/articles/response-times-3-important-limits/")
               ("Progressive disclosure"
                "https://www.nngroup.com/articles/progressive-disclosure/")
               ("Recognition rather than recall"
                "https://www.nngroup.com/articles/ten-usability-heuristics/")
               ("Tesler's law"
                "https://www.nomodes.com/larry-tesler-consulting/complexity-law")
               ("User control and freedom"
                "https://www.nngroup.com/articles/ten-usability-heuristics/")
               ("Von Restorff effect"
                "https://en.wikipedia.org/wiki/Von_Restorff_effect")
               ("WCAG 2.2 SC 1.4.1"
                "https://www.w3.org/TR/WCAG22/#use-of-color")
               ("WCAG 2.2 SC 1.4.3"
                "https://www.w3.org/TR/WCAG22/#contrast-minimum")
               ("WCAG 2.2 SC 1.4.10"
                "https://www.w3.org/TR/WCAG22/#reflow")
               ("WCAG 2.2 SC 1.4.11"
                "https://www.w3.org/TR/WCAG22/#non-text-contrast")
               ("WCAG 2.2 SC 2.1.1"
                "https://www.w3.org/TR/WCAG22/#keyboard")
               ("WCAG 2.2 SC 2.4.7"
                "https://www.w3.org/TR/WCAG22/#focus-visible")
               ("WCAG 2.2 SC 2.5.8"
                "https://www.w3.org/TR/WCAG22/#target-size-minimum"))
  :unique-sentence-words 8
  :max-sentence-words 45
  :similar-sentence-percent 60
  :shared-phrase-words 8
  :label-sets (("claim tags" ("verified" "inferred" "assumed") :avoid (("unconfirmed" "Say assumed or inferred.") ("speculative" "Say assumed or inferred.")))
               ("verification verdicts" ("refuted" "survived" "inconclusive") :avoid (("disproved" "Say refuted.") ("falsified" "Say refuted.") ("upheld" "Say survived.")))
               ("external-claim classes" ("confirmed" "partially supported" "disputed" "unverifiable"))
               ("prose-claim classes"
                ("confirmed" "over-claimed" "under-claimed" "wrong mechanism" "unresolved"))
               ("qa finding status" ("proven" "unproven" "refuted" "pre_existing"))
               ("severity" ("critical" "important" "suggestion") :avoid (("major" "Say critical or important.") ("high" "Say critical or important.") ("minor" "Say suggestion.") ("nit" "Say suggestion.") ("low" "Say suggestion.")))
               ("work locations" ("workspace" "worktree" "working copy" "project root")
                :avoid (("working tree" "Say working copy.") ("checkout root" "Say project root."))
                :definitions
                (("workspace" "One checkout of the repository that jj tracks, with its own `@` revision; `jj workspace add` makes one.")
                 ("worktree" "A directory under a ghq clone's `.worktrees/`, or the separate checkout that Claude Code's worktree isolation creates.")
                 ("working copy" "The files of one workspace on disk, which jj snapshots into that workspace's `@` revision.")
                 ("project root" "The directory the task is confined to: the repository or workspace the user named, the workspace an orchestrator assigns, or a workspace the task has you create and use as the root."))))
  :actions (:push :merge :post :delete :release :deploy :jj-write :retry-blocked-command
            :use-override-prefix :change-gate :change-configuration :edit-prompts :mark-ready :signal-process)
  :dimensions ((:owner :own :other)
               (:branch :default :shared :private)
               (:history :fast-forward :rewrite)
               (:item :pull-request :issue :comment)
               (:work :own :others)
               (:change :own :others)
               (:effect :moves-shared-working-copy :local)
               (:approval :granted :missing)
               (:defect :demonstrated :undemonstrated))
  :exhaustive (:push (:post (:owner :other)) :release :deploy :merge :delete :jj-write)
  :require ((:skill "specification" "literal request")
            (:skill "specification" "goal chain")
            (:skill "specification" "must-be qualities")
            (:skill "specification" "success signal")
            (:skill "specification" "traces to a goal")
            (:skill "specification" "changes neither scope nor means")
            (:instructions "main" "In repositories under your own GitHub owners (`takeokunn`")
            (:instructions "main" "Open each pull request there as a draft")
            (:command "qa" "critical and important correctness, security, and data findings, tier 4")
            (:command "qa" "Unproven")
            (:command "qa" "qa-findings counts")
            (:command "qa" "qa-mermaid-check")
            (:command "qa" "depth and its reason")
            (:command "qa" "jj interdiff")
            (:command "qa" "A thread about security, privacy, auth, migration, schema, idempotency, or concurrency is never dismissed")
            (:command "qa" "Required top-level keys: `format_version`, `repository`, `pr`, `head`, `base`, `merge_base`, `depth`, `stack`, `intent`, `base_tip`, `base_commits`, `threads`, `tracks`, `probes`, `findings`")
            (:command "qa" "`stack` requires `base_branch`, `parent_pr`")
            (:command "qa" "each `threads` entry requires `url`, `classification`, `evidence`")
            (:command "qa" "each `tracks` entry requires `name`, `executed`, `count`")
            (:command "qa" "each `probes` entry requires `category`, `result`, `capture`, `doctor`")
            (:command "qa" "Each `findings` entry requires `id`, `track`, `file`, `line`, `severity`, `original_severity`, `status`, `disposition`, `category`, `summary`, `scenario`, `proof`, `refutation`")
            (:command "qa" "`proof` requires `tier`, `command`, `output`, `expected`")
            (:command "qa" "`refutation` requires `result`, `reason`")
            (:skill "specification" "confirm it exits nonzero")
            (:skill "specification" "for each invariant the simplest broken implementation")
            (:skill "specification" "\"Choosing the method\" calls for model checking a design, write the TLA+ model in the scratch directory and run TLC")
            (:skill "specification" "proof it needs: a test in the form the testing skill's \"Choosing the method\"")
            (:skill "specification" "binding visual source")
            (:skill "specification" "visual-fidelity acceptance criterion")
            (:skill "implementation" "Verify behavior in the form the testing skill's \"Choosing the method\"")
            (:skill "implementation" "instead of building the UI from prose")
            (:skill "implementation" "compare screenshots beside the reference image")
            (:skill "testing" "named broken variant, the simplest implementation that violates only the rule under test (a dropped guard, an off-by-one bound, a skipped cleanup), and observe the property fail on each")
            (:skill "testing" "reached zero times is unchecked")
            (:skill "testing" "preconditions on the model's current state")
            (:skill "testing" "## Property strength")
            (:skill "testing" "scripted phase sequence with per-phase expectations are example tests")
            (:skill "testing" "own GitHub owners (\"hard_rules\"), judged by the owner of the remote you push to, verify behavior with properties")
            (:skill "testing" "check the invariants the requirement promises with TLC")
            (:skill "testing" "state the contract in Lean 4")
            (:skill "testing" "Add no test library, model, or proof tool")
            (:reference "review/tests" "\"Property strength\". Flag a property that section calls an example test, a missing broken variant, a broken variant that also breaks rules other than the one under test, and a named state with no reach count")
            (:reference "review/tests" "Flag a verification form the testing skill's \"Choosing the method\" does not select")
            (:skill "ui-design" "compare two or three structurally distinct candidates")
            (:skill "ui-design" "tighter internal spacing than external spacing")
            (:skill "ui-design" "inspect desktop (1440×900) and narrow (390×844) viewports")
            (:reference "review/ui" "Withhold author rationale and prior review findings")
            (:reference "review/ui" "pointer targets under 24 by 24 CSS pixels")
            (:skill "specification" "load the ui-design skill first")
            (:skill "implementation" "the ui lens for any UI change")
            (:command "qa" "| ui | A web, TUI, or GUI surface changes |")
            (:skill "ui-design" "disjoint sum types rather than independent boolean flags")
            (:skill "ui-design" "model-check its state machine in TLA+ with TLC")
            (:skill "ui-design" "verify the layout and contrast inequalities with `z3`"))
  :forbid ("ALLOW_RAW_FILE_OP" "Ask the user about every design branch" "or record the gap as an assumption"
           "becomes a recorded assumption" "smallest diff" "syntax is unverified" "git patch-id"
           "git range-diff" "—"
           ("where practical" :reason "Name the condition the reader should check.")
           ("when possible" :reason "Name the condition the reader should check.")
           ("as applicable" :reason "Name the condition the reader should check.")
           ("where feasible" :reason "Name the condition the reader should check.")
           ("when appropriate" :reason "Name the condition the reader should check.")
           ("when needed" :reason "Name the condition the reader should check.")
           ("where applicable" :reason "Name the condition the reader should check.")
           ("where relevant" :reason "Name the condition the reader should check.")
           ("when practical" :reason "Name the condition the reader should check."
            :except ((:skill "testing" "Hand mutation is left to judgment for example tests; the next sentence makes it mandatory for properties.")))))


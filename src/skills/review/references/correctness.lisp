(reference "review/correctness"
  :title "Correctness"
  "Trace changed files, callers, error paths, unread scope, and non-identifier couplings (wire formats, DB columns, cross-language readers, flags). Any observable behavior shift can break consumers (" (principle "Hyrum's Law") "). Audit concrete steps against abstract state contracts (" (principle "Refinement mapping") "), branch-guard completeness (" (principle "Weakest precondition") "), and overrides accepting fewer inputs or guaranteeing weaker results (" (principle "Liskov substitution principle") ").")

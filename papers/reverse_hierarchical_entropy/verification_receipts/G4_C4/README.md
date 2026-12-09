# G4 C4 bounded verification receipts

These JSON records are copied verbatim from the G4 C4 role directory. They are evidence for the exact source hashes and bounded invocations listed inside each record.

- `formalization_check_0001_counter_bridge_success.json`: Init-only triangular/rectangular counter bridge and generic shared-register arithmetic.
- `formalization_check_0002_counter_invariant_success.json`: Init-only generic accepted/one counter invariant and embedding.
- `formalization_check_0003_register_arithmetic_success.json`: D's exact Init-only natural-number register schedule, grid conversions, final output range and per-layer state envelope, compiled in the G4 worktree.
- `formalization_check_0004_pmf_kernel_memory_failure.json`: two failed PMF import/elaboration attempts (exit 134) under the unchanged memory/CPU/thread ceilings. This is a failure receipt, not a verification receipt.

The receipts do not certify `ReverseHierarchyEstimator.lean`, `ReverseHierarchyTrialSemantics.lean`, the PMF adapter, the concrete marked stopped-trial simulation, terminal risk, expected-time composition, the BOS minimax bridge, or the principal theorem. No `sorryAx` is reported in the successful receipts; the listed foundational axioms remain as reported in the JSON.
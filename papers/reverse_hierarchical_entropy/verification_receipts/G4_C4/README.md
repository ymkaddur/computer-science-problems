# G4 C4 bounded verification receipts

These JSON records are copied verbatim from the G4 C4 role directory. Each success receipt is tied to exact source SHA-256 values and a bounded invocation; the failure receipt is not a verification result.

- `formalization_check_0001_counter_bridge_success.json`: Init-only triangular/rectangular counter bridge and generic shared-register arithmetic.
- `formalization_check_0002_counter_invariant_success.json`: Init-only generic accepted/one counter invariant and embedding.
- `formalization_check_0003_register_arithmetic_success.json`: D's exact Init-only natural-number register schedule, grid conversions, final output range and per-layer state envelope, compiled in the G4 worktree.
- `formalization_check_0004_pmf_kernel_memory_failure.json`: two failed PMF import/elaboration attempts (exit 134) under the unchanged memory/CPU/thread ceilings. This is a failure receipt, not a verification receipt.
- `formalization_check_0005_trial_core_semantics_success.json`: Init-only, Dist-polymorphic exact one-step decomposition into deterministic ordinary-input updates plus the terminal private coin; rejection self-loops; accepted counter updates; terminal output; finite rejected-prefix semantics; and preservation of the accepted/one invariant for every terminal outcome.

The success receipts do not certify the PMF support instantiation, the augmented whole-trial marked kernel with mass `theta_r(p)`, the concrete reachable shared-register invariant, exact full `Fintype.card`, terminal concentration/duration composition, BOS minimax bridge, `ReverseHierarchyPrincipalTheorem`, or a matching G4-C1 PDF. No `sorryAx` is reported in the successful receipts; the listed foundational axioms remain as reported in each JSON.

Exact byte-for-byte runner snapshots for receipts 0001–0005 are preserved under `runners/`. Their README records the SHA-256 values and explains that they are role-root audit snapshots with absolute paths, not portable scripts to execute from the snapshot directory.

Receipts 0006–0009 extend the evidence without changing the status of the whole-trial stochastic theorem: 0006 checks deterministic finite selected/rejected/accepted histories and ordinary duration; 0007 records the concrete Fintype cardinality timeout; 0008 and 0009 record timeouts for the smaller `Fintype.Basic` and `Fintype.Defs` imports. Receipt 0010 (and 0011, if present) records the status of the Fintype-free finite-enumeration/encoding alternative and its triangular-counter bound. A successful generic finite-enumeration receipt does not by itself prove the concrete hierarchy state bound or the BOS compiler adapter.

- ormalization_check_0006_finite_trial_history_success.json: kernel-checks the actual deterministic finite-history semantics for a complete trial, including the first parent-selection sample, arbitrary finite rejected gaps, exactly m accepted child samples, ordinary-duration accounting, and the actual terminal output state for each fixed private coin outcome. This is not yet a probability-mass/marked-kernel proof.

- `formalization_check_0007_trial_cardinality_timeout.json`: exact generic card_trialState attempt; Lean 4.33.1 exceeded the unchanged 28-second wall/27-second CPU limit (exit 124). It is a timeout receipt, not a kernel check. Do not retry the same import closure under the same bound.

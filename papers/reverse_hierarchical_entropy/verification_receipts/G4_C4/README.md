# G4 C4 bounded verification receipts

These JSON records are copied verbatim from the G4 C4 role directory. Each success receipt is tied to exact source SHA-256 values and a bounded invocation; the failure receipt is not a verification result.

- `formalization_check_0001_counter_bridge_success.json`: Init-only triangular/rectangular counter bridge and generic shared-register arithmetic.
- `formalization_check_0002_counter_invariant_success.json`: Init-only generic accepted/one counter invariant and embedding.
- `formalization_check_0003_register_arithmetic_success.json`: D's exact Init-only natural-number register schedule, grid conversions, final output range and per-layer state envelope, compiled in the G4 worktree.
- `formalization_check_0004_pmf_kernel_memory_failure.json`: two failed PMF import/elaboration attempts (exit 134) under the unchanged memory/CPU/thread ceilings. This is a failure receipt, not a verification receipt.
- `formalization_check_0005_trial_core_semantics_success.json`: Init-only, Dist-polymorphic exact one-step decomposition into deterministic ordinary-input updates plus the terminal private coin; rejection self-loops; accepted counter updates; terminal output; finite rejected-prefix semantics; and preservation of the accepted/one invariant for every terminal outcome.

The success receipts do not certify the PMF support instantiation, the augmented whole-trial marked kernel with mass `theta_r(p)`, the concrete reachable shared-register invariant, exact full `Fintype.card`, terminal concentration/duration composition, BOS minimax bridge, `ReverseHierarchyPrincipalTheorem`, or a matching G4-C1 PDF. No `sorryAx` is reported in the successful receipts; the listed foundational axioms remain as reported in each JSON.

Exact byte-for-byte runner snapshots for receipts 0001–0005 are preserved under `runners/`. Their README records the SHA-256 values and explains that they are role-root audit snapshots with absolute paths, not portable scripts to execute from the snapshot directory.

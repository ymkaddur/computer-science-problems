# Partial formal verification

On 2026-12-08, the following twelve declarations were checked with the existing Lean 4.33.1 toolchain (commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`) and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`, with warnings treated as errors:

| File | Checked declarations |
|---|---|
| graph_supported_quadratic_rank/BlockEnergy.lean | opposite_sign_energy, affine_rank_budget |
| affine_state_complexity/IntervalGap.lean | adjacent_gap, finite_cover_width, sorted_cover_lower, image_fits_grid_interval |
| bounded_query_acquisition/Capacity.lean | poolCapacity_succ, poolCapacity_membership, detection_balance |
| continuation_quotients/KernelCore.lean | shared_code_collision, kernel_invariant_of_all_words, description_capacity |

The reported dependencies were subsets of propext, Classical.choice, Quot.sound; kernel_invariant_of_all_words was axiom-free. The checks reported no sorryAx. The introductory comments were subsequently updated to reflect these results; theorem statements and proofs were unchanged. The declarations certify only their displayed statements, not the complete graph classification, reachable-set reduction, decision-tree optimality, or coding theorems. The manuscripts remain working notes pending further review and literature comparison. No toolchain or package was installed for these checks.

To reproduce with the specified toolchain and a prebuilt matching Mathlib environment, run Lean with `-j1 -DwarningAsError=true` on each listed file. The files include explicit axiom checks.

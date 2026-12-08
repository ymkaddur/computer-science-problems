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

## Additional checked components (episode 0003)

The same installed toolchain and Mathlib revision accepted 21 additional
declarations with warning-as-error on 2026-12-08:

| File | Checked declarations |
|---|---|
| product_kernel_continuation/RatioCore.lean | butterfly_inverse_left, butterfly_inverse_right, two_probe_difference, probe_denominator_injective, ratio_lower, ratio_upper, endpoint_width_core, plugin_error_core, midpoint_minimax_upper, midpoint_minimax_lower |
| product_kernel_continuation/PartitionCore.lean | edgeRow_incompatible_iff |
| product_kernel_continuation/ProductMetric.lean | coordinateWeight_pos, coordinateWeight_triangle, productWeight_pos, productWeight_diagonal, productWeight_triangle, productWeight_ratio_optimal |
| hamming_side_information/LineRecovery.lean | hd_triangle, hd_symm, affine_line_distance, ball_line_unique |

All reported axiom dependencies were propext, Classical.choice and
Quot.sound. The first RatioCore run rejected two unused hypotheses under
warning-as-error; both were removed and the subsequent check exited 0.
The product metric file checks the ratio bound for every query and
attainment at an endpoint, for finite product domains with positive
coordinate weights at most one. These results do not kernel-certify
the entire state-complexity, minimax, graph coloring, coding or fast
transform proofs. The cumulative checked component count is 33.

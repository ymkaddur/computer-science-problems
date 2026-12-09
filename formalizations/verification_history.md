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
transform proofs. The cumulative checked component count was 33.

## Additional checks (episode 0004)

The same Lean 4.33.1 and Mathlib revision accepted thirteen additional
declarations with warnings treated as errors:

| File | Checked declarations |
|---|---|
| relative_rank_and_aggregate_sketches/FiberCore.lean | swapped_mass_lower, joint_fiber_identity, sandwich_width, relative_width_identity |
| relative_rank_and_aggregate_sketches/MomentGuarantee.lean | scalar_midpoint_guarantee, mass_sandwich, finite_histogram_reader, massEval_add |
| exact_cubic_sdp_relaxation/GapCore.lean | factored_trace_nonneg, pointwise_gap_identity, pointwise_gap_nonneg, zero_gap_components, quantitative_slack_bound |

All thirteen final declarations report only propext, Classical.choice
and Quot.sound. Initial failed checks (unused hypotheses, tactic
sequencing, real noncomputability, and trace reassociation) were
corrected; the final runs exited 0. The finite_histogram_reader
theorem certifies the actual finite-histogram uniform error guarantee
given an entrywise relative approximation. It does not prove the
dual rank lower bound or the construction cost. The cubic declarations
certify the stated factored PSD trace inequality and contraction gap
identity, not the complete lifted semidefinite epigraph theorem.
The cumulative verified declaration count is 46.

## Episode 0005: full epigraph theorem and additional interfaces

The same Lean and Mathlib versions, with warnings treated as errors,
accepted the following files (21 new theorem declarations):

| File | Checked scope |
|---|---|
| exact_cubic_sdp_relaxation/Epigraph.lean | 17 theorem declarations culminating in the actual two-block `CubicSDPEpigraph.epigraph_exact` |
| matrix_completion_boundary_stresses/Interface.lean | interface_unique, exact matrix interface under full-rank inverses |
| contrast_mass_information/MassBound.lean | mass_gap_factorization, mass_ratio_bound, mass_ratio_attained |

Final axiom prints for the main epigraph theorem, interface theorem and
three mass theorems reported only propext, Classical.choice and Quot.sound.
This certifies exact projected epigraph equality for the cubic SDP-R,
including feasible singular Hessians. It does not certify external
priority, the new zero-gap defect-cone and higher-degree extensions,
the complete matrix-completion algorithm, or full minimax transport.
An independent auxiliary mathematical reviewer read the epigraph
formalization and checked statement alignment; named reviews remain
separately scoped. Total checked theorem declarations: 67.

## Episode 0006: robust rank-one acquisition

Lean 4.33.1 and the same Mathlib revision accepted six additional
declarations with warning-as-error in `robust_rank_one_acquisition/`:

- `RadiusCore.lean`: harmonic_error_lower, harmonic_error_attains,
  balanced_centre_lower, balanced_centre_attains.
- `CycleBound.lean`: cycle_lower_sum, uniform_cycle_radius.

All six final axiom reports contain only propext, Classical.choice
and Quot.sound. The cycle inequality initially had an unreachable
tactic warning, removed before the successful run. These declarations
check sharp scalar decoding and the finite cycle upper-bound algebra;
the graph shortest-path theorem, global sharpness construction and
Jung constant are manuscript proofs, not a complete Lean certificate.
B cumulative checked declaration count: 73.

## Episode 0007: circuit geometry and rigidity of SDP-R

The existing Lean 4.33.1 / Mathlib revision accepted eight new
declarations with warning-as-error:

| File | New checked declarations |
|---|---|
| circuit_jung_geometry/CircuitRadiusCore.lean | signed_sum_upper, unit_circuit_upper, minor_excludes_opposing_sign, rectangular_gap |
| exact_cubic_sdp_relaxation/Epigraph.lean | zero_gap_facts, zero_slack_gradient, zero_gap_defect_cone, strict_anchor_rigidity |

Both final runs exited successfully. The reports contain only
propext, Classical.choice and Quot.sound, with no sorryAx.
The original epigraph_exact declaration was also checked in the
extended file. The four new SDP declarations derive necessary
defect-cone constraints from actual PSD feasibility and zero gap,
and rigidity given a positive spectral margin at an arbitrary
anchor. The converse and separation alternative remain manuscript
proofs. The circuit components do not by themselves certify the
whole TU Jung theorem or the categorical minimax theorem.
The cumulative count of checked B declarations is 81.

## Episode 0007 continuation: approximate categorical separation

The same Lean/Mathlib toolchain accepted three additional declarations
in `categorical_minimax_geometry/RoundedSeparation.lean`:
rounded_cost_bounds, rounded_objective_loss, ratio_threshold.
The successful warning-as-error run reported only propext,
Classical.choice and Quot.sound. These check the finite rounding
and fractional-threshold algebra, not the whole dynamic program,
multiplicative-weights algorithm or complexity reduction.
The cumulative count of checked B declarations is 84.

## Episode 0008: exact categorical decoding, carry periods and joint reader spans

The same Lean and Mathlib environment accepted twelve additional declarations with warning-as-error:

| File | New checked declarations |
|---|---|
| exact_categorical_decoding/ThreeCategoryCore.lean | fixed_four_gap, fixed_four_equality, three_category_switch, three_interval_fill |
| finite_carry_quotients/CarryPeriod.lean | carry_from_residue, carry_coboundary, constant_difference_zero, residual_equiv_iff_period |
| tree_joint_reader_observability/SpanStep.lean | square_polarization, inverse_second_order, affine_stage_sound, span_reader_constancy |

Final checks passed with axiom dependencies contained in propext,
Classical.choice and Quot.sound; no sorryAx. The carry equivalence
is for a scalar rational observable on a finite additive commutative
group. The full computational complexity reductions, general period
discovery algorithm and tree-fiber reconstruction theorem are manuscript
proofs, not fully formalized here. Independent review of the new papers
is pending. The cumulative checked B declaration count is 96.

## Episode 0009: sparse carry spectra, correlated inverse hulls, interval widths

The same Lean 4.33.1 and Mathlib revision accepted twelve further declarations with warnings treated as errors:

| File | New checked declarations |
|---|---|
| composite_carry_spectral_formation/SawtoothSpectrum.lean | geometric_telescoping, weighted_geometric, sawtooth_coefficient, period_forces_coefficient_zero |
| inverse_hulls_of_pattern_spaces/CorrelatedHullCore.lean | square_zero_inverse, joint_functional_iff, product_iff |
| interval_width_decoder_formulations/WidthCore.lean | width_payoff_additive, fractional_violation_iff, top_sum_upper, top_sum_attainment, path_potential_sound |

Final files exited zero; axiom dependencies were contained in propext, Classical.choice and Quot.sound. The finite-field geometric identity is valid whenever its explicit root and nonidentity hypotheses hold. The period lemma proves the necessary vanishing of a coefficient under a nontrivial translation phase. The hull criterion is formalized for submodules, not the whole Cayley--Hamilton and cycle-power proof. The interval lemmas certify finite-sum, threshold and path inequalities, not the integer-optimization implementation. Cumulative checked B declarations: 108. Full mathematical and priority review of the new papers is pending.

## Generation-3 A: Gram correction and finite-precision equivalence

On 2026-12-09, two `Init`-only sources were checked independently with the existing Lean 4.33.1 toolchain. Each run used one Lean thread, warnings as errors, a 28-second wall timeout, a 28-second CPU limit, and a systemd user cgroup with `MemoryMax=805306368`, `MemorySwapMax=0` and `TasksMax=32`. No package build, dependency download or toolchain installation occurred.

| File | Representative axiom prints | Result |
|---|---|---|
| `Scientific/Algebra/FinitePrecision.lean` | `finite_contraction_schedule`, `finiteCoordinateEquivSchedule`, `finite_precision_normal_form_schedule`, `finite_doubling_contraction` | Exit 0; all four depend on no axioms. |
| `Scientific/Algebra/GramLifting.lean` | `gram_add_scale`, `gram_correction_of_cross`, `gram_lift_of_quadratic_vanishes`, `gram_lift_square_zero` | Exit 0; all four depend on no axioms. |

The successful finite-precision run was `2026-12-09T16:16:45.931434839Z` through `16:16:48.267956081Z`. Two earlier source-level failures were corrected: unavailable equivalence syntax under `Init`, then the absence of `Equiv`; no theorem from those runs is counted. The successful bilinear run was `2026-12-09T16:24:04.714381285Z` through `16:24:04.997146645Z`. Its immediately preceding run exposed one unclosed definitional unfolding of `gram`; adding `rfl` closed that goal without changing the statement or assumptions.

These checks certify the displayed abstract bilinear correction and finite logical inversion statements. They do not certify the separate `MatrixGramLifting.lean` candidate, the existence of split-surjectivity certificates, dyadic valuation gains, compatible lift enumeration, good-BONG classification, Beli's integral representation theorem, lattice saturation, the complete CSP-0019 decision criterion or a minimum-factor constructor. The checked declarations are an A contribution and are not added to B's historical cumulative declaration count.

## Attempted stopped-occupation check: no elaboration

On 2026-12-09 a single bounded attempt was made to check the initial
`Scientific/Inference/StoppedOccupation.lean` candidate with the existing
Lean 4.33.1 executable. The attempted source SHA-256 was
`7B6473975F5FE8B1589D6E519217D54F44C6FCF4A8B494DC70025AB5742B9B23`.
The shared computation lease was acquired atomically and released after the
process exited. Limits were one thread, a 24-second wall/CPU bound, a 768 MiB
address-space cap and the existing prebuilt dependency cache.

The Lean runtime terminated before source elaboration with
`failed to create thread`, exit code 6, after 0.159 seconds. No declaration,
axiom print, import, or package target was checked. The source subsequently
received proof-script robustness edits and remains a working candidate. This
attempt adds zero verified declarations and does not change any historical
verification count.

## Sparse-fiber check: bounded timeout

The existing Lean 4.33.1 executable and cached Mathlib revision
`0df444a360eaa60ab8c11dca51a86af692955474` were selected and the dependency
revision and exact source hash were checked. The attempted source was
`Scientific/Inference/SparseFiber.lean`, SHA-256
`a192f8fd2643f4d62a8226226b7a6b7c2567d6c3df7ad44a95c15bba5c6f53e9`.
The single bounded check started at 2026-12-09T16:36:51.364689491Z and ended at
2026-12-09T16:37:17.445381935Z, with exit code 124. The enforced systemd user
cgroup had MemoryMax=805306368 bytes, MemorySwapMax=0 and TasksMax=32; the
invocation used one Lean thread, a 27-second timeout with one-second kill
grace, and no package build or dependency download. No theorem diagnostic
or axiom print was produced. The owned shared computation lease was released
after observed exit. No verification credit is assigned. The dependent
`SparseFiberDimension.lean` bridge remains uncompiled; no repeated or
larger-budget check is inferred or authorized by this receipt.

## Generation-3 B: finite support-graph decomposition

The Init-only source `Scientific/Inference/FiniteReachability.lean` was
checked with Lean 4.33.1 on 2026-12-09. Each invocation used the existing
toolchain, one thread, the shared computation lease, a 27-second wall timeout
with one-second kill grace, and a systemd user cgroup with
MemoryMax=805306368 bytes, MemorySwapMax=0 and TasksMax=32. No package build,
installation or dependency download was performed.

The initial four-declaration version (SHA-256
`aab50711f8b974033d2414b6afe0f6994972b9b5a3c9e23fa88efcc574db3e11`)
exited zero from 16:45:31.930433479Z through 16:45:32.302971306Z.
The first subtype-extension attempt (SHA-256
`06782f4dbf2b028512c2234c87873c9ec5bd048b51e7b4acd641b8b11b5b244f`)
exited one from 16:50:12.226027991Z through 16:50:14.444151383Z
because of an invalid anonymous constructor in the subtype proof.
No verification credit is assigned to that failed run.

The final corrected source (SHA-256
`e78a7a115da3f5efbb48f84746d87278d943a3410019cacce8009573cd221971`)
exited zero from 16:50:53.671153301Z through 16:50:55.913333008Z.
Its representative axiom prints reported:

| Declaration | Axioms |
|---|---|
| path_iff_of_edge_iff | none |
| terminal_edge_closed | none |
| terminal_class_internal_paths | none |
| reaches_terminal | propext, Classical.choice, Quot.sound |
| transient_path_to_exit | propext, Classical.choice, Quot.sound |
| transient_subtype_exit | propext, Classical.choice, Quot.sound |

No sorryAx occurs in the successful final run. All three invocations released
their owned leases after exit. These checks cover finite directed
reachability, closed terminal classes and the existence of an exit path on the
actual transient subtype. The six representative declarations are a new
verified component, separate from the historical 108-declaration record.
The ordered-field mixture, numerical occupation and affine chart, real-limit
argument, entropy deficit and full statistical decision statement remain
outside this kernel check. The new `AffineKernelChart.lean` is an uncompiled
working candidate. The existing Mathlib import timeout has not been resolved.

## Generation-3 A continuation: saturation traces and defect cosets

Three further `Init`-only modules were checked under the same Lean 4.33.1, one-thread, warning-as-error, 28-second and 768 MiB cgroup policy:

| File | Representative axiom prints | Result |
|---|---|---|
| `Scientific/Algebra/FiniteSaturation.lean` | `Trace.length_le_defect`, `buildTrace_length_le_defect`, `terminal_of_no_represented_step` | Exit 0; all three depend on no axioms. |
| `Scientific/Algebra/DefectCoset.lean` | `sameAt_refl`, `sameAt_symm`, `sameAt_trans` | Exit 0; all three depend on no axioms. |
| `Scientific/Algebra/MinimumTransfer.lean` | `minimumFactor`, `feasible_iff` | Exit 0; both depend on no axioms. |

The successful saturation run was `2026-12-09T16:36:49.699455438Z` through `16:36:50.100789022Z`. Its first run exposed only an over-general universe declaration and unavailable `Init` tactics; those interface defects were removed before the successful check. The defect-coset run was `2026-12-09T16:42:03.048520810Z` through `16:42:05.107700339Z`; the extended-defect revision was rechecked successfully from `17:11:57.501472999Z` through `17:11:57.877485428Z`. The minimum-transfer run was `2026-12-09T16:45:37.096278296Z` through `16:45:37.431119235Z`; its first run exposed only the same universe linter and an unavailable `Nonempty.map` convenience declaration.

After adding the reusable `SplitCorrection` package, `GramLifting.lean` was rechecked from `2026-12-09T16:44:29.332400597Z` through `16:44:31.279495680Z`. The original four declarations and the new `split_gram_correction` and `split_gram_lift_square_zero` all printed as axiom-free.

The full `MatrixGramLifting.lean` candidate and the reduced `MatrixSplitCross.lean` bridge were each tried once with one thread, 28 seconds, `MemoryMax=1073741824`, no swap, and Lean allocator bound 960 MiB. They timed out at `2026-12-09T16:39:34.271582734Z` and `16:41:30.548188522Z` respectively, without a theorem or axiom result. The limit was not raised beyond the common-charter ceiling. These timeouts do not alter the unchecked status of the concrete matrix specialization.

`FiniteSaturation` certifies the generic well-founded recursion only after a domain supplies a complete represented successor selector, strict defect decrease, terminal constructor and witness pullback. `DefectCoset` certifies the abstract quotient relation only after a domain supplies the exponent-two squareclass laws and defect-threshold closure. `MinimumTransfer` assumes the factor-to-lift and lift-to-factor maps. None of these modules proves the corresponding dyadic lattice hypotheses.

## Generation-3 A closure continuation: orbit, precision and structural foundations

Eight dependency-light sources were checked under the same Lean 4.33.1, one-thread, warning-as-error, 28-second and 768 MiB systemd-cgroup policy. No package build, dependency download or toolchain installation occurred.

| File | New checked declarations | Result |
|---|---|---|
| `Scientific/Algebra/FiniteSaturation.lean` | `Trace.length_mul_le_defect`, `buildTrace_length_mul_le_defect` | Exit 0; dependencies are limited to standard `propext`. |
| `Scientific/Algebra/DefectCoset.lean` | `good_listProduct`, with `DefectSquareclass.ofExtendedDefect` forming threshold closure from an extended relative defect whose square class has value infinity | Exit 0; printed theorem axiom-free. |
| `Scientific/Algebra/PrecisionBudget.lean` | `output_le_working`, `stabilization_le_working`, `survives_two_divisions`, `inclusion_error_margin` | Exit 0; the two `max` simplification statements use standard `propext`; the two loss inequalities are axiom-free. |
| `Scientific/Algebra/OrbitMultiplicity.lean` | `residual_le_four`, `residual_add_transferred`, `background_total_preserved`, `exists_compressed_multiplicity`, `reachBy_blocks`, `canonical_reachable` | Exit 0 after correcting the initial arithmetic-only normalization; the final theorem proves an actual sequence of legal six-copy reflections. No `sorryAx`; arithmetic rewriting reports only standard `propext` where applicable. |
| `Scientific/Algebra/SixCopyReflection.lean` | `fiveOneTotal_eq`, `reflect_repeated`, `reflect_background`, `reflect_involutive` | Exit 0; no `sorryAx`; the involution statement is axiom-free and simplification statements use standard `propext`. |
| `Scientific/Algebra/BongAlternation.lean` | `adjacent_sum_le`, `reverse_adjacent_sum_le` | Exit 0; only standard `propext` is reported. |
| `Scientific/Algebra/ScaledOrthogonality.lean` | `normalized_transform_forces_unit`, `no_normalization_of_nonunit` | Exit 0; both axiom-free. |
| `Scientific/Foundations/CommonQuotient.lean` | `commonRepresentation_iff_sensorDecoders`, `target_eq_of_sensor_eq` | Exit 0; both axiom-free. |

The successful final runs were:

- fixed-drop saturation: `2026-12-09T17:02:54.005741818Z` through `17:02:54.464036944Z`;
- defect products: `17:03:17.204283521Z` through `17:03:17.631266943Z`;
- fixed precision: `17:03:22.264951506Z` through `17:03:22.522870540Z`;
- common quotient: `17:03:28.773014790Z` through `17:03:28.985987271Z`;
- scaled orthogonality: `17:03:34.706419597Z` through `17:03:34.977761328Z`;
- final legal orbit reachability: `17:11:49.472689362Z` through `17:11:51.194109896Z`;
- six-copy residue reflection: `17:05:53.578362178Z` through `17:05:53.885968662Z`.
- alternating BONG arithmetic: `17:12:04.140732506Z` through `17:12:04.326770025Z`;
- revised scaled-orthogonality obstruction: `17:12:10.066270966Z` through `17:12:10.288665536Z`.

Source-level failures preceding those runs were confined to proof interfaces: a trace-zero simplification, unavailable `List.Forall`, two residue-addition orientations, and an initial orbit normalization that performed an illegal transfer at multiplicity four. An adversarial review also identified that a finite natural number cannot represent the infinite defect of the identity squareclass. The final sources use an extended defect with an actual infinity value and an inductive reachability certificate with residual in `{1,2,3,4}` for positive multiplicity. No theorem from a failed or superseded run is counted.

These checks close the finite arithmetic and residue-combinatorics used by the CSP-0019 manuscript: four-copy multiplicity transfers, the five-versus-one residue exchange, a two-unit saturation drop, finite defect-product closure, and the fixed input/working precision inequalities. At this cut they did not yet prove the integral matrix identity, orbit-extension transport or exact diagonal recovery; those are covered by the later section below. The common-quotient check is a separate structural-foundation result and does not change any CSP status.

## Generation-3 inference extensions: static validation only

The scalar-generic stopped-occupation revision and `CesaroBridge.lean` were
not submitted to another local Lean invocation. The
execution conditions had not materially improved: a separate authorized
generation-3 diagnostic reached the pinned executable under a 1 GiB cgroup but
timed out even for a three-line file importing only `Mathlib.Data.Real.Basic`.
Repeating a heavier source under the same one-thread and 30-second ceiling
would not distinguish theorem elaboration from dependency loading.

Static checks verified the scoped source allowlist, resolved Lake roots,
absence of `sorry`, `admit` and declared axioms, exact Mathlib declaration
names used by the new algebra, relative documentation links, and clean Git
whitespace. These checks are not kernel verification and add zero checked
declarations.

## Generation-3 A end-to-end transport and recovery interfaces

Five further dependency-light sources were checked on 2026-12-09 with Lean
4.33.1, one thread, warnings as errors, a 28-second wall/CPU bound, a 768 MiB
systemd user cgroup, no swap and the existing prebuilt cache. No package build
or dependency download occurred.

| File | Checked declarations | Result |
|---|---|---|
| `Scientific/Algebra/AdjoinTransport.lean` | `map_inAdjoin`, `inverse_inAdjoin`, `inAdjoin_map_iff` | Exit 0; all three axiom-free. |
| `Scientific/Algebra/DiagonalGramRecovery.lean` | `recover_diagonalCongruence`, `recover_close_at_working` | Exit 0; exact function equality reports only `Quot.sound`; the finite-precision theorem is axiom-free. |
| `Scientific/Foundations/ProtectedReduction.lean` | `project_run`, `decision_run_iff`, `compose` | Exit 0; all three axiom-free. |
| `Scientific/Algebra/SixCopyIntegralMatrix.lean` | `reflectionGram_eq_nineIdentity` | Exit 0; the concrete integer identity `(3I-J)^t(3I-J)=9I` is axiom-free. |
| `Scientific/Algebra/MinimumSaturationConstructor.lean` | `minimumConstructedFactor` | Exit 0; axiom-free composition of the two prior checked kernels. |

The successful runs were:

- extension transport: `2026-12-09T17:27:56.706518443Z` through
  `17:27:59.005581803Z`;
- protected reduction composition: `17:28:30.144741239Z` through
  `17:28:30.631836471Z`;
- two-stage precision-budget/diagonal-recovery check:
  `17:29:28.516317011Z` through `17:29:30.749787506Z`.
- concrete six-copy integer matrix: `17:36:02.832588496Z` through
  `17:36:04.958332284Z`.
- minimum-saturation composition: `17:38:23.300313562Z` through
  `17:38:24.509719327Z`.

The first protected-reduction composition attempt exposed missing equality
hypotheses between the intermediate decision and transition functions. The
final theorem requires those equalities explicitly and then composes both the
future-action law and witness pullback. The first diagonal-recovery invocation
failed before elaboration because a direct source check lacked the local module
root. A fail-closed two-stage runner compiled `PrecisionBudget` with the correct
package root and then checked the exact final source. Neither failed invocation
receives theorem credit.

The first multi-import invocation for `MinimumSaturationConstructor` was blocked
before Lean by a shell separator in the private source-list argument; the second
compiled only the last dependency because the wrapper forwarded the loop
variable instead of the full list. After switching to a comma-delimited list and
forwarding the exact dependency specification, the final bounded run compiled
both dependencies and the composition theorem successfully. Those wrapper
failures receive no theorem credit.

The executable reference constructor core was also syntax-checked and ran its
deterministic self-test successfully. It verifies the concrete six-copy matrix
over moduli `4,8,16,32`, legal multiplicity traces, the fixed precision budget
and integer diagonal recovery. A toy backend exercises strict saturation,
witness pullback and ordered-width orchestration; it is not a Gram-factor or
local-field representation test. Backend completeness and the soundness of the
direct factor predicate remain explicit contracts. This is implementation
validation, not a local-field experiment or a Lean theorem.

## Generation-3 B: finite recursive selector ranks

The Init-only source `Scientific/Inference/FiniteSelectorLaw.lean`
was checked with Lean 4.33.1 under the existing exclusive shared lease,
one thread, 27-second wall/CPU limit with one-second kill grace,
MemoryMax=805306368 bytes, MemorySwapMax=0 and TasksMax=32.
The first path-law source (SHA-256
`1eb173b95d32a2113b7dd87f825b0635211c7cf24c58f08c8679d7c585b201f3`)
passed with four representative prints from 17:22:22.873624828Z
through 17:22:24.949225503Z. The extended recursive-rank source
`0e0ca2e1d3ebac6bf5d8fdddd58475fa34262c985f7aba43ac7a9faad7b744f9`
failed at a reflexive residual count-equality goal
(17:23:39.794959020Z through 17:23:40.663671806Z); no new
declaration is credited from that failed run.

The final source SHA-256
`27aa243ef12a21e3ad067deb7a593d6579afb70c1bc94912606435d064dfc676`
passed from 17:24:06.280353371Z through 17:24:07.046794920Z,
exit 0. Its representative axiom prints were:

| Declaration | Axioms |
|---|---|
| graftedPaths_eq | propext, Quot.sound |
| pathLaw_graft_eq | none |
| pathLaw_graft_perm_of_leaves_perm | propext, Quot.sound |
| graftedPaths_perm_constant | propext, Quot.sound |
| leaves_length | propext |
| pathLaw_length | propext |
| rank_succ_refines | none |
| rank_graft_common | propext, Quot.sound |
| rank_graft_succ_of_leaves_perm | propext, Quot.sound |

No sorryAx occurs in the successful final run. All three invocations
released their owned leases after observed exit. Count the nine final
representative declarations once, separately from the six verified
finite support-graph declarations and historical records. The
declarations establish actual recursive full-tree rank composition and
exact path multiplicities. They do not prove the field-code
construction, causal-coupling probability bound, asymptotics, or
source energy upper theorem. No Mathlib build, import-time retry of a
failed heavy source, experimental run or resource escalation occurred.

## Generation-3 B: bounded simple paths and quantitative propagation

The extension of `Scientific/Inference/FiniteReachability.lean` was
checked under the same Lean 4.33.1 one-thread, 27-second CPU/wall
bound (one-second kill grace), 768 MiB systemd-cgroup and exclusive
shared-lease policy. The first source
`ecfd2fb587c101276e330c6a72e88267a5ac2b1549cafa105512a059ab715913`
exited one (17:43:21.524216013Z through 17:43:23.985413624Z) because
the induction hypothesis needed the endpoint argument. The next
source `ad3b0049b01d1a53f5b80727d273a0c4ac14fde1ea801f1290a208c03781864a`
exited one (17:44:46.128393116Z through 17:44:48.539004151Z) on an
unused-argument warning treated as an error. Neither receives credit.
A subsequent attempt was blocked by the shared lease before execution;
the other owner's lease was not modified.

The final exact source SHA-256
`f90c45744d630845764fbfae2d9ed63fe1287ce903b5d64f275f480bef939cf5`
passed from 17:46:36.120651337Z through 17:46:38.286396952Z, exit zero.
The six earlier graph declarations were replayed, and three additional
representative declarations printed:

| Declaration | Axioms |
|---|---|
| Path.exists_bounded_list | propext, Classical.choice, Quot.sound |
| ListedPath.propagate_bound | none |
| uniform_propagation_to_target | propext, Classical.choice, Quot.sound |

No sorryAx occurs. Count three new representative declarations, not
nine new declarations. The last theorem uses monotonicity only along
the iterated bound, not a global expansiveness assumption. The
ordered-field scalar instantiation and `FinitePacketAlgebra.lean`
are working candidates; no heavy Mathlib replay was performed.
## Pathwise residual extension: no repeated Mathlib run

`Scientific/Inference/StationaryResidual.lean` was added after the preceding
diagnostic boundary.  It imports B's checked `FiniteReachability` path
interface and adds only the ordered-field specialization of its abstract
propagation theorem: the local residual inequality, the common-weight scalar
iterate and its caller-supplied coarse envelope.  Loop erasure and path-length
control are therefore not duplicated.  The sharper actual-weight formula
remains in the mathematical note.  The file is a working candidate and was not sent to
another Lean process.  The authorized environment still has no compliant
prebuilt artifact that completes the minimal real/Mathlib import under the
one-thread, one-GiB and thirty-second ceiling, so repeating the same invocation
would not be a materially changed verification condition.

Static validation checked its imports, Lake root, theorem names, scoped
allowlist, absence of proof placeholders and declared axioms, and Git
whitespace.  This adds zero kernel-checked declarations.  Two separate
successful Init-only receipts were observed in C's isolated worktree and remain
C's evidence at their exact hashes:

- `EntropyTrialMachine.lean`, SHA-256
  `29F227CBE0A766BD0F5094D65B6107FF40151FD832A23ABF44647319927CE442`,
  for `trialTransition_done` and `allocatedStateCount_formula`, both axiom-free;
- `SharedLayerRegister.lean`, SHA-256
  `1BA110077F3A7BCEC886CC57B98EDE350CA0009FAED79B6C33BD4B50C3033EF5`,
  for `registerAfter_eq` (depending on `propext`) and the axiom-free
  `sharedLayerStateCount_formula`.

Those receipts are not verification of the PMF/history law, padded hierarchy,
concrete estimator, exact cardinality theorem, BOS compiler, principal risk
theorem, or this residual module, and they add nothing to D's checked count.

## Generation-3 D: shared-register invariant

The new Init-only source
`Scientific/Inference/SharedRegisterInvariant.lean` was checked with the
existing Lean 4.33.1 executable after the successful Init-only evidence made
this a materially changed verification condition.  Both attempts used the
single shared atomic lease, one Lean thread, warning-as-error, a 28-second
wall/CPU ceiling, a systemd user cgroup with `MemoryMax=805306368`,
`MemorySwapMax=0` and `TasksMax=32`, and an exact source copy whose SHA-256 was
verified before invocation.  No package build, dependency download or
toolchain installation occurred.

The first source version, SHA-256
`3AB757F23E46F3DD8928B3BEF2DD879B3F372CB223A8D8162F3910F33412FCD8`,
ran from `2026-12-09T17:55:41.155391164Z` through
`2026-12-09T17:55:43.459887889Z` and exited one.  It exposed three local
arithmetic proof defects and unused simp arguments.  No declaration from that
source version is counted.

The corrected source, SHA-256
`A06E551634CA005BA4F1147156108AF2D9A6DBC22812ADD34AB450A97A15052A`,
ran from `2026-12-09T17:56:13.312903632Z` through
`2026-12-09T17:56:15.516256044Z` and exited zero.  Its axiom prints were:

| Declaration | Axioms |
|---|---|
| `register_lt_bound` | `propext` |
| `register_after_bit_lt_bound` | `propext`, `Quot.sound` |
| `next_register_eq` | `propext` |
| `next_register_lt_bound` | `propext` |

No `sorryAx` occurs.  Both owned leases were released only after the observed
wrapper exits.  The successful check certifies the generic arithmetic facts:
valid shared-register values and post-bit values lie below the literal finite
bound, and an exact denominator factor transports the accumulator into the
next layer without truncation or wrap.  It does not certify the caller-side
hierarchy hypotheses, the PMF law, target identity, state reachability, whole
estimator or risk theorem.  The two exact private receipts preserve both the
failed and successful source histories.

After rebasing onto the later canonical graph/packet commit, the staged Git
blob was rehashed byte-for-byte as
`A06E551634CA005BA4F1147156108AF2D9A6DBC22812ADD34AB450A97A15052A`.
The staged canonical `FiniteReachability.lean` blob likewise rehashes as
`F90C45744D630845764FBFAE2D9ED63FE1287CE903B5D64F275F480BEF939CF5`.
Different hashes observed on the Windows checkout were solely CRLF working-tree
renderings and are not the published Git source bytes or the checked source
versions.

## Generation-3 D: exact finite dyadic risk allocation

`Scientific/Inference/GeometricRiskBudget.lean` isolates the finite numerator
for the layer failure allocation `delta / 2^(r+2)`. The first source hash
`4C4032C28CE346736E3D81492EEF5234E1BAF5D0EE317D0C207C9EE16669C1E3`
failed at the final power-of-two normalization (exit one, from
`2026-12-09T18:25:29.223471343Z` through `18:25:31.732450932Z`); no declaration
is counted from it. The corrected source SHA-256
`03B427D7760FA1F502C5E7940DD881FB4E6C8D5723F36B66534F551148DD6AC7`
passed with Lean 4.33.1 from `2026-12-09T18:25:45.298730932Z` through
`2026-12-09T18:25:45.676203443Z`, exit zero, one thread, warning-as-error,
28-second CPU/wall ceiling, 805306368-byte cgroup, no swap and 32 tasks.
The checked declarations are `geometricNumerator_add_one`,
`geometricNumerator_lt_pow`, and `finite_failure_budget_numerator`; each
prints only standard `propext` and `Quot.sound`, with no `sorryAx`.

The result proves exactly that the first `R` dyadic layer budgets have
numerator `2^R-1` over denominator `2^(R+1)`, hence their sum is strictly below
`delta/2`. It does not prove any layer's Hoeffding estimate, stopped-trial
independence, the state/time envelopes, or the principal theorem. The failed
and successful receipts are retained separately in the D owner directory.

## Generation-3 D: finite-dimensional packet interface candidate

`Scientific/Inference/FinitePacketFormation.lean`, SHA-256
`48DB950E926D27799B5A485FD08C6477FF48B337C44F06A83CB53B0EB87296CC`, adds a
Mathlib-dependent generic rank-nullity interface: a map between
equal-dimensional finite-dimensional spaces whose range lies in a proper
subspace has nontrivial kernel. Its mass-preserving endomorphism corollary
places the defect range in the kernel of a nonzero total-mass functional and
produces a nonzero fixed vector. This is the linear-algebra core of the
recurrent-class stationary-row existence argument.

The source is a working candidate, not kernel-checked. The current authorized
Lean 4.33.1 / Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` environment has
not completed even the earlier minimal Mathlib import under the bounded
resource ceiling. No repeated heavy invocation was made. Absolute-value
positivity, normalization, irreducibility-to-strict-positivity, the transient
`I-Q` injectivity instance and actual BOS matrix/chart instantiation remain
separate obligations. Static source inspection and absence of proof
placeholders do not add kernel-checked declarations.

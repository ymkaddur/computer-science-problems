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

## Generation-3 A continuation: binary good-BONG norm witness

`Scientific/Algebra/BinaryNormWitness.lean` was checked with the pinned Lean
4.33.1 executable, one thread, warning-as-error, a 28-second wall/CPU ceiling,
768 MiB systemd cgroup, no swap and the existing prebuilt cache. No package
build or dependency download occurred.

| Declaration | Scope | Axiom report |
|---|---|---|
| `cross_term_survives` | If the valuation of the doubled cross term is strictly below both diagonal valuations, the valuation of the binary sum norm equals the cross-term valuation. | `propext`, `Quot.sound`; no `sorryAx`. |
| `binary_norm_realizes_minimum_when_cross_is_strict` | In the same strict case, the sum norm realizes the minimum of the three coefficient valuations. | `propext`, `Quot.sound`; no `sorryAx`. |
| `first_diagonal_realizes_minimum`, `second_diagonal_realizes_minimum` | Each diagonal coefficient realizes the minimum under its corresponding pair of weak inequalities. | `propext`, `Quot.sound`; no `sorryAx`. |
| `binary_minimum_has_norm_witness` | For every finite-valued additive interface, the minimum of the two diagonal and doubled cross-term values is attained by one of the two basis vectors or their sum. | `propext`, `Quot.sound`; no `sorryAx`. |

The original strict-case run was `2026-12-09T17:55:03.771310756Z` through
`17:55:03.997124968Z`. The complete finite-valued minimum theorem passed from
`2026-12-09T18:08:16.587146970Z` through `18:08:19.021912761Z`, exit 0. Earlier
runs exposed a missing strict-case proof, equality orientation errors, and an
unsuitable attempt to add `CommRing` algebra to the `Init`-only file; those runs
receive no theorem credit. The final theorem uses only the exact
strict-unequal-valuation law in the `ValuedAdditive` structure. Instantiating
that law with a concrete dyadic DVR remains open: the `Nat` codomain records
finite values and cannot assign the infinite valuation to zero. A faithful
instantiation needs an extended value type or bounded truncation, plus the
identification of the cross term with `2b`. Orthogonal projection/induction
also remain unproved. This is a checked finite-valued binary norm-generator
theorem, not a formalization of good-BONG formation as a whole.

## Generation-3 A continuation: extended-value binary norm witness

`Scientific/Algebra/ExtendedBinaryNormWitness.lean` was checked with the
pinned Lean 4.33.1 executable using the same fail-closed wrapper, one thread,
warning-as-error, 28-second wall/CPU ceiling, 768 MiB cgroup and no swap. The
codomain is `Option Nat`, with `none` as infinity. The interface explicitly
requires that the infinite value occurs exactly at its additive identity, and
that addition is associative, commutative and unital.

| Declaration | Scope | Axiom report |
|---|---|---|
| `binary_minimum_has_norm_witness` | For every extended-valued additive interface satisfying the unequal-value minimum law, one of the two diagonal inputs or their sum attains the minimum of the three coefficient values; zero may have infinite value. | `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. |

The reproducible successful run was `2026-12-09T18:27:28.485820711Z` through
`2026-12-09T18:27:31.051246858Z`, exit 0. This repairs the zero-at-infinity
defect of the earlier `Nat`-valued interface at the abstract additive-valuation
level. It does not construct a valuation on a dyadic local field, prove
`v(2b)=v(2)+v(b)`, identify the represented norm polynomial, generate the
norm ideal of an actual lattice, or formalize orthogonal projection and BONG
induction. No concrete DVR instantiation is claimed.

The source was subsequently strengthened from an additive-only interface to
`ValuedCommRing`, which supplies a commutative ring, an extended valuation
`Option Nat`, `v(0)=∞` iff zero, `v(1)=0`, multiplicativity, the
nonarchimedean inequality, and strict unequal-value equality. It defines the
actual binary quadratic form
`Q(x,y)=a*x^2+(2*b)*x*y+c*y^2` and checks:

| Declaration | Scope | Axiom report |
|---|---|---|
| `binaryForm_first_basis`, `binaryForm_second_basis`, `binaryForm_sum_basis` | `Q(1,0)=a`, `Q(0,1)=c`, `Q(1,1)=a+2b+c`. | `propext`; no `sorryAx`. |
| `binaryForm_recover_cross` | Recover `2b` from `Q(1,1)-Q(1,0)-Q(0,1)`. | `propext`; no `sorryAx`. |
| `value_doubledCross` | `v(2b)=v(2)+v(b)` in the extended value monoid. | No axioms. |
| `binaryQuadraticForm_minimum_has_norm_witness` | One of the three represented basis-combination norms attains `min(v(a),v(2b),v(c))`. | `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. |
| `binaryQuadraticForm_value_ge_min` | Every represented `Q(x,y)` has value at least that coefficient minimum. | `propext`, `Quot.sound`; no `sorryAx`. |
| `binaryQuadraticForm_minimum_attained` | Combines the universal lower bound and an explicit attaining witness: the minimum value among all binary norms equals the minimum coefficient value. | `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. |

The final reproducible check passed at `2026-12-09T18:50:43.504517742Z`–
`18:50:45.916867051Z`, exit 0, under the same Lean 4.33.1 one-thread,
warning-as-error, 28-second, 768 MiB/no-swap lease. This is now a substantive
valued-commutative-ring theorem, including the actual `2b` coefficient and
the valuation minimum of all represented binary norms. It is not yet a
concrete dyadic DVR instance, an ideal-equality theorem in the local ring,
or the orthogonal projection / induction producing successive good-BONG
components.

## Generation-3 A continuation: weighted representative score filtration

`Scientific/Algebra/WeightedSpanReduction.lean` was checked with the pinned
Lean 4.33.1 executable, one thread, warning-as-error, 28-second wall/CPU
ceiling, 768 MiB systemd cgroup and no swap. Its main declaration
`weighted_representatives_preserve_threshold_span` proves that if every
original candidate is spanned by retained candidates of at least its score,
and the retained list is a sublist of the original, then every score-threshold
span is exactly preserved. The proof is generic over a `SpanSystem` satisfying
membership, monotonicity and span-transitivity; it does not assume a particular
field or polynomial representation.

The successful run was `2026-12-09T18:33:20.901369738Z` through
`2026-12-09T18:33:23.020735319Z`, exit 0. Printed dependencies are
`propext` and `Quot.sound`; no `sorryAx`. The theorem formalizes the weighted
filtration invariant used by the inherited exterior-signature algorithm. It
does not construct a greedy independent-representative list, prove the
polynomial coefficient-span transport, or establish the multivariate join
operation. The exact representative certificate and `SpanSystem` instantiation
remain separate proof obligations.

The module was strengthened with the converse theorem
`validRepresentatives_iff_thresholdSpans`: for a retained sublist, the
representative-certificate condition is equivalent to equality of all
score-threshold spans. This uses the `SpanSystem.mem` law in the reverse
direction. The successful check was `2026-12-09T18:39:08.116525759Z` through
`2026-12-09T18:39:10.317830474Z`, exit 0; both declarations print only
`propext` and `Quot.sound`, with no `sorryAx`. This is an exact characterization
of the score-filtration invariant, not a proof that a particular greedy
algorithm constructs such a representative list for polynomial vectors.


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

## Generation-3 A continuation: exact sensor-fiber factorization

`Scientific/Foundations/CommonQuotient.lean` was rechecked with Lean 4.33.1,
one thread, warning-as-error, the inherited 28-second wall/CPU ceiling,
768 MiB systemd cgroup and no swap. The new declaration
`sensorFactorsThrough_iff_fiberConstant` proves that a sensor target factors
through the sensor image (using a total `Option`-valued decoder, `none` outside
the image) if and only if the target is constant on every sensor fiber.

The successful run was `2026-12-09T18:29:46.855084896Z` through
`2026-12-09T18:29:49.158317407Z`, exit 0. Its printed axiom dependencies are
`propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx`. The two earlier
CommonQuotient declarations remain axiom-free. The new theorem is set-theoretic:
it does not establish linear row-space formation, measurable decoders,
computationally efficient representative selection, or shared-carrier
formation costs.

The theorem was then strengthened to make the off-image contract explicit:
the existential decoder must return `none` on every observation outside the
sensor image. The auxiliary `fiberDecoder_eq_none_iff_not_in_image` proves
that property for the canonical choice-based decoder. The final source passed
again from `2026-12-09T18:34:27.345217147Z` through
`18:34:27.763378032Z`, exit 0, with the same axiom report and no `sorryAx`.
This final receipt supersedes the earlier weaker existential statement.

## Generation-3 A continuation: witness-validity-preserving protected reductions

`Scientific/Foundations/ProtectedReduction.lean` now carries explicit
`sourceWitnessValid` and `targetWitnessValid` predicates. Each reduction's
`pullback_valid` field states that a valid target witness pulls back to a valid
source witness. Composition takes an equality identifying the intermediate
validity predicates, then proves that the composed pullback preserves validity
in addition to the existing decision and finite-action laws.

The final source passed Lean 4.33.1 from `2026-12-09T18:37:55.389979151Z`
through `18:37:57.814875031Z`, exit 0, under the inherited one-thread,
warning-as-error, 28-second, 768 MiB/no-swap lease. The printed declarations
`project_run`, `decision_run_iff`, and `compose` have no axioms and no
`sorryAx`. The theorem remains conditional on supplied local projection,
decision, transition, validity and pullback laws; it does not construct
representatives, predecessors or terminal witnesses.

## Generation-4 A: binary norm ideal and unit-pivot projection (superseded source version)

`Scientific/Algebra/ExtendedBinaryNormWitness.lean` was extended on the
isolated G4 branch `research/a4-csp0019-effective-dyadic-dvr-20261209`, based
on `origin/main` at `4f7c61f1535247a908e0675d2edf24e657737339`. The exact checked
source SHA-256 is

`0EB1B6341E4926C830F7CE14938B6B9FFD8F0BB73F9CAB7793FC0153894A8E14`.

The final bounded run used Lean 4.33.1, one thread, warnings as errors, a
28-second wall/CPU ceiling, 768 MiB systemd cgroup, no swap and the existing
prebuilt cache. It ran from `2026-12-09T19:34:50.503186831Z` through
`2026-12-09T19:34:51.235128771Z`, exit 0. No package build or dependency
download occurred. The shared compute lease was acquired atomically for this
run and released by its owner nonce.

| Declaration | Result | Printed axiom dependencies |
|---|---|---|
| `binaryForm_mem_coefficientIdeal` | Every represented value belongs to the ideal span generated by `a,2b,c`. | None. |
| `binaryNormIdeal_eq_coefficientIdeal` | The ideal span generated by all represented binary norms equals the ideal span generated by `a,2b,c`. | `propext`. |
| `binaryOrthogonalProjection_is_orthogonal` | For a unit pivot `a` and `x=-a⁻¹b`, the projected vector `(x,1)` is orthogonal to `(1,0)`. | `propext`. |
| `binaryProjection_scale_eq_determinant` | `a * Q(x,1) = ac-b²` for the same unit-pivot projection. | None. |

No printed declaration contains `sorryAx`. `IdealSpan` is a lightweight
inductive presentation of the generated ideal, with closure under addition,
negation and multiplication by arbitrary ring elements; it is not a Mathlib
`Ideal` instantiation. The valuation interface remains `Option Nat`, with
`none` exactly at zero. The projection hypothesis `UnitInverse V a` means
that `a` is invertible in the coefficient ring. Thus the new projection
formalizes the unit-pivot case; it does not handle an improper binary block
whose first norm is a nonunit in the integer ring. That case requires the
fraction-field inverse and an integer-valued valuation on the fraction field.

The algebraic ideal identity and determinant identity are formalized
consequences of the supplied commutative-ring laws, not claimed as new
mathematical discoveries. Beli's qualitative good-BONG existence and
termination by maximal norm splitting/pair replacement remain established
antecedents (Beli's thesis; the later algorithm location cited by the inherited
manuscript is Beli 2006, §7). The effective residue-orbit, trace-retaining
constructor and fixed-precision realization remain the candidate new layer;
priority and complete local-field formalization remain open. PR #6 is merged;
PR #7 remains open and draft at head
`5ac00ffd2b80ba385a20307079665f3b6cd3d384`. This G4 work is on its own branch
and does not change `main` or canonical CSP/PAP records.

## Generation-4 A: scaled nonunit projection and valuation difference

The current source version supersedes the earlier G4 receipt above. Its exact
SHA-256 is

`F4BCC9520F752C5859CC68254349C777E64DBC89B0F72E8E8F09113CDB326C1E`.

The bounded Lean 4.33.1 run completed from
`2026-12-09T19:44:41.573881890Z` to `2026-12-09T19:44:42.391209994Z`, exit 0,
under the same one-thread, warnings-as-errors, 28-second, 768 MiB/no-swap
shared lease. No package build or dependency download occurred.

Two additional declarations were checked:

| Declaration | Result | Printed axiom dependencies |
|---|---|---|
| `binaryScaledProjection_norm_eq_determinant` | For arbitrary `a,b,c`, with no unit hypothesis, `Q(-b,a)=a(ac-b²)`. | None. |
| `binaryProjectionValue_eq_determinant_difference` | If `v(a)=u` and `v(ac-b²)=d`, the projected norm exponent represented by `v(Q(-b,a))-2v(a)` is exactly `d-u` in `Int`. | `propext`, `Quot.sound`. |

Neither declaration contains `sorryAx`. The second theorem is a derived
integer-valued difference for this projection; it is not a construction of a
complete fraction field or a valuation on every fraction. For a normalized
scale-`t` binary block, once the effective-DVR adapter proves
`v(ac-b²)=2t`, it yields the required second BONG exponent `2t-u` for an
arbitrary nonunit first norm `u`.

The prior-art boundary is refined as follows. Beli's 2006 paper explicitly
provides a simple algorithm for finding good BONGs in §7 (the later Beli
preprint cites this location). Beli's preprint *Representations of quadratic
lattices over dyadic local fields*, arXiv:1905.04552 (2019, revised 2022),
Theorem 2.1 gives the necessary-and-sufficient dyadic representation
criterion. Beli's 2010 *A new approach to classification of integral
quadratic forms over dyadic local fields*, Theorem 3.1, supplies the integral
isometry criterion used in the inherited manuscript. These are known
antecedents; G4 must not claim good-BONG formation, the representation
criterion or Beli's classification as new. The possible new contribution is
the finite-chain, finite-precision realization with explicit retained
representatives, norm-transfer certificates, Smith/terminal witnesses and a
proved complexity bound. That contribution is still conditional and its
priority is unresolved.

## Generation-4 A: normalized binary determinant and scale transfer

The exact current source SHA-256 is
`B597BB2572C7B7CF9CCC7CA5DC888A6DDD1119424361A0CA005DD66A4ECDA799`.
It was checked with the pinned Lean 4.33.1 executable, one thread,
warnings-as-errors, 28-second wall/CPU limits, 768 MiB systemd cgroup and no
swap. The successful exact-source run was
`2026-12-09T21:10:37.690785156Z`--`2026-12-09T21:10:38.776734998Z`, exit 0.
No package build or dependency download occurred; the shared lease was atomically
acquired and released by the G4 A wrapper.

New declarations:

| Declaration | Result | Printed axiom dependencies |
|---|---|---|
| `mul_sub_left` | Multiplication distributes over the ring subtraction interface. | None. |
| `mul_pair_scale` | `(p*a)*(p*c)=p^2*(a*c)` in the supplied commutative ring. | None. |
| `binaryDeterminant_scale` | The determinant of the binary Gram coefficients `(pa,pb,pc)` is `p^2` times the normalized determinant. | None. |
| `binaryDeterminant_update_first` / `binaryDeterminant_update_second` | Exact 2×2 determinant identities for adding a rank-one correction to either coordinate diagonal. | None. |
| `ltE_min_left` / `ltE_min_right` | Strict inequality below an extended minimum implies strict inequality below each component. | None. |
| `value_eq_zero_of_unit` | Every element with a supplied two-sided inverse has finite valuation zero. | `propext`, `Quot.sound`. |
| `value_add_eq_zero_of_unit_and_positive` | Adding a positive-valuation perturbation to a unit preserves valuation zero. | `propext`, `Quot.sound`. |
| `value_add_eq_zero_of_unit_and_nonunit` | The same conclusion when the perturbation has positive or infinite valuation, including a zero correction. | `propext`, `Quot.sound`. |
| `binaryDeterminant_update_first_preserves_unit` / `binaryDeterminant_update_second_preserves_unit` | Either coordinate rank-one update preserves determinant value zero when the opposite diagonal entry has valuation at least one. | `propext`, `Quot.sound`. |
| `binaryDiagonal_values_positive_of_norm_min_gt_scale` | If the binary norm minimum of a scale-p block is strictly above the scale, both normalized diagonal coefficients have positive valuation. | `propext`, `Quot.sound`. |
| `binaryDeterminant_equal_scale_update_first` / `binaryDeterminant_equal_scale_update_second` | The equal-scale coordinate update preserves normalized determinant value zero from the strict norm-minimum gap, without a unit pivot. | `propext`, `Quot.sound`. |
| `value_ringPower` | A uniformizer of value one has powers of value equal to their exponent. | `propext`. |
| `binaryDeterminant_value_eq_twice_scale` | A scale-`t` binary block has determinant value `2t`, conditional on the normalized determinant being a unit. | `propext`, `Quot.sound`. |
| `scaled_binaryProjectionValue_eq_twice_scale_sub` | The nonunit projection value is `2t-u` from the normalized determinant unit certificate and the first norm value `u`. | `propext`, `Quot.sound`. |
| `binaryImproperTransferCore` | One connected theorem returning determinant value `2t`, nonunit projected value `2t-u`, and equal-scale recipient determinant preservation from the same hypotheses. | `propext`, `Quot.sound`. |

No new declaration contains `sorryAx`. The determinant theorem is independent
of a pivot, so it does not assume a unit first norm. The strict norm-minimum
gap now implies positive valuation of both normalized diagonal coefficients,
and the two coordinate rank-one update formulas prove that the equal-scale
recipient determinant remains a unit. `binaryImproperTransferCore` packages
the determinant valuation, nonunit projection exponent and equal-scale
recipient update in one checked theorem. Thus the abstract improper-binary
determinant/projection/recipient-update core is closed. The full graph
congruence still needs its integrality and invertibility proof, and the
effective-DVR adapter remains absent. Failed intermediate runs exposed
rewriting/minimum-order and simplifier-linter issues; they are failures, not
receipts; the final exact source passed. One attempted run was refused before
Lean started because the shared lease already existed; after a read-only
recheck showed it released and no Lean/Lake process active, the bounded check
was successfully acquired and completed.

Important boundary: this is still an abstract `ValuedCommRing` theorem. The
normalized determinant's two-sided inverse is an explicit hypothesis; this
source does not yet derive it from invertibility of the normalized Gram matrix,
nor instantiate the interface with the ring of integers of an actual dyadic
local field and its fraction field. It closes the scale/determinant arithmetic
conditional on the faithful effective-DVR adapter, not the DVR construction
itself or the full good-BONG induction.

## Generation-4 A: concrete PadicInt backend import probe (blocked)

The candidate source is preserved at
`formalizations/candidates/PadicDVRProbe.lean`, SHA-256
`9BA3533A17941CB142D5EE61646694FA7088F7E749F7430A4B02CFBB31CA3D63`.
It imports `Mathlib.NumberTheory.Padics.PadicIntegers` and the fraction-ring
interface, then probes the `PadicInt` valuation, uniformizer, DVR and fraction
field instances. The exact bounded attempt exited 255 under the enforced
Lean 4.33.1 one-thread, 28-second, 768 MiB/no-swap limit. Lean raised
`memory_exception` while interpreting the
Mathlib import; the target declarations were not elaborated. No dependency
build or download occurred. The lease was released by the owner wrapper.

This import failure is not retried with the same dependency closure. The
Mathlib source inspected read-only does establish that `PadicInt p` is the
integer subring of `ℚ_[p]`, has `PadicInt.valuation`, `valuation_p`, and an
`IsDiscreteValuationRing` instance. It is the base field case `ℤ_[2]`, not yet
the general ring of integers in a finite extension of `ℚ₂` required by the
supplied CSP-0019 presentation. A lighter imported interface or a smaller
specialized theorem is required before attempting a concrete Lean adapter.

## Generation-4 A: active rank-two graph inverse (not full Gram transfer)

`Scientific/Algebra/BinaryGraphTransfer.lean` source SHA-256:

`D7509565D34C5BABB5BE15A15E2C3B273A0F639A33B71089CB0487288C208713`.

The exact-source bounded Lean 4.33.1 build completed at
`2026-12-09T22:03:05.485502217Z`--`2026-12-09T22:03:06.766699284Z`, exit 0,
with one Lean thread, warnings-as-errors, 28-second wall/CPU ceiling, 768 MiB
systemd cgroup and no swap. The `.olean` timestamp is 22:03:06 UTC. The module
defines the active graph map on `R² × R`, the row pairing, the Schur-complement
inverse and the row-Schur identity. The two composition theorems
`graphMap3Inv_graphMap3` and `graphMap3_graphMap3Inv` both print only
`propext`; `rowPair_vecScale` prints no axioms. No `sorryAx` or
project-specific axiom is present in the successful build.

This is deliberately **not** a receipt for the full binary transfer. The two
inverse identities assume a two-sided inverse of `1-cᵀx`. The source does not
yet prove the complete bilinear Gram congruence, the block cross-cancellation
from the actual transfer equations, determinant/unimodularity preservation,
the derivation of the Schur unit from the norm/determinant hypotheses, or the
connection to the finite-extension DVR. The incomplete attempted bilinear
Gram theorem was removed from the checked source rather than retained with
unresolved goals. The 2-by-2 diagonal congruence calculation remains in
`UnaryGraphTransfer.lean`; it is not the missing rank-two donor theorem.

## Generation-4 A: repeated concrete PadicInt import attempt (blocked)

The same preserved candidate `formalizations/candidates/PadicDVRProbe.lean`
(SHA-256 `9BA3533A17941CB142D5EE61646694FA7088F7E749F7430A4B02CFBB31CA3D63`)
was retried once under the same bounded wrapper at
`2026-12-09T22:03:44Z`--`22:04:04Z`. Lean terminated with status 255 and
`memory_exception` at the interpreter while importing
`Mathlib.NumberTheory.Padics.PadicIntegers`; `/usr/bin/timeout` reported a
core dump. No target declaration was elaborated. The owner wrapper released
its lease. The probe is not counted as a verified module and the import is not
repeated under the same memory limit.

## Generation-4 A: four-module binary-transfer recheck

After the shared lease was observed absent, the G4 A wrapper acquired and
released it separately for each exact-source build. All four builds used Lean
4.33.1, one thread, warnings-as-errors, 28-second wall/CPU ceiling, 768 MiB
systemd cgroup, no swap, and existing compiled dependencies. No package build
or dependency download occurred.

| Source | SHA-256 | UTC interval | Exit | Axiom audit summary |
|---|---|---|---:|---|
| `Scientific/Algebra/ExtendedBinaryNormWitness.lean` | `B597BB2572C7B7CF9CCC7CA5DC888A6DDD1119424361A0CA005DD66A4ECDA799` | 22:09:33.853373611--22:09:35.810176936 | 0 | Existing binary minimum and `binaryImproperTransferCore` declarations rechecked. Dependencies are standard `propext`, `Classical.choice` and `Quot.sound` where printed; no `sorryAx`. |
| `Scientific/Algebra/EffectiveDyadicDVR.lean` | `30C076B9B2ABB4D5FA71BFABE351C03BBD52A162FF8FB7E5871A41342AC364DD` | 22:09:38.264803729--22:09:39.435362450 | 0 | `v(2b)=e+v(b)`, uniformizer powers, scaled doubled-cross valuation, and composition with `binaryImproperTransferCore` rechecked. Printed dependencies: `propext`, and `Quot.sound` for the composed theorem. |
| `Scientific/Algebra/UnaryGraphTransfer.lean` | `8FF25D58F423BCA762825DF7D99B072B0A3A2A18B2783F0065AE9DD48DD6ACBE` | 22:09:41.927779881--22:09:43.053812422 | 0 | Explicit graph matrix action, Schur identity, both inverse actions, Schur equality from cross/update, and unary transfer rechecked. Printed dependencies: `propext`; `Classical.choice` and `Quot.sound` occur in the packaged unary theorem. |
| `Scientific/Algebra/BinaryGraphTransfer.lean` | `D7509565D34C5BABB5BE15A15E2C3B273A0F639A33B71089CB0487288C208713` | 22:09:45.528396210--22:09:46.674557077 | 0 | Rank-two/rank-one active graph map, row pairing and both inverse actions rechecked. The two inverse theorems print only `propext`; `rowPair_vecScale` is axiom-free. |

These are successful module builds, not a successful CSP-0019 theorem build.
In particular, `EffectiveDyadicDVR.SuppliedBackend` is a contract whose fields
include the DVR and fraction-field laws; it is not a constructed instance of
the integer ring of every finite extension of `Q₂`. The `unaryTransfer_complete`
and `supplied_binary_improper_transfer` theorems retain explicit transfer
certificates/hypotheses. `BinaryGraphTransfer` proves the active graph inverse
conditional on a Schur inverse; it still does not prove the full bilinear Gram
congruence or derive that inverse from the actual norm-transfer hypotheses.

## Generation-4 A: preserve the unclosed binary Gram calculation as a candidate

An attempt to add the full bilinear donor/receptor Gram identity to the checked
`BinaryGraphTransfer.lean` was run at 22:12:13--22:12:14, 22:12:29--22:12:32,
and 22:12:47--22:12:50 UTC. The map expansion, bilinear pairing expansion,
cross-term equations and scalar Schur algebra elaborated, but the final goal
remained: reassociate and cancel the two pairs
`r*(b*c_v)` with `-r*(b*c_v)` and `q*(b*c_u)` with `-q*(b*c_u)` while
matching the updated donor and recipient Gram terms. No `sorry` was introduced.
The incomplete declaration was removed from the checked module and preserved
as `formalizations/candidates/BinaryGraphGramCongruence.lean`, SHA-256
`21136DEE81C1DAD34F5059AB2629581A0D2F8B7F94549AB8CE4A1347CF28D9B5`.
It is a candidate only and is not included in the verification inventory.

The final checked `BinaryGraphTransfer.lean` source (header now explicitly
points to the candidate) has SHA-256
`BC96B9A4633813CB498856E37E356B8A63E5D376F48834FC7EBAB1646E18222D`.
Its exact-source bounded Lean 4.33.1 build succeeded at
`2026-12-09T22:15:21.507336964Z`--`22:15:22.590768150Z`, exit 0, under the
same one-thread/768 MiB/28-second lease. It prints only `propext` for the two
inverse theorems, and no axioms for `rowPair_vecScale`. The checked module
continues to prove the explicit graph inverse conditional on a two-sided
Schur inverse. The full Gram congruence was subsequently closed and moved into
the checked `Scientific/Algebra/BinaryGraphGramTransfer.lean` module; see the
next section for its minimum-derived hypotheses and axiom audit.

## Generation-4 A: Schur-unit derivation for the rank-two donor

The checked `BinaryGraphTransfer.lean` source now additionally contains
`binary_schur_unit_of_preserved_recipient`. Its exact-source SHA-256 is
`F22BE3D8DAE858A667D33392DC3C4A301D904B40A317C44FB0276ABEDE8C70DF`.
The bounded Lean 4.33.1 build succeeded at
`2026-12-09T22:17:07.758342941Z`--`22:17:08.874099028Z`, exit 0, under the
same one-thread, 768 MiB, 28-second lease.

The theorem takes a donor pairing `F`, a recipient coefficient `b`, the graph
row `c`, and vector `x`. From the cross equation
`F(x,z) = -b(cᵀz)` and the equality of finite valuations
`v(b + F(x,x)) = v(b)`, it proves

`k = 1 - cᵀx` is a unit.

The proof explicitly derives `b*k = b+F(x,x)` and then applies
`unit_of_preserved_product_value` in the supplied DVR. The printed dependency
set is `[propext, Classical.choice, Quot.sound]`, with no project-specific
axiom or `sorryAx`.

This closes the Schur-unit implication **once** the actual cross equation and
recipient valuation preservation are established. It does not derive those
two hypotheses from `binaryImproperTransferCore`, does not yet prove the full
bilinear Gram congruence (kept in the candidate file above), and does not
instantiate `SuppliedBackend` for the integer ring of a finite extension of
`Q₂`. It is therefore a genuine intermediate lemma, not the complete matrix
transfer theorem.

## Generation-4 A: explicit 3-by-3 graph matrix and determinant

The final exact source `formalizations/Scientific/Algebra/BinaryGraphTransfer.lean`
has SHA-256
`9B6FB42EDCD4576BC85E0A72C3CD7925557882EF9113CAD4F14AD00F60CCBE68`.
Its bounded Lean 4.33.1 build succeeded at
`2026-12-09T22:26:19.524490374Z`--`22:26:20.350871347Z`, exit 0, under the
shared one-thread/768 MiB/28-second lease.

The module now defines the actual integral matrix

`P = [[1,0,x₁],[0,1,x₂],[c₁,c₂,1]]`

and verifies that its action is exactly `graphMap3`. It also defines the
Leibniz determinant and proves

`det(P) = 1 - (c₁x₁+c₂x₂) = 1-cᵀx`.

The existing two-sided graph inverse proofs are composed with
`binary_schur_unit_of_preserved_recipient`, so the active matrix is invertible
over the supplied integer ring whenever the actual cross-block equation holds
and the finite recipient valuation is preserved. The new matrix-action and
determinant declarations print only `propext`; the composite inverse uses
`propext`, `Classical.choice` and `Quot.sound`, with no project-specific
axioms or `sorryAx`.

This establishes the graph matrix, its determinant, and its integral inverse
under the transfer hypotheses. It does **not** prove that the hypotheses are
produced by the norm-minimum selection, the full bilinear identity
`Pᵀ diag(A,b) P = diag(A',b')`, or preservation of the donor and recipient
determinant/norm ideals. Those are still the decisive open part of the binary
transfer and the candidate proof is kept outside the checked library.

## Generation-4 A: minimum-derived full binary Gram transfer

The new checked module `Scientific/Algebra/BinaryGraphGramTransfer.lean`
connects the actual three-way binary norm minimum to the graph matrix. It
reuses `binaryMinimumWitness_pairing_ge` rather than reproving the minimum
estimate. For a recipient coefficient `b` with `v(b)=m`, the scale condition
`m+e≤n` makes both basis-pairing coefficients divisible by `b`; the module
uses the supplied DVR's divisibility/value equivalence to extract actual
quotients `q₁,q₂` and the integral graph row `c=(q₁,q₂)`. Thus the cross-block
equation is constructed, not assumed. The strict inequality gives
`v(b+Q(x))=v(b)`, and `binary_schur_unit_of_preserved_recipient` derives the
Schur unit. The theorem composes the two inverse actions with the full
bilinear identity

`Pᵀ diag(A,b) P = diag(A + b c cᵀ, b + Q(x))`.

The donor pairing is instantiated by the concrete binary Gram coefficients;
its symmetry and bilinearity are proved in the module. The exact-source
bounded Lean 4.33.1 check completed under the shared one-thread/768 MiB lease
at 23:55:50 UTC after correcting the certificate packaging. The final
`binaryMinimum_graph_gram_transfer` declaration returns a named
`BinaryMinimumGraphCertificate`; its certificate records the norm-minimum
identity, the scale gap, positivity of the ramification index, the selected
vector, the integral graph row, the preserved recipient valuation, both
inverse actions and the Gram congruence.
The `#print axioms` audit for the bilinear congruence reports only `propext`;
the minimum-driven certificate reports only the standard `propext`,
`Classical.choice` and `Quot.sound` dependencies. No project-specific axiom,
`sorryAx` or unverified declaration is used in the checked module.

`Scientific/Algebra/BinaryImproperTransferComposition.lean` now packages the
already checked `binaryImproperTransferCore` determinant/projection outputs
with the minimum-driven graph certificate at the same scale. Its scale gap is
`m+e≤n-t`; the recipient coefficient is scaled by `π^t`, so its value is
`t+m`. The exact-source Lean 4.33.1 build succeeded at 00:11:40 UTC. Its axiom
audit reports `[propext, Classical.choice, Quot.sound]`, with no `sorryAx` or
project-specific axiom. This is a genuine compositional theorem for the active
binary transfer. The scale-level donor determinant/minimum preservation
theorem for the updated donor block remains open.

## Generation-4 A: second lightweight Mathlib p-adic import probe (blocked)

`formalizations/candidates/PadicNumbersOnlyProbe.lean` imports only
`Mathlib.NumberTheory.Padics.PadicNumbers` and
`Mathlib.RingTheory.DiscreteValuationRing.Basic`, avoiding the heavier
`PadicIntegers` import. The bounded attempt still terminated with the
interpreter memory exception under the same 768 MiB/one-thread lease before
any target declaration was elaborated. No theorem is counted and the import
is not retried under the same resource ceiling. This leaves the concrete
`O_K` instance unclosed; the supplied-DVR model is not relabelled as that
construction.

## Generation-4 A: effective dimension-two Smith reduction

`Scientific/Algebra/SmithTwoByTwoCertificate.lean` is now in the checked
`GramCertificates` roots. The algorithm compares the valuations of all four
entries and deterministically selects a minimum; the corresponding row and/or
column permutation is an involution. After moving the pivot to the leading
position, the minimum property and the DVR divisibility/value equivalence
construct actual quotient witnesses for the remaining three entries. The
module constructs the lower row and right column clearing operations, proves
both explicit inverse identities, diagonalizes the matrix, and proves the
second diagonal entry is divisible by the first. Thus this is a constructive
2-by-2 Smith reduction, not a recovery theorem with supplied Smith exponents.

The exact-source Lean 4.33.1 check completed under the shared 768 MiB / one
thread lease at 00:09:58 UTC. The axiom audit reports `[propext]` for the
elementary elimination and minimal-pivot theorem, and `[propext, Quot.sound]`
for the effective four-entry selection and complete dimension-two reduction.
No `sorryAx` or project-specific axiom is used. This does not yet provide
arbitrary-rank recursion, precision-bounded quotient extraction or the Smith
formation stage for the full CSP-0019 matrix constructor.

## Mathlib concrete local-field API audit

The pinned Mathlib commit is `0df444a360eaa60ab8c11dca51a86af692955474`.
At this pin `Padics.ValuativeRel` already supplies `ValuativeRel ℚ_[p]`,
compatibility, nontriviality and rank at most one; `Padics.ProperSpace` supplies
local compactness. `LocalField.Basic` defines the generic
`IsNonarchimedeanLocalField` class, whose derived instances include the DVR
structure on `𝒪[K]`, but the pinned tree has no direct
`IsNonarchimedeanLocalField ℚ_[p]` instance and no finite-extension instance.
The remaining base-field field is `IsValuativeTopology ℚ_[p]`. A later Mathlib
commit contains an explicit proof by identifying metric balls with
`mulValuation` balls and then installs the base local-field instance; that
later proof is prior source material, not part of the pinned environment.

The current `LocalFieldDVRProbe.lean` was corrected to use the actual pinned
API (`ValuativeRel.valuation` and `Valuation.integer`) rather than nonexistent
`LocalField.valuation` / `LocalField.ringOfIntegers` names. No concrete
finite-extension DVR theorem is claimed from this audit. In particular, the
generic local-field class and the existence theorem for a characteristic-zero
DVR quotient presentation do not by themselves provide an effective Lean
construction of `O_K` for an arbitrary finite extension of `Q₂`.

## Final post-integration exact-source receipts — 2026-12-10

After promotion into the `GramCertificates` roots and PR branch integration,
the exact current sources were checked again under the same 768 MiB / one
thread lease:

- `BinaryGraphGramTransfer.lean`: success at 00:17:19 UTC; congruence uses
  `[propext]`, minimum-driven transfer uses `[propext, Classical.choice,
  Quot.sound]`.
- `BinaryImproperTransferComposition.lean`: success at 00:16:55 UTC; uses
  `[propext, Classical.choice, Quot.sound]`.
- `SmithTwoByTwoCertificate.lean`: success at 00:17:07 UTC; effective 2-by-2
  reduction uses `[propext, Quot.sound]`.

All three exact-source runs report `lean_status=0`, memory cap
`805306368` bytes, one Lean thread and the shared cgroup-v2 lease. None reports
`sorryAx` or a project-specific axiom. These receipts do not certify the
separate p-adic import probes or any unbuilt higher-rank/terminal module.

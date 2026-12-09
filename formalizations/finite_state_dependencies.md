# Finite-state inference: reusable formal dependencies

## Pinned external foundation

Berg, Ordentlich and Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, arXiv:2406.06312, IEEE TIT 2025, has an external formalization in [Formal Papers, tag v4.36.0, arxiv/2406.06312](https://github.com/google-deepmind/formal-papers-2024/tree/v4.36.0/arxiv/2406.06312). The source intelligence record reports 663 theorems in 39 files, no sorry, and standard axioms only. These are upstream-reported facts; this repository has not replayed their kernel checks. The upstream tag differs from the present Lean 4.33.1 pin. This is a dependency map, not an import of the external package or a verified port. No toolchain change is made.

| Protected claim or proof interface | Existing reusable evidence | Remaining obligation |
|---|---|---|
| CSP-0008: source machine and estimation contract | Upstream namespace `Papers.arxiv_2406_06312`: `FiniteStateMachine`, `EntropyEstimator`, `MutualInfoEstimator`, `minimaxEntropyStates`, `minimaxMutualInfoStates`. | Align the exact fixed-initial, homogeneous, one-observation semantics and fixed decoder with the new reverse-hierarchy machine. |
| CSP-0008: baseline feasibility and lower bound | `exists_entropyEstimator_worstCaseErrProb_le`, `thm_lower_bound_uniformity`, `entropyEstimator_states_ge_uniformity`; published lower-bound infrastructure. | Check hypotheses and version compatibility. Do not reproduce the existing lower bound as a new result. |
| CSP-0008: new linear-state upper bound | Existing finite-state Markov/Cesàro and coupling infrastructure, including `samaniegoStationary_isStationaryMeasure`, `samaniegoStationary_mse_le`, and the published `thm_upper_bound`. The [stopped-occupation manuscript](../research_programs/constructive_resource_elimination/stopped_occupation_and_trace_retractions.md) and commutative-ring [`StoppedOccupation.lean`](Scientific/Inference/StoppedOccupation.lean) isolate the finite survival/exit telescoping identity, embedded-chain defect, reward lift, trace lift, and reset readout. The separately attributed isolated commit `b2440dd` supplies the zero-safe chain rule, scalar accumulation, geometric folds, weighted waiting, ordinary-time arithmetic, the attributed `WalkRestart` extraction, and `StoppedBitProtocol.acceptedWordEvent_bernoulli`. The [end-to-end composition](../research_programs/constructive_resource_elimination/finite_state_entropy_end_to_end.md) composes these statements. | Instantiate the concrete reverse-hierarchy `StoppedBitProtocol` and BOS machine/decoder structures in the pinned local version; formalize the binary plug-in bias and conditional Hoeffding event; define the explicit homogeneous transition system and prove its full state inventory, geometric envelope premises, terminal bad-event inclusion and Markov ordinary-time bridge; elaborate the existing candidate modules. Re-proving abstract stopped-product independence is no longer an obligation. The upstream `thm_upper_bound` is not the reverse-hierarchy theorem. |
| CSP-0028: sparse stationary-law lower bound | Same source model; [finite-law certificates](Scientific/Inference/FiniteLaw.lean), [occupation-chart certificates](Scientific/Inference/OccupationChart.lean), [sparse affine fibers](Scientific/Inference/SparseFiber.lean), [feature-count bridge](Scientific/Inference/SparseFiberDimension.lean), [stopped-occupation/trace certificates](Scientific/Inference/StoppedOccupation.lean), and [finite Cesàro balance](Scientific/Inference/CesaroBridge.lean) are working candidates. The direct chart preserves transient occupation, class absorption and class stationary laws without a reset parameter. Section 8 of the sparse manuscript gives unconditional feature-count sparsification on the fixed tail and an explicit positive dyadic entropy alternative. The end-to-end manuscript supplies the limiting-law transfer and threshold composition. | Formalize the real monotone limit and finite-chain classwise Cesàro convergence, instantiate the union support graph and chart rows in the exact BOS structures, and formalize the support-entropy and entropy-of-mixture inequalities. Candidate-point inversion, a reset limit, boundary entropy continuity, and a conditional rank-to-direction hypothesis are no longer dependencies. The working declarations have not been kernel-checked or independently reviewed. |
| CSP-0028: threshold upper bound | Reverse-hierarchy estimator conditional on its full theorem; candidate `Scientific.Inference.threshold_from_estimate`. | Match the original promise, decoder and ordinary-time risk; establish the new upper theorem. |
| CSP-0033: deterministic uniformity | Published 2022 uniformity lower bound, deterministic model and Cesàro contract; [weighted-ratio and serial manuscript](../research_programs/constructive_resource_elimination/deterministic_weighted_ratio_uniformity.md); favorable [scoped serial review](../peer_review/serial_likelihood_uniformity.md). | Formalize the detailed-balance prefix law, stopped fair-bit extraction, occupation reward lift and boundary transience for the explicit serial upper. The matching lower remains restricted to its local serial class. An unrestricted lower needs a new positive-generator/predictive-residual normal form or a different obstruction; no such transfer follows from the occupation algebra. |

The upstream BOS repair record includes the guard `0 < delta < 1/2` for uniformity-derived bounds, `0 < delta < 1` for quantization, `S >= 2` for the bias machine, small-m Morris guards, the Algorithm 3 offset factor of 1/2, and the range `1 < c <= 4` for its asymptotic estimate. These guards must survive source-to-target mapping.

## Information-budget analytic core

The existing exact softmax-shift identity `DecisionQuotient.kl_softmax_shift` (original source SHA-256 `C961D2DE2E7ED086525991B900CB0036B2A434D7CFFFFF68985B67E6B1A10BCA`) is an identified reusable historical lemma, not a new local declaration. For the finite latent law with positive weights `a_(i,k) exp(theta k)`, restrict the index type to the fixed positive coefficient support, set logits `log a_(i,k) + theta k`, and set the shift to `(phi-theta) k`. Applying the identity in both directions cancels the normalizers and gives the symmetric KL budget `(phi-theta)(E_phi k - E_theta k)`. The support restriction is essential. The original source has not been integrated into the consolidated package, and its verification scope is not added to the current checked count.

Still required for this separate information-budget path: exact reset-limit law formation, marginal data processing from the latent law to the state law, and telescoping the exponent expectation over the chosen intervals. These are no longer dependencies of the direct sparse occupation-chart lower bounds for CSP-0008 or CSP-0028. Small KL alone does not ensure a fixed decision: the historical `small_kl_flips_top1` is a contrary example. Use a protected contrast or quantitative success-event margin, rather than a blanket decision-preservation claim.

## Shared stopped-occupation stack

The reusable dependency now has six explicit layers rather than one opaque
"renewal" step:

1. stopped-iid product freshness, supplied at source level by the attributed
   `WalkRestart.after_stopping` extraction and accepted-bit specialization in
   isolated commit `b2440dd`; local kernel replay and the concrete estimator
   protocol instance remain;
2. the finite active/exit recurrence and telescoping theorem
   `StoppedOccupation.truncated_balance`;
3. finite-prefix control and dominated occupation uniqueness in
   `Occupation.occupation_prefix_eq` and
   `Occupation.occupation_eq_of_dominated_solution`;
4. the embedded defect and trace correspondence in
   `regenerative_defect`, `trace_stationary_lift`, and
   `trace_stationary_restrict`;
5. unconditional sparse support elimination and positive chart segments in
   `Scientific.Inference.SparseFiber.sparse_of_feature_count` and
   `sparse_positive_segments_of_feature_count`, supplied by
   `SparseFiberDimension`;
6. exact finite trajectory-prefix balance in
   `StoppedOccupation.trajectoryPrefix_balance`, followed by the remaining
   estimator- or chart-specific real-limit, graph and entropy hypotheses.

The working manuscripts prove the corresponding ordinary mathematical
statements, including the transient entrance packet, Cesàro endpoint,
stopped-product rejection law, both sparse entropy lower bounds and the
threshold upper transfer. The Lean modules intentionally stop before
probability-space semantics and infinite real limits. This division prevents
a checked finite identity from being misreported as an end-to-end formal
verification of either entropy problem.

## Indexed feature-count sparsification

The pinned Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474 supplies the exact source declarations LinearIndependent.fintype_card_le_finrank ([Dimension/Finite.lean](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/LinearAlgebra/Dimension/Finite.lean)), Module.finrank_pi ([Dimension/Constructions.lean](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/LinearAlgebra/Dimension/Constructions.lean)) and Fintype.not_linearIndependent_iff ([LinearIndependent/Defs.lean](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/LinearAlgebra/LinearIndependent/Defs.lean)). [SparseFiberDimension.lean](Scientific/Inference/SparseFiberDimension.lean) is a local working bridge to the previous sparse pivot and positive-segment lemmas; it introduces no duplicate dimension theorem. Its bound is Fintype.card J + 1 for the supplied feature coordinates and the normalization row. The rank premise of the general pivot interface is therefore discharged at the written and candidate-proof level for the explicit chart row count. The actual observer chart still needs instantiation.

Section 8 of the sparse manuscript works directly on the fixed-atom conditional tail, and uses an entropy-of-mixture upper bound to choose an explicit strictly positive alternative. This removes the need to formalize entropy continuity at the sparse boundary for CSP-0028. The reference mass existence, graph and Cesàro instantiation, mixture entropy inequality and final decision linkage are still required. No local kernel check of this new bridge is claimed.

This map uses the source-intelligence transfer credited in [the provenance record](../PROVENANCE.md). Source-model reuse avoids duplicating established mathematics but does not discharge new hypothesis alignment, proof formation, verification, or priority costs.

## Actual graph and complete written CSP-0028 argument

[FiniteReachability.lean](Scientific/Inference/FiniteReachability.lean)
now verifies the support-graph decomposition, terminal-class closure and
internal paths, and transient-subtype exit paths, independently of Mathlib.
[AffineKernelChart.lean](Scientific/Inference/AffineKernelChart.lean) is the
uncompiled bridge from strictly positive symbol mixtures to these paths and
to the explicit s-1 feature index (the removed class representative replaces
the single normalization coordinate). It connects the finite packet
equations to the sparse endpoint without assuming a stationary-law equality.

[Section 9](../research_programs/constructive_resource_elimination/sparse_indistinguishability_and_entropy_thresholds.md#9-complete-written-proof-of-the-intermediate-level-state-bound)
supplies the complete written lower and upper argument in the original
model, including a quantitative stationary-residual estimate for Cesàro
convergence, the fixed-atom entropy separation, and threshold conversion.
The [independent upper-source review](../peer_review/reverse_hierarchy_threshold_transfer.md)
checks C's actual estimator and its use for the promise. Fresh independent
review of B's new lower argument and full formal linkage remain required.

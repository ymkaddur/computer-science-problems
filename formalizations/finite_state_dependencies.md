# Finite-state inference: reusable formal dependencies

## Pinned external foundation

Berg, Ordentlich and Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, arXiv:2406.06312, IEEE TIT 2025, has an external formalization in [Formal Papers, tag v4.36.0, arxiv/2406.06312](https://github.com/google-deepmind/formal-papers-2024/tree/v4.36.0/arxiv/2406.06312). The source intelligence record reports 663 theorems in 39 files, no sorry, and standard axioms only. These are upstream-reported facts; this repository has not replayed their kernel checks. The upstream tag differs from the present Lean 4.33.1 pin. This is a dependency map, not an import of the external package or a verified port. No toolchain change is made.

| Protected claim or proof interface | Existing reusable evidence | Remaining obligation |
|---|---|---|
| CSP-0008: source machine and estimation contract | Upstream namespace `Papers.arxiv_2406_06312`: `FiniteStateMachine`, `EntropyEstimator`, `MutualInfoEstimator`, `minimaxEntropyStates`, `minimaxMutualInfoStates`. | Align the exact fixed-initial, homogeneous, one-observation semantics and fixed decoder with the new reverse-hierarchy machine. |
| CSP-0008: baseline feasibility and lower bound | `exists_entropyEstimator_worstCaseErrProb_le`, `thm_lower_bound_uniformity`, `entropyEstimator_states_ge_uniformity`; published lower-bound infrastructure. | Check hypotheses and version compatibility. Do not reproduce the existing lower bound as a new result. |
| CSP-0008: new linear-state upper bound | Existing finite-state Markov/Cesàro and coupling infrastructure, including `samaniegoStationary_isStationaryMeasure`, `samaniegoStationary_mse_le`, and the published `thm_upper_bound`. The [stopped-occupation manuscript](../research_programs/constructive_resource_elimination/stopped_occupation_and_trace_retractions.md) and commutative-ring [`StoppedOccupation.lean`](Scientific/Inference/StoppedOccupation.lean) isolate the finite survival/exit telescoping identity, embedded-chain defect, reward lift, trace lift, and reset readout. The separately attributed isolated commit `b2440dd` supplies the zero-safe chain rule, scalar accumulation, weighted waiting, ordinary-time arithmetic, the attributed `WalkRestart` extraction, and the abstract accepted-word Bernoulli law. The [concrete closure](../research_programs/constructive_resource_elimination/concrete_entropy_and_positive_forest_closure.md) proves the actual first-hit history masses, parent-mixture binomial bias, conditional Hoeffding implication, homogeneous state inventory and deterministic-time BOS implication. C's later live source now defines the complete padded hierarchy, actual layer trial, exact entropy coin, selected-parent mean, stopped concentration, shared register, concrete dependent state type, one-symbol transition, clipped decoder, BOS compiler and exact Fintype state count at separately recorded hashes. The generic one-trial transition and two shared-register identities have bounded C receipts. D's Init-only [`SharedRegisterInvariant.lean`](Scientific/Inference/SharedRegisterInvariant.lean) has a successful bounded receipt for the generic register/post-bit bounds and exact denominator-change/next-layer bounds. | Commit and integrate the exact C-owned sources selected by their owner and B; prove the missing concrete links: the PMF/history law for the actual layer trial, equality of `parentEntropyTarget` with the corresponding reverse-layer target, the accumulator bound and schedule factorization needed to instantiate the checked no-wrap theorem at every `Fin.ofNat`, layerwise failure/rounding composition, the exponent-six analytic state/time sums, terminal bad-event inclusion and the final principal theorem in the BOS 4.36 structures. Re-proving abstract stopped-product independence, redesigning the machine/state inventory, or reproving generic register arithmetic is no longer an obligation. The exact-hash Fintype cardinality theorem and whole-machine count still require kernel replay. The upstream `thm_upper_bound` is not the reverse-hierarchy theorem. |
| CSP-0028: sparse stationary-law lower bound | Same source model; [finite-law certificates](Scientific/Inference/FiniteLaw.lean), [occupation-chart certificates](Scientific/Inference/OccupationChart.lean), [finite packet algebra](Scientific/Inference/FinitePacketAlgebra.lean), [sparse affine fibers](Scientific/Inference/SparseFiber.lean), [feature-count bridge](Scientific/Inference/SparseFiberDimension.lean), [indexed kernel chart](Scientific/Inference/AffineKernelChart.lean), [stopped-occupation/trace certificates](Scientific/Inference/StoppedOccupation.lean), [finite Cesàro balance](Scientific/Inference/CesaroBridge.lean), and [ordered-field residual specialization](Scientific/Inference/StationaryResidual.lean) are reusable candidates. B's finite packet refinement forms the transient and recurrent rows by finite linear algebra, proves exact class deficits at every horizon, and derives the decision contradiction at one sufficiently large finite averaging horizon. Its extended `FiniteReachability` source kernel-checks loop erasure, bounded paths and abstract quantitative propagation. The concrete closure sharpens the scalar path factor and the fixed-tail dyadic mixture supplies a strictly positive entropy alternative without boundary continuity. D's [pinned lower review](../peer_review/entropy_level_lower_composition.md) is favorable for the exact Section 9 source. | Formalize the finite-dimensional injective/surjective formation step and normalized class-row existence, instantiate `FinitePacketAlgebra`, the reverse-kernel scalar specialization and the affine chart in the exact BOS structures, then formalize the support-entropy, entropy-of-mixture and finite-horizon decision statements. A candidate-input real limit, compactness, matrix inversion, reset limit, aperiodicity, boundary entropy continuity and a conditional rank-to-direction hypothesis are no longer dependencies of the lower proof. The ordered-field, entropy and source-model declarations remain uncompiled. |
| CSP-0028: threshold upper bound | Reverse-hierarchy estimator conditional on its full theorem; candidate `Scientific.Inference.threshold_from_estimate`. | Match the original promise, decoder and ordinary-time risk; establish the new upper theorem. |
| CSP-0033: deterministic uniformity | Published 2022 uniformity lower bound, deterministic model and Cesàro contract; [weighted-ratio and serial manuscript](../research_programs/constructive_resource_elimination/deterministic_weighted_ratio_uniformity.md); favorable [scoped serial review](../peer_review/serial_likelihood_uniformity.md). The [concrete closure](../research_programs/constructive_resource_elimination/concrete_entropy_and_positive_forest_closure.md#7-positive-maximum-forest-normal-form-for-csp-0033) gives an unrestricted positive maximum-forest normal form: every positive-input Cesàro decision law is a ratio of nonnegative homogeneous polynomials of degree at most `S-1`. Its log-odds derivative gives an architecture-free `Omega_delta(1/epsilon)` obstruction and proves degree alone cannot yield the serial `sqrt(n)/epsilon` term. | Formalize the maximum-forest/Cesàro projection and log-odds derivative theorem; formalize the detailed-balance, stopped fair-bit, reward and boundary layers of the explicit serial upper. The stronger lower remains restricted to the serial class. Any unrestricted improvement must exploit forest support/locality or realization structure beyond positivity and polynomial degree. |

The upstream BOS repair record includes the guard `0 < delta < 1/2` for uniformity-derived bounds, `0 < delta < 1` for quantization, `S >= 2` for the bias machine, small-m Morris guards, the Algorithm 3 offset factor of 1/2, and the range `1 < c <= 4` for its asymptotic estimate. These guards must survive source-to-target mapping.

F's post-cut dependency records `F-XFER-0039`, `F-XFER-0040/0041`, and
`F-XFER-0046` agree with this map: the CSP-0008 first missing implication is the
concrete transition-to-risk principal theorem; the CSP-0028 lower route needs
finite packet formation and formal linkage rather than a candidate-input limit;
and the unrestricted positive-forest and restricted serial lower bounds must
remain separate rows.  F's authoritative Lean-driver record also requires
future bounded runs to distinguish startup, import, source and kernel status
and to set `-D Elab.async=false`; the already successful exact-hash receipts
remain valid evidence of their observed runs.

## Information-budget analytic core

The existing exact softmax-shift identity `DecisionQuotient.kl_softmax_shift` (original source SHA-256 `C961D2DE2E7ED086525991B900CB0036B2A434D7CFFFFF68985B67E6B1A10BCA`) is an identified reusable historical lemma, not a new local declaration. For the finite latent law with positive weights `a_(i,k) exp(theta k)`, restrict the index type to the fixed positive coefficient support, set logits `log a_(i,k) + theta k`, and set the shift to `(phi-theta) k`. Applying the identity in both directions cancels the normalizers and gives the symmetric KL budget `(phi-theta)(E_phi k - E_theta k)`. The support restriction is essential. The original source has not been integrated into the consolidated package, and its verification scope is not added to the current checked count.

Still required for this separate information-budget path: exact reset-limit law formation, marginal data processing from the latent law to the state law, and telescoping the exponent expectation over the chosen intervals. These are no longer dependencies of the direct sparse occupation-chart lower bounds for CSP-0008 or CSP-0028. Small KL alone does not ensure a fixed decision: the historical `small_kl_flips_top1` is a contrary example. Use a protected contrast or quantitative success-event margin, rather than a blanket decision-preservation claim.

## Shared stopped-occupation stack

The reusable dependency now has seven explicit layers rather than one opaque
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
   `StoppedOccupation.trajectoryPrefix_balance`;
7. kernel-checked abstract path formation and propagation in
   `FiniteReachability.Path.exists_bounded_list`,
   `ListedPath.propagate_bound`, and `uniform_propagation_to_target`, with the
   ordered-field residual specialization in
   `StationaryResidual.deviation_le_of_listedPath`.

The working manuscripts prove the corresponding ordinary mathematical
statements, including finite formation of the transient/recurrent packet,
exact finite class deficits, quantitative class-shape control, concrete stopped
first-hit and trial laws, both sparse entropy lower bounds, the binary
bias/concentration composition and the threshold upper transfer.  The
CSP-0028 contradiction can now be taken at one finite averaging horizon, so a
general real-limit theorem is no longer on its critical path.  The Lean modules
still stop before the full ordered-field formation, probability-space, entropy
and whole-machine instances.  This prevents a checked graph identity or
Init-only transducer from being misreported as an end-to-end verification.

D's `GeometricRiskBudget.lean` now kernel-checks the exact finite numerator
`Σ_{r<R} 2^(R-r-1)=2^R-1`, hence the dyadic allocation
`Σ_{r<R} δ/2^(r+2)<δ/2`. It supplies the arithmetic tail of the principal
reverse-hierarchy risk composition, but not the individual stopped-layer
Hoeffding bounds or their independence.

D's `FinitePacketFormation.lean` is a Mathlib-dependent candidate for the
rank-nullity interface: a finite-dimensional map between equal-dimensional
spaces whose image lies in a proper subspace has nontrivial kernel. Its
mass-preserving endomorphism corollary isolates the signed stationary-vector
existence step for a recurrent stochastic class. The file is not kernel-checked;
positivity by absolute values, normalization, strict positivity by
irreducibility, and the actual BOS matrix instantiation remain caller-side
obligations.

## Indexed feature-count sparsification

The pinned Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474 supplies the exact source declarations LinearIndependent.fintype_card_le_finrank ([Dimension/Finite.lean](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/LinearAlgebra/Dimension/Finite.lean)), Module.finrank_pi ([Dimension/Constructions.lean](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/LinearAlgebra/Dimension/Constructions.lean)) and Fintype.not_linearIndependent_iff ([LinearIndependent/Defs.lean](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/LinearAlgebra/LinearIndependent/Defs.lean)). [SparseFiberDimension.lean](Scientific/Inference/SparseFiberDimension.lean) is a local working bridge to the previous sparse pivot and positive-segment lemmas; it introduces no duplicate dimension theorem. Its bound is Fintype.card J + 1 for the supplied feature coordinates and the normalization row. The rank premise of the general pivot interface is therefore discharged at the written and candidate-proof level for the explicit chart row count. The actual observer chart still needs instantiation.

Section 8 of the sparse manuscript works directly on the fixed-atom conditional tail, and uses an entropy-of-mixture upper bound to choose an explicit strictly positive alternative. This removes the need to formalize entropy continuity at the sparse boundary for CSP-0028. Reference-packet existence is now a finite-dimensional algebra obligation rather than a compactness or infinite-series obligation; the chart instantiation, mixture entropy inequality and finite-horizon decision linkage still require formalization. No local kernel check of the entropy bridge is claimed.

This map uses the source-intelligence transfer credited in [the provenance record](../PROVENANCE.md). Source-model reuse avoids duplicating established mathematics but does not discharge new hypothesis alignment, proof formation, verification, or priority costs.

## Actual graph and complete written CSP-0028 argument

[FiniteReachability.lean](Scientific/Inference/FiniteReachability.lean)
now verifies the support-graph decomposition, terminal-class closure and
internal paths, transient-subtype exit paths, loop-erased bounded paths and
abstract quantitative propagation, independently of Mathlib.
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
checks C's actual estimator and its use for the promise. D's
[independent lower review](../peer_review/entropy_level_lower_composition.md)
checks the graph, chart, residual, entropy-mixture and decision composition at
the exact B source hash. Full formal linkage and external priority review remain
required; fresh mathematical review of that pinned lower revision is no longer
an unfilled dependency.

The subsequent
[finite packet refinement](../research_programs/constructive_resource_elimination/finite_horizon_packet_separation.md)
removes the remaining candidate-input limit from the lower proof.  It forms the
packet by finite linear algebra, bounds each finite Cesàro row by `D(P)/H`, and
uses the original pointwise limsup promise only to choose a single sufficiently
large finite horizon.  [`FinitePacketAlgebra.lean`](Scientific/Inference/FinitePacketAlgebra.lean)
contains the subinvariance, nonnegativity, exact class-deficit and abstract
finite-horizon contradiction candidates.  The finite-dimensional formation,
ordered-field numerical instantiation and full statistical linkage remain to be
kernel-checked.

## Concrete stopped-trial and machine boundary

The actual first-hit protocol has a single countable history label: the number
of rejected observations before the next accepted child symbol.  Its history
mass is `(1-p(U))^g p(U_b)`; summing the geometric series gives child mass
`p(U_b)/p(U)`, and repeating the stopped factorization gives every finite iid
Bernoulli word.  The binary plug-in identity converts the binomial variance to
the uniform bias `1/(m log 2)`, and the exact entropy coin plus stopped
Hoeffding supplies the layer event.  C's live source now contains separate
candidates for all of those interfaces, the concrete hierarchy machine and
its exact cardinality.  The remaining formal obligations are compositional:
connect the actual layer trial to its PMF and reverse-layer target, establish
the accumulator and schedule premises that instantiate the checked
`SharedRegisterInvariant` declarations at every concrete conversion, compose
all layer events and rounding errors, prove the state/time envelopes and close
the BOS principal theorem.  The ordinary mathematical implications are
supplied in the concrete closure; no duplicate abstract stopping, machine
construction or generic no-wrap proof is required.

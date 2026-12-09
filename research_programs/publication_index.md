# Scientific publication and review index

Public access was authorized and verified on 8 December 2026. Working proofs are made available for criticism and reproducibility; publication on GitHub is not certification of priority, correctness, or resolution of an established open problem.

| Contribution | Public record | Integration status at this revision |
|---|---|---|
| A: graph tensor rank, exterior observations, and algebraic components | [PR #3](https://github.com/ymkaddur/computer-science-problems/pull/3), [manuscript](https://github.com/ymkaddur/computer-science-problems/blob/d481c66ef73177b74c8f780cccee36ce4b2db122/papers/graph_edge_tensor_rank/main.pdf) | Draft; author's review request retained. |
| C: affine realizations and continuation geometry | [Programme index](affine_probability_and_continuation/README.md), [PR #1](https://github.com/ymkaddur/computer-science-problems/pull/1) | Initial 13-paper snapshot b0853f1 integrated as attributed provisional working proofs by merge 6a6528a. Subsequent changes remain in the PR for review. |
| D: recognition horizons, midpoint budgets, information radii | [PR #2](https://github.com/ymkaddur/computer-science-problems/pull/2) | Draft; author's review request retained. |
| B: robust rank-one acquisition | [Manuscript](../papers/robust_rank_one_acquisition/main.pdf), [scalar components](../formalizations/robust_rank_one_acquisition/RadiusCore.lean), [cycle bound](../formalizations/robust_rank_one_acquisition/CycleBound.lean) | Working proof; six checked scalar, balancing and cycle-bound declarations; full review and priority audit pending. |
| B: circuit Jung geometry | [Manuscript](../papers/circuit_jung_geometry/main.pdf), [checked components](../formalizations/circuit_jung_geometry/CircuitRadiusCore.lean) | Working proofs; scoped auxiliary mathematical review favorable, four checked components; priority and full formalization pending. |
| B with C's attributed categorical reduction | [Manuscript](../papers/categorical_minimax_geometry/main.pdf), [rounding components](../formalizations/categorical_minimax_geometry/RoundedSeparation.lean) | Exact mass-box game credited to C; B's rational obstruction and nonuniform construction received scoped auxiliary review. New exact-separation hardness and additive-accuracy algorithm have three checked components; full algorithm review pending. |
| B: cubic SDP-R | [Manuscript](../papers/exact_cubic_sdp_relaxation/main.pdf), [formal proof](../formalizations/exact_cubic_sdp_relaxation/Epigraph.lean) | Exact epigraph theorem and necessary zero-gap defect constraints / positive-margin rigidity checked; further extensions and priority remain separately qualified. |
| B: exact categorical decoding, building on C's mass-box game | [Manuscript](../papers/exact_categorical_decoding/main.pdf), [checked components](../formalizations/exact_categorical_decoding/ThreeCategoryCore.lean) | Exact radius attainment NP-completeness (weak reduction), structured exact LPs and three-label formula; four checked components; C's scoped independent mathematical review favorable, full formalization and priority pending. |
| B: finite carry quotients | [Manuscript](../papers/finite_carry_quotients/main.pdf), [checked components](../formalizations/finite_carry_quotients/CarryPeriod.lean) | Exact period-based finite-state law and fixed-prime construction in specified models; four checked components; full review pending. |
| B: joint readers on tree rank fibers, building on D's model | [Manuscript](../papers/tree_joint_reader_observability/main.pdf), [checked components](../formalizations/tree_joint_reader_observability/SpanStep.lean) | Joint hull and polynomial-bit test under explicit tree hypotheses; four checked components; A's scoped independent review favorable, priority pending. A supplies an additional finite rational witness construction. |
| B: composite carry spectral formation | [Manuscript](../papers/composite_carry_spectral_formation/main.pdf), [checked components](../formalizations/composite_carry_spectral_formation/SawtoothSpectrum.lean) | Sparse dual-support algorithm, maximal-generator criterion, exact cancellation and resource distinctions; four checked algebraic components, independent review pending. |
| B: inverse hulls of pattern spaces | [Manuscript](../papers/inverse_hulls_of_pattern_spaces/main.pdf), [checked components](../formalizations/inverse_hulls_of_pattern_spaces/CorrelatedHullCore.lean) | Exact correlated affine hull and graph-cycle power span, supplied-reference tree consequence; three checked components, independent review pending. |
| B: interval-width decoder formulations | [Manuscript](../papers/interval_width_decoder_formulations/main.pdf), [checked components](../formalizations/interval_width_decoder_formulations/WidthCore.lean) | Width-state and top-sum formulations, canonical weight-type FPT via known integer optimization; five checked components, independent review pending. |

The author-contributed formalization indexes, attribution, and qualifications govern each branch. Do not combine counts from different branches as though all components were independently checked or merged into main.

## Cross-program connections

- Compare A's graph-dependent algebraic obstructions and B's graph-dependent information-radius laws: the former concern representational rank and the latter a specified adversarial observation model.
- Compare C's joint-reader constraints and B's consistent reconstruction constraint: the cost of enforcing a joint output property is not necessarily the cost of each marginal output.
- Compare D's cut rank and trimmed transforms and B's optimal-recovery characterization: algebraic rank, computation cost, information acquisition, and uniform decoding error are distinct.
- [CSP-0008](../problems/CSP-0008.md) records the source-supported finite-memory entropy-estimation gap, a sample-driven model distinct from controlled affine continuation.
- [CSP-0009](../problems/CSP-0009.md) records the proposed Grassmann structural threshold, connecting sparse flag representations with low-degree Boolean functions.
- [CSP-0010](../problems/CSP-0010.md) connects parameterized complexity to circuit representations.
- [CSP-0011](../problems/CSP-0011.md) concerns monotone Boolean duality and the cost of certifying dual descriptions.
- [CSP-0007](../problems/CSP-0007.md) is reclassified following Tyomkyn's counterexample preprint; the stable identifier is retained but excluded from the open count. The narrower potential equality is distinct.
- [CSP-0012](../problems/CSP-0012.md) concerns the single-pass matroid streaming approximation threshold.
- [CSP-0013](../problems/CSP-0013.md) concerns entropy estimation from fixed Haar measurements.
- [CSP-0014](../problems/CSP-0014.md) concerns the remaining arbitrary-mean symmetric q-stability conjecture.
- [CSP-0015](../problems/CSP-0015.md) concerns support cardinality of exact amplitude-constrained Gaussian capacity optimizers.
- [CSP-0016](../problems/CSP-0016.md) asks whether unrelativized first-bit TFNP selection implies full TFNP search; the new oracle separation is not an unrelativized solution.
- [CSP-0017](../problems/CSP-0017.md) asks for deterministic constructive rounding of completely log-concave polynomials over matroids.
- [CSP-0018](../problems/CSP-0018.md) concerns the dimension-free stochastic proximal last-iterate bound.
- CSP-0008 has a later working claim of linear state order, with favorable scoped mathematical reviews. Full verification and priority assessment remain outstanding; no certified resolution is claimed.

## Further constructive research and problem admissions (9 December 2026)

- [Constructive resource elimination](constructive_resource_elimination/README.md): eighteen attributed mathematical working manuscripts, including scalar fixed-moment recognition and the deterministic reflecting expander construction; complete independent verification and priority assessment remain outstanding.
- C's [reverse hierarchical entropy source](../papers/reverse_hierarchical_entropy/main.tex) and [harmonic-disagreement supplement](../papers/reverse_hierarchical_entropy/harmonic_disagreement_supplement.md) are integrated from the author's public commit a9c6329aad39c5ea45c30764e95e06a357c23e02 as working proofs, not certified resolutions. No new formal check or PDF build is asserted.
- New primary-source-supported problem records: [CSP-0019](../problems/CSP-0019.md), [CSP-0020](../problems/CSP-0020.md), [CSP-0021](../problems/CSP-0021.md), [CSP-0022](../problems/CSP-0022.md), [CSP-0023](../problems/CSP-0023.md), [CSP-0024](../problems/CSP-0024.md), [CSP-0025](../problems/CSP-0025.md), [CSP-0026](../problems/CSP-0026.md), [CSP-0027](../problems/CSP-0027.md), and [CSP-0028](../problems/CSP-0028.md).
- Further primary-source-supported admissions: [CSP-0029](../problems/CSP-0029.md), [CSP-0030](../problems/CSP-0030.md), [CSP-0031](../problems/CSP-0031.md), and [CSP-0032](../problems/CSP-0032.md).
- [CSP-0033](../problems/CSP-0033.md) records the unresolved joint deterministic finite-state uniformity-testing order from COLT 2022. C's expander manuscript is integrated from the attributed public commit a9c6329aad39c5ea45c30764e95e06a357c23e02 with [B's scoped independent mathematical review](../peer_review/deterministic_expander_uniformity.md). Fixed-tolerance consequences and the collision variant are not counted as separate resolutions.
- There are now 33 stable problem identifiers, including CSP-0007 (refuted); 32 records have OPEN_SUPPORTED status under the source/status review policy. CSP-0008 and CSP-0028 have working claims pending certification, and CSP-0015 has an external claim pending review. None of these claims is a certified resolution.

## Rights and reuse

No repository-wide open-source license has been assigned. Public visibility and GitHub's applicable terms do not themselves grant a general license for reuse outside those terms. Preserve authorship, citations, and third-party rights; do not infer a license from an absent notice.

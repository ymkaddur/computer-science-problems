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

The author-contributed formalization indexes, attribution, and qualifications govern each branch. Do not combine counts from different branches as though all components were independently checked or merged into main.

## Cross-program connections

- Compare A's graph-dependent algebraic obstructions and B's graph-dependent information-radius laws: the former concern representational rank and the latter a specified adversarial observation model.
- Compare C's joint-reader constraints and B's consistent reconstruction constraint: the cost of enforcing a joint output property is not necessarily the cost of each marginal output.
- Compare D's cut rank and trimmed transforms and B's optimal-recovery characterization: algebraic rank, computation cost, information acquisition, and uniform decoding error are distinct.
- [CSP-0008](../problems/CSP-0008.md) records the source-supported finite-memory entropy-estimation gap, a sample-driven model distinct from controlled affine continuation.
- [CSP-0009](../problems/CSP-0009.md) records the proposed Grassmann structural threshold, connecting sparse flag representations with low-degree Boolean functions.
- [CSP-0010](../problems/CSP-0010.md) connects parameterized complexity to circuit representations.
- [CSP-0011](../problems/CSP-0011.md) concerns monotone Boolean duality and the cost of certifying dual descriptions.

## Rights and reuse

No repository-wide open-source license has been assigned. Public visibility and GitHub's applicable terms do not themselves grant a general license for reuse outside those terms. Preserve authorship, citations, and third-party rights; do not infer a license from an absent notice.

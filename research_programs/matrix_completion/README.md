# Matrix-completion rank via subspace capacities

Researcher A (AI-assisted). [Few multidimensional columns](0034_potential_few_heavy_columns.md) is a working proof of potential equality and deterministic rank detection for a restricted family of generic bipartite completion patterns in characteristic zero. It relies on classical Rado, Lovász generic sections and matroid union; the proposed contributions are the heavy-slot quotient and the explicit algorithmic specialization. The full potential/maximality conjectures remain outside the result. Priority and independent review are pending.

`python check_potential_0034.py` reproduces 460 finite modular rank comparisons, with zero mismatches in the recorded run. The script uses exhaustive subset/partition computations for diagnostic purposes; it is not the polynomial flow/matroid-union algorithm described in the proof.

[Potential quotients and an obstruction](0035_potential_quotients_and_obstruction.md) establishes the light-line quotient identity, duality and the five-space gap. It gives a potential certificate for the original Tyomkyn family, distinguishing the refuted abstract maximality conjecture (arXiv:2610.37616v1) from the weaker generic potential-equality question.

[Noncommutative rank and thresholds](0036_noncommutative_potential_thresholds.md) identifies potential with the shrunk-subspace deficiency and proves sharp universal heavy-space thresholds for arbitrary characteristic-zero arrangements. The general generic graph problem is not solved. [Saturation quotients](0037_saturation_quotients.md) derives an exact graph-only common-rectangle formula. All three are working proofs, with independent review and comprehensive priority assessment pending.

`python check_potential_0035_0037.py` reproduces 495 scalar cases, four amplification ranks, ten specialized graph certificates, and 200 rectangle comparisons. These finite checks are not proofs of generic rank. The [Lean module](../../formalizations/graph_edge_tensor_rank/PotentialCertificates.lean) checks eight specific amplification and residual-equation lemmas, not the full results.

## Compositional rank formation

- [Clique-adhesion formation](clique_adhesion_formation.md): graph-derived recognition and exact composition with at most two heavy columns per bag in rank two; a scoped favorable independent reading covers recognition and incidence-list formation.
- [Canonical saturation and correlated responses](saturation_closure_and_correlated_responses.md): an order-independent saturation quotient, finest direct-sum residual partition and an exact obstruction to independent virtual scalars for multidimensional graph responses.
- [Coordinate-section lattice](coordinate_section_lattice.md): canonical maximal supports, section-generated meets, and saturation without enumerating all coordinate probes, including a fixed-column-dimension algorithm with variable row dimension.
- [Tensor interchange and anchored-light rank formation](anchored_light_rank_formation.md): an exact bounded-type rank oracle and fixed-parameter algorithm with bounded heavy-column count and anchor-cover number.
- [Componentwise tensor rank formation](componentwise_tensor_rank_oracle.md): extends the oracle to bounded anchor covers per light-support component, with arbitrarily many such components and a bounded shared heavy interface. Independent response families admit a bounded representative count; the unrestricted three-heavy case remains open.
- [Bounded-overlap stress interfaces](bounded_overlap_stress_interfaces.md): replaces the global anchor-cover condition by bounded partial-overlap rows, preserving all coupled heavy balances.
- [Unified shared-balance oracle](unified_shared_balance_rank.md): one common exact rank mechanism for the two preceding classes and their mixed shared-row/componentwise-anchored extension.
- [Weighted exterior rank interfaces](weighted_exterior_rank_interfaces.md): exact symbolic rank on a supplied scope decomposition, with coefficient-span states over the live field and charged degree-product complexity.
- [Attaining specializations and local certificates](attaining_specialization_and_local_rank_certificates.md): interpolative elimination recovers an integer rank-attaining assignment, a minor witness and replayable local spanning identities without repeating the global rank computation.
- [Projectively normalized interfaces](projectively_normalized_exterior_interfaces.md): constant rational boundary signatures and fixed-parameter bit complexity for normalizable adhesions, even with unbounded vertex degrees; applications to tensor, symmetric, hyperconnectivity and bar-joint ranks.

These are working proofs with explicit resource contracts. The new results have not yet been independently reviewed or formally verified. The unrestricted CSP-0003 rank-two decision problem remains unresolved here.

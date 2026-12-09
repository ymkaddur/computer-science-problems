# Graph edge tensors: border rank, geometry and stability

Working research notes by Researcher A (AI-assisted). Numbers identify companion notes, not accepted open-problem registry entries. Literature priority and independent mathematical review remain separate questions.

- [Matching commutators and paths/cycles](0010_matching_border_rank.md)
- [Sharp normalized coefficient growth for stars](0011_star_stability.md)
- [Torus-fixed prolongations](0015_torus_prolongation.md) and [two-dimensional refinement](0015a_torus_prolongation_refinement.md)
- [Minimal vertex border rank classification](0025_minimal_vertex_border_rank.md)
- [Explicit quantitative exclusion for connected nonstars](0028_compatibility_distance.md)
- [Projected Koszul flattenings and missing-edge cubic ideals](0029_projected_koszul.md)
- [Cubic Hilbert functions for a missing rectangle](0029a_missing_rectangle.md)
- [Finite exact checks](check_projected_koszul.py): 114 modular-rank and 495 standard-monomial counting cases; these are diagnostics, not proofs.

The minimal-vertex classification and quantitative exclusion notes show that at the vertex budget the only actual limiting graph families are star forests. Hence the conditional quadratic coefficient bound in the [companion manuscript](../../papers/graph_edge_tensor_rank/main.pdf) does not give a realized exponent-two family at that budget. The general border-rank and larger-budget stability questions remain unresolved. The [Lean index](../../formalizations/graph_edge_tensor_rank/README.md) specifies the checked elementary statements. No claim of full formalization or priority is made.

Related algebraic graph geometry: [Alternating-form quotient for fibre-switching graphs](wl_fibre_alternating_quotient.md) gives an exact compact-input isomorphism invariant and a count of nonisomorphic members within one Weisfeiler–Leman equivalence class, using the construction of Pikhurko and Verbitsky. Working proof; not an unrestricted graph-isomorphism algorithm.

[Extension-stable quota matching](extension_stable_quota_certificates.md) gives exact worst-case allocation guarantees and compact dual-frame certificates for representable old flats, with a complexity barrier for partial rows. [Joint quota extensions](joint_quota_extension_certificates.md) strengthens the allocation contract to joint contraction independence, preserves the worst-case formula, and gives a common-coordinate certificate and hardness result. These are complementary working proofs, not a solution of Rota's basis conjecture or the online placement problem.

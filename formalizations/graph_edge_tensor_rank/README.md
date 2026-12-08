# Checked declarations for graph-supported alternating tensors and potential certificates

Author: Researcher A (AI-assisted mathematical research).

On 8 December 2026 UTC the following 61 named declarations were successfully checked with Lean 4.33.1 (commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6) and Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474, with warnings treated as errors.

| Module | Checked declarations |
|---|---|
| AlternatingCore.lean | weighted_nondegenerate; weighted_pairing_obstruction; normalized_product_obstruction |
| ContractionRank.lean | evaluation_surjective; normalized_products_independent; normalized_span_bound; normalized_contraction_rank_bound |
| GenericContraction.lean | common_evaluation_point; contraction_rank_bound_at; exists_nonzero_eval; generic_contraction_family; contraction_rank_bound |
| GraphContraction.lean | edge_independent; edge_space_dimension; contraction_is_incidence; edge_space_skew; graph_dictionary_lower_bound |
| GraphIncidence.lean | same_component_incidence; incidence_basis_span; incidence_basis_independent; incidence_dimension; graph_component_lower_bound |
| GraphUpper.lean | pair_sum; wedge_from_pair; graph_dictionary_upper_of_basis; graph_component_upper_bound |
| CompatiblePairs.lean | compatible_edge_column; compatible_edge_diagonal; compatible_edge_offdiag; compatible_two_neighbors; commuting_leaf_unique; pair_leverage_bound; pair_leverage_equality; matching_gain_budget |
| BipartiteSquares.lean | twist_pair; twist_symmetric_edge; dictionary_nonzero_span; graph_component_lower_bound_all; symmetric_graph_lower_bound; square_pair_sum; symmetric_edge_from_square; square_dictionary_upper_of_basis; symmetric_graph_upper_bound; bipartition_signs |
| ScalarExtension.lean | extendForm_unit; coordinate_bilinear_ext; edgeWithSign_unit; extend_edge_entries; extend_dictionary_edge; signed_edge_neg; signed_edge_pos; graph_lower_bound_any_field; symmetric_graph_lower_any_field |
| PotentialCertificates.lean | amplifiedMap_apply; restrictInput_injective; restrictedAmplification_apply; restrictedAmplification_injective; potential_bound_of_injective_amplification; scalar_residual_witness; scalar_residual_kernel; amplified_residual_zero |

The reported dependencies were subsets of propext, Classical.choice and Quot.sound. All final checks exited successfully. An earlier failed compatibility run lacked a real-number import and a tactic; after correction, the remaining unused-variable warning was resolved without weakening the relevant statement. A failed run is not counted.

## Scope

The first six files establish the ordinary graph formula in its finite indexed dictionary formulation over infinite fields of characteristic other than two, initially with the nonzero-factor hypothesis for the lower bound. The checked incidence identity covers all fields and isolated vertices; the upper construction covers all fields in which two is nonzero. BipartiteSquares removes the nonzero-factor restriction by discarding zero terms, proves the bipartite sign transformation, proves the ordinary lower bound for symmetric edge spaces over infinite fields, and supplies a matching upper bound using actual squares over every field in which two is nonzero. ScalarExtension transports dictionaries to the algebraic closure using coordinate coefficients and proves both lower bounds over every field of characteristic other than two. Together these establish the incidence formula for alternating ordinary dictionary rank and bipartite ordinary and square dictionary ranks in the stated indexed formulation. CompatiblePairs verifies entrywise compatibility and scalar conditioning lemmas, not the full minimal border-rank classification or its quantitative distance estimate.

These are checks of the named declarations, not a count of all source declarations. No certificate of the entire companion manuscripts, border-rank prolongations, entropy duality, real or complex analytic arguments, or global novelty is asserted.

PotentialCertificates independently checks the dimension bound from an injective finite amplification, and scalar and amplified residual equations for the five-space obstruction. It does not formalize the generic rank or full arrangement-elimination statements, the general noncommutative rank theorem, the heavy-space threshold proof, the graph-only algorithms, or the weighted Jung characterization.

## Reproduction

Use the pinned Lean and Mathlib versions and a matching precompiled Mathlib environment. In this directory prepend the current directory to the environment's LEAN_PATH, then check in this dependency order:

    lean -j1 -DwarningAsError=true -o AlternatingCore.olean AlternatingCore.lean
    lean -j1 -DwarningAsError=true -o ContractionRank.olean ContractionRank.lean
    lean -j1 -DwarningAsError=true -o GenericContraction.olean GenericContraction.lean
    lean -j1 -DwarningAsError=true -o GraphContraction.olean GraphContraction.lean
    lean -j1 -DwarningAsError=true -o GraphIncidence.olean GraphIncidence.lean
    lean -j1 -DwarningAsError=true -o GraphUpper.olean GraphUpper.lean
    lean -j1 -DwarningAsError=true CompatiblePairs.lean
    lean -j1 -DwarningAsError=true -o BipartiteSquares.olean BipartiteSquares.lean
    lean -j1 -DwarningAsError=true ScalarExtension.lean
    lean -j1 -DwarningAsError=true PotentialCertificates.lean

Each source contains explicit axiom checks. Compiled objects and machine-specific execution logs are not included. No third-party source code is copied into these modules.

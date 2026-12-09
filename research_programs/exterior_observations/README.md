# Exterior observations: identification, fidelity and conditioning

Provisional mathematical results.

The programme separates the maximum retained energy of a common exterior projection, injectivity with an arbitrary inverse, the minimum singular gain of the observation, and construction/reconstruction costs.

- [Determinantal projection rounding](0021_exterior_projection.md)
- [Exact acquisition dimensions for star forests](0024_star_forest_acquisition.md)
- [Matching conditioning](0026_matching_conditioning.md)
- [Entropic leverage duality and higher-order exact families](0027_entropic_exterior_acquisition.md)
- [Hall decomposition of the graph product-cover invariant](0027a_entropic_hall_decomposition.md)
- [Ordered mixed-derivative readers](ordered_mixed_jet_readers.md): exact minor signs from the translation semigroup, a common-support rank criterion for coupled jet readers, and sharp sparse nonnegative identification conditions for monotone derivative and evaluation schedules.

The Gram and determinantal identities, Rado's theorem, and Shannon entropy variational inequality are classical dependencies. The proposed graph and hypergraph specializations require priority comparison. The scalar matching leverage bound and equality statement have checked Lean components in [CompatiblePairs.lean](../../formalizations/graph_edge_tensor_rank/CompatiblePairs.lean). They do not certify the full observation design or analytic theorem. Explicit examples with sparse coordinates do not imply savings for unrestricted dense inputs or every representation algorithm.

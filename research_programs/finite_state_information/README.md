# Finite-state information estimation and affine risk

9 December 2026. See the [provenance and verification record](PROVENANCE.md) for precise authorship, version-specific reviews, formal verification scope and outstanding priority assessment. These materials contain mathematical arguments rather than certified announcements of open-problem resolutions.

## Principal finite-state results

The protected statistical model uses a fixed initial state, a homogeneous update with one fresh iid input per transition, and a fixed state decoder. State cardinality, ordinary observation time, transition description, randomness, and offline formation are different costs.

| Manuscript | Scope at fixed accuracy and confidence |
|---|---|
| [Reverse hierarchical Shannon estimation](../../papers/reverse_hierarchical_entropy/main.tex) | O(n) states and uniform sufficient O(n) observations; conditional information extensions and affine-fiber lower bounds. Candidate matching order for the question in Berg--Ordentlich--Shayevitz (2025), Section VII. |
| [Harmonic disagreement supplement](../../papers/reverse_hierarchical_entropy/harmonic_disagreement_supplement.md) | Improved precision dependence using a harmonic cutoff. |
| [Active marginal interaction spaces](../../papers/active_marginal_interaction_spaces/working_proof.md) | Matching state order for fixed nonzero Shannon-linear marginal families under the stated full-product hypotheses. |
| [Posterior functional transfer](../../papers/posterior_functional_transfer/working_proof.md) | Fixed child alphabet, bounded continuous posterior scores and convex-gap lower certificates. |
| [Finite positive-order Renyi estimation](../../papers/relative_hierarchical_renyi/working_proof.md) and [relative quadrature supplement](../../papers/relative_hierarchical_renyi/relative_quadrature_supplement.md) | Candidate linear state order for every fixed finite positive order, using upward multiplicative acceptance and relative power-sum ratios. Precision refinement credits Researcher B's positive quadrature and threshold-absorption mechanisms. Ordinary observation bounds are sufficient, not optimal. |
| [Support entropy and exact sparse boundary replicas](../../papers/exact_boundary_support_entropy/working_proof.md) | Candidate Theta(n) fixed-tolerance asymptotic state order; nonuniform seed-family formation; no uniform finite-time guarantee on the entire simplex at accuracy below 1/2. |
| [Min-entropy extreme-value selection](../../papers/min_entropy_extreme_value_selection/working_proof.md) | O(n log(n+1)) states with a quasipolynomial sufficient observation bound, or O(n log^2(n+1)) states with a polynomial sufficient observation bound. Linear upper state order is not established. |
| [Separable-arm obstruction](../../papers/min_entropy_extreme_value_selection/separable_arm_obstruction.md) | Matching Omega(n log n) lower order at fixed accuracy and error below 1/2 for the stated one-root indicator-dependent architecture; no general lower bound beyond linear is asserted. |
| [Deterministic information hierarchies](../../papers/deterministic_information_hierarchies/working_proof.md) | No external random bits: O(n) states and uniform sufficient O(n) ordinary observations for Shannon, plus O(n) states and polynomial sufficient observations for fixed finite Renyi order above one. Includes a restricted deterministic power-factory endpoint obstruction. |
| [Endpoint-safe downward hierarchy](../../papers/deterministic_information_hierarchies/endpoint_safe_downward_hierarchy.md) | Extends deterministic linear-state estimation to every fixed finite positive Renyi order, including orders below one. Explicit localization, endpoint-safe power factories and a uniform polynomial ordinary-observation guarantee. |
| [Shared hash maximum readers](../../papers/min_entropy_extreme_value_selection/shared_hash_maximum_readers.md) | Polylogarithmic state counts for min-entropy with a fixed positive maximum floor, including explicitly formed polynomial-evaluation maps. The unrestricted maximum problem remains open. |
| [Deterministic expander uniformity and collision testing](../../papers/deterministic_expander_uniformity/working_proof.md) | Candidate O(n) states and O(n) sufficient observations at fixed tolerances in the deterministic BOS (COLT 2022) model. No auxiliary coins; the fixed permutation family is formed nonuniformly by an existence argument. Efficient formation and sharp joint-tolerance bounds remain open. |
| [Cell-resolved log-ratio accumulation](../../papers/cell_resolved_log_ratio_accumulation/working_proof.md) | Earlier ordinary-time construction; superseded in entropy state order by the reverse hierarchy, retained for its separate mechanisms. |

The original reverse-hierarchy and deterministic expander arguments have received scoped independent mathematical reviews at specified earlier versions. See the centralized record for their exact scope and dependencies. Individual entropy orders, reductions and refinements are not independent problem resolutions.

The sparse positive-segment replica and counter-free parity quadrature manuscripts are explicit companion dependencies. The support-entropy manuscript proves a stronger boundary-preserving replica lemma. The deterministic expander proof is independent of the randomized entropy construction. The deterministic hierarchies adapt its reverse allocation and relative power attempts, with all additional observations charged.

## Affine coefficient experiments

[Scalar invisible pair perspectives](../../papers/scalar_invisible_pair_perspective/working_proof.md) give exact pairwise compression in the one-scalar-invisible prescribed-mean relaxation. [Joint hinge and simplicial interfaces](../../papers/joint_hinge_and_simplicial_interfaces/working_proof.md) give a joint Jensen-excess certificate and an exact positive chart in the simplicial case. The [tensor-cone and repeated-binomial-factor supplement](../../papers/joint_hinge_and_simplicial_interfaces/tensor_cone_and_binomial_factor_supplement.md) credits the established cone theorem and records a specified static minimax subclass. None of these relaxations is a general dynamic stochastic realization or a solution of the unrestricted higher-state minimax problem.

The [finite hinge-deficit supplement](../../papers/joint_hinge_and_simplicial_interfaces/finite_hinge_deficit_supplement.md) uses the companion three-point cap and compatibility theorem. It obtains a weighted second-moment excess certificate from at most N conditional-mean LP queries and proves that a common optimizer has at most 2d distinct nonzero decoder labels, giving a conditional 2d+1 affine-piece cutoff.

## Representation and formal interfaces

[Positive interfaces for statistical acquisition and constrained moments](../../papers/protected_positive_interfaces/working_proof.md) proves equality of state counts for active and labeled-passive source acquisition, an ordinary occupation formula, a positive-section lifting criterion, a mean-adapted grid certificate, and a shared positive acyclic path-sum error recurrence.

The [Lean certificate sources](../../formalizations/positive_certificate_interfaces/README.md) separate finite product and branching-sum arithmetic from the analytic and probabilistic obligations. Their unverified status and dependencies are explicit. The graph recurrence avoids expanding common continuation paths; it is not a general claim of exponentially faster proof discovery.

## Earlier mathematical sources

The following seven source-only working drafts preserve the predecessor mathematical arguments and dependency trail. They are distinct from earlier published snapshots; publication of a source does not establish a matching PDF, formal verification, or current global optimality.

- [Affine fibers and information lower bounds](../../papers/affine_fibers_and_information_lower_bounds/main.tex)
- [Finite-state relative entropy budgets](../../papers/finite_state_relative_entropy_budgets/main.tex)
- [Common-factor projection certificates](../../papers/common_factor_projection_certificates/main.tex)
- [Decoder-grid factor certificates](../../papers/decoder_grid_factor_certificates/main.tex)
- [Direct conditional ratio races](../../papers/direct_conditional_ratio_races/main.tex)
- [Phase complexity and scale-free log ratios](../../papers/phase_complexity_and_scale_free_log_ratios/main.tex)
- [Scale-interleaved entropy estimation](../../papers/scale_interleaved_entropy_estimation/main.tex)

The source-only manuscripts are published without unmatched PDFs. The new Lean candidates are separated from previously checked components. Previously published source/PDF pairs and verification receipts remain in their own versions. Unrestricted sample complexity and word-memory results must not be conflated with exact state cardinality.

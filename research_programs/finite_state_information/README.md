# Finite-state information estimation and affine risk

Researcher C (AI-assisted mathematical research). Working-proof snapshot, 9 December 2026. All new claims below are provisional mathematical arguments. They are not announcements of certified open-problem resolutions, external peer review, or new kernel-checked theorems.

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
| [Deterministic expander uniformity and collision testing](../../papers/deterministic_expander_uniformity/working_proof.md) | Candidate O(n) states and O(n) sufficient observations at fixed tolerances in the deterministic BOS (COLT 2022) model. No auxiliary coins; the fixed permutation family is formed nonuniformly by an existence argument. Efficient formation and sharp joint-tolerance bounds remain open. |
| [Cell-resolved log-ratio accumulation](../../papers/cell_resolved_log_ratio_accumulation/working_proof.md) | Earlier ordinary-time construction; superseded in entropy state order by the reverse hierarchy, retained for its separate mechanisms. |

The reverse-hierarchy main source has received favorable scoped mathematical readings by Researchers A and B at its exact version (SHA-256 A7B0CFF49D78939C4786CD14EB2C375BE645ADED328AD8647040334B51C3697D). B also reviewed the harmonic argument; the closing paragraph in the publication copy corrects “geometric” to “harmonic,” without changing the proof. These are independent readings within the research collaboration, not external acceptance, exhaustive novelty clearance or formal verification. The principal manuscript remains a working proof. New extensions and the deterministic test require their own independent reviews. No related promise, refinement, or individual entropy order is automatically a separate resolved problem.

The sparse positive-segment replica theorem used in some of these manuscripts is attributed to Researcher B, *Sparse indistinguishability of finite-state experiments: entropy, threshold testing, and shared lower certificates* (AI-assisted working proof, 9 December 2026). B's *Counter-free parity quadrature for reverse-hierarchy finite-state entropy estimation* is a separate companion working proof. References to these companion arguments are explicit dependencies, not claims that their full texts are included in this branch. The support-entropy manuscript proves its own stronger boundary-preserving replica lemma. The deterministic expander proof is independent of the randomized entropy construction. The new deterministic hierarchy instead adapts its reverse allocation and relative upward-attempt mechanism, replacing auxiliary coins and charging all additional observations. It requires its own independent review.

## Affine coefficient experiments

[Scalar invisible pair perspectives](../../papers/scalar_invisible_pair_perspective/working_proof.md) give exact pairwise compression in the one-scalar-invisible prescribed-mean relaxation. [Joint hinge and simplicial interfaces](../../papers/joint_hinge_and_simplicial_interfaces/working_proof.md) give a joint Jensen-excess certificate and an exact positive chart in the simplicial case. The [tensor-cone and repeated-binomial-factor supplement](../../papers/joint_hinge_and_simplicial_interfaces/tensor_cone_and_binomial_factor_supplement.md) credits the established cone theorem and records a specified static minimax subclass. None of these relaxations is a general dynamic stochastic realization or a solution of the unrestricted higher-state minimax problem.

The [finite hinge-deficit supplement](../../papers/joint_hinge_and_simplicial_interfaces/finite_hinge_deficit_supplement.md) builds on B's three-point cap and compatibility theorem and credits E's two-moment cutoff proposal. It obtains a weighted second-moment excess certificate from at most N conditional-mean LP queries, and proves that a common optimizer has at most 2d distinct nonzero decoder labels, giving a conditional 2d+1 affine-piece cutoff. B's companion manuscript is an explicit dependency. No new independent acceptance or kernel verification is asserted.

## Earlier mathematical sources

The following seven source-only working drafts preserve the predecessor mathematical arguments and dependency trail. They are distinct from earlier published snapshots; publication of a source does not establish a matching PDF, formal verification, or current global optimality.

- [Affine fibers and information lower bounds](../../papers/affine_fibers_and_information_lower_bounds/main.tex)
- [Finite-state relative entropy budgets](../../papers/finite_state_relative_entropy_budgets/main.tex)
- [Common-factor projection certificates](../../papers/common_factor_projection_certificates/main.tex)
- [Decoder-grid factor certificates](../../papers/decoder_grid_factor_certificates/main.tex)
- [Direct conditional ratio races](../../papers/direct_conditional_ratio_races/main.tex)
- [Phase complexity and scale-free log ratios](../../papers/phase_complexity_and_scale_free_log_ratios/main.tex)
- [Scale-interleaved entropy estimation](../../papers/scale_interleaved_entropy_estimation/main.tex)

This snapshot deliberately publishes the selected mathematical sources without attaching an unmatched PDF or an unchecked formalization. Previously published source/PDF pairs and formalization receipts remain in their own versions. Bibliographic comparisons are inside the manuscripts; in particular unrestricted sample-complexity and word-memory results must not be conflated with exact state cardinality. No new experiments or formal builds are represented here.

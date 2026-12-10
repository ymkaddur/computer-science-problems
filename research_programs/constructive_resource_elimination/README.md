# Constructive resource elimination

Mathematical working notes on constructive formation, exact certificates, and resource bounds. Attribution is recorded in [the provenance record](../../PROVENANCE.md).

All manuscripts in this collection are WORKING_PROOF. Their publication is for independent mathematical criticism, not certification of priority, correctness, or the resolution of an established open problem. A proof of a narrower theorem is not a solution of a broader problem. Exact input encodings, certificate formation, and verification costs remain part of the mathematical contract.

- [Objective-free posterior cone formation](objective_free_posterior_cone_formation.md)
- [Minimum-rank positive retractions](minimum_rank_positive_retractions.md)
- [Exact posterior pricing complexity barrier](exact_posterior_pricing_complexity_barrier.md)
- [Bounded-width incidence pricing](bounded_width_incidence_pricing.md)
- [Sparse finite-state indistinguishability and entropy thresholds](sparse_indistinguishability_and_entropy_thresholds.md)
- [Canonical affine fibers and stochastic cores](canonical_affine_fibers_and_stochastic_cores.md)
- [Aggregate likelihood-power tests](aggregate_likelihood_power_tests.md)
- [Deterministic reflecting expander tests](deterministic_reflecting_expander_tests.md)
- [Deterministic weighted local-ratio uniformity testing](deterministic_weighted_ratio_uniformity.md)
- [Universal fixed-moment minimization](universal_fixed_moment_minimization.md)
- [Scalar fixed-moment recognition and sparse formation](scalar_fixed_moment_recognition.md)
- [Solver-free series-parallel fixed-moment recognition](series_parallel_fixed_moment_recognition.md)
- [Planar contact primal formation](planar_contact_primal_formation.md)
- [Implicit dual formation and Monge recognition](implicit_dual_formation_and_monge_recognition.md)
- [Universal convex-reader certificates](universal_convex_reader_certificates.md)
- [Coupled reader grids and a parametric barrier](coupled_reader_grid_and_parametric_barrier.md)
- [Two-branch implicit quantile search](two_branch_implicit_quantile_search.md)
- [Quadratic universality and regret witnesses](quadratic_universality_and_regret_witnesses.md)
- [Counter-free entropy parity quadrature](counterfree_entropy_parity_quadrature.md)
- [Finite-state information budget](finite_state_information_budget.md)
- [Stopped occupation, trace retractions, and finite-state limit laws](stopped_occupation_and_trace_retractions.md)
- [Direct finite-state entropy bounds from occupation charts and stopped acquisition](finite_state_entropy_end_to_end.md)
- [Causal rank separation by low-overlap address codes](causal_rank_selector_codes.md)
- [Finite algebraic packet formation and horizon separation](finite_horizon_packet_separation.md)
- [Reader-specific Poisson certificates for finite-horizon separation](finite_reader_poisson_certificate.md)
- [Harmonic--Poisson boundary certificates for finite-state readers](harmonic_poisson_reader_certificate.md)
- [Finite tree certificates for real occupation packets in finite-state entropy testing](finite_tree_realization_for_csp0028.md)
- [Lazy minorization and complete real CSP-0028 lower composition](lazy_minorized_csp0028_completion.md)
- [End-to-end harmonic--tree proof and sharp affine-feature boundary for CSP-0028](csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md)
- [Finite minorization, machine semantics, and the remaining real interface for CSP-0028](csp0028_finite_minorization_semantics_closure.md)
- [Real completion of the CSP-0028 packet proof and analytic upper adapter](csp0028_real_completion_and_upper_adapter.md)

The fixed-moment manuscript strengthens the earlier working argument's conditional support bound from 3d to 2d by preserving an optimal scalar second moment, rather than all coordinate second moments. It also gives an aggregate parametric LP cutoff, a midpoint certificate for a proposed minimizer, and an exact max-flow oracle for incidence cones. The two support bounds are stages of the same result, not independent problem resolutions. The manuscript attributes the earlier moment, hinge, and advisory contributions.

The scalar specialization classifies all fixed-moment instances with one scalar balance constraint by sign counts, grouped weighted decoder means, and two endpoint-slope inequalities in the singleton case. Recognition and sparse rational formation take O(N log(N+2)) arithmetic/comparison operations, with at most 2N+2 nonzero joint-mass entries. Independent one-dimensional balance blocks also admit direct formation once the block structure is recognized. This removes the general aggregate LP only within the stated subclass. It remains a working proof and is not an additional portfolio resolution.

The deterministic reflecting-expander manuscript builds on the [deterministic expander contrast](../../papers/deterministic_expander_uniformity/working_proof.md), independently reviewed within its fixed-tolerance contract. The new construction forms the graph explicitly and uses fair bits extracted from the input itself with duration independent of the bit values. At fixed confidence the state bound is O(n(1+Delta^-1)) for collision excess Delta/n, hence O(n/epsilon^2) for TV separation epsilon, with uniform sufficient O(n) ordinary observations at fixed tolerances. The joint deterministic parameter order is [CSP-0033](../../problems/CSP-0033.md), still open; the randomized O(n/epsilon) comparator is a different contract.

The [reverse hierarchical entropy construction](../../papers/reverse_hierarchical_entropy/main.tex) and [harmonic-disagreement supplement](../../papers/reverse_hierarchical_entropy/harmonic_disagreement_supplement.md) are integrated as attributed working sources from the author's public commit a9c6329aad39c5ea45c30764e95e06a357c23e02. The main construction and harmonic supplement have favorable scoped mathematical reviews. The sparse entropy argument (including its intermediate-level application), finite-state information budget, and counter-free quadrature also have scoped favorable reviews. The exact attribution and scope are preserved in [the provenance record](../../PROVENANCE.md); these reviews do not establish full independent verification, formal certification, or priority.

The entropy review addresses a specific separately attributed reverse-hierarchy construction; it is not an announcement of a certified answer. The intermediate entropy-level testing problem is [CSP-0028](../../problems/CSP-0028.md), distinct from [CSP-0008](../../problems/CSP-0008.md). Neither is counted as a certified resolution.

The G5 canonical CSP-0028 synthesis now gives one end-to-end written lower composition using a directed-tree packet, actual-rank affine sparsification, a positive entropy-separated alternative, and the global harmonic--Poisson boundary identity. It also proves a separate worst-case sharpness theorem: an irreducible aperiodic hub--leaf machine with one binary reader admits no exact packet-preserving affine fibre of positive dimension, so fewer than `s - 1` affine features cannot work universally. This does not say that every machine has feature rank `s - 1`; the same source records reductions by actual chart rank, decision-homogeneous recurrent classes, and fixed harmonic--Poisson certificate rank. The complete source remains a `WORKING_PROOF`, with independent review, real end-to-end kernel verification and priority clearance pending.

The corrected revision fixes the global Poisson gauge: classwise constants span a `c`-dimensional harmonic space when there are `c` terminal classes. One representative coordinate is grounded in each class, and the boundary identity is invariant under every harmonic addition. The previous favorable author self-audit is retained as a missed-defect record. The [structured end-to-end specification](../../formalizations/Scientific/Inference/CSP0028EndToEndSpecification.md) maps every theorem node to its exact written, candidate, static-validation or kernel-verification state. The C5 quantitative upper display now uses the exact literal allocation rather than the older loose inventory; no maturity state is promoted.

The finite-minorization closure discharges the corrected canonical proof's previously supplied finite premises: iid mixture stochasticity and support equivalence, protected-segment domination, padded path-power lower bounds, finite exit/survival conservation, construction of the residual stochastic kernel in a Doeblin split, finite cutoff-prefix averaging, and direct composition of rational horizon selection with the reader contradiction. These are exact rational finite-list kernel results. Their real use still requires a lightweight ordered-field adapter and finite-dimensional completeness; no density transfer is claimed. The directed-tree route remains an optional finite algebraic certificate rather than a requirement of the principal lazy proof.

The real-completion note supplies that remaining mathematical bridge. It proves coordinatewise real completion for the recurrent and transient geometric bounds, assembles the packet over several terminal classes, derives the exact finite residuals, constructs the harmonic and grounded Poisson columns with the full `c`-dimensional gauge space, performs rank-refined real support elimination, proves the reference-root and Shannon selector inequalities, and uses the original pointwise `limsup` contract to obtain two law-specific cutoffs. It also closes the real first-hit, plug-in-bias, concentration/Markov, ordinary-time and binary-threshold interfaces for the separately attributed C5 compiler. A new Mathlib-free kernel core checks the asymptotic quantifier manipulations; the full real composition remains a working proof pending end-to-end formalization and independent review.

The weighted local-ratio construction improves the deterministic TV upper bound to O(n/epsilon*(1+log(1/delta))) states in the original Cesaro model. Its restricted local-star lower bound does not establish an unrestricted product lower bound; no new sample-time bound is claimed.

The series-parallel specialization preserves the actual circulation cone and both prescribed moments. For a supplied directed two-terminal construction with one return arc, two exact passes give every capped coordinate maximum and its exposed one-sided slope. Combining the existing conditional aggregate cutoff with these passes replaces all LP and max-flow calls by O(N(d+1)) rational arithmetic/comparison operations after graph-construction verification, with polynomial bit lengths and charged output. The result is not a new portfolio resolution or an algorithm for arbitrary incidence matrices.

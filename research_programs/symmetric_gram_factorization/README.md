# Symmetric Gram factorization over finite chain rings

This programme studies the exact minimum number of columns in a symmetric Gram factorization over mixed-characteristic finite chain rings. The public documents are mathematical working proofs with distinct verification scopes; publication does not certify CSP-0019 as resolved.

| Document | Current contribution | Status |
|---|---|---|
| [Finite-chain representation criterion](finite_chain_gram_representation_criterion.md) | Compatible integral-lift reduction, bounded ambiguous-scale dynamic program, complete unimodular BONG signature, and exact specialization of Beli's identity-lattice representation test | Candidate global decision theorem. The earlier revision received a favorable scoped review; the generation-3 defect-coset refinement and selected-representative provenance require review. |
| [Constructive dyadic embeddings](constructive_dyadic_gram_embeddings.md) | Parameter-bounded orbit cover, representation-preserving strict saturation, primitive bounded-core recovery, fixed-precision inclusion trace, and minimum-factor pullback | Revised working constructor. The generic saturation recursion is kernel-checked; orbit completeness, Beli-dependent terminal construction and the integrated theorem remain mathematical proof obligations. |
| [Bilinear correction and finite-precision equivalence](bilinear_correction_and_finite_precision_equivalence.md) | Exact second-order Gram correction and schedule-parametric finite inversion | Both lightweight Lean modules are bounded-check verified. |

The checked formal interfaces are indexed in the [programme formalization record](../../formalizations/symmetric_gram_factorization/README.md). In particular:

- `Scientific.Algebra.GramLifting` verifies the abstract exact correction and square-zero lift.
- `Scientific.Algebra.FinitePrecision` verifies finite schedule inversion and simultaneous fiber transport.
- `Scientific.Algebra.FiniteSaturation` verifies strict descent, explicit trace formation and witness pullback.
- `Scientific.Algebra.DefectCoset` verifies the quotient relation used by the coarser first-BONG state.
- `Scientific.Algebra.MinimumTransfer` verifies the final least-width decision-to-constructor implication.

The concrete Mathlib matrix specialization remains unchecked because two narrowly bounded runs reached the 28-second limit even at the authorized 1 GiB ceiling. No result from those runs is counted. Formalization of dyadic valuations, good BONGs, Beli's representation theorem, orbit-cover completeness, modular Smith recomputation and the terminal lattice constructor remains open.

The decision and constructor preserve an actual compatible lift and its predecessor trace. A low-precision isometry class alone is not a constructor input. The integrated minimum-factor claim also presupposes a supplied effective DVR presentation and remains fixed-parameter in numerical residue size and ramification; it is not a uniform polynomial-time claim in their binary encodings.

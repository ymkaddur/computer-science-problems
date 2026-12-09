# Symmetric Gram factorization over finite chain rings

This programme studies the exact minimum number of columns in a symmetric Gram factorization over mixed-characteristic finite chain rings. The public documents are mathematical working proofs with distinct verification scopes; publication does not certify CSP-0019 as resolved.

| Document | Current contribution | Status |
|---|---|---|
| [Finite-chain representation criterion](finite_chain_gram_representation_criterion.md) | Compatible integral-lift reduction, bounded ambiguous-scale dynamic program, complete unimodular BONG signature, and exact specialization of Beli's identity-lattice representation test | Candidate global decision theorem. The earlier revision received a favorable scoped B review; E later gave a favorable scoped audit of the defect-coset signature. Exact good-BONG formation and the representation specialization still require end-to-end certification. |
| [Constructive dyadic embeddings](constructive_dyadic_gram_embeddings.md) | Parameter-bounded orbit cover, representation-preserving strict saturation, primitive bounded-core recovery, fixed-precision inclusion trace, and minimum-factor pullback | Revised working constructor. E's generation-3 theorem-level audit is favorable at this scope. The generic saturation, orbit arithmetic and precision budgets are kernel-checked in small interfaces; local-field matrix formation and the integrated theorem remain pending certification. |
| [Bilinear correction and finite-precision equivalence](bilinear_correction_and_finite_precision_equivalence.md) | Exact second-order Gram correction and schedule-parametric finite inversion | Both lightweight Lean modules are bounded-check verified. |
| [Complete minimum-factor theorem](complete_minimum_factor_theorem.md) | One proof graph from finite factor to compatible lift, complete BONG compression, direct representation decision, orbit saturation, terminal factor, fixed precision and least width | Candidate complete mathematical theorem under the cited established local-field results and supplied effective DVR presentation. B's earlier decision review and E's later constructor/signature audit are favorable but separately scoped; no end-to-end certification or full formalization is claimed. |

The checked formal interfaces are indexed in the [programme formalization record](../../formalizations/symmetric_gram_factorization/README.md). In particular:

- `Scientific.Algebra.GramLifting` verifies the abstract exact correction and square-zero lift.
- `Scientific.Algebra.FinitePrecision` verifies finite schedule inversion and simultaneous fiber transport.
- `Scientific.Algebra.FiniteSaturation` verifies strict descent, explicit trace formation and witness pullback.
- `Scientific.Algebra.DefectCoset` verifies the quotient relation used by the coarser first-BONG state.
- `Scientific.Algebra.MinimumTransfer` verifies the final least-width decision-to-constructor implication.
- `Scientific.Algebra.PrecisionBudget` verifies the fixed modular-Smith precision inequalities.
- `Scientific.Algebra.SixCopyReflection` and `Scientific.Algebra.OrbitMultiplicity` verify the six-copy residue swap and complete multiplicity reduction.
- `Scientific.Algebra.BongAlternation` verifies the adjacent-invariant bound for the alternating unimodular good-BONG pattern.
- `Scientific.Algebra.ScaledOrthogonality` verifies the coefficient-unit obstruction to normalized Hadamard preconditioning.

The concrete Mathlib matrix specialization remains unchecked because two narrowly bounded runs reached the 28-second limit even at the authorized 1 GiB ceiling. No result from those runs is counted. The residue/counting part of the orbit cover and the precision budget are now checked; formalization of dyadic valuations, good BONGs, Beli's representation theorem, integral graph isometries, modular Smith construction and the terminal lattice matrices remains open.

The decision and constructor preserve an actual compatible lift and its predecessor trace. A low-precision isometry class alone is not a constructor input. The integrated minimum-factor claim also presupposes a supplied effective DVR presentation and remains fixed-parameter in numerical residue size and ramification; it is not a uniform polynomial-time claim in their binary encodings.

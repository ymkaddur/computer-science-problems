# Symmetric Gram factorization over finite chain rings

This programme studies the exact minimum number of columns in a symmetric Gram factorization over mixed-characteristic finite chain rings. The public documents are mathematical working proofs with distinct verification scopes; publication does not certify CSP-0019 as resolved.

| Document | Current contribution | Status |
|---|---|---|
| [Finite-chain representation criterion](finite_chain_gram_representation_criterion.md) | Compatible integral-lift reduction, bounded ambiguous-scale dynamic program, complete unimodular BONG signature, and exact specialization of Beli's identity-lattice representation test | Mathematical decision theorem for a supplied effective DVR quotient. Earlier B and later E scoped reviews are favorable. Full local-field formalization, priority and canonical certification remain open. |
| [Constructive dyadic embeddings](constructive_dyadic_gram_embeddings.md) | Parameter-bounded orbit cover, representation-preserving strict saturation, primitive bounded-core recovery, fixed-precision inclusion trace, minimum-factor pullback, and executable reference orchestration | Mathematical constructor theorem under the exact representation oracle supplied by the decision manuscript. E's scoped audit is favorable; transport and diagonal-recovery layers are now kernel-checked. |
| [Bilinear correction and finite-precision equivalence](bilinear_correction_and_finite_precision_equivalence.md) | Exact second-order Gram correction and schedule-parametric finite inversion | Both lightweight Lean modules are bounded-check verified. |
| [Complete minimum-factor theorem](complete_minimum_factor_theorem.md) | One proof graph from finite factor to compatible lift, complete BONG compression, direct representation decision, orbit saturation, terminal factor, fixed precision and least width | Complete mathematical theorem within the supplied effective-DVR model. The pinned predecessor proof chain has favorable scoped review recorded [here](../../peer_review/csp0019_complete_minimum_factor.md); this revision implements its corrections. Canonical status, priority and full formalization remain separate. |
| [DVR quotient transfer and finite presentation certificates](dvr_quotient_bridge_and_presentation_certificates.md) | Exact commutative-domain ruling; universal mixed-characteristic DVR quotient bridge; invariance of the diagonal predicate, feasible widths, minimum and intrinsic nonzero-elementary-divisor count; quotient-intrinsic valuation; presentation-free exhaustive constructor; finite Eisenstein tower certificates | Written proofs for the bridge and finite computability claims. Efficient presentation recovery remains open; the supplied-DVR constructor is audited separately in the finite-jet note below. No canonical status change follows. |
| [Certified finite jets and constructive closure audit](certified_jet_and_constructive_closure_audit.md) | Reconciles the announced `3L+2e` jet with every precision consumer; proves the sufficient envelope `3L+2e-2`; audits good-BONG formation and Beli endpoints; proves a certified arbitrary-rank Smith recursion; closes orbit, primitive-terminal and pullback composition at written level | Integrated supplied-DVR theorem audit. Efficient acquisition of the certified jet from an arbitrary succinct ring encoding, independent review, priority and end-to-end formal verification remain open. No canonical resolution claim follows. |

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
- `Scientific.Algebra.AdjoinTransport` verifies one-generator extension membership transport once the forward and inverse decompositions supplied by the residue-line isometry are given.
- `Scientific.Algebra.DiagonalGramRecovery` verifies exact and fixed-precision recovery after diagonal Smith reduction.

The concrete Mathlib matrix specialization remains unchecked because two narrowly bounded runs reached the 28-second limit even at the authorized 1 GiB ceiling. No result from those runs is counted. The residue/counting, extension-transport and diagonal-recovery layers are now checked; formalization of dyadic valuations, good BONGs, Beli's representation theorem, integral graph matrices, Smith-form formation and the bounded terminal searches remains open.

The decision and constructor preserve an actual compatible lift and its predecessor trace. A low-precision isometry class alone is not a constructor input. The [reference implementation](reference_constructor.py) exercises the finite proof-carrying orchestration while leaving the exact DVR and representation backends explicit. The theorem presupposes a supplied effective DVR presentation and remains fixed-parameter in numerical residue size and ramification; it is not a uniform polynomial-time claim in their binary encodings.

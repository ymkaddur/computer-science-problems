# Symmetric Gram factorization formalization

The checked target for this programme is split into a lightweight algebraic interface and a finite-precision logical kernel:

- [`Scientific.Algebra.GramLifting`](../Scientific/Algebra/GramLifting.lean) abstracts a bilinear pairing and states the exact second-order Gram correction, residual-vanishing lift and square-zero lift. It uses `Init` alone. Its bounded Lean 4.33.1 check succeeded with all four printed declarations axiom-free.
- [`Scientific.Algebra.FinitePrecision`](../Scientific/Algebra/FinitePrecision.lean) gives arbitrary-schedule finite contraction, an explicit two-sided coordinate inverse, simultaneous fiber transport and a precision-doubling specialization. Its bounded Lean 4.33.1 check succeeded with all printed declarations axiom-free.

The [`MatrixGramLifting` candidate](candidates/MatrixGramLifting.lean) instantiates the algebra with rectangular matrices, proves congruence transport and derives both cross identities from a split-surjectivity certificate. It is not part of the checked target. A 28-second bounded attempt did not finish, and the pinned `Mathlib.Data.Matrix.Mul` import exceeded the preferred 768 MiB allocator budget in a diagnostic run. No theorem in that candidate is counted as kernel-verified.

These modules do not formalize compatible integral lift enumeration, dyadic valuation estimates, good-BONG formation, Beli's integral representation theorem, lattice saturation or minimum-column witness construction. See the [mathematical note](../../research_programs/symmetric_gram_factorization/bilinear_correction_and_finite_precision_equivalence.md) and the [candidate global criterion](../../research_programs/symmetric_gram_factorization/finite_chain_gram_representation_criterion.md).

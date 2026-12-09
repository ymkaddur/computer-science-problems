# Formalization of Gram lifting and integral representation

## Candidate declarations

The file [GramLifting.lean](candidates/GramLifting.lean) contains candidate Lean proofs of two general statements:

- `GramLifting.gram_correction`: for a symmetric ambient form and an explicit left inverse of (TX^t), a rectangular Gram correction has an exact quadratic residual over any commutative ring.
- `GramLifting.gram_lift_square_zero`: when the correction scalar has square zero, the same construction gives an exact factor of the prescribed Gram matrix.

These are the algebraic core of Section 9 of [Constructive dyadic embeddings](../../research_programs/symmetric_gram_factorization/constructive_dyadic_gram_embeddings.md). They do not assert existence of a left inverse, a general local-field embedding, or the full minimum-column classification.

**Verification status:** not kernel-checked. The bounded invocation using the existing Lean 4.33.1 toolchain aborted at startup with `failed to create thread` (exit 134), before a declaration was checked. The file remains in the candidate directory. No successful formal verification is inferred from the source text.

The Init-only candidate [FinitePrecisionNormalForm.lean](candidates/FinitePrecisionNormalForm.lean) contains an explicit finite contraction inverse and a simultaneous fiber-equivalence theorem:

- `FinitePrecision.finite_contraction`: a correction improving a finite precision filtration by one level has a unique fixed point after bounded iteration.
- `FinitePrecision.finite_coordinate_inverse`: the same iteration constructs a two-sided inverse for the coordinate change.
- `FinitePrecision.finite_precision_normal_form`: under the specified factorization identity, this inverse transports every target fiber simultaneously to its normal form.

These are the finite logical core of [Finite-precision normal forms](../../research_programs/symmetric_gram_factorization/finite_precision_normal_forms.md). This source is uncompiled. Instantiating its congruence filtration, the Smith-coordinate polynomial expansion and the cardinality argument, and checking the local isometry and rank-adapted residual theorems are separate obligations.

## Remaining mathematical formalization

The finite-precision correction, its valuation bounds and iteration, the isometry of equal-scale blocks, the orbit-covering argument, and the representation-preserving lattice saturation must be connected by explicit formal statements. The local-field classification and integral representation results invoked in the decision criterion require either exact reusable formal declarations with matching hypotheses or their own verification. Checking the elementary matrix identity alone does not certify the minimum-count or witness algorithms.

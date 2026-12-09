# Positive certificate interfaces

These are Lean 4 source candidates for reusable exact arithmetic proofs. They are **not kernel-checked**. See the [central provenance and verification record](../../research_programs/finite_state_information/PROVENANCE.md).

The pinned target toolchain is Lean 4.33.1. PositiveProductCertificate.lean uses only Init and establishes the intended one-sided product and error-budget implication for finite lists of natural numerators. PositiveTreeCertificate.lean builds on that interface for finite binary branching sums. Neither imports a probabilistic or analytic library. This modular organization is intended to keep the arithmetic core separate from the stochastic and real-analysis hypotheses.

The general acyclic-graph recurrence and exact scope of rational denominator clearing are explained in the [positive-interface theorem](../../papers/protected_positive_interfaces/working_proof.md). The tree module does not claim to implement DAG sharing or verify a full entropy-estimation theorem. No build products or successful-check receipt accompany these sources.

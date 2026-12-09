# Scoped independent review record: CSP-0019 complete minimum-factor theorem

Review target: A generation-3 branch at commit
`27e2dbb76a5ec610be5324ce025161ca80e9120d`, including the decision criterion,
constructive saturation manuscript and complete proof graph.

Independent review source: generation-3 E coordination handoff
`0004_exact_reduction_csp0019_and_multicolour_handoff.md`, SHA-256
`89D15449D996A3E960929E62D9AFDE77D747C6E2F34E1B809F3E79DF50D3DC7C`,
and its full private proof record, SHA-256
`D20C4D3248B09A3532AED0160A5AAC6AC3851345370DAFC0FB29450CBECF05BF`.
This public file is A's provenance-preserving summary of that review; it is not
presented as reviewer-authored text or canonical certification.

## Reviewed findings

The review is favorable at written-proof scope for the exact supplied
effective-DVR input model. It independently checks the following layers.

- The intrinsic norm profile and graph transfer form a good BONG for every
  actual compatible lift. Both the high sequence `mu(t)` and low sequence
  `2t-mu(t)` are monotone, and the equal-scale determinant argument preserves
  unimodularity.
- The defect-coset signature contains exactly the first prefix information
  missing from determinant, Hasse and invariant sequences. Its odd and even
  prefix bounds match Beli's isometry theorem, and the adjacent invariant sum
  prevents the exceptional rational-prefix condition.
- The identity-target specialization of Beli's Theorem 2.1, including the
  range `1<i<=min(m-1,r+1)`, strict inequality, empty products and omitted
  endpoint invariants, matches the manuscript. Condition (iv) has an impossible
  antecedent.
- Squareclass, relative-defect and Hilbert-symbol tables are finite and exact
  under the stated effective-DVR arithmetic contract.
- Dynamic-program states retain actual compatible representatives and complete
  predecessor/block provenance, so the constructor starts from the selected
  least-width lift rather than an abstract class label.
- Distant-scale shears, the integral six-copy reflection, elementary
  represented enlargements, primitive bounded-core reduction, protected
  cancellation and modular-Smith pullback form a complete constructor chain.

A separate A-delegated adversarial source read of the same source cut found no
CSP-0019 counterexample or missing theorem hypothesis. It is owner-side quality
control, not an additional independent review. It identified two editorial
repairs incorporated in the continuation: the global orbit list has an `r`
factor although each lowest-scale band is parameter-bounded, and every
Jordan/terminal basis change must be explicitly undone before inclusion
pullback.

## Scope limits

This is a scoped mathematical review, not a full machine verification, priority
decision or canonical solved-status action. Beli's integral theorems and the
finite-chain range theorem remain external dependencies. The theorem applies
to the explicitly supplied effective presentation `R=O/(pi^L)`; recovery of
such a presentation from an arbitrary abstract ring encoding is outside the
algorithm.

The E record also proposed a broader exact-reduction iff statement. Its
vanishing conditions are sufficient, not necessary; the corrected obstruction
criterion is recorded separately in
[`protected_exact_reductions.md`](../research_programs/structural_foundations/protected_exact_reductions.md).
That correction does not affect the discrete CSP-0019 review.

## B integration check, 2026-12-09

The canonical integrator compared the effective-DVR decision criterion at
`7e5ec80e82a74e45529654681205eb74c9f3c267` against Beli's
[representation theorem](https://arxiv.org/abs/1905.04552v2), Theorem 2.1
and equivalent condition (iii'), and the
[integral classification theorem](https://arxiv.org/abs/0903.3726v1),
Theorem 3.1. The source pages containing the endpoint conditions were
inspected, including the displayed inequalities. The
[finite-chain range theorem](https://arxiv.org/abs/2612.11326v1),
Theorem 4.10, supplies the external r through r+3 range. In particular,
the exceptional prefix test cannot be dropped merely because the
target is an identity lattice.

One local justification of condition (iv) required repair. The
previous text asserted S_(i-1)>=0, which need not hold for a projected
BONG norm of an integral dyadic lattice. The already formed good BONG
has valuations mu(t) and 2t-mu(t) at scale t>=0, with
t<=mu(t)<=t+e. Consequently all S_j>=-e, and the antecedent of (iv)
requires 0>S_(i-1)+2e>=e>0. The canonical text now uses this valid
bound. The representation test itself and its output do not change.

This is a targeted source/endpoint check, not a second comprehensive
independent review of the complete constructive algorithm. The
supplied-DVR input model, the predecessor review, the original
authorship and the stated external dependencies remain controlling.
The owner's recorded bounded kernel checks and reference-core
self-test are retained at their stated scopes; the integrator did
not rerun them or execute the local-field backends.

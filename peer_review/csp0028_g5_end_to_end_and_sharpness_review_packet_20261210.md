# Review packet: CSP-0028 end-to-end theorem and affine-feature sharpness

Date prepared: 10 December 2026.

Status: **REVIEW REQUEST / NOT A COMPLETED REVIEW**.

## Target

Primary target:

`research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`

Exact target commit:
`e5b510b5c81a54a4a7652828d7edc840e6e11c49`

Exact source SHA-256:
`d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16`

Exact Git blob:
`73ccffeec8fed738df8ee47a75980062c038e312`

A review must identify this exact triple. Review of an earlier or later file
does not transfer automatically.

## Required reviewer independence

The desired reviewer must be independent of:

* the D5 finite-tree and lazy-minorized composition;
* the B5 reader and harmonic--Poisson certificates;
* the C5 literal upper compiler; and
* the new B5 affine-feature obstruction.

A reviewer who authored one component may still give a useful scoped review,
but it must not be labelled independent for the complete chain.

## Claims to check

### A. Exact external contract

1. The machine is predetermined-initial, homogeneous and finite-state.
2. Every update consumes exactly one fresh iid symbol.
3. Program randomization is charged through the stochastic transition rows.
4. The decision is fixed on each state.
5. The proof uses the pointwise ordinary-time limsup contract and does not
   assume a uniform cutoff over all input laws.

### B. Finite packet

1. Positive inputs have the same support graph.
2. The reachable restriction is closed and preserves actual laws.
3. Directed tree weights give positive normalized recurrent rows.
4. The cemetery cofactor or lazy escape gives a unique nonnegative transient
   occupation row.
5. Empty transient sets, singleton classes and periodic classes are handled.

### C. Affine chart and sparsification

1. The feature count is exactly
   \(|T|+(c-1)+\sum_j(|C_j|-1)=s-1\).
2. The omitted equations follow from the stated conservation laws.
3. The actual affine rank on the fixed-atom tail is correctly defined.
4. Caratheodory elimination gives support at most rank plus one.
5. The sparse boundary is never used as an actual state-law input.

### D. Entropy

1. The reference root \(w\) exists and is unique.
2. The fixed-atom entropy identity is exact.
3. The selector inequality has the correct direction at zero coordinates.
4. The dyadic choice of \(\lambda\) preserves a strict \(\varepsilon\) gap.
5. The `n = 2` and empty-alternative regimes are correctly separated.

### E. Harmonic--Poisson boundary

1. The harmonic column is well-defined on every transient/terminal block.
2. Its initial expectation equals the common scalar packet.
3. The global Poisson equation is solvable.
4. With several terminal classes, the full solution set is a translate of the
   harmonic space of dimension \(c\), rather than only the global constants.
5. Grounding one coordinate in each terminal class selects a unique displayed
   certificate, and every other solution differs by a harmonic column.
6. The endpoint term is gauge invariant because
   \((\xi-\xi P^H)q=0\) for harmonic \(q\).
7. The sign in
   \(b_Hg-\Pi_g=(\xi-\mu_H)h/H\) is correct.
8. Oscillation of the representative-grounded certificate gives the stated
   finite bound.
9. The optional supplement
   `research_programs/constructive_resource_elimination/harmonic_poisson_quotient_certificate.md`
   minimizes oscillation over the full harmonic gauge class, proves attainment,
   gives a finite LP, and refines the endpoint estimate by the factor
   \(d_{\rm TV}(\xi,\mu_H)\).  This supplement strengthens the temporal
   certificate but does not change the pinned theorem target or need to be
   assumed for its validity.
10. The optional dual supplement
    `research_programs/constructive_resource_elimination/harmonic_poisson_dual_certificate.md`
    proves the exact annihilator formula, the equivalent residual row-space
    formula, and the equal-absorption-fibre diameter characterization.  It
    supplies finite primal--dual witnesses for the optimal temporal constant and
    likewise does not change the pinned theorem target.

### F. Risk contradiction

1. Each limsup gives an eventual pointwise bound for its fixed law.
2. The finite prefixes cost at most \((T_0+T_1)/H\).
3. The strict large-horizon inequality is sufficient.
4. No equality of individual-time laws or uniform mixing assumption appears.

### G. Affine-feature sharpness

1. The hub--leaf machine is a legal one-sample homogeneous randomized machine.
2. It is irreducible and aperiodic on the positive fixed-atom slice.
3. The stationary formula
   \(\Pi_g=(1+\sum_i c_i/p_i)^{-1}\) follows from exact balance.
4. The reciprocal midpoint identity is correct.
5. Strict midpoint convexity excludes every nontrivial affine segment in a
   packet level set.
6. Rank--nullity and interiority produce such a segment for fewer than
   \(s-1\) affine features.
7. The conclusion concerns exact affine fibres and does not rule out nonlinear
   packet level sets or machine-specific lower ranks.

### H. Matching upper and priority

1. The C5 compiler matches the original BOS state/update/decoder semantics.
2. The threshold margins are strict at accuracy \(\varepsilon/3\).
3. State and ordinary-time constants are copied consistently from the exact
   C5 source: the corrected theorem uses the \(88\cdot16384\) state constant
   and the \(640\) expected-time constant, rather than the older 20261209
   inventory.
4. The priority dossier distinguishes finite-state counts from constant-word
   streaming space and marks the negative search as non-exhaustive.

## Required outcome fields

A completed review should record:

* reviewer identity and independence declaration;
* exact target commit and SHA-256;
* mathematical disposition;
* concrete objections and their severity;
* any corrected source hash;
* formal evidence inspected and exact scope;
* source/priority scope; and
* whether the review supports any status change.

Until such a review exists, the canonical status remains unchanged.

## Optional reviewer aid: canonical Poisson constant

The corrected target uses one representative-grounded Poisson solution.  A
post-target written supplement removes that arbitrary choice by defining

\[
\Omega_{\rm q}(P,g,a)
=\min\{\operatorname{osc}(h):(I-P)h=g-a\}.
\]

The minimum exists on the finite carrier.  With the terminal-class absorption
harmonic basis, it is the value of an explicit finite linear program in
\(c-1\) relative class constants.  The exact boundary then satisfies

\[
|b_Hg-\Pi_g|
\le
\frac{d_{\rm TV}(\xi,\mu_H)}H\Omega_{\rm q}
\le\frac{\Omega_{\rm q}}H.
\]

A reviewer may use this canonical constant to check that the corrected gauge
description is structurally complete.  The independent verdict must still
identify and assess the exact source commit and SHA-256 stated at the beginning
of this packet; the supplement does not move that target.

The nonblocking human review request is GitHub issue `#32`. It is assigned for
coordination only. The issue explicitly requires an identity/conflict
declaration and does not count as a completed review until a qualifying verdict
is committed or submitted against the exact target above.

The current channel status is recorded separately in
`peer_review/csp0028_g5_independent_review_gate_status_20261210.md`. At the
10 December 2026 cut, the issue has no verdict, PRs `#33` and `#35` have no
reviews, and the repository exposes no distinct human reviewer through its
direct collaborator/assignee set. That record is a dependency statement, not a
review.

## Known correction history

The source merged by PR #29 incorrectly stated that global Poisson solutions
differed only by a global constant. The corrected target above replaces that
claim by the full harmonic gauge theorem and pins one representative per
terminal class. The old author self-audit is retained with a superseding
notice, and
`peer_review/csp0028_g5_poisson_gauge_erratum_b_20261210.md` records the
counterexample and repair. A reviewer must assess the corrected target rather
than transferring the earlier favorable self-audit.

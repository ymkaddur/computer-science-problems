# Second derivation and priority audit for CSP-0019

**Generation-5 A, 10 December 2026.** This is a separate, non-destructive
second derivation and source-priority assessment of the CSP-0019 programme.
It is an author-side falsification pass. It is not an independent review by a
non-author, and it does not certify priority or canonical status.

## 1. Protected statement and source chronology

The source-defined problem is the minimum-column factorization

\[
A=CC^{\mathsf T}
\]

for symmetric matrices over finite commutative chain rings with identity.
An--Kim--Liu--Luo explicitly state that all rings in their paper are
commutative with identity (arXiv:2612.11326v1, §2). For the mixed-characteristic
case relevant here, the exact hypothesis is
`char(R)=2^s>2`, together with the diagonal-square condition in `R/2R`.
Their Theorem 4.10 proves only

\[
r(A)\leq\nu_R(A)\leq r(A)+3.
\]

It does not identify which of the four widths occurs for an arbitrary such
matrix. Their Proposition 4.4 supplies factor existence, while the proof of
Theorem 4.10 uses the universal complete-DVR quotient and an integral
sum-of-squares result to obtain the upper bound. These are external results.

The canonical problem card's phrase “finite chain ring” is broader on its
face than the cited source convention. A5's theorem is valid on the
commutative class. B5 should explicitly insert “commutative unital” in the
canonical statement or record that this is the intended convention. A5 has
no theorem for arbitrary noncommutative chain rings with ordinary transpose.

## 2. Independent derivation of the exact-width predicate

Fix a commutative chain ring `R` in the domain, a symmetric `A`, and a width
`m`. Let `S=O/(varpi^L)` be any complete-DVR quotient presentation and let
`theta:S -> R` be an isomorphism. Define `A'=theta^{-1}(A)`.

First, `theta` gives a bijection of width-`m` factor sets. This is simply the
entrywise preservation of the equations

\[
A_{ij}=\sum_{k=1}^{m}c_{ik}c_{jk}.
\]

Thus fixed-width feasibility is independent of the chosen quotient
presentation. The same is true of the diagonal condition because
`theta(R^2+2R)=S^2+2S`, and of `r=mu(im A)` because `theta` is an isomorphism
of the image modules and their residue-field quotients.

Second, put the nonzero part of `A'` in its finite symmetric Jordan form
`perp_j varpi^(t_j) U_j`, where each `U_j` is symmetric unimodular of rank one
or two and `0<=t_j<L`. If a width-`m` factor exists, lift its entries to the
DVR. Its Gram matrix has the prescribed diagonal blocks modulo `varpi^L` and
cross blocks in `varpi^L`. Eliminate a pivot of scale `t<L`. The inverse pivot
has denominator at most `varpi^t`, so the Schur correction lies in
`varpi^(2L-t)`, hence in `varpi^(L+1)`. It cannot alter the required residue
of any later block. Induction gives a nonsingular integral Gram matrix
`G=perp_j varpi^(t_j)V_j` with
`V_j=U_j mod varpi^(L-t_j)`. Since `det G != 0`, the lifted rows are
independent over the fraction field and define an integral embedding in
`I_m`. Conversely, reducing such an embedding modulo `varpi^L` recovers the
factor, after restoring zero rows and undoing the original congruence.

Third, the set of compatible `V_j` is finite modulo `kappa=2e+1`. The
one-dimensional and matrix stability lemma says congruent unimodular forms
at this precision are integrally congruent. At ambiguous scales the dynamic
program must retain actual compatible residues and predecessor traces. Its
signature compression is complete precisely because Beli's integral
isometry theorem identifies two same-rank unimodular candidates with equal
valuation sequence, BONG invariants, first defect coset, determinant
squareclass and Hasse invariant. This compression would be invalid if it
retained only rational invariants; the even unimodular rank-eight example
already recorded in the decision manuscript is a counterexample to that
shortcut.

Fourth, for each retained lift `G`, Beli's Theorem 2.1 is applied in the
orientation “source lattice `G` is represented by target `I_m`”. The
rational-space embedding is only the first test. The integral conditions
(i)--(iii') are still required. For the identity target, all target BONG
valuations are zero and target invariants are `e`; condition (iv) is
vacuous because its antecedent would force
`0>S_(i-1)+2e>=2e`. The prefix test at `i=r+1` and all endpoint omissions
remain. This yields a necessary-and-sufficient predicate `P_m(A)` for every
fixed width.

Finally, An--Kim--Liu--Luo guarantee at least one success in
`r,r+1,r+2,r+3`. Appending a zero coordinate proves monotonicity. Hence the
first true predicate is the exact minimum. If `r=0`, Nakayama gives `A=0`
and the empty factor. If the diagonal promise fails, Proposition 4.4 says no
factor exists. This derivation does not assume that the four cases depend
only on `r`; they depend on the exact representation predicates.

## 3. Adversarial review of construction interfaces

The following are the decisive falsification checks and their outcomes.

### Compatible lifts

The arbitrary-lift shortcut is false: `[1]` and `[5]` are the same unary
Gram residue modulo four, but `[5]` is not a square in `Q_2`. The algorithm
must quantify over all compatible residues and retain a real representative.
The published dynamic programme does so. The `2L-t` Schur estimate is
stronger than the minimum `L-t` block precision and is dimension-independent.

### Good BONG and Beli

Beli's good-BONG formation and integral classification/representation are
prior art. Beli's 2019/2022 paper states that its Theorem 2.1 solves integral
representation over arbitrary dyadic local fields and that a simple good-BONG
algorithm was already supplied in his earlier work, §7. A5's graph-transfer
construction is therefore not claimed as discovery of good BONGs or their
existence. Its possible contribution is an explicit finite-precision
realization adapted to the compatible Jordan lifts, with recorded basis
changes and arithmetic cost. The theorem's sufficiency is Beli's external
theorem, not a new proof of his representation classification.

### Saturation and orbit completeness

For a nonprimitive embedding `L -> O^m`, let `W=(FL) intersect O^m` be the
saturation. `W/L` is a nonzero finite torsion module and therefore has a
nonzero element killed by `varpi`; choosing such an element gives an integral
index-`q` overlattice represented by `I_m`. Its determinant valuation drops
by two. The orbit list is complete only if its residue-line action is induced
by actual integral isometries of the current lattice and the isometry extends
to the one-generator overlattices. The manuscript supplies the distant-scale
graph shears, same-residue identifications and six-copy reflection for this
purpose, and records the extension transport map and inverse. Thus the
termination argument is sound conditional on those explicit orbit lemmas.
The list has size `r F(q,e)`, not merely `F(q,e)`: the lowest nonzero scale
is an additional choice. The existing constructor manuscript charges this
factor and recomputes the list for each current lattice.

### Smith and terminal construction

The arbitrary-rank Smith recursion is a finite DVR algorithm: choose an
entry of minimum valuation, permute it to the pivot, divide its row and
column entries by the pivot's uniformizer power with explicit witnesses,
clear by invertible elementary operations, and recurse. Minimality of the
pivot valuation ensures residual entries remain divisible by the pivot
power. This is polynomial in matrix dimension and jet precision. It is not
the same as the earlier checked 2x2 Smith core; the full recursion remains
written mathematics, not an end-to-end kernel theorem.

At a primitive embedding of rank `r` into `I_(r+delta)`, the positive-scale
part has rank `d<=delta`. Splitting off the unimodular part leaves a
unimodular complement of rank `p=delta+d<=2delta<=6`. The terminal search
therefore has bounded dimension. The unit-line splitting, four-square
quaternion blocks and protected Beli cancellation are constructive only
because all basis transformations are retained and inverted during
pullback. General cancellation of arbitrary standard summands is not used.

The precision proof must continue to distinguish (a) the `2 lambda_0`
loss in reconstructing the current Gram through Smith denominators and
(b) terminal/invariant digits formed after stabilization. The published
maximum of these reserves, not their sum, gives
`J_req<=3L+2e-2`. No counterexample to that separation was found in the
present source-level derivation. It remains a non-formalized local-field
argument.

## 4. Priority and novelty comparison

| Source | Published result | Consequence for CSP-0019 novelty |
|---|---|---|
| Lempel, SIAM J. Comput. 4 (1975), 175--186, DOI 10.1137/0204014 | Exact minimal factorization over `GF(2)` and a constructive algorithm | The binary-field problem and its basic algorithm are not new. |
| Seroussi--Lempel, SIAM J. Comput. 9 (1980), 758--767, DOI 10.1137/0209059 | Constructive minimal symmetric factorization over arbitrary finite fields | The finite-field extension is prior art; it does not treat mixed-characteristic finite chain rings. |
| O'Meara (1958) and Riehm (1962), as summarized by Beli | Integral representation over 2-adic fields / modular larger lattices | Parts of the local representation theory predate Beli; the general dyadic case is Beli's result. |
| Beli, Trans. AMS 362 (2010), 1599--1617, DOI 10.1090/S0002-9947-09-04802-8 | Integral isometry classification in good-BONG terms | Good-BONG classification and the signature theorem are not new. |
| Beli, arXiv:1905.04552v2 (2022), Theorem 2.1 | Necessary and sufficient integral representation conditions for arbitrary dyadic local fields; earlier §7 good-BONG algorithm | BONG representation decision and good-BONG formation are prior art. |
| Hou--Leung--Ma, Finite Fields Appl. 9 (2003), 20--38, DOI 10.1016/S1071-5797(02)00003-5; Hou et al., “Finite Commutative Chain Rings”, 2001, DOI 10.1006/ffta.2000.0317 | Galois-ring/Eisenstein structure and finite-chain presentations | The structural presentation is prior art; A5's table algorithm is a concrete recovery procedure, not discovery of the structure theorem. |
| An--Kim--Liu--Luo, arXiv:2612.11326v1 (7 Dec 2026) | Diagonal-square existence, exact characteristic-two minimum, and `r..r+3` bound for even characteristic greater than two | The existence criterion and width-three bound are prior art. Their paper does not give the exact four-way decision for each mixed-characteristic input. |

### Defensible novelty boundary

The following claims must not be presented as original discoveries: the
Lempel problem, finite-field factorization, finite-chain canonical form,
universal DVR quotient existence, Galois/Eisenstein structure, the diagonal
feasibility criterion, the `r` to `r+3` bound, good-BONG existence and
classification, Beli's representation criterion, or local quadratic-space
classification.

The potentially original package is narrower and algorithmic: (i) the exact
finite compatible-lift reduction coupled to a least-width Beli predicate;
(ii) the bounded signature dynamic programme retaining actual lift
provenance; (iii) the representation-preserving orbit/saturation and
primitive terminal factor construction with a recorded pullback; (iv) the
uniform finite-jet precision accounting; and (v) direct polynomial formation
of a certified DVR jet and local invariant tables from full operation tables.
These are contributions of the current programme as documented, but their
historical priority is **not established** by the present search. The closest
sources and older mechanisms above must be compared line-by-line before any
novelty claim stronger than “candidate contribution” is made.

In particular, Beli's explicit statement that a simple good-BONG algorithm
already appears in his earlier §7 materially narrows the claim for Section 4
of the decision manuscript. The contribution there is its finite-precision
adaptation to this problem's retained compatible lifts, if that adaptation
survives independent review; the BONG algorithm itself is not novel.

The complete-table recovery algorithm is also distinct from the abstract
structure theorem: its claimed contribution is the deterministic coefficient
ring root lift, Eisenstein tuple search, quotient map and local table
formation with the stated bit bound. Hou--Leung--Ma already use the defining
Eisenstein polynomial to analyze unit groups; this is a close structural
antecedent, not evidence that the A5 table-to-jet algorithm was previously
published in the same form.

## 5. What can and cannot count as independent review

The G3 E review at commit `27e2dbb...` is genuinely external to A's authorship
for that predecessor snapshot. The B integration check and E review summarized
in the existing public peer-review record cover scoped predecessors and
selected corrections. They do not constitute a fresh review of the final G5
composition, especially the later table-to-jet and precision integrations.
This document is written by A and is therefore not an independent review.
No reviewer response is inferred from a sent transfer. A5 cannot satisfy the
non-author review requirement by writing another self-audit.

## 6. Residual ledger

1. **Independent adversarial review:** outstanding. Requires a non-author to
   inspect the exact current head, not merely the G3 predecessor or an earlier
   scoped component. A5 can prepare the review packet but cannot certify it.
2. **Priority:** the source comparison above rules out broad novelty claims.
   A complete priority determination for the finite-precision orbit and
   terminal constructor still requires deeper comparison with Beli §7,
   O'Meara/Riehm/Xu, and the complete bibliographies of the finite-chain
   papers. No arXiv or journal priority claim is made.
3. **Formalization:** the local-field structure, Beli applications, orbit
   coverage, arbitrary-rank Smith and terminal factor are not one kernel-checked
   theorem. Existing receipts remain at their exact smaller scopes.
4. **Canonical wording:** B5 alone decides whether to amend the CSP card to
   “finite commutative chain ring”. A5 recommends that exact clarification.
5. **Succinct complexity:** no model-independent polynomial bound exists
   without an input/output encoding contract. Complete-table and supplied
   effective-presentation results retain their separate bounds.

## References

1. A. Lempel, “Matrix Factorization over GF(2) and Trace-Orthogonal Bases of
   GF(2^n),” *SIAM J. Comput.* 4(2) (1975), 175--186,
   DOI: 10.1137/0204014.
2. G. Seroussi and A. Lempel, “Factorization of Symmetric Matrices and
   Trace-Orthogonal Bases in Finite Fields,” *SIAM J. Comput.* 9(4) (1980),
   758--767, DOI: 10.1137/0209059.
3. O. T. O'Meara, “The Integral Representations of Quadratic Forms over Local
   Fields,” *Amer. J. Math.* 80 (1958), 843--878.
4. C. N. Beli, “A New Approach to Classification of Integral Quadratic Forms
   over Dyadic Local Fields,” *Trans. Amer. Math. Soc.* 362 (2010), 1599--1617,
   DOI: 10.1090/S0002-9947-09-04802-8.
5. C. N. Beli, “Representations of Quadratic Lattices over Dyadic Local
   Fields,” arXiv:1905.04552v2 (2022), Theorem 2.1 and §7 reference therein.
6. X.-D. Hou, K. H. Leung, S. L. Ma, “On the Groups of Units of Finite
   Commutative Chain Rings,” *Finite Fields Appl.* 9(1) (2003), 20--38,
   DOI: 10.1016/S1071-5797(02)00003-5.
7. X. Hou, “Finite Commutative Chain Rings,” *Finite Fields Appl.* 7(3)
   (2001), 382--396, DOI: 10.1006/ffta.2000.0317.
8. J. An, J.-L. Kim, H. Liu, J. Luo, “Minimal Factorization of Symmetric
   Matrices over Finite Chain Rings,” arXiv:2612.11326v1 (7 Dec 2026),
   especially Lemma 2.4, Proposition 4.4 and Theorem 4.10.

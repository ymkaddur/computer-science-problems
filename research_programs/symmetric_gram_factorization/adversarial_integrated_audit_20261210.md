# Adversarial audit of the integrated CSP-0019 theorem

**Generation-5 A, 10 December 2026.** This note records a fresh adversarial
mathematical pass over the integrated four-width theorem and its construction.
It is a companion correction and scope certificate, not an independent review,
formal verification, priority determination or canonical status change.

## 1. Exact domain: what is proved and what is not

The source problem of An--Kim--Liu--Luo explicitly works throughout with
commutative unital rings. Its finite-chain quotient lemma and its factorization
theorems therefore apply to finite commutative chain rings. The public CSP card
uses the shorter phrase “finite chain ring”; it does not independently settle a
noncommutative interpretation. The theorem proved in this programme must
therefore be stated with “commutative” in its domain. This is a source-aligned
scope clarification, not a proof for noncommutative chain rings.

There is a concrete obstruction to silently retaining ordinary transpose in a
noncommutative extension. For a one-column matrix with entries `a,b`,

\[
CC^{\mathsf T}=\begin{pmatrix}a^2&ab\\ba&b^2\end{pmatrix}.
\]

If `ab != ba`, this matrix is not symmetric. A noncommutative generalization
needs an involution and a Hermitian Gram equation `CC*`, together with a
specified left/right chain-ring convention. No such theorem is claimed here.

For every finite commutative chain ring of characteristic `2^s`, `s>=2`, the
existential complete-DVR bridge is valid. The quotient DVR cannot have positive
characteristic: a nonzero quotient of a positive-characteristic DVR has prime
characteristic, whereas `R` has characteristic `2^s`. Its residue field is
finite, so its characteristic-zero fraction field is a finite extension of
`Q_2`. If `e=v_varpi(2)` and `L` is the quotient length, then

\[
(s-1)e<L\le se,\qquad s=\lceil L/e\rceil,\qquad 1\le e<L.
\]

The implication `e<L` is essential: it is exactly what excludes characteristic
two quotients and supplies the strict dyadic range required by the source
factorization theorem. `L=1` is not an omitted boundary case; it has
characteristic two and lies outside CSP-0019.

The existential bridge alone does not give an algorithm for every possible
encoding. The separate table-to-jet theorem does give an effective construction
from complete addition and multiplication tables. Its recognition proposition
checks the ring axioms, identifies the nonunits as the unique maximal ideal,
finds a generator `pi`, and verifies that every nonzero element in
`pi^i R \ pi^(i+1) R` generates `pi^i R`. The last property proves every ideal
is one of the displayed powers: choose in any nonzero ideal an element of
minimum valuation. This avoids an exponential enumeration of all subsets or
all ideals. Thus every promised table input is effectively certified in
polynomially many table operations.

## 2. Two-sided quotient transport

Let `S_L=O/(varpi^L)` and let `theta:S_L -> R` be the quotient isomorphism.
For each fixed `m`, applying `theta` entrywise gives inverse maps between the
factor sets

\[
\{C':A'=C'C'^{\mathsf T}\}\longleftrightarrow
\{C:A=CC^{\mathsf T}\}.
\]

This is exact because each matrix entry of the Gram equation is a finite sum of
products and `theta` preserves addition, multiplication and transpose of the
indexing array. The same argument in reverse uses `theta^{-1}`. In particular,
the diagonal predicate is preserved because

\[
a\in R^2+2R\iff
\theta^{-1}(a)\in S_L^2+2S_L,
\]

and the intrinsic count

\[
r(A)=\mu_R(\operatorname{im}A)
    =\dim_{R/\mathfrak m}
       (\operatorname{im}A/\mathfrak m\operatorname{im}A)
\]
is preserved by the induced module isomorphism. Hence the sets of feasible
widths, their minimum and the lower-bound parameter `r` agree exactly.

The second bridge, from a finite factor to a represented integral lift, is also
two-sided. After finite congruence, write the nonzero part as blocks
`varpi^t U_t`, with `t<L` and `U_t` symmetric unimodular of order one or two.
The prescribed precision of an integral block lift `V_t` is

\[
V_t\equiv U_t\pmod{\varpi^{L-t}}.
\]

If `A'=CC^T` over `S_L`, lift the entries of `C` and form its integral Gram
matrix. Each cross block is divisible by `varpi^L`. Eliminating a pivot
`P=varpi^t V_t` uses an integral inverse denominator at most `varpi^{-t}`;
the Schur correction has valuation at least

\[
2L-t\ge L+1.
\]

It is therefore zero modulo every required precision `varpi^(L-u)` for later
scales `u>=0`, and all later cross blocks remain divisible by `varpi^L`.
Induction produces a nonsingular compatible integral Gram matrix without
changing any prescribed residue. The lifted row vectors are independent over
the fraction field because their Gram determinant is nonzero, and hence give an
integral isometric embedding into `I_m`. No primitivity is assumed or needed.

Conversely, an integral embedding is represented by a row matrix `D` with
`DD^T=G`; reducing modulo `varpi^L`, reinserting zero rows and undoing the
finite congruence gives the original factor with exactly `m` columns. The
Schur estimate is stronger than needed for the later block residues, so the
truncation is consistent in both directions.

Finally, the intrinsic rank lower bound follows independently: if
`A=CC^T` with `m` columns, then `im(A) subseteq im(C)`, so
`mu(im A)<=mu(im C)<=m`. In the block form, each nonzero block
`varpi^t U_t` contributes exactly its block size to `mu(im A)`; thus this
intrinsic `r` is the same parameter as the external `r` in the range theorem.

## 3. Adversarial checks on the finite lift list and BONG compression

The lift list is not the set of all arbitrary lifts of a chosen block. It is
the set of symmetric unimodular residues extending the exact prescribed
precision `L-t`, modulo the stability precision `kappa=2e+1`. If
`L-t>=kappa`, the stability lemma gives one integral isometry class. If
`L-t<kappa`, the finite residue enumeration is exhaustive. There are at most
`kappa-1=2e` ambiguous scales. The example `[1]` modulo four with integral
lifts `[1]` and `[5]` is a necessary warning: an arbitrary lift is not a valid
replacement for the existential choice.

At a fixed ambiguous scale, the compression processes the original block
choices one at a time. Every retained state is an actual compatible choice,
not merely an abstract invariant tuple. The predecessor trace records how it
was formed. The signature contains the scale-zero norm exponent, the first
BONG defect invariant, the first norm's defect coset, determinant squareclass
and Hasse invariant; rank zero and rank one have their separate cases. The
signature lemma derives the alternating high/low valuation pattern after norm
transfers, obtains all Beli prefix-defect inequalities from the first coset
and adjacent-pair bounds, and invokes Beli's integral isometry theorem. Equal
signatures therefore imply integral isometry; conversely an integral isometry
preserves the listed data. Appending a later orthogonal block preserves the
equivalence. This is why one actual representative per signature is enough
even when the number of blocks at a scale is unbounded.

The norm-transfer graph operation is a genuine congruence: with donor Gram
`A`, recipient Gram `B`, and rectangular maps `T,S` satisfying
`AT+S^T B=0`, the graph rows are orthogonal. The identity

\[
\det(I-ST)=\det(B^{-1}(B+T^TAT))
\]

proves invertibility once the updated recipient is unimodular. At unequal
scales this follows from a positive power of `pi`; at equal scales the strict
norm gap forces the recipient's reduction to be alternating, so the inverse
alternating form has zero diagonal and the rank-one determinant update is
unchanged modulo `pi`. The donor's norm minimum is unchanged because its
correction has strictly larger valuation. This checks the step that converts
the intrinsic norm profile into a good BONG without assuming a nonunit pivot
is invertible.

The concatenated BONG has norms of valuations `mu(t)` for proper unary blocks
and `mu(t), 2t-mu(t)` for improper binary blocks. Monotonicity of both
`mu(t)` and `2t-mu(t)` gives the good condition at distance two. The binary
projection formula is the determinant identity, including the improper case;
the earlier G4 checked binary identities are supporting algebraic interfaces,
not a full local-field formalization.

## 4. Beli specialization and integral, not merely rational, representation

For a source BONG with norms `b_i`, valuations `S_i` and invariants `beta_i`,
the target `I_m` has unit norms and target invariants `alpha_i=e`. The latter
uses the capped defect of `-1`, since `v(1-1^2)=v(2)=e`. The decision procedure
first checks rational isometry using the local classification by dimension,
determinant squareclass and Hasse invariant. For the widths `m=r,...,r+3`,
the rational complement has dimension at most three, so its diagonal
squareclasses can be enumerated finitely. It then applies Beli's integral
representation theorem with the exact prefix conditions, including the
`i=r+1` endpoint and empty-product conventions. The fourth condition is
vacuous for the identity target because its antecedent reduces to
`0>S_(i-1)+2e>=2e`.

The rational test is only a preliminary necessary condition. Sufficiency is
the cited Beli integral theorem after the good-BONG and endpoint hypotheses
have been checked. The even unimodular rank-eight lattice example in the
decision manuscript remains a useful falsifier of any attempted replacement
by rational invariants alone.

## 5. Four widths, zero rank and minimality

For `r>0`, define `P_m(A)` as existence of a retained compatible lift passing
Beli's exact identity-target test for `I_m`; put `P_m=false` for `m<r`.
The two-sided factor/lift equivalence and Beli's theorem prove, for every fixed
width,

\[
A=CC^T\text{ with }m\text{ columns}\iff P_m(A).
\]

The predicates are monotone because an embedding into `I_m` remains an
embedding into `I_(m+1)` after appending a zero coordinate. The external
finite-chain theorem guarantees at least one success among `r,...,r+3` when
the diagonal condition holds. Thus the four mutually exclusive cases are
exactly the first true predicate in that order. The returned factor has that
width; any smaller factor would force an earlier predicate true, proving
minimality. If `r=0`, Nakayama gives `im A=0`, hence `A=0`, and the empty
factor is minimal. If the diagonal condition fails, the external existence
criterion says no factor exists.

## 6. Precision and local finite arithmetic

The precision audit is consistent with the operations used here. Smith
reconstruction pays the two denominator losses and requires
`K_rec=M+2 lambda_0`; terminal and invariant tables are formed from stable
representatives at their own precisions. The maximum of these independent
reserves is

\[
J_{req}=\max\{K_{rec},T(P),B\}\le3L+2e-2,
\]

so `J=3L+2e` is sufficient. The unit-square test needs `2e+1` digits. The
ternary Hilbert-symbol test uses primitive triples modulo `varpi^(2e+3)`;
varying a unit coordinate gives derivative valuation at most `e+1`, and the
error valuation `2e+3` is strictly greater than twice that value. Thus Hensel
lifting preserves primitivity. These are finite enumerations in `q,e`, not
unbounded local-field oracles.

## 7. Complexity and the only representation-model boundary

For complete operation tables, ring recognition, coefficient-ring recovery,
the fewer-than-`n^2` Eisenstein tuple search, jet formation and all local
invariant tables have the published coarse bound

\[
O(n^{13}\operatorname{poly}(\log n)),\qquad n=|R|.
\]

The complete constructor has the additional parameterized cost

\[
g(q,e)\operatorname{poly}(N,L,\log n,\text{output size}).
\]

This is not uniformly polynomial in the numerical values `q,e`; the direct
factor enumeration remains a separate, terminating fallback. For a supplied
compact effective DVR presentation, the structural constructor applies
directly. For a succinct ring description with no declared operation or
output model, there is no well-formed encoding-independent complexity claim.
The family `Z/2^L Z` encoded by binary `L` shows that emitting the full jet
table can be exponentially larger than the input even though the compact
Eisenstein description is small.

## 8. Source, contribution and residual ledger

External results, not claimed as new here:

1. An--Kim--Liu--Luo, arXiv:2612.11326v1: finite-chain DVR quotient lemma,
   diagonal-square feasibility criterion, and `r` through `r+3` bound.
2. Hou--Leung--Ma (2003), Section 1: Galois-ring/Eisenstein structure for
   finite commutative chain rings.
3. Beli (2010), Theorem 3.1: integral isometry classification; Beli
   arXiv:1905.04552v2 (2022), Theorem 2.1: integral representation criterion.
4. Local quadratic-space classification, Hilbert-symbol identities, strict
   Hensel lifting and standard complete-DVR facts.

Programme contributions composed here:

1. effective table recognition and recovery of a certified DVR jet;
2. intrinsic rank and exact two-way quotient transport;
3. finite compatible-lift formation, signature compression and good-BONG
   construction;
4. exact identity-target Beli specialization and four-width predicates;
5. orbit saturation, arbitrary-rank Smith recovery, bounded terminal
   extraction, precision accounting and factor pullback;
6. the integrated necessary-and-sufficient width characterization.

No additional mathematical implication was found missing in the written
complete-table or supplied-effective-DVR chain under these external theorems.
The remaining obligations are independent integrated review, priority,
end-to-end formalization of the external local-field interfaces and
constructors, and any separately specified succinct-encoding complexity
claim. The canonical card and registries remain exclusively B5's authority.

## References

1. J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric
   matrices over finite chain rings*, arXiv:2612.11326v1 (2026).
2. X.-D. Hou, K. H. Leung, S. L. Ma, *On the groups of units of finite
   commutative chain rings*, Finite Fields and Their Applications 9 (2003),
   20--38, DOI 10.1016/S1071-5797(02)00003-5.
3. C. N. Beli, *A new approach to classification of integral quadratic forms
   over dyadic local fields*, Trans. Amer. Math. Soc. 362 (2010), 1599--1617.
4. C. N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2 (2022).

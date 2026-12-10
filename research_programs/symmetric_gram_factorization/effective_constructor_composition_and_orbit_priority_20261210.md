# Effective constructor composition and orbit/terminal priority boundary

**Generation-5 A, 10 December 2026.** This appendix develops the constructive
interfaces needed to turn the decision theorem into an explicit factor. It
does not replace or rewrite the earlier manuscripts. It records the exact
finite data retained by each stage, the composed search cost, and the closest
historical results for orbit transport and terminal extraction.

## 1. Input contract and output certificate

Assume the already adjudicated domain: a finite commutative unital chain ring
`R` of characteristic `2^s`, `s>=2`, and a symmetric `A` satisfying
`A_ii in R^2+2R`. The constructor accepts either (a) a supplied effective
dyadic DVR presentation, with arithmetic modulo `pi^J`, or (b) complete
addition/multiplication tables, from which the table-to-jet theorem forms that
presentation. Put `q=|R/m|`, `e=v_pi(2)`, `L=length(R)` and
`J=3L+2e`.

The output is a matrix `C` over `R` and a finite certificate consisting of:

* the finite Jordan congruence and its inverse;
* the selected compatible block residues and their actual predecessor trace;
* the BONG norm valuations, squareclasses, defect and Hilbert lookups;
* the first accepted width and the exact Beli predicate transcript;
* each accepted index-`q` inclusion in saturation;
* the terminal bounded complement/factor witness and all basis changes;
* Smith matrices and quotient witnesses used for Gram recovery; and
* the final matrix `C`, checked by direct multiplication over `R`.

No step requires a canonical DVR lift. Any certified presentation and any
compatible representative selected by the finite search are admissible.

## 2. Finite-precision good-BONG adaptation

The local-field notion of a BONG is prior art. A5's construction uses only the
norm valuations and squareclasses needed by Beli's tests, and therefore does
not need to output a fraction-field basis with unbounded denominators.

For a Jordan block `pi^t V` of rank one or two, its norm exponent is the
minimum valuation among the diagonal coefficients and twice the off-diagonal
coefficient. If the off-diagonal term is the strict minimum, evaluating at
`(1,1)` attains it; otherwise a coordinate vector attains the minimum. Thus

\[
t\le n_t\le t+e.
\]

For the intrinsic filtration

\[
L^{(u)}=\{x\in L:B(x,L)\subseteq\pi^u\mathcal O\},
\]

orthogonality of the Jordan blocks gives

\[
\mu(u)=\min_j\{n_{t_j}+2\max(0,u-t_j)\}.
\]

Both `mu(u)` and `2u-mu(u)` are nondecreasing. If a block at scale `t` has
norm exponent strictly above `mu(t)`, choose a donor block attaining the
minimum and apply the graph transfer of the decision manuscript. With
`A=pi^s U`, `B=pi^t V`, donor norm generator `x` and recipient coordinate
`l`, put

\[
T=\pi^{\max(0,t-s)}xl^{\mathsf T},\qquad
S=-B^{-1}T^{\mathsf T}A.
\]

The cross Gram block vanishes. The recipient norm at `l` becomes the sum of
its old norm and the donor norm times the displayed scale, whose valuation is
strictly smaller than the old recipient norm. The donor correction has
strictly larger valuation than its minimum. The graph matrix is invertible:
its determinant is `det(I-ST)=det(B^{-1}(B+T^TAT))`, a unit. At unequal
scales this follows from a positive power of `pi`; at equal scales the strict
norm gap forces the recipient reduction to be alternating, so its inverse
has zero diagonal and the rank-one determinant update is unchanged modulo
`pi`. There is at most one successful norm-lowering transfer per original
block. Hence the number of transfers is `O(r)`.

After these transfers, proper blocks split into unary entries of valuation
`mu(t)`. Improper binary blocks give successive projected norms of valuations
`mu(t)` and `2t-mu(t)`. Monotonicity of the two sequences proves the good
condition `v(b_i)<=v(b_(i+2))`.

The finite-precision point is the following. To recover the unit squareclass
of a norm whose valuation relative to its block scale is at most `e`, it is
sufficient to know the normalized block entries modulo `pi^(kappa+e)`, where
`kappa=2e+1`. The norm and determinant are computed on actual integral
representatives of the compatible residue choices. The stability lemma
identifies representatives congruent modulo `pi^kappa` by an integral
isometry, so the resulting BONG invariants belong to a genuine lift class.
The original compatible representative remains stored; the norm-transfer
copy is only a way to calculate its isometry invariants. This avoids replacing
an input block by an unrelated truncation.

## 3. Effective retention of compatible representatives

At a nonambiguous scale `L-t>=kappa`, the unimodular stability lemma gives a
single integral isometry class. At an ambiguous scale there are at most
`q^(3kappa)` symmetric unary/binary residues extending the prescribed
precision `L-t`. Process the original blocks in a fixed order. A state stores
an actual block-choice sequence, its block matrices, its signature and a
predecessor pointer. After appending a candidate block, compute the signature
on a working copy and merge only if the Beli integral-isometry signature is
equal. The retained witness is always one of the original allowed choices.

If two states merge, the Beli classification theorem gives an integral
isometry between their unit lattices. Orthogonally appending the same later
block preserves that isometry. Induction over the processed blocks proves
that every complete compatible lift is represented by a retained state and
every retained state is an actual compatible lift. The number of states per
step is at most

\[
C_0=1+2(e+1)^2|S|^2,\qquad |S|\le2q^{2e+1},
\]

and the number of ambiguous scales is at most `2e`. Thus the full list has
at most `C_0^(2e)` complete candidates. Formation costs
`O(r C_0 q^(3kappa))` state transitions per ambiguous-scale pass, up to
polynomial factors for signature arithmetic. Actual representatives and
predecessor traces prevent a decision-only quotient from losing the witness
needed by the constructor.

## 4. Orbit coverage and effective saturation

Let `L` be an integral lattice represented by `I_m`. An index-`q` overlattice
has the form

\[
L_v=L+\mathcal O(v/\pi),
\]

where `v mod pi L` spans a residue line and satisfies

\[
B(v,L)\subseteq\pi\mathcal O,\qquad B(v,v)\in\pi^2\mathcal O.
\]

The two conditions are exactly what makes the enlarged module integral.
If `v` lies in the saturation of a nonprimitive embedding, it satisfies
these conditions. The quotient of saturation by `L` is finite torsion, so
its `pi`-socle is nonzero; choosing a nonzero socle class produces such an
index-`q` extension. Since the index is `q`, the Gram determinant valuation
drops by exactly two.

The orbit cover is effective in the sense required by the constructor, even
though the isometry taking an arbitrary line to its listed representative is
not computed. At distant scales, the graph shear

\[
(x,y)\mapsto(x,Sx+y)
\]

is induced by an explicit integral isometry congruent to the identity on the
residue space; it eliminates components at least `kappa=2e+1` scales above
the first nonzero component. Within a scale, equal normalized block residues
are identified by the stability isometry. For six identical blocks,

\[
R_6=I_6-\tfrac13J_6
\]

is integral and orthogonal. Since `1/3=1` in the residue field of
characteristic two, it sends five copies of pattern `v` and one copy of
background `w` to one `v` and five `w`. Repeating this legal operation
reduces every nonbackground multiplicity to `{1,2,3,4}`. The actual orbit
representative vector is retained in the finite list.

If an isometry `phi:L->L` maps the residue line of `v` to that of `w`, then
`phi(v)=a w+pi z` for a unit `a` and `z in L`. Consequently

\[
\phi(L+\mathcal O(v/\pi))=L+\mathcal O(w/\pi).
\]

This proves that integrality and representability by `I_m` are constant on
the listed orbits. The algorithm tests each explicit listed extension using
the exact Beli representation predicate. If one passes, it stores its
explicit inclusion; it does not need to construct `phi` for the unknown
socle line.

Whenever the current represented lattice has a nonprimitive embedding, the
socle argument and orbit coverage guarantee at least one passing listed
extension. Accept any passing one. The determinant valuation is a
nonnegative integer and drops by two, so there are at most

\[
\left\lfloor\frac{v(\det G_0)}2\right\rfloor
\le\left\lfloor\frac{r(L-1)}2\right\rfloor
\]

accepted steps. At each step the orbit list has at most `r F(q,e)` entries;
the total number of representation tests is therefore bounded by

\[
O(r^2 L F(q,e)).
\]

The factor `r` for the lowest nonzero scale is essential. When no listed
extension passes, every representation is primitive: otherwise the
saturation-socle argument would produce a passing candidate. This is a
constructive existence invariant; no ambient embedding has to be known while
the Beli predicate is tested.

## 5. Arbitrary-rank Smith and pullback

For a full-rank inclusion matrix `H` over the DVR jet, assume every Smith
exponent is at most `lambda<J`. Repeatedly choose a minimum-valuation entry,
move it to the pivot, divide its unit part, and use exact quotient witnesses
to clear its row and column. Since every residual entry has valuation at
least the pivot valuation, the next pivot valuation cannot decrease. Each
round reduces the matrix dimension by one. The accumulated row/column
operations and their inverses certify

\[
H=U\operatorname{diag}(\pi^{h_1},\ldots,\pi^{h_n})V
\pmod{\pi^J},\qquad
0\le h_1\le\cdots\le h_n\le\lambda.
\]

This takes polynomially many operations in the matrix dimension and `J`.
If `G_0=HGH^{\mathsf T}` and `G_0,H` are known modulo
`pi^(W+2lambda_0)`, conjugating by `U^-1` and dividing entry `(i,j)` by
`pi^(h_i+h_j)` recovers `VGV^T` modulo `pi^W`; the total loss is at most
`2lambda_0`. The approximation error in `H` contributes at least `W`
additional valuation after the denominator bound, so it does not affect the
recovered Gram at precision `W`.

The terminal factor is multiplied by the accumulated inclusion. Then the
zero rows are restored and the original finite congruence is inverted. If
`P A P^T=A_0` and the selected factor satisfies `A_0=D D^T`, the final
factor is `P^{-1}D` (with the row convention of the original congruence),
and direct multiplication verifies the original equation. All basis changes
must be retained with their inverses; no cancellation or coordinate
identification is implicit.

## 6. Bounded terminal extraction and explicit search cost

At primitive rank `r` in `I_(r+delta)`, `delta<=3`, the positive-scale
Jordan part has rank `d<=delta`. Splitting the unimodular part leaves a
unimodular complement of rank

\[
p=\delta+d\le2\delta\le6.
\]

Enumerating the symmetric complement matrix and its primitive embedding
matrix modulo `pi^kappa` is therefore a finite search whose exponent depends
only on `q,e`, not on `r` or the original matrix size. The actual primitive
embedding supplies a successful pair. Primitive Gram correction lifts it
without losing row rank modulo `pi`.

The remaining unimodular isometry problem is reduced to a diagonal residual
of dimension at most `3q^kappa`. Each four equal unit entries are replaced
using the quaternion four-square matrix; the residual is isometric to the
identity by rational Witt cancellation and Beli's integral classification,
because its entries are norms in the identity lattice and hence squares
modulo `2O`. To turn this existence statement into an actual matrix, enumerate
all residue matrices of the bounded residual dimension modulo `pi^kappa`,
test `XX^T=D`, and lift the first solution by primitive correction. The search
may be enormous, of order at most

\[
q^{\,\kappa d_*^2},\qquad d_*\le3q^\kappa,
\]

but it belongs entirely to a computable function of `q,e`. This explicit
bound is important: the terminal step is effective and parameter-bounded,
not asserted to be practical or uniformly polynomial in the numerical local
parameters.

## 7. Global precision and total cost

Write `kappa=2e+1`, `P=max(L,kappa)`, and let `lambda_0<=L-1` be the largest
elementary-divisor exponent of the initial nonsingular lift. The Smith-only
reconstruction requires

\[
M=\max(P,\lambda_0+\kappa),\qquad
K_{rec}=M+2\lambda_0.
\]

The independent terminal and invariant reserves are

\[
T(P)=\begin{cases}\kappa&P=\kappa,\\P+\kappa&P>\kappa,\end{cases}
\qquad B=\max(\kappa+e,2e+3).
\]

Thus

\[
J_{req}=\max(K_{rec},T(P),B)\le3L+2e-2,
\]

and `J=3L+2e` suffices. The Smith loss is paid only by Gram reconstruction;
the terminal and invariant data are computed from stable representatives
after that reconstruction and therefore enter the outer maximum.

For a supplied effective DVR, the total bit complexity is

\[
g(q,e)\operatorname{poly}(N,L,H,\text{output size}),
\]

where `g` includes the explicit terminal search above, the BONG-state
transitions, local squareclass/Hilbert tables and the `O(r^2 L F(q,e))`
saturation representation tests. For complete operation tables, add the
formation term `O(n^13 poly(log n))`. This is a valid fixed-parameter
algorithm; no claim of a small practical constant or uniform polynomial in
binary `q,e` is made. The direct factor enumeration remains a separate
unconditional finite fallback.

## 8. Priority comparison for orbit and terminal mechanisms

The local representation and classification inputs are established prior
art. Beli's 2019/2022 paper states that O'Meara solved representation over
2-adic (unramified) fields, Riehm solved the case where the larger lattice is
modular, and Beli solves the general dyadic representation problem by
Theorem 2.1. Beli explicitly says a simple good-BONG algorithm is in his
earlier work, §7. His 2010 paper translates O'Meara's integral classification
into good-BONG language. None of these facts is claimed as new.

The orbit-transfer argument also has close classical context. Trojan (1966)
studies integral extension of isometries over local fields and extends the
line case to fields where `2` is a prime element. Thus the abstract fact that
integral isometries can transport vectors is not new. The six-copy reflection is an explicit integral
orthogonal identity, and finite-index overlattice enumeration is classical
in neighboring lattice algorithms (including p-neighbor methods). The
candidate contribution here is the particular residue-line orbit cover for
the bounded dyadic scale band, its six-copy multiplicity compression, and
its use to make Beli-decidable saturation terminate with an explicit
inclusion trace. Priority for that exact combination is not established.

For the terminal stage, four-square quaternion identities and local
classification/Witt cancellation are classical. The potentially new
constructive layer is the bounded-codimension reduction (`p<=6`), the
parameter-only residual bound (`d_*<=3q^kappa`), and the finite-precision
search/lift procedure that turns Beli's isometry existence into an actual
matrix while retaining all basis changes. No claim is made that the
quaternion identity, Witt cancellation or Beli classification is new.

Zilong He's 2025 paper on n-ADC integral quadratic lattices uses Beli's
representation theorem as a principal tool and restates its good-BONG
conditions. It is relevant evidence that Beli's machinery remains standard
in current representation theory, but it does not supply the specific
finite-jet orbit/saturation constructor claimed here.

## 9. Exact residual boundary

The supplied-DVR and complete-table algorithms are effective at written
proof level under the cited local classification, representation and
finite-chain range theorems. The remaining substantive limitations are:

1. the full composition is not one kernel-checked Lean theorem;
2. independent non-author review of the exact current G5 head is outstanding;
3. priority of the exact orbit/saturation/terminal package is not cleared by
   the source comparison above;
4. the fixed-parameter factor `g(q,e)` can be extremely large; and
5. no complexity theorem is claimed for arbitrary succinct ring encodings
   without a declared access and output model.

These are real maturity/complexity boundaries, not missing steps that may be
silently treated as completed. B5 alone decides canonical wording and status.

## References

1. C. N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2 (2022), Introduction and Theorem 2.1; the
   Introduction points to [B2, §7] for the good-BONG algorithm.
2. C. N. Beli, *Representations of integral quadratic forms over dyadic local
   fields*, Electron. Res. Announc. Amer. Math. Soc. 12 (2006), 100--112.
3. C. N. Beli, *A new approach to classification of integral quadratic forms
   over dyadic local fields*, Trans. Amer. Math. Soc. 362 (2010), 1599--1617,
   DOI 10.1090/S0002-9947-09-04802-8.
4. O. T. O'Meara, *The Integral Representations of Quadratic Forms over
   Local Fields*, Amer. J. Math. 80 (1958), 843--878.
5. C. R. Riehm, *On the Integral Representations of Quadratic Forms Over
   Local Fields*, Amer. J. Math. 86 (1964), 25--62, DOI 10.2307/2373034.
6. A. Trojan, *The Integral Extension of Isometries of Quadratic Forms over
   Local Fields*, Canad. J. Math. 18 (1966), 920--942,
   DOI 10.4153/CJM-1966-092-x.
7. Z. He, *On n-ADC integral quadratic lattices over algebraic number fields*,
   Doc. Math. 30 (2025), 981--1022, DOI 10.4171/DM/1003.
8. J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric
   matrices over finite chain rings*, arXiv:2612.11326v1 (2026).

# Self-contained effective minimum-factor theorem and formalization boundary

**Generation-5 A, 10 December 2026.** This document states the strongest
integrated CSP-0019 theorem supported by the current proof chain. It separates
the abstract mathematical domain, the effective input models, the cited
external theorems, the constructive adapters proved in this programme, and the
remaining formal/review/priority obligations. It is an author-side synthesis
and proof, not an independent review or canonical status decision.

The companion [explicit orbit, Smith and terminal closure](explicit_orbit_smith_terminal_closure_20261210.md)
expands the remaining constructor interfaces into finite algorithms, including
the global orbit-list enumeration, the minimum-pivot Smith recursion and the
terminal residue-pair search with split Gram lifting.

The [finite Beli transcript completion](finite_beli_transcript_and_certificate_completion_20261210.md)
constructs the source invariants, rational complements and all evaluator inputs
from the finite local tables, eliminating the last preformed decision fields.

The [final effective minimum-factor closure](final_effective_minimum_factor_closure_20261210.md)
forms the finite quadratic tables themselves and removes the remaining
preaccepted-lift assumption from the minimality argument.

## 1. Exact domain and excluded variants

Let `R` be a finite **commutative unital chain ring**. Thus `R` is a finite
commutative local ring with identity, its maximal ideal is principal,

\[
\mathfrak m=(\pi),
\]

and its ideals form the strict chain

\[
R\supsetneq\mathfrak m\supsetneq\cdots
\supsetneq\mathfrak m^{L}=0.
\]

Assume

\[
\operatorname{char}R=2^{s},\qquad s\ge2,
\]

and put `k=R/m`, `|k|=q=2^f`. Let

\[
A=A^{\mathsf T}\in M_N(R),\qquad N\ge1.
\]

Define

\[
\nu_R(A)=\min\{m\ge0:\exists C\in R^{N\times m},
                         A=CC^{\mathsf T}\},
\]

with `nu_R(A)=infinity` if there is no factor and with the empty factor
allowed when `A=0`.

This is the exact domain covered below. The following variants are distinct.

1. **Characteristic two.** When `char R=2`, the mixed-characteristic DVR
   inequalities used here fail (`L<=e`), and the source paper supplies a
   separate exact theorem. It is not a boundary case of the present proof.
2. **Odd characteristic.** The source paper supplies a different exact
   formula. The dyadic BONG and `2`-adic precision analysis below is not used.
3. **Noncommutative chain rings.** Ordinary `CC^T` need not be symmetric:
   for a column `(a,b)^T`, the off-diagonal entries are `ab` and `ba`. A
   lawful extension requires an involution, a Hermitian equation `CC*`, and
   left/right chain hypotheses.
4. **Finite principal ideal rings with several local factors.** They are not
   chain rings. After an explicit Chinese-remainder decomposition they may be
   treated componentwise, but this is an additional theorem and input model.
5. **Unspecified succinct encodings.** The abstract problem has no running-time
   contract. A polynomial claim requires a declared representation, arithmetic
   access, promise verifier and output format.

## 2. Intrinsic rank and external finite-chain inputs

Define

\[
r(A)=\mu_R(\operatorname{im}A)
    =\dim_k\frac{\operatorname{im}A}
                    {\mathfrak m\operatorname{im}A}.
\tag{2.1}
\]

If finite symmetric elimination gives

\[
PAP^{\mathsf T}=
\left(\bigperp_j\pi^{t_j}U_j\right)\perp0,
\qquad 0\le t_j<L,
\tag{2.2}
\]

where each `U_j` is symmetric unimodular of order one or two, then `r(A)` is
the total order of the nonzero blocks. Indeed, the image of
`pi^t U_j` is a direct sum of that many copies of the nonzero ideal
`(pi^t)`, and each contributes one generator modulo `m`.

The following two facts are external inputs from An--Kim--Liu--Luo.

* **Feasibility:**

  \[
  \nu_R(A)<\infty
  \quad\Longleftrightarrow\quad
  A_{ii}\in R^2+2R\quad(1\le i\le N).
  \tag{2.3}
  \]

* **Four-width range:** if `A!=0` and (2.3) holds, then

  \[
  r(A)\le\nu_R(A)\le r(A)+3.
  \tag{2.4}
  \]

The lower bound also has the intrinsic proof needed by the constructor. If
`A=CC^T` with `m` columns, then

\[
\operatorname{im}A\subseteq\operatorname{im}C,
\]

so `mu_R(im A)<=mu_R(im C)<=m`.

## 3. Universal DVR quotient and what it does not imply

The complete-DVR quotient theorem for commutative Artinian local rings with
principal maximal ideal gives a complete DVR `D`, a uniformizer `varpi`, and
an isomorphism

\[
\theta_L:D/(\varpi^L)\xrightarrow{\sim}R,
\qquad \theta_L(\varpi)=\pi.
\tag{3.1}
\]

The DVR cannot have positive characteristic. A positive-characteristic DVR
has prime characteristic `p`, and every nonzero quotient has characteristic
`p`, contrary to `char R=2^s` with `s>=2`. Its residue field is the finite
field `k` of characteristic two. Hence its fraction field is a finite extension
`K/Q_2` and `D=O_K`.

Write

\[
2=u\varpi^e,
\qquad u\in\mathcal O_K^\times.
\]

The quotient has characteristic `2^s` precisely when

\[
(s-1)e<L\le se.
\tag{3.2}
\]

Consequently

\[
s=\left\lceil\frac Le\right\rceil,
\qquad 1\le e<L.
\tag{3.3}
\]

Equation (3.1) proves that a supplied-DVR theorem covers the whole abstract
commutative domain. It does **not** make the presentation algorithmically free.
That distinction is addressed in Section 13.

## 4. Exact two-way transport through the quotient

Put `S_L=O_K/(varpi^L)` and apply `theta_L` entrywise. For
`A'=theta_L^{-1}(A)` and every fixed width `m`, entrywise transport gives
mutually inverse bijections

\[
\{C'\in S_L^{N\times m}:A'=C'C'^{\mathsf T}\}
\longleftrightarrow
\{C\in R^{N\times m}:A=CC^{\mathsf T}\}.
\tag{4.1}
\]

The reason is exact: each Gram entry is a finite sum of products, and a ring
isomorphism preserves all of them. The same isomorphism maps `2S_L` to `2R`,
so it preserves the diagonal-square condition. It also identifies the image
modules and their residue-generator quotients. Thus

\[
\nu_{S_L}(A')=\nu_R(A),
\qquad r(A')=r(A).
\tag{4.2}
\]

No coefficient cancellation or division by two occurs in the finite ring.

## 5. Compatible integral lifts and fixed-width equivalence

Apply (2.2) over `S_L` and discard the zero block. For each nonzero block
`varpi^t U`, choose a symmetric unimodular integral matrix `V` satisfying

\[
V\equiv U\pmod{\varpi^{L-t}}.
\tag{5.1}
\]

A **compatible lift** is the nonsingular integral lattice with Gram matrix

\[
G=\bigperp_j\varpi^{t_j}V_j.
\tag{5.2}
\]

Let `I_m` denote the standard dot-product lattice of rank `m` over `O_K`.

### Theorem 5.1 — factor/lift equivalence

For every `m`, the nonzero part of `A'` has an `m`-column factor over `S_L`
if and only if at least one compatible lift (5.2) embeds integrally and
isometrically into `I_m`.

#### Proof

Suppose `A'=CC^T`. Lift the entries of `C` to an integral row matrix `D`
after applying the finite congruence in (2.2). Its Gram matrix has the required
diagonal blocks modulo `varpi^L`; each cross block is divisible by
`varpi^L`. Process the blocks in order. A pivot of scale `t<L` is
`varpi^t` times a unimodular matrix, so its inverse has denominator at most
`varpi^t`. Eliminating a cross block changes a later block by a Schur term of
valuation at least

\[
2L-t\ge L+1.
\tag{5.3}
\]

Therefore every residue condition (5.1) survives. The resulting Gram matrix
is a compatible nonsingular `G`. Its rows are independent over `K`, since
`det G!=0`, and give an integral embedding into `I_m`.

Conversely, an integral embedding has a row matrix `D` with `DD^T=G`.
Reducing modulo `varpi^L`, reinserting zero rows and undoing the finite
congruence produces a factor of `A'` with the same width. ∎

The existential quantifier over compatible lifts is essential. For example,
the unary residue `[1]` modulo four has lifts `[1]` and `[5]`; the first is a
square over `Q_2`, while the second is not.

## 6. Finite lift classes, good BONG data and representation predicate

Put

\[
\kappa=2e+1.
\tag{6.1}
\]

Two symmetric unimodular matrices congruent modulo `varpi^kappa` are
integrally congruent. The iterative correction starts with

\[
P=I+\frac12(C'-C)C^{-1};
\]

if the error has valuation `k>=kappa`, the new quadratic error has valuation
at least `2k-2e>=k+1`. Completeness gives the isometry, and the finite version
stops at the requested precision.

Thus a scale with `L-t>=kappa` has one possible integral isometry class. At
each of the at most `2e` ambiguous scales, enumerate the symmetric unimodular
rank-one/rank-two residues modulo `varpi^kappa` extending (5.1).

For each resulting unit lattice, form the BONG data needed by Beli. This is a
finite-precision adaptation of established BONG theory, not a claim that BONGs
or their general algorithm are new. For a block of scale `t`, let `n_t` be its
norm exponent. Then

\[
t\le n_t\le t+e.
\]

For the intrinsic filtration, define

\[
\mu(u)=\min_j\{n_{t_j}+2\max(0,u-t_j)\}.
\tag{6.2}
\]

The functions `mu(u)` and `2u-mu(u)` are nondecreasing. Explicit graph
transfers lower each recipient block to its intrinsic value without changing
the donor minimum. Proper blocks split into unary entries; improper binary
blocks contribute projected valuations

\[
\mu(t),\qquad 2t-\mu(t).
\tag{6.3}
\]

The two monotone sequences prove the distance-two good-BONG inequalities.
Normalized block data modulo `varpi^(kappa+e)` determine all required norm
squareclasses and determinants. Actual compatible block choices remain stored;
the transferred copy is used only to compute isometry invariants.

At one ambiguous scale, process the original block choices sequentially. A
state stores an actual representative, its block-choice predecessor and the
complete signature

\[
(u,\alpha,[\varpi^{-u}b_1]D_\alpha,
 [\det],\operatorname{Hasse}).
\tag{6.4}
\]

Beli's integral classification theorem makes this signature complete in the
stated unimodular situation. Merging one actual representative per signature
therefore loses neither an isometry class nor the witness provenance. The
number of states is bounded by

\[
C_0=1+2(e+1)^2|S|^2,
\qquad |S|\le2q^\kappa,
\tag{6.5}
\]

and the complete compatible-lift list has at most `C_0^(2e)` entries.

For a retained lift `G` of rank `r`, let `B_m(G)` be the exact specialization
of Beli's representation theorem to the target `I_m`: rational embedding,
conditions (i), (ii), the equivalent condition (iii'), all endpoint omissions,
and the `i=r+1` prefix test. The target BONG valuations are zero and its
invariants are `e`. Condition (iv) is vacuous because its antecedent would
contain

\[
0>S_{i-1}+2e\ge2e.
\]

Define

\[
P_m(A)=\exists G\text{ in the retained compatible list}:B_m(G).
\tag{6.6}
\]

Beli's theorem and Theorem 5.1 give, for every fixed width,

\[
A=CC^T\text{ with }m\text{ columns}
\quad\Longleftrightarrow\quad P_m(A).
\tag{6.7}
\]

## 7. Exact four-width theorem

### Theorem 7.1 — abstract mathematical result

For the domain in Section 1:

1. `nu_R(A)<infinity` if and only if the diagonal condition (2.3) holds.
2. If `r(A)=0`, then `A=0` and `nu_R(A)=0`.
3. If `r=r(A)>0` and (2.3) holds, then for `j in {0,1,2,3}`,

   \[
   \nu_R(A)=r+j
   \quad\Longleftrightarrow\quad
   P_{r+j}(A)\text{ and }\neg P_{r+i}(A)\text{ for }0\le i<j.
   \tag{7.1}
   \]

#### Proof

Equation (6.7) gives exact fixed-width feasibility. Appending a zero column
proves monotonicity. The external range theorem guarantees success by `r+3`,
and the intrinsic lower bound forbids widths below `r`. The first true
predicate is therefore the exact minimum. If `r=0`, Nakayama gives
`im A=0`, hence `A=0`. ∎

## 8. Orbit-complete saturation with explicit inclusions

Fix the first accepted compatible lift `L_0` at its minimum width `m`. An
integral index-`q` overlattice has the form

\[
L_v=L+\mathcal O(v/\varpi),
\]

where the residue line of `v` satisfies

\[
B(v,L)\subseteq\varpi\mathcal O,
\qquad B(v,v)\in\varpi^2\mathcal O.
\tag{8.1}
\]

Distant-scale graph isometries eliminate components at least `kappa` scales
above the lowest nonzero component. Same-scale blocks with equal normalized
residue are identified by an isometry inducing the identity modulo `varpi`.
On six identical blocks,

\[
R_6=I_6-\frac13J_6
\]

is integral and orthogonal, and its residue action exchanges multiplicities
`(5,1)` and `(1,5)`. Repetition leaves at most four copies of every
nonbackground pattern. This gives a finite list of actual residue vectors of
size at most `r F(q,e)`.

If an isometry sends the residue line of `v` to that of `w`, then

\[
\phi(v)=a w+\varpi z
\]

for a unit `a` and `z in L`, and therefore

\[
\phi(L+\mathcal O(v/\varpi))
=L+\mathcal O(w/\varpi).
\tag{8.2}
\]

Thus integrality and representation by `I_m` are constant on the listed
orbits.

If a representation is nonprimitive, its saturation quotient has nonzero
`varpi`-socle. A socle line yields a represented integral index-`q`
overlattice. Hence at least one listed extension passes the exact Beli test.
Accept any passing extension and record its explicit inclusion. Each accepted
step lowers determinant valuation by two. The process terminates, and absence
of a passing listed extension means every representation is primitive.

## 9. Discriminant exponent bound for all inclusion traces

Let the elementary-divisor exponents of the initial nonsingular Gram matrix be

\[
0\le\lambda_1\le\cdots\le\lambda_r=\lambda_0<L.
\]

Every integral overlattice produced by saturation satisfies

\[
L_0\subseteq L\subseteq L_0^\#.
\tag{9.1}
\]

The discriminant module `L_0^#/L_0` is isomorphic to the cokernel of the Gram
map and has exponent `varpi^lambda_0`. The quotient `L/L_0` is a submodule of
this discriminant module. Let `H` be the integral coordinate matrix expressing
a basis of `L_0` in a basis of the over-lattice `L`; equivalently,
`L_0=H L` in row-basis notation. If `H` has Smith exponents `h_i`, then

\[
L/L_0\cong\bigoplus_i\mathcal O/(\varpi^{h_i}),
\]

so

\[
h_i\le\lambda_0\qquad\text{for every }i.
\tag{9.2}
\]

This proves that the inverse-denominator bound is independent of the number of
saturation steps. It also gives

\[
v(\det G_0)=\sum_i\lambda_i\le r(L-1),
\]

and hence at most `floor(r(L-1)/2)` accepted extensions.

## 10. Certified arbitrary-rank Smith recovery

Given a full-rank inclusion matrix modulo `varpi^J`, choose a residual entry of
least truncated valuation, move it to the leading position, invert its unit
part, divide all row and column entries by its uniformizer power using explicit
quotient witnesses, and clear by elementary transvections. The residual block
remains divisible by the pivot, so pivot valuations cannot decrease. Recursion
produces

\[
H=U\operatorname{diag}(\varpi^{h_1},\ldots,\varpi^{h_r})V
\pmod{\varpi^J}
\tag{10.1}
\]

with invertible `U,V` and ordered exponents satisfying (9.2).

If

\[
G_0=HGH^T,
\]

then after the unit changes the `(i,j)` entry is
`varpi^(h_i+h_j)(VGV^T)_{ij}`. Storage modulo
`varpi^(W+2lambda_0)` therefore recovers `G` modulo `varpi^W`. All row and
column operations, inverses and exact divisions form a finite certificate.

## 11. Primitive terminal extraction without a hidden oracle

Let a terminal represented lattice `L` have rank `r` in `I_m`, where

\[
\delta=m-r\le3.
\]

Every representation is primitive. Its residue row space has dimension `r` in
the nondegenerate `m`-dimensional standard bilinear space. The radical has
dimension at most `delta`. Therefore a Jordan splitting has

\[
L=U\perp S,
\]

where `U` is unimodular and the positive-scale part has rank

\[
d\le\delta.
\tag{11.1}
\]

Splitting `U` from the ambient identity lattice leaves a unimodular complement
`T` of rank

\[
p=\delta+d\le2\delta\le6,
\tag{11.2}
\]

and `S` embeds primitively into `T`.

The constructor does not assume that `T` or the embedding is supplied. It
enumerates, modulo `varpi^kappa`:

1. every symmetric unimodular `p`-by-`p` candidate `T_0`;
2. every primitive `d`-by-`p` matrix `X_0` satisfying

   \[
   X_0T_0X_0^T\equiv S\pmod{\varpi^\kappa};
   \tag{11.3}
   \]

3. only candidates for which `U perp T_0` passes Beli's exact isometry test
   against `I_m`.

The actual primitive complement supplies a successful residue pair. An
arbitrary integral lift of the accepted `T_0` remains in the complement's
integral isometry class by unimodular stability. An arbitrary entrywise lift of
`X_0`, however, need not already be an exact embedding; only its primitive
residue and its Gram congruence are guaranteed. A unit minor of `T X^T`
supplies a split correction, and the transpose-paired Gram iteration lifts
(11.3) to an exact primitive embedding `S -> T`. Thus the search is
constructive without asserting the false stronger statement that every lift of
`X_0` already represents the same embedding class.

It remains to construct an isometry `U perp T -> I_m`. Use a unit donor to
split alternating unimodular planes into unit lines. Group equal unit residues
modulo `varpi^kappa`. A unit represented by the identity lattice is a square
modulo `2O`; the external rank-one four-square bound over
`O/(varpi^kappa)` and finite enumeration produce four squares. Quaternion
four-square matrices replace groups of four equal unit lines by `I_4`. A
diagonal residual of dimension at most

\[
d_*\le3q^\kappa
\tag{11.4}
\]

remains. Rational Witt cancellation and Beli's integral classification prove
that it is isometric to `I_{d_*}`. Enumerating all residue isometry matrices at
precision `kappa` and lifting the first one constructs the isometry. The search
has a crude bound

\[
q^{\kappa d_*^2},
\tag{11.5}
\]

which depends only on `q,e`. All transformations are stored and inverted.

Compose the primitive `S -> T` factor with the constructed isometry
`U perp T -> I_m`, pull it back through every recorded saturation inclusion,
restore the zero rows and undo the original finite congruence. The result is an
explicit width-`m` factor of `A`.

## 12. Uniform precision theorem

Let `lambda_0<=L-1` be as in Section 9 and put

\[
P=\max\{L,\kappa\},
\qquad M=\max\{P,\lambda_0+\kappa\},
\]

\[
K_{\rm rec}=M+2\lambda_0,
\]

\[
T(P)=
\begin{cases}
\kappa,&P=\kappa,\\
P+\kappa,&P>\kappa,
\end{cases}
\qquad
B=\max\{\kappa+e,2e+3\}.
\]

The required ambient jet is

\[
J_{\rm req}=\max\{K_{\rm rec},T(P),B\}.
\tag{12.1}
\]

The Smith term pays the two denominator losses. Terminal and invariant digits
are formed on stable representatives after recovery and therefore enter an
outer maximum, not another denominator sum. Since `lambda_0<=L-1` and
`e<L`,

\[
J_{\rm req}\le3L+2e-2.
\tag{12.2}
\]

Hence arithmetic modulo

\[
\varpi^{3L+2e}
\tag{12.3}
\]

is sufficient for the entire algorithm.

## 13. Effective input models and total complexity

### 13.1 Supplied effective DVR presentation

Let the supplied presentation consist of the unramified polynomial `F`, the
Eisenstein polynomial `E`, the uniformizer and the requested precision. The
[concrete backend completion](concrete_dvr_backend_beli_graph_completion_20261210.md)
constructs arithmetic rather than assuming it. For

\[
h=\lceil j/e\rceil,
\]

form the free algebra

\[
A_h=(\mathbb Z/2^h\mathbb Z)[X,Y]/(F,E)
\]

and the matrix `M_j` of multiplication by `Y^j`. Then

\[
\mathcal O/(\varpi^j)\cong\operatorname{coker}M_j.
\]

Smith coordinates of `M_j` give canonical labels, multiplication, equality,
valuation, unit inversion and exact promised division. The earlier claim that
successive reduction by `F,E,Y^j` alone supplied a canonical normal form was
incomplete when `j` is not divisible by `e`; the cokernel construction is the
correct compact backend.

The resulting primitive operations have cost

\[
h(q,e)(H+j)^c
\]

for an absolute exponent `c`, after absorbing the fixed-size polynomial and
Smith arithmetic into `h(q,e)`. Then the complete decision-and-constructor
algorithm has cost

\[
g(q,e)\operatorname{poly}
(N,L,H,\text{output size}).
\tag{13.1}
\]

The parameter function includes:

* the `C_0^(2e)` compatible-lift states;
* finite squareclass, defect and Hilbert tables;
* at most `O(r^2 L F(q,e))` saturation representation tests; and
* the terminal search (11.5).

The statement is fixed-parameter in the numerical values `q,e`; it is not a
uniform polynomial bound in their binary encodings.

### 13.2 Complete operation tables

If the `n=|R|` labelled elements and complete addition and multiplication
tables are supplied, the table-to-jet theorem:

1. verifies the commutative chain-ring promise without enumerating all ideals;
2. constructs the coefficient Galois ring and an Eisenstein relation;
3. constructs the multiplication matrices, Smith-cokernel backend,
   `O/(varpi^(3L+2e))` and `theta_L`; and
4. forms every local invariant table.

The coarse formation cost is

\[
O(n^{13}\operatorname{poly}(\log n)).
\tag{13.2}
\]

Adding (13.1) gives a complete effective algorithm from the original table
input. A direct enumeration of finite factors remains an independent
terminating fallback.

### 13.3 Succinct encodings

No encoding-independent polynomial theorem follows. For example,
`Z/2^L Z` may be described by binary `L`, while the expanded operation table
of the required jet is exponential in that description. A succinct theorem
must return a compact presentation and arithmetic procedures, and must charge
their formation in the declared input model.

## 14. Main effective theorem

### Theorem 14.1 — supplied-DVR constructor

Assume the external finite-chain feasibility/range theorem, Beli's dyadic
classification and representation theorems, rational local classification,
Witt cancellation and strict Hensel lifting. Given a supplied effective DVR
presentation of a ring in Section 1 and arithmetic through (12.3), the
algorithm of Sections 5--11:

1. decides whether a factor exists;
2. determines exactly which width in `r,r+1,r+2,r+3` is minimal; and
3. returns a factor of that minimum width with a directly checkable trace.

It terminates and satisfies (13.1).

### Theorem 14.2 — complete-table constructor

Under the same external mathematical inputs, complete operation tables of `R`
and the entries of `A` determine the same minimum-width factor without a DVR,
valuation, squareclass or Hilbert-symbol oracle. The algorithm terminates with
cost (13.2) plus (13.1).

### Corollary 14.3 — abstract mathematical domain

For every finite commutative unital chain ring of characteristic `2^s`,
`s>=2`, the value `nu_R(A)` is determined by Theorem 7.1 and a minimum-width
factor exists whenever (2.3) holds. The proof does not require that a DVR
presentation be part of the abstract input. Effectivity and complexity do
require one of the explicit input models in Section 13.

## 15. Formalization boundary

The existing checked lightweight Lean modules verify:

* exact Gram correction and finite precision schedules;
* strict finite saturation and witness pullback;
* abstract minimum-width transfer;
* defect-coset equivalence;
* six-copy arithmetic and multiplicity reduction;
* conditional one-generator extension transport;
* diagonal Smith Gram recovery; and
* the elementary precision inequalities.

The following domain-specific declarations remain to be kernel-formalized and
joined; they are no longer additional mathematical oracles in the written
constructor:

1. the polynomial/Smith instantiation of the finite chain-ring and truncated-
   DVR cokernel backend;
2. finite symmetric Jordan formation with inverse congruence trace;
3. Theorem 5.1 with the exact Schur precision;
4. the finite graph-transfer good-BONG construction, including the block inverse
   certificate;
5. a formal import or full formal proof of Beli's classification and
   representation theorems; the local quadratic tables, finite
   identity-target evaluator, source `beta`, bracket, rational complements and
   endpoint simplifications are now constructed separately;
6. construction and completeness of the residue-line orbit list;
7. the discriminant exponent bound (9.2);
8. arbitrary-rank Smith formation, not only diagonal recovery;
9. the terminal finite search of Section 11; and
10. one kernel-checked composition theorem connecting the concrete structures
    to the checked saturation/minimum interfaces.

The inherited shared compute lease is currently owned by another researcher,
so no Lean compilation was attempted. The candidates now give the cokernel
backend certificate, element algorithms, finite quadratic-table searches,
concrete graph identities, finite Beli evaluator/transcript, minimum-width
transfer and final composition without importing a p-adic implementation. They
are source-level formalization only and are not counted as checked.

## 16. Attribution and originality boundary

Established external results include finite-field factorization, the
finite-chain feasibility/range theorem, the universal DVR quotient, the
Galois/Eisenstein structure theorem, BONGs and their general formation,
Beli's classification and representation theorems, local quadratic-space
classification, Witt cancellation, Hensel lifting and classical four-square
identities.

The demonstrated programme contribution is the integrated finite-precision
adapter: compatible-lift enumeration with actual provenance, bounded signature
compression, exact four-width specialization, the residue-line orbit cover,
representation-preserving saturation, certified Smith recovery, bounded
terminal factor construction, uniform jet budget and table-to-jet formation.
Historical priority of this exact combination is not established by the
sources inspected so far. The result remains a working mathematical theorem
pending non-author review, formal composition and canonical B5 adjudication.

## References

1. J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric
   matrices over finite chain rings*, arXiv:2612.11326v1 (2026).
2. C. N. Beli, *Representations of integral quadratic forms over dyadic local
   fields*, Electron. Res. Announc. Amer. Math. Soc. 12 (2006), 100--112.
3. C. N. Beli, *A new approach to classification of integral quadratic forms
   over dyadic local fields*, Trans. Amer. Math. Soc. 362 (2010), 1599--1617.
4. C. N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2 (2022).
5. X.-D. Hou, K. H. Leung, S. L. Ma, *On the groups of units of finite
   commutative chain rings*, Finite Fields Appl. 9 (2003), 20--38.
6. O. T. O'Meara, *The Integral Representations of Quadratic Forms over Local
   Fields*, Amer. J. Math. 80 (1958), 843--878.
7. C. R. Riehm, *On the Integral Representations of Quadratic Forms Over
   Local Fields*, Amer. J. Math. 86 (1964), 25--62.
8. A. Trojan, *The Integral Extension of Isometries of Quadratic Forms Over
   Local Fields*, Canad. J. Math. 18 (1966), 920--942.

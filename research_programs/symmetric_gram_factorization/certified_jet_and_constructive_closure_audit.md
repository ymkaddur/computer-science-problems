# Certified finite jets and constructive closure audit for CSP-0019

**Working theorem audit, 10 December 2026.** This note audits the
entire supplied-effective-DVR decision-and-constructor chain for CSP-0019. It
proves a single finite-jet bound, closes the arbitrary-rank Smith step at written
algorithmic level, and reconciles the good-BONG, Beli, orbit, terminal and
pullback arguments. It does not change the canonical status of CSP-0019, certify
priority, replace the cited theorems of Beli or An--Kim--Liu--Luo, or claim an
end-to-end formal verification.

## 1. Contract and notation

Let \(\mathcal O\) be the integer ring of a finite extension of \(\mathbb Q_2\),
let \(\pi\) be a uniformizer, let

\[
e=v_\pi(2)\geq 1,\qquad \kappa=2e+1,
\]

and put \(R=\mathcal O/(\pi^L)\), where \(L>e\). Let \(A\) be a symmetric
matrix over \(R\) whose diagonal entries are squares modulo \(2R\). The known
finite-chain theorem gives

\[
r\leq \nu_R(A)\leq r+3,
\]

where \(r\) is the number of nonzero elementary divisors, equivalently the
minimum number of generators of \(\operatorname{im}A\).

A **jet of modulus exponent \(J\)** means arithmetic in
\(\mathcal O/(\pi^J)\), together with the supplied effective-presentation
operations used below: truncated valuation, unit inversion, exact division by a
promised power of \(\pi\), and finite residue-field arithmetic. Thus the phrase
"jet of order \(J\)" in this note means reduction modulo \(\pi^J\). Under the
alternative convention in which the coefficient of \(\pi^J\) is retained, all
modulus exponents below are shifted down by one.

Three input contracts remain distinct.

1. **Complete operation tables.** Exact minimum factorization is computable by
   finite enumeration, with no efficiency claim in \(\log|R|\). More strongly,
   the companion [table-to-jet theorem](effective_table_to_dvr_jet.md) directly
   recovers a Galois coefficient ring, an Eisenstein polynomial, the quotient
   isomorphism, the complete jet needed below and all local invariant tables in
   time polynomial in the explicit table length.
2. **Certified finite jet.** The finite arithmetic and structural certificates
   through a stated modulus exponent are supplied. This note proves that no
   higher coefficient is required by the structural constructor.
3. **Succinct effective DVR presentation.** The jet is formed on demand with a
   bit cost polynomial in the presentation length and precision, multiplied by
   a parameter function of \(q\) and \(e\). This is the contract of the existing
   fixed-parameter complexity theorem.

The second contract is a finite correctness statement. The third adds a
formation-cost theorem. Neither follows from the mere existential fact that a
finite chain ring is a DVR quotient.

## 2. The corrected global precision budget

Let \(G_0\) be the selected nonsingular compatible lift and let
\(\lambda_0\) be its largest elementary-divisor valuation. In the finite-chain
application,

\[
0\leq \lambda_0\leq L-1.
\]

Set

\[
P=\max\{L,\kappa\}.
\]

The old reconstruction budget

\[
M=\max\{P,\lambda_0+\kappa\},\qquad
K_{\rm rec}=M+2\lambda_0                                      \tag{2.1}
\]

is sufficient for modular-Smith recovery of every current Gram matrix, but it
is not by itself a complete accounting of the terminal construction. A finite
primitive or unimodular Gram correction must form the divided correction at the
full target precision. A safe terminal arithmetic precision is

\[
T(P)=
\begin{cases}
\kappa,&P=\kappa,\\
P+\kappa,&P>\kappa.
\end{cases}                                                     \tag{2.2}
\]

When \(P=\kappa\), the bounded terminal search already returns a factor modulo
the requested precision and no lifting round is needed. When \(P>\kappa\), the
extra \(\kappa=2e+1\) digits are the conservative finite-precision reserve used
by the transpose-paired correction.

The decision layer has two other fixed thresholds:

\[
B=\max\{\kappa+e,\,2e+3\}.                                    \tag{2.3}
\]

The first forms normalized good-BONG squareclasses after a possible division by
an element of value at most \(e\); the second forms the exact Hilbert-symbol
table by strict Hensel lifting.

The reconstruction, terminal and invariant computations draw on the same base
jet but only the first passes through the Smith denominators. Define the global
required jet exponent by

\[
J_{\rm req}=\max\{K_{\rm rec},T(P),B\}.                        \tag{2.4}
\]

### Theorem 2.1 — uniform certified-jet bound

For every mixed-characteristic input above,

\[
J_{\rm req}\leq 3L+2e-2.                                     \tag{2.5}
\]

Consequently a jet modulo

\[
\pi^{\,3L+2e}
\]

is sufficient for the entire written decision-and-constructor algorithm. The
announced exponent \(3L+2e\) has two digits of uniform slack. The sharper
\(3L+2e-2\) is a sufficient envelope for this implementation; no optimality
claim is made.

#### Proof

Since \(\lambda_0\leq L-1\) and \(P\leq L+2e\),

\[
M\leq L+2e
\]

and therefore

\[
K_{\rm rec}\leq L+2e+2(L-1)=3L+2e-2.                         \tag{2.6}
\]

If \(P=\kappa\), then \(T(P)=\kappa\), which is at most the right
side of (2.6) because \(L\geq e+1\). If \(P>\kappa\), then \(P=L\) and

\[
T(P)=L+\kappa=L+2e+1.
\]

In that case

\[
(3L+2e-2)-T(P)=2L-3>0.                                      \tag{2.7}
\]

Finally, using \(L\geq e+1\),

\[
3L+2e-2\geq5e+1\geq\max\{3e+1,2e+3\}=B.                    \tag{2.8}
\]

Equations (2.6)--(2.8) prove (2.5). ∎

### What the correction changes

The formula \(M+2\lambda_0\) remains the exact reconstruction subbudget. The
new formula (2.4) takes its maximum with terminal and invariant formation
*after* the Smith loss has been charged to the recovered Gram. This is the
missing reconciliation. The terminal routine extends the already recovered
Gram freely above precision \(M\); those formed digits are not recovered through
the inclusion and therefore do not incur a second \(2\lambda_0\) loss.

## 3. Precision consumed by each stage

The following table records the largest modulus exponent whose data are read by
each mathematical stage.

| Stage | Required precision | Reason |
|---|---:|---|
| finite Jordan reduction | \(L\) | the finite input is modulo \(\pi^L\) |
| compatible block classes | \(\kappa\) beyond prescribed digits | unimodular stability modulo \(\pi^{2e+1}\) |
| good-BONG normalized data | \(\kappa+e\) | division by a norm of relative value at most \(e\) |
| squareclasses and defects | \(\kappa\) | one-dimensional stability and finite defect maximum |
| Hilbert symbols | \(2e+3\) | strict Hensel inequality for a primitive ternary solution |
| Beli inequalities | no extra digits | integer valuations and finite invariant-table lookups |
| residue orbit cover | \(\kappa\) | block type and residue-line data |
| current Gram recovery | \(K_{\rm rec}=M+2\lambda_0\) stored, \(M\) recovered | two Smith exponents can be lost entrywise |
| terminal search | \(\kappa\) | complement and primitive factor enumeration |
| terminal lifting | \(T(P)\) | full-precision transpose-paired correction |
| final reduction | \(L\) | output contract over \(R\) |

The distant-scale and same-type stability isometries used in the orbit proof are
existence devices. The algorithm does not output or compose them. It enumerates
one representative from every orbit, tests that representative, and retains the
explicit inclusion for every accepted enlargement. Therefore those stability
isometries do not consume a separate constructive precision reserve. By
contrast, the terminal correction is part of the output trace and is charged in
\(T(P)\). It acts on a freely chosen lift of the recovered Gram that agrees
modulo \(M\). Since \(M\geq\lambda_0+\kappa\), stability identifies this lift
with the conceptual current lattice, while agreement modulo \(P\) makes its
factor a factor of the conceptual Gram modulo \(P\). Thus \(T(P)\) is a base
arithmetic threshold, not a recovered-Gram threshold.

There is a second separation behind the maximum in (2.4). Recovering a block of
scale \(t\leq\lambda_0\) modulo \(\pi^{t+\kappa}\) determines its normalized
matrix modulo \(\pi^\kappa\), which determines its integral isometry class. The
extra \(e\) digits used to divide a chosen norm by at most \(\pi^e\) are then
*formed on an arbitrary lift of that stable normalized representative*. They are
not recovered digits of the unknown current Gram. Hence the required recovered
precision is \(\lambda_0+\kappa\), while the small representative arithmetic is
\(\kappa+e\); the two bounds enter a maximum, not a sum. The same principle
allows squareclass and Hilbert tables to use fixed representatives of their
finite classes.

## 4. Good-BONG formation audit

Take an orthogonal Jordan splitting into unary or binary blocks
\(\pi^tU\), with \(U\) unimodular. Let \(n_t\) denote the norm exponent of an
individual block. Direct evaluation on its two coordinate vectors and their sum
gives

\[
t\leq n_t\leq t+e.                                             \tag{4.1}
\]

For the intrinsic lattice

\[
L^{(u)}=\{x:B(x,L)\subseteq\pi^u\mathcal O\},
\]

define

\[
\mu(u)=\min_j\{n_{t_j}+2\max(0,u-t_j)\}.                       \tag{4.2}
\]

Both \(\mu(u)\) and \(2u-\mu(u)\) are nondecreasing. The first is a minimum of
nondecreasing functions; the second is

\[
\max_j\{2\min(u,t_j)-n_{t_j}\}.
\]

### Lemma 4.1 — exact norm transfer

Let \(A=\pi^sU\) be a donor block and \(B=\pi^tV\) a recipient. If

\[
n_B>n_A+2\max(0,t-s),                                         \tag{4.3}
\]

choose a donor norm generator \(x\), a recipient coordinate vector \(\ell\),
and put

\[
d=\max(0,t-s),\quad T=\pi^d x\ell^{\mathsf T},\quad
S=-B^{-1}T^{\mathsf T}A.                                      \tag{4.4}
\]

Then the graph basis change

\[
\begin{pmatrix}I&T\\S&I\end{pmatrix}
\]

is integral and invertible, its cross block is zero, it preserves both block
scales and the donor norm exponent, and it changes the recipient norm exponent
to \(n_A+2d\).

#### Proof

The identity \(AT+S^{\mathsf T}B=0\) gives orthogonality. The recipient
correction is

\[
T^{\mathsf T}AT=\pi^{2d}Q_A(x)\ell\ell^{\mathsf T},
\]

so the chosen coordinate has the asserted value, strictly below every old
recipient norm; all other new norms have at least that value. Writing
\(d'=\max(0,s-t)\), the donor correction is a norm of \(B\) multiplied by
\(\pi^{2d'}\), so its value is strictly above \(n_A\). Hence a donor norm
generator retains value \(n_A\).

At unequal scales both normalized diagonal corrections are divisible by
\(\pi\), so unimodularity is unchanged. At equal scale, (4.3) forces the
recipient reduction to be alternating. The inverse of a nonsingular alternating
binary matrix is alternating, so the rank-one determinant ratio is one modulo
\(\pi\). The recipient determinant and the graph determinant are therefore
units; the donor determinant follows from the determinant identity. ∎

Apply the lemma until every block at scale \(t\) has norm exponent \(\mu(t)\).
A donor cannot be lowered below the value in (4.2): after multiplication by the
required power of \(\pi\), its norm generator belongs to \(L^{(t)}\). Thus every
successful transfer reaches the intrinsic target, and each recipient is lowered
at most once.

At a fixed scale, if \(\mu(t)=t\), every block is proper and ordinary
unit-pivot elimination splits it into unary entries. If \(\mu(t)>t\), no unary
block can occur and all remaining blocks are improper binary blocks. A
primitive norm generator and its orthogonal projection give BONG values

\[
\mu(t),\qquad 2t-\mu(t).                                      \tag{4.5}
\]

Sort by scale and concatenate. The high values \(\mu(t)\) and low values
\(2t-\mu(t)\) are separately nondecreasing; after a high value is removed, its
low partner is no larger than any later high value. This proves both the BONG
property and the distance-two goodness inequalities. Unary entries fit the same
ordering with value \(t\).

The construction needs only the block norm generator, determinant, valuation
and squareclass. The generator is one of the two coordinate vectors or their
sum. Dividing a normalized norm by at most \(\pi^e\) explains the
\(\kappa+e\) precision entry in Section 3. This closes the written formation
step; it does not amount to a formalization of the full local-field lattice
theory.

## 5. Exact specialization of Beli's theorems

Let the source lattice have good-BONG norms \(b_1,\ldots,b_r\), valuations
\(S_i\), and invariants \(\beta_i\). Let the target be \(I_m\). Its BONG norms
are all one, its valuations \(R_i\) are zero, and its invariants \(\alpha_i\)
are \(e\).

The rational embedding \(FN\hookrightarrow FI_m\) is tested first and remains a
separate hypothesis. Substitution in Beli's Definition 4 and Theorem 2.1 gives
conditions (i), (ii), and the source's equivalent condition (iii') in the
following directly executable form.

For exact reproducibility, let \(D(i,j;\varepsilon)\) denote Beli's bracketed
defect

\[
D(i,j;\varepsilon)=
\min\{d(\varepsilon b_1\cdots b_j),\alpha_i,\beta_j\},          \tag{5.1}
\]

with nonexistent endpoint invariants omitted. For
\(1\leq i\leq\min(m-1,r)\), put

\[
T_i=\min\left\{
e-\frac{S_i}{2},
-S_i+D(i+1,i-1;-1),
-S_{i-1}-S_i+D(i+2,i-2;1)
\right\},                                                       \tag{5.2}
\]

omitting the third term at its undefined endpoints. The exact conditions are:

1. for every \(1\leq i\leq r\), either \(S_i\geq0\), or
   \(1<i<m\) and \(S_{i-1}+S_i\geq0\);
2. \(D(i,i;1)\geq T_i\) for
   \(1\leq i\leq\min(m-1,r)\);
3. for

   \[
   1<i\leq\min(m-1,r+1),                                      \tag{5.3}
   \]

   if \(S_{i-1}<0\) and

   \[
   D(i,i-2;-1)+D(i+1,i-1;-1)>2e+S_{i-1},                      \tag{5.4}
   \]

   then
   \([b_1,\ldots,b_{i-1}]\) is rationally represented by \(I_i\).

The endpoint conventions are part of the theorem, not informal extrapolations:
at \(i=2\) the empty source product is one and \(\beta_0\) is omitted; at
\(i=r+1\) the full source prefix is used and \(\beta_r\) is omitted; at the
target endpoint the nonexistent \(\alpha_m\) is omitted.

Condition (iv) is empty for the identity target for a direct reason. Its
antecedent contains

\[
R_{i+2}>S_{i-1}+2e\geq R_{i+1}+2e.
\]

Putting \(R_j=0\) gives

\[
0>S_{i-1}+2e\geq2e,
\]

which is impossible. No auxiliary lower bound on \(S_{i-1}\) is needed.

The same source audit applies to the complete defect-coset signature used to
merge ambiguous unimodular components. Equal

\[
(u,\alpha,[\pi^{-u}b_1]D_\alpha,[\det],\operatorname{Hasse})
\]

gives rational isometry, equal valuation and invariant sequences, and every
prefix-defect condition in Beli's integral classification theorem. The strict
extra prefix-representation condition is absent because adjacent invariants sum
to at most \(2e\). Conversely, the first prefix condition recovers equality of
the displayed defect coset. Thus one actual representative and predecessor
trace per signature is decision-exact.

This section is an exact specialization audit. Beli's representation and
classification theorems remain cited external theorems rather than new results
of this programme.

## 6. Orbit coverage and saturation audit

For blocks \(A=\pi^sU\), \(B=\pi^tV\) with
\(t-s\geq\kappa\), choose any integral \(S\), put

\[
T=-A^{-1}S^{\mathsf T}B,
\qquad
\mathcal P=\begin{pmatrix}I&T\\S&I\end{pmatrix}.               \tag{6.1}
\]

Then \(T\) is divisible by \(\pi\), the cross blocks of
\(\mathcal P^{\mathsf T}\operatorname{diag}(A,B)\mathcal P\) vanish, and the two normalized
diagonal blocks differ from \(U,V\) by \(\pi^{t-s}\). Stability supplies
separate isometries congruent to the identity modulo \(\pi\). The total residue
action is the shear

\[
(x,y)\longmapsto(x,Sx+y).                                     \tag{6.2}
\]

Using the first nonzero component of a residue vector as donor eliminates all
components at scales at least \(\kappa\) higher. Every orbit therefore has a
representative in a band of \(\kappa\) consecutive scales.

Within one scale, normalized blocks congruent modulo \(\pi^\kappa\) are
identified by an isometry inducing the identity on residues. On six identical
blocks,

\[
R_6=I_6-\frac13J_6
\]

is integral and orthogonal. In residue characteristic two it exchanges five
copies of one pattern with one copy of a background pattern. Repetition leaves
each nonbackground multiplicity in \(\{1,2,3,4\}\). This yields the published
list of size \(rF(q,e)\), with actual residue vectors rather than class labels.

Integral index-\(q\) overlattices correspond to residue lines satisfying

\[
B(v,L)\subseteq\pi\mathcal O,\qquad B(v,v)\in\pi^2\mathcal O.
\]

An integral isometry carrying one residue line to another carries the complete
one-generator extension with it. Hence representation by \(I_m\) is constant on
the listed orbits.

If an embedding is nonprimitive, a nonzero \(\pi\)-socle line in its saturation
quotient gives a represented integral index-\(q\) enlargement. Orbit
completeness exposes one passing candidate. Every accepted enlargement lowers
the determinant valuation by two, so saturation terminates; absence of a
passing candidate means every representation is primitive. The algorithm
retains the explicit inclusion at every accepted step. No orbit-reducing
isometry must be computed or inserted into the output trace.

## 7. Arbitrary-rank certified Smith formation

The previous manuscript used modular Smith form as a formed object, while the
checked development covered a finite minimum pivot, one general elimination
step, and the complete two-by-two case. The missing recursion is elementary but
must be stated with its finite-precision contract.

### Theorem 7.1 — finite-jet Smith certificate

Let \(H\in M_n(\mathcal O)\) have full rank and elementary-divisor exponents at
most \(\lambda<J\). From \(H\bmod\pi^J\), valuation comparison, unit inversion,
and exact division by promised powers of \(\pi\), a deterministic algorithm
forms

\[
H\equiv U\operatorname{diag}(\pi^{h_1},\ldots,\pi^{h_n})V
\pmod{\pi^J},                                                   \tag{7.1}
\]

where \(U,V\) are invertible modulo \(\pi^J\) and

\[
0\leq h_1\leq\cdots\leq h_n\leq\lambda.                       \tag{7.2}
\]

The algorithm uses polynomially many finite-jet operations and emits a
certificate verifiable by matrix multiplication, unit tests and exact-division
checks.

#### Proof

In the current nonempty residual matrix choose an entry of least truncated
valuation. Since all invariant exponents are below \(J\), a nonzero residual
pivot appears before the recursion ends. Swap it to the leading position and
multiply a pivot row or column by the inverse of its unit part, making the pivot
\(\pi^h\) modulo \(\pi^J\).

Minimality implies that every residual entry is divisible by \(\pi^h\).
Promised exact division forms all row and column quotients. Elementary
transvections clear the pivot column and row modulo \(\pi^J\); their inverses
are obtained by negating the same quotient. Every entry of the remaining Schur
block is a difference of two multiples of the pivot, so it remains divisible by
\(\pi^h\). The next pivot valuation is therefore at least \(h\).

Recurse on the smaller block. The inverses of the accumulated swaps, unit
scalings and transvections give \(U,V\), and monotonicity gives (7.2). There are at most
\(n\) pivot rounds, each using a polynomial number of ring operations. ∎

This proof is constructive because the supplied arithmetic returns quotient
witnesses. A classical existence choice of quotients would not by itself justify
the complexity claim.

### Theorem 7.2 — certified Gram recovery

Suppose the exact inclusion satisfies

\[
G_0=HGH^{\mathsf T},
\]

where \(G\) is integral and every Smith exponent of \(H\) is at most
\(\lambda_0\). If \(G_0,H\) are stored modulo

\[
J=W+2\lambda_0,                                                \tag{7.3}
\]

then Theorem 7.1 recovers \(G\bmod\pi^W\).

#### Proof

Write \(H\equiv UDV\pmod{\pi^J}\), with
\(D=\operatorname{diag}(\pi^{h_i})\). Conjugating \(G_0\) by \(U^{-1}\)
gives, modulo \(\pi^J\),

\[
D(VGV^{\mathsf T})D.
\]

Entry \((i,j)\) can be divided by \(\pi^{h_i+h_j}\). Since
\(h_i+h_j\leq2\lambda_0\), the quotient is determined modulo \(\pi^W\).
Conjugation by \(V^{-1}\) then gives \(G\bmod\pi^W\).

Replacing the exact inclusion by a congruent representative modulo \(\pi^J\)
changes it by a right factor \(I+E\) with
\(v(E)\geq J-\lambda_0\geq W\). Because \(G\) is integral, this changes the
recovered Gram only beyond precision \(W\). ∎

This closes the arbitrary-rank Smith dependency at written algorithmic level.
The full recursive theorem and its finite-jet implementation are not yet one
kernel-checked declaration. In the global budget of Section 2, apply Theorem
7.2 with \(W=M\) and \(J=K_{\rm rec}\); the independent thresholds \(T(P)\)
and \(B\) use the same ambient jet but do not pass through this recovery map.

## 8. Primitive terminal extraction

Let the terminal represented lattice have rank \(r\) in \(I_m\), with
\(\delta=m-r\leq3\), and suppose every representation is primitive. Reduction
modulo \(\pi\) embeds its rank-\(r\) row space in the nondegenerate
\(m\)-dimensional standard bilinear space. Its radical has dimension at most
\(\delta\). Therefore a Jordan splitting has the form

\[
L=U\perp S,
\]

where \(U\) is unimodular and the positive-scale part has rank
\(d\leq\delta\). Splitting \(U\) from \(I_m\) leaves a unimodular complement
\(T\) of rank

\[
p=\delta+d\leq2\delta\leq6,                                  \tag{8.1}
\]

and \(S\) embeds primitively in \(T\).

Enumerate \(T\bmod\pi^\kappa\) and primitive matrices
\(X\bmod\pi^\kappa\) satisfying

\[
XTX^{\mathsf T}\equiv S\pmod{\pi^\kappa}.                     \tag{8.2}
\]

The actual primitive embedding supplies a successful pair. The
transpose-paired correction lifts it to the requested output precision and
preserves full row rank modulo \(\pi\).

It remains to construct an isometry \(U\perp T\simeq I_m\) without an
unbounded-dimensional search. A unit donor splits every alternating binary
unimodular block into unit lines. Concretely, for a unit line \([a]\), an
alternating binary block \(B\), and the row \(T_0=(1,0)\), the graph choice
\(S_0=-B^{-1}T_0^{\mathsf T}a\) keeps the donor norm a unit. The rank-one
determinant formula and alternation of \(B^{-1}\bmod\pi\) keep the recipient
determinant a unit while creating a unit diagonal entry, so ordinary elimination
splits the recipient into two unit lines.

Group equal unit residues modulo \(\pi^\kappa\). Each group representative
\(u\) is a norm in \(I_m\), hence a square modulo \(2\mathcal O\). The known
finite-chain width theorem applied to \([u]\) over
\(\mathcal O/(\pi^\kappa)\), whose characteristic is exactly eight because
\(2e<\kappa\leq3e\), gives a
representation by at most four squares. A parameter-bounded search finds it,
and the primitive correction lifts it. Four copies of \(u\) are then replaced
by the quaternion four-square matrix, leaving a diagonal residual of dimension
at most \(3q^\kappa\).

Every residual coefficient is a norm in \(I_m\), hence a square modulo
\(2\mathcal O\). Its good-BONG invariants equal those of the identity lattice:
all valuations are zero, every \(\alpha_i=e\), and every prefix defect is at
least \(e\). Rational Witt cancellation gives equality of the underlying
quadratic spaces. Beli's integral classification theorem now gives integral
isometry; its extra prefix condition is not triggered because
\(\alpha_{i-1}+\alpha_i=2e\), while the source condition is strict.

The bounded residual isometry is found modulo \(\pi^\kappa\) by finite search
and lifted by the same primitive correction. All diagonalizations, group
rescalings, quaternion replacements and terminal basis changes are recorded and
undone. Thus the bounded terminal search emits an actual factor, not merely an
isometry-class decision.

## 9. End-to-end constructive composition

### Theorem 9.1 — supplied-DVR finite-jet constructor

Assume the cited finite-chain existence/range theorem and Beli's dyadic
representation and classification theorems. Given:

1. a supplied effective presentation of \(\mathcal O\);
2. a symmetric input \(A\) over \(R=\mathcal O/(\pi^L)\) satisfying the
   diagonal-square condition; and
3. arithmetic through any jet exponent \(J\geq J_{\rm req}\) from (2.4),

the following deterministic procedure returns a minimum-width factor of \(A\):

If \(r=0\), finite congruence reduction proves \(A=0\) and the empty factor is
returned before \(\lambda_0\) or a nonsingular lift is introduced. Otherwise:

1. form a finite Jordan decomposition and delete the zero block;
2. form all compatible lift classes, retaining one actual representative and
   predecessor trace per complete signature;
3. form a good BONG and the exact Beli representation predicate for every
   retained lift;
4. test \(m=r,r+1,r+2,r+3\) in order and retain the first represented lift;
5. run orbit-complete strict saturation, retaining every accepted inclusion;
6. construct the primitive terminal factor by Section 8;
7. recover every current Gram through the certified Smith trace of Section 7;
8. pull the terminal factor through the accumulated inclusion, restore the zero
   rows and undo the original congruence.

Reduction modulo \(\pi^L\) is a factor of the original matrix. Its width is
minimum: any smaller factor would lift to a represented compatible lattice at a
smaller tested width, contradicting first acceptance.

#### Proof of composition

The finite-factor/compatible-lift equivalence supplies both witness directions.
Section 4 forms the good BONG required by Beli. Section 5 proves that the
compressed states preserve the exact representation predicate and all endpoint
tests. Section 6 proves that strict saturation finds a represented enlargement
whenever a representation is nonprimitive and terminates with explicit
inclusions. Section 8 constructs a factor at the terminal state. Theorem 7.2
reconstructs the exact finite Gram data needed at every stage from the original
lift and inclusion. Matrix multiplication through the stored inclusion and
congruence trace returns the factor to the original coordinates. The precision
table and Theorem 2.1 show that every operation is defined inside the supplied
finite jet. ∎

Under the succinct effective-presentation contract, if each primitive
arithmetic operation at precision \(j\) costs

\[
h(q,e)(H+j)^c
\]

for an absolute exponent \(c\), the algorithm has cost

\[
g(q,e)\operatorname{poly}(N,L,H,\text{output size}).            \tag{9.1}
\]

This is fixed-parameter in the numerical values \(q,e\). It is not a uniform
polynomial bound in their binary encodings. Supplying the jet as a complete
operation table makes each primitive ring operation polynomial in that explicit
table, but it does not make the parameter enumerations hidden in \(g(q,e)\)
uniformly polynomial when \(q,e\) grow.

Combining this theorem with the table-to-jet construction removes every
presentation oracle in the complete-table model. The total cost is the
polynomial table-to-jet and invariant-formation term plus the displayed
fixed-parameter constructor cost.

## 10. Adjudication and exact residual obligations

The audit closes the following internal written dependencies:

- the good-BONG formation and its bounded data precision;
- the exact identity-target substitution in Beli's representation theorem,
  including endpoints and the direct vacuity of condition (iv);
- the residue-orbit cover and its extension to represented overlattices;
- arbitrary-rank Smith formation with quotient witnesses and a verifiable
  finite-jet certificate;
- primitive bounded-codimension extraction and protected cancellation;
- the missing global precision maximum and the sufficiency of
  \(J=3L+2e\);
- composition from least accepted lift to an explicit factor in the original
  finite coordinates.

The remaining obligations are sharply separated.

1. **Jet acquisition from a different succinct encoding.** Complete operation
   tables are no longer an open case. For any potentially shorter declared
   encoding, fix its access operations, promise-verification contract, output
   representation and encoded length \(H_R\). Construct, for \(J=3L+2e\), a
   finite certificate containing:

   - a DVR jet \(\mathcal O/(\pi^J)\), its residue-field model, \(q,e,L\), and
     a certified quotient isomorphism at level \(L\) to the input ring;
   - deterministic addition, multiplication, equality, unit inversion,
     truncated valuation and exact division by promised powers of \(\pi\);
   - squareclass, relative-defect and Hilbert-symbol data sufficient for every
     Beli query in the constructor;
   - a verifier for all displayed data and a bit bound stated in
     \(H_R,J,\log q\) or in an explicitly declared fixed-parameter form.

   Prove termination, correctness and the claimed formation cost in that model.
   No encoding-independent polynomial theorem is meaningful: the same ring may
   have a full table, a compact Eisenstein presentation or an arbitrary circuit
   description of exponentially different sizes. No particular lift is
   canonical, and the constructor accepts any certified one.
2. **End-to-end formal verification.** Existing checked modules certify several
   algebraic interfaces, but there is no single kernel-checked theorem containing
   the local-field structures, Beli theorems, recursive Smith certificate,
   orbit theorem, terminal extraction and final composition.
3. **Independent source and proof review.** The transcription and use of the
   cited external theorems, the integrated proof and the precision convention
   require independent review before a resolution claim.
4. **Priority.** The note proves a mathematical and constructive composition;
   it does not establish that the exact finite-jet theorem or every component is
   new relative to the complete literature.

Thus the supplied-DVR chain is complete at written theorem level under its
stated external results and input contract. CSP-0019 nevertheless remains a
working result rather than a canonical or formally certified resolution.

## References

1. Constantin N. Beli, *A new approach to classification of integral quadratic
   forms over dyadic local fields*, Transactions of the American Mathematical
   Society 362 (2010), 1599--1617; arXiv:0903.3726.
2. Constantin N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2, 2022.
3. Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal factorization
   of symmetric matrices over finite chain rings*, arXiv:2612.11326v1, 2026.
4. The predecessor decision and constructor manuscripts in this programme,
   together with their scoped review record and checked algebraic interfaces.

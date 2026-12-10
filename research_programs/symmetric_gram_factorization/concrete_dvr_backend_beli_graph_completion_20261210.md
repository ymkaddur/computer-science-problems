# Concrete DVR backend, identity-target Beli evaluator and graph-transfer completion

**Generation-5 A, 10 December 2026.** This note closes the remaining concrete
backend gap between the certified Eisenstein presentation and the finite-jet
constructor. It also isolates the exact finite evaluator obtained from Beli's
representation theorem and gives an explicit block-matrix proof of the graph
transfers used by good-BONG formation and the orbit cover.

The representation and classification theorems themselves remain external
results of Beli. They are used at their published hypotheses; no new axiom or
unproved representation oracle is introduced. The programme contribution here
is the construction of every finite input consumed by those theorems and the
proof that the resulting finite procedures compose with the already published
orbit, saturation, Smith, terminal and pullback algorithms.

The subsequent [finite Beli transcript completion](finite_beli_transcript_and_certificate_completion_20261210.md)
constructs the `beta`, bracket, rational-complement and prefix fields consumed
by the evaluator, rather than receiving them as preformed functions.

## 1. Scope and a correction to the earlier jet presentation

Let

\[
  \mathcal O_0=\mathbb Z_2[X]/(F),
  \qquad
  \mathcal O=\mathcal O_0[Y]/(E),
\]

where the reduction of the monic polynomial \(F\) is irreducible of degree
\(f\) over \(\mathbb F_2\), and \(E\in\mathcal O_0[Y]\) is Eisenstein of
degree \(e\). Write \(\varpi\) for the class of \(Y\), so

\[
  2=u\varpi^e,
  \qquad u\in\mathcal O^\times.
\]

For a required exponent \(J\), the abstract presentation

\[
  \mathcal O/(\varpi^J)
  \cong
  (\mathbb Z/2^h\mathbb Z)[X,Y]/(F,E,Y^J),
  \qquad h=\left\lceil J/e\right\rceil,
  \tag{1.1}
\]

is valid because \(2^h\in(\varpi^J)\). However, reducing successively by the
three displayed generators does not automatically give a canonical normal form
when \(J\) is not divisible by \(e\). After reducing by the degree-\(e\)
Eisenstein relation, the equation \(Y^J=0\) imposes additional congruences on
the lower \(Y\)-coefficients. The earlier statement that the three monic
reductions alone provided canonical arithmetic was therefore incomplete.

The matrix-cokernel construction below corrects this point. It gives compact
arithmetic polynomial in \(J\) for fixed \(q=2^f,e\), as required by the
supplied-presentation theorem, while retaining the possibility of expanding a
complete operation table for the table-input theorem.

## 2. The finite ambient algebra

Put

\[
  A_h=(\mathbb Z/2^h\mathbb Z)[X,Y]/(F,E).
  \tag{2.1}
\]

Since \(F\) and \(E\) are monic, \(A_h\) is a free module of rank

\[
  d=fe
\]

over \(\mathbb Z/2^h\mathbb Z\), with ordered basis

\[
  \mathcal B=\{X^iY^j:0\le i<f,\ 0\le j<e\}.
  \tag{2.2}
\]

Addition is coefficientwise. Multiplication is ordinary polynomial
multiplication followed first by monic reduction in \(X\) using \(F\), and then
by monic reduction in \(Y\) using \(E\). These two reductions terminate because
they strictly reduce the corresponding degree, and they produce a unique
coordinate vector in the basis (2.2).

For every \(t\ge0\), let

\[
  M_t\in M_d(\mathbb Z/2^h\mathbb Z)
  \tag{2.3}
\]

be the matrix of multiplication by \(Y^t\) on \(A_h\). Its columns are formed
by multiplying each basis monomial by \(Y^t\) and applying the two monic
reductions. Powers of \(Y\) may be formed by repeated squaring or by the
degree-\(e\) recurrence supplied by \(E\).

## 3. Exact cokernel description of the jet

### Theorem 3.1 — cokernel backend

There is a canonical ring isomorphism

\[
  \mathcal O/(\varpi^J)\cong\operatorname{coker}M_J.
  \tag{3.1}
\]

#### Proof

The natural map \(\mathcal O\to A_h\) has kernel \(2^h\mathcal O\). The image
of multiplication by \(\varpi^J\) on \(A_h\) is

\[
  (\varpi^J\mathcal O+2^h\mathcal O)/2^h\mathcal O.
\]

Because \(2^h=u^h\varpi^{eh}\) and \(eh\ge J\),

\[
  2^h\mathcal O\subseteq\varpi^J\mathcal O.
\]

Consequently

\[
\begin{aligned}
  \operatorname{coker}M_J
  &\cong A_h/Y^JA_h\\
  &\cong \mathcal O/(2^h\mathcal O+\varpi^J\mathcal O)\\
  &=\mathcal O/(\varpi^J).\qedhere
\end{aligned}
\]

This proof also shows that the image of \(M_J\) is an ideal, so multiplication
of cokernel classes is well defined.

## 4. Canonical labels from Smith form

Run the minimum-valuation Smith algorithm over the principal ideal ring
\(\mathbb Z/2^h\mathbb Z\). It forms invertible matrices \(U,V\) and exponents

\[
  0\le c_1,\ldots,c_d\le h
\]

such that

\[
  U M_J V
  =D_J=\operatorname{diag}(2^{c_1},\ldots,2^{c_d}),
  \tag{4.1}
\]

where \(2^h=0\) represents a zero diagonal entry. Since \(V\) is an automorphism
of the source,

\[
  U(\operatorname{im}M_J)=\operatorname{im}D_J.
\]

For an ambient coordinate vector \(x\), put \(z=Ux\). The canonical class label
is

\[
  [z_1]_{2^{c_1}},\ldots,[z_d]_{2^{c_d}}.
  \tag{4.2}
\]

Coordinates with \(c_i=0\) are trivial; coordinates with \(c_i=h\) are retained
modulo \(2^h\). Equality of labels is equality in the cokernel.

Conversely, choose each coordinate in its standard residue interval and apply
\(U^{-1}\). This gives a deterministic ambient representative. Hence the Smith
certificate provides mutually inverse `label` and `lift` procedures.

The quotient cardinality is

\[
  2^{\sum_i c_i}=q^J=2^{fJ}.
  \tag{4.3}
\]

The equality may be proved either from Theorem 3.1 and the DVR filtration or
checked from the emitted Smith exponents. It is a useful certificate check:

\[
  \sum_i c_i=fJ.
  \tag{4.4}
\]

## 5. Explicit arithmetic operations

### Addition and negation

Operate coordinatewise in (4.2), reducing the \(i\)-th coordinate modulo
\(2^{c_i}\).

### Multiplication

Given two labels, lift them with \(U^{-1}\), multiply the corresponding elements
of \(A_h\) using the monic reductions, apply \(U\), and reduce the diagonal
coordinates as in (4.2). Theorem 3.1 proves that this is independent of the
chosen representatives.

### Residue and units

Reduction modulo \(\varpi\) is obtained by setting \(Y=0\), reducing the
coefficient modulo two, and then reducing modulo \(\overline F\). Thus

\[
  S_J/(\varpi)\cong\mathbb F_2[X]/(\overline F)=k.
  \tag{5.1}
\]

A class is a unit if and only if its residue is nonzero.

### Unit inverse

For a unit \(x\), compute the inverse of its residue in the finite field and
choose any lift \(y_0\). Put

\[
  n=1-xy_0\in(\varpi).
\]

Since \(n^J=0\),

\[
  y_0(1+n+\cdots+n^{J-1})
  \tag{5.2}
\]

is an inverse of \(x\). This uses at most \(J\) jet multiplications.

### Truncated valuation

For \(0\le t\le J\), define

\[
  V_t(x)\iff \widetilde x\in\operatorname{im}M_t,
  \tag{5.3}
\]

where \(\widetilde x\) is any ambient lift. This is well defined because

\[
  \operatorname{im}M_J\subseteq\operatorname{im}M_t.
\]

The membership test is a Smith solve over \(\mathbb Z/2^h\mathbb Z\). The
truncated valuation is

\[
  v_J(x)=\max\{t\in[0,J]:V_t(x)\}.
  \tag{5.4}
\]

The zero class has value \(J\).

### Promised division

If \(x\) is promised divisible by \(\varpi^t\), solve

\[
  M_t y=\widetilde x
  \tag{5.5}
\]

in \(A_h\). Divisibility in the quotient initially gives

\[
  \widetilde x=M_ty+M_Jz.
\]

But \(M_J=M_tM_{J-t}\), so replacing \(y\) by
\(y+M_{J-t}z\) gives (5.5) exactly. Smith reduction of \(M_t\) therefore returns
an actual quotient witness.

### Congruence relation

The finite backend relation

\[
  x\equiv y\pmod{\varpi^t}
\]

is the decidable statement \(V_t(x-y)\). No analytic or topological p-adic type
is needed by the finite constructor.

## 6. Complexity of the compact backend

The ambient matrix dimension is \(d=fe\), and

\[
  h=\lceil J/e\rceil.
\]

Polynomial multiplication and reduction use a number of coefficient operations
polynomial in \(d\). Smith reduction and linear solving over
\(\mathbb Z/2^h\mathbb Z\) use a polynomial number of operations in \(d,h\).
Precomputing the matrices \(M_t\) and their Smith data for \(0\le t\le J\)
therefore costs

\[
  g_0(q,e)\operatorname{poly}(J,H),
  \tag{6.1}
\]

where \(H\) is the bit length of the supplied Eisenstein presentation. Every
backend primitive used by the factor constructor has the same form. For fixed
numerical \(q,e\), this is polynomial in \(J,H\), rather than exponential in
the \(q^J\) elements of the jet.

The complete-table theorem may still expand all labels. Since
\(q^J<|R|^5\) in the finite-chain application, that expansion remains
polynomial in the original full-table input size.

## 7. Certified quotient bridge at level \(L\)

In the table-input construction, the elements \(\xi,\pi\in R\) satisfy

\[
  F(\xi)=0,
  \qquad
  E(\pi)=0,
  \qquad
  \pi^L=0.
\]

Evaluation therefore induces

\[
  \theta_L:\operatorname{coker}M_L\longrightarrow R.
  \tag{7.1}
\]

It is surjective because every element of \(R\) has a digit expansion

\[
  c_0+c_1\pi+\cdots+c_{L-1}\pi^{L-1},
  \qquad c_i\in C.
\]

Both rings have \(q^L\) elements, so \(\theta_L\) is an isomorphism. A
deterministic inverse is obtained by repeatedly choosing the fixed coefficient
ring lift of the residue and applying promised division by \(\pi\). Thus the
bridge contains executable maps in both directions, not only an existence
statement.

## 8. Exact graph-transfer matrices

Let \(A\) and \(B\) be symmetric nonsingular Gram matrices on donor and
recipient blocks, respectively. Let \(T\) and \(S\) be rectangular matrices of
the compatible sizes and put

\[
  \mathcal P=
  \begin{pmatrix}I&T\\S&I\end{pmatrix}.
  \tag{8.1}
\]

Direct block multiplication gives

\[
\mathcal P^{\mathsf T}
\begin{pmatrix}A&0\\0&B\end{pmatrix}
\mathcal P
=
\begin{pmatrix}
A+S^{\mathsf T}BS&A T+S^{\mathsf T}B\\
T^{\mathsf T}A+BS&B+T^{\mathsf T}AT
\end{pmatrix}.
\tag{8.2}
\]

Choose

\[
  S=-B^{-1}T^{\mathsf T}A.
  \tag{8.3}
\]

Symmetry of \(A,B,B^{-1}\) makes both cross blocks zero. Put

\[
  B'=B+T^{\mathsf T}AT.
\]

Then

\[
  I-ST=B^{-1}B'.
  \tag{8.4}
\]

If \(B'\) is unimodular, (8.4) is invertible. The block matrix
\(\mathcal P\) is then invertible. One explicit inverse is

\[
\mathcal P^{-1}=
\begin{pmatrix}
I+T R^{-1}S&-TR^{-1}\\
-R^{-1}S&R^{-1}
\end{pmatrix},
\qquad R=I-ST.
\tag{8.5}
\]

The identities follow from \(RR^{-1}=R^{-1}R=I\). In particular,

\[
  R^{-1}=I+ST R^{-1},
\]

which proves the lower-left block equation in (8.5). Thus invertibility is not
inferred merely from a determinant valuation; the construction supplies an
explicit inverse certificate.

For the good-BONG transfer, take

\[
  T=\varpi^{\max(0,t-s)}x\ell^{\mathsf T},
\]

where \(x\) is a donor norm generator and \(\ell\) a recipient coordinate.
The valuation argument already published proves that \(B'\) is unimodular,
including the equal-scale alternating case. Equations (8.2)--(8.5) therefore
complete the algebraic matrix step used both in norm transfer and in distant-
scale residue shears.

## 9. Finite identity-target evaluator for Beli's theorem

Let the retained source lattice have a good BONG with norms
\(b_1,\ldots,b_r\), valuations \(S_i\) and Beli invariants \(\beta_i\). The
target \(I_m\) has BONG norms all equal to one, target valuations zero and target
invariants

\[
  \alpha_i=e\qquad(1\le i<m).
  \tag{9.1}
\]

The equality follows because the definition caps the invariant at \(e\) and
\(d(-1)\ge e\).

All products of BONG norms are represented by their valuation and finite
squareclass. The squareclass, relative-defect and Hilbert tables constructed
from the jet therefore evaluate every term in Beli's theorem.

For endpoint-safe notation, set absent \(\alpha_0,\alpha_m,\beta_0,\beta_r\)
equal to \(\infty\) when they occur inside a minimum. Define

\[
  D(i,j;\varepsilon)
  =\min\{d(\varepsilon b_1\cdots b_j),\alpha_i,\beta_j\}.
  \tag{9.2}
\]

For \(1\le i\le\min(m-1,r)\), define

\[
T_i=\min\left\{
e-\frac{S_i}{2},
-S_i+D(i+1,i-1;-1),
-S_{i-1}-S_i+D(i+2,i-2;1)
\right\},
\tag{9.3}
\]

omitting the third term at the stated endpoints. The implementation doubles
all finite quantities, so no rational or half-integer arithmetic is required.

The finite evaluator performs:

1. **Rational embedding.** Enumerate a diagonal complement of dimension
   \(m-r\le3\) by squareclasses. Check dimension, determinant squareclass and
   Hasse invariant.
2. **Condition (i).** For every \(1\le i\le r\), check
   \[
   S_i\ge0
   \quad\text{or}\quad
   (1<i<m\text{ and }S_{i-1}+S_i\ge0).
   \]
3. **Condition (ii).** Check
   \[
   D(i,i;1)\ge T_i
   \]
   for every defined \(i\).
4. **Condition (iii').** For
   \(1<i\le\min(m-1,r+1)\), if
   \[
   S_{i-1}<0
   \]
   and
   \[
   D(i,i-2;-1)+D(i+1,i-1;-1)>2e+S_{i-1},
   \]
   test rational representation of the source prefix of rank \(i-1\) in
   \(I_i\). Its complement has dimension one.

Condition (iv) has no surviving case for the identity target. Its antecedent
contains

\[
  R_{i+2}>S_{i-1}+2e\ge R_{i+1}+2e.
\]

Since every target valuation \(R_j\) is zero, this becomes

\[
  0>S_{i-1}+2e\ge2e\ge0,
\]

a contradiction.

Theorem 2.1 of Beli states that, for good BONGs over a dyadic local field, the
rational condition and conditions (i)--(iv) are necessary and sufficient for
integral representation. Therefore the finite evaluator above is equivalent to

\[
  G\hookrightarrow I_m.
  \tag{9.4}
\]

The theorem (9.4) is an application of Beli's published result, not a new proof
of it. The finite formation of every input, the identity-target substitution,
the endpoint conventions and the proof that condition (iv) is empty are
internal to this programme.

## 10. Composition with the constructor

The corrected compact backend provides all arithmetic required by the previous
modules:

* Jordan elimination and inverse congruence traces;
* compatible residue enumeration and actual representative storage;
* graph-transfer good-BONG formation;
* evaluation of the Beli predicate;
* orbit-list formation and integrality tests;
* inclusion updates and arbitrary-rank Smith recovery;
* primitive terminal correction; and
* the final pullback and Gram verification.

There is no circular dependency. Beli's finite predicate decides whether a
candidate lattice is represented. Saturation uses only that decision and
explicit inclusions. The first actual embedding matrix is produced by the
bounded terminal enumeration. Pullback then constructs the factor at every
earlier state.

The fixed-width factor/lift equivalence gives witness maps in both directions.
Testing the four widths in increasing order and retaining the first accepted
actual lift proves minimality. The external finite-chain range theorem is used
only to guarantee that one of those four tests succeeds under the diagonal
condition.

## 11. End-to-end theorem with concrete backend

### Theorem 11.1 — supplied Eisenstein presentation

Let \(R=\mathcal O/(\varpi^L)\) be supplied by \(F,E,L\), with
\(\mathcal O\) the integer ring of a finite dyadic extension, and let
\(A=A^{\mathsf T}\) over \(R\). Assume the external finite-chain feasibility
and range theorem, Beli's classification and representation theorems, rational
quadratic-space classification, Witt cancellation and strict Hensel lifting.

Using the cokernel backend through

\[
  J=3L+2e,
\]

the algorithm:

1. decides the diagonal feasibility condition;
2. determines the exact minimum width;
3. constructs a factor of that width; and
4. emits a certificate verifiable by finite matrix and Smith computations.

It terminates and has bit cost

\[
  g(q,e)\operatorname{poly}(N,L,H,\text{output size}).
  \tag{11.1}
\]

### Theorem 11.2 — complete operation tables

For complete operation tables of a finite commutative unital chain ring of
characteristic \(2^s\), \(s\ge2\), the coefficient-ring and Eisenstein searches
construct \(F,E\), the cokernel backend and the quotient isomorphism
\(\theta_L\). The same minimum factor is then obtained with total cost

\[
  O(|R|^{13}\operatorname{poly}(\log|R|))
  +g(q,e)\operatorname{poly}(N,L,\log|R|,\text{output size}).
  \tag{11.2}
\]

### Abstract mathematical scope

The abstract theorem covers every finite commutative unital chain ring of
characteristic \(2^s\), \(s\ge2\), because every such ring admits the required
DVR quotient. The effective theorem requires either the supplied Eisenstein
presentation or the complete tables from which it is constructed. No claim is
made for noncommutative chain rings, characteristic two, odd characteristic or
an unspecified succinct encoding.

## 12. Termination and precision ledger

Every procedure is finite:

* Smith reduction decreases the residual matrix size;
* compatible-lift formation processes a finite block list with bounded states;
* the four-width selector tests four Booleans;
* saturation lowers determinant valuation by two;
* terminal searches range over parameter-bounded finite sets; and
* Hensel/Gram corrections strictly increase precision.

The backend performs no operation above the established jet bound

\[
  J_{\rm req}\le3L+2e-2.
\]

Thus \(J=3L+2e\) leaves two uniformizer digits of slack. The Smith-cokernel
construction itself is performed at exactly that ambient precision; it does not
add another loss.

## 13. Formalization delivered and remaining boundary

The accompanying candidates are explicitly uncompiled:

1. `DVRJetCokernelBackend.lean` records the matrix-cokernel arithmetic and the
   valuation/division tests supplied by \(M_t\);
2. `GraphTransferMatrices.lean` records the block equations, Schur relation and
   explicit inverse certificate;
3. `BeliIdentityTargetEvaluator.lean` implements the finite endpoint-safe
   identity-target predicate and proves condition (iv) impossible;
4. `ConcreteCSP0019Composition.lean` connects these concrete data to the
   already published orbit/saturation/Smith/terminal constructor.

No p-adic import is used or retried. The shared compute lease is currently held
by another researcher, so
the candidates have not been compiled or axiom-inspected and are not formal
certificates.

The formal obligations that legitimately remain external are the complete
proofs of Beli's classification and representation theorems and the universal
DVR/Galois--Eisenstein structure theorem. The remaining internal formal work is
to instantiate the polynomial reductions and Smith solvers in Lean and connect
the concrete graph identities to the finite lattice records. Their mathematical
construction is explicit in this note; their kernel verification is pending.

## 14. Attribution and priority boundary

The following are established prior results:

* the finite-chain DVR and Galois--Eisenstein structure;
* BONGs, good-BONG formation in general, and Beli's classification and
  representation theorems;
* rational local quadratic classification, Hilbert symbols, Witt cancellation
  and Hensel lifting; and
* the diagonal feasibility and \(r\)-through-\(r+3\) range theorem.

The cokernel realization of a quotient by a principal ideal and block Gaussian
graph transformations are standard algebraic mechanisms. No novelty is claimed
for them in isolation. The candidate programme contribution is their integrated
finite-precision use to turn the exact four-width decision into a witness-
preserving minimum-factor constructor from either a compact Eisenstein
presentation or full ring tables. Historical priority for that exact integrated
package remains uncertain pending non-author source review.

## References

1. J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric
   matrices over finite chain rings*, arXiv:2612.11326v1 (2026).
2. C. N. Beli, *Representations of integral quadratic forms over dyadic local
   fields*, Electron. Res. Announc. Amer. Math. Soc. 12 (2006), 100--112.
3. C. N. Beli, *A new approach to classification of integral quadratic forms
   over dyadic local fields*, Trans. Amer. Math. Soc. 362 (2010), 1599--1617.
4. C. N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2 (2022), Theorem 2.1.
5. X.-D. Hou, K. H. Leung, S. L. Ma, *On the groups of units of finite
   commutative chain rings*, Finite Fields Appl. 9 (2003), 20--38.

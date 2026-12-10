# Integrated exact four-width theorem for CSP-0019

**Working theorem integration, 10 December 2026.** This note gives one exact
statement connecting the original finite-ring problem, the DVR quotient bridge,
the finite list of compatible lifts, Beli's representation criterion, the
minimum-width constructor and the direct recovery of all required data from
complete ring tables. It separates established external theorems from the
programme's reductions and constructors. It is a written mathematical theorem,
not a canonical status change, a priority decision or an end-to-end formal
verification.

The subsequent [adversarial integrated audit](adversarial_integrated_audit_20261210.md)
checks the domain boundary, both factor/lift directions, Schur precision,
intrinsic rank, graph-transfer invertibility and the integral Beli conditions.
The later [self-contained effective theorem](self_contained_effective_theorem_and_formalization_boundary_20261210.md)
adds the discriminant-exponent proof, an oracle-free terminal search and the
formalization contract for the complete constructor.

## 1. Exact domain and three input contracts

Let \(R\) be a finite **commutative unital chain ring** of characteristic
\(2^s\), \(s\geq2\). Write

\[
  \mathfrak m=(\pi),\qquad
  R\supsetneq\mathfrak m\supsetneq\cdots
    \supsetneq\mathfrak m^L=0,
  \qquad k=R/\mathfrak m,\quad |k|=q.
\]

Let \(A=A^{\mathsf T}\in M_N(R)\), with \(N\geq1\). Put

\[
  \nu_R(A)=\min\{m\geq0:\exists C\in M_{N,m}(R),
                          A=CC^{\mathsf T}\},                  \tag{1.1}
\]

and put \(\nu_R(A)=\infty\) if there is no factor. The empty factor is
allowed for \(A=0\).

The commutativity qualification is part of the mathematical domain. It is the
convention of the cited finite-chain source and is required by every canonical
form and DVR argument used here. Over a general noncommutative ring,
\(CC^{\mathsf T}\) need not be symmetric; a Hermitian problem with a specified
involution would be a different theorem.

Three input contracts must remain distinct.

1. **Abstract mathematical input.** No bit encoding or time bound is part of
   the original statement.
2. **Complete tables.** The \(n=|R|\) labelled elements and the complete
   addition and multiplication tables are supplied. Their dense bit length is
   \(\Theta(n^2\log n)\).
3. **Succinct structural input.** A compact Galois/Eisenstein or equivalent
   effective DVR presentation is supplied. Complexity is measured in that
   presentation and in the requested precision.

No complexity statement is invariant under an unspecified recoding of the
same finite ring.

## 2. Intrinsic rank and feasibility

Define

\[
  r(A)=\mu_R(\operatorname{im}A)
      =\dim_k\frac{\operatorname{im}A}
                       {\mathfrak m\operatorname{im}A}.         \tag{2.1}
\]

If finite symmetric elimination gives

\[
  P A P^{\mathsf T}
    =\left(\bigperp_j \pi^{t_j}U_j\right)\perp0,
    \qquad 0\leq t_j<L,                                       \tag{2.2}
\]

with each \(U_j\) unimodular of order one or two, then \(r(A)\) is the total
order of the displayed nonzero blocks. Thus (2.1) is independent of the chosen
canonical form or DVR presentation.

Write \(\mathrm{SqDiag}(A)\) for the condition

\[
  A_{ii}\in R^2+2R\qquad(1\leq i\leq N).                       \tag{2.3}
\]

The following are external inputs from the finite-chain factorization theorem.

* \(A\) has a Gram factor if and only if \(\mathrm{SqDiag}(A)\).
* If \(A\neq0\) and (2.3) holds, then

  \[
    r(A)\leq\nu_R(A)\leq r(A)+3.                              \tag{2.4}
  \]

The programme does not claim authorship of these facts.

## 3. The quotient presentation and fixed-width transport

There exist a finite extension \(K/\mathbb Q_2\), its integer ring
\(\mathcal O\), a uniformizer \(\varpi\), and an isomorphism

\[
  \theta_L:\mathcal O/(\varpi^L)\xrightarrow{\sim}R,
  \qquad \theta_L(\varpi)=\pi.                                \tag{3.1}
\]

If \(e=v_\varpi(2)\), then

\[
  (s-1)e<L\leq se,
  \qquad s=\left\lceil\frac Le\right\rceil,
  \qquad 1\leq e<L.                                           \tag{3.2}
\]

The existence of a complete DVR quotient is external. The mixed-characteristic
conclusion, (3.2), and the exact transfer below are the bridge proved in this
programme.

Let \(S_L=\mathcal O/(\varpi^L)\) and
\(A'=\theta_L^{-1}(A)\), entrywise.

### Theorem 3.1 — two-sided quotient transport

For every integer \(m\geq0\), entrywise transport gives mutually inverse
bijections

\[
\begin{aligned}
\{C'\in M_{N,m}(S_L):A'=C'C'^{\mathsf T}\}
\ &\longleftrightarrow\
\{C\in M_{N,m}(R):A=CC^{\mathsf T}\}.                         \tag{3.3}
\end{aligned}
\]

It also preserves (2.3) and (2.1). Consequently

\[
  \nu_{S_L}(A')=\nu_R(A),
  \qquad r(A')=r(A).                                           \tag{3.4}
\]

#### Proof

A ring isomorphism preserves \(2\), squares and every finite sum of products.
Apply \(\theta_L\) or its inverse to every matrix entry. It identifies the
image modules and their residue-generator dimensions, proving (3.4). ∎

Thus the supplied-DVR model is not a smaller mathematical domain within the
commutative class. It is an input representation.

## 4. Compatible integral lifts

Apply (2.2) over \(S_L\) and delete the direct zero block. For every nonzero
block \(\varpi^tU\), choose a symmetric unimodular integral matrix \(V\) with

\[
  V\equiv U\pmod{\varpi^{L-t}}.                                \tag{4.1}
\]

A **compatible lift** is the nonsingular integral lattice with Gram matrix

\[
  G=\bigperp_j\varpi^{t_j}V_j.                                 \tag{4.2}
\]

Let \(I_m\) denote the rank-\(m\) standard dot-product lattice over
\(\mathcal O\).

### Theorem 4.1 — finite factor versus represented lift

For every \(m\geq0\), the following are equivalent.

1. The nonzero part of \(A'\) has an \(m\)-column Gram factor over \(S_L\).
2. At least one compatible lift (4.2) embeds isometrically in \(I_m\).

The equivalence is constructive in both directions.

#### Proof

Suppose first that \(A'=CC^{\mathsf T}\). Lift the entries of \(C\) to an
integral matrix \(D\), after applying the finite congruence in (2.2). Its Gram
matrix has the prescribed diagonal blocks modulo \(\varpi^L\), while every
cross block is divisible by \(\varpi^L\).

Process the blocks in their fixed order. A pivot of scale \(t<L\) is
\(\varpi^t\) times a unimodular matrix, so its inverse has denominator at most
\(\varpi^t\). Eliminating a cross block changes a later block by a Schur term
of valuation at least

\[
  2L-t\geq L+1.                                                \tag{4.3}
\]

Hence every prescribed residue (4.1) survives. The resulting integral
congruence transforms \(DD^{\mathsf T}\) into a compatible nonsingular Gram
matrix \(G\). The transformed rows of \(D\) are independent over
\(\operatorname{Frac}(\mathcal O)\) and give an embedding in \(I_m\).

Conversely, an integral embedding of (4.2) has a row matrix \(D\) with
\(DD^{\mathsf T}=G\). Reduce modulo \(\varpi^L\), reinsert zero rows and undo
the finite congruence. This gives an \(m\)-column factor of \(A'\). ∎

The precision \(L-t\) in (4.1) and the inequality (4.3) are essential. One
arbitrary integral lift does not suffice: different lifts of the same short
residue can have different integral representation behaviour.

## 5. A finite complete list of lift classes

Put

\[
  \kappa=2e+1.                                                  \tag{5.1}
\]

Unimodular symmetric matrices congruent modulo \(\varpi^\kappa\) are
integrally isometric. Therefore a block with \(L-t\geq\kappa\) has one possible
integral isometry class. If \(L-t<\kappa\), enumerate the symmetric unimodular
residues modulo \(\varpi^\kappa\) extending (4.1).

There are at most \(2e\) ambiguous scales. At one scale, arbitrarily many block
choices are compressed by retaining one actual compatible representative and
its predecessor trace for each complete signature

\[
  \sigma(G)=
  \bigl(u,\alpha,[\varpi^{-u}b_1]D_\alpha,
        [\det G],\operatorname{Hasse}(FG)\bigr).                \tag{5.2}
\]

Here \(b_1\) is the first norm in the constructed good BONG,
\(D_\alpha=\{c:d(c)\geq\alpha\}\) in the squareclass group, and rank zero and
rank one use their separate endpoint signatures.

The good-BONG norm-transfer theorem and Beli's integral classification imply:

* equal signatures at fixed rank are integrally isometric;
* every discarded choice is represented by a retained actual choice;
* appending later orthogonal blocks preserves the equivalence;
* every retained representative still comes from allowed finite residues.

Taking products over the ambiguous scales gives a finite list

\[
  \mathcal C(A')                                               \tag{5.3}
\]

that contains one representative of every compatible integral isometry class
needed by Theorem 4.1, with cardinality bounded by a function of \(q,e\) alone.

## 6. The exact representation predicate

Let \(G\in\mathcal C(A')\) have rank \(r>0\). Form a good BONG with norms
\(b_1,\ldots,b_r\), valuations \(S_i=v(b_i)\), and Beli invariants \(\beta_i\).
For \(m\geq r\), define \(\mathsf B_m(G)\) as follows.

First require a rational isometric embedding

\[
  [b_1,\ldots,b_r]\hookrightarrow[1,\ldots,1]
  \quad\text{of dimension }m.                                 \tag{6.1}
\]

For the only widths used below, its complement has dimension at most three and
is decided by dimension, determinant squareclass and Hasse invariant.

The target good BONG has valuations zero and invariants
\(\alpha_i=e\). Put

\[
  D(i,j;\varepsilon)=
  \min\{d(\varepsilon b_1\cdots b_j),\alpha_i,\beta_j\},        \tag{6.2}
\]

omitting nonexistent endpoint invariants. For
\(1\leq i\leq\min(m-1,r)\), put

\[
T_i=\min\left\{
e-\frac{S_i}{2},
-S_i+D(i+1,i-1;-1),
-S_{i-1}-S_i+D(i+2,i-2;1)
\right\},                                                       \tag{6.3}
\]

with the third term omitted at its undefined endpoints. Require:

1. for every \(1\leq i\leq r\), either \(S_i\geq0\), or
   \(1<i<m\) and \(S_{i-1}+S_i\geq0\);
2. \(D(i,i;1)\geq T_i\) for
   \(1\leq i\leq\min(m-1,r)\);
3. for every

   \[
     1<i\leq\min(m-1,r+1),                                    \tag{6.4}
   \]

   if \(S_{i-1}<0\) and

   \[
   D(i,i-2;-1)+D(i+1,i-1;-1)>2e+S_{i-1},                       \tag{6.5}
   \]

   then the prefix \([b_1,\ldots,b_{i-1}]\) is rationally
   represented by \(I_i\).

At \(i=2\), the empty source product is one and \(\beta_0\) is omitted; at
\(i=r+1\), the full source prefix is used and \(\beta_r\) is omitted. Beli's
condition (iv) is vacuous for the identity target because its antecedent would
contain

\[
  0>S_{i-1}+2e\geq2e.                                         \tag{6.6}
\]

### External theorem 6.1 — Beli representation equivalence

For every \(G\) above,

\[
  \mathsf B_m(G)
  \quad\Longleftrightarrow\quad
  G\text{ is integrally represented by }I_m.                  \tag{6.7}
\]

Equation (6.7) is Beli's representation theorem after the exact identity-target
specialization. The formation of the good BONG, the endpoint substitution and
the finite evaluation of its invariants are programme contributions; the
representation theorem itself is external.

Define the finite acceptance predicate

\[
  \mathsf P_m(A)=
  \exists G\in\mathcal C(A')\;\mathsf B_m(G).                  \tag{6.8}
\]

For \(m<r(A)\), define \(\mathsf P_m(A)\) to be false. This agrees with the
lower bound in (2.4) and makes the fixed-width statement below valid for every
nonnegative \(m\).

Although (6.8) is written using a selected DVR presentation, its truth value is
intrinsic by Theorems 3.1 and 4.1.

## 7. The integrated four-width theorem

### Theorem 7.1

Let \(R,A\) satisfy Section 1.

1. **Existence.**

   \[
     \nu_R(A)<\infty
     \quad\Longleftrightarrow\quad
     \mathrm{SqDiag}(A).                                      \tag{7.1}
   \]

2. **Zero case.** If \(r(A)=0\), then \(A=0\) and
   \(\nu_R(A)=0\).

3. **Fixed-width equivalence.** If \(r(A)>0\), then for every \(m\geq0\),

   \[
   \begin{aligned}
   A=CC^{\mathsf T}\text{ for some }C\in M_{N,m}(R)
   &\Longleftrightarrow \mathsf P_m(A).                        \tag{7.2}
   \end{aligned}
   \]

4. **Four candidates.** If (7.1) holds and \(r=r(A)>0\), at least one of

   \[
     \mathsf P_r(A),\quad\mathsf P_{r+1}(A),\quad
     \mathsf P_{r+2}(A),\quad\mathsf P_{r+3}(A)                \tag{7.3}
   \]

   is true. These predicates are monotone in \(m\).

5. **Exact characterization.** For \(j\in\{0,1,2,3\}\),

   \[
   \boxed{
   \nu_R(A)=r+j
   \iff
   \mathsf P_{r+j}(A)
   \ \text{and}\
   \neg\mathsf P_{r+i}(A)\text{ for every }0\leq i<j.}
                                                                    \tag{7.4}
   \]

Thus (7.4), together with (6.1)--(6.8), is a necessary-and-sufficient
characterization of which candidate width occurs.

Equivalently, the four cases are

\[
\begin{array}{rcl}
\nu_R(A)=r
&\Longleftrightarrow& \mathsf P_r(A),\\[2mm]
\nu_R(A)=r+1
&\Longleftrightarrow& \neg\mathsf P_r(A)\wedge
                       \mathsf P_{r+1}(A),\\[2mm]
\nu_R(A)=r+2
&\Longleftrightarrow& \neg\mathsf P_r(A)\wedge
                       \neg\mathsf P_{r+1}(A)\wedge
                       \mathsf P_{r+2}(A),\\[2mm]
\nu_R(A)=r+3
&\Longleftrightarrow& \neg\mathsf P_r(A)\wedge
                       \neg\mathsf P_{r+1}(A)\wedge
                       \neg\mathsf P_{r+2}(A).
\end{array}                                                     \tag{7.5}
\]

In the last line, \(\mathsf P_{r+3}(A)\) is automatic from feasibility and
the external upper bound.

#### Proof

Existence and the range (2.4) are the cited finite-chain theorem. The zero case
follows from (2.2). For (7.2), use Theorem 3.1 to move from \(R\) to \(S_L\),
Theorem 4.1 to move between a finite factor and a represented compatible lift,
the completeness of (5.3), and (6.7). Every implication is bidirectional.

Appending a zero column to a factor proves monotonicity. The upper bound in
(2.4) proves that one predicate in (7.3) is true. The first true predicate is
therefore exactly the minimum width, which is (7.4). ∎

No simpler formula depending only on \(r\) is asserted. The finite BONG and
rational-invariant data in (6.8) distinguish the four cases.

## 8. Construction and minimality trace

The predicate \(\mathsf P_m(A)\) is not used only as a Boolean test. For the
first accepted width it retains an actual compatible lift, its block choices and
its dynamic-program predecessor trace.

Starting from that represented lift, the constructor performs:

1. a complete orbit search for integral index-\(q\) extensions;
2. strict representation-preserving saturation, recording each accepted
   inclusion;
3. bounded-codimension primitive terminal extraction;
4. construction of the large unimodular identity isometry by unit-line
   splitting, four-square blocks and protected Beli cancellation;
5. pullback through the recorded inclusions, restoration of zero rows and
   reversal of the original finite congruence.

If a representation is nonprimitive, its saturation quotient has a nonzero
\(\varpi\)-socle line. The orbit list contains an isometric representative of
the corresponding represented extension. Each accepted extension lowers the
determinant valuation by two, so the process terminates. At the terminal state,
the positive-scale part has rank at most
\(m-r\leq3\), and its unimodular complement has rank at most six. All terminal
searches are therefore bounded in \(q,e\).

The output factor has the accepted width. Formula (7.4) proves minimality: a
smaller factor would make an earlier predicate true. No uniqueness of the
factor, compatible lift or saturation trace is needed.

## 9. Exact truncation budget

Let \(G_0\) be the accepted compatible lift and let \(\lambda_0\leq L-1\) be
its largest elementary-divisor valuation. Put

\[
P=\max\{L,\kappa\},
\qquad
M=\max\{P,\lambda_0+\kappa\},
\qquad
K_{\rm rec}=M+2\lambda_0.                                     \tag{9.1}
\]

The two Smith denominators are paid only in \(K_{\rm rec}\). Put

\[
T(P)=
\begin{cases}
\kappa,&P=\kappa,\\
P+\kappa,&P>\kappa,
\end{cases}
\qquad
B=\max\{\kappa+e,2e+3\},                                      \tag{9.2}
\]

and

\[
  J_{\rm req}=\max\{K_{\rm rec},T(P),B\}.                     \tag{9.3}
\]

The certified-jet audit proves

\[
  J_{\rm req}\leq3L+2e-2.                                    \tag{9.4}
\]

Therefore arithmetic modulo

\[
  \varpi^{\,J},\qquad J=3L+2e,                                \tag{9.5}
\]

is sufficient with two digits of uniform slack.

At every saturation step, a certified Smith decomposition of the stored
inclusion recovers the current Gram modulo \(\varpi^M\). This is enough for
Jordan blocks and orbit types because \(M\geq\lambda_0+\kappa\). The terminal
routine freely extends a stable recovered representative to precision \(T(P)\);
those newly formed digits do not pass through the Smith denominators. The
good-BONG and Hilbert tables similarly use stable finite representatives at
precision \(B\). This explains the maximum in (9.3), rather than a sum of all
three budgets.

## 10. Complete-table construction

Suppose now that the complete operation tables of \(R\) are supplied and put
\(n=|R|\). The table-to-jet theorem performs the following deterministic tasks.

1. It optionally verifies the finite commutative chain-ring promise and forms
   \(\mathfrak m=(\pi)\), \(L\), \(k\), \(q\), \(s\), and
   \(e=\lambda_R(2)\).
2. It constructs an embedded coefficient ring
   \(C\cong\operatorname{GR}(2^s,f)\) by a simple-root lift from \(k\).
3. It searches fewer than \(n^2\) coefficient tuples for an Eisenstein
   relation of degree \(e\).
4. It constructs \(\mathcal O\), \(\theta_L\), their coordinate dictionaries
   and the jet (9.5).
5. It forms the squareclass, relative-defect and Hilbert-symbol tables required
   by (5.2) and (6.2)--(6.5).

The carrier of the jet has size

\[
  q^J<q^{5L}=n^5.                                              \tag{10.1}
\]

A direct implementation has the coarse formation bound

\[
  O\bigl(n^{13}\operatorname{poly}(\log n)\bigr).              \tag{10.2}
\]

Combining (10.2) with Sections 5--9 gives

\[
O\bigl(n^{13}\operatorname{poly}(\log n)\bigr)
+g(q,e)\operatorname{poly}
  (N,L,\log n,\text{output size}).                              \tag{10.3}
\]

This removes every presentation and local-invariant oracle from the
complete-table model. The alternative direct enumeration of finite factors,

\[
  \sum_{j=0}^3 n^{N(r+j)},                                     \tag{10.4}
\]

remains an independent terminating fallback and does not use Beli's theorem.

The final factor is verified directly by multiplying
\(CC^{\mathsf T}\) in the input tables. A proof-carrying output may additionally
include the ring-recognition certificate, \(\theta_L\), the local invariant
tables, failed lower-width predicates, the accepted lift, the saturation
inclusions and the terminal pullback trace.

## 11. Succinct encodings

The original mathematical statement does not require an algorithm polynomial
in an unspecified succinct encoding. Such a theorem needs a declared operation
interface, promise verifier and output format.

There is an unavoidable output-size distinction. The ring

\[
  R_L=\mathbb Z/2^L\mathbb Z
\]

may be described by binary \(L\), while a complete operation table for the jet
of exponent \(3L+2\) has exponentially many entries. A compact tower
certificate is small; an expanded table is not. Hence the lawful succinct
output is a compact presentation with arithmetic procedures, not necessarily a
full jet table.

For a supplied compact effective DVR presentation, the structural part of
(10.3) applies directly. No stronger encoding-independent polynomial claim is
part of CSP-0019.

## 12. Dependency and contribution ledger

### External theorems used

1. The commutative finite-chain feasibility criterion and the range
   \(r\leq\nu\leq r+3\).
2. The complete-DVR/Galois--Eisenstein structure theorem for finite commutative
   chain rings.
3. Beli's integral classification and representation theorems for dyadic
   quadratic lattices.
4. Rational quadratic-space classification, Witt cancellation and strict
   Hensel lifting.

### Programme results composed here

1. The intrinsic description (2.1) and exact transport (3.3)--(3.4).
2. The two directions of Theorem 4.1, including the truncation calculation
   (4.3).
3. Finite compatible-lift formation and complete defect-coset compression.
4. Good-BONG formation and the exact identity-target specialization
   (6.1)--(6.6).
5. The orbit-complete saturation and bounded terminal constructor.
6. Arbitrary-rank certified Smith recovery and the global precision bound
   (9.4).
7. Direct table-to-jet and local-invariant formation, including optional domain
   recognition.
8. The integrated equivalence (7.2), four-width characterization (7.4), and
   end-to-end minimality composition.

### Obligations that remain separate

* independent integrated mathematical review;
* priority comparison;
* one end-to-end formalization of the external local-field theorems and all
  constructive adapters;
* a complexity theorem for any particular succinct encoding beyond the
  supplied effective-presentation model;
* canonical status and wording, which remain solely with B5.

These are certification, priority, representation-model and editorial
obligations. Under the external theorems listed above, no unidentified
mathematical implication remains in the written complete-table or supplied-DVR
constructor chain.

## References

1. Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal
   factorization of symmetric matrices over finite chain rings*,
   arXiv:2612.11326v1, 2026.
2. Xiang-Dong Hou, Ka Hin Leung and Siu Lun Ma, *On the groups of units of
   finite commutative chain rings*, Finite Fields and Their Applications 9
   (2003), 20--38.
3. Constantin N. Beli, *A new approach to classification of integral quadratic
   forms over dyadic local fields*, Transactions of the American Mathematical
   Society 362 (2010), 1599--1617.
4. Constantin N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2, 2022.
5. The linked DVR-quotient, table-to-jet, representation, certified-jet and
   constructive manuscripts in this programme.

# Effective recovery of certified dyadic DVR jets from finite-chain-ring tables

**Working constructive theorem, 10 December 2026.** This note closes the
presentation-formation dependency for finite commutative chain rings supplied
by complete operation tables. It replaces the earlier factorial search through
all bijections by a direct recovery of a Galois coefficient ring, an Eisenstein
relation and the finite jet required by the CSP-0019 constructor. The result is
polynomial in the length of the *explicit table input*. It is not a uniform
polynomial-time theorem for an unspecified succinct encoding, and it does not
change the canonical status, priority or formal-verification status of
CSP-0019.

## 1. What the original statement does and does not specify

The source problem and the registered CSP statement quantify over a finite
chain ring and a symmetric matrix. The source convention is that rings are
commutative and unital. Neither statement specifies a bit encoding, an oracle
model, a random-access representation, or a target running time. Thus the
protected mathematical domain is

\[
  \{(R,A): R\text{ is a finite commutative chain ring of characteristic }
  2^s,\ s\geq2,\ A=A^{\mathsf T}\},
\]

with the stated diagonal-square promise when a factor is required. Any
complexity theorem is an additional contract and must name the representation
of \(R\).

The current public card omits the adjective “commutative”, but its cited source,
canonical forms and all available proofs use the commutative convention. No
result here covers a literal noncommutative reading. Ordinary transpose Gram
products are not automatically symmetric over a noncommutative ring; a lawful
extension would require a specified involution and a Hermitian problem. The
commutative-domain ruling is therefore substantive rather than a complexity
convention.

This note uses the following **complete-table model**. The \(n=|R|\) elements
are labelled, complete addition and multiplication tables are supplied, and
the entries of \(A\) are element labels. With the ordinary dense encoding, the
ring portion has bit length

\[
  B_R=\Theta(n^2\log n).
\]

The input may either be promised to belong to the protected domain or be
accompanied by the verification below. No enumeration of all ideals is needed.

### Proposition 1.1 — polynomial recognition of the tabular domain

From the two complete tables one can verify in polynomial time that they define
a finite commutative unital chain ring of characteristic \(2^s\), \(s\geq2\),
and produce a chain certificate.

#### Proof

First verify the ring identities directly. Associativity and distributivity use
at most \(O(n^3)\) table comparisons; commutativity, identities and additive
inverses use at most \(O(n^2)\).

Find the units by scanning for multiplicative inverses and put

\[
  M=R\setminus R^\times .
\]

Verify that \(M\) is an additive subgroup and is closed under multiplication by
arbitrary ring elements. The set of nonunits is then an ideal. Every maximal
ideal consists of nonunits, while every element outside \(M\) is a unit, so
\(M\) is the unique maximal ideal and the ring is local.

Search for \(\pi\in M\) with \(M=\pi R\), and form
\(I_i=\pi^iR\) until either the sequence fails to be strictly decreasing or
reaches zero. Require

\[
  R=I_0\supsetneq I_1\supsetneq\cdots\supsetneq I_L=0.
\]

For a nonzero \(x\), choose the unique \(i<L\) such that
\(x\in I_i\setminus I_{i+1}\), and write \(x=\pi^iy\). If \(y\) were a
nonunit, then \(y\in M=\pi R\), contrary to
\(x\notin I_{i+1}\). Thus \(y\) is a unit and

\[
  xR=I_i.                                                       \tag{1.1}
\]

If \(J\neq0\) is any ideal, choose an element of minimum value \(i\). Equation
(1.1) gives \(I_i\subseteq J\), while minimality puts every element of \(J\)
inside \(I_i\). Hence \(J=I_i\). All ideals are therefore the displayed chain.
Finally compute the additive order of one and require it to be \(2^s\) with
\(s\geq2\). Every check and every witness is a polynomial number of table
lookups. ∎

## 2. Intrinsic data recovered from the tables

Let \(U(R)\) be the set of elements having a multiplicative inverse. Since the
promised ring is finite and local, its maximal ideal is

\[
  \mathfrak m=R\setminus U(R).
\]

Scanning the table finds every unit and its inverse. For each nonunit \(x\),
form the principal ideal \(xR\) by one row scan. A uniformizer is any
\(\pi\in\mathfrak m\) satisfying

\[
  \pi R=\mathfrak m.                                           \tag{2.1}
\]

Such an element exists in a chain ring. Fix the first one in the declared
element order. Form

\[
  I_i=\pi^iR
\]

until \(I_L=0\) and \(I_{L-1}\neq0\). Membership in every \(I_i\), the
truncated value

\[
  \lambda_R(x)=\max\{i:x\in I_i\},
\]

and a quotient witness in every promised equation \(\pi^i y=x\) are obtained
by scans of multiplication rows.

Put

\[
  k=R/\mathfrak m,\qquad q=|k|=2^f,\qquad e=\lambda_R(2),       \tag{2.2}
\]

where \(2=1+1\). Let \(2^s\) be the characteristic. The table verifies

\[
  (s-1)e<L\leq se,
  \qquad
  1\leq e<L,
  \qquad
  |R|=q^L.                                                     \tag{2.3}
\]

The last equality follows because multiplication by \(\pi^i\) identifies
\(R/\mathfrak m\) with \(I_i/I_{i+1}\). Conversely, the sets \(I_i\), together
with the check that every nonzero element in \(I_i\setminus I_{i+1}\) generates
\(I_i\), constitute a polynomially verifiable chain certificate.

All work in this section uses at most \(O(n^3)\) table operations under a
deliberately coarse implementation bound.

## 3. Constructing the unramified coefficient ring

Build the quotient-field tables of \(k\). Scan \(k\) for an element
\(\alpha\) whose Frobenius orbit

\[
  \alpha,\alpha^2,\alpha^{2^2},\ldots
\]

has length \(f\). Such an element generates \(k\) over \(\mathbb F_2\). Its
minimal polynomial

\[
  \overline F(X)=\prod_{j=0}^{f-1}
    \bigl(X-\alpha^{2^j}\bigr)\in\mathbb F_2[X]                 \tag{3.1}
\]

is monic and irreducible of degree \(f\). Let \(F\in\mathbb Z[X]\) be the
same polynomial with coefficients represented by zero and one.

### Lemma 3.1 — effective simple-root lift

There is a unique \(\xi\in R\) reducing to \(\alpha\) and satisfying

\[
  F(\xi)=0.                                                    \tag{3.2}
\]

It can be found by scanning the fibre of \(\alpha\) in \(R\).

#### Proof

The derivative \(\overline F'(\alpha)\) is nonzero because finite fields are
perfect. Hence \(F'(x)\) is a unit for every lift \(x\) of \(\alpha\). Starting
from an arbitrary lift modulo \(\mathfrak m\), suppose
\(F(x_i)\in\mathfrak m^i\). Modulo \(\mathfrak m^{i+1}\), choose
\(\delta_i\in\mathfrak m^i\) solving

\[
  F'(x_i)\delta_i=-F(x_i).
\]

Then \(F(x_i+\delta_i)\in\mathfrak m^{i+1}\). Induction ends at
\(\mathfrak m^L=0\). The same linearized equation proves uniqueness at each
level. The finite scan therefore finds exactly this element. ∎

Define

\[
  C_0=(\mathbb Z/2^s\mathbb Z)[X]/(F),                         \tag{3.3}
\]

and map \(C_0\) to \(R\) by \(X\mapsto\xi\).

### Lemma 3.2 — recovered Galois subring

The map in (3.3) is injective. Its image \(C\) is a coefficient subring
isomorphic to \(\operatorname{GR}(2^s,f)\), and the reduction map
\(C\to k\) is onto.

#### Proof

Reduction modulo two identifies \(C_0/2C_0\) with
\(\mathbb F_2[X]/(\overline F)=k\). If a nonzero \(a\in C_0\) mapped to zero,
write \(a=2^t u\), where \(0\leq t<s\) and \(u\) is a unit of \(C_0\). Its
image is a unit of \(R\), because its residue is nonzero. Multiplying the
equation \(2^t u=0\) by that inverse would give \(2^t=0\) in \(R\), contrary
to \(\operatorname{char}R=2^s\). Thus the map is injective. Surjectivity on
residue fields follows from \(\xi\mapsto\alpha\). ∎

Enumerating the \(q^s\) coordinate tuples of \(C_0\) produces a dictionary
between elements of \(C\) and their unique coordinates in the basis
\(1,\xi,\ldots,\xi^{f-1}\). Since \(s\leq L\),

\[
  |C|=q^s\leq q^L=n.                                          \tag{3.4}
\]

The optional Teichmüller section is recovered by scanning

\[
  T=\{c\in C:c^q=c\};                                         \tag{3.5}
\]

it contains one representative of each residue class.

## 4. Recovering an Eisenstein relation without testing bijections

The structure theorem for finite commutative chain rings gives an Eisenstein
extension of the coefficient ring. In the present notation, the required
relation has degree \(e\). We recover it by a bounded search internal to \(R\).
Put

\[
  t=L-(s-1)e,\qquad 1\leq t\leq e.                             \tag{4.0}
\]

The classical presentation has the form

\[
  \operatorname{GR}(2^s,f)[Y]/(g(Y),2^{s-1}Y^t),
\]

where \(g\) is Eisenstein of degree \(e\). In the corresponding complete DVR,
the second relation is exactly the truncation relation \(Y^L=0\), because
\(2\) is a unit times \(Y^e\).

Enumerate tuples \((a_0,\ldots,a_{e-1})\in C^e\), with \(a_0\) a unit, until

\[
  \pi^e
    =2\bigl(a_0+a_1\pi+\cdots+a_{e-1}\pi^{e-1}\bigr)          \tag{4.1}
\]

holds in \(R\). The search terminates.

### Lemma 4.1 — existence of the searched tuple

At least one tuple satisfies (4.1).

#### Proof

The finite-chain-ring presentation theorem writes \(R\) as an Eisenstein
extension of a Galois coefficient ring of characteristic \(2^s\), with a
uniformizer mapping to the chosen generator \(\pi\). Equivalently, the complete
DVR quotient bridge supplies a dyadic DVR whose uniformizer maps to \(\pi\).
Choose in its maximal unramified subring the unique root of \(F\) lifting
\(\alpha\). Its image in \(R\) is the unique element \(\xi\) from Lemma 3.1,
so its coefficient-ring image is exactly \(C\).

The minimal polynomial of the uniformizer over that unramified ring is
Eisenstein of degree \(e\). Write it as

\[
  Y^e-2(A_0+A_1Y+\cdots+A_{e-1}Y^{e-1}),                      \tag{4.2}
\]

where \(A_0\) is a unit. Reducing its coefficients into \(C\) gives a tuple
satisfying (4.1). ∎

The search is polynomial in \(n\). Indeed, (2.3) gives

\[
  se\leq L+e-1\leq2L-2,
\]

and hence

\[
  |C|^e=q^{se}\leq q^{2L-2}<n^2.                              \tag{4.3}
\]

The tuple is stored with its coordinates in \(C_0\). Lift those coordinates to
ordinary integers and define

\[
  \mathcal O_0=\mathbb Z_2[X]/(F),
\]

\[
  E(Y)=Y^e-2\bigl(\widetilde a_0+\widetilde a_1Y+\cdots+
             \widetilde a_{e-1}Y^{e-1}\bigr)
       \in\mathcal O_0[Y].                                    \tag{4.4}
\]

The polynomial \(E\) is Eisenstein: every lower coefficient is divisible by
two and its constant coefficient is divisible by two but not by four. Therefore

\[
  \mathcal O=\mathcal O_0[Y]/(E)                              \tag{4.5}
\]

is the integer ring of a finite extension of \(\mathbb Q_2\), and the class
\(\varpi\) of \(Y\) is a uniformizer with \(v_\varpi(2)=e\).

### Theorem 4.2 — certified quotient isomorphism

The assignments

\[
  X\longmapsto\xi,\qquad \varpi\longmapsto\pi                 \tag{4.6}
\]

induce an isomorphism

\[
  \theta_L:\mathcal O/(\varpi^L)\xrightarrow{\sim}R.          \tag{4.7}
\]

#### Proof

Equations (3.2), (4.1) and \(\pi^L=0\) make (4.6) a well-defined ring
homomorphism. It is onto. For any \(r\in R\), choose \(c_0\in C\) with the same
residue. Then \(r-c_0\in\pi R\), so

\[
  r=c_0+\pi r_1.
\]

Iterating gives

\[
  r=c_0+c_1\pi+\cdots+c_{L-1}\pi^{L-1}.                       \tag{4.8}
\]

The source of (4.7) is a length-\(L\) quotient of a DVR with residue field of
size \(q\), so it has \(q^L=n\) elements. A surjection between the two sets of
that size is an isomorphism. ∎

An explicit inverse to \(\theta_L\) is obtained by fixing a deterministic
residue section \(k\to C\), applying (4.8), and retaining one multiplication
quotient at every division by \(\pi\). No unknown bijection is searched.

## 5. Constructing the certified jet

Let

\[
  J=3L+2e,                                                     \tag{5.1}
\]

the already proved sufficient precision exponent. Define

\[
  S_J=\mathcal O/(\varpi^J).                                  \tag{5.2}
\]

The finite presentation is explicit. With

\[
  h=\left\lceil\frac Je\right\rceil,
\]

one may compute in

\[
  S_J\cong
  (\mathbb Z/2^h\mathbb Z)[X,Y]/(F(X),E(Y),Y^J).               \tag{5.3}
\]

Indeed, (4.4) gives \(2=u\varpi^e\) for a unit \(u\), so
\(2^h\in(\varpi^J)\). The abstract quotient (5.3) is therefore correct. A
sequential reduction by the three displayed generators is not, by itself, a
canonical normal-form algorithm when \(J\) is not divisible by \(e\): after
reducing by the Eisenstein relation, the residual relation \(Y^J=0\) imposes
nontrivial congruences on the lower \(Y\)-coefficients. The following cokernel
construction supplies the required deterministic arithmetic without assuming a
confluent rewrite system.

Put

\[
  A_h=(\mathbb Z/2^h\mathbb Z)[X,Y]/(F(X),E(Y)).                \tag{5.4}
\]

Because \(F\) and \(E\) are monic, \(A_h\) is a free
\(\mathbb Z/2^h\mathbb Z\)-module of rank \(fe\), with basis

\[
  X^iY^j,\qquad 0\leq i<f,\quad 0\leq j<e.                    \tag{5.5}
\]

Let \(M_t\) be the matrix, in this basis, of multiplication by \(Y^t\).
Then

\[
  S_J\cong\operatorname{coker}M_J.                             \tag{5.6}
\]

Indeed, \(A_h=\mathcal O/2^h\mathcal O\), and
\(2^h\mathcal O\subseteq\varpi^J\mathcal O\). Hence

\[
  A_h/Y^JA_h
  \cong\mathcal O/(2^h,\varpi^J)
  =\mathcal O/(\varpi^J).
\]

The matrices \(M_t\) are formed by ordinary polynomial multiplication followed
by the two monic reductions \(F,E\); no \(Y^J\)-reduction is used at this
stage. Smith reduction of \(M_J\) over the principal ideal ring
\(\mathbb Z/2^h\mathbb Z\) gives invertible matrices \(U,V\) and diagonal
entries \(2^{c_i}\), with \(0\leq c_i\leq h\). Transforming an ambient
coordinate vector by \(U\) and reducing its \(i\)-th coordinate modulo
\(2^{c_i}\) gives a canonical cokernel label. Addition is coordinatewise.
For multiplication, lift the two labels with \(U^{-1}\), multiply in \(A_h\),
apply \(U\), and reduce the diagonal coordinates again. Equality is equality of
these labels.

For \(0\leq t\leq J\), a class has truncated value at least \(t\) exactly when
an ambient lift lies in \(\operatorname{im}M_t\). This is independent of the
lift because \(\operatorname{im}M_J\subseteq\operatorname{im}M_t\). Membership
and a promised quotient by \(Y^t\) are obtained by the same finite Smith solve.
A class is a unit exactly when its image modulo \(Y\) is nonzero. If \(y_0\)
lifts the inverse of that residue and \(n=1-xy_0\in(Y)\), then

\[
  x^{-1}=y_0(1+n+\cdots+n^{J-1}),                              \tag{5.7}
\]

because \(n^J=0\). Thus the compact backend supplies deterministic addition,
multiplication, equality, valuation, unit inversion and exact promised division.

Independently, let \(\widetilde T\subset\mathcal O_0\) be the Teichmüller
section of the residue field. Every class in \(S_J\) has a unique expansion

\[
  z=\tau_0+\tau_1\varpi+\cdots+\tau_{J-1}\varpi^{J-1},
  \qquad \tau_i\in\widetilde T.                                \tag{5.8}
\]

Successively reducing modulo \(\varpi\) and applying the promised division
operation extracts these digits. Hence the \(q^J\) digit strings are a second
canonical labeling of the same cokernel. They may be used to expand the complete
operation table, while the Smith-cokernel coordinates give arithmetic polynomial
in \(J\) for fixed \(q,e\).

The certificate may remain succinct as

\[
  (\pi,\xi,F,E,L,J,\theta_L,M_J,U,V,(c_i)),                    \tag{5.9}
\]

together with the coordinate dictionaries. Alternatively, a verifier may form
the complete operation tables of \(S_J\). Their size is polynomial in the
complete-table input size because

\[
  J=3L+2e\leq5L-2,
\]

\[
  |S_J|=q^J<q^{5L}=n^5.                                       \tag{5.10}
\]

Thus all ordered pairs in the jet table number fewer than \(n^{10}\).

The compact arithmetic has a stronger bound. The ambient module dimension is
\(fe\) and \(h=O(J/e+1)\). Polynomial reduction and Smith solves therefore cost

\[
  g_0(q,e)\operatorname{poly}(J,H)                              \tag{5.11}
\]

bit operations for a supplied presentation of length \(H\). This is the
backend cost used by the fixed-parameter constructor; expanding all \(q^J\)
labels is needed only for the complete-table variant or for exhaustive local
tables at parameter-bounded precisions.

## 6. Forming the local invariant package

Put \(\kappa=2e+1\). The supplied-DVR constructor uses only finite data:

1. unit squareclasses modulo squares;
2. relative quadratic defects;
3. Hilbert symbols;
4. valuations and exact divisibility quotients.

All four are now formed from the cokernel backend (5.6), rather than supplied
as oracles.

### 6.1 Squareclasses

Enumerate the units of \(S_\kappa\), square them, and form cosets. A nonzero
field squareclass is represented by valuation parity and a unit residue modulo
\(\varpi^\kappa\). Hence there are at most

\[
  2q^\kappa<2n^2                                             \tag{6.1}
\]

classes. The multiplication table and a square witness for the identity class
are finite certificates.

### 6.2 Relative defects

For even valuation, remove the square uniformizer power. For every unit class
representative \(u\), enumerate unit \(z\) modulo \(\varpi^\kappa\) and maximize

\[
  v_\varpi(u-z^2).                                             \tag{6.2}
\]

If the maximum reaches \(\kappa\), one-dimensional stability gives an actual
square and the defect is infinity. Otherwise the displayed finite maximum is
the exact defect. Exhaustion supplies both a maximizing witness and the proof
that no larger finite value occurs.

### 6.3 Hilbert symbols

For squareclass representatives \(a,b\), enumerate primitive triples modulo
\(\varpi^{2e+3}\) in

\[
  z^2-a x^2-b y^2=0.                                          \tag{6.3}
\]

A primitive solution gives symbol \(+1\). Conversely, the strict Hensel
inequality lifts every primitive solution at this precision, so absence in the
finite enumeration gives symbol \(-1\). The finite search therefore forms the
exact table.

### 6.4 A crude uniform cost bound

The purpose of the following estimate is to measure the real extensional input,
not to optimize constants. Since \(e<L\),

\[
  q^\kappa<q^{2L}=n^2,
\]

and

\[
  q^{2e+3}\leq q^{2L+1}\leq n^3.                              \tag{6.4}
\]

There are fewer than \(4n^4\) ordered pairs of squareclass representatives and
fewer than \(n^9\) primitive triples to inspect for each pair. Consequently all
three local tables can be formed using at most

\[
  O\bigl(n^{13}\operatorname{poly}(\log n)\bigr)               \tag{6.5}
\]

bit operations under a straightforward implementation. This is an intentionally
loose absolute bound. Because \(B_R=\Theta(n^2\log n)\), it is polynomial in the
actual complete-table input length.

## 7. End-to-end table-input theorem

### Theorem 7.1 — no presentation oracle is required for complete tables

Assume the finite-chain range theorem and Beli's dyadic representation and
classification theorems used by the existing CSP-0019 proof. Given complete
operation tables of a finite commutative chain ring \(R\) of characteristic
\(2^s\), \(s\geq2\), and a symmetric matrix \(A\) over \(R\), there is a
deterministic algorithm which:

1. decides the diagonal-square existence condition;
2. constructs the certified package (5.9) and all local invariant tables;
3. transports \(A\) through \(\theta_L^{-1}\);
4. executes the good-BONG decision, least-width search, orbit saturation,
   certified Smith recovery and primitive terminal constructor;
5. transports the resulting factor through \(\theta_L\);
6. returns a factor \(C\) with \(A=CC^{\mathsf T}\) and the minimum possible
   number of columns.

No DVR presentation, valuation oracle, squareclass oracle, Hilbert-symbol oracle
or hidden ring isomorphism is part of the input.

#### Proof

Sections 2--5 construct a dyadic DVR jet and a certified quotient isomorphism at
the original length. Section 6 supplies every local finite invariant consumed by
the decision and constructor. The previously established finite-jet theorem
uses no coefficient above exponent \(J\), forms a good BONG, applies the exact
identity-target specialization of Beli's theorem, and constructs a factor for
the first represented width in \(r,r+1,r+2,r+3\). The quotient isomorphism
preserves each fixed-width Gram equation and therefore preserves the minimum.
The stored inclusion and basis trace gives the terminal pullback. All searches
are finite, so the algorithm terminates. ∎

If \(G(q,e)\) denotes the explicit parameter multiplier of the published
structural constructor, a coarse bit bound is

\[
  O\bigl(n^{13}\operatorname{poly}(\log n)\bigr)
  +G(q,e)\operatorname{poly}
     (N,L,\log n,\text{output size}).                           \tag{7.1}
\]

The first term is the newly closed presentation and invariant formation cost.
The second is the existing orbit, representation and terminal cost. It is
fixed-parameter in numerical \(q,e\), but it need not be polynomial in the
complete-table length when those parameters grow.

For comparison, the presentation-free fallback enumerates all factors and uses
at most

\[
  \sum_{j=0}^{3}n^{N(r+j)}                                    \tag{7.2}
\]

candidates. Running whichever bound is smaller gives a completely explicit
unconditional termination bound in the table model.

## 8. Proof-carrying output

The construction naturally emits a finite verification package:

\[
\begin{aligned}
(&\pi,F,\xi,E,\theta_L,M_J,U,V,(c_i);\\
 &\text{squareclass, defect and Hilbert tables};\\
 &\text{formed good-BONG }\beta\text{, bracket and rational-complement transcripts};\\
 &\text{finite Jordan and compatible-lift traces};\\
 &\text{failed-width Beli predicates and the accepted-width trace};\\
 &\text{saturation inclusions, terminal factor and final }C).
\end{aligned}                                                  \tag{8.1}
\]

The ring part is checked by table evaluation of (2.1), (3.2), (4.1),
irreducibility of \(\overline F\), the Eisenstein conditions, the Smith equation
for \(M_J\), the exponent sum (4.4), and generation of \(R\). The local tables
are checked by their exhaustive finite definitions. The
constructor trace is checked by matrix multiplication, valuation comparisons,
unit tests, exact-division equations and inclusion identities. Finally, the
verifier checks \(CC^{\mathsf T}=A\) directly over \(R\). The implication from
the checked Beli predicates to integral representation continues to use Beli's
external theorems; no new formal-kernel certification is claimed.

## 9. Why there is no encoding-free polynomial statement

The mathematical problem has no input encoding, and polynomial time is not
invariant under arbitrary recodings of the same finite ring. The full table,
the tower data \((F,E,L)\), a black-box operation interface and a circuit
presentation can have exponentially different lengths.

There is also a direct output-size boundary. A full table for the required jet
has \(q^{2J}\) entries. It is polynomial in the original *full table* by (5.6),
but can be exponential in a succinct structural description. Therefore a
polynomial theorem for succinct inputs must output the compact tower certificate
and arithmetic procedures, not the expanded jet table.

For a concrete family, encode

\[
  R_L=\mathbb Z/2^L\mathbb Z
\]

by the integer \(L\) in binary. The structural input has length
\(O(\log L)\), while the required exponent is \(J=3L+2\) and a complete
addition/multiplication table for \(\mathbb Z/2^J\mathbb Z\) has
\(2^{2J}\) entries. Merely writing that expanded jet is not polynomial in the
succinct input length. The compact certificate `F=X`, `E=Y-2`, `J=3L+2` is
small, showing that the obstruction concerns the declared output format rather
than mathematical existence. Any succinct-input theorem must therefore specify
compact arithmetic access and charge its formation cost.

Accordingly, the strongest justified separation is:

- **Original mathematical domain:** every finite commutative chain ring; no
  complexity model is part of the statement.
- **Complete tables:** Theorem 7.1 removes the DVR-presentation oracle at
  written mathematical scope, under the cited finite-chain range and Beli
  theorems used by the minimum-factor constructor.
- **Supplied tower/DVR presentation:** the existing fixed-parameter bit theorem
  applies directly.
- **Arbitrary succinct encoding:** no uniform complexity claim is meaningful
  until the encoding language, operation access, promise verification and output
  format are fixed. For any declared model, the remaining task is to recover the
  compact certificate (5.5) within a cost measured in that model.

This boundary is about representation and formation cost. It does not weaken
the exact minimum-width theorem or reintroduce a mathematical domain gap.

## 10. References and status

1. Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal
   factorization of symmetric matrices over finite chain rings*,
   arXiv:2612.11326v1, 2026.
2. Xiang-Dong Hou, Ka Hin Leung and Siu Lun Ma, *On the groups of units of
   finite commutative chain rings*, Finite Fields and Their Applications 9
   (2003), 20--38. Section 1 records the Galois-ring/Eisenstein presentation and
   the equivalent quotient of a \(2\)-adic integer ring.
3. Constantin N. Beli, *A new approach to classification of integral quadratic
   forms over dyadic local fields*, Transactions of the American Mathematical
   Society 362 (2010), 1599--1617.
4. Constantin N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2, 2022.
5. The preceding DVR-quotient, certified-jet, representation and constructor
   manuscripts in this programme.

Theorem 7.1 closes the table-to-jet dependency at written proof level. Priority,
independent integrated review and end-to-end formal verification remain
separate. No canonical problem status follows from this note.

# DVR quotient transfer and finite presentation certificates for CSP-0019

**Working research note, 10 December 2026.** This note fixes the exact domain
of CSP-0019, proves the transfer from complete discrete valuation rings to all
finite commutative chain rings in that domain, and separates three different
constructive contracts that had previously been conflated. It does not certify
the existing supplied-DVR minimum-factor manuscript, settle priority, or change
the canonical status of CSP-0019.

## 1. Exact domain and input contracts

The protected domain of the ordinary transpose-Gram problem is the class of
finite **commutative** chain rings. This is the domain used by the finite-chain
canonical-form, existence and width theorems, and by the supplied-DVR
constructor. It is also the natural domain in which

\[
CC^{\mathsf T}
\]

is automatically symmetric. Over a noncommutative ring the two entries
\(\sum_k c_{ik}c_{jk}\) and \(\sum_k c_{jk}c_{ik}\) need not agree. A
noncommutative extension would therefore need a separately specified
involution and a Hermitian factorization \(CC^*\), together with left/right
chain hypotheses. That is a different problem and is not included below.

Fix a finite commutative chain ring \(R\) of characteristic \(2^s\), with
\(s\geq 2\). Write

\[
\mathfrak m=(\pi),\qquad
R\supsetneq\mathfrak m\supsetneq\cdots\supsetneq\mathfrak m^L=0,
\]

where \(L\) is the nilpotency length, and put \(k=R/\mathfrak m\),
\(|k|=q=2^f\). For a symmetric \(N\)-by-\(N\) matrix \(A\), with \(N\geq1\),
define

\[
\nu_R(A)=\min\{m\geq 0:A=CC^{\mathsf T},\ C\in R^{N\times m}\},
\]

with \(\nu_R(A)=\infty\) if there is no factor and with the empty factor
allowed when \(A=0\).

There are three distinct constructive contracts.

1. **Mathematical exactness.** Determine \(\nu_R(A)\) and produce a factor,
   without a prescribed complexity bound.
2. **Explicit-table uniformity.** The elements and complete addition and
   multiplication tables of \(R\) are input; the algorithm must terminate
   uniformly in those tables.
3. **Efficient structural uniformity.** The ring may be given succinctly, and
   one asks for a proved bit bound, such as a fixed-parameter polynomial bound
   in matrix size, quotient length and presentation size.

The first two contracts do not require recovery of a DVR presentation. The
third contract is the one for which an effective presentation matters.

## 2. An intrinsic form of the nonzero elementary-divisor count

Let \(M_A=\operatorname{im}(A:R^N\to R^N)\), and let \(\mu_R(M_A)\) be the
least number of generators of this finite \(R\)-module.

### Proposition 2.1

If a congruence canonical form of \(A\) has nonzero blocks

\[
\bigoplus_{i=0}^{L-1}\pi^i S_i,
\]

where each nonempty \(S_i\) is unimodular of size \(n_i\), then

\[
r(A):=\sum_i n_i=\mu_R(M_A)
     =\dim_k\bigl(M_A/\mathfrak mM_A\bigr).
\]

#### Proof

Congruence by an invertible matrix changes the image module only by an
isomorphism. The image of \(\pi^iS_i\) is isomorphic to the direct sum of
\(n_i\) copies of the nonzero principal ideal \((\pi^i)\). Modulo
\(\mathfrak m\), each such cyclic summand contributes one dimension to
\(M_A/\mathfrak mM_A\). The zero block contributes none. Nakayama's lemma for
the finite local ring \(R\) identifies this residue dimension with the minimum
number of generators. ∎

This gives a presentation-independent definition of the integer \(r\) in the
known interval \(r\leq\nu_R(A)\leq r+3\).

## 3. Universal mixed-characteristic DVR quotient bridge

### Theorem 3.1

There are a finite extension \(K/\mathbb Q_2\), its integer ring
\(\mathcal O_K\), a uniformizer \(\varpi\), and a ring isomorphism

\[
\theta:\mathcal O_K/(\varpi^L)\xrightarrow{\sim}R
\]

such that \(\theta(\varpi)=\pi\). If

\[
e=v_\varpi(2),
\]

then

\[
(s-1)e<L\leq se. \tag{3.1}
\]

In particular,

\[
s=\left\lceil\frac{L}{e}\right\rceil,
\qquad 1\leq e<L.
\]

#### Proof

The complete-DVR quotient theorem for commutative Artinian local rings with
principal maximal ideal gives a complete DVR \(D\), a uniformizer \(\omega\),
and a surjection \(D\to R\) with kernel \((\omega^L)\). Multiplying \(\omega\)
by a unit lift makes its image equal to the chosen generator \(\pi\).

The characteristic of a DVR is either zero or a prime. If
\(\operatorname{char}D=p>0\), then every nonzero quotient of \(D\) has
characteristic \(p\). This contradicts
\(\operatorname{char}R=2^s\) with \(s\geq2\). Hence \(D\) has characteristic
zero.

The residue field \(D/(\omega)\cong R/(\pi)=k\) is finite of characteristic
two. Therefore the fraction field of \(D\) is a characteristic-zero local
field with finite residue field of characteristic two, hence a finite extension
\(K/\mathbb Q_2\), and \(D=\mathcal O_K\).

Write \(2=u\varpi^e\) with \(u\) a unit. In
\(\mathcal O_K/(\varpi^L)\), the element \(2^t\) vanishes exactly when
\(te\geq L\). Since the quotient has characteristic exactly \(2^s\), one has
\((s-1)e<L\leq se\), proving (3.1). Since \(s\geq2\), the left inequality
also gives \(e<L\). ∎

The relation (3.1) is useful both as an endpoint audit and as a certificate
check. In particular, \(L=1\) cannot occur in the mixed-characteristic target:
that quotient has characteristic two.

## 4. Exact transport of the Gram problem

Put \(S=\mathcal O_K/(\varpi^L)\). For a matrix over one of the two rings,
apply \(\theta\) or \(\theta^{-1}\) entrywise.

### Theorem 4.1

Let \(A\in R^{N\times N}\) be symmetric and let
\(A'=\theta^{-1}(A)\in S^{N\times N}\). Then:

1. a diagonal entry of \(A\) is a square modulo \(2R\) if and only if the
   corresponding diagonal entry of \(A'\) is a square modulo \(2S\);
2. for every \(m\geq0\), entrywise application of \(\theta\) is a bijection
   between the sets

   \[
   \{C'\in S^{N\times m}:A'=C'C'^{\mathsf T}\}
   \quad\text{and}\quad
   \{C\in R^{N\times m}:A=CC^{\mathsf T}\};
   \]

3. \(\nu_S(A')=\nu_R(A)\);
4. \(r(A')=r(A)\).

#### Proof

A ring isomorphism preserves \(1\), addition, multiplication and squares, and
maps the principal ideal \(2S\) onto \(2R\). This proves the first assertion.
It also commutes entrywise with every finite sum of products, so it carries the
matrix identity \(A'=C'C'^{\mathsf T}\) to
\(A=\theta(C')\theta(C')^{\mathsf T}\). Applying the inverse isomorphism gives
the inverse map on factors, proving the second and third assertions.

For the fourth assertion, the ring isomorphism induces an equivalence of module
categories and identifies the image module of \(A'\) with that of \(A\).
Minimum generator number is invariant under this equivalence. Proposition 2.1
then identifies both values with their respective nonzero elementary-divisor
counts. ∎

### Corollary 4.2 — exact scope of the supplied-DVR theorem

Any correct exact minimum-factor theorem for every supplied effective
presentation \(S=\mathcal O_K/(\varpi^L)\) transfers, without loss of domain,
to every finite commutative chain ring of characteristic \(2^s\), \(s\geq2\),
at the level of mathematical existence and exact width. The factor is mapped
through \(\theta\), and the candidate widths \(r,r+1,r+2,r+3\) are unchanged.

This corollary does **not** make recovery of \(\theta\) free in an algorithmic
complexity theorem. It proves that supplied-DVR scope is an input-model
restriction, not a restriction on the commutative mathematical domain.

## 5. A quotient-intrinsic valuation adapter

The finite quotient already contains the valuation information needed for
divisibility, the doubled cross coefficient and finite Smith pivots. No
concrete p-adic library is needed for these quotient-facing operations.

Define the truncated chain value

\[
\lambda_R(x)=\max\{0\leq i\leq L:x\in\mathfrak m^i\},
\]

where \(\mathfrak m^L=0\), so \(\lambda_R(0)=L\).

### Proposition 5.1

For all \(x,y\in R\),

\[
\lambda_R(xy)=\min\{L,\lambda_R(x)+\lambda_R(y)\}. \tag{5.1}
\]

Moreover,

\[
y\in xR\quad\Longleftrightarrow\quad
\lambda_R(y)\geq\lambda_R(x), \tag{5.2}
\]

with the convention above also covering \(x=0\). If
\(e_R=\lambda_R(2)\), then \(1\leq e_R<L\) and

\[
\lambda_R(2b)=\min\{L,e_R+\lambda_R(b)\}. \tag{5.3}
\]

#### Proof

Every nonzero element of a chain ring has a unique form \(u\pi^a\), with
\(u\) a unit and \(0\leq a<L\). Multiplying two such forms proves (5.1),
including the case in which the exponent reaches \(L\) and the product is
zero. The principal ideal generated by \(u\pi^a\) is \((\pi^a)\), which proves
(5.2). Finally, Theorem 3.1 identifies \(2\) with a unit times \(\pi^e\) and
gives \(e<L\), so (5.3) is the special case \(x=2\) of (5.1). ∎

With complete operation tables, all powers \(\mathfrak m^i\), every value
\(\lambda_R(x)\), and a quotient witness \(c\) in a promised divisibility
equation \(xc=y\) can be found by finite enumeration. Thus the faithful
finite-quotient valuation, the identity for \(2b\), and finite Smith clearing
witnesses are constructive directly in \(R\). Fraction-field squareclasses,
Hilbert symbols and Beli's integral representation tests remain separate
local-field operations.

## 6. Presentation-free exact construction from complete tables

The recovery of a DVR presentation is not required for exact decidability in
the complete-table model.

### Theorem 6.1

There is a deterministic presentation-free algorithm which, from the complete
operation tables of a finite commutative chain ring \(R\) and a symmetric
matrix \(A\), decides whether \(A=CC^{\mathsf T}\) is possible and, when it is,
returns a factor of minimum width.

For characteristic \(2^s\), \(s\geq2\), the algorithm is:

1. enumerate \(2R\) and the squares in \(R/2R\); if some diagonal entry fails
   the square condition, return `NO FACTOR`;
2. compute \(r=\mu_R(\operatorname{im}A)\), for example from
   \(\operatorname{im}A/\mathfrak m\operatorname{im}A\);
3. for \(m=r,r+1,r+2,r+3\) in this order, enumerate all matrices
   \(C\in R^{N\times m}\) and test \(A=CC^{\mathsf T}\);
4. return the first successful \(C\).

#### Proof

The diagonal-square criterion is necessary and sufficient for existence. Under
that condition, the mixed-characteristic finite-chain bound guarantees a factor
at one of \(r,r+1,r+2,r+3\), while the same theorem gives the lower bound
\(r\leq\nu_R(A)\). Every search set in step 3 is finite. The first successful
width is therefore exactly \(\nu_R(A)\), and the corresponding enumerated
matrix is a witness. ∎

If \(Q=|R|\), the dominant search has at most

\[
\sum_{j=0}^{3}Q^{N(r+j)}
\]

candidates. This is a finite exact algorithm, not an efficient one. It proves
that arbitrary complete-table presentation recovery is not a computability
barrier for the registered factorization problem. The scientifically meaningful
remaining question is whether one can replace this exponential search by a
proved structural algorithm under a precise input-size contract.

## 7. Finite tower certificates for reusing a DVR algorithm

Although Theorem 6.1 bypasses local-field recovery, a finite certificate can
also reconnect a table-encoded ring to the supplied-DVR constructor.

### Definition 7.1

A **2-adic Eisenstein tower certificate** for \(R\) consists of:

1. a monic polynomial \(F(X)\in\mathbb Z[X]\) whose reduction modulo two is
   irreducible of degree \(f\);
2. the unramified integer ring
   \(\mathcal O_0=\mathbb Z_2[X]/(F)\);
3. a monic Eisenstein polynomial
   \(E(Y)\in\mathcal O_0[Y]\) of degree \(e\), whose coefficients are given by
   finite integer-coordinate expressions in the class of \(X\);
4. the length \(L\); and
5. an explicit ring isomorphism

   \[
   \theta:
   \mathcal O_0[Y]/(E(Y),Y^L)\xrightarrow{\sim}R.
   \]

The root of \(E\) is a uniformizer. Since its absolute ramification index is
\(e\), the finite source ring has characteristic
\(2^{\lceil L/e\rceil}\). Its operation table depends only on the displayed
integer coefficients modulo that power of two.

### Theorem 7.2

Every ring \(R\) in the domain of Theorem 3.1 has a finite 2-adic Eisenstein
tower certificate.

#### Proof

Let \(K/\mathbb Q_2\) and \(\mathcal O_K\) be supplied by Theorem 3.1. The
maximal unramified subextension \(K_0/\mathbb Q_2\) has residue field \(k\) and
degree \(f\). It admits a monic defining polynomial \(F\in\mathbb Z[X]\) whose
modulo-two reduction is irreducible, and its integer ring is the corresponding
unramified \(\mathbb Z_2\)-algebra \(\mathcal O_0\).

The extension \(K/K_0\) is totally ramified of degree \(e\). Any uniformizer
generates it and has an Eisenstein minimal polynomial over \(\mathcal O_0\).
The coefficient subring generated by the chosen integral generator of
\(K_0\) with integer coordinates is dense in \(\mathcal O_0\). Approximate the
Eisenstein coefficients sufficiently closely inside that subring. Eisenstein
conditions are preserved by a sufficiently close approximation, and Krasner's
lemma gives an isomorphic extension. Thus one may choose \(E\) with the finite
coefficient description required above.

For that extension the ring of integers is
\(\mathcal O_0[Y]/(E)\). An isomorphism to \(\mathcal O_K\) maps the maximal
ideal to the maximal ideal and hence maps its \(L\)-th power to the \(L\)-th
power. Composing the induced quotient isomorphism with Theorem 3.1 gives the
required \(\theta\). ∎

### Corollary 7.3 — direct recovery from complete tables

From complete operation tables for \(R\), a tower certificate can be recovered
without enumerating ring bijections. The direct construction is proved in
[Effective recovery of certified dyadic DVR jets from finite-chain-ring
tables](effective_table_to_dvr_jet.md):

1. recover a uniformizer, the residue field, \(s,e,L\), and an irreducible
   residue polynomial \(\overline F\);
2. lift a simple root of \(F\) inside \(R\), thereby constructing an embedded
   coefficient ring \(C\cong\operatorname{GR}(2^s,f)\);
3. search fewer than \(|R|^2\) coefficient tuples for an Eisenstein relation

   \[
   \pi^e=2(a_0+a_1\pi+\cdots+a_{e-1}\pi^{e-1}),
   \qquad a_0\in C^\times;
   \]

4. lift those coordinates to an Eisenstein polynomial \(E\) over
   \(\mathbb Z_2[X]/(F)\);
5. use the generator map \(X\mapsto\xi\), \(Y\mapsto\pi\) and the
   \(\pi\)-adic digit expansion to obtain the quotient isomorphism.

The resulting certificate and the jet through exponent \(3L+2e\), including
the squareclass, relative-defect and Hilbert-symbol tables, are formed in a
number of bit operations polynomial in the length of the explicit operation
tables. The earlier factorial bijection search remains a logically valid
termination argument, but it is superseded by this direct construction.

## 8. Adjudication of the complete theorem and the real remaining debt

The results above support the following exact separation.

### 8.1 What is complete at written mathematical scope

- The correct domain is every finite commutative chain ring of characteristic
  \(2^s\), \(s\geq2\).
- Every such ring is an integer-ring quotient
  \(\mathcal O_K/(\varpi^L)\), with the exact relation
  \((s-1)e<L\leq se\).
- The diagonal-square predicate, every feasible column count, the minimum
  width and the intrinsic nonzero elementary-divisor count are invariant under
  the quotient isomorphism.
- In the complete-table input model, the exact minimum factor is uniformly
  computable without recovering a DVR presentation.
- A finite DVR tower certificate exists. From complete operation tables it can
  be recovered directly in polynomial time in the explicit table length, and
  the certified jet and local invariant package required by the structural
  constructor can be formed at the same input-model scale.

### 8.2 What remains open or uncertified

1. **Succinct-encoding formation.** Complete tables are now covered. For a
   different, potentially exponentially shorter ring encoding, the access
   operations, promise verification and output format must be fixed before a
   bit bound is meaningful. The table algorithm need not be polynomial in that
   shorter encoding.
2. **Independent and formal certification.** The companion finite-jet audit now
   supplies the connected written proof through good-BONG formation, Beli
   specialization, orbit completeness, arbitrary-rank Smith formation, bounded
   terminal extraction and pullback. That composition still requires independent
   integrated review and is not one kernel-checked local-field theorem.
3. **Complexity preservation across the bridge.** The existential isomorphism
   \(\theta\) preserves the answer exactly, but an efficient algorithm over a
   succinct input must charge the cost of constructing and applying a certified
   presentation.
4. **Formalization.** The quotient bridge and intrinsic chain valuation can be
   formalized without importing a concrete p-adic implementation. Local-field
   classification and Beli's theorems remain external mathematical
   dependencies unless separately formalized.

Accordingly, the strongest defensible maturity statement is:

> The commutative mathematical domain and the DVR-quotient transfer are exact;
> complete operation tables determine a certified DVR jet and all local
> invariant tables effectively, without an oracle; the resulting structural
> constructor is a complete written theorem under the cited local quadratic-form
> results. Complexity for an arbitrary succinct encoding remains a separate,
> model-dependent question.

No noncommutative, canonical-status, priority, full-Lean or uniform-polynomial
claim follows from this note.

## References

1. Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal
   factorization of symmetric matrices over finite chain rings*,
   arXiv:2612.11326v1, 2026. See Lemma 2.4, Remark 1, Proposition 4.4 and
   Theorem 4.10.
2. Constantin N. Beli, *A new approach to classification of integral
   quadratic forms over dyadic local fields*, Transactions of the American
   Mathematical Society 362 (2010), 1599–1617.
3. Constantin N. Beli, *Representations of quadratic lattices over dyadic local
   fields*, arXiv:1905.04552v2, 2022.
4. Jean-Pierre Serre, *Local Fields*, Graduate Texts in Mathematics 67,
   Springer.
5. The Stacks Project, Cohen structure theorem and mixed-characteristic DVR
   material, especially Tags 0328 and 09EL.

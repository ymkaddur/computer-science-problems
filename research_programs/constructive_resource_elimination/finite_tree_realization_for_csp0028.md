# Finite tree certificates for real occupation packets in finite-state entropy testing

10 December 2026.

Status: **WORKING_PROOF**. This note completes the finite-state
stationary-row, transient-occupation, residual, and real-scalar bridge used by
the lower route for [CSP-0028](../../problems/CSP-0028.md). It does not certify
the complete entropy theorem, change the problem status, or replace the
remaining sparse-fibre, entropy, source-alignment, and independent-review
obligations.

## 1. Result and proof boundary

Let a finite randomized machine have symbol-conditioned row-stochastic
matrices \(K_a\), and let

\[
P(p)=\sum_a p_aK_a
\]

be its transition matrix under an iid input law \(p\). On the strictly
positive input simplex, the directed support graph of \(P(p)\) is independent
of \(p\): an entry is positive exactly when at least one corresponding
symbol-conditioned entry is positive. Restrict to the states reachable from
the prescribed initial state and split that common graph into the transient
set \(T\) and its closed irreducible classes \(C_1,\ldots,C_c\).

The earlier finite-packet argument requires two reference objects:

1. a nonnegative row \(x\) satisfying
   \(x=\xi_T+xQ\) on the transient block; and
2. a strictly positive normalized stationary row \(\sigma_j\) on every
   recurrent block \(M_j\).

Both objects exist over the actual real transition matrices by one finite
combinatorial identity: the directed matrix--tree theorem. No rational
approximation, compactness, infinite geometric series, spectral theorem,
Perron--Frobenius theorem, or finite-dimensional rank--nullity argument is
needed. The same finite construction works over every linearly ordered field.

The resulting packet

\[
\pi=(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c),
\qquad
\beta_j=\xi(C_j)+xR_j\mathbf1,
\]

is formed before any limiting argument. For every integer \(H\ge1\), the
finite Cesàro row \(b_H=H^{-1}\sum_{t<H}\xi P^t\) obeys

\[
\|b_H-\pi\|_1\le \frac{D(P)}{H}
\]

with an explicit finite \(D(P)\). This gives the real finite-horizon transfer
needed by the packet-separation proof. The constant may depend badly on the
particular positive input law; no uniform mixing assertion is made or needed.

## 2. Directed tree identities over an ordered field

Fix a linearly ordered field \(K\). All sets and sums below are finite. For a
nonnegative matrix \(A=(A_{ij})\), a directed spanning tree oriented toward a
root \(r\) has one outgoing edge from every vertex other than \(r\), no
outgoing edge from \(r\), and a directed path from every vertex to \(r\). Its
weight is the product of its edge entries. The empty tree on a singleton has
weight one.

For a row-stochastic matrix \(M\), let

\[
\tau_r=\sum_{\mathcal T\to r}\prod_{(i\to j)\in\mathcal T}M_{ij}.
\]

The Markov chain tree identity is

\[
\tau M=\tau. \tag{2.1}
\]

There is a direct weight-preserving proof. A term on the left of the
\(j\)-th coordinate is a tree rooted at \(i\), together with an extra edge
\(i\to j\). Adding that edge creates a unique directed cycle through \(j\).
Delete instead the edge of that cycle leaving \(j\). The result is a tree
rooted at \(j\), together with one selected outgoing edge from \(j\). The
operation is reversible and preserves the product of all edge weights. The
sum of the selected outgoing-edge weights is one, proving (2.1), including
the self-loop case.

Equivalently, \(\tau_r\) is the principal cofactor of \(I-M\) obtained by
deleting row and column \(r\). The cofactor equality is the directed
matrix--tree theorem. It is a polynomial identity with integer coefficients,
so once proved combinatorially it is valid over every commutative ring; the
ordered-field hypothesis is used only for positivity and normalization.

### Theorem 2.1 (finite positive stationary row)

Let \(M\) be a row-stochastic nonnegative matrix on a nonempty finite set. If
its positive-entry graph is strongly connected, then

\[
\sigma_r=\frac{\tau_r}{\sum_k\tau_k}
\]

is a strictly positive stationary probability row.

**Proof.** For each root \(r\), every vertex reaches \(r\). Choose, for every
vertex other than \(r\), the first edge of a shortest path to \(r\). Distance
strictly decreases along the selected edges, so they form a directed spanning
tree toward \(r\). Every selected entry is positive; hence \(\tau_r>0\).
Thus \(\sum_k\tau_k>0\), normalization is legal, and (2.1) gives
\(\sigma M=\sigma\). Strict positivity and total mass one are immediate. \(\square\)

This construction replaces both the compact-simplex Cesàro argument and the
rank--nullity construction of a nonzero fixed row. It also constructs the
positive row directly, so no absolute-value or positive-part repair of a
signed kernel vector is required at this stage.

## 3. Transient occupation from one cemetery tree

Let \(Q\) be a nonnegative substochastic matrix on a finite set \(T\), and put

\[
\ell_i=1-\sum_{j\in T}Q_{ij}\ge0.
\]

Assume that every \(i\in T\) has a path of positive \(Q\)-entries to some
vertex \(r\) with \(\ell_r>0\). A path of length zero is allowed.

Adjoin one cemetery state \(\dagger\) and form the stochastic matrix

\[
\widehat Q=
\begin{pmatrix}
Q&\ell\\
0&1
\end{pmatrix}.
\]

Deleting the cemetery row and column from \(I-\widehat Q\) leaves \(I-Q\).
The directed matrix--tree theorem therefore gives

\[
\det(I-Q)
=\sum_{\mathcal T\to\dagger}
  \prod_{e\in\mathcal T}\widehat Q_e. \tag{3.1}
\]

Every term is nonnegative. At least one is positive: give each transient
vertex its distance to \(\dagger\) in the positive support graph, and choose
one positive outgoing edge that decreases this distance. The chosen edges
form a spanning tree toward \(\dagger\). Consequently

\[
\det(I-Q)>0. \tag{3.2}
\]

In particular, \(I-Q\) is invertible over \(K\). This proves existence of a
signed solution to the occupation equation without an infinite Neumann
series. Nonnegativity and uniqueness follow from the finite obstruction below.

### Lemma 3.1 (subinvariance obstruction)

If \(d\ge0\) and \(d\le dQ\) coordinatewise, then \(d=0\).

**Proof.** Summing coordinates and using row conservation gives

\[
\sum_jd_j
\le \sum_j(dQ)_j
=\sum_i d_i(1-\ell_i)
=\sum_i d_i-\sum_i d_i\ell_i
\le\sum_i d_i.
\]

Every inequality is therefore an equality. The nonnegative coordinate gaps
\((dQ)_j-d_j\) have zero sum, so \(d=dQ\). Also
\(\sum_i d_i\ell_i=0\). If some \(d_i>0\), then along every positive edge
\(i\to j\),

\[
d_j=(dQ)_j\ge d_iQ_{ij}>0.
\]

Following the assumed path reaches a vertex \(r\) with both \(d_r>0\) and
\(\ell_r>0\), contradicting the zero leak sum. \(\square\)

This is the ordered-field form of the rational theorem
[`no_nonzero_subinvariant_with_positive_leak`](../../formalizations/Scientific/Inference/FinitePacketOccupationRatCore.lean),
whose finite-list specialization has a bounded kernel-check receipt.

### Theorem 3.2 (finite occupation existence, positivity, and uniqueness)

For every nonnegative row \(\xi_T\), there is a unique row \(x\ge0\) such
that

\[
x=\xi_T+xQ. \tag{3.3}
\]

For \(T=\varnothing\), this is the unique empty row.

**Proof.** When \(T\ne\varnothing\), (3.2) gives the unique signed solution
\(x=\xi_T(I-Q)^{-1}\). Define the negative part without an absolute-value
operation by

\[
d_i=(-x_i)^+=\max(0,-x_i).
\]

From (3.3), nonnegativity of \(\xi_T\), and \(-x_i\le d_i\),

\[
-x_j=-\xi_{T,j}+\sum_i(-x_i)Q_{ij}
\le\sum_i d_iQ_{ij}.
\]

The right side is nonnegative, hence \(d_j\le(dQ)_j\). Lemma 3.1 gives
\(d=0\), so \(x\ge0\).

For a second solution, the difference \(z\) satisfies \(z=zQ\). Put
\(u=z^+\). Since \(z\le u\),

\[
z_j=(zQ)_j\le(uQ)_j,
\]

and the right side is nonnegative. Thus \(u\le uQ\), so \(u=0\) by
Lemma 3.1 and \(z\le0\). Apply the same argument to \(-z\) to obtain
\(z\ge0\). Therefore \(z=0\). \(\square\)

Only the cofactor identity, finite sums, order, multiplication, and division
by a positive determinant are used. In particular, entrywise positivity of
\((I-Q)^{-1}\), an all-minors forest theorem, and convergence of
\(\sum_{t\ge0}Q^t\) are unnecessary dependencies.

## 4. The exact finite packet

Write a finite stochastic matrix in the support-graph block form

\[
P=
\begin{pmatrix}
Q&R_1&\cdots&R_c\\
0&M_1&&0\\
\vdots&&\ddots&\\
0&0&&M_c
\end{pmatrix}, \tag{4.1}
\]

where the \(M_j\) are nonempty irreducible stochastic blocks. Let \(x\) be
the row from Theorem 3.2, and let \(\sigma_j\) be the tree row from
Theorem 2.1. Define

\[
\beta_j=\xi(C_j)+xR_j\mathbf1,
\qquad
\pi=(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c). \tag{4.2}
\]

The occupation equation and row conservation imply

\[
\sum_jxR_j\mathbf1=\xi_T\mathbf1,
\qquad
\sum_j\beta_j=1. \tag{4.3}
\]

Indeed, multiply (3.3) by \(\mathbf1\) and compare it with
\(Q\mathbf1+\sum_jR_j\mathbf1=\mathbf1\).

Put

\[
v_t=\sum_{k=0}^{t-1}\xi_TQ^k,
\qquad v_0=0.
\]

Induction on \(t\) gives the exact finite identity

\[
v_t+xQ^t=x. \tag{4.4}
\]

For the actual state law \(\mu_t=\xi P^t\), block multiplication gives

\[
\mu_t|_T=\xi_TQ^t,
\qquad
\mu_t(C_j)=\xi(C_j)+v_tR_j\mathbf1. \tag{4.5}
\]

Consequently, for every finite \(t\),

\[
0\le\beta_j-\mu_t(C_j),
\qquad
\sum_j\bigl(\beta_j-\mu_t(C_j)\bigr)=\mu_t(T). \tag{4.6}
\]

Let \(X=x\mathbf1\), and for an integer \(H\ge1\) let
\(b_H=H^{-1}\sum_{t<H}\mu_t\). Summing the transient rows in (4.5) gives

\[
b_H(T)=\frac{v_H\mathbf1}{H}\le\frac XH, \tag{4.7}
\]

and averaging (4.6) gives

\[
\sum_j\left|\beta_j-b_H(C_j)\right|
=b_H(T)\le\frac XH. \tag{4.8}
\]

These are finite identities and inequalities. No identification of \(x\) with
an infinite expected-visit series is required.

## 5. Residual control with an exact finite recurrence

Let \(M\) be an irreducible stochastic matrix on a class \(C\) of size
\(m\), and let \(\sigma>0\) be its stationary probability row. Define the
time-reversed stochastic matrix

\[
W_{ji}=\frac{\sigma_iM_{ij}}{\sigma_j}. \tag{5.1}
\]

Its rows sum to one, and its positive graph is the reversal of the positive
graph of \(M\). Put

\[
\gamma=\min\{W_{ji}:W_{ji}>0\}\in(0,1],
\qquad \ell=m-1. \tag{5.2}
\]

For \(\gamma>0\), define the exact amplification recurrence

\[
A_\gamma(0)=0,
\qquad
A_\gamma(k+1)=\frac{A_\gamma(k)+1}{\gamma}. \tag{5.3}
\]

Thus

\[
A_\gamma(k)=\sum_{h=1}^k\gamma^{-h}
\le k\gamma^{-k}
\le \ell\gamma^{-\ell}
\quad(0\le k\le\ell), \tag{5.4}
\]

where the final expression is zero when \(\ell=0\).

### Theorem 5.1 (ordered residual envelope)

Let \(v\) be any signed row on \(C\), let \(r=v-vM\), and suppose
\(\eta\ge0\) satisfies

\[
r_j\le\eta\sigma_j\qquad(j\in C). \tag{5.5}
\]

Writing \(c=v\mathbf1\), every coordinate satisfies

\[
-A_\gamma(\ell)\eta\,\sigma_i
\le v_i-c\sigma_i
\le A_\gamma(\ell)\eta\,\sigma_i. \tag{5.6}
\]

Over \(\mathbb R\), this implies the sharper norm bound

\[
\|v-c\sigma\|_1\le A_\gamma(\ell)\eta. \tag{5.7}
\]

**Proof.** Put \(f_i=v_i/\sigma_i\), choose \(q\) with
\(f_q=A=\max_i f_i\), and set \(d_i=A-f_i\ge0\). From (5.1),

\[
\sum_iW_{ji}d_i
=d_j+\frac{r_j}{\sigma_j}
\le d_j+\eta. \tag{5.8}
\]

For every original support edge \(i\to j\), one has
\(W_{ji}\ge\gamma\), and hence

\[
d_i\le\frac{d_j+\eta}{\gamma}. \tag{5.9}
\]

Every \(i\) has a simple path to \(q\) of length at most \(m-1\).
Propagating (5.9) backwards from \(d_q=0\) along that path gives

\[
0\le d_i\le A_\gamma(\ell)\eta=:D. \tag{5.10}
\]

The required bounded simple paths and abstract monotone propagation are the
content of the kernel-checked
[`FiniteReachability`](../../formalizations/Scientific/Inference/FiniteReachability.lean)
module.

Since \(\sum_i\sigma_i=1\),

\[
c=\sum_i\sigma_if_i
=A-\overline d,
\qquad
\overline d=\sum_i\sigma_id_i\in[0,D].
\]

Therefore

\[
v_i-c\sigma_i=\sigma_i(\overline d-d_i),
\]

and both \(\overline d\) and \(d_i\) lie in \([0,D]\). This proves (5.6).
Over the reals,

\[
\sum_i|v_i-c\sigma_i|
=\sum_i\sigma_i|\overline d-d_i|
\le D\sum_i\sigma_i=D,
\]

which proves (5.7). \(\square\)

The last argument removes a possible factor two from a coarser triangle
inequality: the normalized residual row is controlled by the width of one
finite interval, not by twice its distance from an endpoint.

Taking \(r=0\) and \(\eta=0\) in Theorem 5.1 shows that every signed
invariant row \(v=vM\) is exactly \((v\mathbf1)\sigma\). In particular,
\(\sigma\) is the unique stationary probability row. Thus the same finite
residual proof supplies uniqueness; no separate irreducible-chain limit or
rank theorem is needed.

### Corollary 5.2 (finite packet residual bound)

For the block matrix (4.1), define

\[
B_j=\frac{A_{\gamma_j}(|C_j|-1)}{(\sigma_j)_{\min}}, \tag{5.11}
\]

where \(B_j=0\) for a singleton class. Then

\[
\|b_H-\pi\|_1
\le
\frac{2X+(X+1)\sum_jB_j}{H}. \tag{5.12}
\]

Write

\[
D(P)=2X+(X+1)\sum_jB_j. \tag{5.12a}
\]

The notation records the dependence of the residual constants on the
particular positive transition matrix; the packet \(\pi\) itself can remain
common across an affine chart.

In particular the earlier displayed constant follows from

\[
B_j\le
\frac{(|C_j|-1)\gamma_j^{-(|C_j|-1)}}{(\sigma_j)_{\min}}. \tag{5.13}
\]

**Proof.** Telescoping gives

\[
b_HP-b_H=\frac{\mu_H-\xi}{H}.
\]

For \(w_j=b_H|_{C_j}\), rearranging the \(C_j\)-block yields

\[
r_j:=w_j-w_jM_j
=b_H|_TR_j+\frac{\xi|_{C_j}-\mu_H|_{C_j}}{H}. \tag{5.14}
\]

Every coordinate of the first term is at most \(b_H(T)\le X/H\), and
every coordinate of the signed probability difference in the second term is
at most \(1/H\). Hence

\[
(r_j)_k\le\frac{X+1}{H}
\le\frac{X+1}{H(\sigma_j)_{\min}}(\sigma_j)_k. \tag{5.15}
\]

Theorem 5.1 gives

\[
\|w_j-b_H(C_j)\sigma_j\|_1
\le\frac{(X+1)B_j}{H}. \tag{5.16}
\]

The transient contribution is at most \(X/H\). Replacing each
\(b_H(C_j)\) by \(\beta_j\) costs, after summing classes, another
\(b_H(T)\le X/H\) by (4.8). Summing (5.16) proves (5.12). \(\square\)

## 6. The real affine chart

Return to the actual machine matrices \(K_a\in\mathbb R^{U\times U}\) and
fix a strictly positive reference input \(p^0\). Form \(x\) and the
\(\sigma_j\) by Theorems 3.2 and 2.1 at \(p^0\). Choose one representative
\(r_j\in C_j\), and designate \(C_c\) as the class whose exit coordinate is
omitted.

For each input symbol \(a\), use the following affine features:

1. for every transient target \(k\in T\),
   \[
   F_k(a)=\sum_{i\in T}x_iK_a(i,k);
   \]
2. for every \(j<c\),
   \[
   G_j(a)=\sum_{i\in T}\sum_{k\in C_j}x_iK_a(i,k);
   \]
3. for every \(j\) and every \(k\in C_j\setminus\{r_j\}\),
   \[
   H_{j,k}(a)=\sum_{i\in C_j}(\sigma_j)_iK_a(i,k).
   \]

Their number is

\[
|T|+(c-1)+\sum_j(|C_j|-1)=|U|-1. \tag{6.1}
\]

Let \(p\) be any strictly positive normalized law whose expectations of all
these features equal their expectations at \(p^0\). Then:

* the support graph and its block partition are unchanged;
* the \(F_k\) equations give \(x=\xi_T+xQ(p)\);
* the \(G_j\) equations preserve the first \(c-1\) class fluxes, and the last
  follows from row conservation and the occupation equation;
* the \(H_{j,k}\) equations preserve every nonrepresentative stationary
  coordinate, and the representative coordinate follows by summing the
  stochastic rows;
* therefore the same \(x\), \(\beta_j\), \(\sigma_j\), and \(\pi\) form a
  finite packet for \(P(p)\).

The candidate occupation row is automatically the unique nonnegative
occupation row by Theorem 3.2. The candidate recurrent rows remain strictly
positive because they are the fixed reference rows, and they remain
stationary by the feature equations. Corollary 5.2 applies separately at
every such \(p\). The constants \(\gamma_j(p)\), \(B_j(p)\), and \(D(P(p))\)
may vary with \(p\); only the packet \(\pi\) is common.

### Corollary 6.1 (direct transfer to arbitrary real transition data)

The finite-packet stationary, occupation, class-mass, and residual conclusions
used by the CSP-0028 lower route hold for arbitrary real-valued randomized
transition matrices in the original machine model. The rational modules are
finite-algebra audits of constituent arguments; no density, approximation, or
continuity step transfers those rational theorems to \(\mathbb R\). The
transfer is instead the direct specialization \(K=\mathbb R\) of the finite
ordered-field proofs above.

## 7. One finite-horizon decision contradiction

Suppose two strictly positive laws \(p^0,p^1\) lie in the same chart and are
assigned opposite correct binary decisions. Let \(A\) be the set of states
declaring the \(p^0\) hypothesis, and assume the ordinary-time limsup error is
at most \(\delta<1/2\) under each law. For any \(\zeta>0\), there are finite
cutoffs \(T_0,T_1\) such that the corresponding error probabilities are at
most \(\delta+\zeta\) at every time beyond the cutoff. Therefore, for every
integer \(H\ge\max(1,T_0,T_1)\),

\[
b_H^0(A)-b_H^1(A)
\ge 1-2\delta-2\zeta-\frac{T_0+T_1}{H}. \tag{7.1}
\]

The common packet and (5.12) give

\[
|b_H^0(A)-b_H^1(A)|
\le\frac{D(P(p^0))+D(P(p^1))}{H}. \tag{7.2}
\]

Choose \(\zeta=(1-2\delta)/4\). Any integer satisfying

\[
H>\frac{2\bigl(T_0+T_1+D(P(p^0))+D(P(p^1))\bigr)}{1-2\delta} \tag{7.3}
\]

contradicts (7.1)--(7.2). This is the only Archimedean selection in the
packet argument. There is no appeal to convergence of the state law, a
general finite Markov-chain limit theorem, or a uniform mixing time.

Combining this real packet theorem with the existing fixed-atom sparse fibre
and positive entropy alternative yields the same proposed finite-\(n\) lower
bound

\[
S\ge(n-1)2^{-\varepsilon/w},
\qquad
h_2(w)+w\log_2(n-1)=\alpha\log_2n, \tag{7.4}
\]

without changing the original CSP-0028 statement. This note establishes the
finite-state real packet implication used in that composition; it does not by
itself verify the sparse support or entropy inequalities in (7.4).

## 8. Dependency reduction and verification boundary

The finite-tree route removes the following proof dependencies from the
stationary/occupation/residual bridge:

| Earlier dependency | Finite replacement |
|---|---|
| compactness and a convergent Cesàro subsequence for stationary existence | positive directed tree weights |
| rank--nullity or surjectivity of \(I-Q\) | the positive cemetery cofactor \(\det(I-Q)\) |
| convergence of \(\sum_{t\ge0}Q^t\) | one finite linear solution plus the subinvariance obstruction |
| vector absolute values for positivity and uniqueness | coordinatewise positive parts |
| rational-to-real approximation | direct ordered-field specialization |
| spectral gap or aperiodicity | bounded simple paths and the exact recurrence \(A_\gamma\) |
| a general limiting-law theorem | the finite inequality \(\|b_H-\pi\|_1\le D(P)/H\) |

The indispensable new mathematical dependency is the classical directed
matrix--tree identity. A concise source is V. Anantharam and P. Tsoucas,
“A proof of the Markov chain tree theorem,” *Statistics & Probability
Letters* 8 (1989), 189--192, DOI 10.1016/0167-7152(89)90016-3.

The following local components already have bounded kernel evidence:

* finite support paths, loop erasure, and uniform path propagation in
  [`FiniteReachability.lean`](../../formalizations/Scientific/Inference/FiniteReachability.lean);
* finite-list sum interchange in
  [`FinitePacketListSumCore.lean`](../../formalizations/Scientific/Inference/FinitePacketListSumCore.lean);
* the rational finite-list instance and order auxiliaries in
  [`FinitePacketRatCore.lean`](../../formalizations/Scientific/Inference/FinitePacketRatCore.lean)
  and
  [`FinitePacketRatAbsCore.lean`](../../formalizations/Scientific/Inference/FinitePacketRatAbsCore.lean);
* the rational subinvariance, positive-path, and positive-leak obstruction in
  [`FinitePacketOccupationRatCore.lean`](../../formalizations/Scientific/Inference/FinitePacketOccupationRatCore.lean).

The adjacent receipts and logs identify the exact checked sources. Those
rational checks do not certify the real theorem. The directed tree cofactor,
its ordered-field specialization, and the complete chart composition remain
written mathematics pending an independent review and a bounded formal
implementation. The exact CSP-0028 problem status therefore remains
unchanged.

This note refines the finite algebraic route in
[`finite_horizon_packet_separation.md`](finite_horizon_packet_separation.md)
and the complete working argument in
[`sparse_indistinguishability_and_entropy_thresholds.md`](sparse_indistinguishability_and_entropy_thresholds.md).
It is one dependency-reduced proof of their real finite-packet layer, not a
separate problem resolution.

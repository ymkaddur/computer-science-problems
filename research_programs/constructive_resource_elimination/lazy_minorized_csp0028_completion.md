# Lazy minorization, finite packets, and the complete real lower composition for CSP-0028

10 December 2026.

Status: **WORKING_PROOF**. This note gives a single end-to-end written lower
composition for [CSP-0028](../../problems/CSP-0028.md), preserving the original
fixed-initial, homogeneous, one-iid-symbol-per-update, ordinary-time limsup
contract. It integrates the directed-tree finite packet developed in
[`finite_tree_realization_for_csp0028.md`](finite_tree_realization_for_csp0028.md)
with the reader-specific Poisson refinement introduced in
[`finite_reader_poisson_certificate.md`](finite_reader_poisson_certificate.md).
The new proof uses lazification and a uniform minorization on the protected
positive segment. This makes the directed cofactor and finite-dimensional
rank--nullity arguments optional for the principal real theorem, while retaining
the tree route as an exact ordered-field certificate.

The complete mathematical implication below is written, not end-to-end
kernel-verified. Exact verified components and remaining formal obligations are
listed in Sections 10--11. No problem-status change, external submission,
priority certification, or independent review is asserted.

## 1. Protected statement

Fix

\[
0<\alpha<1,\qquad \varepsilon>0,\qquad 0<\delta<\frac12,
\qquad n\ge2.
\]

A machine has a predetermined initial state, a finite state set, a fixed binary
decision attached to every state, and a time-homogeneous randomized transition
that consumes exactly one fresh iid input symbol per update. Program randomness
is absorbed into the symbol-conditioned stochastic matrices. For an input law
\(p\), let \(M_t\) be the state after \(t\) ordinary updates. The required risk
is the original pointwise ordinary-time contract

\[
\sup_{p\text{ in either promise}}
\limsup_{t\to\infty}\Pr_p\{\text{wrong decision at }t\}\le\delta. \tag{1.1}
\]

Let \(S^*(n;\alpha,\varepsilon,\delta)\) be the least state count. Put
\(N=n-1\). There is a unique

\[
w_n\in\left(0,\frac{N}{N+1}\right)
\]

satisfying

\[
h_2(w_n)+w_n\log_2N=\alpha\log_2n.                    \tag{1.2}
\]

For \(n=2\), \(N=1\) and the displayed equation is interpreted with
\(\log_2 1=0\).

### Main written theorem

Every machine satisfying (1.1) obeys

\[
\boxed{
S^*(n;\alpha,\varepsilon,\delta)
\ge N\,2^{-\varepsilon/w_n}.}                         \tag{1.3}
\]

Consequently, for fixed \(\alpha,\varepsilon,\delta\), the lower bound is
\(\Omega(n)\). Together with the separately attributed reverse-hierarchical
upper construction, this gives the working order \(\Theta(n)\).

The proof below establishes the lower implication without assuming global
irreducibility, aperiodicity, a spectral gap, uniform mixing over the whole
positive simplex, rational transition probabilities, a stopping-time output
contract, or equality of the individual-time state laws.

## 2. Common support graph and block form

Let \(K_a(i,j)\) be the conditional probability of state transition
\(i\to j\) when the next input symbol is \(a\). For an input law \(p\),

\[
P(p)=\sum_a p_aK_a.                                    \tag{2.1}
\]

Fix a strictly positive reference input \(p^0\). For every strictly positive
\(p\),

\[
P(p)_{ij}>0
\quad\Longleftrightarrow\quad
K_a(i,j)>0\text{ for some }a.                          \tag{2.2}
\]

Thus all positive inputs have the same support graph. Restrict to the states
reachable from the prescribed initial state in this graph. This restriction is
closed under every \(K_a\), preserves every actual state law, and has size
\(s\le S\).

Split the reachable graph into its transient vertices \(T\) and terminal
communicating classes \(C_1,\ldots,C_c\). Every class is nonempty and strongly
connected; periodicity is allowed. In this common ordering,

\[
P(p)=
\begin{pmatrix}
Q(p)&R_1(p)&\cdots&R_c(p)\\
0&M_1(p)&&0\\
\vdots&&\ddots&\\
0&0&&M_c(p)
\end{pmatrix}.                                         \tag{2.3}
\]

The graph decomposition and exact terminal-class enumeration are already
covered by the checked finite graph sources. No numerical SCC hypothesis is
added to the theorem.

## 3. Uniform domination on the protected segment

The sparse-fibre construction will produce a boundary law \(q\) and then a
strictly positive alternative of the form

\[
p_\lambda=\lambda p^0+(1-\lambda)q,
\qquad 0<\lambda\le\frac12.                            \tag{3.1}
\]

For every \(u\in[\lambda,1]\), set

\[
p_u=u p^0+(1-u)q.                                      \tag{3.2}
\]

Because all symbol-conditioned entries are nonnegative,

\[
P(p_u)\ge\lambda P(p^0)                               \tag{3.3}
\]

entrywise on the entire segment. This is the uniform minorization input. It is
not an extra assumption: \(\lambda\) is the positive dyadic coefficient later
selected by the entropy argument.

There is no circularity in the order of construction. The reference
stationary and occupation rows are first formed by the same arguments with
minorization coefficient \(c=1\), which depends only on \(p^0\). Those rows
define the chart and hence the sparse endpoint \(q\). After the entropy step
selects \(\lambda>0\), the arguments are applied again with \(c=\lambda\) to
obtain constants uniform on the whole segment (3.2). Sections 4--5 therefore
write \(c\in(0,1]\) for any domination \(P(p)\ge cP(p^0)\): use \(c=1\)
for reference formation and \(c=\lambda\) for the protected segment.

Lazification is used only inside the proof. It does not modify the machine or
its state count. For a recurrent block and a transient block respectively put

\[
L_j(u)=\frac{I+M_j(p_u)}2,
\qquad
\widetilde Q(u)=\frac{I+Q(p_u)}2.                      \tag{3.4}
\]

The stationary rows of \(L_j(u)\) and \(M_j(p_u)\) are identical, since

\[
\sigma L_j(u)=\sigma
\quad\Longleftrightarrow\quad
\sigma M_j(p_u)=\sigma.                                \tag{3.5}
\]

Likewise,

\[
I-\widetilde Q(u)=\frac{I-Q(p_u)}2.                    \tag{3.6}
\]

This elementary identity transfers the lazy occupation solution back to the
ordinary transition block with an exact factor two.

## 4. Stationary rows by lazy minorization

Fix one class \(C_j\) of size \(m_j\). If \(m_j=1\), its only stochastic block
is \([1]\); take \(r_j=0\), \(\omega_j(c)=1\) for every \(c\), and its unique
stationary row.
Assume \(m_j\ge2\), and put

\[
r_j=m_j-1,
\qquad
\rho_j=\min\{M_j(p^0)_{ab}:M_j(p^0)_{ab}>0\}>0.         \tag{4.1}
\]

For any ordered pair \(a,b\in C_j\), choose a simple positive reference path
from \(a\) to \(b\). Its length is at most \(r_j\). For a candidate block
\(M_j(p)\ge cM_j(p^0)\), write \(L_j(p)=(I+M_j(p))/2\). Every selected path
edge in this lazy kernel has probability at least

\[
\frac{c\rho_j}{2},                                      \tag{4.2}
\]

by the stated domination, while every lazy self-loop has probability at least
\(1/2\), hence also at least \(c\rho_j/2\). Pad the path at its endpoint to exactly
\(r_j\) steps. Therefore

\[
L_j(p)^{r_j}(a,b)
\ge\theta_j(c):=\left(\frac{c\rho_j}{2}\right)^{r_j}.  \tag{4.3}
\]

Let \(\nu_j\) be uniform on \(C_j\), and define

\[
\omega_j(c)=m_j\theta_j(c).                            \tag{4.4}
\]

Since every row of \(L_j(p)^{r_j}\) sums to one,
\(0<\omega_j(c)\le1\), and

\[
L_j(p)^{r_j}(a,\cdot)\ge\omega_j(c)\nu_j(\cdot)        \tag{4.5}
\]

whenever the block dominates its reference by \(c\). If
\(\omega_j(c)<1\), define

\[
D_j(p)=
\frac{L_j(p)^{r_j}-\omega_j(c)\mathbf1\nu_j}
     {1-\omega_j(c)}.
\]

This matrix is stochastic. If \(\omega_j(c)=1\), the lower bound and row sums
force \(L_j(p)^{r_j}=\mathbf1\nu_j\); choose any stochastic \(D_j(p)\). In
both cases write

\[
L_j(p)^{r_j}
=\omega_j(c)\mathbf1\nu_j+(1-\omega_j(c))D_j(p),       \tag{4.6}
\]

If a signed row \(z\) has total zero, then

\[
zL_j(p)^{r_j}=(1-\omega_j(c))zD_j(p),
\qquad
\|zL_j(p)^{r_j}\|_1
\le(1-\omega_j(c))\|z\|_1.                            \tag{4.7}
\]

The exact finite zero-mass factorization and rational \(L^1\) contraction are
kernel-verified in
[`FinitePacketRatPoissonDoeblin.lean`](../../formalizations/Scientific/Inference/FinitePacketRatPoissonDoeblin.lean).

### 4.1 Existence, positivity, and uniqueness

For reference formation take \(p=p^0\) and \(c=1\). Start from any probability
row \(v\) on \(C_j\). Equation (4.7)
makes \(vL_j(p^0)^{kr_j}\) a Cauchy sequence. Its real limit \(\sigma_j\) is the
unique probability row fixed by \(L_j(p^0)^{r_j}\). The row
\(\sigma_jL_j(p^0)\)
is another such fixed row, so uniqueness gives

\[
\sigma_jL_j(p^0)=\sigma_j.
\]

By (3.5), \(\sigma_jM_j(p^0)=\sigma_j\). Moreover (4.5) gives

\[
\sigma_j=\sigma_jL_j(p^0)^{r_j}\ge\omega_j(1)\nu_j,
\]

so every coordinate is strictly positive. Equation (4.7) also proves
uniqueness of the normalized stationary row, including periodic classes.

This supplies existence and strict positivity over the actual real matrices
without compactness, a convergent subsequence, Perron--Frobenius, rank--nullity,
or a directed cofactor.

### 4.2 Complementary tree certificate

The directed-tree route remains useful. Its positive root weights construct
the same \(\sigma_j\) by a finite polynomial formula over any linearly ordered
field. The lazy and tree rows coincide by uniqueness. Thus:

* the lazy route is the dependency-minimal principal real proof and supplies
  uniform contraction and Poisson bounds;
* the tree route is a finite algebraic certificate, avoids real completeness,
  and remains preferable for exact symbolic formation or future ordered-field
  formalization.

Neither route weakens the original machine model.

## 5. Transient occupation by lazy escape

Assume \(T\ne\varnothing\), and write \(t=|T|\). At the reference input, every
transient state has a simple positive path inside \(T\) to a state with positive
one-step exit

\[
\ell_i^0=1-\sum_{k\in T}Q(p^0)_{ik}>0.                 \tag{5.1}
\]

Choose one such path per state. It has at most \(t-1\) transient edges. Let
\(\rho_T>0\) be the minimum of all chosen positive transient-edge entries and
all chosen positive exits. For any block satisfying
\(Q(p)\ge cQ(p^0)\) and \(\ell(p)\ge c\ell(p^0)\), the lazy transient chain
has chosen edge probabilities at least \(c\rho_T/2\), lazy self-loops at least
\(1/2\), and cemetery exit probability \(\ell_i(p)/2\). Pad each chosen path
at its final transient state and exit on the last of exactly \(t\) lazy steps.
Hence

\[
\eta_T(c):=\left(\frac{c\rho_T}{2}\right)^t>0,
\qquad
\widetilde Q(p)^t\mathbf1\le(1-\eta_T(c))\mathbf1.     \tag{5.2}
\]

Consequently the nonnegative series

\[
y(p)=\sum_{k\ge0}\xi_T\widetilde Q(p)^k               \tag{5.3}
\]

converges absolutely. With \(c=\lambda\), the convergence and bounds are
uniform for \(u\in[\lambda,1]\). It satisfies

\[
y(p)=\xi_T+y(p)\widetilde Q(p).                        \tag{5.4}
\]

By (3.6),

\[
x(p):=\frac12y(p)                                      \tag{5.5}
\]

is a nonnegative solution of

\[
x(p)=\xi_T+x(p)Q(p).                                   \tag{5.6}
\]

It is unique: if \(z=zQ(p)\), then \(z=z\widetilde Q(p)\). Nonnegativity and
(5.2) give

\[
\|z\widetilde Q(p)^t\|_1
\le\sum_i|z_i|\sum_k\widetilde Q(p)^t_{ik}
\le(1-\eta_T(c))\|z\|_1.                              \tag{5.7}
\]

Iterating while \(z=z\widetilde Q(p)^{kt}\) forces \(z=0\). The same block
bound gives the explicit estimate

\[
X(p):=x(p)\mathbf1\le\frac{t}{2\eta_T(c)}.             \tag{5.8}
\]

For \(T=\varnothing\), take the unique empty occupation row and \(X=0\).

This route removes the directed cemetery cofactor from the principal real
proof. The cofactor theorem remains a complementary finite certificate of
\(\det(I-Q)>0\) over ordered fields, and the positive-part obstruction remains
a checked rational audit of uniqueness. No earlier result is discarded.

## 6. The affine packet and sparse tail fibre

At the reference input, form the occupation row \(x=x(p^0)\) with \(c=1\) and
the positive stationary rows \(\sigma_j\). Choose one representative
\(r_j\in C_j\), and
designate one class \(C_c\) whose total exit feature is omitted. For every
input symbol \(a\), use the features

\[
F_k(a)=\sum_{i\in T}x_iK_a(i,k)
\quad(k\in T),                                         \tag{6.1}
\]

\[
G_j(a)=\sum_{i\in T}\sum_{k\in C_j}x_iK_a(i,k)
\quad(1\le j<c),                                       \tag{6.2}
\]

and

\[
H_{j,k}(a)=\sum_{i\in C_j}(\sigma_j)_iK_a(i,k)
\quad(k\in C_j\setminus\{r_j\}).                     \tag{6.3}
\]

Their number is exactly

\[
|T|+(c-1)+\sum_j(|C_j|-1)=s-1.                        \tag{6.4}
\]

Let \(\mathcal F\) be the normalized nonnegative input fibre on which the
expectation of every feature equals its expectation at \(p^0\). At every
strictly positive point of \(\mathcal F\):

\[
c(p):=\min_a\frac{p_a}{p_a^0}>0,
\qquad
P(p)\ge c(p)P(p^0).                                   \tag{6.5}
\]

Normalization gives \(c(p)\le1\), because all ratios cannot be strictly
larger than one. Thus this coefficient lies in the range used in Sections
4--5.

Thus Sections 4--5 apply to every positive fibre point, not only to the final
two-law segment. In particular:

1. the support graph and block partition are unchanged;
2. equations (6.1) give \(x=\xi_T+xQ(p)\); uniqueness from Section 5 makes it
   the actual nonnegative occupation row;
3. equations (6.2) preserve the first \(c-1\) class exit masses; the last one
   follows from row conservation and the occupation equation;
4. equations (6.3) preserve every nonrepresentative stationary coordinate;
   the omitted coordinate follows by summing the stochastic rows;
5. the fixed \(\sigma_j\) remain stationary, positive, and normalized; lazy
   minorization proves uniqueness.

Define

\[
\beta_j=\xi(C_j)+xR_j(p)\mathbf1.                      \tag{6.6}
\]

The values \(x,\beta_j,\sigma_j\) are common throughout the positive fibre.

### 6.1 Sparse endpoint on the fixed-atom slice

Take

\[
p^0=\left(1-w_n,\frac{w_n}{N},\ldots,\frac{w_n}{N}\right). \tag{6.7}
\]

Restrict the fibre to laws \(p=(1-w_n,w_n\rho)\). Subtracting the fixed first
atom's contribution and dividing by \(w_n>0\) turns the same at most \(s-1\)
features into affine equations on the tail probability row \(\rho\).

Append normalization. The augmented tail feature columns lie in a real vector
space of dimension at most \(s\). Starting from the uniform tail, if a feasible
row has more than \(s\) positive coordinates, the columns indexed by its support
are linearly dependent. Choose a nonzero dependence \(h\). The normalization
coordinate gives \(\sum_i h_i=0\), so \(h\) has both signs. The step

\[
\tau=\min_{h_i<0}\frac{\rho_i}{-h_i}>0,
\qquad
\rho' = \rho+\tau h                                  \tag{6.8}
\]

preserves every equation and nonnegativity, leaves old zero coordinates zero,
and creates a new zero. Finite iteration gives a tail law \(\rho_*\) with

\[
1\le |\operatorname{supp}\rho_*|=:m\le s\le S.        \tag{6.9}
\]

This is the complete real sparse-fibre argument. It does not assume a supplied
null direction, a generic-rank condition, or rational coefficients.

For \(0<\lambda\le1/2\), put

\[
\rho_\lambda=(1-\lambda)\rho_*+\lambda u_N,
\qquad
p_\lambda=(1-w_n,w_n\rho_\lambda).                    \tag{6.10}
\]

Then \(p_\lambda=\lambda p^0+(1-\lambda)q\), where
\(q=(1-w_n,w_n\rho_*)\). It is strictly positive, lies in the same fibre, and
is precisely the endpoint segment used in Sections 3--5.

## 7. Real entropy separation

The function

\[
f_n(w)=h_2(w)+w\log_2N                              \tag{7.1}
\]

is continuous on \([0,N/(N+1)]\), with endpoint values \(0\) and
\(\log_2n\). On the interior,

\[
f_n'(w)=\log_2\frac{N(1-w)}w>0.                       \tag{7.2}
\]

This proves existence and uniqueness in (1.2). The reference law (6.7) lies on
the equality promise.

For a fixed first atom,

\[
H(1-w,w\rho)=h_2(w)+wH(\rho).                         \tag{7.3}
\]

Since \(\rho_*\) has support \(m\le S\), Jensen's inequality gives

\[
H(\rho_*)\le\log_2m\le\log_2S.                       \tag{7.4}
\]

Introduce a Bernoulli selector only for the entropy calculation of (6.10). The
chain rule and nonnegativity of conditional entropy give the exact real bound

\[
H(\rho_\lambda)
\le h_2(\lambda)+(1-\lambda)H(\rho_*)
                 +\lambda\log_2N.                    \tag{7.5}
\]

Therefore, with

\[
L=\log_2\frac NS,
\]

\[
H(p^0)-H(p_\lambda)
\ge w_n\bigl((1-\lambda)L-h_2(\lambda)\bigr).          \tag{7.6}
\]

Assume for contradiction that

\[
S<N2^{-\varepsilon/w_n}.                              \tag{7.7}
\]

Then \(L>\varepsilon/w_n\). For \(\lambda=2^{-k}\), \(k\ge1\),

\[
h_2(2^{-k})\le(k+2)2^{-k}.                            \tag{7.8}
\]

Indeed, in natural logarithms
\(-(1-\lambda)\ln(1-\lambda)\le\lambda\), while
\(-\lambda\ln\lambda=k\lambda\ln2\), and
\(1/\ln2<2\). Since \(2^{-k}(L+k+2)\to0\), choose \(k\ge1\) such that

\[
2^{-k}(L+k+2)<L-\varepsilon/w_n.                      \tag{7.9}
\]

Equations (7.6)--(7.9) yield

\[
H(p_\lambda)<\alpha\log_2n-\varepsilon.               \tag{7.10}
\]

Thus the strictly positive law \(p_\lambda\) lies in the alternative promise
while sharing the complete finite packet with the null law \(p^0\).

## 8. Uniform lazy Poisson certificates

Let \(g\in\{0,1\}^s\) indicate the machine states declaring the equality
hypothesis. For class \(C_j\), define

\[
a_j=\sigma_jg_j,
\qquad
\Pi_g=\sum_j\beta_ja_j.                               \tag{8.1}
\]

For each \(u\in[\lambda,1]\), put

\[
f_j=g_j-a_j\mathbf1.                                  \tag{8.2}
\]

Then \(\sigma_jf_j=0\). From now on take \(c=\lambda\) in Section 4 and
abbreviate \(\omega_j=\omega_j(\lambda)\). For \(m_j\ge2\), define the
absolutely convergent
series

\[
H_j(u)=\sum_{k\ge0}L_j(u)^kf_j.                       \tag{8.3}
\]

The Doeblin contraction (4.7), together with oscillation nonexpansiveness of a
stochastic kernel, gives

\[
\operatorname{osc}(L_j(u)^{qr_j+r}f_j)
\le(1-\omega_j)^q\operatorname{osc}(g_j)
\quad(0\le r<r_j).                                    \tag{8.4}
\]

Because every term has zero \(\sigma_j\)-mean, its supremum norm is at most its
oscillation. Hence (8.3) converges coordinatewise and

\[
\operatorname{osc}H_j(u)
\le\frac{r_j}{\omega_j}\operatorname{osc}(g_j).        \tag{8.5}
\]

Telescoping gives

\[
(I-L_j(u))H_j(u)=f_j.                                 \tag{8.6}
\]

Set

\[
h_j(u)=\frac12H_j(u).                                 \tag{8.7}
\]

Using \(I-L_j(u)=(I-M_j(p_u))/2\),

\[
(I-M_j(p_u))h_j(u)=g_j-a_j\mathbf1.                   \tag{8.8}
\]

For a singleton class take \(h_j=0\). Define the shift-invariant half-span

\[
\kappa_j(u)=\frac12\operatorname{osc}h_j(u).           \tag{8.9}
\]

Since \(g\) is binary,

\[
\kappa_j(u)
\le\frac{r_j}{4\omega_j}\operatorname{osc}(g_j)
\le\frac{r_j}{4\omega_j}.                             \tag{8.10}
\]

Thus

\[
\bar\kappa=\max_j\frac{r_j}{4\omega_j}                \tag{8.11}
\]

is a single finite Poisson bound valid for the entire protected segment. This
strengthens the existence-only Poisson certificate: no finite-dimensional
duality, grounded determinant, reverse-chain minimum edge, minimum stationary
coordinate, or candidate-specific linear solve is needed in the final reader
argument.

The exact finite pairing

\[
v g_j-a_jv\mathbf1=(v-vM_j)h_j                       \tag{8.12}
\]

is the Poisson identity formalized over rational finite lists in
`FinitePacketRatPoissonDoeblin.poisson_pairing_identity`.

### 8.1 Global harmonic--Poisson compression

The classwise certificate is modular, but the final binary reader can be
compressed further. This is the global harmonic--Poisson mechanism developed
by B5 in the exact source
`harmonic_poisson_reader_certificate.md`, SHA-256
`0d93aaffbbaa52fd96c80eb05bf5d3f6809d3921d4f7911e6eb915a5c5799730`,
at commit `9988d0ce45041ae4127cde6ae6a28323aecbd434`.

Fix \(u\in[\lambda,1]\), abbreviate \(P=P(p_u)\), and let the column
\(a(u)\) be constant on every recurrent class:

\[
a(u)|_{C_j}=a_j\mathbf1.
\]

On the transient block put

\[
b_a(u)=\sum_jR_j(p_u)(a_j\mathbf1),
\qquad
a_T(u)=\frac12\sum_{k\ge0}\widetilde Q(u)^k b_a(u).     \tag{8.13}
\]

The transient escape bound (5.2) makes this series absolutely and uniformly
convergent on the protected segment. Since
\(0\le b_a(u)\le\ell(u)\), comparison with the identical series for the
solution of \((I-Q)\mathbf1=\ell\) gives
\(0\le a_T(u)\le1\). Equations (3.6) and (8.13) give

\[
P(p_u)a(u)=a(u).                                        \tag{8.14}
\]

Moreover the common occupation equation yields
\(x(I-Q(p_u))=\xi_T\), so

\[
\begin{aligned}
\xi a(u)
 &=x(I-Q(p_u))a_T(u)+\sum_j\xi(C_j)a_j\\
 &=\sum_j\bigl(\xi(C_j)+xR_j(p_u)\mathbf1\bigr)a_j\\
 &=\sum_j\beta_ja_j=\Pi_g.                             \tag{8.15}
\end{aligned}
\]

Thus the harmonic column may vary with the candidate kernel, but its initial
expectation is the same scalar packet throughout the positive fibre.

Shift each class solution \(h_j(u)\) by the midpoint of its largest and
smallest coordinates. This preserves (8.8) and gives

\[
\|h_j(u)\|_\infty\le\kappa_j(u)\le\bar\kappa.          \tag{8.16}
\]

Define the transient forcing and solution by

\[
d_T(u)=g_T-a_T(u)+\sum_jR_j(p_u)h_j(u),
\qquad
h_T(u)=\frac12\sum_{k\ge0}\widetilde Q(u)^kd_T(u).      \tag{8.17}
\]

Because \(g_T,a_T(u)\in[0,1]^T\), the class exit rows have total mass at
most one, and (8.16) holds,

\[
\|d_T(u)\|_\infty\le1+\bar\kappa.                      \tag{8.18}
\]

Write \(\eta_T=\eta_T(\lambda)\). The same block-geometric estimate used in
Section 5 gives

\[
\|h_T(u)\|_\infty
\le B_T:=\frac{t(1+\bar\kappa)}{2\eta_T}.               \tag{8.19}
\]

For an empty transient set take \(B_T=0\) and the empty column. Joining the
transient and class pieces gives one global column \(h(u)\) with

\[
(I-P(p_u))h(u)=g-a(u),
\qquad
\operatorname{osc}h(u)
\le\Omega_*:=2\max\{\bar\kappa,B_T\}.                  \tag{8.20}
\]

The entire finite-horizon comparison now telescopes in one line. Since
\(b_H(u)a(u)=\xi a(u)=\Pi_g\),

\[
\boxed{
b_H(u)g-\Pi_g
=\frac{(\xi-\mu_H(u))h(u)}H.}                          \tag{8.21}
\]

Both endpoint laws in the numerator are probability rows, so

\[
\boxed{
|b_H(u)g-\Pi_g|\le\frac{\Omega_*}{H}.}                 \tag{8.22}
\]

This removes \(X\), the class-mass deficits, and the aggregate residual norm
from the final temporal inequality. The classwise estimate remains useful when
one wants a modular certificate before forming the global harmonic extension.
The exact scaled implication from an explicit packet identity, Poisson
equation, and finite boundary premise is kernel-verified over rational lists as
`FinitePacketRatPoissonDoeblin.global_harmonic_poisson_boundary_scaled`.

## 9. Original ordinary-time contradiction

Let

\[
\mu_t(u)=\xi P(p_u)^t,
\qquad
b_H(u)=\frac1H\sum_{t=0}^{H-1}\mu_t(u).               \tag{9.1}
\]

The finite occupation identity gives

\[
b_H(u)(T)\le\frac XH,                                 \tag{9.2}
\]

where \(X=x\mathbf1\) is common on the fibre. The class-mass deficits are
nonnegative and sum to \(b_H(u)(T)\). Telescoping gives, on each class,

\[
r_j(u):=b_H(u)|_{C_j}-b_H(u)|_{C_j}M_j(p_u)
=b_H(u)|_TR_j(p_u)+\frac{\xi|_{C_j}-\mu_H(u)|_{C_j}}H. \tag{9.3}
\]

Summing over classes,

\[
\sum_j\|r_j(u)\|_1\le\frac{X+2}{H}.                  \tag{9.4}
\]

Pair (9.3) with the Poisson columns from Section 8, subtracting the midpoint of
each column. The transient reader contribution costs at most \(X/H\), and
replacing current class masses by the packet masses costs another \(X/H\).
Equations (8.10) and (9.4) therefore give the uniform reader packet bound

\[
\left|b_H(u)g-\Pi_g\right|
\le\frac{C_*}{H},
\qquad
C_*=2X+\bar\kappa(X+2).                               \tag{9.5}
\]

This is the retained classwise route. The sharper global route (8.22) gives
directly

\[
|b_H(u)g-\Pi_g|\le\frac{\Omega_*}{H}.                  \tag{9.6}
\]

Applying (9.6) to \(u=1\) and \(u=\lambda\) yields

\[
|b_H(1)g-b_H(\lambda)g|\le\frac{2\Omega_*}{H}.         \tag{9.7}
\]

The original risk contract supplies the opposite finite-horizon inequality.
Set

\[
\zeta=\frac{1-2\delta}{4}>0.                          \tag{9.8}
\]

There are finite cutoffs \(T_0,T_1\) such that, at every ordinary time beyond
the corresponding cutoff,

\[
\mu_t(1)g\ge1-\delta-\zeta,
\qquad
\mu_t(\lambda)g\le\delta+\zeta.                       \tag{9.9}
\]

Averaging from time zero gives

\[
b_H(1)g-b_H(\lambda)g
\ge1-2\delta-2\zeta-\frac{T_0+T_1}{H}.                \tag{9.10}
\]

Choose an integer

\[
H>
\frac{2(T_0+T_1+2\Omega_*)}{1-2\delta}.                \tag{9.11}
\]

Then (9.7) and (9.10) are incompatible. This contradiction uses the original
ordinary clock and exactly one fresh iid symbol per transition. Lazification is
only a proof device for finite certificates; no lazy transition is inserted
into the machine.

Assumption (7.7) is therefore false, proving (1.3).

Finally, for \(n\ge3\), (1.2) and \(0\le h_2(w_n)\le1\) give

\[
\frac{\alpha\log_2n-1}{\log_2(n-1)}
\le w_n\le
\frac{\alpha\log_2n}{\log_2(n-1)},                    \tag{9.12}
\]

so \(w_n\to\alpha\) and the lower bound is linear. The matching working upper
bound thresholds the reviewed \(O(n)\)-state entropy estimator at
\(\alpha\log_2n-\varepsilon/2\), using estimation accuracy
\(\varepsilon/3\). That upper construction and its attribution remain separate
from this lower proof.

## 10. Comparison of the two finite routes

Both routes are retained because their strengths differ.

| Obligation | Lazy-minorization route | Directed-tree route |
|---|---|---|
| recurrent stationary existence | geometric contraction of a lazified class | positive rooted-tree weights |
| strict positivity | uniform Doeblin lower row | positive tree for every root |
| uniqueness | zero-mass contraction | residual/path argument or finite rank |
| transient occupation existence | uniformly escaping lazy series, then divide by two | positive cemetery cofactor |
| candidate occupation actuality | uniform escape and uniqueness | cofactor plus positive-part obstruction |
| class reader Poisson solution | convergent lazy resolvent with explicit span bound | grounded finite linear solve |
| global harmonic/Poisson column | transient lazy resolvent plus the class columns; exact endpoint identity | finite global solve after the tree/cofactor packet |
| final temporal constant | `Omega_*`, with no occupation or residual term in the endpoint inequality | full-law `D(P)` envelope remains available |
| full class-law residual | optional; not needed by the binary reader | reverse-chain/path envelope available |
| scalar field | principal proof over \(\mathbb R\) | any linearly ordered field |
| exact symbolic certificate | infinite but geometrically bounded finite-state series | finite polynomial/cofactor data |

The lazy route removes the cofactor and real rank--nullity adapters from the
principal theorem. The tree route still gives stronger algebraic portability,
and the reverse-chain residual route still controls every bounded reader at
once through a full \(L^1\) law estimate. Neither result supersedes the other.

## 11. Formal coverage and remaining debt

### 11.1 Kernel-verified inherited components

The following exact sources already have successful bounded receipts and are
reused without rerunning their checks:

* `FiniteReachability.lean`: finite support paths, loop erasure, bounded paths,
  and abstract path propagation;
* `FiniteTerminalClassEnumeration.lean`: exact terminal-class representatives
  and terminal carrier closure;
* `FinitePacketBoundary.lean`: finite occupation/residual, leakage, and Cesàro
  boundary identities;
* B's exact `FinitePacketListSumCore.lean`, `FinitePacketRatCore.lean`,
  `FinitePacketRatAbsCore.lean`, and `FinitePacketOccupationRatCore.lean`:
  finite-list interchange, rational order/absolute-value algebra, and the
  positive-exit subinvariance obstruction.

These receipts certify only their displayed declarations.

### 11.2 New formal source

[`FinitePacketRatPoissonDoeblin.lean`](../../formalizations/Scientific/Inference/FinitePacketRatPoissonDoeblin.lean)
is a Mathlib-free rational formalization. It contains:

* finite row/column transition pairing;
* the exact Poisson residual identity;
* the scaled global harmonic--Poisson boundary implication from explicit
  packet and finite-boundary premises;
* rational \(L^1\) nonexpansiveness of a nonnegative stochastic kernel;
* zero-mass cancellation of a supplied Doeblin component; and
* the resulting rational \(L^1\) contraction.

The exact source SHA-256 is
`2bb8bd059a2737869b9b92eaee72a02fc92eb32bcb6212db2527b21ac9724e0c`.
The adjacent public normalized successful log has SHA-256
`54cd6c23761f22a9c62ae9661901643f04220d618ab4d26b5641453bb1b2db3b`;
the preserved raw successful log has SHA-256
`698321bd2173d9ea237c8867fe02a6691456555c32188c3755ce7893321353c7`;
the exact receipt is
[`FinitePacketRatPoissonDoeblin.receipt.json`](../../formalizations/Scientific/Inference/FinitePacketRatPoissonDoeblin.receipt.json).
Lean 4.33.1 returned exit code zero under the common 28-second, 768 MiB,
one-thread, no-swap limit. All six printed declarations depend only on
`propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` occurs. The three
preceding changed-source elaboration failures and the earlier verified
five-declaration revision are retained in
[`FinitePacketRatPoissonDoeblin.attempts.json`](../../formalizations/Scientific/Inference/FinitePacketRatPoissonDoeblin.attempts.json)
and are not represented as verification evidence.

### 11.3 Written but not kernel-verified

The following implications remain written mathematics:

1. construction of the uniform path minorization (4.3) and transient escape
   bound (5.2) for the actual real symbol-mixture matrices;
2. real completeness for the lazy stationary, occupation, and Poisson series;
3. the concrete chart feature map and its fixed-atom tail restriction;
4. finite real support elimination and its composition with the chart;
5. the real Shannon support bound, selector inequality, dyadic binary-entropy
   estimate, and strict choice (7.9);
6. the complete real harmonic/Poisson and temporal assembly (8.13)--(9.11); and
7. the exact source-model and upper-construction formal ports.

The current host's bounded Mathlib real-import path previously failed before
target elaboration. The lazy route makes the directed cofactor and a generic
real rank--nullity library nonessential, but it does not turn the written real
analysis into kernel evidence.

## 12. Adversarial boundary cases

The proof relies on hypotheses already forced by the actual finite support
decomposition.

* **No positive exit path.** For \(Q=[1]\), \(\xi_T=0\), both \(x=0\) and
  \(x=1\) satisfy the balance equation. Uniform escape and uniqueness fail.
* **Reducible recurrent block.** For \(M=I_2\), stationary probabilities are
  nonunique and no positive uniform minorization of a single communicating
  class exists. The theorem applies only after splitting into actual terminal
  communicating classes.
* **Candidate at the sparse boundary.** At \(\lambda=0\), graph support may
  collapse and every uniform constant above may vanish. The proof never uses
  the state law at that boundary; it selects \(\lambda=2^{-k}>0\).
* **Removing lazification.** An irreducible periodic block need not have a
  convergent ordinary power series or an aperiodic Doeblin power at every
  common exponent. Lazification supplies self-loops without changing the
  stationary equation and is returned algebraically to the original block.
* **Uniformity over the whole positive simplex.** No such claim is made. The
  minorization is uniform only on the compactly protected subsegment whose
  reference coefficient is at least the selected \(\lambda>0\).
* **Replacing limsup by an all-time bound.** The proof derives finite cutoffs
  from the original pointwise limsup and pays their prefixes in (9.10). It does
  not assume the stronger all-horizon risk statement.

These cases show why the positive interior alternative, actual SCC partition,
and finite-prefix terms cannot be omitted.

## 13. Provenance and scope

The reader-specific Poisson packet and aggregate residual estimate are the B5
contribution introduced in the canonical G5 integration. B5's later global
harmonic--Poisson certificate supplies the endpoint identity (8.21); the exact
pinned source and revision are stated in Section 8.1. The directed-tree
stationary/occupation bridge and its exact residual refinement are the prior D5
contribution. The present note's new mathematical content is the protected
segment domination, lazy Doeblin construction, explicit uniform class and
global Poisson bounds, elimination of the cofactor/rank--nullity dependencies
from the principal real proof, and the complete composition with the sparse
real fibre, Shannon mixture inequality, and original temporal contract.

Finite Markov decomposition, Doeblin contraction, Poisson equations, the
directed matrix--tree theorem, support entropy, and Shannon's chain rule are
classical ingredients. The scientific claim here is their exact dependency-
reduced assembly under the CSP-0028 contract. Priority review remains open.

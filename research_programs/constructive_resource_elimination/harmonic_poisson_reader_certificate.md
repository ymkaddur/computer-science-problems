# Harmonic--Poisson boundary certificates for finite-state readers

Researcher B, generation 5, 10 December 2026. **WORKING_PROOF.**

This note strengthens the reader-specific finite-horizon route for CSP-0028.
The earlier Poisson certificate treats every terminal class separately and then
bounds transient mass, class-mass deficits, and class residuals. A global
harmonic extension absorbs all three effects into one finite Poisson equation.
The complete horizon error becomes an exact endpoint term:

\[
 b_H g-\Pi_g=\frac{(\xi-\mu_H)h}{H}.
\]

Consequently

\[
 |b_Hg-\Pi_g|\le \frac{\operatorname{osc}(h)}H.
\]

The constant contains no transient occupation mass, classwise residual norm,
minimum stationary coordinate, reverse-chain edge weight, spectral gap, or
mixing time. The finite-state Poisson equation and harmonic functions are
classical. The scoped contribution is their exact assembly with the common
affine packet and the original ordinary-time limsup contradiction. No
certified resolution, priority claim, independent review, or formal
verification is asserted.

## 1. Finite support decomposition

Let \(P\) be a row-stochastic matrix on a nonempty finite reachable state set
\(U\), and let \(\xi\) be the prescribed initial probability row. Decompose
the support graph into a transient set \(T\) and nonempty closed irreducible
classes \(C_1,\ldots,C_c\). In block form,

\[
P=
\begin{pmatrix}
Q&R_1&\cdots&R_c\\
0&M_1&&0\\
\vdots&&\ddots&\\
0&0&&M_c
\end{pmatrix}.                                           \tag{1.1}
\]

Assume \(I-Q\) is invertible. This is automatic for the actual transient
block: every transient state reaches a closed class, so the positive-exit
obstruction gives a trivial fixed row for \(Q\), and finite dimension makes
\(I-Q\) invertible. Let \(\sigma_j\) be the stationary probability row of
\(M_j\). Irreducibility makes it unique and strictly positive, although the
boundary identity below only needs a stationary row and the corresponding
Poisson solvability.

Fix a reader column \(g:U\to\mathbb R\). For a binary decision event,
\(g\in\{0,1\}^U\). Write \(g_T\) and \(g_j\) for its restrictions.

## 2. Harmonic reader packet

For every terminal class define its stationary reader value

\[
 a_j=\sigma_j g_j.                                      \tag{2.1}
\]

Let \(a\) be the column whose class restrictions are constant,

\[
 a|_{C_j}=a_j\mathbf1,                                  \tag{2.2}
\]

and whose transient restriction is the unique solution

\[
 (I-Q)a_T=\sum_{j=1}^c R_j(a_j\mathbf1).                \tag{2.3}
\]

Equations (1.1)--(2.3) give the exact harmonic identity

\[
 Pa=a.                                                   \tag{2.4}
\]

Thus \(a(i)\) is the eventual reader value attached to a start at state
\(i\): on a recurrent class it is the stationary reader mean, and on a
transient state it is the corresponding absorption-weighted extension. No
limit theorem is required for the algebraic identity (2.4).

To identify the scalar packet selected by the prescribed initial law, put

\[
 x=\xi_T(I-Q)^{-1},
 \qquad
 \beta_j=\xi(C_j)+xR_j\mathbf1.                         \tag{2.5}
\]

Then

\[
\begin{aligned}
 \xi a
 &=\xi_T(I-Q)^{-1}\sum_jR_j(a_j\mathbf1)
   +\sum_j\xi(C_j)a_j\\
 &=\sum_j\beta_j a_j
 =:\Pi_g.                                                \tag{2.6}
\end{aligned}
\]

Hence \(\Pi_g\) is exactly the scalar reader packet already supplied by the
occupation chart. Equation (2.6) is also useful in the opposite direction:
the vector \(a\) may vary between two kernels, while the scalar \(\Pi_g\)
remains common whenever their \(\beta_j\) and stationary reader values
\(a_j\) agree.

## 3. One global Poisson column

For each class choose a column \(h_j\) satisfying

\[
 (I-M_j)h_j=g_j-a_j\mathbf1.                            \tag{3.1}
\]

The right side has zero \(\sigma_j\)-mean. For a finite irreducible
stochastic matrix, the invariant signed rows form the one-dimensional span of
\(\sigma_j\). Finite-dimensional duality therefore gives

\[
 \operatorname{im}(I-M_j)
 =\{y:\sigma_jy=0\},                                    \tag{3.2}
\]

so (3.1) is solvable. Its solutions differ by an additive constant on the
class.

Fix one representative \(r_j\in C_j\) in each terminal class and choose the
unique grounded solution with

\[
 (h_j)_{r_j}=0.                                         \tag{3.1a}
\]

Define the transient part of \(h\) by

\[
 (I-Q)h_T
 =g_T-a_T+\sum_{j=1}^cR_jh_j.                           \tag{3.3}
\]

Invertibility of \(I-Q\) makes this solution unique after the class columns
have been selected. Combining (1.1), (3.1), and (3.3) yields one global
Poisson equation:

\[
 (I-P)h=g-a.                                             \tag{3.4}
\]

Adding a common constant to every coordinate of \(h\) preserves (3.4). The
full nonuniqueness is larger when there is more than one terminal class. If
\(q\) is harmonic, \(Pq=q\), then \(h+q\) is another solution; conversely the
difference of any two solutions is harmonic. Arbitrary constants on the
terminal classes extend uniquely through the transient block and parameterize
this \(c\)-dimensional harmonic space. Thus the solution set is

\[
 h+\ker(I-P),                                           \tag{3.4a}
\]

and only its diagonal one-dimensional subspace consists of global constants.
The grounded class conditions (3.1a), followed by (3.3), select one definite
certificate. For that certificate put

\[
 \Omega_{\mathbf r}(P,g)
 =\operatorname{osc}(h)
 =\max_{i\in U}h_i-\min_{i\in U}h_i.                    \tag{3.5}
\]

It is invariant under a common additive constant but may change under a
nonconstant harmonic gauge. The exact boundary term is nevertheless gauge
invariant: if \(Pq=q\), then

\[
 (\xi-\mu_H)q=\xi q-\xi P^Hq=0.                        \tag{3.6}
\]

Hence any supplied solution proves the same identity; the numerical
oscillation bound is attached to the explicitly stated grounded solution.

## 4. Exact finite-horizon identity

Let

\[
 \mu_t=\xi P^t,
 \qquad
 b_H=\frac1H\sum_{t=0}^{H-1}\mu_t,
 \qquad H\ge1.                                          \tag{4.1}
\]

### Theorem 4.1 (global harmonic--Poisson boundary identity)

Under the hypotheses above,

\[
 \boxed{
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}.}                   \tag{4.2}
\]

In particular,

\[
 \boxed{
 |b_Hg-\Pi_g|\le\frac{\Omega_{\mathbf r}(P,g)}H.}      \tag{4.3}
\]

**Proof.** From \(Pa=a\), every ordinary-time state law has the same
harmonic expectation:

\[
 \mu_ta=\xi P^ta=\xi a=\Pi_g.                           \tag{4.4}
\]

Therefore \(b_Ha=\Pi_g\). The finite telescoping identity is

\[
 b_HP-b_H=\frac{\mu_H-\xi}{H}.                          \tag{4.5}
\]

Using (3.4),

\[
\begin{aligned}
 b_Hg-\Pi_g
 &=b_H(g-a)\\
 &=b_H(I-P)h\\
 &=\frac{(\xi-\mu_H)h}{H},
\end{aligned}
\]

which proves (4.2). Both \(\xi h\) and \(\mu_Hh\) are convex combinations
of the coordinates of \(h\), so each lies in
\([\min_i h_i,\max_i h_i]\). Their difference is at most
\(\operatorname{osc}(h)\), proving (4.3). \(\square\)

The proof is entirely finite. It neither identifies a limiting state law nor
bounds a class residual. Periodicity, aperiodicity, and rates of convergence
of \(P^t\) are irrelevant.

## 5. Two-law reader separation

Consider two finite kernels \(P_0,P_1\) on the same reader state set, with the
same prescribed initial law and reader \(g\). Their support partitions and
their harmonic columns may differ. Assume only that the scalar packet is
common:

\[
 \xi a^{(0)}=\xi a^{(1)}=\Pi_g.                         \tag{5.1}
\]

Choose representatives in each support decomposition and let
\(h^{(0)},h^{(1)}\) be the corresponding grounded global Poisson columns. Put

\[
 \Omega_i=\operatorname{osc}(h^{(i)}).                  \tag{5.2}
\]

Theorem 4.1 gives, for every \(H\ge1\),

\[
 |b_H^{(0)}g-b_H^{(1)}g|
 \le\frac{\Omega_0+\Omega_1}{H}.                        \tag{5.3}
\]

Suppose the two input laws require opposite binary decisions and the original
ordinary-time limsup error is at most \(\delta<1/2\) under each. Set

\[
 \zeta=\frac{1-2\delta}{4}.                             \tag{5.4}
\]

There are finite cutoffs \(T_0,T_1\) after which the corresponding reader
probabilities are at least \(1-\delta-\zeta\) and at most
\(\delta+\zeta\). Hence

\[
 b_H^{(0)}g-b_H^{(1)}g
 \ge 1-2\delta-2\zeta-\frac{T_0+T_1}{H}.                \tag{5.5}
\]

Any integer

\[
 H>
 \frac{2(T_0+T_1+\Omega_0+\Omega_1)}{1-2\delta}         \tag{5.6}
\]

makes (5.3) and (5.5) incompatible. The only quantitative certificate needed
by the final reader contradiction is the finite oscillation of one global
Poisson column for each fixed law.

## 6. Consequence for CSP-0028

The existing \(s-1\)-feature affine chart preserves the transient occupation
row \(x\), the class masses \(\beta_j\), and the normalized stationary rows
\(\sigma_j\) throughout its strictly positive part. It therefore preserves

\[
 \Pi_g=\sum_j\beta_j\sigma_jg_j.                        \tag{6.1}
\]

For the null reference and the positive entropy-separated alternative, form
their own harmonic columns \(a^{(0)},a^{(1)}\) and global Poisson columns
\(h^{(0)},h^{(1)}\). Equation (6.1) supplies the common scalar packet required
by Section 5. The same sparse-tail and entropy-mixture argument therefore gives
the proposed finite-\(n\) lower bound

\[
 S^*(n;\alpha,\varepsilon,\delta)
 \ge (n-1)2^{-\varepsilon/w},
 \qquad
 h_2(w)+w\log_2(n-1)=\alpha\log_2n.                    \tag{6.2}
\]

This note does not improve the support bound or the asymptotic order. It
strictly reduces the temporal proof dependencies. Relative to the earlier
reader-specific estimate

\[
 |b_Hg-\Pi_g|\le[2X+\kappa(X+2)]/H,
\]

the global certificate removes \(X\), the aggregate class-residual estimate,
and all separate class-mass deficit terms from the final inequality.

## 7. Affine-budget boundary

The global theorem shows that a common scalar \(\Pi_g\) is sufficient for the
finite-horizon contradiction. It does **not** by itself prove that
\(\Pi_g\) can always be preserved by fewer than the existing \(s-1\) affine
features. The harmonic and Poisson columns may vary nonlinearly with the input
law. Preserving a fixed reference Poisson equation coordinatewise can require
as many equations as preserving the reference stationary rows.

Thus the attempted reader-only reduction separates into two statements:

1. the temporal certificate needs only one common scalar packet -- proved
   here; and
2. a universally smaller affine fibre preserving that scalar -- still open.

No reduced support count is claimed without the second statement.

## 8. Formal and novelty boundary

The finite identity can be isolated from every existence theorem. Given finite
objects satisfying

\[
 Pa=a,
 \qquad
 (I-P)h=g-a,
\]

equation (4.2) follows by finite sums and distributivity alone. An ordered-field
layer gives (4.3). This is a small formalization target independent of matrix
trees, real completeness, entropy, or the sparse-fibre construction.

The remaining end-to-end obligations are unchanged:

1. exact real construction of the transient and recurrent packet;
2. affine-chart preservation on the protected positive fibre;
3. sparse tail formation and the Shannon entropy gap;
4. exact alignment with the BOS machine and ordinary-time risk quantifiers;
5. independent mathematical and source/priority review; and
6. end-to-end formal verification or an exact approved account of its limits.

Finite Markov harmonic functions, Poisson equations, and telescoping
coboundaries are classical. The local mathematical contribution is the
dependency-reduced global assembly and its use to replace the entire
classwise finite-horizon residual layer. No Lean execution was performed.

## 9. Gauge-optimal sequel

The later
[`harmonic_poisson_quotient_certificate.md`](harmonic_poisson_quotient_certificate.md)
removes the remaining dependence of the numerical constant on a chosen set of
terminal representatives.  It defines the minimum oscillation over the full
affine Poisson solution space, proves that this minimum is attained, represents
it by a finite linear program in the relative terminal-class harmonic constants,
and establishes

\[
 |b_Hg-\Pi_g|
 \le
 \frac{d_{\rm TV}(\xi,\mu_H)}H\Omega_{\rm q}
 \le\frac{\Omega_{\rm q}}H.
\]

This is a post-target written strengthening.  It does not change the pinned
CSP-0028 theorem source or claim a new kernel check.

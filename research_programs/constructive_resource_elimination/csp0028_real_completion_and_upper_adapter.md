# Real completion of the CSP-0028 packet proof and analytic upper adapter

10 December 2026.

Status: **WORKING_PROOF WITH KERNEL-VERIFIED FINITE AND ASYMPTOTIC
SUBINTERFACES**.

This note completes, in one written mathematical chain, the passage from the
finite kernels published in D5 pull request #34 to arbitrary real transition
probabilities.  It also closes the analytic interfaces needed to use the
separately attributed C5 literal Shannon compiler as the matching upper
construction.  It preserves the exact original model:

* a predetermined initial state;
* finitely many persistent states;
* one fresh iid input symbol per ordinary update;
* a randomized, time-homogeneous transition rule;
* a fixed binary decision attached to each state; and
* the original pointwise ordinary-time `limsup` risk contract.

No rationality premise, global irreducibility, aperiodicity, external clock,
stopping signal, uniform lower-bound cutoff, or uniform mixing assumption is
introduced.  Lazification is used only inside proof certificates.

The principal lower theorem is

\[
 S^*(n;\alpha,\varepsilon,\delta)
 \ge (n-1)2^{-\varepsilon/w_n},                       \tag{1.1}
\]

where

\[
 h_2(w_n)+w_n\log_2(n-1)=\alpha\log_2n,               \tag{1.2}
\]

for \(n\ge2\), \(0<\alpha<1\), \(\varepsilon>0\), and
\(0<\delta<1/2\).  At fixed parameters, \(w_n\to\alpha\), so (1.1) is
\(\Omega(n)\).  The attributed C5 construction gives \(O(n)\) states at fixed
parameters.

This is not a certified resolution.  The complete real theorem is proved in
writing here and in the corrected canonical source; only the declarations
listed in exact receipts are represented as kernel verified.  Independent
end-to-end review and exhaustive priority adjudication remain open.

## 1. Exact dependency boundary

The proof uses three layers.

1. **Finite ordered-field algebra.**  Row conservation, path products, matrix
   powers as finite sums, Doeblin subtraction, occupation identities, affine
   feature equalities, finite residual telescoping, and the final Poisson
   pairing use only finitely many additions, multiplications, divisions by
   positive scalars, and order comparisons.  The rational Lean kernels are
   exact instances of these identities, not approximations to the real
   theorem.
2. **Real finite-dimensional completion.**  Only the construction of limits
   and absolutely convergent resolvent series uses completeness.  These steps
   are proved coordinatewise below, so no matrix inverse, compactness theorem,
   spectral theorem, or Perron--Frobenius theorem is required.
3. **Real scalar analysis.**  The reference entropy root, Shannon inequalities,
   dyadic strict choice, geometric rejection-tail limit, and the standard
   `limsup` cutoff implication are one-dimensional real arguments.

Consequently, no density or rational-approximation transfer occurs.  The
actual real entries of the symbol-conditioned kernels are used throughout.
The directed-tree route remains a complementary finite certificate over any
linearly ordered field; it is not a premise of the principal lazy proof.

## 2. Finite-dimensional real completion lemmas

All limit arguments needed later reduce to the following two elementary
facts.

### Lemma 2.1 -- geometric finite-row completion

Let \(I\) be finite, let \(0\le\theta<1\), and let \(v_k\in\mathbb R^I\)
satisfy

\[
 \|v_\ell-v_k\|_1\le C\theta^{\min(k,\ell)}             \tag{2.1}
\]

for all \(k,\ell\).  Then \(v_k\) has a unique coordinatewise limit
\(v\in\mathbb R^I\), and \(v_k\to v\) in \(L^1\).

**Proof.**  For every coordinate \(i\),

\[
 |v_\ell(i)-v_k(i)|\le\|v_\ell-v_k\|_1.
\]

Because \(C\theta^k\to0\), each coordinate is Cauchy and hence converges in
\(\mathbb R\).  Define \(v(i)\) by those limits.  Given \(\eta>0\), choose a
common index after which every coordinate error is below \(\eta/|I|\); this is
possible because \(I\) is finite.  Summing gives \(L^1\) convergence.  The
empty carrier is immediate. \(\square\)

Finite sums and multiplication by a fixed finite matrix commute with this
limit coordinatewise.  Nonnegativity, total mass one, and any finite linear
identity therefore pass to the limit.

### Lemma 2.2 -- block-geometric series

Let \(u_k\in\mathbb R^I\), let \(r\ge1\), and suppose

\[
 \|u_{qr+s}\|_1\le C\theta^q
 \quad(q\ge0,\ 0\le s<r),                              \tag{2.2}
\]

where \(0\le\theta<1\).  Then \(\sum_{k\ge0}u_k\) converges absolutely in
every coordinate and in \(L^1\), with

\[
 \sum_{k\ge0}\|u_k\|_1\le\frac{rC}{1-\theta}.          \tag{2.3}
\]

**Proof.**  Group the series into consecutive blocks of length \(r\), use
(2.2), and sum the scalar geometric series.  Coordinate absolute convergence
follows from \(|u_k(i)|\le\|u_k\|_1\); finite-coordinate completeness then
gives the claimed vector sum. \(\square\)

These two lemmas are the entire completeness adapter.  Every remaining matrix
step is finite algebra.

## 3. Real symbol mixtures and common support

Let \(\mathcal S\) be the allocated state set, \(|\mathcal S|=S\), and let
\(K_a\) be the nonnegative row-stochastic real matrix used after observing
symbol \(a\in[n]\).  For an input law \(p\), put

\[
 P(p)=\sum_{a=1}^n p_aK_a.                             \tag{3.1}
\]

Finite distributivity gives row stochasticity.  If \(p_a>0\) for every
symbol, then

\[
 P(p)_{ij}>0
 \quad\Longleftrightarrow\quad
 \exists a\; K_a(i,j)>0,                               \tag{3.2}
\]

because every summand is nonnegative.  Thus all strictly positive inputs have
the same support graph.  Restrict to states reachable from the prescribed
initial state; this carrier \(U\) is closed under every symbol transition, so
the restriction preserves every actual state law.  Write \(s=|U|\le S\).

Split the common graph into transient states \(T\) and terminal communicating
classes \(C_1,\ldots,C_c\).  No class is assumed aperiodic, and the whole chain
may be reducible.  In block order,

\[
P(p)=
\begin{pmatrix}
Q(p)&R_1(p)&\cdots&R_c(p)\\
0&M_1(p)&&0\\
\vdots&&\ddots&\\
0&0&&M_c(p)
\end{pmatrix}.                                        \tag{3.3}
\]

For two positive laws with \(p_a\ge\lambda p_a^0\), finite nonnegativity gives

\[
 P(p)\ge\lambda P(p^0)                                \tag{3.4}
\]

entrywise.  The checked rational machine-semantics kernel proves the exact
finite identity and order pattern used in (3.1)--(3.4).

## 4. Positive stationary rows over arbitrary real kernels

Fix a terminal class \(C\), of size \(m\), and abbreviate its real transition
matrix by \(M\).  The singleton case has stationary row \((1)\), so assume
\(m\ge2\).  Put

\[
 L=\frac{I+M}{2},\qquad r=m-1.                         \tag{4.1}
\]

For every ordered pair \((i,j)\), choose a simple positive path from \(i\) to
\(j\) in the class.  It has length at most \(r\).  Pad it at its terminal
vertex using the lazy self-loop until its length is exactly \(r\).  Since only
finitely many positive entries are selected, there is \(\gamma>0\) such that
every selected lazy step is at least \(\gamma\).  The explicit finite expansion
of \(L^r\) contains the selected path product as one nonnegative term, hence

\[
 L^r(i,j)\ge\gamma^r.                                  \tag{4.2}
\]

Let \(\nu\) be uniform on \(C\) and put

\[
 \omega=m\gamma^r.                                    \tag{4.3}
\]

Row sums imply \(0<\omega\le1\).  If \(\omega<1\), finite subtraction gives a
stochastic matrix \(D\) satisfying

\[
 L^r=\omega\mathbf1\nu+(1-\omega)D.                   \tag{4.4}
\]

If \(\omega=1\), every row of \(L^r\) is already \(\nu\), and all conclusions
below are immediate.  For a signed row \(z\) of total mass zero, (4.4) gives

\[
 \|zL^r\|_1\le(1-\omega)\|z\|_1.                     \tag{4.5}
\]

Start from any probability row \(v\).  For \(k\le\ell\), the row
\(vL^{(\ell-k)r}-v\) has total zero and norm at most two.  Applying (4.5)
\(k\) times yields

\[
 \|vL^{\ell r}-vL^{kr}\|_1
 \le2(1-\omega)^k.                                    \tag{4.6}
\]

Lemma 2.1 constructs a probability limit \(\sigma\).  Shifting the sequence
one block proves \(\sigma L^r=\sigma\).  Any two probability rows fixed by
\(L^r\) have zero-mass difference; iterating (4.5) proves uniqueness.  Now
\(\sigma L\) is another probability row fixed by \(L^r\), so
\(\sigma L=\sigma\), and therefore

\[
 \sigma M=\sigma.                                     \tag{4.7}
\]

Finally, (4.2) gives

\[
 \sigma_j=(\sigma L^r)_j
 =\sum_i\sigma_iL^r(i,j)\ge\gamma^r>0.                \tag{4.8}
\]

Thus every real terminal block has a unique strictly positive normalized
stationary row, including periodic blocks.  No compactness, spectral theorem,
rank--nullity, or cofactor is used.

On a protected segment \(p\ge\lambda p^0\), the same selected reference paths
give one positive \(\gamma(\lambda)\) and hence one contraction coefficient
valid for the whole segment.  This uniformity is used only after the positive
alternative has been selected; it is not needed to construct the sparse
endpoint.

The directed-tree formula remains complementary.  Its positive rooted-tree
weights construct the same row over any linearly ordered field, and uniqueness
identifies it with the real lazy limit.

## 5. Real transient occupation and column resolvents

Assume \(T\ne\varnothing\), put \(t=|T|\), and abbreviate \(Q=Q(p)\).  Every
transient state has a simple path inside \(T\) to a state with positive exit to
a terminal class.  Lazify the transient block:

\[
 \widetilde Q=\frac{I+Q}{2}.                           \tag{5.1}
\]

Choose one path and exit per transient state, pad it with lazy loops, and make
the exit on the last of exactly \(t\) lazy steps.  A finite minimum of the
selected positive factors gives \(\eta>0\) such that

\[
 \widetilde Q^t\mathbf1\le(1-\eta)\mathbf1.            \tag{5.2}
\]

For the initial transient row \(\xi_T\), (5.2) implies

\[
 \|\xi_T\widetilde Q^{qt+r}\|_1
 \le(1-\eta)^q\|\xi_T\|_1
 \quad(0\le r<t).                                     \tag{5.3}
\]

Lemma 2.2 therefore constructs the nonnegative row

\[
 y=\sum_{k\ge0}\xi_T\widetilde Q^k.                   \tag{5.4}
\]

Shifting this absolutely convergent series gives

\[
 y=\xi_T+y\widetilde Q.                               \tag{5.5}
\]

Since \(I-\widetilde Q=(I-Q)/2\), the row

\[
 x=\frac y2                                             \tag{5.6}
\]

is nonnegative and satisfies

\[
 x=\xi_T+xQ.                                          \tag{5.7}
\]

It is unique.  If a signed row \(z=zQ\), then also
\(z=z\widetilde Q\).  Substochasticity and (5.2) give

\[
 \|z\widetilde Q^t\|_1\le(1-\eta)\|z\|_1.            \tag{5.8}
\]

Iteration forces \(z=0\).  Moreover,

\[
 X:=x\mathbf1\le\frac{t}{2\eta}.                      \tag{5.9}
\]

For \(T=\varnothing\), use the unique empty row and \(X=0\).

The same escape estimate solves column equations.  For any bounded column
\(b\), the series

\[
 \frac12\sum_{k\ge0}\widetilde Q^kb                    \tag{5.10}
\]

converges in sup norm and is the unique solution of

\[
 (I-Q)u=b.                                             \tag{5.11}
\]

Indeed, (5.2) implies
\(\|\widetilde Q^tv\|_\infty\le(1-\eta)\|v\|_\infty\),
so the same block-geometric argument applies.  This column resolvent will form
the harmonic extension, the transient Poisson coordinates, and the harmonic
gauge space without invoking a matrix inverse.

## 6. Multiple terminal classes and the common real packet

At the strictly positive reference input \(p^0\), form the occupation row
\(x\) from Section 5 and the stationary rows \(\sigma_j\) from Section 4.
Define

\[
 \beta_j=\xi(C_j)+xR_j(p^0)\mathbf1.                   \tag{6.1}
\]

Every \(\beta_j\) is nonnegative.  Row conservation and (5.7) give

\[
\begin{aligned}
\sum_j\beta_j
 &=\xi(U\setminus T)+x\sum_jR_j\mathbf1\\
 &=\xi(U\setminus T)+x(\mathbf1-Q\mathbf1)\\
 &=\xi(U\setminus T)+\xi_T\mathbf1=1.                 \tag{6.2}
\end{aligned}
\]

Thus

\[
 \pi=(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c)       \tag{6.3}
\]

is a probability packet.

Choose one representative \(r_j\in C_j\) and designate a final class \(C_c\).
For every input symbol \(a\), define the real affine features

\[
 F_k(a)=\sum_{i\in T}x_iK_a(i,k)\quad(k\in T),         \tag{6.4}
\]

\[
 G_j(a)=\sum_{i\in T}\sum_{k\in C_j}x_iK_a(i,k)
 \quad(j<c),                                           \tag{6.5}
\]

and

\[
 H_{j,k}(a)=\sum_{i\in C_j}(\sigma_j)_iK_a(i,k)
 \quad(k\in C_j\setminus\{r_j\}).                    \tag{6.6}
\]

Their number is exactly

\[
 |T|+(c-1)+\sum_j(|C_j|-1)=s-1.                        \tag{6.7}
\]

Let \(\mathcal F\) be the normalized nonnegative input fibre preserving the
expectation of all these features.  At every strictly positive
\(p\in\mathcal F\):

1. (3.2) preserves the graph and its block decomposition;
2. (6.4) gives \(x=\xi_T+xQ(p)\), and Section 5 makes this the actual unique
   occupation row;
3. (6.5) preserves the first \(c-1\) class fluxes;
4. total transient conservation
   \(x\sum_jR_j(p)\mathbf1=\xi_T\mathbf1\) preserves the final flux;
5. (6.6) preserves every nonrepresentative stationary coordinate;
6. stochastic row sums recover the omitted representative coordinate; and
7. Section 4 makes every preserved \(\sigma_j\) the actual unique positive
   stationary row of \(M_j(p)\).

Hence \(x,\beta_j,\sigma_j\), and \(\pi\) are common throughout the positive
fibre.  The real multiple-class assembly uses no auxiliary reset and no limit
at a sparse boundary law.

## 7. Exact finite residual identities

The global Poisson proof below needs only a scalar endpoint term, but the full
finite residual identities remain useful and are preserved.

Let \(\mu_t=\xi P^t\),

\[
 o_H=\sum_{q=0}^{H-1}\mu_q|_T,
 \qquad b_H=\frac1H\sum_{q=0}^{H-1}\mu_q.              \tag{7.1}
\]

Because terminal classes do not return to \(T\), finite telescoping gives

\[
 o_H-o_HQ=\xi_T-\mu_H|_T.                             \tag{7.2}
\]

The cumulative transient rows are dominated by the infinite occupation row:
starting from \(0\le x\), the recursion
\(o_{H+1}=\xi_T+o_HQ\) and (5.7) prove \(o_H\le x\) by induction.  Therefore

\[
 b_H(T)\le\frac XH.                                   \tag{7.3}
\]

For each terminal class, the one-step block equation gives the exact residual

\[
 r_{j,H}:=b_H|_{C_j}-b_H|_{C_j}M_j
 =b_H|_TR_j+\frac{\xi|_{C_j}-\mu_H|_{C_j}}H.           \tag{7.4}
\]

The first term is nonnegative.  Summing norms over classes and using (7.3),

\[
 \sum_j\|r_{j,H}\|_1
 \le\frac{X+2}{H}.                                    \tag{7.5}
\]

Equations (7.2)--(7.5) transfer the checked finite residual algebra directly to
arbitrary real kernels.  The reverse-chain/path route can further convert
these residuals into a complete-law \(L^1\) estimate.  It remains a
complementary result; the binary reader contradiction below avoids its minimum
edge and minimum stationary-mass constants.

## 8. Harmonic extension and classwise Poisson solutions

Let \(g:U\to\{0,1\}\) be the fixed decision reader and put

\[
 a_j=\sigma_jg_j.                                     \tag{8.1}
\]

On \(C_j\), set \(a=a_j\mathbf1\).  On the transient carrier, define

\[
 b_a=\sum_jR_j(a_j\mathbf1),
 \qquad
 a_T=\frac12\sum_{k\ge0}\widetilde Q^kb_a.            \tag{8.2}
\]

Section 5 proves convergence and

\[
 (I-Q)a_T=b_a,\qquad Pa=a.                            \tag{8.3}
\]

Since \(0\le a_j\le1\), one has \(0\le b_a\le\ell\), where
\(\ell=\mathbf1-Q\mathbf1\).  The same resolvent applied to \(\ell\) gives
the constant column one, so comparison yields

\[
 0\le a_T\le1.                                        \tag{8.4}
\]

Using \(x(I-Q)=\xi_T\),

\[
\begin{aligned}
 \xi a
 &=x(I-Q)a_T+\sum_j\xi(C_j)a_j\\
 &=\sum_j\bigl(\xi(C_j)+xR_j\mathbf1\bigr)a_j\\
 &=\sum_j\beta_ja_j=:\Pi_g.                           \tag{8.5}
\end{aligned}
\]

The scalar \(\Pi_g\) is common throughout the positive packet fibre even
though the harmonic column \(a\) may vary with \(p\).

For class \(C_j\), put

\[
 f_j=g_j-a_j\mathbf1.                                 \tag{8.6}
\]

Then \(\sigma_jf_j=0\).  Let \(L_j=(I+M_j)/2\) and use the Doeblin power from
Section 4.  For any column \(v\), a stochastic matrix does not increase
oscillation.  From the split (4.4),

\[
 \operatorname{osc}(L_j^{qr_j+s}f_j)
 \le(1-\omega_j)^q\operatorname{osc}(f_j)              \tag{8.7}
\]

for \(0\le s<r_j\).  Every term has zero
\(\sigma_j\)-mean, hence its minimum is at most zero and its maximum is at
least zero; therefore its sup norm is at most its oscillation.  Lemma 2.2
constructs

\[
 H_j=\sum_{k\ge0}L_j^kf_j.                            \tag{8.8}
\]

Finite telescoping gives \((I-L_j)H_j=f_j\).  Thus

\[
 h_j=\frac12H_j,
 \qquad
 (I-M_j)h_j=f_j.                                      \tag{8.9}
\]

Shift \(h_j\) by a constant so that \(h_j(r_j)=0\).  The equation is
unchanged.  This grounded solution is unique: a homogeneous solution
\(M_jq=q\) attains a maximum, the convex-combination equality propagates the
maximum along every positive edge, and strong connectivity makes \(q\)
constant.  Grounding then forces \(q=0\).

Finally solve the transient Poisson coordinates through the column resolvent:

\[
 (I-Q)h_T=g_T-a_T+\sum_jR_jh_j.                        \tag{8.10}
\]

Joining the pieces gives one finite real column \(h\) satisfying

\[
 (I-P)h=g-a.                                          \tag{8.11}
\]

## 9. Harmonic gauge space with several terminal classes

The global solution is not unique modulo one constant when \(c>1\).  The exact
gauge theorem is as follows.

### Theorem 9.1 -- classwise harmonic gauge

A column \(q\) satisfies \(Pq=q\) exactly when there are constants
\(d_1,\ldots,d_c\) such that

\[
 q|_{C_j}=d_j\mathbf1,
 \qquad
 (I-Q)q_T=\sum_jR_j(d_j\mathbf1).                      \tag{9.1}
\]

The map \(d\mapsto q\) is a linear isomorphism

\[
 \mathbb R^c\cong\ker(I-P).                           \tag{9.2}
\]

**Proof.**  The maximum-propagation argument from Section 8 makes every
harmonic class restriction constant.  Once those constants are fixed, the
transient column equation has exactly one solution by the contraction in
Section 5.  Conversely, the column defined by (9.1) is harmonic by direct block
multiplication.  Restriction to terminal classes proves injectivity and the
preceding characterization proves surjectivity. \(\square\)

Hence all global Poisson solutions form

\[
 h+\ker(I-P),                                         \tag{9.3}
\]

and grounding one coordinate in every terminal class selects a unique
representative.  Define its finite span

\[
 \Omega_{\mathbf r}(P,g)=\max_i h_i-\min_i h_i.        \tag{9.4}
\]

The span depends on the chosen grounding, but the endpoint term does not.  If
\(Pq=q\), then for every \(H\),

\[
 (\xi-\xi P^H)q=0.                                    \tag{9.5}
\]

Thus every harmonic gauge produces the same finite boundary identity.

## 10. Rank-refined real support reduction

Let \(N=n-1\) and fix the first atom.  On the tail slice

\[
 p=(1-w,w\rho),\qquad \rho\in\Delta_N,                 \tag{10.1}
\]

subtract the fixed atom from the features (6.4)--(6.6) and divide by \(w>0\).
Let \(z_a\in\mathbb R^{s-1}\) be the resulting feature column for tail symbol
\(a\), and put

\[
 r=\dim\operatorname{aff}\{z_a:a\in[N]\}.             \tag{10.2}
\]

The uniform tail represents the barycenter \(N^{-1}\sum_az_a\).  We prove a
support bound of \(r+1\), rather than merely the displayed feature count plus
one.

Suppose a feasible tail row \(\rho\) has more than \(r+1\) positive
coordinates.  The augmented columns \((1,z_a)\) on its support are linearly
dependent, so there is a nonzero supported vector \(d\) with

\[
 \sum_ad_a=0,
 \qquad
 \sum_ad_az_a=0.                                      \tag{10.3}
\]

The first equation forces both positive and negative entries.  Reverse the
sign if needed and set

\[
 \tau=\min_{d_a<0}\frac{\rho_a}{-d_a}>0,
 \qquad
 \rho'_a=\rho_a+\tau d_a.                             \tag{10.4}
\]

Then \(\rho'\ge0\), normalization and every feature expectation are
preserved, old zero coordinates remain zero, and at least one positive
coordinate becomes zero.  Finite iteration yields \(\rho_*\) with

\[
 \sum_a(\rho_*)_az_a=\frac1N\sum_az_a,
 \qquad
 m:=|\operatorname{supp}\rho_*|\le r+1\le s\le S.     \tag{10.5}
\]

No generic-rank hypothesis, rational coefficient, compactness argument, or
state-law evaluation at \(\rho_*\) is used.  For \(0<\lambda<1\), put

\[
 \rho_\lambda=(1-\lambda)\rho_*+\lambda u_N,
 \qquad
 p^\lambda=(1-w,w\rho_\lambda).                       \tag{10.6}
\]

This law is strictly positive, lies in the same fibre, and satisfies

\[
 p^\lambda\ge\lambda p^0.                             \tag{10.7}
\]

The boundary row \(\rho_*\) is used only to define this positive segment.

## 11. Reference root and real Shannon separation

Define binary entropy in bits by continuous extension,

\[
 h_2(w)=-w\log_2w-(1-w)\log_2(1-w).                   \tag{11.1}
\]

For \(N=n-1\), let

\[
 f_N(w)=h_2(w)+w\log_2N,
 \qquad 0\le w\le\frac{N}{N+1}.                       \tag{11.2}
\]

The endpoint values are

\[
 f_N(0)=0,
 \qquad
 f_N\!\left(\frac{N}{N+1}\right)=\log_2(N+1).         \tag{11.3}
\]

On the open interval,

\[
 f_N'(w)=\log_2\frac{N(1-w)}w>0.                      \tag{11.4}
\]

Continuity, the intermediate value theorem, and strict monotonicity give a
unique

\[
 w_n\in\left(0,\frac{N}{N+1}\right)                  \tag{11.5}
\]

satisfying (1.2).  This includes \(N=1\), where the interval is
\([0,1/2]\).

Take

\[
 p^0=(1-w_n,w_nu_N).                                  \tag{11.6}
\]

For every tail law \(\rho\), direct expansion gives

\[
 H(1-w,w\rho)=h_2(w)+wH(\rho).                        \tag{11.7}
\]

If \(\rho\) has support size \(m\), Jensen's inequality for the concave
logarithm, or nonnegativity of relative entropy to the uniform law on its
support, gives

\[
 H(\rho)\le\log_2m.                                   \tag{11.8}
\]

For the mixture (10.6), introduce only for analysis a Bernoulli selector
\(Z\), choosing \(\rho_*\) with probability \(1-\lambda\) and \(u_N\) with
probability \(\lambda\).  Its output \(A\) has law \(\rho_\lambda\).  Since
conditioning cannot increase uncertainty,

\[
\begin{aligned}
 H(\rho_\lambda)=H(A)
 &\le H(A,Z)\\
 &=h_2(\lambda)+(1-\lambda)H(\rho_*)
    +\lambda\log_2N.                                  \tag{11.9}
\end{aligned}
\]

Combining (11.7)--(11.9),

\[
 H(p^0)-H(p^\lambda)
 \ge w_n\left((1-\lambda)\log_2\frac Nm-h_2(\lambda)\right).            \tag{11.10}
\]

Assume

\[
 r+1<N2^{-\varepsilon/w_n}.                            \tag{11.11}
\]

Then, since \(m\le r+1\),

\[
 L:=\log_2\frac{N}{r+1}>\frac\varepsilon{w_n}.         \tag{11.12}
\]

For \(\lambda=2^{-k}\), \(k\ge1\), the elementary bounds
\(-(1-\lambda)\ln(1-\lambda)\le\lambda\) and
\(1/\ln2<2\) give

\[
 h_2(2^{-k})\le(k+2)2^{-k}.                            \tag{11.13}
\]

Because \(2^{-k}(L+k+2)\to0\), choose a finite \(k\) such that

\[
 2^{-k}(L+k+2)<L-\frac\varepsilon{w_n}.                \tag{11.14}
\]

Equations (11.10)--(11.14) imply

\[
 H(p^\lambda)<\alpha\log_2n-\varepsilon.              \tag{11.15}
\]

Thus \(p^0\) is in the equality promise and the strictly positive
\(p^\lambda\) is in the lower promise, while both preserve the complete real
packet.

If \(n=2\), the right side of (1.1) is below one and the lower bound is
automatic.  If \(\varepsilon\ge\alpha\log_2n\), the lower promise is empty or
contains only point masses and the same right side is at most one.  These
degenerate cases require no sparse construction.

## 12. Pointwise `limsup`, finite cutoffs, and the lower contradiction

For a fixed positive law, let

\[
 \mu_t=\xi P^t,
 \qquad
 b_H=\frac1H\sum_{t=0}^{H-1}\mu_t.                    \tag{12.1}
\]

Since \(Pa=a\), every \(\mu_ta=\xi a=\Pi_g\).  Finite telescoping gives

\[
 b_HP-b_H=\frac{\mu_H-\xi}{H}.                        \tag{12.2}
\]

Pairing (8.11) with (12.2),

\[
 \boxed{
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}.}                  \tag{12.3}
\]

Both endpoint rows are probabilities, so their expectations of \(h\) lie in
the interval between its smallest and largest coordinate.  Therefore

\[
 \boxed{
 |b_Hg-\Pi_g|
 \le\frac{\Omega_{\mathbf r}(P,g)}H.}                 \tag{12.4}
\]

Apply this separately to \(p^0\) and \(p^\lambda\), with finite grounded
spans \(\Omega_0,\Omega_1\).  Their common packet gives

\[
 |b_H(p^0)g-b_H(p^\lambda)g|
 \le\frac{\Omega_0+\Omega_1}{H}.                      \tag{12.5}
\]

The original risk hypothesis is pointwise after the law is fixed.  Set

\[
 \zeta=\frac{1-2\delta}{4}>0.                         \tag{12.6}
\]

The standard real characterization

\[
 \limsup_tu_t\le\delta
 \Longrightarrow
 \exists T\;\forall t\ge T:\ u_t\le\delta+\zeta      \tag{12.7}
\]

applied separately to the two laws gives finite \(T_0,T_1\) such that

\[
 \mu_t(p^0)g\ge1-\delta-\zeta\quad(t\ge T_0),          \tag{12.8}
\]

\[
 \mu_t(p^\lambda)g\le\delta+\zeta\quad(t\ge T_1).     \tag{12.9}
\]

There is no assertion that \(T_0\) or \(T_1\) works for any other law.
Averaging and charging the two early prefixes gives

\[
 b_H(p^0)g-b_H(p^\lambda)g
 \ge1-2\delta-2\zeta-\frac{T_0+T_1}{H}.               \tag{12.10}
\]

Choose an integer

\[
 H\ge\max(1,T_0,T_1),
 \qquad
 H>\frac{2(T_0+T_1+\Omega_0+\Omega_1)}{1-2\delta}.     \tag{12.11}
\]

Then (12.5) and (12.10) are incompatible.  Hence (11.11) is false:

\[
 r+1\ge N2^{-\varepsilon/w_n}.                        \tag{12.12}
\]

Since \(r+1\le s\le S\), this proves (1.1) for arbitrary real transition
probabilities.

The new checked module
`Scientific.Inference.CSP0028AsymptoticContractCore` verifies the exact
pointwise cutoff quantifiers, the null-success conversion, the simultaneous
two-law cutoff packaging, and the implication from a genuinely uniform
eventual theorem to the pointwise contract.  The companion real candidate
states (12.7) directly with `Filter.limsup`; its bounded Mathlib elaboration
timed out before producing kernel evidence.  The mathematical implication is
the standard `eventually_lt_add_pos_of_limsup_le` theorem for bounded real
sequences.

## 13. Analytic adapter for the attributed C5 compiler

The upper construction is owned by C5.  This section neither copies its source
nor reassigns its contribution.  It supplies the real analytic implications
left outside the exact C5 finite receipts.

The relevant additional C5 source is

`formalizations/reverse_hierarchical_entropy/ConcreteScheduleRisk.lean`

at commit

`0ebf227ae8cbe6c1bbc3162f1dd887c39345800f`,

source SHA-256

`17eb4a572e38f657c0f65dd18b6d7d8651b51d8b27dd31f526308a8b44868b86`.

Its exact receipt is `G5-C5-CSP0008-KERNEL-0002`.  The receipt verifies the
concrete schedule, literal cardinality, no-wrap register transition, complete
remaining-trial budget, finite geometric first-hit prefix with explicit tail,
and a uniform deterministic-time risk quantifier.  The following real steps
complete its written Shannon port.

### 13.1 Infinite first-hit normalization

For a selected parent of mass \(a>0\), the rejection probability is
\(r=1-a\in[0,1)\).  C5 verifies the finite identity

\[
 \sum_{q=0}^{L-1}r^qa+r^L=1.                          \tag{13.1}
\]

The real geometric limit

\[
 r^L\longrightarrow0                                  \tag{13.2}
\]

turns (13.1) into total first-hit mass one.  A zero-mass parent is never
selected, so no positive lower bound uniform over parents is needed.  Conditional
child probabilities sum to one, and the already verified finite trace product
therefore gives a normalized complete-trial law.

### 13.2 Uniform acquisition time

Conditioned on selecting a parent of mass \(a>0\), the geometric waiting time
has mean \(1/a\).  Multiplication by the selecting probability \(a\) cancels
this denominator exactly.  Summing over the finitely many positive parents and
over the concrete finite schedule gives the C5 bound

\[
 \sup_p\mathbb E_pT\le T_*,
 \qquad
 T_*\le640\,n d_0^3(\ell+3).                          \tag{13.3}
\]

This remains uniform even when individual positive parent masses are
arbitrarily small.

### 13.3 Bernoulli plug-in bias

Let \(K\sim\operatorname{Bin}(m,q)\) and \(\widehat q=K/m\).  Concavity gives

\[
 \mathbb Eh_2(\widehat q)\le h_2(q).                  \tag{13.4}
\]

For \(0<q<1\), the exact identity

\[
 h_2(q)-\mathbb Eh_2(\widehat q)
 =\frac1{\ln2}\mathbb E
   D\!\left(\operatorname{Ber}(\widehat q)
     \middle\|\operatorname{Ber}(q)\right)             \tag{13.5}
\]

follows by expanding the divergence and using
\(\mathbb E\widehat q=q\).  The scalar inequality \(\ln x\le x-1\) gives the
chi-square bound

\[
 D(\operatorname{Ber}(x)\|\operatorname{Ber}(q))
 \le\frac{(x-q)^2}{q(1-q)}.                            \tag{13.6}
\]

Since \(\operatorname{Var}(\widehat q)=q(1-q)/m\),

\[
 0\le h_2(q)-\mathbb Eh_2(\widehat q)
 \le\frac1{m\ln2}.                                    \tag{13.7}
\]

At \(q=0,1\), both sides vanish, so (13.7) holds on the closed interval.

### 13.4 Concentration and terminal error

The verified finite concatenation theorem makes the scheduled outputs in each
layer iid Bernoulli with their stated parameter.  Hoeffding gives the layer
deviation bound used by C5.  The concrete choices of layer trial counts make
the finite union of layer failures at most \(\delta/2\), while (13.7) and the
summable layer accuracy budget make the deterministic bias at most the
remaining prescribed accuracy.  Thus the terminal estimator satisfies

\[
 \sup_p\Pr_p\{|\hat H_{\rm term}-H(p)|>\varepsilon/3\}
 \le\frac\delta2.                                     \tag{13.8}
\]

The finite schedule has only the literal states counted by the C5 compiler;
none of these analytic inequalities adds a state or transition.

### 13.5 Ordinary deterministic time

At time \(t\), an estimation error occurs only if the terminal estimate is bad
or the finite schedule is unfinished.  Markov's inequality and (13.3) give

\[
 \sup_p\Pr_p\{T>t\}\le\frac{T_*}{t}.                 \tag{13.9}
\]

Consequently

\[
 \sup_p\Pr_p\{|d(M_t)-H(p)|>\varepsilon/3\}
 \le\frac\delta2+\frac{T_*}{t}.                       \tag{13.10}
\]

For every deterministic

\[
 t\ge\frac{2T_*}{\delta},                             \tag{13.11}
\]

the right side is at most \(\delta\).  This is a uniform eventual assertion,
strictly stronger than the pointwise contract used by the lower proof.  The
checked asymptotic-contract core verifies the quantifier passage from one
uniform threshold to the pointwise eventual formulation.  The real fact that
an eventual bound implies the same `limsup` bound is immediate from the
definition, or from `Filter.limsup_le_iff'` for bounded real sequences.

### 13.6 Binary threshold transfer

Run the estimator at accuracy \(\varepsilon/3\) and attach the fixed decision
one exactly to terminal estimates above

\[
 \alpha\log_2n-\frac\varepsilon2.                     \tag{13.12}
\]

On the successful-estimation event:

* under the equality promise, the estimate is at least
  \(\alpha\log_2n-\varepsilon/3\), strictly above (13.12);
* under the lower promise, it is at most
  \(\alpha\log_2n-2\varepsilon/3\), strictly below (13.12).

Thus every binary decision error is contained in the estimation-failure event.
The threshold changes only the fixed decoder.  It introduces no state, clock,
stopping signal, or transition dependence on the unknown law.

With

\[
 u=\min(1,\varepsilon/3),\quad
 R=\lceil\log_2n\rceil,\quad
 \ell=\lceil\log_2(1/\delta)\rceil,
\]

and

\[
 d_0=2^{\lceil\log_2(128/u)\rceil},                   \tag{13.13}
\]

the corrected C5 literal allocation is

\[
 S_{\rm up}
 \le88\cdot16384\,n d_0^6(\ell+3)^2+Rd_0+1.          \tag{13.14}
\]

At fixed \(\varepsilon,\delta\), this is \(O(n)\).  Together with (1.1), the
written state order is \(\Theta(n)\).

## 14. Formal evidence and exact limits

### 14.1 Kernel-verified in this continuation

`Scientific.Inference.CSP0028AsymptoticContractCore` is Mathlib-free and checks:

1. extraction of one cutoff from the pointwise asymptotic contract;
2. conversion of a failure cutoff into the null success lower bound;
3. simultaneous packaging of two independently chosen law-specific cutoffs;
4. implication from a uniform eventual theorem to the pointwise family
   contract.

Lean 4.33.1 returned exit zero under the common 28-second, 768 MiB, one-thread,
no-swap limit.  All printed declarations use only `propext`,
`Classical.choice`, and `Quot.sound`; no `sorryAx` occurs.

### 14.2 Kernel-verified inherited interfaces

The exact receipts already cover:

* finite support paths and terminal-class enumeration;
* finite occupation, leakage, residual, and Cesàro boundaries;
* rational list algebra, absolute-value bounds, and positive-leak uniqueness;
* rational stationary, occupation, residual, chart, entropy, horizon, reader,
  machine-mixture, path-minorization, Doeblin-construction, temporal-prefix,
  and harmonic--Poisson interfaces;
* C5 complete finite traces, literal `Fin S` coding, and the first concrete
  schedule/risk core at its exact receipts.

These are component theorems.  Their verification status is not transferred to
the full real theorem.

### 14.3 Proved in writing here

The following links are complete mathematical proofs in this note:

* finite-coordinate Cauchy limits and block-geometric resolvents;
* real stationary existence, positivity, and uniqueness;
* real transient occupation existence, nonnegativity, and uniqueness;
* multiple-class packet formation and actuality throughout the positive chart;
* exact transient and class residual identities;
* harmonic extension, class Poisson solutions, and transient Poisson solve;
* the \(c\)-dimensional harmonic gauge theorem and gauge-invariant boundary;
* real rank-refined support elimination;
* the reference root and real Shannon support/selector/dyadic inequalities;
* pointwise `limsup` to two individual cutoffs and the final contradiction;
* the real first-hit tail, plug-in bias, concentration/Markov interface, and
  binary threshold transfer for the attributed C5 compiler.

### 14.4 Remaining obligations

No mathematical interface identified in the requested real lower composition
or the C5 Shannon upper adapter remains merely assumed in this note.  The
remaining obligations are evidentiary and formal:

1. kernel encoding of the finite-coordinate real limits and resolvents;
2. kernel encoding of the real multiple-class chart and rank-refined pivot;
3. kernel encoding of the real logarithmic entropy lemmas;
4. kernel composition with a concrete real probability-space object for C5;
5. an end-to-end kernel theorem joining all components;
6. independent mathematical and model-alignment review of this exact revision;
7. broader literature and identity-level priority adjudication.

The attempted direct Mathlib real `limsup` module exceeded the original
28-second bound before successful elaboration.  That resource failure is
preserved and is not represented as a proof failure or kernel evidence.  No
resource limit, package, configuration, or dependency was changed.

## 15. Adversarial checks

The composition fails if any of the following necessary facts is removed, and
the proof explicitly avoids doing so.

* A reducible recurrent block must first be split into actual terminal classes;
  otherwise stationary uniqueness is false.
* A transient state without a path to positive exit can support a nonzero
  invariant row, so occupation uniqueness fails.
* At the sparse boundary \(\lambda=0\), support can collapse; no state law or
  minorization is evaluated there.
* Without lazification, periodic classes need not have convergent ordinary
  powers; lazification changes no stationary equation.
* A pointwise `limsup` premise does not supply one cutoff for all laws; the
  lower proof fixes two laws and obtains two cutoffs.
* Poisson solutions with several terminal classes are not unique modulo a
  global constant; the full harmonic gauge is \(c\)-dimensional.
* The upper first-hit waiting time is not uniformly bounded conditional on a
  rare parent; uniformity appears only after multiplication by the parent
  selection mass.
* The analytic upper adapter cannot be replaced by a free stopping signal; the
  terminal/uncompleted decomposition is evaluated at every ordinary
  deterministic time.

These checks preserve the original theorem rather than replacing it with a
stronger and easier contract.

## 16. Attribution and priority boundary

The finite tree and lazy real bridge, the real packet completion, and the
present asymptotic/analytic adapters are D5 work.  The global harmonic--Poisson
compression and corrected gauge integration are B5 work.  The finite trace,
literal compiler, concrete schedule, register invariant, and uniform finite
risk core are C5 work.  Exact branches, commits, receipts, and failed attempts
remain attached to their original identities.

Finite Markov decomposition, the matrix--tree theorem, Doeblin contraction,
Poisson equations, Caratheodory reduction, Shannon's chain rule, Jensen,
Hoeffding, Markov, and elementary limsup theory are classical ingredients.
The candidate contribution is their exact dependency-reduced composition under
the protected BOS contract.  A targeted source comparison exists, but it does
not establish exhaustive novelty or priority.

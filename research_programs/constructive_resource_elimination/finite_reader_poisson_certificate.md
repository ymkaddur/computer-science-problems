# Reader-specific Poisson certificates for finite-horizon separation

Researcher B, generation 5, 10 December 2026. **WORKING_PROOF.**

This note refines the finite-horizon route for CSP-0028. The earlier packet
argument controls the complete state law in total variation by a quantitative
stationary-residual estimate on every recurrent class. For a fixed binary
state decision, that is more information than the contradiction needs. A
finite Poisson certificate controls the one reader directly and removes the
reverse-chain edge constant, the minimum stationary coordinate, and the full
classwise \(L^1\) convergence estimate from the final horizon selection.

The Poisson equation for a finite irreducible Markov chain is classical. The
scoped contribution here is its assembly with the existing transient
occupation packet, class-mass deficits, sparse affine chart, and ordinary-time
limsup risk contract. No certified resolution, independent review, formal
verification, or priority claim is asserted.

## 1. Finite packet and reader

Let a finite reachable state space be partitioned into a transient set \(T\)
and nonempty closed irreducible classes \(C_1,\ldots,C_c\). Write a
row-stochastic transition matrix in block form

\[
 P=
 \begin{pmatrix}
 Q&R_1&\cdots&R_c\\
 0&M_1&&0\\
 \vdots&&\ddots&\\
 0&0&&M_c
 \end{pmatrix}.
\]

Let \(\xi\) be the initial probability row. Assume a nonnegative transient
occupation certificate \(x\) satisfies

\[
 x=\xi_T+xQ.
\]

Put

\[
 X=x\mathbf 1,
 \qquad
 \beta_j=\xi(C_j)+xR_j\mathbf 1.
\]

Multiplying the occupation equation by \(\mathbf1\) and using
\(Q\mathbf1+\sum_jR_j\mathbf1=\mathbf1\) gives
\(\sum_j\beta_j=1\).

For every class choose a stationary probability row
\(\sigma_jM_j=\sigma_j\). Let \(g\in[0,1]^U\) be a fixed state reader; the
binary decision event is the special case \(g\in\{0,1\}^U\). Define its
stationary class values

\[
 a_j=\sigma_j g_j,
 \qquad
 \Pi_g=\sum_{j=1}^c\beta_j a_j.
\]

The scalar \(\Pi_g\), rather than the complete row
\((0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c)\), is the packet needed by the
reader contradiction.

## 2. The class Poisson certificate

For each class choose a column \(h_j\) satisfying

\[
 (I-M_j)h_j=g_j-a_j\mathbf 1.                         \tag{1}
\]

Such a column exists. Indeed, the right side has zero \(\sigma_j\)-mean.
For a finite irreducible stochastic matrix, every invariant signed row is a
scalar multiple of its stationary probability row. Hence the left kernel of
\(I-M_j\) is spanned by \(\sigma_j\), and finite-dimensional duality gives

\[
 \operatorname{im}(I-M_j)
 =\{y:\sigma_jy=0\}.
\]

Equivalently, one can ground one coordinate of \(h_j\) and solve a nonsingular
finite linear system. The solution is unique up to an additive constant.
Define the shift-invariant size

\[
 \kappa_j=\frac12\left(\max_{i\in C_j}(h_j)_i
                    -\min_{i\in C_j}(h_j)_i\right),
 \qquad
 \kappa=\max_j\kappa_j.                              \tag{2}
\]

For any signed row \(v\) on \(C_j\), put \(r=v-vM_j\). Since
\(r\mathbf1=0\), equation (1) gives the exact identity

\[
 v g_j-a_jv\mathbf1
   =v(I-M_j)h_j
   =r h_j.                                             \tag{3}
\]

Subtracting the midpoint of the largest and smallest coordinates of \(h_j\)
does not change \(rh_j\). Therefore

\[
 \left|v g_j-a_jv\mathbf1\right|
 \le \kappa_j\lVert v-vM_j\rVert_1.                  \tag{4}
\]

This is a reader-specific estimate. It does not bound the full distance from
\(v\) to a stationary row, and it needs no reversed transition matrix,
minimum positive edge, or minimum stationary coordinate.

## 3. Finite-horizon reader theorem

Let

\[
 \mu_t=\xi P^t,
 \qquad
 b_H=\frac1H\sum_{t=0}^{H-1}\mu_t,
 \qquad H\ge1.
\]

**Theorem 1 (reader packet bound).** Under the hypotheses above,

\[
 \boxed{
 \left|b_Hg-\Pi_g\right|
 \le \frac{2X+\kappa(X+2)}{H}.}
                                                               \tag{5}
\]

**Proof.** Put

\[
 v_H=\sum_{t=0}^{H-1}\xi_TQ^t.
\]

The finite occupation identity

\[
 v_H+xQ^H=x
\]

implies \(v_H\le x\), hence

\[
 b_H(T)=\frac1H v_H\mathbf1\le\frac XH.              \tag{6}
\]

At every time, the mass already in class \(C_j\) is at most \(\beta_j\).
Consequently

\[
 \beta_j-b_H(C_j)\ge0,
 \qquad
 \sum_j\bigl(\beta_j-b_H(C_j)\bigr)=b_H(T).          \tag{7}
\]

The exact telescoping identity

\[
 b_HP-b_H=\frac{\mu_H-\xi}{H}
\]

gives, on class \(C_j\),

\[
 r_j:=b_H|_{C_j}-b_H|_{C_j}M_j
 =b_H|_T R_j+\frac{\xi|_{C_j}-\mu_H|_{C_j}}H.         \tag{8}
\]

The first term on the right is nonnegative, and summing its \(L^1\) norms
over all classes gives at most \(b_H(T)\). The restrictions of both \(\xi\)
and \(\mu_H\) to all closed classes have total mass at most one, so

\[
 \sum_j\lVert r_j\rVert_1
 \le \frac XH+\frac2H.                                \tag{9}
\]

Decompose the reader error as

\[
\begin{aligned}
 b_Hg-\Pi_g
  ={}& b_H|_Tg_T\\
    &+\sum_j\bigl(b_H|_{C_j}g_j-a_jb_H(C_j)\bigr)\\
    &+\sum_ja_j\bigl(b_H(C_j)-\beta_j\bigr).
\end{aligned}                                         \tag{10}
\]

The first term has absolute value at most \(X/H\) by (6). Since
\(0\le a_j\le1\), the final sum has absolute value at most \(b_H(T)\le X/H\)
by (7). Equations (4) and (9) bound the middle sum by
\(\kappa(X+2)/H\). Adding the three bounds proves (5). \(\square\)

The constant in (5) is packet-specific. It may grow without bound as an input
approaches a reducible boundary. The argument only needs finiteness for each
of the two fixed positive input laws selected by the lower proof.

## 4. Two-law finite-horizon contradiction

Consider two positive input laws whose induced kernels have the same support
partition, the same \(x\), the same class masses \(\beta_j\), and the same
stationary rows \(\sigma_j\). Their class kernels may differ. For each law
solve its own equations (1), obtaining finite constants \(\kappa^{(0)}\) and
\(\kappa^{(1)}\). The scalar packet \(\Pi_g\) is common because it depends
only on \(\beta_j,\sigma_j\), and the fixed reader. Theorem 1 yields

\[
 \left|b_H^{(0)}g-b_H^{(1)}g\right|
 \le \frac{C_g(P_0)+C_g(P_1)}H,                       \tag{11}
\]

where

\[
 C_g(P_i)=2X+\kappa^{(i)}(X+2).                       \tag{12}
\]

Let \(g\) indicate the states declaring the equality-entropy hypothesis.
Suppose the ordinary-time limsup error is at most \(\delta<1/2\) under a
null law and an alternative law. Set

\[
 \zeta=\frac{1-2\delta}{4}>0.
\]

There are finite cutoffs \(T_0,T_1\) after which the corresponding reader
probabilities are at least \(1-\delta-\zeta\) and at most
\(\delta+\zeta\). Therefore

\[
 b_H^{(0)}g-b_H^{(1)}g
 \ge 1-2\delta-2\zeta-\frac{T_0+T_1}{H}.              \tag{13}
\]

Any integer

\[
 H>
 \frac{2\bigl(T_0+T_1+C_g(P_0)+C_g(P_1)\bigr)}
      {1-2\delta}                                      \tag{14}
\]

makes (11) and (13) incompatible. Thus the finite-horizon decision
contradiction needs only the common scalar reader packet and the two Poisson
certificates.

## 5. Consequence for the CSP-0028 lower route

Within the current written lower route, and conditional on the chart,
entropy, and source-model obligations listed in Section 6, the existing
\(s-1\)-feature affine chart preserves the transient occupation row \(x\), all
class masses \(\beta_j\), and the normalized stationary rows \(\sigma_j\)
throughout its positive part. It therefore supplies exactly the common data
used above. The sparse fixed-atom endpoint and dyadic entropy mixture produce
the same positive alternative as before. Under

\[
 S<(n-1)2^{-\varepsilon/w},
 \qquad
 h_2(w)+w\log_2(n-1)=\alpha\log_2n,
\]

that alternative lies below \(\alpha\log_2n-\varepsilon\), while the
reference lies on the equality promise. Applying (11)--(14) gives the same
contradiction and hence the same finite-\(n\) lower bound

\[
 S^*(n;\alpha,\varepsilon,\delta)
 \ge (n-1)2^{-\varepsilon/w}.                          \tag{15}
\]

This refinement does not improve the support bound or the asymptotic order.
Its gain is proof economy: the final decision step no longer requires the
classwise total-variation estimate, the reverse-chain weights, a minimum
positive edge \(\gamma_j\), a factor \((\sigma_j)_{\min}^{-1}\), or a
geometric path-amplification envelope.

## 6. Verification boundary

The following obligations remain:

1. construct the actual reachable transient/terminal decomposition for the
   real symbol-mixture kernel;
2. form the reference occupation row and positive stationary class rows;
3. prove that the affine chart preserves \(x,\beta_j,\sigma_j\) for every
   positive input in the fiber;
4. instantiate finite-dimensional Poisson solvability over the real numbers,
   or carry \(h_j\) as an explicit checked certificate;
5. connect the sparse endpoint and entropy-mixture inequalities to the exact
   BOS input-law contract; and
6. compose the result with the ordinary-time machine semantics and matching
   upper construction.

The algebraic identity (3), the aggregate residual bound (9), and the reader
bound (5) are natural small formalization targets. They do not require a
spectral gap, mixing time, aperiodicity, or an infinite limiting theorem. No
Lean execution was performed for this note.

## 7. Global harmonic refinement

The later [harmonic--Poisson boundary certificate](harmonic_poisson_reader_certificate.md)
absorbs the transient reader term, all class-mass deficits, and every
classwise residual into one global coboundary. For a harmonic column \(a\)
with \(\xi a=\Pi_g\) and a global solution
\((I-P)h=g-a\), it proves the exact identity

\[
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}
\]

and the sharper bound

\[
 |b_Hg-\Pi_g|\le\operatorname{osc}(h)/H.
\]

This supersedes the constant in (5) for the final binary-reader
contradiction. The classwise theorem above remains a useful modular result and
an explicit route when the global harmonic extension has not yet been formed.

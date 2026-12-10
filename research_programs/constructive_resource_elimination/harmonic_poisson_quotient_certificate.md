# Gauge-optimal harmonic--Poisson certificates

10 December 2026.

Status: **WORKING_PROOF / WRITTEN_PROVED SUPPLEMENT**.

This supplement strengthens the corrected harmonic--Poisson interface used by
CSP-0028.  It does not change the theorem source pinned for independent review,
the finite lower bound, or any maturity state.  Its purpose is to remove the
remaining arbitrary choice of one representative in every terminal class from
the numerical boundary constant.

The corrected global equation has an affine family of solutions

\[
  \mathcal P(P,g,a)
  :=\{h\in\mathbb R^U:(I-P)h=g-a\}
  =h_0+\ker(I-P).
\]

The exact endpoint term is constant on this affine family, but the oscillation
of a displayed representative need not be.  The natural certificate is
therefore the least oscillation over the full harmonic gauge class.

## 1. Setting

Let \(U\) be a nonempty finite state set, let \(P\) be row-stochastic on
\(U\), and let \(\xi\) be a probability row.  Let \(g,a\in\mathbb R^U\)
satisfy

\[
  Pa=a,
  \qquad
  \mathcal P(P,g,a)\ne\varnothing.
  \tag{1.1}
\]

Write

\[
  \Pi_g=\xi a,
  \qquad
  \mu_t=\xi P^t,
  \qquad
  b_H=\frac1H\sum_{t=0}^{H-1}\mu_t.
  \tag{1.2}
\]

For a column \(v\), put

\[
  \operatorname{osc}(v)=\max_{i\in U}v_i-\min_{i\in U}v_i.
  \tag{1.3}
\]

The harmonic space is

\[
  \mathcal H(P)=\ker(I-P).
  \tag{1.4}
\]

Global constants belong to \(\mathcal H(P)\).  If the support graph has
\(c\) terminal communicating classes, then
\(\dim\mathcal H(P)=c\).

## 2. Quotient oscillation

### Definition 2.1 -- gauge-optimal certificate

For any supplied solution \(h_0\in\mathcal P(P,g,a)\), define

\[
  \boxed{
  \Omega_{\rm q}(P,g,a)
  :=\inf_{q\in\mathcal H(P)}
       \operatorname{osc}(h_0+q).}
  \tag{2.1}
\]

This does not depend on the supplied solution.  If
\(h_1=h_0+q_1\), then translation by \(q_1\) permutes
\(\mathcal H(P)\), so the two infima agree.  Equivalently,

\[
  \Omega_{\rm q}(P,g,a)
  =\inf_{h\in\mathcal P(P,g,a)}\operatorname{osc}(h).
  \tag{2.2}
\]

It is the quotient distance, in the oscillation seminorm, from one Poisson
solution to the harmonic subspace.

### Theorem 2.2 -- the infimum is attained

There exists \(h_*\in\mathcal P(P,g,a)\) such that

\[
  \operatorname{osc}(h_*)=\Omega_{\rm q}(P,g,a).
  \tag{2.3}
\]

**Proof.** Fix one state \(i_*\in U\).  Since constant columns are harmonic,
every Poisson solution has a gauge-equivalent representative satisfying
\(h(i_*)=0\).  Let

\[
  \mathcal P_0
  =\{h\in\mathcal P(P,g,a):h(i_*)=0\}.
\]

This is a nonempty closed affine subset of the finite-dimensional space
\(\mathbb R^U\).  For every \(h\in\mathcal P_0\),
\(\min h\le0\le\max h\), hence

\[
  \|h\|_\infty\le\operatorname{osc}(h).
  \tag{2.4}
\]

Take a minimizing sequence in \(\mathcal P_0\).  After discarding finitely
many terms its oscillations are bounded by one fixed finite number, and (2.4)
makes the sequence bounded in \(\mathbb R^U\).  A convergent subsequence exists.
Its limit lies in \(\mathcal P_0\), and continuity of maximum and minimum on a
finite carrier gives (2.3). \(\square\)

For any representative-grounded solution used in the corrected canonical
proof,

\[
  \Omega_{\rm q}(P,g,a)
  \le \Omega_{\mathbf r}(P,g).
  \tag{2.5}
\]

Equality is automatic when the chain has one terminal class, because then the
only harmonic gauges are global constants and oscillation is already invariant.

## 3. Explicit terminal-class basis and finite LP

Use the block decomposition

\[
P=
\begin{pmatrix}
Q&R_1&\cdots&R_c\\
0&M_1&&0\\
\vdots&&\ddots&\\
0&0&&M_c
\end{pmatrix},
\tag{3.1}
\]

where \(I-Q\) is invertible.  For each terminal class define the absorption
harmonic column \(q^{(j)}\) by

\[
 q^{(j)}|_{C_k}=\mathbf1_{\{j=k\}}\mathbf1,
 \qquad
 (I-Q)q_T^{(j)}=R_j\mathbf1.
 \tag{3.2}
\]

Then

\[
 Pq^{(j)}=q^{(j)},
 \qquad
 \mathcal H(P)=\operatorname{span}\{q^{(1)},\ldots,q^{(c)}\}.
 \tag{3.3}
\]

Indeed, a harmonic column is constant on every finite irreducible terminal
class, and its transient coordinates are uniquely determined by those class
constants.  Moreover,

\[
  \sum_{j=1}^c q^{(j)}=\mathbf1.
  \tag{3.4}
\]

The terminal coordinates of (3.4) are immediate.  On the transient block,
row stochasticity gives

\[
  \sum_jR_j\mathbf1=(I-Q)\mathbf1,
\]

and invertibility of \(I-Q\) gives the claim.

Let \(h_0\) be any Poisson solution.  By (3.3), every solution has the form

\[
  h(d)=h_0+\sum_{j=1}^c d_jq^{(j)}.
  \tag{3.5}
\]

Adding the same scalar to every \(d_j\) adds a global constant by (3.4) and
does not change oscillation.  Thus set \(d_c=0\).  The optimal constant is the
value of the finite linear program

\[
\begin{array}{ll}
\text{minimize} & u-\ell\\[2mm]
\text{over} & d_1,\ldots,d_{c-1},\ell,u\in\mathbb R\\[1mm]
\text{subject to} &
\ell\le h_0(i)+\displaystyle\sum_{j<c}d_jq^{(j)}(i)\le u
\quad(i\in U).
\end{array}
\tag{3.6}
\]

### Theorem 3.1 -- LP characterization

The optimum of (3.6) exists and equals
\(\Omega_{\rm q}(P,g,a)\).

**Proof.** Every choice of \(d\) produces a Poisson solution, and choosing its
actual minimum and maximum gives a feasible pair \((\ell,u)\) with objective
equal to its oscillation.  Conversely, every feasible triple bounds the
oscillation of the corresponding solution by \(u-\ell\).  Equation (3.4)
shows that imposing \(d_c=0\) loses no oscillation value.  The existence result
of Theorem 2.2 supplies an optimal feasible point. \(\square\)

Thus the gauge-optimal temporal constant is a finite certificate.  It requires
no limiting distribution, spectral gap, mixing estimate, or choice of terminal
representatives.

## 4. Sharp endpoint inequality

For a signed row \(\nu\), let

\[
  \|\nu\|_1=\sum_{i\in U}|\nu_i|.
\]

### Lemma 4.1 -- oscillation dual bound

If \(\nu\mathbf1=0\), then for every column \(v\),

\[
  |\nu v|
  \le\frac12\|\nu\|_1\operatorname{osc}(v).
  \tag{4.1}
\]

**Proof.** Put

\[
  m=\frac{\max_i v_i+\min_i v_i}{2}.
\]

Since \(\nu\mathbf1=0\), one has \(\nu v=\nu(v-m\mathbf1)\).  Also

\[
  \|v-m\mathbf1\|_\infty
  =\frac12\operatorname{osc}(v).
\]

Hölder's finite-sum inequality gives (4.1). \(\square\)

For probability rows \(\rho,\sigma\), write

\[
  d_{\rm TV}(\rho,\sigma)
  =\frac12\|\rho-\sigma\|_1.
  \tag{4.2}
\]

### Theorem 4.2 -- gauge-optimal harmonic--Poisson boundary

For every integer \(H\ge1\),

\[
  b_Hg-\Pi_g
  =\frac{(\xi-\mu_H)h_*}{H},
  \tag{4.3}
\]

and

\[
  \boxed{
  |b_Hg-\Pi_g|
  \le
  \frac{d_{\rm TV}(\xi,\mu_H)}{H}
       \Omega_{\rm q}(P,g,a)
  \le
  \frac{\Omega_{\rm q}(P,g,a)}{H}.}
  \tag{4.4}
\]

**Proof.** The exact telescoping identity holds for every Poisson solution.
Apply it to the minimizer \(h_*\).  The row
\(\xi-\mu_H\) has total mass zero, so Lemma 4.1 gives the first inequality.
The second follows from \(d_{\rm TV}\le1\). \(\square\)

This refines and implies the representative-grounded estimate:

\[
 |b_Hg-\Pi_g|
 \le\frac{\Omega_{\rm q}}H
 \le\frac{\Omega_{\mathbf r}}H.
 \tag{4.5}
\]

No convergence of \(\mu_H\) is assumed.  The total-variation factor is the
actual finite endpoint distance and may be retained or discarded.

## 5. Two-law contradiction

For two kernels \(P_0,P_1\) with common scalar packet \(\Pi_g\), let
\(a^{(i)}\) be their harmonic reader columns and put

\[
  \Omega_{{\rm q},i}
  =\Omega_{\rm q}(P_i,g,a^{(i)}),
  \qquad
  D_i(H)=d_{\rm TV}(\xi,\xi P_i^H).
  \tag{5.1}
\]

Then

\[
 |b_H^{(0)}g-b_H^{(1)}g|
 \le
 \frac{D_0(H)\Omega_{{\rm q},0}
       +D_1(H)\Omega_{{\rm q},1}}{H}
 \le
 \frac{\Omega_{{\rm q},0}+\Omega_{{\rm q},1}}{H}.
 \tag{5.2}
\]

Consequently the CSP-0028 contradiction may replace the two arbitrary grounded
spans by the two gauge-optimal constants.  It is enough to choose

\[
 H>
 \frac{2(T_0+T_1+\Omega_{{\rm q},0}+\Omega_{{\rm q},1})}
      {1-2\delta}.
 \tag{5.3}
\]

This does not strengthen the state lower bound; it strengthens and canonicalizes
the finite temporal certificate.

## 6. Formalization boundary

The following statements are proved in writing here:

1. independence of \(\Omega_{\rm q}\) from the supplied Poisson solution;
2. attainment of the quotient minimum on a finite carrier;
3. the terminal-class harmonic basis and the identity
   \(\sum_jq^{(j)}=\mathbf1\);
4. the finite LP characterization;
5. the zero-mass oscillation dual inequality; and
6. the total-variation-refined finite boundary and two-law bounds.

No new Lean execution or kernel receipt is claimed.  A direct formalization can
be split into a finite-order component (maximum, minimum and the dual bound), a
finite-dimensional affine-space component (attainment and harmonic basis), and
an LP-equivalence component.  The existing rational supplied-certificate theorem
continues to verify only the exact pairing and scaled boundary in its recorded
scope.

The exact theorem source under human review remains commit
`e5b510b5c81a54a4a7652828d7edc840e6e11c49`, SHA-256
`d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16`.
This supplement is optional strengthening and does not move that review target.


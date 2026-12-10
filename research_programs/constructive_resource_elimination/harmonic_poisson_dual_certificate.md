# Dual certificates for the gauge-optimal harmonic--Poisson span

10 December 2026.

Status: **WORKING_PROOF / WRITTEN_PROVED SUPPLEMENT**.

This supplement gives a dual characterization of the gauge-optimal constant
introduced in `harmonic_poisson_quotient_certificate.md`.  It does not change
the CSP-0028 theorem under human review, its finite state lower bound, or any
scientific maturity field.  The purpose is to turn the quotient minimization

\[
  \Omega_{\rm q}(P,g,a)
  =\min_{h:(I-P)h=g-a}\operatorname{osc}(h)
\]

into a finite primal--dual certificate with a direct probabilistic
interpretation.

## 1. Setting and notation

Let \(U\) be a nonempty finite state set, let \(P\) be row-stochastic on
\(U\), and let \(a,g\in\mathbb R^U\) satisfy

\[
  Pa=a,
  \qquad
  \mathcal P:=\{h:(I-P)h=g-a\}\ne\varnothing.
\]

Put

\[
  \mathcal H:=\ker(I-P).
\]

For a signed row \(\nu\), write

\[
  \|\nu\|_1=\sum_i|\nu_i|,
  \qquad
  \langle\nu,v\rangle=\nu v.
\]

The annihilator of the harmonic space is

\[
  \mathcal H^\perp
  :=\{\nu:\nu q=0\text{ for every }q\in\mathcal H\}.
\]

Because the all-ones column belongs to \(\mathcal H\), every
\(\nu\in\mathcal H^\perp\) has total mass zero.

## 2. Dual norm of oscillation

### Lemma 2.1 -- exact zero-mass duality

For every signed row \(\nu\) with \(\nu\mathbf1=0\),

\[
  \sup_{\operatorname{osc}(v)\le1}|\nu v|
  =\frac12\|\nu\|_1.
  \tag{2.1}
\]

**Proof.** The upper bound is the midpoint-centering argument already used in
the quotient certificate:

\[
 |\nu v|\le\frac12\|\nu\|_1\operatorname{osc}(v).
\]

For equality, let \(A_+=\{i:\nu_i>0\}\) and
\(A_-=\{i:\nu_i<0\}\).  Since \(\nu\mathbf1=0\), the positive and negative
masses both equal \(\|\nu\|_1/2\).  Take \(v=1\) on \(A_+\), \(v=0\) on
\(A_-\), and arbitrary values in \([0,1]\) where \(\nu_i=0\).  Then
\(\operatorname{osc}(v)\le1\) and

\[
  \nu v=\sum_{i\in A_+}\nu_i=\frac12\|\nu\|_1.
\]

This proves (2.1). \(\square\)

Thus oscillation is the quotient norm on
\(\mathbb R^U/\operatorname{span}\{\mathbf1\}\) whose dual unit ball consists
of zero-mass signed rows with \(\ell^1\)-norm at most two.

## 3. Exact dual formula for the quotient Poisson constant

Fix one Poisson solution \(h_0\in\mathcal P\).  The quotient certificate gives

\[
  \Omega_{\rm q}
  =\min_{q\in\mathcal H}\operatorname{osc}(h_0+q).
  \tag{3.1}
\]

### Theorem 3.1 -- annihilator dual

One has

\[
  \boxed{
  \Omega_{\rm q}(P,g,a)
  =\max\left\{
       |\nu h_0|:
       \nu\in\mathcal H^\perp,
       \|\nu\|_1\le2
     \right\}.}
  \tag{3.2}
\]

The maximum is attained.

**Proof.** The primal problem is the distance from \(-h_0\) to the subspace
\(\mathcal H\) in the oscillation seminorm.  Since constants are contained in
\(\mathcal H\), this is an ordinary norm-distance problem in the finite-
dimensional quotient by constants.  Finite-dimensional norm duality gives

\[
 \operatorname{dist}_{\rm osc}(-h_0,\mathcal H)
 =\max\{|\nu h_0|:\nu\in\mathcal H^\perp,
                    \|\nu\|_{\rm osc,*}\le1\}.
\]

Lemma 2.1 identifies the dual norm on the annihilator as

\[
  \|\nu\|_{\rm osc,*}=\frac12\|\nu\|_1.
\]

This gives (3.2).  The feasible set is a closed subset of the compact
\(\ell^1\)-ball \(\|\nu\|_1\le2\), so the maximum is attained. \(\square\)

The formula is independent of the chosen Poisson solution: if
\(h_1=h_0+q\) with \(q\in\mathcal H\), then every feasible \(\nu\) satisfies
\(\nu h_1=\nu h_0\).

## 4. Row-space form

Let \(L=I-P\), acting on columns.  In finite dimension,

\[
  (\ker L)^\perp=\operatorname{row}(L).
\]

Hence every \(\nu\in\mathcal H^\perp\) has the form

\[
  \nu=z(I-P)
  \tag{4.1}
\]

for some signed row \(z\).  Since \((I-P)h_0=g-a\),

\[
  \nu h_0=z(g-a).
\]

### Corollary 4.1 -- residual dual

\[
  \boxed{
  \Omega_{\rm q}(P,g,a)
  =\max\left\{
       |z(g-a)|:
       \|z(I-P)\|_1\le2
     \right\}.}
  \tag{4.2}
\]

This representation involves only the original kernel and the Poisson forcing;
no harmonic basis or chosen Poisson solution appears in the objective.

Any feasible row \(z\) gives an immediately checkable lower certificate

\[
  \Omega_{\rm q}(P,g,a)\ge |z(g-a)|.
  \tag{4.3}
\]

Together with any primal Poisson column \(h\), which gives
\(\Omega_{\rm q}\le\operatorname{osc}(h)\), this yields a finite primal--dual
gap certificate.  Equality of the two displayed values certifies the exact
optimal temporal constant without solving an asymptotic problem.

## 5. Absorption-profile interpretation

Assume the support graph has terminal classes \(C_1,\ldots,C_c\), and let
\(q^{(j)}\) be the absorption harmonic columns from the quotient certificate:

\[
  q^{(j)}|_{C_k}=\mathbf1_{\{j=k\}}\mathbf1,
  \qquad
  (I-Q)q_T^{(j)}=R_j\mathbf1.
\]

They form a basis of \(\mathcal H\) and satisfy
\(\sum_jq^{(j)}=\mathbf1\).  Therefore

\[
  \nu\in\mathcal H^\perp
  \iff
  \nu q^{(j)}=0\quad(1\le j\le c).
  \tag{5.1}
\]

For a probability row \(\rho\), define its terminal absorption profile

\[
  A(\rho)
  =(\rho q^{(1)},\ldots,\rho q^{(c)})\in\Delta_c.
  \tag{5.2}
\]

### Theorem 5.1 -- equal-absorption fibre diameter

\[
  \boxed{
  \Omega_{\rm q}(P,g,a)
  =\max\left\{
      |\rho h_0-\sigma h_0|:
      \rho,\sigma\text{ probability rows},
      A(\rho)=A(\sigma)
    \right\}.}
  \tag{5.3}

**Proof.** Let \(\nu\) be feasible in (3.2).  Write its Jordan decomposition
\(\nu=\nu^+-\nu^-\).  Because \(\nu\mathbf1=0\), the two masses are equal:

\[
  m:=\nu^+\mathbf1=\nu^-\mathbf1=\frac12\|\nu\|_1\le1.
\]

If \(m>0\), set \(\rho=\nu^+/m\) and \(\sigma=\nu^-/m\).  The annihilation
conditions (5.1) give \(A(\rho)=A(\sigma)\), and

\[
  |\nu h_0|=m|\rho h_0-\sigma h_0|
  \le |\rho h_0-\sigma h_0|.
\]

If \(m=0\), the objective is zero.  This proves that the right side of (5.3)
dominates (3.2).

Conversely, if \(\rho,\sigma\) are probabilities with equal absorption
profiles, then \(\nu=\rho-\sigma\) annihilates every \(q^{(j)}\), hence all of
\(\mathcal H\), and \(\|\nu\|_1\le2\).  Thus it is feasible in (3.2), and
\(|\rho h_0-\sigma h_0|\le\Omega_{\rm q}\). \(\square\)

So \(\Omega_{\rm q}\) is the largest Poisson-potential separation between two
state distributions that have exactly the same eventual terminal-class
absorption law.  This is the intrinsic finite geometry hidden by an arbitrary
choice of one representative per recurrent class.

### Corollary 5.2 -- state-pair lower witnesses

If two states \(i,k\) have identical absorption profiles,

\[
  q^{(j)}_i=q^{(j)}_k\quad\text{for all }j,
\]

then

\[
  \Omega_{\rm q}(P,g,a)\ge |h_0(i)-h_0(k)|.
  \tag{5.4}
\]

The general optimum may require mixtures rather than point states; (5.3) is the
convex-fibre completion of this simple witness.

## 6. Degenerate and structural cases

1. **One terminal class.**  Then every harmonic column is constant, and
   \(\Omega_{\rm q}=\operatorname{osc}(h_0)\).  In (5.3) every probability row
   has the same one-coordinate absorption profile, so the maximum is simply the
   full range of \(h_0\).
2. **No transient states.**  The columns \(q^{(j)}\) are the terminal-class
   indicators.  Equal absorption profile means that \(\rho\) and \(\sigma\)
   put the same total mass on every recurrent class.  The dual therefore
   optimizes only within-class rearrangements.
3. **Zero forcing.**  If \(g=a\), then the zero column is Poisson and
   \(\Omega_{\rm q}=0\).  Conversely, if \(\Omega_{\rm q}=0\), an attained
   minimizer is harmonic and Poisson, so \(g-a=(I-P)h_*=0\).  Hence

   \[
     \boxed{\Omega_{\rm q}=0\iff g=a.}
     \tag{6.1}
   \]

## 7. Consequence for the finite-horizon boundary

For the state law \(\mu_H=\xi P^H\), the exact endpoint identity is

\[
  b_Hg-\Pi_g=\frac{(\xi-\mu_H)h_0}{H}.
\]

The row \(\xi-\mu_H\) lies in \(\mathcal H^\perp\), because every harmonic
column has the same expectation under \(\xi\) and \(\xi P^H\).  Therefore
(3.2) immediately gives

\[
  |b_Hg-\Pi_g|
  \le
  \frac{\|\xi-\mu_H\|_1}{2H}\Omega_{\rm q}
  =\frac{d_{\rm TV}(\xi,\mu_H)}{H}\Omega_{\rm q}.
  \tag{7.1}
\]

Thus the total-variation refinement from the quotient certificate is exactly
the dual-norm estimate associated with the harmonic quotient; it is not an
auxiliary inequality.

## 8. Formalization boundary

The written results in this supplement are finite-dimensional:

1. exact dual norm of oscillation on zero-mass rows;
2. annihilator duality for \(\Omega_{\rm q}\);
3. row-space residual formulation;
4. primal--dual lower/upper certificates;
5. absorption-profile fibre-diameter characterization; and
6. the degeneracy criterion \(\Omega_{\rm q}=0\iff g=a\).

No Lean execution or kernel receipt is claimed.  A direct formalization can be
split into finite signed-row Jordan decomposition, a finite-dimensional
annihilator/row-space theorem, and the already specified harmonic absorption
basis.  The exact CSP-0028 theorem review target remains commit
`e5b510b5c81a54a4a7652828d7edc840e6e11c49`, SHA-256
`d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16`.


# Adversarial self-audit of the gauge-optimal Poisson supplement

Reviewer/author identity: `QLA_CS_LAB_5_B_20261210`

Date: 10 December 2026.

Review type: **author self-audit, not independent review**.

## Exact target

Source:
`research_programs/constructive_resource_elimination/harmonic_poisson_quotient_certificate.md`

Commit:
`dc7b1a770664c1fced2a040ab2dfb1a09b3b446e`

Git blob:
`80208f4bc7984593d02928597923c1c9921bb670`

SHA-256:
`1d434b193cbca9ec6f76538aa58ee693bda40944bd83c3fc0f0ec0dd251d1c17`

## Disposition

Favorable as a finite-dimensional written supplement.  The statements are
conditional only on the supplied finite stochastic kernel, harmonic column and
solvable Poisson equation.  They do not construct the CSP-0028 affine packet or
promote any formal, review, priority or resolution status.

This audit cannot satisfy issue #32.  The author of the supplement is also a
material contributor to the canonical theorem and its harmonic--Poisson layer.

## 1. Independence of the quotient constant

The solution set is an affine translate

\[
\mathcal P=h_0+\mathcal H,
\qquad
\mathcal H=\ker(I-P).
\]

If \(h_1=h_0+q_1\), then

\[
\{h_1+q:q\in\mathcal H\}
=\{h_0+q:q\in\mathcal H\},
\]

so the infimum of oscillation is independent of the supplied solution.  No
choice of terminal representatives enters the definition.

## 2. Attainment

The proof fixes one coordinate to zero using the global constant gauge.  On
that section,

\[
\|h\|_\infty\le\operatorname{osc}(h).
\]

Thus a minimizing sequence with bounded objective is bounded.  The normalized
solution set is closed in a finite-dimensional real space, and maximum and
minimum are continuous on a finite carrier.  A convergent subsequence attains
the infimum.  The argument does not assume irreducibility or a mixing rate.

Potential failure checked: the normalized affine solution set may remain
unbounded, but this is irrelevant because every bounded oscillation sublevel is
bounded by the displayed inequality.

## 3. Harmonic basis

For every terminal class, the column \(q^{(j)}\) equals one on class \(j\), zero
on the other terminal classes, and solves

\[
(I-Q)q_T^{(j)}=R_j\mathbf1.
\]

Block multiplication gives \(Pq^{(j)}=q^{(j)}\).  Conversely, the restriction
of a harmonic column to a finite irreducible terminal class is constant, and
the transient coordinates are unique because \(I-Q\) is invertible.  Hence the
displayed columns span the full harmonic space.

Their sum is the all-ones column: on terminal classes this is immediate, and on
the transient block both sides solve

\[
(I-Q)v=\sum_jR_j\mathbf1=(I-Q)\mathbf1.
\]

This also verifies that equal changes to all class coefficients are exactly the
global constant gauge.

## 4. Linear-program characterization

Every Poisson solution is

\[
h_0+\sum_jd_jq^{(j)}.
\]

Subtracting \(d_c\) from all coefficients changes the column by a global
constant, so fixing \(d_c=0\) loses no oscillation value.  For any coefficient
vector, choosing the actual minimum and maximum gives a feasible LP point with
objective equal to oscillation.  Conversely, every feasible lower/upper pair
bounds the oscillation of its column.  The LP optimum therefore equals the
quotient minimum and is attained by the previous compactness argument.

Edge cases checked:

* for one terminal class there are no relative class variables and the
  representative span is already gauge invariant;
* for an empty transient set, the basis consists only of terminal indicator
  columns and the same LP applies;
* for \(P=I_m\) and \(g=a\), every column is a Poisson solution and the LP
  correctly returns zero.

## 5. Endpoint dual bound

For a signed zero-mass row \(\nu\), subtracting the midpoint of the range of
\(v\) gives

\[
|\nu v|
\le\|\nu\|_1
   \left\|v-\frac{\max v+\min v}{2}\mathbf1\right\|_\infty
=\frac12\|\nu\|_1\operatorname{osc}(v).
\]

The factor \(1/2\) is sharp already for
\(\nu=(1,-1)\) and \(v=(1,0)\).

Taking \(\nu=\xi-\mu_H\) and an optimal Poisson solution gives

\[
|b_Hg-\Pi_g|
\le
\frac{d_{\rm TV}(\xi,\mu_H)}H\Omega_{\rm q}.
\]

No convergence of \(\mu_H\), and no estimate of the total-variation factor, is
needed.  Dropping the factor by \(d_{\rm TV}\le1\) recovers a horizon-independent
constant.

## 6. Two-law composition

The exact boundary identity is applied separately to the two fixed laws.  A
common scalar packet is sufficient; the harmonic columns, Poisson solution
spaces and quotient constants may differ.  The triangle inequality gives

\[
|b_H^{(0)}g-b_H^{(1)}g|
\le
\frac{D_0(H)\Omega_{{\rm q},0}
      +D_1(H)\Omega_{{\rm q},1}}H.
\]

Using \(D_i(H)\le1\) yields the fixed numerator used in the ordinary-time
contradiction.  The state lower bound is unchanged.

## 7. Scope and unresolved obligations

The supplement is not a construction of:

* the real finite-tree packet;
* the affine chart or sparse endpoint;
* the entropy-separated alternative;
* the BOS upper compiler; or
* a kernel-verified real LP or quotient-space theorem.

It also does not supply independent review or novelty evidence.  Its exact role
is to canonicalize and sharpen the finite temporal constant after the corrected
multi-class gauge theorem.

No Lean process, model, numerical optimizer, package operation, broad search or
system-configuration change was used in this audit.

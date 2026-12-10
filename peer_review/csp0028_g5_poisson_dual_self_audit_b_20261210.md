# Adversarial self-audit of the dual gauge-optimal Poisson certificate

Reviewer/author identity: `QLA_CS_LAB_5_B_20261210`

Date: 10 December 2026.

Review type: **author self-audit, not independent review**.

Target:
`research_programs/constructive_resource_elimination/harmonic_poisson_dual_certificate.md`.

## Disposition

Favorable as a finite-dimensional written supplement.  This audit does not
close issue #32, does not review the full CSP-0028 theorem independently, and
does not create kernel verification or priority evidence.

## 1. Dual norm factor

For a zero-mass signed row \(\nu\), midpoint centering gives

\[
 |\nu v|\le\frac12\|\nu\|_1\operatorname{osc}(v).
\]

The factor is attained by taking a \(0/1\) column equal to one on the positive
support of \(\nu\) and zero on the negative support.  Since positive and
negative masses are equal, the value is \(\|\nu\|_1/2\).  Thus the dual unit
ball for oscillation on the quotient by constants is exactly
\(\{\nu:\nu\mathbf1=0,\|\nu\|_1\le2\}\).

## 2. Quotient annihilator

The harmonic space contains constants.  Therefore minimizing
\(\operatorname{osc}(h_0+q)\) over harmonic \(q\) is an ordinary distance to a
linear subspace after quotienting by constants.  Finite-dimensional norm
duality gives the annihilator formula.  The feasible set is compact in the
finite-dimensional row space, so the maximum is attained.

Changing the supplied Poisson solution from \(h_0\) to \(h_0+q\) changes no
dual objective because every feasible row annihilates \(q\).  Hence the dual
constant is genuinely gauge independent.

## 3. Row-space formula

For \(L=I-P\), elementary finite-dimensional linear algebra gives

\[
 (\ker L)^\perp=\operatorname{row}(L).
\]

Thus \(\nu=zL\) for some row \(z\), and

\[
 \nu h_0=zLh_0=z(g-a).
\]

The displayed residual maximization therefore has exactly the same feasible
objectives as the annihilator dual.  Nonuniqueness of \(z\) is harmless because
only \(zL\) and \(z(g-a)\) occur.

## 4. Absorption-profile fibre formula

The absorption columns \(q^{(j)}\) form a basis of the harmonic space and sum to
the all-ones column.  Hence annihilating the harmonic space is equivalent to
annihilating every terminal absorption coordinate.

For feasible \(\nu\), its Jordan parts have the same mass
\(m=\|\nu\|_1/2\le1\).  If \(m>0\), normalizing them gives two probability rows
with identical absorption profiles.  The dual objective is \(m\) times their
Poisson-potential difference and therefore cannot exceed the fibre diameter.
Conversely, the difference of any two probability rows with identical
absorption profiles has \(\ell^1\)-norm at most two and annihilates the harmonic
space.  The two extrema are therefore equal.

## 5. Degenerate cases

* With one terminal class, every absorption profile is the same scalar one, so
  the fibre-diameter formula reduces to the full range of \(h_0\), agreeing with
  the fact that only global-constant gauges exist.
* With no transient states, equal absorption profiles mean equal total mass on
  every recurrent class, so the dual varies mass only inside classes.
* If \(g=a\), the zero Poisson column gives \(\Omega_q=0\).  Conversely an
  attained zero oscillation solution is constant and therefore harmonic, so
  \((I-P)h=0=g-a\).

## 6. Boundary estimate

For every harmonic \(q\),

\[
 (\xi-\xi P^H)q=0.
\]

Thus the endpoint row lies in the harmonic annihilator.  Scaling it by
\(2/\|\xi-\mu_H\|_1\) when nonzero and applying the exact dual formula yields

\[
 |(\xi-\mu_H)h_0|
 \le d_{\rm TV}(\xi,\mu_H)\Omega_q.
\]

Dividing by \(H\) gives precisely the total-variation-refined temporal bound.
No convergence or mixing assumption enters.

## 7. Scope

The supplement does not alter the state lower bound, the affine-rank theorem,
the entropy separation, the C5 upper construction, or the exact source pinned
for human review.  It supplies a sharper finite certificate and a geometric
interpretation.  No Lean execution, model invocation, broad recursive search,
or resource-limit change was performed for this audit.

# Adversarial self-audit of the canonical CSP-0028 end-to-end and sharpness theorem

Reviewer/author identity: `QLA_CS_LAB_5_B_20261210`

Date: 10 December 2026

Review type: **author self-audit, not independent review**.

**Post-publication correction.** This audit did not detect an overstatement in
the pinned source: with more than one terminal class, global Poisson solutions
differ by arbitrary harmonic columns, not only by a global additive constant.
The boundary identity and lower theorem remain valid after choosing one grounded
class solution per terminal class, but the uniqueness and gauge statement in
the pinned source was false as written. The corrected theorem and the separate
erratum supersede the corresponding favorable finding below. This retained
record is evidence of the missed defect, not evidence that the corrected source
has received an independent review.

## Exact target

Source:
`research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`

Commit:
`e71ee1abb5f5ebe6021fc54828e8ce1be3e537f1`

Source SHA-256:
`7bdbd7564e993fba9db5d85d484faa9f3a390a7bb07de4c249f689548a758cd2`

Git blob:
`b16afb6a0d3b4ddc5209b2315fccf622b949abc5`

## Disposition

Superseded as an unqualified favorable disposition. Apart from the Poisson
gauge overstatement identified above, I found no reversed matrix orientation,
missing normalization, hidden boundary evaluation, invalid entropy inequality,
unjustified common cutoff, or false universal affine reduction. The repaired
source requires a new exact-source review.

The audit does not establish independent review, end-to-end kernel
verification, exhaustive priority, authorship, acceptance or a certified
problem resolution.

## 1. Parameter and promise checks

The function

\[
f_N(w)=h_2(w)+w\log_2N
\]

is continuous on \([0,N/(N+1)]\), has endpoint values zero and
\(\log_2(N+1)\), and derivative

\[
\log_2(N(1-w)/w)>0
\]

in the interior. Thus the reference root exists and is unique for every
\(n\ge2\) and \(0<\alpha<1\).

For \(n=2\), the numerical lower bound is below one and is automatic. If
\(\varepsilon\ge\alpha\log_2n\), then
\(\varepsilon/w\ge\log_2N\), so the lower bound is at most one. These branches
are correctly removed before the sparse contradiction. Under the strict
contradiction hypothesis, \(N\ge2\) and the lower promise is nonempty.

## 2. Common support and reachable restriction

For positive inputs, an averaged transition entry is positive exactly when at
least one symbol-conditioned entry is positive. The finite sum has no
cancellation because all entries and input weights are nonnegative. The states
reachable from the prescribed initial state form a closed subset under every
symbol-conditioned transition. Restricting to it preserves all actual state
laws and can only decrease the charged state count.

The terminal classes are the actual terminal communicating classes of this
common graph. Empty transient sets, singleton terminal classes and periodic
classes are explicitly allowed.

## 3. Finite-tree packet

For each terminal class, every vertex has a positive directed tree toward each
root. The normalized root weights are therefore strictly positive and
stationary. The singleton empty-tree convention gives mass one.

For the transient block, every state reaches a positive leak. After adding a
cemetery state, choosing one distance-decreasing positive edge from every
transient vertex gives a positive cemetery-rooted tree. The principal cofactor
\(\det(I-Q)\) is therefore positive. This supplies a unique signed occupation
solution. The positive-leak subinvariance obstruction eliminates its negative
part and proves uniqueness among all signed solutions.

The class masses sum to one by multiplying the occupation equation by the
all-ones column and comparing with row conservation. No infinite visit-sum
identity is required to form the packet.

## 4. Affine chart and omitted coordinates

The transient target equations preserve the occupation balance. The first
\(c-1\) class-flux equations preserve their masses; total transient
conservation determines the last. All nonrepresentative stationary-coordinate
equations are preserved; row stochasticity and normalization determine the
representative coordinate.

The count

\[
|T|+(c-1)+\sum_j(|C_j|-1)=s-1
\]

is exact, including the cases \(T=\varnothing\), \(c=1\), and singleton
classes. At a positive candidate, the common graph makes every finite-tree and
positive-leak hypothesis valid again, so the preserved rows are actual packet
rows rather than merely algebraic candidates.

## 5. Actual affine rank and support

On the fixed-atom tail, subtracting the first atom and dividing by \(w>0\)
produces an ordinary affine column family. If its affine hull has dimension
\(r\), the uniform barycenter has a representation using at most \(r+1\)
columns. The support-decreasing proof preserves all equations and
nonnegativity. The source correctly states

\[
m\le r+1\le s\le S.
\]

The rank-refined consequence follows by running the same entropy contradiction
with \(m\le r+1\). No generic full-rank assumption is inserted.

## 6. Entropy gap

The fixed-atom decomposition is exact:

\[
H(1-w,w\rho)=h_2(w)+wH(\rho).
\]

For the positive mixture, the entropy of the observed tail is no larger than
the joint entropy of the selector and tail. This gives the stated selector
upper bound. Support entropy gives \(H(\rho_*)\le\log_2m\).

The dyadic estimate follows from
\(-(1-\lambda)\ln(1-\lambda)\le\lambda\) and
\(1/\ln2<2\). Since an exponential times a polynomial tends to zero, the
strict choice of \(k\) is valid. The resulting law has full support, remains in
the affine fibre, and lies strictly below the alternative threshold. No state
law is evaluated at the sparse boundary.

## 7. Harmonic and Poisson columns

On each terminal class, the harmonic value is the stationary reader mean.
The transient equation has a unique solution because \(I-Q\) is invertible.
Block multiplication gives \(Pa=a\).

The initial harmonic expectation equals

\[
\sum_j\beta_j\sigma_jg_j,
\]

using \(\xi_T(I-Q)^{-1}=x\). This scalar is common across the chart even
though candidate harmonic columns may differ.

The class Poisson right side has zero stationary mean. Uniqueness of invariant
signed rows up to scale gives a one-dimensional left kernel, so finite
rank--nullity gives classwise solvability. Each class solution is unique only
after one coordinate is grounded. The transient Poisson equation is then
unique for those grounded class columns. Without grounding, global solutions
differ by the entire harmonic space \(\ker(I-P)\), whose dimension is the
number of terminal classes. The original source and the first version of this
audit incorrectly reduced that space to global constants. The exact boundary
identity is still gauge invariant because \((\xi-\mu_H)q=0\) for every
harmonic \(q\); oscillation supplies a finite bound only after a concrete gauge
has been selected.

## 8. Boundary identity and sign

The finite identity is

\[
b_HP-b_H=(\mu_H-\xi)/H.
\]

Therefore

\[
\begin{aligned}
b_Hg-\Pi_g
 &=b_H(g-a)\\
 &=b_H(I-P)h\\
 &=(b_H-b_HP)h\\
 &=(\xi-\mu_H)h/H.
\end{aligned}
\]

The sign in the source is correct. Both endpoint expectations lie between the
minimum and maximum coordinate of \(h\), yielding the oscillation bound with
no factor two.

## 9. Limsup conversion

The global supremum risk implies the required limsup bound for each of the two
fixed laws. Given \(\zeta>0\), each fixed bounded error sequence is eventually
at most \(\delta+\zeta\). The early null terms can lose at most \(T_0/H\); the
early alternative terms can add at most \(T_1/H\). Thus the averaged lower gap
is correct.

With \(\zeta=(1-2\delta)/4\), the asymptotic gap is
\((1-2\delta)/2\). The displayed Archimedean choice of \(H\) makes the lower
gap exceed the sum of the two harmonic--Poisson upper errors. No uniform mixing
or uniform cutoff is used.

## 10. Hub--leaf obstruction

The obstruction machine is legal. The hub transition is a fixed randomized
row independent of the observed symbol; each leaf transition deterministically
tests whether the current symbol is its own active symbol. Every update consumes
one input symbol.

For a positive fixed-atom tail law, every leaf returns to the hub and the hub
reaches every leaf. The hub self-loop makes the chain aperiodic. The stationary
leaf equations are

\[
\pi_i p_i=\pi_0c_i.
\]

Normalization gives

\[
\pi_0=\left(1+\sum_i c_i/p_i\right)^{-1}.
\]

The reciprocal midpoint identity has positive right side whenever the two
positive arguments differ. Positive weights \(c_i\) make the total reciprocal
potential strictly midpoint convex. If fewer than \(d=s-1\) affine features
are imposed on the \(d\)-dimensional open tail slice, their homogeneous map has
a nonzero kernel direction. A sufficiently short symmetric segment remains in
the slice and in the feature fibre, contradicting packet constancy.

The conclusion is correctly limited to exact affine fibres. The scalar packet
has nonlinear level sets, and machine-specific charts may have lower rank. A
first-order tangent equation does not overcome the strict curvature.

## 11. Structured reductions

If the reader is constant on every terminal class, its terminal harmonic values
are transition-independent. Preserving only the transient harmonic equations
is sufficient, so at most \(|T|\) affine features are needed. The terminal
Poisson right sides vanish.

Alternatively, preserving fixed reference columns \(a^0,h^0\) requires the
two affine vector equations stated in the source. Their actual tail-column
rank may be smaller than the packet chart rank. Taking the minimum of the two
ranks is valid. The star-chain theorem prevents a universal strict inequality
below \(s-1\).

## 12. Upper construction

The threshold margins at estimator accuracy \(\varepsilon/3\) are strict:

* null estimates are at least
  \(\alpha\log_2n-\varepsilon/3\);
* alternative estimates are at most
  \(\alpha\log_2n-2\varepsilon/3\); and
* the threshold is
  \(\alpha\log_2n-\varepsilon/2\).

The state and expected-time constants are inherited from the pinned working
source. The C5 receipt verifies the finite trace, coding and ordinary-risk
interfaces in its recorded scope. It explicitly excludes the remaining real
analytic schedule, so the source does not overstate formal coverage.

## 13. Evidence and priority boundary

The source distinguishes successful rational/Init-only receipts from written
real mathematics. It also distinguishes the targeted negative source search
from exhaustive novelty evidence. Constant-word streaming entropy estimators
are treated as comparators, not conflated with literal finite-state counts.

## Conclusion

After the stated gauge repair, the two principal claims remain supported in
writing:

1. the end-to-end finite lower bound under the original BOS contract; and
2. worst-case optimality of the `s - 1` exact affine-feature budget.

Because this is an author self-audit, it does not close the independent-review
gate. No Lean execution, model invocation, numerical experiment, package
operation, system-configuration change or resource-limit change was performed.

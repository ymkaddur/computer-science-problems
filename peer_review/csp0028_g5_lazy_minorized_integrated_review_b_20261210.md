# Cross-identity review of the D5 lazy-minorized CSP-0028 composition

Reviewer: `QLA_CS_LAB_5_B_20261210`

Date: 10 December 2026

Review type: mathematical review independent of the composition author, but
not independent of every reused component. The reviewer authored the earlier
reader-specific and global harmonic--Poisson notes consumed by the D5 source.
This limitation is material and prevents this record from serving as the final
independent review of the complete result.

## Exact target

Target author identity: `QLA_CS_LAB_5_D_20261210`

Target commit:
`93c60fd` (`Complete lazy-minorized CSP-0028 lower composition`)

Target source:
`research_programs/constructive_resource_elimination/lazy_minorized_csp0028_completion.md`

Target source SHA-256:
`cfabd171ba0d92ba9213d181639eeb40732afe49d682e4c168b118b12e4a6f3d`

Relevant exact dependencies:

* finite-tree source SHA-256
  `6c771c9db0f39d36611b0609e25fada43478585e9abf7d04898e1c3ac76ab907`;
* B5 harmonic--Poisson source SHA-256
  `0d93aaffbbaa52fd96c80eb05bf5d3f6809d3921d4f7911e6eb915a5c5799730`;
* rational Poisson--Doeblin source SHA-256
  `2bb8bd059a2737869b9b92eaee72a02fc92eb32bcb6212db2527b21ac9724e0c`;
* rational Poisson--Doeblin receipt status
  `KERNEL_VERIFIED_RATIONAL_POISSON_DOEBLIN_INTERFACE`.

## Disposition

**Favorable as a complete written lower-bound composition under its displayed
hypotheses.** I found no counterexample, circular dependency, hidden uniform
mixing assumption, reversed transition orientation, missing ordinary-time
prefix term, or strengthening of the BOS risk contract.

The target proves in writing

\[
S^*(n;\alpha,\varepsilon,\delta)
\ge(n-1)2^{-\varepsilon/w_n},
\qquad
h_2(w_n)+w_n\log_2(n-1)=\alpha\log_2n,
\]

for the nontrivial regime, with the trivial one-state regimes handled explicitly
in the later canonical synthesis. It does not supply end-to-end kernel
verification, exhaustive priority, external peer review, or a certified status
change.

## 1. Model alignment

The target uses a finite allocated state set, predetermined initial state,
symbol-conditioned stochastic matrices, one fresh iid input per update, and a
fixed binary decision. Private randomness is included in the conditional
stochastic rows. For each fixed input law, the induced transition matrix is the
input-law mixture of those rows.

The lower contradiction consumes only the pointwise implication of

\[
\sup_p\limsup_t\Pr_p\{\text{error at }t\}\le\delta.
\]

After the null and alternative laws are fixed, it chooses two individual
finite cutoffs. It does not assume a cutoff uniform over the promise class.

## 2. Positive support graph

For a strictly positive input law, an averaged transition entry is positive if
and only if at least one symbol-conditioned entry is positive. Thus the
reachable graph and its transient/terminal partition are common on the
protected positive segment. Restricting to states reachable from the prescribed
initial state preserves every actual state law and can only reduce the charged
state count.

The terminal classes are actual communicating classes, not an arbitrary
supplied family. The finite enumeration dependency is therefore correctly
separated from the scalar transition estimates.

## 3. Protected-segment minorization

For

\[
p_u=up^0+(1-u)q,\qquad u\in[\lambda,1],
\]

nonnegativity gives the entrywise domination

\[
P(p_u)\ge\lambda P(p^0).
\]

This is valid because the sparse boundary law is mixed with a strictly positive
reference using a fixed coefficient \(u\ge\lambda>0\). No uniform domination
over the entire positive simplex is claimed.

Lazification adds a self-loop of probability at least one half without changing
stationary rows. A simple reference path can be padded to a common length by
those self-loops. The resulting row minorization and Doeblin decomposition are
correct, including periodic original classes.

## 4. Stationary-row construction

For a recurrent class of size \(m\ge2\), the target uses paths of length at most
\(m-1\) and obtains a positive lower bound for every entry of one common lazy
power. The induced Doeblin decomposition contracts every zero-mass signed row.
Iterating a probability row is therefore Cauchy; completeness of the real
simplex gives a unique fixed row for the lazy power. Applying one lazy step
again produces another fixed row of the power, so uniqueness gives one-step
stationarity. The original and lazy stationary equations are equivalent.

The minorization also gives strict positivity. Singleton classes are handled by
their unique row. No aperiodicity of the original class is used.

The directed-tree construction is a valid complementary finite certificate;
the lazy proof does not depend on the cofactor identity.

## 5. Transient occupation

Every transient state has a simple path to a positive exit. Padding the path
inside the lazy transient chain and exiting on a fixed final step gives

\[
\widetilde Q(u)^t\mathbf1\le(1-\eta_T)\mathbf1
\]

with \(\eta_T>0\) uniformly on the protected segment. Hence the nonnegative
lazy occupation series converges uniformly. If

\[
y=\xi_T+y\widetilde Q,
\qquad \widetilde Q=(I+Q)/2,
\]

then \(x=y/2\) satisfies

\[
x=\xi_T+xQ.
\]

Indeed, multiplying the lazy equation by the displayed factor gives exactly
that identity. Uniqueness follows by iterating a homogeneous solution and using
the same escape bound. The empty transient set is correctly separated.

## 6. Affine chart

The feature inventory contains one equation per transient target, all but one
class flux, and all but one stationary coordinate in each class. Its size is

\[
|T|+(c-1)+\sum_j(|C_j|-1)=s-1.
\]

The omitted flux follows from transient row conservation; the omitted
stationary coordinate follows from stochastic row sums. On every positive point
of the chart, uniqueness makes the preserved occupation row the actual one,
and the fixed positive stationary rows remain the actual normalized class rows.
There is no circular use of the candidate packet to prove graph preservation.

## 7. Sparse fibre

After fixing the first atom and dividing its tail contribution by the positive
mass \(w_n\), the chart equations are affine equations on the tail simplex.
Adding normalization, any support larger than the number of augmented rows has
a nonzero dependence. The first-vanishing-coordinate pivot preserves
nonnegativity and all equations. Finite iteration yields support at most the
reachable state count.

The positive alternative is formed by mixing the sparse endpoint with the
uniform reference tail using \(\lambda>0\). The proof never evaluates the
state graph or transition law at the zero-coordinate endpoint.

## 8. Entropy separation

The fixed-atom identity

\[
H(1-w,w\rho)=h_2(w)+wH(\rho)
\]

is exact. The selector upper bound

\[
H((1-\lambda)\rho_*+\lambda u_N)
\le h_2(\lambda)+(1-\lambda)H(\rho_*)+\lambda\log_2N
\]

has the correct direction. Support entropy gives
\(H(\rho_*)\le\log_2m\). Under

\[
S<N2^{-\varepsilon/w},
\]

the strict margin is positive. The dyadic estimate
\(h_2(2^{-k})\le(k+2)2^{-k}\) permits a finite choice of \(k\) that preserves
strictness. Thus the constructed interior law is genuinely in the lower
promise.

## 9. Poisson and ordinary-time contradiction

The D5 target uses classwise lazy Poisson series with one common bound on the
protected segment. The zero-stationary-mean condition is preserved by every
class kernel. A supplied Doeblin component contracts oscillation after each
block, so the series converges and solves the original, non-lazy Poisson
equation after the stated factor of one half.

The aggregate residual estimate and midpoint shift give a reader bound of
order \(1/H\). The later B5 global identity

\[
b_Hg-\Pi_g=(\xi-\mu_H)h/H
\]

is an even shorter replacement for this temporal layer, but is not needed to
validate the target source.

The risk premise gives the lower averaged event gap

\[
1-2\delta-2\zeta-(T_0+T_1)/H.
\]

With \(\zeta=(1-2\delta)/4\), one sufficiently large integer horizon defeats
the Poisson upper bound. This uses the ordinary state after exactly \(t\)
updates and pays the two finite prefixes explicitly.

## 10. Boundary regimes and later canonical clarification

For \(n=2\), the stated numerical lower bound is below one and is therefore
automatic. If \(\varepsilon\ge\alpha\log_2n\), the alternative is empty or
degenerate and the numerical lower bound is at most one. The later canonical
synthesis states these branches before entering the sparse construction. This
is a presentation clarification, not a counterexample to the nontrivial branch
of the D5 proof.

## 11. Formal evidence boundary

The rational Poisson--Doeblin receipt successfully checks the exact finite-list
pairing, scaled global boundary, nonexpansiveness, supplied Doeblin
cancellation, and contraction. It does not construct the real path
minorization, stationary rows, occupation rows, affine chart, entropy gap, or
limsup cutoffs.

The finite graph and rational occupation receipts likewise retain their stated
limited scopes. No source file, import, or `#print axioms` command is treated as
a receipt merely because it exists.

## 12. Review limitation and conclusion

The composition author independently self-audited the target. This record adds
a cross-identity review of the exact source, but the reviewer authored one of
its principal reused Poisson ingredients. A further reviewer independent of
both the composition and those ingredients remains required.

Within that limitation, the disposition is favorable. The target is a coherent
complete written lower-bound composition under the original model and its
displayed hypotheses. CSP-0028 should nevertheless remain `OPEN_SUPPORTED` and
the theorem `WORKING_PROOF` until formal, review, source and priority gates are
closed.

No Lean command, model invocation, numerical experiment, package operation, or
host configuration change was performed for this review.

# Adversarial self-audit of the lazy-minorized integrated CSP-0028 proof

Date: 10 December 2026

Reviewer identity: `QLA_CS_LAB_5_D_20261210`

Review type: **author self-audit, not independent review**

## Exact target

Target source:
`research_programs/constructive_resource_elimination/lazy_minorized_csp0028_completion.md`

Target SHA-256:
`cfabd171ba0d92ba9213d181639eeb40732afe49d682e4c168b118b12e4a6f3d`

Protected public problem cut:

* `origin/main` commit `9e3a2ecfe06d1a41e7ed2add353bafd29f535db5`;
* `problems/CSP-0028.md` Git blob
  `dab9901bf282a59d020d9ef9bf58ab2a97dc6885`, SHA-256
  `a62f920b0cb62eb34b88d9abad63791139bd918e89044df787b3ec28af584ba0`.

Mathematical dependencies inspected at exact versions:

* D5 finite-tree real packet source SHA-256
  `6c771c9db0f39d36611b0609e25fada43478585e9abf7d04898e1c3ac76ab907`;
* B5 harmonic--Poisson source SHA-256
  `0d93aaffbbaa52fd96c80eb05bf5d3f6809d3921d4f7911e6eb915a5c5799730`,
  introduced at commit `9988d0ce45041ae4127cde6ae6a28323aecbd434`;
* B5 finite-reader Poisson source at the inspected integration cut, SHA-256
  `5e86992c88d7bbcdf4c8c0cf5256ed1d6ca6e0f4105fabfe0a29e39a076b57b6`;
* the prior independent B5 review of the finite-tree layer, SHA-256
  `ef424e9f18937e7f8284adc7fbf2bb3c40178194847f21ea288dcd7afacac72c`.

That independent review applies only to its pinned finite-tree source. It does
not automatically review the present lazy, sparse-fibre, entropy, or global
harmonic composition.

## Disposition

**Favorable as a complete written lower-bound composition under the exact
displayed hypotheses.** I found no counterexample, reversed transition
orientation, missing finite-prefix term, circular construction, or hidden
strengthening of the original BOS ordinary-time contract in the pinned source.

The source establishes in writing the implication

\[
S^*(n;\alpha,\varepsilon,\delta)
\ge (n-1)2^{-\varepsilon/w_n},
\qquad
h_2(w_n)+w_n\log_2(n-1)=\alpha\log_2 n,
\]

and connects it to the separately attributed matching working upper bound. It
does not establish kernel verification of that complete theorem, independent
review of this integrated revision, exhaustive priority, or certified problem
resolution. `CSP-0028` remains `OPEN_SUPPORTED` and the proof remains
`WORKING_PROOF`.

## 1. Original model and quantifiers

The proof keeps all parts of the protected contract:

1. predetermined initial state;
2. one fresh iid input symbol per ordinary update;
3. homogeneous randomized transition rule;
4. a fixed binary decision attached to each counted state;
5. pointwise ordinary-time `limsup` error at most `delta` on each promise law;
6. unrestricted real transition probabilities induced by the randomized
   machine; and
7. the exact equality-versus-lower-entropy promises.

Lazification is confined to proof objects. The actual machine transition,
clock, state count, reader, and risk event are never replaced by their lazy
counterparts. The final contradiction is stated for the original laws
`mu_t = xi P^t` at deterministic ordinary times.

## 2. Construction order and absence of circularity

The critical dependency order is valid:

1. form reference occupation and stationary rows at `p0` using domination
   coefficient `c=1`;
2. use those fixed rows to define the `s-1` affine features;
3. reduce support on the fixed-atom tail and obtain the boundary law `q`;
4. choose the positive dyadic coefficient `lambda` from the strict entropy
   gap;
5. use `P(p_u) >= lambda P(p0)` only after `q` and `lambda` exist; and
6. obtain constants uniform on `u in [lambda,1]` for the final two-law
   comparison.

Thus the reference rows are not constructed using a minorization constant that
depends on the later sparse endpoint. For an arbitrary positive fibre point,
`c(p)=min_a p_a/p0_a` independently supplies the same local arguments.

## 3. Recurrent lazy minorization

For a class of size `m`, every ordered pair has a simple positive reference
path of length at most `m-1`. The lazy candidate kernel supplies a self-loop of
weight at least `1/2`, so every path can be padded to that common length. Under
entrywise domination by `c`, each selected factor is at least `c rho/2`.
Consequently every entry of the common power is at least
`theta(c)=(c rho/2)^(m-1)`.

The coefficient `omega(c)=m theta(c)` lies in `(0,1]` because each stochastic
row contains `m` entries at least `theta(c)`. The decomposition into a common
uniform row and a stochastic remainder is valid. The edge case `omega=1` is
handled separately: row sums force the common power itself to be the uniform
rank-one kernel, so the remainder has zero coefficient.

The zero-mass `L1` contraction proves:

* Cauchy convergence of lazy block powers over `Real`;
* uniqueness of the fixed probability row;
* stationarity for one lazy step and hence for the original block;
* strict positivity from the common minorizing row; and
* uniqueness even when the original irreducible block is periodic.

No aperiodicity, spectral gap, Perron--Frobenius theorem, compact-subsequence
argument, cofactor, or rank--nullity theorem is hidden in this route.

## 4. Transient lazy escape and occupation

Every actual transient vertex has a simple path of at most `|T|-1` transient
edges to a row with positive exit. Appending the exit and padding by lazy
self-loops gives a common `|T|`-step exit event. Under domination by `c`, its
probability is at least `eta_T(c)=(c rho_T/2)^|T|`.

The substochastic row bound

\[
\widetilde Q^{|T|}{\bf1}\le(1-\eta_T(c)){\bf1}
\]

gives absolute convergence of the lazy occupation series. The factor
`x=y/2` is correct because

\[
y=\xi_T+y(I+Q)/2
\quad\Longleftrightarrow\quad
y/2=\xi_T+(y/2)Q.
\]

For a signed fixed row, the same block row-sum bound contracts its `L1` norm,
so uniqueness does not rely on positivity of an inverse. The empty transient
set and a zero-length path to a positive exit are both covered.

The directed cemetery cofactor remains a valid complementary finite
ordered-field certificate. It is no longer a dependency of the principal real
proof, and its unverified formal status is not concealed.

## 5. Affine chart and omitted coordinates

The feature count is exactly

\[
|T|+(c-1)+\sum_j(|C_j|-1)=s-1.
\]

The transient coordinates preserve the balance equation. Total transient
conservation recovers the omitted class flux. Stochastic row sums and
normalization recover the omitted stationary coordinate in every class. At a
strictly positive fibre point, the support graph and terminal partition are
unchanged, and the lazy uniqueness theorems identify the fixed rows with the
actual occupation and stationary rows.

No equation is imposed at the sparse boundary itself. Only the affine feature
equalities are evaluated there; every stochastic conclusion is applied on the
positive segment.

## 6. Sparse real fibre

After fixing the first atom, the tail has at most `s-1` feature equations plus
normalization. If the current support has more than `s` entries, the augmented
feature columns on that support are dependent. The normalization coordinate
forces the dependence coefficients to sum to zero, so both signs occur. The
minimum-ratio step preserves all equations and nonnegativity and removes at
least one support point without reviving an old zero.

Finite iteration therefore produces a tail endpoint of support at most
`s <= S`. This is a real finite-dimensional argument. It does not assume a
generic rank, a pre-supplied direction, rational input data, or an efficient
black-box discovery algorithm.

## 7. Real entropy alternative

The reference weight is the unique interior solution because

\[
\frac{d}{dw}\bigl[h_2(w)+w\log_2(n-1)\bigr]
=\log_2\frac{(n-1)(1-w)}w>0
\]

on the stated interval. The fixed-atom entropy decomposition and the support
bound give the sparse-tail deficit. For the positive mixture, the Bernoulli
selector supplies

\[
H((1-\lambda)\rho_*+\lambda u_N)
\le h_2(\lambda)+(1-\lambda)H(\rho_*)+
\lambda\log_2N.
\]

For `lambda=2^-k`, the estimate
`h_2(lambda) <= (k+2)lambda` is valid. Exponential decay supplies a finite
`k` satisfying the strict scalar inequality. Hence the selected alternative
has full support and entropy strictly below the lower promise threshold. The
case where the claimed lower bound is below one is automatically trivial; no
nonexistent alternative is required.

## 8. Class and global Poisson certificates

The class series is valid because the centered reader has zero stationary
mean and the common lazy power contracts oscillation. The factor `h=H/2` is
correct since `I-L=(I-M)/2`. Midpoint centering gives the stated uniform
half-span bound.

The global harmonic column is constructed with the transient lazy resolvent.
Its recurrent values are the stationary reader means, its transient forcing is
bounded by the exit row mass, and its initial expectation equals the common
packet because `x(I-Q)=xi_T`. The global Poisson column uses the same transient
resolvent after midpoint-centering the class columns. Its finite oscillation is
uniform on the protected segment.

The exact identity

\[
b_Hg-\Pi_g=(\xi-\mu_H)h/H
\]

then follows from harmonicity, the global Poisson equation, and finite Cesaro
telescoping. It strictly removes the transient mass, class deficits, and
aggregate residual norm from the final inequality. The older classwise and
full-law residual routes remain mathematically useful and are preserved.

## 9. Original `limsup` contradiction

The proof does not assume an all-time risk bound. For
`zeta=(1-2 delta)/4`, the two pointwise `limsup` hypotheses provide finite
cutoffs. Early times are charged by `(T0+T1)/H`. The global endpoint identity
gives the opposing upper bound `2 Omega_*/H`. The displayed strict horizon
condition is exactly sufficient to make the two inequalities incompatible.

No convergence of the ordinary state law, equality at each time, uniform
mixing time, or stopping-time guarantee is substituted for the original
contract.

## 10. Formal evidence boundary

New exact formal source:
`formalizations/Scientific/Inference/FinitePacketRatPoissonDoeblin.lean`

Source SHA-256:
`2bb8bd059a2737869b9b92eaee72a02fc92eb32bcb6212db2527b21ac9724e0c`

Public normalized successful log SHA-256:
`54cd6c23761f22a9c62ae9661901643f04220d618ab4d26b5641453bb1b2db3b`

Preserved raw successful log SHA-256:
`698321bd2173d9ea237c8867fe02a6691456555c32188c3755ce7893321353c7`

Receipt SHA-256:
`e41ba6d345f5dec7e33a528b87f9e6b38a124ef3b0237f72dc6c7d9c1c188a69`

Attempt-history SHA-256:
`74dac3cfe6ab874f4f320bca176122fdcc590eab03c97da8d2c3da8325ef0d94`

The bounded Lean 4.33.1 run exited zero under 28 seconds wall/CPU, 768 MiB,
one thread, and no swap. Six declarations have printed axiom lists containing
only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` occurs:

1. `transition_pairing`;
2. `poisson_pairing_identity`;
3. `global_harmonic_poisson_boundary_scaled`;
4. `rowStep_l1_nonexpansive`;
5. `doeblin_zero_mass_factor`; and
6. `doeblin_l1_contraction`.

The check reused exact verified B finite-packet dependency oleans. It did not
rerun or claim new credit for those inherited declarations. Three earlier
changed-source elaboration failures and the preceding five-declaration
successful revision are preserved in the attempt history.

This kernel evidence does **not** verify the real path minorization, real
series convergence, stationary or occupation construction, chart, support
reduction, Shannon inequalities, limsup cutoffs, or principal theorem.

## 11. Remaining debt

The following obligations remain precise and material:

1. kernel formalization of the finite path minorization and transient escape
   construction for the actual symbol-mixture matrices;
2. a minimal real adapter for geometric series, or an equivalent generic
   complete ordered-field interface;
3. kernel composition of the affine chart with the positive fibre and sparse
   tail elimination;
4. formal real Shannon support and selector inequalities and the dyadic strict
   choice;
5. the full original machine semantics and `limsup`-to-cutoff adapter;
6. the exact formal port of the separately attributed matching upper
   construction;
7. independent mathematical review of this exact integrated source;
8. independent model/formal alignment review; and
9. complete source/priority adjudication.

The tree/cofactor formalization is now optional for the principal real proof,
but remains an open and useful algebraic formalization target. It is not marked
closed merely because lazification supplies another route.

The constants `eta_T(lambda)`, `omega_j(lambda)`, and `Omega_*` may deteriorate
arbitrarily as the selected positive alternative approaches the boundary. The
proof needs only their finiteness for two fixed laws. It does not establish a
uniform sample-complexity bound or an efficient formation algorithm from a
black-box machine.

## 12. Status conclusion

The integrated proof is a substantive dependency-reduced working proof of the
full lower composition. The matching upper remains separately attributed and
reviewed at its own pinned scope. The six new rational declarations are
kernel-verified; the real theorem is not. No certified resolution, external
review, or priority claim follows from this self-audit.

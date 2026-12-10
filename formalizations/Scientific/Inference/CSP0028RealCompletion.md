# CSP-0028 real completion: formal coverage record

Status: **COMPLETE WRITTEN REAL COMPOSITION; VERIFIED SUBINTERFACES ONLY**.

This record maps the mathematical chain in
[`csp0028_real_completion_and_upper_adapter.md`](../../../research_programs/constructive_resource_elimination/csp0028_real_completion_and_upper_adapter.md)
to exact kernel evidence.  It does not promote CSP-0028, transfer authorship,
or represent a written proof as an end-to-end Lean theorem.

## 1. Principal theorem interface

For

```text
n >= 2
0 < alpha < 1
epsilon > 0
0 < delta < 1/2
```

let `w_n` be the unique real root

```text
h_2(w_n) + w_n * log_2(n - 1) = alpha * log_2 n.
```

The written theorem is

```text
S*(n; alpha, epsilon, delta)
  >= (n - 1) * 2^(-epsilon / w_n).
```

The machine contract remains the predetermined-initial-state,
time-homogeneous, randomized, one-iid-symbol-per-update model with a fixed
binary reader and pointwise ordinary-time `limsup` risk.

## 2. New checked asymptotic core

Source:

`Scientific/Inference/CSP0028AsymptoticContractCore.lean`

Exact scope:

| Declaration | Verified conclusion |
|---|---|
| `cutoff_of_upper_contract` | One positive slack produces one eventual cutoff for one fixed sequence. |
| `success_cutoff_of_failure_contract` | An eventual failure upper bound becomes the null success lower bound. |
| `opposite_fixed_law_cutoffs` | The two fixed laws receive two independent cutoffs. |
| `family_contract_of_uniform_eventual` | A genuinely uniform eventual theorem implies the pointwise family contract. |

All four declarations have a successful Lean 4.33.1 receipt, no `sorryAx`, and
only `propext`, `Classical.choice`, and `Quot.sound` in their printed axiom
reports.  The source is intentionally Mathlib-free and uses `Rat` to verify the
quantifier and ordered-additive composition exactly.

## 3. Real topological adapter

Candidate source:

`Scientific/Inference/CSP0028RealAsymptoticAdapters.lean`

It states the real theorems using `Filter.limsup`:

```text
limsup u atTop <= delta
  -> for every zeta > 0, eventually u_t <= delta + zeta;

one uniform eventual threshold for every law
  -> every law has limsup risk <= delta;

0 <= reject < 1
  -> reject^n -> 0.
```

The bounded Mathlib attempt reached the unchanged 28-second limit before a
successful elaboration.  The source is therefore `CANDIDATE_UNCHECKED`.  The
failure is a resource timeout, not a theorem diagnostic.  The written proof
uses the existing Mathlib theorem
`eventually_lt_add_pos_of_limsup_le` and the standard geometric-power limit.

## 4. Real finite-dimensional completion

The following are `WRITTEN_PROVED`:

1. coordinatewise construction of a finite real vector limit from a geometric
   `L1` Cauchy bound;
2. convergence of a block-geometrically dominated finite vector series;
3. transfer of finite linear identities, nonnegativity, and normalization to
   those limits;
4. row `L1` contraction for the recurrent Doeblin power;
5. row and column resolvents for a uniformly escaping transient block.

No density argument, matrix inverse, compactness theorem, or spectral theorem
is used.  These limit constructions are not yet represented by a successful
real Lean receipt.

## 5. Real Markov packet

| Node | Mathematical status | Existing exact evidence |
|---|---|---|
| iid real symbol mixture and common positive support | `WRITTEN_PROVED` | rational finite identity checked in `FinitePacketRatMachineSemantics` |
| recurrent path minorant | `WRITTEN_PROVED` | rational finite path powers checked in `FinitePacketRatPathMinorization` |
| residual stochastic kernel and Doeblin split | `WRITTEN_PROVED` | checked in `FinitePacketRatDoeblinConstruction` |
| real stationary existence and positivity | `WRITTEN_PROVED` by finite-coordinate completion | rational contraction algebra checked; no real limit receipt |
| transient exit and occupation | `WRITTEN_PROVED` by real block-geometric series | finite exit/survival and rational occupation interfaces checked |
| multiple terminal-class packet | `WRITTEN_PROVED` | graph enumeration and finite packet identities checked in their stated scopes |
| directed-tree/cofactor route | complementary `WRITTEN_PROVED` | not required by the principal lazy proof |

The real kernels may have arbitrary real entries satisfying nonnegativity and
row stochasticity.

## 6. Multiple-class affine chart and support reduction

The written real chart preserves:

```text
the transient occupation row x;
the first c - 1 terminal fluxes, with the last recovered by conservation;
all nonrepresentative stationary coordinates, with each representative
  recovered by stochastic normalization.
```

The feature count is exactly

```text
|T| + (c - 1) + sum_j (|C_j| - 1) = s - 1.
```

On the fixed-atom tail, the written rank-refined elimination preserves the
barycenter with support at most `r + 1`, where `r` is the actual affine rank of
the tail feature columns.  It iteratively follows a supported affine
dependence until a positive coefficient vanishes.  This is `WRITTEN_PROVED`.

`SparseFiber.lean`, `SparseFiberDimension.lean`, and `AffineKernelChart.lean`
remain useful Lean candidates, but no successful exact real receipt is claimed
for them here.

## 7. Residual and Poisson interfaces

The following exact real identities are `WRITTEN_PROVED`:

```text
o_H - o_H Q = xi_T - mu_H|_T;
b_H(T) <= X / H;
r_j,H = b_H|_Cj - b_H|_Cj M_j
      = b_H|_T R_j + (xi|_Cj - mu_H|_Cj) / H;
sum_j ||r_j,H||_1 <= (X + 2) / H.
```

The harmonic and Poisson construction is also `WRITTEN_PROVED`:

```text
P a = a;
xi a = sum_j beta_j (sigma_j g_j) = Pi_g;
(I - P) h = g - a.
```

For `c` terminal classes,

```text
ker(I - P) ~= Real^c.
```

One grounded coordinate per class selects a definite Poisson column.  The
finite endpoint term is invariant under every harmonic gauge.

The supplied-certificate finite pairing and scaled boundary are
`KERNEL_VERIFIED` over rational lists in
`FinitePacketRatPoissonDoeblin.lean`.  Real existence and the gauge theorem are
not promoted beyond their written proof.

## 8. Entropy interfaces

The following are `WRITTEN_PROVED` over the real numbers:

1. existence and uniqueness of the reference root `w_n`;
2. `H(1-w, w rho) = h_2(w) + w H(rho)`;
3. support entropy `H(rho) <= log_2 |supp rho|`;
4. selector inequality

   ```text
   H((1-lambda) rho_* + lambda u_N)
     <= h_2(lambda) + (1-lambda) H(rho_*) + lambda log_2 N;
   ```

5. `h_2(2^-k) <= (k+2)2^-k`;
6. existence of a finite dyadic `lambda > 0` giving strict separation by
   `epsilon`.

`FinitePacketRatEntropy.lean` verifies only the final rational scalar
implication from supplied entropy inequalities.  No complete real-logarithm
receipt is claimed.

## 9. Lower-bound composition

For the null and positive alternative laws, the common scalar packet and one
grounded Poisson column per law give

```text
|b_H^0 g - b_H^1 g| <= (Omega_0 + Omega_1) / H.
```

The original two pointwise `limsup` bounds give two individual cutoffs.  The
checked finite prefix and horizon modules then produce the opposite finite
average gap and one contradictory integer horizon.  This proves the displayed
finite state lower bound in writing for arbitrary real transitions.

## 10. C5 upper adapter

No C5 source is copied or reassigned.  The additional exact reference is:

```text
branch: research/c5-csp0008-schedule-risk-closure-20261210
commit: 0ebf227ae8cbe6c1bbc3162f1dd887c39345800f
source: formalizations/reverse_hierarchical_entropy/ConcreteScheduleRisk.lean
source SHA-256: 17eb4a572e38f657c0f65dd18b6d7d8651b51d8b27dd31f526308a8b44868b86
source Git blob: 1156d8c467474bdb9ec9a05696b3e0856f7d3808
receipt Git blob: 449abeac6969390ee4b5961a692fdd352f601a40
```

That C5 receipt verifies the concrete schedule, literal cardinality, finish
transition and no-wrap invariant, remaining-trial budget, finite first-hit
prefix with explicit tail, and uniform finite risk quantifier.

The D5 real adapter proves in writing:

* the rejection tail tends to zero for every positive selected parent;
* selection mass cancels the conditional geometric waiting mean;
* Bernoulli plug-in entropy bias is at most `1/(m ln 2)`;
* Hoeffding plus the finite layer union bound gives the terminal guarantee;
* Markov plus the uniform expected duration gives an all-laws deterministic
  time threshold; and
* thresholding an `epsilon/3` entropy estimate at
  `alpha log_2 n - epsilon/2` gives the original binary promise test without
  adding states.

These analytic steps are `WRITTEN_PROVED`, not end-to-end kernel verified.
`CSP0028ThresholdTransferCore.lean` records the exact scalar threshold
statement as a Lean candidate, but its bounded attempts stopped at normalization
of concrete core `Rat` literals and have no successful receipt.  No further
retry or dependency change was made.

## 11. Remaining formal and review obligations

The requested mathematical bridge is complete in writing.  Remaining work is:

1. kernel encoding of real finite-dimensional limits and resolvents;
2. kernel encoding of the real multiple-class chart and rank-refined pivot;
3. kernel encoding of real Shannon/logarithmic inequalities;
4. one concrete real probability-space composition of the C5 machine;
5. an end-to-end kernel theorem;
6. independent review of the exact real composition and model alignment; and
7. broader priority and contribution adjudication.

CSP-0028 therefore remains `OPEN_SUPPORTED`; the theorem remains a
`WORKING_PROOF`.

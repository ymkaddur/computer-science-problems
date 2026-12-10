# D5 adversarial audit of the CSP-0028 real completion

**Auditor:** `QLA_CS_LAB_5_D_20261210`

**Date:** 10 December 2026

**Review type:** author-side adversarial audit; **not an independent review**.

The auditor contributed the finite-tree, lazy-minorization, real-completion and
asymptotic-adapter layers.  This document can identify internal gaps,
orientation errors, hidden hypotheses and evidence inflation, but it cannot
serve as the independent mathematical review still required by the publication
standard.

## 1. Exact target

Audited source:

`research_programs/constructive_resource_elimination/csp0028_real_completion_and_upper_adapter.md`

Source SHA-256:

`7376d44798db76ac22ad4d921a610108f1cd677304dcc7dfa5ed7155ea8a2796`.

The audit also inspected:

* the corrected canonical CSP-0028 source at mathematical commit
  `e5b510b5c81a54a4a7652828d7edc840e6e11c49`;
* the PR #34 finite-closure sources and exact receipts;
* `CSP0028AsymptoticContractCore.lean` and its successful receipt;
* `CSP0028RealAsymptoticAdapters.lean` and its bounded timeout record;
* the inherited B finite kernels and receipts;
* the two C5 finite-trace/compiler sources already present in the branch; and
* C5 `ConcreteScheduleRisk.lean` at
  `0ebf227ae8cbe6c1bbc3162f1dd887c39345800f` with receipt
  `G5-C5-CSP0008-KERNEL-0002`.

## 2. Disposition

**Favorable within the complete written mathematical scope and the exact
component-verification scope.**

I found no counterexample, reversed transition orientation, hidden global
irreducibility premise, hidden aperiodicity premise, rational approximation,
external clock, uniform lower-proof cutoff, or use of a state law at the sparse
boundary.

The note closes in writing every mathematical interface named in the current
mission:

* finite-dimensional real limits;
* recurrent stationary existence, positivity and uniqueness;
* transient occupation existence, nonnegativity and uniqueness;
* several terminal classes and their common affine packet;
* finite residual identities;
* harmonic and Poisson columns with the correct classwise gauge;
* rank-refined real support reduction;
* reference-root and Shannon inequalities;
* pointwise `limsup` cutoffs and the final finite-horizon contradiction; and
* the real analytic adapter to the separately attributed C5 compiler.

This does not make the complete theorem kernel verified or independently
reviewed.  CSP-0028 must remain `OPEN_SUPPORTED` and the proof must remain a
`WORKING_PROOF`.

## 3. Original model and quantifier order

The audited theorem keeps:

1. one predetermined initial state;
2. one finite persistent state carrier;
3. one iid input symbol consumed at every ordinary update;
4. time-homogeneous randomized symbol-conditioned transition rows;
5. one fixed binary reader on the state carrier; and
6. the original supremum of pointwise ordinary-time `limsup` errors.

The lower proof fixes the null law and the positive alternative before
extracting cutoffs.  It obtains a cutoff for each of those two laws separately.
It never changes

```text
for every fixed law, eventually ...
```

into

```text
there is one threshold for every law.
```

The upper construction does prove a uniform deterministic-time statement, but
that is a stronger conclusion of the C5 schedule, not an added lower-bound
hypothesis.  The new checked asymptotic core preserves this distinction in its
types.

## 4. Ordered-field algebra versus real completion

The transfer from the rational kernels is not a density argument.  Every
transferred finite identity has the same proof over an arbitrary linearly
ordered field:

* finite row sums and products;
* expansion of a finite matrix power;
* entrywise order and positive division in the Doeblin residual kernel;
* finite occupation and residual telescoping;
* affine feature preservation; and
* finite harmonic--Poisson pairing.

Completeness enters only when a geometrically Cauchy finite real row or a
block-geometrically dominated real series is assigned a limit.  The note proves
those limits coordinatewise.  Because the carrier is finite, coordinatewise
convergence implies the required `L1` or sup-norm convergence without a hidden
compactness or Banach-space theorem.

The directed-tree route remains available over linearly ordered fields.  It is
not reintroduced as a requirement of the principal real proof.

## 5. Recurrent stationary rows

For a terminal class of size `m >= 2`, the common exponent is `m - 1`.  Every
simple path has length at most that exponent.  The lazy self-loop at the target
allows exact padding, so the proof does not assume original aperiodicity.

The explicit finite power contains the chosen path product as one nonnegative
summand.  Hence every entry is at least `gamma^(m-1)`.  Summing a row proves the
Doeblin coefficient is at most one; no coefficient greater than one is passed
to the residual-kernel formula.

For block indices `k <= l`, the difference

```text
v L^(l r) - v L^(k r)
```

is a zero-mass row after factoring out `L^(k r)`.  Its pre-factor has `L1` norm
at most two.  Repeated contraction therefore gives the stated Cauchy estimate.
This orientation is correct for row vectors.

The limit is fixed first by `L^r`.  Multiplication by `L` produces another
probability row fixed by `L^r`, so uniqueness yields stationarity for `L`, and
then for the original `M`.  Positivity follows from the same entrywise power
minorant.  Periodic classes are therefore covered.

The singleton case is separated before using exponent zero or a residual
kernel denominator.

## 6. Transient exit and occupation

Every nonterminal SCC reaches a terminal SCC in the finite condensation DAG.
Thus every transient state has a simple path to positive one-step exit.  The
lazy proof pads the transient part and performs the exit on the final one of
exactly `|T|` steps.  The resulting event has positive probability and proves

```text
Qtilde^|T| 1 <= (1 - eta) 1.
```

This is the correct row-survival orientation.

Grouping powers into blocks gives absolute convergence of

```text
sum_k xi_T Qtilde^k.
```

The factor one half is necessary and correctly included because

```text
I - Qtilde = (I - Q) / 2.
```

The signed uniqueness proof is also correct: `z = zQ` implies
`z = z Qtilde`; the row-sum loss contracts its `L1` norm and forces `z = 0`.

The same row-sum estimate contracts columns in sup norm and therefore solves
the later harmonic and transient Poisson equations.  No inverse-positivity
claim is used.

## 7. Several terminal classes and the affine chart

The class masses are

```text
beta_j = xi(C_j) + x R_j 1.
```

Their sum is one because the occupation equation and row conservation give

```text
x sum_j R_j 1 = xi_T 1.
```

The feature count is exactly

```text
|T| + (c - 1) + sum_j (|C_j| - 1) = s - 1.
```

The omitted class flux is recovered from total transient conservation.  The
omitted coordinate in each stationary row is recovered from row stochasticity
and normalization.  Positivity of the candidate input preserves the support
partition, while the real uniqueness theorems make the preserved rows actual
occupation and stationary rows rather than formal solutions.

Reference rows are formed before the sparse endpoint.  The later protected
minorization coefficient therefore does not enter the construction of the
endpoint that determines it.  No circularity was found.

## 8. Residual identities

With row-vector orientation,

```text
o_H - o_H Q = xi_T - mu_H|_T
```

is the correct finite telescope.  The partial occupation rows are dominated by
the infinite occupation row through the monotone recursion

```text
o_(H+1) = xi_T + o_H Q.
```

For a terminal class, summing

```text
mu_(t+1)|_Cj = mu_t|_T R_j + mu_t|_Cj M_j
```

gives

```text
b_H|_Cj - b_H|_Cj M_j
  = b_H|_T R_j + (xi|_Cj - mu_H|_Cj) / H.
```

The aggregate norm bound charges at most `X/H` for transient inflow and at
most `2/H` for the two endpoint probability rows.  No missing factor of two or
sign reversal was found.

## 9. Harmonic and Poisson construction

The terminal harmonic values are the stationary class reader means.  The
transient harmonic extension uses the column resolvent of `I - Q`, and the
comparison with the exit column correctly bounds it between zero and one.

For a class forcing `f_j`, the stationary mean is zero.  The Doeblin split
contracts column oscillation.  Every term of the lazy series retains zero
stationary mean, so its sup norm is bounded by its oscillation.  This justifies
absolute coordinate convergence and the Poisson telescope.

Grounding one representative coordinate per class does not alter the equation.
Homogeneous class solutions are constant by maximum propagation along positive
edges; the grounded class solution is therefore unique.

The transient Poisson equation has one solution for the grounded class data by
the same sup-norm contraction used for the harmonic extension.

## 10. Gauge theorem

The audit specifically retested the defect found in the prior canonical
revision.  For `c` terminal classes, the harmonic space has dimension `c`, not
one.  A harmonic column is determined by one constant on each terminal class
and the unique transient extension of those constants.

The source states

```text
ker(I - P) ~= Real^c
```

and the complete Poisson solution set as `h + ker(I - P)`.  The finite endpoint
term is gauge invariant because `P^H q = q` for every harmonic `q`.  The
oscillation constant is attached only to the stated grounded representative.
The previous global-constant overstatement is not repeated.

## 11. Rank-refined support reduction

The support-reduction direction includes the normalization coordinate, so its
coefficients sum to zero.  A nonzero such direction has both signs.  The ratio
minimum over negative coordinates is positive, preserves all equations,
preserves old zero coordinates, and makes at least one current positive
coordinate vanish.  Finite iteration terminates with support at most the
actual affine rank plus one.

The machine is never evaluated at the sparse endpoint.  A positive dyadic
mixture with the reference tail stays in the fibre and dominates the reference
law by the selected positive coefficient.

## 12. Reference root and Shannon inequalities

The reference entropy function is continuous on the closed interval, has
endpoint values zero and `log_2 n`, and has strictly positive derivative on
the interior.  Hence the target `alpha log_2 n` has one interior root.

The fixed-atom entropy identity is exact.  The support bound follows from
Jensen or relative-entropy nonnegativity.  The selector inequality is an upper
bound on the output entropy by the joint selector/output entropy; the selector
is an analytic device and is not added to the machine.

The dyadic estimate produces

```text
(1 - lambda)L - h_2(lambda) > epsilon / w
```

for a finite positive `lambda`.  This yields a strictly positive alternative
inside the lower promise.  The endpoint is not invoked by continuity.

The `n = 2` and empty/point-mass lower-promise regimes are separated, and the
finite lower bound is automatic there.

## 13. Pointwise `limsup` and horizon selection

The real sequence of error probabilities is bounded.  The standard limsup
characterization therefore gives an eventual upper bound after adding any
positive slack.  The null failure sequence is converted to a null success lower
bound by finite ordered algebra.

The new checked core verifies the exact quantifier packaging after this
topological characterization is supplied.  It does not claim that a rational
sequence proves a real limsup theorem.

The finite average pays both early prefixes.  With

```text
zeta = (1 - 2 delta) / 4,
```

the remaining gap is `(1 - 2 delta)/2`.  The displayed integer horizon makes
the risk lower gap strictly larger than the harmonic--Poisson upper gap.  No
all-time lower-risk assumption is used.

## 14. C5 analytic upper adapter

The audit checked attribution before mathematics.  D5 does not copy or claim
the C5 concrete schedule module.  The exact C5 commit, source hash, source blob
and receipt blob are recorded.

The real first-hit adapter is correct: for selected mass `a > 0`, rejection
`r = 1 - a` lies in `[0,1)`, and `r^L -> 0`.  A zero-mass parent is never
selected.  No uniform positive lower bound on `a` is required.

The expected acquisition cancellation is also correct: selection probability
`a` times conditional geometric mean `1/a` equals one.  This is the source of
the uniform duration bound despite arbitrarily rare parents.

For the Bernoulli plug-in estimator,

```text
h(q) - E h(K/m) = E D(Ber(K/m) || Ber(q)) / ln 2.
```

The chi-square upper bound and binomial variance give `1/(m ln 2)`.  The
endpoint cases vanish.  Hoeffding, the finite layer union bound, and Markov's
inequality then yield the stated terminal and deterministic-time risks.

Thresholding an `epsilon/3` estimate at
`alpha log_2 n - epsilon/2` gives strict margins on both promises and changes
only the fixed decoder.  It does not add states or a clock.

The exact C5 schedule arithmetic and real probability-space instantiation are
not newly kernel verified by D5.  They remain attributed written mathematics
plus the exact finite C5 receipts.

## 15. Formal evidence audit

The successful new receipt pins four declarations in
`CSP0028AsymptoticContractCore.lean`.  Its public log hash and private raw log
hash match the recorded source.  Printed axioms contain no `sorryAx`.

Three corrected local normal-form failures are preserved.  The direct real
Mathlib candidate timed out at the unchanged process limit and has no successful
receipt.  It is labelled `CANDIDATE_UNCHECKED`; the timeout is not described as
a proof failure or a success.

No inherited B or C declaration is recounted as D verification credit.  No
component receipt is promoted to an end-to-end real theorem.

## 16. Remaining debt

The requested mathematical composition has no identified unproved interface in
the audited written chain.  The remaining debt is exact:

1. encode the finite-dimensional real limits and resolvents in the kernel;
2. encode the real multiple-class chart and rank-refined support pivot;
3. encode the real logarithmic entropy inequalities;
4. compose one concrete real probability-space instance of the C5 compiler;
5. produce one end-to-end kernel theorem;
6. obtain a conflict-declared independent mathematical/model review; and
7. complete broader source, priority and identity-level contribution review.

No independent verdict is inferred from this author-side audit.  No certified
resolution, novelty claim, or status promotion is warranted.

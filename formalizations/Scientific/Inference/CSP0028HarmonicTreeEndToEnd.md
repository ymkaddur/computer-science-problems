# CSP-0028 harmonic--tree end-to-end formal coverage map

Status: **WRITTEN COMPOSITION WITH VERIFIED SUBINTERFACES**.

This file records the formal boundary of
[`csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`](../../../research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md).
It is an inventory, not a verification receipt.

The detailed typed specification, dependency graph, evidence vocabulary, and
module correspondence are in
[`CSP0028EndToEndSpecification.md`](CSP0028EndToEndSpecification.md). The
canonical source now uses one grounded class Poisson solution per terminal
class. Global solutions differ by the full harmonic space, not only by global
constants; the correction is recorded separately in the public erratum.

## Principal theorem interface

For parameters

\[
n\ge2,\quad 0<\alpha<1,\quad \varepsilon>0,
\quad 0<\delta<1/2,
\]

the target theorem consumes an `S`-state BOS machine and its two pointwise
ordinary-time limsup risk hypotheses, constructs the reference mass `w`, and
returns

\[
S\ge(n-1)2^{-\varepsilon/w}.
\]

The proof graph has the following nodes.

| Node | Exact role | Current evidence |
|---|---|---|
| Reachable graph and terminal classes | Common positive-input support, bounded paths, terminal enumeration | Successful bounded receipts for `FiniteReachability` and `FiniteTerminalClassEnumeration` |
| Transient occupation and stationary rows | Form `x` and each positive `sigma_j` over the actual real kernel | Written directed-tree and lazy-minorization proofs; rational positive-leak subinterface checked |
| Common affine packet | Preserve `x`, class masses and stationary rows with at most `s - 1` displayed features | Written real adapter; `AffineKernelChart` remains an unchecked candidate |
| Sparse fixed-atom endpoint | Endpoint support at most actual affine rank plus one | Written Caratheodory elimination; `SparseFiber` and `SparseFiberDimension` remain unchecked candidates |
| Real entropy gap | Selector inequality, support entropy, dyadic strict choice | Written real proof; no complete checked module |
| Harmonic--Poisson boundary | Grounded class gauges, harmonic-space nonuniqueness, and `b_H g - Pi_g = (xi - mu_H) h / H` | Rational explicit-list theorem checked in `FinitePacketRatPoissonDoeblin`; real adapter and gauge theorem written |
| Ordinary-time contradiction | Two individual limsup cutoffs plus one large integer horizon | Written scalar proof; finite scalar contradiction candidate exists |
| Matching upper | Complete-trial law, literal state code, ordinary-time risk and BOS compiler | C5 Init-only receipt succeeds in its recorded scope; analytic schedule remains written |
| Affine-feature sharpness | Hub--leaf stationary packet and strict reciprocal midpoint gap | New written theorem; scalar algebra candidate `AffineFeatureSharpness.lean` is unverified |

## Exact successful receipts reused

The composition reuses, without rerunning:

1. `formalizations/Scientific/Inference/FinitePacketRatPoissonDoeblin.receipt.json`;
2. `papers/reverse_hierarchical_entropy/verification_receipts/G5_C5/formalization_check_0001_finite_trace_bos_success.json`;
3. the finite graph, terminal enumeration, finite boundary, and rational
   occupation receipts cited by `FinitePacketRealTreeBridge.md`.

Their scopes remain exactly as written in those receipts. A successful rational
or `Init`-only declaration does not certify the corresponding real analytic
composition.

## New sharpness target

The hub--leaf family uses `s` states and a fixed-atom tail simplex of dimension
`s - 1`. Its scalar packet is

\[
\Pi(p)=\left(1+\sum_i c_i/p_i\right)^{-1}.
\]

The formal target is:

1. derive this packet from finite leaf balance and normalization;
2. prove the exact reciprocal midpoint identity;
3. sum the positive weighted gaps to obtain strict midpoint convexity;
4. combine a nonzero common kernel direction for fewer than `s - 1` affine
   features with a sufficiently short positive segment; and
5. conclude that the packet cannot be constant on that affine fibre.

`AffineFeatureSharpness.lean` currently isolates items 1--2 as candidate
declarations. It has not been executed.

## Maturity boundary

The canonical theorem remains `WORKING_PROOF`. The following gates are open:

* one checked real chart and sparse-fibre composition;
* checked real entropy inequalities and root construction;
* checked real harmonic--Poisson existence, harmonic-space dimension, and
  representative-grounded certificate formation;
* checked limsup semantics or an exact approved abstraction of them;
* independent review of the exact full composition and sharpness theorem; and
* exhaustive source and priority assessment.

No problem, paper, proof, Lean, review, priority, authorship, acceptance, or
external-publication status is promoted by this map.

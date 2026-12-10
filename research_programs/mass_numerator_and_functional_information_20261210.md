# Mass--numerator summaries and exact functional information

**Evidence cut:** 10 December 2026 UTC. The results below formalize recurring interfaces in the historical data-movement, attention, finite-state, and communication records. The arguments are elementary and self-contained. They distinguish exact functional sufficiency from hidden-state recovery and do not claim priority.

## 1. The additive object behind a normalized statistic

Let a segment carry positive mass `Z>0` and vector numerator `N` in a real vector space. Its normalized statistic is `r=N/Z`. Independent concatenation of segments has the exact law

`(Z_1,N_1) boxplus (Z_2,N_2) = (Z_1+Z_2,N_1+N_2)`.          (1)

The reported normalized value is then

`r_12 = (Z_1 r_1 + Z_2 r_2)/(Z_1+Z_2)`.                       (2)

### Theorem 1 — no universal ratio-only composition

There is no binary operation `F(r_1,r_2)` that equals `r_12` for all positive masses and all numerators.

#### Proof

It is enough to work in one dimension. Fix `r_1=0` and `r_2=1`. Equation (2) becomes

`r_12 = Z_2/(Z_1+Z_2)`,

which takes different values as the positive mass ratio varies, although `(r_1,r_2)` is unchanged. `square`

Thus a ratio is not a compositional state unless the segment masses are supplied, fixed by the contract, or recoverable from other protected data. The pair `(Z,N)` is an additive sufficient summary; `N/Z` alone is not.

This applies directly to softmax blocks, conditional means, empirical averages, mixture statistics, and any entropy or likelihood construction that first accumulates unnormalized mass and then divides.

### Corollary 2 — exact reweighting criterion

If all admissible segment masses are known deterministic functions of the public interface, ratios can be composed by equation (2). If two admissible executions have the same ratios but different unrecoverable masses, a ratio-only representation cannot preserve every future concatenation.

The latter gives a two-segment falsifier for proposed normalized-state quotients.

## 2. Exact one-way information for linear obligations

Let `F_q` be a finite field, let `x in F_q^n` be unrestricted, and let a receiver require `Lx` for a fixed linear map `L:F_q^n->F_q^m` of rank `r`.

### Theorem 3 — functional communication rank

Any deterministic one-way exact message encoded in `k` field symbols must have `k>=r`. Exactly `r` symbols suffice.

#### Proof

The image of `L` has `q^r` elements. Inputs with different values of `Lx` must produce different messages, or the receiver could not output both values correctly. A message of `k` field symbols has at most `q^k` values, so `q^k>=q^r`. Conversely, send the coordinates of `Lx` in a basis of `im L`. `square`

The theorem concerns the declared function `Lx`, not recovery of `x`. Requiring the complete state would replace `r` by the relevant state dimension.

### Proposition 4 — adaptive linear query increment

Suppose exact answers to row queries `ell_1,...,ell_t` have already been supplied. A new row query `ell` is determined for every unrestricted `x` by the prior answers if and only if

`ell in span{ell_1,...,ell_t}`.

#### Proof

Membership in the span gives an explicit linear combination of prior answers. If membership fails, linear algebra supplies a vector `z` annihilated by every `ell_i` but not by `ell`. Then `x` and `x+z` have the same prior transcript and different new answers. `square`

For an adaptive query tree, the exact incremental information cost is therefore branch-specific rank growth. A query may be free after one transcript and independent after another. Query metadata, the basis, and the cost of forming the answer remain outside this symbol lower bound unless explicitly included.

## 3. Joint readers and shared realizations

Let several obligations have linear maps `L_1,...,L_k` on the same unrestricted input. Their joint exact communication cost is

`rank([L_1;...;L_k])`,

the rank of the vertically stacked map. It can be less than the sum of individual ranks because row spaces overlap, but it is at least their maximum. Hence neither adding individual certificate sizes nor taking their maximum is generally exact.

The same principle appears dynamically through stacked cut-Hankel matrices: a common linear trajectory of dimension `d` can realize all declared past-to-future response blocks only if their stacked rank is at most `d`. Individual low-dimensional realizations do not imply a common realization of the same size.

## 4. Finite positive summaries and their boundary

Let `phi:X->R^r` be a declared finite feature map and suppose a target moment vector `m` belongs to `conv(phi(X))`.

### Proposition 5 — finite positive support

There is an atomic probability measure supported on at most `r+1` points of `X` with moment vector `m`. If `phi(X)` lies in an affine subspace of dimension at most `r-1`, at most `r` points suffice.

This is Caratheodory's theorem applied to the feature image. It preserves exactly the declared finite features. It does not preserve a new reader outside their affine span, an adaptive family chosen after compression, a continuum of tests, or the original hidden sample.

Consequently:

- finite-feature moment coresets do not by themselves prove CSP-0052 sample compression;
- preserving finitely many output moments does not establish a finite-state trace quotient for CSP-0008 or CSP-0028; and
- a small support for one frozen reader family is not evidence that every future reader has the same small support.

## 5. Typed transfer table

| Historical instrument | Exact protected object | What it does not imply |
|---|---|---|
| `(Z,N)` additive summary | normalized value after arbitrary concatenation | recovery from ratios alone |
| rank-`r` linear message | one fixed linear functional family | hidden-state reconstruction or cheap formation |
| branchwise query span | next adaptive linear answer | a uniform small basis over all branches |
| stacked reader rank | one common exact linear realization | nonlinear or approximate lower bounds |
| Caratheodory support | one finite feature vector | uniform labels, adaptive readers, or process equivalence |

## 6. Falsifiers for future transfers

1. **Ratio-only claim:** hold two segment ratios fixed and vary their masses.
2. **Free adaptive query:** find two inputs with the same prior answers and different new answers.
3. **Shared-state claim:** exhibit a stacked response rank above the proposed state dimension.
4. **Finite-feature-to-uniform claim:** produce a new reader outside the protected affine span.
5. **Restoration claim:** find two raw states with identical protected summaries but distinct rollback targets.

These falsifiers make the distinction between representation, communication, continuation, and restoration checkable rather than terminological.

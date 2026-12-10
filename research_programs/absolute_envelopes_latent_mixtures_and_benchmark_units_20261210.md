# Absolute envelopes, latent mixtures, and benchmark units

**Evidence cut:** 10 December 2026 UTC. This note extracts exact transfer rules from the V150 records, the 4Y-M revision series, AutoformBench, and four Davis dossiers. It distinguishes algebraic derivation from upstream proof certification.

## 1. Least separable absolute envelope

Let `R` be a real `m x n` matrix and let `lambda>=0` be a nonnegative vector of protected output weights. We seek a nonnegative input vector `mu` such that, for every input box `|x|<=u`,

\[
\lambda^{\mathsf T}|Rx|
\le
\mu^{\mathsf T}u.
\tag{1}
\]

### Theorem 1

The componentwise least vector that works for every `u>=0` is

\[
\boxed{\mu=|R|^{\mathsf T}\lambda.}
\tag{2}
\]

#### Proof

The triangle inequality gives

\[
\lambda^{\mathsf T}|Rx|
\le
\sum_{i,j}\lambda_i|R_{ij}|\,|x_j|
\le
(|R|^{\mathsf T}\lambda)^{\mathsf T}u.
\]

For minimality, set `u=e_j` and `x=e_j`. The left side is

\[
\sum_i\lambda_i|R_{ij}|,
\]

so every valid `mu` must satisfy `mu_j>=(|R|^T lambda)_j`.

This is the exact least **separable box envelope**. For one fixed box, cancellation between coordinates can make the true supremum smaller.

## 2. Layerwise propagation loses cancellation

For composable matrices `A,B`, direct propagation gives

\[
\mu_{\rm direct}=|BA|^{\mathsf T}\lambda,
\]

whereas propagating an absolute envelope through each layer gives

\[
\mu_{\rm layer}
=|A|^{\mathsf T}|B|^{\mathsf T}\lambda.
\]

Entrywise submultiplicativity yields

\[
\boxed{
\mu_{\rm direct}\le\mu_{\rm layer}.
}
\tag{3}
\]

The inequality can be arbitrarily strict. Take

\[
A=\begin{pmatrix}1\\1\end{pmatrix},
\qquad
B=\begin{pmatrix}1&-1\end{pmatrix}.
\]

Then `BA=0`, so the direct envelope is zero, while the layerwise envelope is `2 lambda`.

Equality holds entrywise when every scalar sum defining `(BA)_{ij}` has no sign cancellation; equivalently, all nonzero terms `B_{ik}A_{kj}` have a common sign for each pair `(i,j)`. This is a sufficient and, entry by entry, exact no-cancellation condition.

The theorem explains why a backwards absolute-value recursion can be a sound certificate while being a poor estimate of the end-to-end reader. Composition must be performed before taking absolute values whenever cancellation is part of the protected contract.

## 3. Conditional independence does not survive forgetting the condition

Suppose a latent variable `Z` gives a conditional product law

\[
\mathcal L(U,V\mid Z=z)=\mu_z\otimes\nu_z.
\]

After forgetting `Z`,

\[
\mathcal L(U,V)=\sum_zp_z\,\mu_z\otimes\nu_z,
\tag{4}
\]

which need not equal

\[
\left(\sum_zp_z\mu_z\right)
\otimes
\left(\sum_zp_z\nu_z\right).
\tag{5}
\]

A two-point falsifier takes `Z` fair and `U=V=Z`. Conditional on `Z`, `U` and `V` are degenerate and hence independent; marginally they are perfectly correlated.

This is the load-bearing boundary in the Féray permutation-word dossier. Its product of conjugacy-class laws is independent **conditional on the cycle type**. The final averaging step must retain that mixing variable until the classwise estimate has been integrated. Treating the two factors as unconditionally independent would change the law.

## 4. Low conditional mutual information is not a size bound

Let `S` be selector data, `Z` public side information and `Y` an output with

\[
Y\perp S\mid Z.
\]

Then

\[
I(Y;S\mid Z)=0,
\]

while the support or description length of `Y` can be arbitrarily large. For example, take `Z` constant and let `Y` be uniform on `M` values independently of `S`.

Therefore a conditional-mutual-information theorem does not by itself give:

- a small output alphabet;
- a sample-compression scheme;
- a finite-state online machine;
- an efficient learner; or
- a short description of the returned hypothesis.

The Davis threshold and general-VC dossiers provide information guarantees under their stated learning models. They do not automatically resolve the linear sample-compression target in CSP-0052 or any finite-state streaming card.

### Properness and size form a two-resource frontier

Chernikov proves that every nonempty binary VC class of dimension at most `d` has a **proper** labeled compression scheme of total size `2^{O(d)}`: the decoder always returns a member of the original class. Cai et al. provide the much smaller nearly quadratic bound for ordinary compression. These results are not interchangeable:

- the nearly quadratic result is stronger in size;
- the exponential result supplies the additional properness contract; and
- neither proves the linear `O(d)` target of CSP-0052.

Thus a compression status record must type at least kernel size, side-information size, properness, consistency and formation cost. See the [primary source note](../bibliography/chernikov_proper_sample_compression_2026.md).

## 5. AutoformBench has two different denominator units

AutoformBench's public manifest contains `N=341` conjunctive workspaces and `K=1,155` graded declarations. A workspace is solved only when all its graded declarations pass. Let:

- `D` be the total number of passed declarations;
- `S` be the number of completely solved workspaces.

### Theorem 2 — exact universal conversion bounds

\[
\boxed{
\max(0,D-K+N)
\le S\le
\min(N,D).
}
\tag{6}
\]

#### Proof

Every unsolved workspace contains at least one failed declaration. Thus

\[
K-D\ge N-S,
\]

which gives the lower bound. Every solved workspace contains at least one passed declaration, giving `S<=D`; trivially `S<=N`.

For the released benchmark,

\[
\boxed{
\max(0,D-814)
\le S\le
\min(341,D).
}
\tag{7}
\]

Equivalently, if `S` workspaces are solved then

\[
D\le814+S.
\]

The manifest's individual task sizes give stronger instance-specific lower bounds on `D`: solving any chosen set of workspaces requires passing every declaration in those workspaces. The universal bounds above require only `N` and `K`.

Consequently, `341 tasks`, `1,155 targets`, target accuracy and task accuracy are not interchangeable denominators. They must never be added as if they were 1,496 independent mathematical problems.

## 6. Canonical decomposition and stopping variables

The Pantone--Bona asymptotic dossier illustrates a separate counting rule. A front--tail representation becomes useful only after choosing the **first** entry of the specified rank, which makes the split canonical. Counting all valid front--tail decompositions would overcount the same object.

Its geometric stopping variable is then averaged with the front size under a binomial concentration argument. This is a legitimate mixture because:

1. the decomposition is unique;
2. the stopping distribution is identified;
3. its tails are uniformly controlled; and
4. the local conditional limit is proved before averaging.

The transfer is methodological: a latent decomposition or stopping variable can be removed only after uniqueness, normalization and tail control have been established. It is not an equivalence with a CSP card.

## 7. Portfolio consequences

- **CSP-0033:** end-to-end likelihood cancellation must be assessed before replacing the product by layerwise absolute envelopes. Timing still requires the separate semi-Markov interface.
- **CSP-0008/0028:** a conditional or stopped factorization must preserve the conditioning variable until its contribution has been integrated. Conditional independence is not an unconditional quotient theorem.
- **CSP-0052:** CMI, compression size, properness and computational formation are distinct resources. The near-quadratic ordinary result and the exponential proper result are incomparable partial upper bounds along different axes.
- **Historical benchmarks:** task counts, theorem counts, source revisions and kernel receipts are distinct denominators.

No canonical status follows from these transfers.

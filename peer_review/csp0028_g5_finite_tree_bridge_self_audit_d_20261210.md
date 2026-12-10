# Adversarial self-audit: finite-tree real packet bridge for CSP-0028

Date: 10 December 2026

Reviewer identity: `QLA_CS_LAB_5_D_20261210`

Review type: **author self-audit, not independent review**

Pinned source:
`research_programs/constructive_resource_elimination/finite_tree_realization_for_csp0028.md`

Pinned source SHA-256:
`6c771c9db0f39d36611b0609e25fada43478585e9abf7d04898e1c3ac76ab907`

## Disposition

Favorable within the stated finite-state scope. The pinned note supplies a
coherent written proof of stationary existence and strict positivity,
transient occupation existence and nonnegativity, the quantitative recurrent
residual estimate, the common affine packet over arbitrary real transition
probabilities, and the one-horizon decision contradiction. I found no change
to the original CSP-0028 statement and no use of rational approximation as a
substitute for the real theorem.

This disposition does not certify the directed matrix--tree theorem locally,
the sparse-fibre and entropy layers, the separately attributed upper bound,
priority, or the complete CSP-0028 theorem. Because the reviewer is the author
of the new bridge, an independent adversarial review remains mandatory.

## Checks performed

### 1. Tree orientation and stationary identity

The note uses trees with one outgoing edge from every nonroot vertex and paths
oriented toward the root. With that convention, the root cofactor of `I - M`
has the asserted weight. The cycle-splicing proof of `tau M = tau` has the
correct orientation: a tree rooted at `i` plus `i -> j` is converted to a tree
rooted at `j` by deleting the cycle edge leaving `j`. The deleted edge becomes
the selected outgoing edge from `j`, preserving the complete product.

The two-state check is consistent. For

\[
M=\begin{pmatrix}1-a&a\\ b&1-b\end{pmatrix},
\]

the rooted tree weights are `(b,a)`, which form a stationary row. The
singleton convention gives the empty-tree weight one and handles a recurrent
singleton without a separate existence theorem.

### 2. Cemetery cofactor and occupation existence

For

\[
\widehat Q=\begin{pmatrix}Q&\ell\\0&1\end{pmatrix},
\qquad \ell=\mathbf1-Q\mathbf1,
\]

deleting the cemetery row and column from `I - Qhat` gives exactly `I - Q`.
The path-to-positive-leak hypothesis makes every transient vertex reach the
cemetery. Choosing an edge that strictly decreases graph distance produces a
positive cemetery-rooted arborescence, so the cofactor is strictly positive.
For a one-state transient block `[q]`, the identity reduces to
`det(1-q)=1-q`, the single leak-edge weight.

The subsequent nonnegativity proof does not assume that the inverse is
entrywise nonnegative. It applies the verified subinvariance pattern to the
negative part of the unique signed solution. The uniqueness proof correctly
applies the same obstruction to the positive parts of a fixed row and its
negative. These steps require only order and finite sums.

### 3. Packet conservation and finite identities

From `x = xi_T + x Q` and
`Q 1 + sum_j R_j 1 = 1`, the class fluxes sum to `xi_T 1`; hence the packet
weights sum to one. The induction

\[
v_t+xQ^t=x
\]

is correctly oriented for row vectors. It implies all class deficits are
nonnegative and that their sum is the actual transient mass. Averaging gives
`b_H(T) <= X/H` without identifying `x` with an infinite visit sum.

### 4. Residual sign and recurrence

For `r = v - v M`, `f_i = v_i / sigma_i`, and
`W_{ji}=sigma_i M_{ij}/sigma_j`, the exact identity is

\[
\sum_iW_{ji}(A-f_i)=A-f_j+r_j/\sigma_j.
\]

Thus the proof needs only the one-sided upper residual bound. On an original
edge `i -> j`, the reverse weight is `W_{ji}`, giving

\[
d_i\le(d_j+\eta)/\gamma.
\]

An original path from `i` to a maximizer of `f` therefore propagates the zero
deviation backward with the claimed recurrence. The bounded simple-path
length is at most the class size minus one.

The `L1` estimate is sharper than the earlier coarse triangle bound. Since
both `d_i` and their stationary mean lie in `[0,D]`, their difference has
absolute value at most `D`, and the stationary weights sum to one. No hidden
factor two is required. Setting the residual to zero then forces every signed
invariant row to be a scalar multiple of the positive tree row, so the
normalized stationary row is unique.

### 5. Finite-horizon residual and event separation

The block residual

\[
w_j-w_jM_j=b_H|_TR_j+(\xi|_{C_j}-\mu_H|_{C_j})/H
\]

has the correct sign after telescoping `b_H P - b_H`. Its coordinates are
bounded above by `(X+1)/H`, which is sufficient for the one-sided residual
theorem. The transient contribution and the sum of class-mass deficits each
cost at most `X/H`, yielding the displayed `D(P)/H` bound.

The limsup contract is converted only to eventual pointwise bounds. With
`zeta=(1-2 delta)/4`, the lower event gap is positive, while the common packet
gives an upper gap of order `1/H`. The stated strict inequality for `H`
indeed makes the two bounds incompatible. No uniform sample bound or mixing
claim is introduced.

### 6. Affine chart omissions

The feature count is

\[
|T|+(c-1)+\sum_j(|C_j|-1)=|U|-1.
\]

The omitted final class flux follows from total transient conservation. The
omitted representative stationary coordinate follows from stochastic row
sums and normalization of the fixed positive stationary row. Strict positivity
of the input law preserves the entire support graph, so the same transient and
terminal partition and all positive paths remain valid. The residual constants
may vary with the candidate law; only the finite packet is asserted to be
common.

## Evidence boundary

The copied sources and receipts for `FinitePacketListSumCore`,
`FinitePacketRatCore`, `FinitePacketRatAbsCore`, and
`FinitePacketOccupationRatCore` match their recorded SHA-256 values. They are
evidence for finite-list and rational constituent lemmas only. The new
ordered-field tree cofactor and real chart were not represented as a kernel
check.

No Lean command, package build, model inference, numerical experiment, or
simulation was run for this self-audit. The mathematical assessment is a
manual finite proof review. The exact formal coverage and remaining obligations
are recorded in
[`FinitePacketRealTreeBridge.md`](../formalizations/Scientific/Inference/FinitePacketRealTreeBridge.md).

## Remaining blockers

1. Formalize the directed cofactor identity in a bounded finite-list module
   and instantiate the ordered-field positivity layer.
2. Connect the generic tree certificate to the actual real machine and the
   existing sparse-fibre declarations in one checked theorem.
3. Check the real entropy mixture and strict dyadic gap in the final
   fixed-atom construction.
4. Obtain an independent mathematical review of the exact pinned note and of
   the complete lower composition.
5. Preserve CSP-0028 as `OPEN_SUPPORTED` until the full proof, source match,
   novelty review, and formal evidence satisfy the publication standard.

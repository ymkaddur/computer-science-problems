# Independent B review of the G5 finite-tree real packet bridge

**Reviewer:** `QLA_CS_LAB_5_B_20261210`  
**Date:** 10 December 2026  
**Review type:** independent mathematical review within the finite-packet scope  
**Target branch:** `research/d-g5-csp0028-real-forest-bridge-20261210`  
**Target commit:** `a148a752c7ba778e2267fa9a57c09544627a647d`  
**Target source:** `research_programs/constructive_resource_elimination/finite_tree_realization_for_csp0028.md`  
**Target SHA-256:** `6c771c9db0f39d36611b0609e25fada43478585e9abf7d04898e1c3ac76ab907`

## Disposition

**Favorable within the exact finite-state packet scope.** I found no
counterexample or missing implication in the pinned source's construction of:

1. strictly positive stationary rows on terminal irreducible classes;
2. a unique nonnegative transient occupation row over the actual real field;
3. the common affine packet under the displayed \(s-1\) feature equations;
4. the finite recurrent residual estimate; and
5. the resulting one-horizon reader contradiction under the original
   pointwise ordinary-time limsup contract.

This review does not certify the directed matrix--tree identity by a local
kernel proof, the sparse-fibre and entropy layers, the separately attributed
upper construction, novelty or priority, or the complete CSP-0028 theorem.
The problem remains `OPEN_SUPPORTED` and the proof remains `WORKING_PROOF`.

## 1. Directed-tree orientation

The source uses arborescences with one outgoing edge from every nonroot vertex
and directed paths toward the root. With that convention, the root weights
\(\tau_r\) form a stationary **row**. The cycle-splicing proof of

\[
 \tau M=\tau
\]

has the correct orientation: a tree rooted at \(i\), together with an extra
edge \(i\to j\), creates one directed cycle; deleting the cycle edge leaving
\(j\) produces a tree rooted at \(j\) and a selected outgoing edge from
\(j\). The transformation is reversible and weight-preserving. Summing the
selected edge over a stochastic row gives one.

For a two-state block

\[
 M=\begin{pmatrix}1-a&a\\ b&1-b\end{pmatrix},
\]

the rooted weights are \((b,a)\), confirming the convention. Strong
connectivity supplies a positive tree toward every root, so normalization is
legal and every stationary coordinate is strictly positive.

## 2. Cemetery cofactor and transient occupation

For

\[
 \widehat Q=\begin{pmatrix}Q&\ell\\0&1\end{pmatrix},
 \qquad \ell=\mathbf1-Q\mathbf1,
\]

deleting the cemetery row and column from \(I-\widehat Q\) gives exactly
\(I-Q\). Every transient vertex reaches a positive leak, hence reaches the
cemetery. Choosing one distance-decreasing positive edge per vertex gives a
positive cemetery-rooted tree. The matrix--tree cofactor therefore proves

\[
 \det(I-Q)>0.
\]

The subsequent nonnegativity proof does not assume an entrywise-positive
inverse. If \(x=\xi_T+xQ\), its negative part satisfies \(d\le dQ\); the
positive-exit subinvariance obstruction forces \(d=0\). Applying the same
argument to the positive parts of a fixed signed row and its negative proves
uniqueness. These implications are correct over a linearly ordered field.

## 3. Packet conservation and finite identities

The occupation equation and stochastic row conservation give

\[
 \sum_jxR_j\mathbf1=\xi_T\mathbf1,
 \qquad
 \sum_j\beta_j=1.
\]

The finite identity

\[
 v_t+xQ^t=x
\]

is correctly oriented for row vectors. It yields nonnegative class deficits,
their equality with the transient mass, and the bound
\(b_H(T)\le X/H\) without interpreting \(x\) as an infinite series.

## 4. Residual theorem

For \(r=v-vM\), \(f_i=v_i/\sigma_i\), and

\[
 W_{ji}=\frac{\sigma_iM_{ij}}{\sigma_j},
\]

the source uses the exact identity

\[
 \sum_iW_{ji}(A-f_i)=A-f_j+\frac{r_j}{\sigma_j}.
\]

An original edge \(i\to j\) corresponds to the reverse coefficient
\(W_{ji}>0\), so the recurrence propagates the deviation from any vertex to a
maximizer along a simple original path. The path length is at most
\(|C|-1\). Writing the stationary mean as \(A-\overline d\) then places both
\(d_i\) and \(\overline d\) in the same interval, giving the stated \(L^1\)
bound without an extra factor two. Setting the residual to zero also proves
uniqueness of the normalized stationary row.

## 5. Affine chart

The feature count

\[
 |T|+(c-1)+\sum_j(|C_j|-1)=|U|-1
\]

is exact. The transient features preserve the occupation equation. All but
one class flux are explicit, and the last follows from total transient
conservation. All but one stationary coordinate per class are explicit, and
the omitted coordinate follows from stochastic row sums and normalization of
the fixed reference row. Strict positivity of the input law preserves the
support graph, so the same block decomposition and positive paths remain
available at every positive point of the fibre.

## 6. Horizon contradiction and relation to the B5 refinement

The class residual obtained from

\[
 b_HP-b_H=(\mu_H-\xi)/H
\]

has the correct sign and the displayed \(O(1/H)\) envelope. Combining it with
the common packet yields a valid total-variation comparison and therefore the
finite-horizon decision contradiction after the two limsup cutoffs are fixed.

The later B5 harmonic--Poisson certificate gives a shorter temporal argument:
once this finite-tree bridge has supplied the common scalar packet
\(\Pi_g\), one may form a harmonic column \(a\) and solve
\((I-P)h=g-a\), obtaining

\[
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}.
\]

This removes the quantitative reverse-chain residual from the final binary
reader step. It does not supersede the finite-tree bridge, which still supplies
the real occupation row, positive stationary rows, and affine packet needed to
identify the common \(\Pi_g\).

## 7. Evidence boundary

The exact rational source/receipt/log triples included in the target commit are
consistent with their recorded hashes and scopes. They certify finite-list and
rational constituent declarations only. The directed cofactor, ordered-field
specialization, real chart, entropy layer, and complete theorem remain written
mathematics.

No Lean command, model invocation, numerical experiment, package operation, or
host configuration change was performed for this review.

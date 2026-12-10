# A-CLAIM-0022 — Quantitative state-budget risk gaps for affine cube lifts

8 December 2026. Working proof, priority and independent review pending. Builds on A-CLAIM-0018 and C's signed positive realizations. It addresses affine probabilities, not arbitrary polynomial or nonlinear probability functions.

Let K=[-1,1]^d, d>=1. Let an at-most-N-state affine probability family be p_i(x)=a_i(1+u_i^T x), with a_i>0 after discarding identically zero states, ||u_i||_1<=1, sum a_i=1, sum a_i u_i=0. Let fixed exterior decoder vectors h_i in R^d satisfy sum p_i(x)h_i=x. Put C=sum a_i u_i u_i^T. This is positive definite since sum a_i h_i u_i^T=I. The central sampling risk is R_0=sum a_i||h_i||_2^2.

## 1. Exact variational reduction

For each feasible probability family the minimum possible central risk is tr(C^{-1}), attained by h_i=C^{-1}u_i. Indeed this decoder has zero central mean and derivative matrix I. Any other unbiased decoder is h_i=C^{-1}u_i+v_i with sum a_i v_i u_i^T=0. The cross term in the squared norm sums to zero, so

    R_0=tr(C^{-1})+sum a_i||v_i||^2.

Thus exact central-risk minimization is a finite-support, zero-mean A-optimal design problem on the l1 unit ball. The result is a reduction, not a claim that general optimal-design theory is new. Every such affine probability family automatically intertwines every homothety by s I+(1-s)p(z)1^T, as in 0018, so there is no hidden stochastic realizability gap in this particular model.

## 2. A strict quantitative state-budget gap

For d+1<=N<=2d, let m=2d-N and set

    L(d,m) = d-ceil(m/2)+floor(m/2)*sqrt(2)
                +(m mod 2)*sqrt(3/2).

Then every lift has R_0>=L(d,m)^2, and hence at least that worst-case squared risk over K. In particular for N<2d the optimal risk is strictly larger than d^2. The bound is not asserted sharp for intermediate N.

Proof. For every u_i choose one dominant coordinate (maximum absolute entry), and its sign; if u_i=0 choose any coordinate/sign, which only weakens the counting bound. Of the 2d signed coordinate directions, at least m are not selected by any state. Choose exactly m missing signed directions, and let m_j in {0,1,2} count the chosen missing signs at coordinate j. Since ||u_i||_1<=1,

    1-||u_i||_2^2 >= 1-||u_i||_infinity
      >= sum_{j not dominant(i)} |u_{ij}|.

For a missing signed direction at coordinate j, all its signed mass occurs in nondominant entries. By zero mean the total absolute mass for either sign at j equals half of sum_i a_i |u_{ij}|, at least C_jj/2 because each |u_ij|<=1. Sum over the chosen missing signs; a given nonzero entry contributes to at most one sign. Thus

    1-tr(C) >= (1/2) sum_j m_j C_jj,
    sum_j (1+m_j/2) C_jj <= 1.

For positive definite C, (C^{-1})_jj >= 1/C_jj by Cauchy–Schwarz in the C inner product. Weighted Cauchy–Schwarz now gives

    tr(C^{-1}) >= sum_j 1/C_jj
                 >= (sum_j sqrt(1+m_j/2))^2.

With sum m_j=m and m_j<=2, concavity of sqrt implies the last sum is minimized by filling as many pairs m_j=2 as possible, then one m_j=1 if needed (replace two ones by zero and two). This yields L(d,m)^2. Every positive m gives L>d.

No probability family with N<d+1 can be unbiased on a full-dimensional cube: its decoder convex hull has affine dimension <=N-1. For N>=2d, the signed-coordinate construction in 0018 attains worst-case and central risk d^2. The new lower bound therefore determines exactly the minimum state budget needed to attain d^2, even allowing exterior decoders. It avoids any compactness or attainment assumption for N<2d.

## 3. Explicit intermediate upper bound

Partition the d coordinates into g disjoint nonempty groups of sizes s_1,...,s_g. For group j use local derivative directions e_l for each of its s_j coordinates and -1/s_j times the all-ones vector on that group, with local conditional weights 1/(2s_j) and 1/2 respectively. Their l1 norms are one and their mean is zero. Give group j total probability mass A_j>0 with sum_j A_j=1. The covariance block is

    C_j=A_j [I/(2s_j)+11^T/(2s_j^2)].

Its inverse trace is (2s_j^2-s_j)/A_j. The total number of states is N=d+g. Choosing A_j proportional to sqrt(2s_j^2-s_j) gives the central risk

    R_0 = (sum_j sqrt(2s_j^2-s_j))^2

with the exact inverse decoder. For g=d all s_j=1, the signed-coordinate optimum is recovered; for g=1 it gives central risk 2d^2-d using only d+1 states. These are feasible central-risk upper bounds, not asserted worst-case optima. In general the risk away from the origin equals R_0 + x^T sum_i a_i ||h_i||^2 u_i - ||x||^2, so the possible linear term must be charged in a minimax comparison.

The remaining problem is to compute the exact A-optimal central risk for each d+1<=N<2d, and then the distinct worst-case risk objective. A-CLAIM-0016's nonlinear internal product lift has different probability degree and decoder constraints; none of these affine lower bounds extend to it.

## Scope and review

This explicitly separates intrinsic continuous dimension d, state budget N, decoder risk, and formation/optimization cost. It is an abstract result, not a claim about a specific neural representation. Classical A-optimal design and l1-ball geometry require further priority comparison.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

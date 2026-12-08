# A-CLAIM-0031 — Exact consistent recovery in a weighted linear hyperplane

8 December 2026. Working proof, inspired by Researcher B's circumference theorem (robust_rank_one_acquisition, Theorem "Exact circumference law"). Classical Chebyshev radii and interval feasibility are dependencies. Priority and independent review pending.

Let S={x in R^n : sum_i a_i x_i=0}, where a is nonzero and n>=2. Equip R^n with the weighted sup norm max_i |x_i|/w_i, where w_i>0. Put A=sum_i |a_i|w_i and M=max_i |a_i|w_i. Then the radius-to-diameter Jung constant of S in its inherited norm is

    J(S)=max(1/2, 1-M/A).

Consequently, when all coordinate reports have errors at most delta in that weighted norm, the optimal worst-transcript error of a decoder required to return an element of S is 2 delta J(S).

Proof. Rescale coordinates by w_i and reflect the signs of negative a_i, so it suffices to work with unit weights and nonnegative coefficients a_i. For any nonempty bounded B subset S of diameter D>0, let l_i=inf_{x in B} x_i and u_i=sup_{x in B}x_i. Each interval has width at most D. A center c in S has error at most r precisely when c belongs to the box product_i [u_i-r,l_i+r]. The box is nonempty for r>=max_i (u_i-l_i)/2. Since all a_i>=0, it intersects S exactly when sum_i a_i(u_i-r)<=0<=sum_i a_i(l_i+r). Thus the restricted radius is the maximum of those three thresholds.

For any i, take a sequence in B whose i-th coordinate tends to l_i. The equation of S and the other widths give -sum_j a_j l_j<=D(A-a_i); the corresponding sequence tending to u_i gives sum_j a_j u_j<=D(A-a_i). Use an index attaining M. Both non-width thresholds are at most D(1-M/A). Hence the claimed upper bound.

Every nonzero normed linear space has Jung constant at least 1/2 by a two-point set. To prove the additional lower bound, assume M<A (otherwise it is unnecessary), and choose l with sum_i a_i l_i=-(A-M). For each i choose z^(i) in [0,1]^n with z_i^(i)=0 and sum_j a_j z_j^(i)=A-M. Such a vector exists by filling the other coordinates proportionally, because A-a_i>=A-M>0. Then all x^(i)=l+z^(i) lie in S; their diameter is at most one, and the coordinate minima equal l. Every c in S has max_i(c_i-l_i)>= (A-M)/A by weighted averaging. Hence the restricted radius of this finite set is at least 1-M/A. When this is positive the set is not a singleton. This proves sharpness.

For any bounded-coordinate-error report, the feasible box fibre in S has diameter at most 2 delta. Conversely a set of diameter 2 delta fits in a coordinate box with those tolerances, whose fibre contains it. Scaling the sharp examples therefore yields the stated minimax identity. At delta=0 the error is zero. No assumptions of probability or independent stochastic noise are made. The optimal center for an individual report is obtained from the interval and a single linear equation, not from optimization over reports.

For a simple cycle with consistent differences, the sole equation is the oriented sum around the cycle; after reflections the coefficients are all one. With equal weights this recovers B's cycle value 1-1/s for s>=2. For unequal error tolerances, the cycle value is exactly max(1/2,1-max_i w_i/sum_i w_i). Extra chord constraints create additional linear equations, so the hyperplane lower construction cannot simply be applied to arbitrary weighted graphs. This is a separate extension for a single linear relation, not a claim that the complete weighted-graph law is solved.

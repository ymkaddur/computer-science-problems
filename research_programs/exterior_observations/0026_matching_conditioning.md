# A-CLAIM-0026 — Sharp conditioning of matching observations and regular-graph obstruction

8 December 2026. Working proof, priority and independent review pending. This strengthens the exact acquisition results of 0021 and 0024. Frame and determinant inequalities are classical; the explicit optimization in the stated observation model is the contribution for review.

Let G be a nonempty finite simple graph on n active vertices. For a real or complex k-by-n matrix L with LL*=I_k, let x_v denote its column at v. Consider the linear observation

    C_L : span{e_u wedge e_v : uv in E} -> Lambda^2 K^k,
    e_u wedge e_v -> x_u wedge x_v.

All spaces have their standard Euclidean/Hermitian norms. Write sigma(L) for the minimum gain on unit vectors of the domain, set to zero when the observation is not injective. For a regular graph the following universal upper bound holds:

    sigma(L) <= k/n.

In particular it holds for a matching of m edges with n=2m. When 2<=k<=2m, m<=binom(k,2), and d=2m/k is an integer, the matching bound is attained and is therefore sharp:

    max_{LL*=I_k} sigma(L) = k/(2m).

For arbitrary k the matching has the additional lower bound 1/ceil(2m/k) whenever binom(k,2)>=m and k<=2m; this follows from a near-regular simple graph construction, below. These estimates concern exact reconstruction under additive observation error, not the energy of the projected reconstruction.

## 1. Upper bound and equality

Put p_v=||x_v||^2. The trace of LL*=I gives sum p_v=k. For each edge uv,

    sigma(L)^2 <= ||x_u wedge x_v||^2
       = p_u p_v - |<x_u,x_v>|^2 <= p_u p_v.

Thus p_u+p_v>=2 sigma(L). If the graph is D-regular with D>0, summation over its edges gives D k>=2|E| sigma(L)=D n sigma(L). This proves the claimed upper bound.

Equality with positive sigma forces equality edge by edge in both estimates and in the arithmetic-geometric mean inequality. Hence p_v=k/n for every active vertex, adjacent columns are perpendicular, and every observed wedge has squared norm (k/n)^2. The Gram matrix C_L* C_L has all eigenvalues at least (k/n)^2 and every diagonal entry equal to that number. Its trace forces equality of every eigenvalue, so it is exactly (k/n)^2 I. Conversely these properties imply equality.

For a matching, write P_i for the orthogonal projection onto the two-plane spanned by the normalized columns of its i-th edge. Equality is thus equivalent to a collection of m two-planes with mutually orthogonal unit decomposable wedge vectors and

    sum_{i=1}^m P_i=(2m/k) I_k.

This is a tight fusion-frame condition with an additional exterior orthogonality constraint. No assertion that this condition forces integrality is made. It identifies exactly the remaining equality question for noninteger 2m/k.

For a complete bipartite graph K_{a,a}, equality forces all column pairs to be perpendicular: adjacent pairs by the first condition, and distinct same-side vertices by orthogonality of wedges from edges sharing an opposite-side vertex. Indeed with common nonzero x_u perpendicular to x_v and x_w, the Hermitian inner product of x_u wedge x_v and x_u wedge x_w is p_u <x_v,x_w>. Thus for k<2a equality is impossible. Compactness of the orthonormal-row Stiefel manifold and continuity of sigma give a strict upper gap for every such k. This is separate from failure of injectivity.

## 2. Matching construction

Take a simple graph H on k vertices with exactly m edges, no isolates, and degrees d_j. Assign one original matching edge to each edge uv of H. Send its two endpoints to e_u/sqrt(d_u) and e_v/sqrt(d_v). The resulting L has LL*=I_k because each coordinate j receives d_j columns of squared norm 1/d_j. Distinct matching-edge images are orthogonal coordinate wedges, of lengths 1/sqrt(d_u d_v). Therefore sigma(L)>=1/max_j d_j.

Such an H exists with maximum degree ceil(2m/k) and minimum degree floor(2m/k), for every 0<=m<=binom(k,2). To see this, among all k-vertex m-edge simple graphs minimize the sum of squared degrees. If vertices u,v satisfy d_u>=d_v+2, there is a neighbor w of u, w!=v, not adjacent to v: otherwise N(u) excluding v is included in N(v) excluding u and d_u<=d_v. Replace uw by vw. The sum of squared degrees decreases by 2(d_u-d_v-1)>0, contradicting minimality. All degrees therefore differ by at most one. For k<=2m the minimum degree is >=1. This proof supplies the existence required; it does not claim optimality of the resulting design for nonintegral average degree. A direct finite balancing algorithm can begin from any m distinct edges, and each transfer decreases a nonnegative integer potential, giving at most O(k^3) transfers and straightforward polynomial preprocessing, without claiming that every implementation has that exact operation count.

When d=2m/k is integer this construction has all degrees d and gives sigma=1/d=k/(2m), proving sharpness. In particular, if m=binom(k,2), the minimal acquisition dimension k achieves exactly 1/(k-1) as optimal minimum gain, not merely a feasible lower bound. If k<2 or m>binom(k,2), sigma=0 for dimensional reasons.

## 3. Reconstruction and resource accounting

In the injective matching case, the optimal worst-case reconstruction error for an unrestricted linear unknown and additive error of norm <=eta is exactly eta/sigma(L): use the pseudoinverse for the upper bound and indistinguishable opposite inputs on a minimizing unit direction for the lower bound. Thus in the integer-degree case the optimal error is eta*(2m/k). In the general feasible matching case it lies between eta*2m/k and eta*ceil(2m/k). This gives a factor at most 1+k/(2m), and near minimal acquisition dimension for large m the ratio tends to one.

The explicit construction has two sparse scalar columns per matching edge and one output coordinate per input edge. If the support and assignment are known, reading those m coefficients, forming their scaled images and applying the inverse each require O(m) scalar operations and O(m+k) index/weight storage in a sparse-coordinate implementation. Forming a dense k-by-k matrix or reading an unknown dense n-by-n input has additional cost; neither is bypassed by the abstract dimension result. Finite precision of square roots, multiplication, inversion, and output scaling needs its own error budget. The lower bound is not a training cost theorem or a general runtime lower bound.

## 4. Sources and review

The leverage and wedge Gram identities follow from elementary Parseval frames and Gram determinants. The exact support-constrained matching optimization should be compared with the tight fusion frame and exterior frame literature; no novelty certification yet. A-0021's projection rounding result controls trace energy, whereas the present sharp minimum gain controls worst-case inverse sensitivity. They answer different questions. The historical ellipsoidal metric and C's acquisition theorem concern related but different norms and allowed probes.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

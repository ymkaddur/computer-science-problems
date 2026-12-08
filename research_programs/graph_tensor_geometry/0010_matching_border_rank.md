# A-CLAIM-0010 — Matching commutators and exact border rank of paths and even cycles

2026-12-08. Working proof, priority and independent review pending. Ordinary complex border rank is denoted BR; the corresponding real approximation rank uses Euclidean limits. Let T_G be the alternating edge tensor, with independent edge-labelled slices A_ij=E_ij-E_ji. For bipartite graphs the sign twist of A-CLAIM-0003 gives the symmetric edge tensor. The vertex-cover degeneration of A-CLAIM-0005 gives BR <= e+tau, also with square generators after the bipartite twist.

## 1. Commutator lower bound

We use the classical Strassen inequality: if an n-by-n slice M_0 of T is invertible, then for any slices M_1,M_2,

    BR(T) >= n + rank([M_1 M_0^{-1}, M_2 M_0^{-1}])/2.

For clarity, a self-contained matrix proof: for a rank-r decomposition of a tensor with an invertible slice, write M_i=P D_i Q^T with P,Q of size n-by-r and D_i diagonal. Perturb the chosen coefficients of the invertible slice to ensure D_0 is invertible (if an output factor is nonzero, its vanishing is a proper hyperplane); pass to the limit at the original slice. Write H=D_0 Q^T M_0^{-1}P. Then H^2=H and rank H=n. Put L_i=D_i D_0^{-1}; the commutator is

    P (L_1 H L_2 - L_2 H L_1) D_0 Q^T M_0^{-1}
    = P (L_2 (I-H) L_1 - L_1 (I-H) L_2) D_0 Q^T M_0^{-1}.

Each summand has rank at most r-n. For a limiting decomposition, invertibility persists for sufficiently close approximants and the inequality passes to the limit by closedness of determinantal conditions. This is the established commutator method; no novelty claim for it.

## 2. Two disjoint matchings

Suppose G has n=2m active vertices, a perfect matching M and any edge-disjoint matching N (not necessarily perfect). Over an infinite field of characteristic different from two, define M_0 as the alternating slice with unit weights on M. It is an invertible block diagonal matrix with 2-by-2 skew blocks. Take M_1 with distinct scalar weights on the edges of M. Then M_1 M_0^{-1}=D, a diagonal matrix constant on each matched pair and distinct across pairs. Take M_2 with unit weights on N. An edge of N must join two different M-pairs. Consequently every nonzero entry of [D,M_2]=(D_i-D_j)(M_2)_ij belongs to an edge of N, and the two entries of each such edge are nonzero. Since N is a matching, rank [D,M_2]=2|N|. As D commutes with M_0^{-1}, the normalized commutator has this same rank. Hence

    BR(T_G) >= n+|N|.

This works for general graphs, with no bipartite restriction in the lower bound. On a bipartite graph it also bounds the simultaneous square border rank from below. For graphs without a perfect matching, extend a maximum matching M by adjoining one new leaf adjacent to each unmatched active vertex. The enlarged graph has a perfect matching, and the extension adds u=n-2|M| slices of rank at most two each. Border rank is subadditive under sum, so for any matching N disjoint from M in the original graph,

    BR(T_G) >= 2|M|+|N|.

This uses an explicit tensor extension and subadditivity, not unproved border-rank direct-sum additivity.

## 3. Exact formula for every bipartite graph of maximum degree two

If G is a disjoint union of even-order paths and even cycles, choose the alternating perfect matching M on each component and take all remaining edges as N, itself a matching. Thus |N|=e-m and the lower bound becomes e+m. By Koenig's theorem (or directly counting alternating path/cycle covers), tau=m, so BR(T_G)=e+tau. The square degeneration proves equality with simultaneous square border rank, over both R (real limits) and C.

If G has odd-order nontrivial paths, append a new endpoint to each such path to make its order even. Let h count these paths. The augmented graph G' has e'=e+h and tau'=tau+h, because a path on k vertices has vertex-cover size floor(k/2). Each added edge has ordinary rank at most two, and G' is the sum of the embedded T_G and those h added rank-two slices. Therefore

    BR(T_G) >= BR(T_G')-2h = e+tau.

The vertex-cover upper bound completes the proof. Isolated vertices may be discarded, since they are unused factors. This establishes the full formula for all finite simple bipartite graphs of maximum degree at most two, including disconnected graphs, without any direct-sum assertion.

For example, P_6 has e=5, tau=3, so border rank is 8 rather than the previous full-vertex Koszul lower bound 7. P_10 has border rank 14, versus the previous Koszul lower bound 12. C_(2m) has border rank 3m.

## 4. A closed formula for the Koszul lower bounds on forests

For a forest F on n active vertices of degrees d_v, each induced graph is a forest. In A-CLAIM-0005 the repeated-label contribution is

    sum_v [binom(n-1,k)-binom(n-1-d_v,k)].

The distinct-label contribution is e binom(n-2,k), because the signless incidence of every forest has rank equal to its number of edges. Thus dividing by binom(n-1,k), the unrounded lower bound is

    e(1-k/(n-1)) + sum_v [1-binom(n-1-d_v,k)/binom(n-1,k)].

For P_n (n>=2), its two leaves and n-2 degree-two vertices give exactly

    e + k(n-k)/(n-1)

for every 0<=k<=n-1 (with n=2 checked directly). Maximizing over integer k yields

    max_k ceil(rank F_k/binom(n-1,k))
      = n-1 + ceil(floor(n^2/4)/(n-1)).

Thus the old family of unprojected vertex-mode Koszul bounds misses the exact border rank of long paths by an asymptotically linear gap. The commutator certificate above closes that gap. This does not claim that all Koszul projections or nonlinear flattenings are inadequate.

A separate consequence: connected nonstar trees on n>=4 have border rank >=e+2 via k=2, since their number of length-two wedges W=sum_v binom(d_v,2) <= binom(n-2,2)+1, and the unrounded excess is 2-2W/((n-1)(n-2))>1. The degree bound follows by maximizing a convex sum in integer d_v-1 of total n-2, each <=n-3. Consequently all connected bipartite graphs with vertex-cover number two have exact border rank e+2: if cyclic, e>=n and the k=1 Koszul bound suffices; otherwise use this tree argument. Stars have the previously established rank e+1.

## Scope and next work

The conjecture BR(T_G)=e+tau for general bipartite G remains unresolved. In particular K_3,3 still has interval [11,12] from our previous bounds; the two-matching method yields only 9 there. For odd cycles we do not assert the same formula. The method is useful for sparse graphs with large disjoint matchings; high-degree graphs require different lower bounds. Related prior art: Strassen's commutation equations; Landsberg and Michałek, A 2n^2-log_2(n)-1 lower bound for the border rank of matrix multiplication, IMRN 2018, doi:10.1093/imrn/rnx025 (Koszul/substitution); Meshulam, Maximal rank in matrix spaces via graph matchings, LAA 2017, doi:10.1016/j.laa.2017.04.016 (matching controls maximum slice rank, not the claimed graph border-rank formula). Full prior-art audit required.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

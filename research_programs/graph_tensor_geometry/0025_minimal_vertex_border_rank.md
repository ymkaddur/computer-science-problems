# A-CLAIM-0025 — Minimal vertex border rank and compatible commutative spaces

8 December 2026. Working proof, priority and independent review pending. This closes the existence question in A-CLAIM-0020 at the stated vertex budget. The argument is a two-slot version of the established compatible-endomorphism/111-algebra method; the graph calculation below is the proposed contribution. It does not assert general border-rank direct-sum additivity.

Let G be a finite simple graph on n active (nonisolated) vertices, and let T_G have independent edge-labelled slices M_ij=e_i e_j^T-e_j e_i^T. Work over C, or R with Euclidean border rank; all transposes below are bilinear. Then

    BR(T_G)=n if and only if every connected component of G is a nontrivial star (including K2).

For bipartite G the same equivalence holds for simultaneous square border rank after the sign twist. In particular no graph at its minimal vertex border rank can realize the conditional quadratic coefficient-growth obstruction in 0020. For a graph with actual BR=n, the sharp normalized coefficient exponent is zero for a matching and one otherwise, by the previous 0011/0020 estimates and real constructions.

## 1. A necessary commutative-space condition

For any tensor T with square vertex slots of dimension n and both vertex flattenings injective in the dual vertex variable, define

    A(T)={ (X,Y) in End(K^n)^2 : X M=M Y^T for every edge-mode slice M of T }.

Projection onto X is injective: if X=0, all M Y^T=0, and equivalently the action of Y in the last slot annihilates T. The full last-slot flattening implies Y=0.

If BR(T)=n, choose a sequence of n-term decompositions of tensors converging to T. For all sufficiently close tensors the two vertex flattenings have rank n, so the two factor matrices P,Q are invertible. (No hypothesis on the number of edge-mode coordinates.) The n-dimensional linear space of pairs

    (P diag(d) P^-1, Q diag(d) Q^-1), d in K^n,

belongs to A(T') since each rank-one slice term receives the same multiplier d_i in either slot. All first entries commute pairwise. The Grassmannian of n-planes in End(K^n)^2 is compact over C or R. A subsequential limit C_T is still n-dimensional, compatible with T, and has commuting first entries. Indeed membership and commutation are polynomial equalities, and for each two vectors in the limiting plane there are convergent vectors from the approximating planes (orthogonal projection in a fixed Euclidean/Hermitian metric). Projecting C_T onto X gives an n-dimensional pairwise commuting linear space in the first projection of A(T). This is only a necessary condition, not asserted sufficient for general tensors.

## 2. First projection of the compatible space for a graph

For each edge ij, X M_ij=M_ij Y^T implies X preserves the coordinate plane span(e_i,e_j): the image of the right-hand side lies in that plane and M_ij surjects onto it. Transposing gives the same statement for Y. Thus for each active vertex v of degree >=2, X e_v=a_v e_v and Y e_v=c_v e_v (intersection of two distinct incident planes). At a leaf v with unique neighbor u, write X e_v=a_v e_v+b_v e_u, Y e_v=c_v e_v+d_v e_u. Every column is supported inside its own connected component, so the compatible matrices are block diagonal across components.

Comparing the four entries on each edge ij gives a_i=c_j and a_j=c_i, and, for each leaf v, b_v=-d_v. These equations are sufficient, as all other entries vanish. Consequently a is constant on vertices linked by an even walk. On a connected bipartite component it takes one scalar on each side, and on a connected nonbipartite component it takes one scalar throughout. The c entries are then uniquely determined by the a entries. The b entries are unconstrained. This includes K2, where the first projection is the full two-by-two matrix space.

## 3. Maximal dimension of a commuting linear subspace

Let H be a connected component, h its vertex count and l its leaf count.

If h=2, all matrices are two-by-two. A commuting linear space has dimension at most two: if it contains a nonscalar matrix A, choose a vector v with (v,Av) independent (otherwise every vector is an eigenvector and A is scalar); any commuting matrix is uniquely determined by its value on v, because its value on Av is A times that value. If only scalar matrices occur the dimension is at most one. The bound is attained by diagonal matrices.

Suppose h>=3. No leaf's neighbor is a leaf. In the nonbipartite case the compatible X are scalar matrices plus arbitrary maps from each leaf coordinate to its unique neighboring nonleaf coordinate. All such off-diagonal maps have pairwise zero products; the whole space is commuting of dimension 1+l.

In the bipartite case write X=D(alpha,beta)+N, with D scalar on each of the two parts and N supported in the l leaf-to-neighbor positions. If a pairwise commuting subspace C consists entirely of matrices with alpha=beta, its dimension is at most 1+l. Otherwise fix X_0 in C with alpha_0-beta_0 nonzero. The commutator equation [X_0,X]=0 at each leaf position has the form

    (alpha_0-beta_0) b_v(X) = (alpha-beta) b_v(X_0)

(up to the same sign on both sides, depending on which side contains the leaf). The products of two N matrices vanish, and the diagonal matrices commute. Thus the b coordinates are determined by the two diagonal scalars, giving dim C<=2. Hence the maximum is max(2,1+l), attained by scalar plus leaf maps or by diagonal matrices.

For h>=3, a star has l=h-1 and the maximum equals h. A connected nonstar bipartite graph has at least two nonleaf vertices and l<=h-2, so the maximum is <=h-1. A connected nonbipartite graph has at least three nonleaf vertices and maximum <=h-2.

For disconnected G, project any commuting linear space to each block; its dimension is bounded by the sum of the block maxima, since the total projection into the direct product is injective. This sum is strictly less than n if any component is not a star. Section 1 rules out BR=n in that case. No general assertion about additivity of border rank is used. Conversely for a star forest the vertex flattening lower bound n is attained by the vertex-cover degeneration (one center per component) of 0005, which works over R and C and with squares after the bipartite twist.

## 4. Consequences and further questions

The hypothesis of the second, conditional bound in 0020 (an edge both of whose endpoints are outside the span of leaf-neighbor coordinates, together with actual BR=n) is impossible. Indeed any such graph is not a star forest, since every edge of a star forest has a leaf-neighbor endpoint. Thus the earlier conditional Omega(epsilon^-2) estimate is mathematically valid as an estimate on any sufficiently accurate n-term approximant, but cannot yield an actual asymptotic n-term degeneration family. For that vertex budget the rank variety has a positive distance from the tensor. The general growth problem at budgets r>n is not settled.

A quantitative extension is possible in principle through the distance from a compatible n-plane with commuting first entries to the graph's linear compatibility space. This is a different geometric obstruction from generator localization; no numerical constant or r>n generalization claimed here.

Classical antecedent: Jelisiejew–Landsberg–Pal, Concise tensors of minimal border rank, Math. Ann. (2023), doi:10.1007/s00208-023-02569-y, Definition 1.10 and Theorem 1.11, arXiv:2205.05713; the 111-algebra treats all three slots and square concise formats. The two-slot necessary condition above has a direct elementary proof and permits a rectangular third slot. Further priority search is required before claiming that the graph classification is new.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

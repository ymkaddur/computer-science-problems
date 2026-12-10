# A-CLAIM-0027a — Hall decomposition of the graph product-cover invariant

Status: complete working proof, newly deposited; independent review and literature priority pending. This is a graph specialization of A-CLAIM-0027, not a result about arbitrary hypergraphs or attainment of the exterior minimum gain.

## Definitions and result

Let G=(V,E) be a finite simple undirected graph without isolated vertices. Write N(S) for the open union of the neighborhoods of vertices in S (which may intersect S). Define

Z(G)=min { sum_v y_v : y_v>0, y_u y_v >= 1 for every uv in E }.

The unique minimizer is obtainable by the following decomposition. If the remaining graph R has no deficient set, meaning |N_R(S)| >= |S| for every nonempty S, assign weight 1 to all its vertices and stop. Otherwise let I be the unique largest-by-inclusion nonempty set minimizing |N_R(S)|/|S|, and put J=N_R(I). Then I is independent, I and J are disjoint, and the optimum weights on I and J are respectively sqrt(|J|/|I|) and sqrt(|I|/|J|). Delete I union J and repeat on the induced remainder. Each nonempty remainder has no isolated vertices. Consequently

Z(G) = sum_i 2 sqrt(|I_i| |J_i|) + |R_final|.

The decomposition and the radical expression can be computed in polynomial time in the size of the explicit graph. This does not imply a polynomial-time algorithm for optimal exterior observations.

## Proof

By the entropy duality in 0027, the unique minimizer y is Z P*, where P* is the maximum-entropy endpoint law, and an edge probability law pi realizes P*. Every edge satisfies log(y_u y_v)>=0. Their pi-weighted mean equals 2 sum_v P*(v) log y_v = 0. Thus the numbers lambda_e=Z pi_e/2 are nonnegative, vanish off tight edges, and sum over incident edges at v to y_v.

Conversely, any feasible positive y with such a certificate is optimal. For any feasible w, the scalar inequality t>=1+log t for t>0 gives

sum_v (w_v-y_v) >= sum_v y_v log(w_v/y_v)
= sum_uv lambda_uv log((w_u w_v)/(y_u y_v)) >= 0.

Uniqueness follows from strict convexity of sum exp(x_v) on the convex feasible set x_u+x_v>=0 after putting x_v=log y_v.

Let a=min_v y_v. If a>=1, the feasible unit vector and optimality force all weights to equal one. Unit weights admit the certificate above precisely when G has a fractional perfect matching with incident sums one. Equivalently, the bipartite double cover of G has a perfect matching: the symmetric edge weights give a doubly stochastic matrix supported on the adjacency pattern, which implies Hall's inequalities by summing rows over S; conversely symmetrize the permutation matrix of a double-cover matching to obtain such weights. Hall's theorem proves the equivalence with |N(S)|>=|S| for every S.

Now suppose a<1. Every vertex is incident to a positive-certificate edge, hence has a tight neighbor. Every weight is therefore at most 1/a. Neighbors of any vertex of weight a must have weight exactly 1/a by feasibility, and every vertex of weight 1/a has a tight neighbor of weight a. Put I={v:y_v=a}, J={v:y_v=1/a}; then J=N(I), and I is independent. All positive-certificate edges incident to either I or J go between I and J. Summing the incident certificate weights gives a|I|=|J|/a, so a=sqrt(|J|/|I|).

For every S, even if not independent, summing the weighted adjacency matrix over rows indexed by S gives y(S)<=y(N(S)), since the support lies among the columns N(S) and all entries are nonnegative. It follows that

a|S| <= y(S) <= y(N(S)) <= |N(S)|/a.

Thus the minimum neighborhood ratio is a^2, attained by I. Any minimizer must have every vertex at the minimum weight, so is contained in I; this proves uniqueness of the inclusion-largest minimizer. Restricting the certificate to the complement of I union J leaves a positive incident sum at every remaining vertex, since no positive-certificate edge can leave that complement. The restricted weights remain feasible and certified optimal, and the remaining graph has no isolated vertices. Induction proves the formula.

## Exact combinatorial computation

At each stage use the bipartite double cover with source-to-left capacities r, right-to-sink capacities one, and left-to-right adjacency arcs of capacity greater than the sum of all finite capacities. The minimum cut has value r n + min_S (|N(S)|-r|S|), including S empty. For the current graph on n vertices enumerate the distinct rational candidates b/a in (0,1), with 1<=a,b<=n. For each candidate r, test at r+1/(2n^2). Distinct possible neighborhood ratios differ by at least 1/n^2, so the first candidate with negative minimum residual is the minimum ratio. If none exists, the graph has no deficient set. At that first candidate, the perturbation selects a largest-cardinality minimizer of the exact ratio: a positive value of |N(S)|-r|S| is at least 1/n, whereas the perturbation changes any residual by at most 1/(2n); among zero residuals the objective strictly decreases with cardinality. The unique largest minimizer established in the proof is therefore recovered by a minimum cut. There are O(n^2) candidates per stage, at most n stages, and polynomial-bit rational capacities; standard polynomial-time max-flow suffices. The optimum weights and Z are represented exactly as radicals, without claiming an exact finite binary representation of irrational values.

## Historical and conceptual relation

This proof connects Hall certificates and capacitated allocation with the endpoint entropy variational problem and the exterior-observation conditioning bound. In particular it replaces numerical entropy optimization for this graph invariant by finite cuts and radicals. Classical Hall, entropy optimization, and neighborhood-ratio decompositions must be distinguished from the claimed synthesis; priority of this particular formula/application is not yet established. No claim is made about optimal exterior row spaces, graph tensor rank, neural acquisition, or a certified solution of an existing open problem.

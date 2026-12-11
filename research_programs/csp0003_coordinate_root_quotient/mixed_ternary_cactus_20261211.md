# A hereditary cactus certificate for mixed and monochromatic affine ternaries

2026-12-11. Written research; independent review and formal verification pending. Scoped result for CSP-0003, not a resolution of the general problem.

## 1. Statement

Let K = Q(t_v : v in the original row set), with independent indeterminates. Let V = K^Omega, and partition Omega into owner sets A_i, with E_i = K^{A_i}. Over F = K(s_i : i owners), take independent owner directions (1,s_i). For each residual label r, take the affine circuit x_r on an original three-element row set {a,b,c}, with coefficients (t_b-t_c,t_c-t_a,t_a-t_b), restricted to Omega. The residual directions (1,u_r) are independently generic. Repeated residual labels and zero restrictions are allowed.

Let H = sum_i E_i tensor (1,s_i) inside V_F tensor F^2, where V_F is scalar extension. Its dimension is d = |Omega|. Let Q = (V_F tensor F^2)/H. For T a set of residual labels, let g(T) be the dimension in Q of the span of both ports of every x_r, r in T. Write q for the number of residual labels. The generic residual rank is rho, the stress nullity is N = q-rho, and the potential is

    P = max_{Z <= V} [ #{r : x_r in Z} + sum_i dim(Z intersect E_i) - 2 dim Z ].

A zero residual vector counts in the displayed cardinality. The objective includes Z=0.

**Theorem.** Under the following explicit incidence condition, g(T) has a deterministic polynomial-bit combinatorial oracle for every T, rho is deterministically computable in polynomial bit complexity, and P=N.

Construct a gain graph from all nonmonochromatic residual constraints (including all truncated triples; see Section 2). Ignore pins and balance when forming its connected components, including isolated vertices. Make a bipartite multigraph B with one vertex per such component, one vertex per DISTINCT full monochromatic triple support, and one edge per coordinate of that triple to its gain component. Keep parallel edges and even pinned/unbalanced components. Require:

1. B is a cactus: every edge belongs to at most one simple cycle, where a parallel pair is a cycle of length two.
2. Each gain-component vertex belongs to at most two simple cycles.

There is no bound on the number of cycles, gain components, monochromatic triples, or owner dimensions. In particular this is not a bounded total relation-dimension theorem.

## 2. Dual gains and the compressed equations

In the dual of Q identify a functional with y in F^Omega, by requiring it annihilate each owner line at each coordinate. Up to harmless signs the two equations imposed by a port pair are

    sum_v x_r(v)y_v = 0,
    sum_v s_{i(v)}x_r(v)y_v = 0.

A singleton pins its coordinate. A two-coordinate constraint with distinct owners pins both; with the same owner it is one nonzero ratio. A full two-owner triple pins its singleton owner and gives a ratio between the remaining pair. A three-owner triple gives a two-edge star of nonzero gain ratios (equivalently all three ratios), because the vector of the three scaled coordinates lies in the one-dimensional kernel of the two owner-moment rows. Zero restrictions impose nothing. The only remaining type is a full monochromatic triple, which gives one three-term equation.

A gain edge v -> w from an original triple with third row z has, up to sign, row factor (t_w-t_z)/(t_v-t_z), multiplied in the three-owner case by a ratio of owner differences. Thus gains are represented by signs and integer exponents of irreducibles t_a-t_b and s_i-s_j, using a fixed order for each unordered pair. This is the E6 dual-gain reduction.

For any T, construct its gain graph from the selected constraints. A component is active exactly when it is unpinned and every fundamental-cycle gain product is one. In an active component C choose a root and propagate along a spanning tree, writing y_v = lambda_v z_C with nonzero factored lambda_v. All other components have y_v=0. Let c(T) count active components. This follows by substitution along the tree, followed by checking each extra edge; a failed check or pin forces the root scalar to vanish.

Deduplicate identical full monochromatic supports for this oracle only. Let B_T^all be their incidence multigraph after forming the selected gain components, without deleting inactive components. Let B_T be its subgraph after deleting inactive component vertices. Its edge e=(r,C) corresponding to coordinate v has weight a_e=x_r(v)lambda_v. The remaining system has one row per distinct monochromatic support and one column per active component:

    M_{r,C} = sum_{e=(r,C)} a_e.

Rows of degree zero and isolated columns are permitted. Multiplicities of labels are restored in the residual rank formula. The goal is to compute rank M without forming these rational functions.

## 3. Heredity of the condition

Deleting monochromatic vertices and their edges preserves the cactus property and the bound on cycles at a vertex. Selecting fewer gain edges refines the partition of coordinates, so the resulting incidence graph is obtained by splitting component vertices, distributing incident edges among the copies.

Lemma. Splitting a vertex of a cactus that belongs to at most two simple cycles preserves the cactus property and does not increase the number of cycles through any unsplit vertex; each copy belongs to at most two cycles.

Proof. Remove the vertex v. Each connected component of the remainder has at most two incident edges back to v: three would give two cycles sharing an edge, by taking a connecting tree. If there are two incident edges, their endpoints have a unique simple connecting path, since two such paths would create cycles sharing an incident edge. This includes the zero-length path for a parallel pair. These pairs correspond exactly to cycles through v. A component with only one incident edge remains attached by a bridge. A two-edge component either keeps its old cycle at a single copy of v, or becomes a path between distinct copies. There are at most two paths of the latter kind. They can form a new cycle only if both join the same pair of distinct copies; in that case the new cycle combines their disjoint paths. Cycles internal to the old components are unchanged and cannot share edges with those paths (else the original cactus condition would already fail). Intact cycles through v are unaffected. Every new cycle through an unsplit vertex replaces a cycle already through that vertex. The claimed bounds follow. QED.

Repeated splitting therefore gives a cactus B_T^all satisfying the same bound, and deletion gives a cactus B_T.

The two-cycle condition cannot simply be dropped from this heredity argument. Take three four-cycles v-r_j-w_j-s_j-v, j=1,2,3, with disjoint other vertices. Splitting v into v_1 incident to all r_j and v_2 incident to all s_j yields three internally disjoint paths between v_1 and v_2, hence overlapping cycles. This incidence pattern occurs with one owner, monochromatic triples r_j={a_j,w_j,p_j}, s_j={b_j,w_j,q_j}, all displayed coordinates otherwise distinct; same-owner truncated pairs connect the a_j, the b_j, and one pair bridging the two groups. Their third anchors are outside Omega. The full graph has the three cycles with extra pendant leaves. Dropping the bridge produces the split. This is a falsifier of unrestricted cactus heredity, not a falsifier of rank or potential equality itself.

## 4. Every cycle binomial is nonzero

Consider a simple cycle of B_T, including length two. For each of its monochromatic nodes r choose the two coordinates v,w specifying its two edges, and let z be the third original row. The third edge of r in B_T^all cannot meet a component vertex on this cycle, for it would be a chord or an extra parallel edge creating another cycle sharing edges. Moreover no OTHER monochromatic node on this cycle can be incident to the component of z: a path of length two through that off-cycle vertex would again create overlapping cycles. Both assertions use the full, pre-deletion cactus, so z may be pinned or inactive.

Inside each active gain component visited by the cycle, join its two specified coordinates by a simple spanning-tree path; a path of length zero is allowed. Together with the monochromatic steps these form a cyclic sequence of distinct row coordinates (apart from closure), since distinct component vertices represent disjoint sets. In a length-two cycle the monochromatic step joins two distinct coordinates of the same component, and the tree path closes it. For each monochromatic step v -> w its weight ratio contributes row factor (t_w-t_z)/(t_v-t_z) up to sign. The lambda ratios telescope into gain factors of the connecting paths: for a cycle of steps r_j from v_j in C_j to w_j in C_{j+1}, the product of incidence weight ratios is

    prod_j [ x_{r_j}(v_j)/x_{r_j}(w_j) ] *
    prod_j [ lambda_{v_{j+1}}/lambda_{w_j} ].

The last factors are the gains along the indicated tree paths. The original third coordinate z of any chosen monochromatic step is outside every cycle component, hence outside this row sequence.

The factor t_w-t_z contributed by the chosen step cannot cancel. Any other step involving this unordered pair as an irreducible difference would have to be incident with w and have third row z (because z is not in the sequence). There is at most one other such adjacent step. If it is a gain step on a same-owner pair, its third original row lies outside Omega or is a pinned singleton of a DIFFERENT owner, so cannot be z, which is an inside coordinate of the same owner as w. If it is a three-owner gain step, its third row again has a different owner. If it is a monochromatic step of another triple, that triple would also be incident to the component of z, ruled out above. In the possible length-two row sequence the other step is still a gain step of a distinct type. Thus the exponent of this irreducible difference is nonzero in the product. Row and owner indeterminates are independent, so owner factors cannot cancel it either.

Consequently the two alternating edge products of each simple cycle are not equal up to sign in F. This is a symbolic identity argument by unique factorization, with no numerical specialization, polynomial expansion, or symbolic matrix rank evaluation.

## 5. From rank to matching

Lemma. Suppose a bipartite multigraph is a cactus, all edge weights are nonzero in a field, and on every simple cycle the two alternating products differ up to sign. The rank of its summed-edge matrix equals its maximum matching size.

Proof. Every nonzero determinant term defines a matching (expand parallel-edge sums separately), giving the upper bound. Choose a matching of size k and the k-by-k row/column submatrix on its endpoints. Fix that perfect matching. Its symmetric difference with any other perfect matching is a union of alternating simple cycles, including length two. Any two distinct alternating simple cycles relative to this fixed matching are vertex-disjoint: if they share a vertex, they share its fixed matching edge, contrary to the cactus property. Thus all perfect matchings are exactly the independent flips of these cycles. Expanding the determinant, it factors as the signed fixed-matching product times a product, one factor per alternating cycle, of one plus or minus the ratio of the two alternating edge products. The sign of a flip is the permutation sign for the cycle (positive for a parallel replacement). Every factor is nonzero by hypothesis, so the chosen minor is nonzero. QED.

The result of Sections 3–5 gives the promised oracle:

    g(T) = d - c(T) + nu(B_T),

where nu denotes ordinary maximum bipartite matching size; the first two terms are the codimension imposed by pins and gains and the last is rank M.

The generic residual rank is

    rho = min_{T subseteq [q]} (q - |T| + g(T)).

Indeed, expanding a minor in the independent u_r shows that the corresponding columns are independent iff one can choose one port from each label to give independent vectors. The linear-matroid independent-transversal theorem (Rado) gives the displayed formula, including repeated labels. g is submodular because it is the dimension of a sum of port spaces; thus integer submodular minimization with the oracle gives rho.

All formation operations are polynomial on the explicit support lists: pin/gain classification, connected components, fundamental-cycle factor tests by integer exponents, construction of the multigraph, cactus recognition by its biconnected blocks, and bipartite matching. Each propagated exponent vector has polynomial size, with polynomial-bit integer entries, since a spanning-tree path has at most d-1 edges and each gain has a constant number of factors. No lambda rational function need be expanded and no M entry need be formed. The submodular minimization uses polynomially many oracle evaluations and polynomial-bit arithmetic on integer values in [0,d]. This proves a rank algorithm in the usual bit model, not merely an arithmetic algorithm with an implicit generic oracle.

## 6. Potential equality via a vertex cover

The elementary inequality P <= N follows by restricting the owner and residual domain to any Z: the image lies in Z tensor F(u)^2, so the restricted nullity is at least the potential expression. Likewise for any Z containing all x_r, r in T, put cost(Z)=2 dim Z - sum_i dim(Z intersect E_i). Then g(T) <= cost(Z), since H intersect (Z tensor F^2) contains the direct sum of (Z intersect E_i) tensor (1,s_i). Its dimension can be larger than that sum; equality of the intersection dimensions is not needed.

We reconstruct the E6 nonmonochromatic witness for T. For every inactive gain component C use the full coordinate space K^C of cost |C|. For an active component with n vertices, consider the subgraph of same-owner binary gains (including the binary part of a two-owner triple) and let m be its number of connected components. Their binary constraint vectors span dimension n-m: within each connected balanced component, the gain annihilator has dimension one. Each binary vector lies in one owner. Deduplicate three-owner triple supports, with b distinct ones in the active component. Their incidence graph after contracting the binary groups is a tree. Here is the E6 argument: two distinct three-owner triples sharing two rows would have inconsistent row-factor ratios (their distinct third-row differences cannot cancel). If a shortest simple incidence cycle uses a three-owner node, its third coordinate is off that cycle, since otherwise the third incidence edge supplies a shorter cycle through a three-owner node. A factor from that third coordinate to the next cycle coordinate cannot cancel: same-owner binary anchors are outside the active component (outside Omega or pinned), and another three-owner triple containing both coordinates was just excluded. This contradicts balance. Equivalently, take the shortest such cycle after contracting the binary groups and lift simple binary paths, with the same off-cycle-anchor argument. The contracted graph is connected, has m group vertices and b triple nodes of degree three, so m=2b+1 (including an isolated binary group with b=0).

Add the b three-owner vectors to the binary span to obtain Z_C over K. The binary span is a direct sum of owner subspaces, so cost(Z_C) <= 2(n-m+b)-(n-m)=n-1. This includes isolated active coordinates, for which the zero subspace is used. Direct summing these witnesses over disjoint coordinate components gives Z_0 containing every selected nonmonochromatic restriction: a two-owner triple decomposes as its binary part plus its pinned singleton. Its cost is at most d-c(T).

By Konig's bipartite matching/vertex-cover theorem, choose a vertex cover of B_T of size nu(B_T). For every active component vertex in the cover replace Z_C by its full coordinate space. The cost increase is at most one: the same port-dimension inequality on the nonmonochromatic component gives cost(Z_C) >= n-1 (its annihilator is a line). For every monochromatic row vertex in the cover add its x_r line to the resulting subspace; this costs at most one, because the vector lies wholly in one E_i, and a nontrivial dimension increase simultaneously increases dim(Z intersect E_i) by one. Every uncovered monochromatic row has all its active neighbor components in the cover; its other coordinates are already in full inactive components. Hence all selected x_r are contained. The resulting Z satisfies

    cost(Z) <= d-c(T)+nu(B_T) = g(T).

In fact equality follows from g(T)<=cost(Z). Taking T maximizing |T|-g(T) gives P>=N, establishing P=N.

The cover construction itself does not require the cactus condition, only the nonmonochromatic witness. Outside the cactus class it yields an upper bound d-c+nu on the witness cost, and the actual rank of M can be strictly smaller than nu. This identifies the precise gap; it does not assert that a rank deficit forces P<N.

## 7. Exact examples and falsifiers

Positive example beyond the two source regimes. Take nine surviving rows a,b,c,p,q,r,x,y,z. Owner A={a,b,c,p,q,r}, owner B={x,y,z}. The distinct monochromatic triples are {a,b,p}, {b,c,q}, {c,a,r}; the other original triples are {p,x,p_0}, {q,y,p_0}, {r,z,p_0}, with outside anchor p_0. Use two labelled copies of each of the six triples, with distinct independently generic residual directions. There are no nontrivial gain edges. The full incidence graph has a six-cycle with three pendant coordinate leaves, hence satisfies the hypothesis. For T all labels, the latter three types pin p,q,r,x,y,z. The active graph has a perfect matching of size three. The monochromatic cycle has row-factor ratio, up to sign,

    (t_b-t_p)(t_c-t_q)(t_a-t_r) /
    [(t_a-t_p)(t_b-t_q)(t_c-t_r)],

which is not one up to sign. Thus d=9, c=3, nu=3, g=9. Two independent residual directions for every support span both ports, so rho=9 and N=12-9=3. The full-space potential is 12+9-18=3.

This is outside E6's nonmonochromatic restriction. The three monochromatic supports also force a cycle in any attempted join tree: each of a,b,c occurs in precisely two of those supports in the monochromatic subfamily, forcing three distinct adjacency edges. Thus the hereditary join-tree condition of the G6 forest result fails.

Negative example. Replace the three distinct third anchors p,q,r by one common p, pin p with a different-owner truncated binary, and select the three monochromatic constraints. On a,b,c the alternating ratio telescopes to one. The compressed equations have rank two although the active term graph has a perfect matching of size three: after pinning p, the three pairwise equations enforce the same proportionality around the triangle, and two are independent. The pre-deletion incidence graph is not a cactus. Merely checking the graph AFTER deleting inactive components would admit this false matching certificate. Therefore the pre-deletion condition and the irreducible-factor argument are substantive, not cosmetic. This falsifies a proposed stronger oracle, not the general potential conjecture.

## 8. Input recognition and original Jacobian scope

There is a direct recognizable class of original rank-two completion instances. Choose two anchor rows p_0,q_0 and owner columns whose neighbor sets are {p_0,q_0} union A_i, with |A_i|>=2 and A_i partitioning the other rows Omega. All remaining columns have degree at most three. The anchors have generically independent row vectors; projecting the row moment kernel to Omega is an isomorphism. Consequently owner relation spaces become coordinate spaces, and degree-three residual spaces are exactly the projected affine circuits above (normalize each row vector to (1,t_v), absorbing nonzero coordinate scalars). Degree at most two contributes no column stress. Enumerating all anchor pairs, identifying degree-at-least-four owner columns, testing the partition, and checking the stated cactus condition is polynomial in the explicit bipartite input. The original Jacobian rank is the number of observations minus N by the usual row/column stress equations. The positive example has eleven rows, fourteen columns, 49 observations and rank 46: the two owner columns contribute 8+5 observations, the twelve residual columns 36.

More general common-neighbor saturation can feed this oracle when its quotient and offset have already been justified; no general quotient-formation theorem is claimed. Unowned coordinates, unrestricted monochromatic incidence, and arbitrary non-coordinate relation carriers are not covered. The theorem does not solve general CSP-0003, general PIT, or P versus NP. It supplies a certificate removing the formation and evaluation of a rational-function matrix on a strictly new structural class. It does not claim that generic representability is unnecessary on all instances.

## 9. Provenance and review

The nonmonochromatic reduction and component witness derive from [E6, supplement, pinned f4777f9](https://github.com/ymkaddur/computer-science-problems/blob/f4777f9be63eb28cd9f6709745d29a7cf96e94b1/papers/gain_quotients_rank_two_completion/supplement_relation_spaces_signed_cycles.tex). Compare [G6 affine forest, pinned d827da5](https://github.com/ymkaddur/computer-science-problems/blob/d827da5954388f6ee465ddbfe3c109197e6150a3/research_programs/csp0003_coordinate_root_quotient/forest_interface_potential.md): its hereditary join-tree oracle allows other owner/forest patterns, including unowned coordinates. Neither theorem implies the other. The new steps are the split-stable incidence condition, the uncancelled anchor factor on every compressed cycle, determinant factorization by independent alternating flips, and the cover witness including monochromatic triples. Rado's independent transversal theorem, Konig's bipartite matching theorem and integer submodular minimization are standard inputs, not new results.

Methodological transfer from the earlier total-positivity structural certificates: unlike a positive envelope, a support pattern alone does not determine an exact determinant sign or even nonvanishing. The shared-anchor falsifier here is the precise analogue of a false envelope certificate, and the factor argument repairs it on the certified class. This does not transfer total positivity itself to CSP-0003.

Self-review: repeated supports are deduplicated only in port equations; all labels enter the rank min formula. Parallel edges, zero rows, empty T, isolated coordinates, pinned cycles and balance obstructions are included. The proof uses the pre-deletion cactus at exactly the anchor step and the two-cycle restriction at exactly the heredity step. The proof is written, not independently peer reviewed or formally checked. Novelty is relative to the pinned predecessor results; comprehensive literature priority has not been established. No experiment, compiler, solver, script or model execution was used.

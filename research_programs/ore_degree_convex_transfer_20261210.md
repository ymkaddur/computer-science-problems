# Ore-degree strong edge colouring: convexity transfer and its boundary

10 December 2026. A source transfer and written proof under human research direction, AI-assisted. Priority of consequences not established; no independent formal verification or code execution.

## 1. New external question and exact source

Eshal Adnan and Runze Wang, [Strong edge coloring of bipartite graphs with restricted Ore-degree, arXiv:2612.15484v1](https://arxiv.org/html/2612.15484v1), submitted 9 December 2026 at 18:57:54 UTC. Conjecture 1.1 asks whether every finite simple bipartite graph G with at least one edge satisfies

    chi'_s(G) <= floor(theta(G)^2/4),
    theta(G)=max_(ab in E)(d(a)+d(b)).

Strong edge colouring partitions the edges into induced matchings; it differs from ordinary edge colouring, list edge colouring and total colouring. In the source the fractional and asymptotic versions are proved in Theorem 1.2 and the S_(1,1,3)-free subclass in Theorem 1.3. The known sharp example is a complete bipartite graph with its two part sizes as equal as possible at given theta. The exact general integer question is left open.

Write W_A=max_(x in A) sum_(b in N(x)) d(b). Section 2's weighted column lemma selects the first A-neighbor of each b in an order of A. Greedy colouring of this column with integer demands w_b needs at most max_x sum_(b in N(x)) w_b colours: a conflicting previously assigned edge must use a distinct b-neighbor of x. The uniform ordering gives first-neighbor probability 1/d(b); taking demand d(b) cancels that probability. This proves fractional index <= W_A. The two Local Lemma stages in Section 2.2 balance column eligibility and load with a quantitative rounding error; they do not prove zero rounding error. Section 3 instead uses local inclusion of neighborhoods and deletion of a vertex in the induced-forbidden-tree class. These proof bodies, not just the abstract, are the source for this transfer.

## 2. An exact route on convex bipartite graphs

The needed perfectness mechanism is already known: Yu et al. showed that the square of the line graph of a convex bipartite graph is a cocomparability graph; see [Klemz and Rote, Algorithmica 84 (2022), 1064–1080](https://doi.org/10.1007/s00453-021-00904-w), Section 6 and reference [27]. Their Section 2 gives the induced-matching recursion with the same two endpoint inequalities used below. In particular Adnan–Wang's fractional bound and this older perfectness theorem already imply the exact integer Ore bound for convex bipartite graphs. We do not claim the cocomparability theorem as new. Here is a direct constructive transfer that also gives a weighted bound and a precise falsifier of the extension to tree-convex neighborhoods.

Let A be linearly ordered so every nonempty N(b), b in B, is an interval [l_b,r_b] of A. For edges e=(x,b), f=(y,c), put

    e < f  iff  r_b<y and x<l_c.

**Theorem 1.** This is a strict partial order whose comparability graph is the complement of the edge-conflict graph. If each edge e has a nonnegative integer demand w(e), one can assign w(e) distinct colours to e, with disjoint colour sets on conflicting edges, using at most

    max_(x in A) sum_(b in N(x)) sum_(y in N(b)) w(y,b)            (1)

colours. In the unit-demand case this is W_A and is at most floor(theta^2/4).

*Proof.* The relation implies x<y because x<=r_b<y. If e<f<g=(z,d), then r_b<y<z and x<y<l_d, proving transitivity. For two edges with x<y, nonconflict means both x not in N(c) and y not in N(b), as well as distinct endpoints. By interval membership x<=r_c and y>=l_b, these conditions are exactly x<l_c and r_b<y. Equal A-endpoints always conflict. Thus incomparability equals conflict.

In any antichain of edges, the intervals belonging to their B-endpoints intersect pairwise: a conflicting pair shares an endpoint or has an edge between its endpoints, and either circumstance gives a point in the intersection of the intervals. Finite intervals on one line have a common point x. The sum of demands in the antichain is therefore at most (1).

Replace each edge of positive demand by w(e) mutually incomparable copies, with the original strict order between copies of different comparable edges. The maximum antichain size of this finite poset equals the maximum total demand of an original antichain. Dilworth's chain partition theorem gives a partition into that many chains. A chain contains at most one copy of any edge, and its distinct edges are pairwise nonconflicting. Assign one colour per chain. This realizes all demands and proves the bound. For unit demands, each b in N(x) has degree <=theta-d(x), so W_A<=max_x d(x)(theta-d(x))<=floor(theta^2/4). QED.

The bound need not equal the exact optimum: for example two length-two neighborhoods [1,2], [2,3] have a common point 2, but the outermost edges at 1 and 3 need not conflict. The width of the edge poset, not the maximum neighborhood load, gives the exact optimum. The unweighted optimum can be constructed by a standard bipartite matching reduction for minimum chain partition on the edge poset. With m explicit edges and the interval order supplied, forming comparabilities costs O(m^2) endpoint comparisons, so this is polynomial in the explicit graph size. A compact interval representation may be exponentially smaller than an encoding of a supplied arbitrary weight per edge in other models; no bound sublinear in the actual edge output is claimed. Cloning weighted demands is pseudo-polynomial in the weight magnitudes, not a polynomial-bit algorithm for binary-encoded demands. This statement concerns existence with an explicit finite colour set.

**Boundary (tree-convexity is insufficient for this order argument).** Let A be the vertices of a star with centre c and five leaves labelled 0,...,4 cyclically. For five B-vertices b_i prescribe N(b_i)={c,i,i+1 mod 5}. Each neighborhood is a subtree and all have a common vertex. Yet the conflict graph induced on the five edges (i,b_i) is exactly the five-cycle: two such edges conflict precisely for cyclically adjacent indices. This is an induced odd hole, so the conflict graph is not perfect (the subgraph has clique number 2 and chromatic number 3). The interval-chain proof cannot be generalized solely using a common-intersection property on subtrees. This is not a counterexample to the Ore-degree conjecture.

## 3. Disposition

This supplies a scoped, exact derivation from old convex-graph structure to the new Ore-degree target, not a resolution of the full conjecture or a novelty claim for the convex subclass. The weighted local bound follows by the written antichain argument. The tree-convex example identifies a real obstruction to the suggested generalization. The next question is whether an integral column schedule, or another order/certificate, can account for the conflict graph of arbitrary bipartite graphs without assuming perfectness or paying the fractional rounding error. Candidate for deduplication against existing ordinary and strong colouring problems; no canonical admission here. No graph, colouring, matching, or proof verifier was computed.

# One-dimensional interfaces: potential exactness on affine forests of unbounded dimension

10 December 2026. **WORKING_PROOF.** Written mathematics; independent mathematical review, formalization, and full priority assessment pending.

## 1. Statement and relation to the previous frontier

Use the coloured coordinate-root quotient of [WN] and the notation of [AC]. In particular V=F^Omega with F=Q(t_a:a in Omega), disjoint owner coordinate sets A_i, and residual labelled lines Fx_r whose full triple supports S_r are inside Omega. Owner coefficient directions are xi_i=(1,s_i), and residual line directions (1,u_r) are all independently generic over F.

For distinct triple supports join two when they intersect in at least two coordinates. Assume each connected component is a clique. Call the unions of these components the clusters. The bipartite graph with cluster nodes and shared-coordinate nodes (a coordinate occurring in at least two clusters) is assumed to be a forest. There is **no bound on the number of clusters in a component, on the number or size of owners, or on the number of unowned shared coordinates**. Distinct residual labels may repeat a triple.

**Theorem A.** Under these hypotheses, generic tensor nullity equals the potential and the generic rank of the coloured residual matrix is computable by a deterministic polynomial-bit algorithm on the incidence input. This extends [AC, Theorem 3], which was limited to three clusters per forest component and hence quotient dimension at most four. The generic dimension of a tree component of b full moment planes is b+1, and b is unrestricted here.

The result uses two mechanisms. A line separator has a two-dimensional tensor interface. Its rank-one direction is either an original owner direction or a genuinely variable direction whose private variables are confined to its subtree. The latter directions cannot coincide across a cut. When both sides transmit the same owner direction, a witness for potential exactness is constructed by enlarging just that owner on each side.

No global representation conjecture or symbolic rank oracle on an unbounded-size matrix is assumed. The hypotheses are sufficient, not claimed necessary for CSP-0003.

## 2. A class closed under the needed quotients

We work first with a more general finite tree of bags. Each bag is a vector space of dimension zero, one or two. In a two-dimensional bag the labelled nonzero coordinate lines are represented by (1,t_a), for distinct labels a, with independent t_a. In a one-dimensional bag all nonzero coordinate lines coincide. Each tree edge identifies a line at both endpoints carrying the same label a, by any nonzero scalar identification. Zero-dimensional identifications are treated as deleted edges. For each label, its occurrences form a connected subtree, with all edges of that occurrence subtree carrying that label. Owner i is the sum of local spans of an arbitrary subset of coordinate lines in every bag; here local memberships need not be disjoint or consistent between bags. The same coefficient s_i is used wherever the owner occurs.

The ambient space is the direct sum of the bags modulo their edge identifications. Since the graph is a tree, attaching a leaf bag embeds it and all preceding bags, with intersection exactly the edge line. By induction on the tree this construction embeds every bag and, for every edge cut, the two aggregate spaces have intersection precisely the separator line. The same facts hold for the two pieces separately.

Quotient this space by any coordinate line in one bag. The images of all bags give a tree presentation of the quotient: a bag containing that line is quotiented by it, others are unchanged; an edge line that maps to zero is removed. To verify the presentation, impose the additional zero relation on the direct-sum presentation and propagate it through edge identifications of the killed line. A new propagation to a neighbour is necessary exactly when a local separator has been killed. This follows also by attaching leaves: quotienting a sum amalgamated along a line by a line in one summand kills that separator in the other summand if and only if the two lines coincide. Thus the original colimit modulo the line is the colimit of the resulting bag quotients. In particular, no relation between remaining bags other than the images of their edge identifications is introduced. Every two-dimensional bag that survives as two-dimensional has its original coordinate lines; a collapsed plane has dimension one, where surviving line scalings are irrelevant. A killed label is killed at every occurrence because all its copies are identified along its occurrence subtree. The occurrence condition on surviving labels is retained. The owner images are again sums of the images of their local spans.

This class is also closed under enlarging a single owner by a coordinate line at a boundary bag: merely add that label to its local membership there. Both closure operations preserve the upper bound on the number of bags. This enlarged class is only used for induction and does not change the original disjoint-owner model of Theorem A.

## 3. Exact interface information

Work over the rational-function field K=F(s_i:i in I), where all s_i are independent. In an edge cut with separator L_a, let H_1 be the sum of U_{i,1} tensor xi_i on one side, with U_{i,1} its local owner subspace. The transmitted space

\[
D_{1,a}=\{\eta\in K^2:\ell_a\otimes\eta\in H_1\}
\]

is independent of the choice of nonzero generator ell_a of L_a. It has dimension 0, 1 or 2.

**Interface lemma.** A one-dimensional transmitted space is either K xi_i for some owner i, or a line of finite slope theta with theta a rational function transcendental over Q(s_i:i in I,t_a). In the second case the private t-variables used by theta occur only in this side of the cut. In particular, for opposite sides of a cut, two rank-one transmitted spaces are equal only when they are the same original owner direction.

Proof: first observe that the only coordinate label appearing on both sides of any edge cut is the edge label. This follows from the connected-occurrence condition. The actual scalar identifications between bags may be ignored in evaluating coefficient directions: multiplying a separator generator by a nonzero scalar does not change D. Ranks of the tensor images use only subspaces, their line intersections and dimensions. Hence the coefficient-direction calculations below use only the variables at the labelled coordinate lines of the relevant subtree.

Root the subtree at the bag adjacent to the cut. Every child contributes precisely its transmitted subspace at its edge line. Indeed, if a sum of the child image spaces plus the local image lies in the root bag tensor K^2, then on projecting modulo the root bag the different child sides have independent images (the tree presentation); each child contribution is therefore already in its separator tensor K^2. The root-bag intersection of the total image is exactly the sum of the local contributions and these child interface contributions.

Inductively each child message has one of the four types: zero, full, a named owner line, or a line of variable slope. The private coordinate variables of different children are disjoint, and disjoint from the root-bag variables. They may share the edge variable with the root bag. A nonconstant rational function in one such private variable set is transcendental over the field of the root-bag variables and all s_i; the variable slopes from distinct children are algebraically independent over that field. For example, independence follows successively by regarding each child's private variables as algebraically independent over the field generated by all the other private variables. This justifies replacing incoming variable slopes by fresh indeterminates in the local calculation.

If the bag is one-dimensional, its transmitted direction is simply the sum of all these coefficient subspaces and the direct owner directions. A one-dimensional sum must consist of identical nonzero lines, giving either a named direction or a single variable direction; distinct variables and named directions cannot be equal. The zero-dimensional case is trivial.

In a plane bag, collect at each distinct coordinate a the total direction space D_a (zero, a line or full). Local owner spans are accounted for by their generating labelled coordinate lines. Write x for the boundary coordinate.

If D_x is already a line or full, any rank-one output is exactly that line, so the assertion follows. Suppose D_x=0. If there are two full directions at distinct other coordinates, the target V_bag tensor K^2 is filled. If there is exactly one full direction at a, quotient by the square of that coordinate line: the image of every other coordinate is a nonzero vector in the resulting one-dimensional spatial space. The interface at x is therefore exactly the span of the other directions. Thus any rank-one result is one of their directions.

It remains that every nonzero D_a is a single line. If some slope occurs at two distinct coordinates, the image includes V_bag tensor that line. Quotient by it; each remaining different direction projects onto its spatial coordinate line. If at least two different spatial coordinates contribute, the quotient is full and the entire image is full. If just one contributes at b, the interface at x (which is different from b) consists precisely of the repeated direction. If none contributes, the interface is again the repeated direction.

Otherwise each nonzero coordinate carries a distinct direction. At most two occupied coordinates give zero interface at the unoccupied x: if there are two, their coordinate vectors form a basis, x has both coordinates nonzero in that basis, and the two directions have zero intersection. If exactly three coordinates contribute, their three tensors are independent (use the first two spatial vectors as a basis and the three distinct coefficient lines). Their image is a hyperplane. Its annihilator is a nondegenerate bilinear form on the two planes: a rank-one bilinear form would vanish on at most one spatial line and one coefficient line and cannot vanish on all three pairs of distinct lines. The annihilator defines an invertible projective map sending the three occupied coordinate lines to their three coefficient directions and the boundary line to the transmitted line. Its value at x is nonconstant as a function of one occupied coordinate parameter with the other two and the three slopes fixed. To see this, fix the projective coordinates of two of the occupied lines and their images to 0 and infinity. The map then has the form z -> c z in these projective coordinates, and its multiplier c is the fixed third image divided by the variable third spatial coordinate. The distinct boundary line has finite nonzero coordinate under this normalization, so the output varies. As incoming variable slopes are algebraically independent of the root-bag coordinate variables, this is a genuinely nonconstant rational function of the private variables of the cut, over Q(s_i,t_x). It cannot be identically the vertical line. If at least four occupied coordinates have distinct slopes, their tensors span the four-dimensional target generically: specializing the first two spatial points to one point and the next two to a distinct point yields two independent coefficient directions at each of these two points. This exhibits a nonzero determinant polynomial, so it remains nonzero generically. The interface is then full.

This exhausts the cases, proves the claimed finite-slope classification, and proves the cut statement by induction. For the last assertion of the lemma, the intersection of the two rational-function fields of opposite sides over the common field Q(s_i,t_a) is just that common field, since their private variable sets are disjoint. A variable slope cannot belong to it. Equal named slopes have the same owner because the s_i are independent. □

## 4. Potential gluing, including coincident owner directions

For an arrangement of owner subspaces U_i in V write

\[
N=\sum_i\dim U_i-\dim H,\quad
H=\sum_i U_i\otimes\xi_i,\qquad
P=\max_{Z\le V}\left(\sum_i\dim(Z\cap U_i)-2\dim Z\right).
\]

Always P<=N, by restricting the map to the intersections. The two sides of an edge cut are V_1,V_2, with common line L. Let U_{i,j} be the owner subspaces on side j, and U_i=U_{i,1}+U_{i,2}. Write H_j, N_j, P_j for their quantities, D_j=H_j intersect (L tensor K^2), d_j=dim D_j, d_12=dim(D_1 intersect D_2), and c for the number of owners whose subspaces on both sides contain L. We use D_j for the corresponding coefficient space as well. Since H_1 intersect H_2=D_1 intersect D_2,

\[
N=N_1+N_2+d_{12}-c. \tag{4.1}
\]

The following constrained potential identity will be useful. If both the side arrangement and its quotient by L have exact potential, then

\[
\max_{Z_j\supseteq L} f_j(Z_j)=N_j+d_j-2,\qquad
f_j(Z)=\sum_i\dim(Z\cap U_{i,j})-2\dim Z. \tag{4.2}
\]

Indeed, put c_j=sum_i dim(U_{i,j} intersect L). The quotient owner domain loses c_j dimensions, the image loses d_j, and therefore its nullity is N_j+d_j-c_j. Its potential is max over Z_j containing L of f_j(Z_j)+2-c_j, using the modular law. Exactness in the quotient gives (4.2).

**Theorem B.** Every arrangement in the tree-of-bags class of §2 satisfies N=P.

Use induction on the number of bags. A single bag of dimension at most two is exact: the only nonzero subspaces are lines and, in dimension two, the whole plane. Two whole-plane members fill the target; with one whole plane the remaining lines have rank equal to their spatial span modulo its image; with no whole plane the rank is that of the union of two line matroids, by expansion in the independent s_i. In each case the potential is attained respectively at the whole plane, the span of the remaining lines, or the largest among zero, a parallel line, and the plane. These claims include the one- and zero-dimensional cases. See [AC, §3] for the explicit formulas. A forest of disconnected pieces is exact by summing potential maximizers, since the owner spaces and image split.

For a nontrivial tree cut an edge. Both sides, both quotients by L, and the two side arrangements obtained by enlarging a chosen owner by L, have fewer bags and satisfy §2. Induction therefore gives exact potential for all of them. There are three cases.

1. If D_1+D_2 has dimension two, take the constrained maximizers in (4.2) on both sides and Z=Z_1+Z_2. Both contain L. Each global intersection contains the sum of the corresponding side intersections, and exactly c dimensions are lost from these sums by their overlaps on L. The dimension of Z is dim Z_1+dim Z_2-1. Thus

\[
f(Z)\ge N_1+N_2+d_1+d_2-2-c=N_1+N_2+d_{12}-c=N.
\]

2. If dim(D_1+D_2)<=1 and d_12-c<=0, take unconstrained maximizers Z_j. Neither contains L, because d_j<2 and (4.2) would then give value <N_j. In particular Z_1 intersect Z_2=0. The direct sums of their owner intersections are contained in the global intersections, so f(Z_1+Z_2)>=N_1+N_2>=N.

3. The only remaining case is D_1=D_2 a line and c=0. By the interface lemma their common line is xi_i for some owner i. On each side lacking L in U_{i,j}, enlarge that owner by L. The tensor image does not change (it already contains L tensor xi_i); the domain dimension and nullity increase by one. The enlarged arrangement is exact by induction. A maximizing subspace Z_j for it must have original f_j(Z_j)=N_j and gain exactly one in the i-intersection, since adding a line can raise any intersection dimension by at most one. By (4.2), Z_j misses L. Hence there exists z_j=u_j+ell with z_j in Z_j, u_j in U_{i,j}, and fixed nonzero ell in L, after scaling z_j. In particular z_j is not in U_{i,j}. On a side already containing L in U_{i,j}, simply choose an original maximizer Z_j, also missing L. There is at least one lacking side because c=0.

The sum Z=Z_1 direct sum Z_2 contains an additional vector in the i-intersection beyond the direct sum of the two side intersections. If both sides lacked L, use z_1-z_2=u_1-u_2. If only one lacked L, use its z_j, since the other owner subspace contains ell. In either case nonmembership in the direct sum of the original intersections follows by the unique decomposition in Z_1 direct sum Z_2 and the fact z_j is not in U_{i,j} on a lacking side. Thus f(Z)>=N_1+N_2+1=N.

In each case P>=N, and the universal reverse inequality finishes the induction. □

The coincident-owner case is essential: merely adding the two constrained maxima would lose a dimension here. Treating every rank-one interface as a named colour would also be incorrect, as the three-pair projective construction in §3 shows. The proof does not assume owner direction is equivalent to membership of L in the local owner subspace.

## 5. Effective rank oracle without large rational functions

For a fixed arrangement in this class, traverse its tree bottom-up. For every bag compute the local image B obtained by adding its direct generators to the incoming child interfaces. On a plane bag there are four target rows; on a line bag, two. A full interface contributes the two coefficient basis vectors at its separator. A named line uses the corresponding s_i. A variable line is represented by (1,theta_j) with a fresh formal variable for that child, valid by the private-variable independence established in §3. Only these local indeterminates, the t_a of that bag, and relevant owner slopes occur in this local computation.

Rank of B and dimension of the outgoing intersection with the parent separator square follow by taking ranks before and after adjoining its two generators. If this intersection is a line, check whether adjoining the separator tensored with any named direction changes the rank. If one does not change rank, send its owner name; otherwise send the variable tag (the interface lemma proves it is genuinely variable). In a one-dimensional bag use any generator; nonzero scalar changes of coordinates have no effect. Thus no rational expression for a variable slope is ever formed, transmitted, or expanded.

If child image ranks are R_j and their interface dimensions d_j, the image rank on the whole subtree is exactly

\[
R_{\rm subtree}=\sum_j(R_j-d_j)+\dim B .
\]

This is the dimension formula for the projection outside the root bag: each child contributes an independent projected space with kernel its interface, and the image inside the root bag is B. At the root no outgoing message is needed. Ranks add between forest components.

Each local rank test has at most four rows, entries of total degree at most two with integer coefficients of constant magnitude in the named variables or the fresh variables. Enumerating all minors up to order four, expanding their at most 4! terms, and testing coefficient cancellation is polynomial in the explicitly supplied number of local columns and variable-label bit length. This is a fixed-size determinant test, not an unrestricted polynomial-identity-testing assumption. Enumerating the named colours for each outgoing line remains polynomial even if their number grows. The bottom-up traversal, root choice, forest construction and incidence lists use polynomial time and space. This charges rank formation as well as comparison. The algorithm outputs rank, not symbolic bases of the entire image.

## 6. Application to all residual-span quotients

For every subset T of residual labels, let W_T be its affine-circuit span. Within each nonempty selected part of a clique cluster, each selected triple meets every other in at least two coordinates. As in [AC, §2], the span is the entire zero-moment space on the union of the selected supports: for |B intersect B'|>=2 the spaces U_B+U_B' equal U_{B union B'}, by dimension. The corresponding quotient of F^B is the moment plane sending e_a to (1,t_a).

The quotient V/W_T is obtained from the direct sum of these planes by identifying the shared coordinate vectors (and taking a separate line for every coordinate not in a selected support). This follows by first presenting V as the sum of coordinate spaces on the selected unions, identifying duplicate coordinate vectors, then taking the quotient by the zero-moment spans. The selected incidence graph is a subforest of the original cluster/shared-coordinate graph; split each shared-coordinate star into a tree of cluster-cluster edges labelled by that coordinate. All its occurrences are connected by edges of that label. The bag presentation meets §2 exactly. Its dimension equals two per selected cluster minus one per tree edge, plus the number of unused coordinates. The owner images are the sums of their local generators on these coordinates. Therefore Theorem B gives owner potential exactness in every such quotient, and §5 gives its owner image rank R(T) by a polynomial-bit oracle.

Let h be the total owner dimension before taking the quotient, equal to the number of owned coordinates by disjointness. The owner tensor map before quotient is injective. For each residual line label r use the two ports [x_r tensor (1,0)] and [x_r tensor (0,1)] modulo the owner tensor image. Their span rank on a subset T is

\[
g(T)=2\dim W_T-h+R(T).
\]

It is submodular because it is a linear rank on the union of pairs of ports. The generic residual rank is min_T(q-|T|+g(T)), q the number of residual labels, by the independent-slope exterior expansion and Rado's independent-transversal theorem. The formula remains valid for zero ports, duplicates and the empty subset. Integer submodular minimization yields the rank deterministically in polynomial bit complexity, since the query values are polynomially bounded integers and every value query is now polynomial. As in [AC, §5], quotient exactness for every T gives equality of the constrained potential and nullity terms and hence equality for the full coloured residual arrangement. This proves Theorem A.

Recognition: use pairwise intersections of distinct support triples, their connected components and the clique condition, then the cluster/shared-coordinate forest test. All are polynomial in the incidence size; this algorithm need not enumerate all subsets T. Every queried subset inherits the hypotheses. The number of owner labels is explicit in the input; all local determinant variables have polynomial-size labels and the integer rank values have logarithmic bit length. Standard deterministic polynomial-value-oracle submodular minimization suffices. The common-neighbour reduction and its potential/nullity shift for the original completion graph are those of [WN], not part of a new general formation theorem.

## 7. A hereditary join-tree extension, including truncated circuits

The clique assumption in Theorem A is only one way of guaranteeing a suitable tree presentation for *every* selected subset T. A different sufficient hypothesis comes from hypergraph acyclicity. It also removes the restriction to full residual triple supports.

Let the surviving coordinate set be Omega contained in the original row set. For a residual original triple r={a,b,c}, let x_r be its affine-circuit vector restricted to Omega, with coefficients as in [AC, §1]. Its surviving support S_r can have cardinality zero, one, two or three. The ground field now includes the t-variables of all original rows, including those outside Omega. Form the hypergraph on Omega with the distinct nonempty S_r as hyperedges (multiplicities of labels r are kept for the rank formula, but ignored for the hypergraph recognition). Assume this hypergraph is beta-acyclic: every subfamily of its hyperedges admits a join tree, a tree of hyperedges in which the hyperedges containing any fixed coordinate form a connected subtree. Empty separators are allowed between disconnected parts.

**Theorem C (hereditary join trees).** Under this hypothesis the same deterministic polynomial-bit residual rank oracle and potential-nullity equality hold, for arbitrary numbers and dimensions of disjoint owner blocks and arbitrary numbers of full or truncated residual triples. Here the residual potential uses the labelled line contribution |{r:x_r in Z}|, as in [WN, §9.11]; a zero residual vector contributes the constant one to this formula and one to q-rho, or equivalently may be removed from both after charging that shift.

Fix T. Remove zero residual vectors for the purpose of constructing W_T, and make a join tree on the distinct remaining supports. For each support node start with its coordinate space. Impose the equalities of common coordinate generators at every join-tree edge, and then the relations x_r=0 at the support nodes for all selected labels. This presents V/W_T on the union of the supports: by the running-intersection property every occurrence of a coordinate is identified with every other occurrence, and no relation between different coordinates has yet been imposed before adding the x_r relations. The unused coordinates give separate free lines.

Contract every tree edge whose separator has cardinality at least two. Consider a resulting connected bag of supports. There are two possibilities if it contains such an edge.

- If it contains a full triple, all full triples in that bag are connected by two-or-more-coordinate overlaps. A path through supports of size two can only carry the same pair until it reaches another full triple. Every binary support in the bag is contained in the union of the full triples. The full affine circuits thus span the entire zero-moment space on the union of the full triples, by the dimension identity U_B+U_B'=U_{B union B'} for |B intersect B'|>=2. Before imposing the binary relations the quotient is the usual two-dimensional moment plane, with every coordinate a mapping to (1,t_a).
- If it contains no full triple, all supports in the bag are the same pair {a,b}; two-element supports joined by an edge of size at least two must be equal. After imposing one or more binary relations, the bag quotient is of dimension at most one.

A single uncontracted support of size three or two is handled by the corresponding case, and a singleton imposes its nonzero relation on its sole coordinate, giving a zero-dimensional bag.

The binary relation in a full-triple bag is especially simple. For a selected original triple {a,b,c} with a,b in Omega and c outside Omega, the truncated relation is

\[
(t_b-t_c)e_a+(t_c-t_a)e_b=0.
\]

Its image in the moment plane is

\[
(t_b-t_a)(1,t_c).
\tag{7.1}
\]

Thus all binary relations in such a bag with the same missing anchor c kill exactly one line; two distinct missing anchors kill the whole plane. With just one anchor, every surviving coordinate line (1,t_a) remains nonzero in the resulting one-dimensional bag, since a is in Omega and c is not. In a binary-only bag the first relation also leaves both coordinate generators nonzero and collinear; two relations with different anchors are independent because their determinant is, up to sign, (t_b-t_a)(t_c-t_d). Hence the dimension-zero/one decision for all these bags is purely an incidence/anchor-label decision. No symbolic quotient bases are needed.

Every remaining tree edge has a separator of size zero or one in the original coordinates. If it is empty, disconnect it. If the single coordinate at either endpoint has become zero in its local quotient, kill its copy at the other endpoint; repeat this propagation until no further coordinate is killed. At each step a bag dimension decreases, so termination takes at most twice the number of bags (one may also delete already zero separators without counting them as dimension-decreasing steps). A surviving plane is still a full original moment plane; killing one of its lines reduces it to a line, and killing a nonzero line in a line bag gives the zero bag. Delete zero separators. The remaining nonzero identifications give exactly the tree-of-bags class of §2. To see exactness of this presentation, note that imposing a zero coordinate on one side of an edge forces the same zero at the other side, and these are all the relations propagated by that edge. Once both surviving edge lines are nonzero, gluing along them embeds both pieces. This is the leaf argument of §2, now applied to the already quotiented bags. A nonzero label's occurrences remain connected: the only edges crossing between two pieces containing that label are labelled by it, by running intersection, and none of those edges can have been deleted unless that label is zero everywhere.

This construction uses external t_c only to determine whether two anchor labels agree, or in nonzero scalar identifications between surviving lines. The latter scalars do not affect any tensor interface direction. The only two-dimensional bags that survive have their original independent inside-Omega coordinate variables. Thus the independence argument of §3 is still valid, including when many binary relations in different bags share one external anchor. The owner images are generated by the surviving local coordinate lines; a zero coordinate contributes nothing. Theorem B applies to these images for each T. The dimension of V/W_T is the sum of the surviving bag dimensions minus the number of nonzero gluing edges, plus the unused-coordinate dimension. The rank oracle of §5 computes R(T). As in §6, Rado's theorem and submodular minimization give the exact residual rank, and the termwise quotient equality gives the potential formula. All steps are polynomial in the explicit support lists and owner labels.

For completeness, a join tree can be formed deterministically in polynomial time without enumerating trees. Use the complete graph on the selected distinct supports with edge weight |S intersect S'|, and find a maximum-weight spanning tree. For each coordinate a occurring in n_a supports, the edges of any tree with both endpoints containing a number at most n_a-1. Thus the total weight of any tree is at most sum_a(n_a-1). A join tree attains equality. Conversely a tree attaining equality has a connected induced subtree for every a, hence is a join tree. Existence for each T is guaranteed by beta-acyclicity; a maximum spanning tree attains the upper bound. Beta-acyclicity itself is polynomial-time recognizable by the classical hypergraph recognition theorem (equivalently, the incidence graph is chordal bipartite). We use this established recognition theorem, not an exponential test of every subfamily. A supplied order of supports in which the occurrences of every coordinate are consecutive is an even simpler sufficient and polynomially checkable certificate: every subfamily inherits the join path by deleting nodes from that order and linking consecutive retained nodes.

Examples and boundaries:
- The three full supports 123,234,345 have a join path with consecutive occurrences, inherited by every subfamily. Their two-overlap graph is connected but not a clique. Arbitrarily many such chains may be joined at singleton separators, retaining the consecutive-occurrence property. This lies beyond the clique-based hypothesis of Theorem A.
- In the same example add a binary relation on {2,3} with an outside anchor c. It maps to (1,t_c) times a unit in the selected full-cluster moment plane, which then becomes one-dimensional. Adding a second relation on that pair with another anchor d makes it zero-dimensional. Both cases are handled by the exact incidence test (7.1). They distinguish the anchor labels without computing large rational functions.
- A join tree for the *whole* support family is not in general a certificate for every selected subset. For arbitrary hypergraphs, alpha-acyclicity alone is not hereditary. Here beta-acyclicity (or the explicit join-path certificate) is sufficient; this theorem does not claim that every alpha-acyclic triple hypergraph has the needed hereditary moment quotients. The preceding clique/forest criterion is a complementary sufficient condition; for example, the four triples on a four-element set need not admit a join tree but are covered as one affine cluster.
- The general case of cyclic join separators remains open. E6's binary gain-graph oracle handles some cyclic cases outside this sufficient hypothesis.

This extension applies the join-tree principle from acyclic conjunctive queries to a different algebraic object, the tensor image of a moment quotient with shared owner slopes. It requires the exact two-moment relation and the variable-vs-named direction gluing theorem, not just the existence of a tree decomposition.

## 8. Exact example beyond the dimension-four boundary

Take x_0,...,x_4 unowned, and twelve private coordinates a_{j,k}, 1<=j<=4, 1<=k<=3. Each cluster consists of the triples {x_{j-1},x_j,a_{j,k}}, each repeated twice with independent residual labels. The 17 surviving coordinates form a chain of four clusters with three unowned separator coordinates. Give the three private coordinates in cluster j the distinct owners j,j+1,j+2, cyclically modulo five, with indices 1,...,5. The five owner sizes are 2,2,3,3,2. Thus h=12, q=24, and all distinct supports within a cluster form a clique; the intersection graph of the clusters through shared coordinates is a tree.

For T equal to all 24 labels, W_T has dimension 12, since each cluster contributes its three-dimensional zero-moment space and the quotient has dimension 4*2-3=5. Each local owner image has rank three; at a boundary with no incoming message its interface is a variable line by the three-pair calculation. Rooting at the fourth cluster, the first contributes rank 3 and sends dimension 1. The next bag receives that variable direction at its left boundary, with three distinct named directions at distinct other coordinates. Its local image is full of rank 4; it sends a full interface. Each subsequent bag with this full interface and three distinct named directions also fills its target. Hence

\[
R(T)=3+(4-1)+(4-2)+(4-2)=10 .
\]

As an independent check, the annihilator of each local owner image is a one-dimensional space of nondegenerate bilinear forms. At a shared coordinate its restriction is a nonzero covector, whose kernel is the local variable transmitted line. The two neighbouring local restrictions have distinct kernels by independence of their private parameters, so equality of their restrictions forces both scalar multiples to be zero. Across the connected chain all local annihilators vanish, proving full rank 10 of the glued image directly.

The residual columns on the two repetitions of each support span both ports for that support, because their two slopes are independent and distinct. Thus the actual residual rank is g(T)=24-12+10=22, not merely an upper bound. Its nullity is 2. The full coordinate-space potential witness gives h+q-2*17=2, confirming exactness.

This occurs in the original matrix completion model: add three common coordinates p,q,r outside the 17, and use five exceptional columns with supports {p,q,r} union each owner set, together with the 24 residual triples. The pair intersections of exceptional supports are precisely the three common coordinates. Their section is a line, and its tensor square is saturated. The potential and nullity shift is 5-2=3. Thus there are 20 left vertices, 29 right vertices, 99 observed entries, and both the original potential and stress nullity equal 5; the Jacobian rank is 94. All numbers are hand derivations, not executed tests.

## 9. Boundary and relationship to other mechanisms

This is not a proof for arbitrary cycles of gluing between clusters. A cut with two independent spatial separator directions has a four-dimensional tensor interface; its rank-one and rank-two subspaces need not have the classification above. Theorem C replaces the clique condition by a hereditary join-tree hypothesis and covers truncated supports under that hypothesis. Arbitrary truncated supports and nonhereditary or cyclic quotients are still outside the proved general class. The binary gain-graph quotient of the concurrent [E6] works in another regime and is complementary. A future generalization should track exactly which higher-dimensional interfaces have a finite rank signature and a potential-witness composition law.

[FMW] Theorem 4.1 and Corollary 4.3 provide a relevant recent precedent: they compose integral tensor quotient groups across compatible 2- and 3-sums of regular matroids. Their quotient-of-direct-sum by a shared boundary relation motivates the presentation here. Their regular/TU hypotheses do not apply to a generic plane with four distinct points (it represents the nonbinary matroid U_(2,4)), nor do those results give the potential gluing inequality. Sections 3–4 above provide an independent vector-space interface law with generic private-variable separation and the coincident-owner potential witness. The boundary dimension and genericity are essential to this adaptation.

## References and provenance

- [AC] *Affine-cluster coloured rank for generic rank-two completion*, repository commit 50657f2071e23c4e9207e6fd376599aa5ea1ff15, §§2–7. Theorem 3 and its dimension bound are extended here.
- [WN] *Exact three-exception quotient formula with affine-motion correction*, repository commit 5a80b73b36a0da9336dcd548c4321f8349069e9b, §§9.10–9.12.
- [E6] *Gain-graph quotients and bounded ternary cores in rank-two matrix completion*, repository commit 98ee9be5c9f7fc5a6eda1f4db4c23b526a4fb45a, independent contemporaneous work.
- [FMW] Fu, Ma and Wang, *Integral Rigidity of Tensor Products of Regular Matroids*, arXiv:2612.14866v1, §§4.1–4.2 and Corollary 4.3.
- Brakensiek, Chen, Dhar and Zhang, *From Random to Explicit via Subspace Designs With Applications to Local Properties and Matroids*, arXiv:2510.13777v1, §5.
- Rado, *A theorem on independence relations*, Quarterly Journal of Mathematics 13 (1942), 83–89.
- Ronald Fagin, *Degrees of acyclicity for hypergraphs and relational database schemes*, Journal of the ACM 30 (1983), 514–550. Used for hereditary acyclicity and polynomial recognition; see also Zheng Luo, Wim Van den Broeck, Guy Van den Broeck and Yisu Remy Wang, *Algorithms for Optimizing Acyclic Queries*, ICDT 2026, DOI 10.4230/LIPIcs.ICDT.2026.17, Definitions 9–10 and Theorem 11 (the weight argument above is included explicitly).
- Schrijver, *A combinatorial algorithm minimizing submodular functions in strongly polynomial time*, Journal of Combinatorial Theory B 80 (2000), 346–355; Iwata, Fleischer and Fujishige, *A combinatorial strongly polynomial algorithm for minimizing submodular functions*, Journal of the ACM 48 (2001), 761–777.

AI-assisted original written research. No local mathematical execution, solver, proof assistant or benchmark. This note does not resolve CSP-0003 globally, establish unrestricted potential equality, or settle historical priority.

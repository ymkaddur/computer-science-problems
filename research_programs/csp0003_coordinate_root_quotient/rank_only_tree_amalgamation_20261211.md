# Rank-only tree amalgamation across distinct line interfaces

11 December 2026. Working proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. Contract and the new composition principle

Let K be an infinite field, U_i subspaces of a finite-dimensional K-space, and b>=1. Let y_i be independently generic b-vectors, one per section LABEL. Write

    r(J)=dim_K sum_{i in J} U_i,
    R=dim sum_i U_i tensor y_i,
    N=sum_i dim U_i-R,
    P=max_{Z} [sum_i dim(Z intersect U_i)-b dim Z].

All ranks with generic coefficients are over their rational-function field. Always P<=N, by restricting the tensor map to the intersections. The goal is to compute R and, where possible, prove N=P by a procedure using only r, without forming a representation of the U_i or their tensor images.

Partition the section labels into bags I_v at the vertices of a tree T. Put V_v=sum_{i in I_v} U_i. Different bags have disjoint section LABELS, even if they contain copies of equal subspaces. For an edge e=vw let I_{e,v}, I_{e,w} be the label sets on the two sides. Assume

    dim(span I_{e,v} intersect span I_{e,w})
       = dim(V_v intersect V_w) = l_e <= 1.                 (1)

Here span I means sum of its sections. The shared space L_e is therefore exactly V_v intersect V_w (possibly zero). We do not assume the different nonzero L_e incident with a bag are equal or independent, and do not assume any bound on bag dimension, number of incident edges, tree size or total number of multidimensional sections.

**Theorem.** Suppose each bag, augmented by b copies of every nonzero incident L_e (all with separate generic coefficient vectors), has at most b multidimensional relation carriers. Then there is a uniform deterministic polynomial-bit rank-only algorithm, with oracle r, for R and N; moreover P=N. Here polynomial complexity includes the explicit tree and bag lists, and the cost of the r oracle. Neither the separator lines, nor a common basis, nor coefficient-direction responses are required as formed objects.

There is an exact rank-only recognition and formation procedure for the tree given the bag partition (Section 2). A simple graph-derived partition is described there too. The theorem applies directly to original generic coordinate-section arrangements without common anchors, and to implicit light-span quotients whenever their rank table has already been established.

This extends the earlier one-dimensional common-boundary gluing law of A1 (all pieces sharing the SAME line) to a tree with different lines at each incidence and arbitrary local rank oracles. It differs from G6's affine-bag interface result: G6 permits repeated owner labels in different bags under a geometric independence lemma; here the labels partition, so coefficient-space transformations of separate branches are independent. Shared owner labels must not silently be copied into independently colored virtual owners.

## 2. Recognition without searching for an algebraic decomposition

For a fixed partition into bags, let w_vw=dim(V_v intersect V_w)=r(I_v)+r(I_w)-r(I_v union I_w). These weights are computable from r. On the complete graph of bag indices keep only edges with w_vw<=1. If the graph is disconnected, reject (zero-weight edges are allowed). Otherwise choose a maximum-weight spanning tree among the kept edges and test

    sum_v r(I_v)-sum_{e in T} w_e = r(all).                 (2)

The test is equivalent to existence of a tree satisfying (1) for THIS bag partition.

To prove this, for any tree, add its bags one at a time in a rooted order. Each new bag meets the span of earlier bags in at least its intersection with its parent. Thus the left side of (2) is at least r(all). If a tree satisfies (1), remove leaves successively: the leaf's intersection with every remaining collection is contained in its full-edge-cut interface and contains the intersection with its parent, so it is exactly that interface. Equality follows.

Conversely, if (2) holds, root the tree at any bag, and attach its bags in any order respecting ancestry. The dimension losses at the attachments are each at least the edge weight; equality of their sum forces equality at every attachment. In particular every connected induced subtree has rank equal to the sum of its bag ranks minus its internal edge weights: choose a root in that subtree and attach all its bags first, then the rest. The two sides of any edge are connected subtrees, so their ranks sum to r(all)+w_e, proving (1). Maximizing the weight minimizes the left side of (2), and cannot make it smaller than r(all); this proves the recognition claim. A one-bag tree is allowed; empty zero sections can be dropped.

A polynomially formed sufficient partition is the following. Build the graph of original section labels with ij adjacent iff r({i})+r({j})-r({i,j})>=2, and use its connected components as bags. Such adjacent sections MUST be in the same bag of any valid line-interface tree (an edge separating them would have overlap at least two). This partition may be finer than a successful partition; failure of its tree or local tests is not a failure of generic independence. The method is a recognizer of a sufficient class, not an asserted complete tree-decomposition finder. Other supplied or deterministically proposed partitions can be tried without weakening any certificate.

For an original graph one can also obtain candidate bags directly from common row-overlap geometry. The rank test (2) still checks their actual section geometry, rather than assuming that a row separator always has the required dimension.

## 3. Virtual separator ranks from the original rank table

Fix a bag v. For each incident edge e let B_e be the set of original section labels in the branch not containing v and let X_e=span B_e. These branch sets partition the other bags. By (1), X_e intersects V_v in L_e, and the projections of the X_e to the quotient by V_v form a direct sum.

Indeed, if sum_e x_e lies in V_v with x_e in X_e, then each x_e lies in the span of the other branches and V_v, hence in the full edge-cut intersection L_e, which is contained in V_v. This is exactly directness of their projected images. In particular for any subset D of incident edges,

    (sum_{e in D} X_e) intersect V_v = sum_{e in D} L_e.

For J subset I_v and D a collection of distinct incident edges, define B_D=union_{e in D} B_e. Since span J is contained in V_v, the intersection of span J+span B_D with V_v is span J+sum_{e in D}L_e. Projecting to the quotient by V_v gives the exact virtual rank formula

    r_v(J,D)=dim(span J+sum_{e in D}L_e)
             = r(J union B_D)-r(I_v union B_D)+r(I_v).      (3)

If any virtual line appears several times, its copies change neither the span nor this formula. Thus the rank table of each bag augmented by arbitrary labelled virtual copies of any of its separator lines is available by three queries to r. No basis of a line, pair intersection, or newly formed span is needed. This is valid for non-ground-generated separators as well as coordinate-generated ones.

The local carrier test is computable by this table: for any finite augmented family S_i put e_i=r_v(all)-r_v(all minus i), dim C_i=dim S_i-e_i, and r_C(J)=r_v(J)-sum_{i in J} e_i. The carrier reduction from the historical relation-space supplement follows by writing C_i=S_i intersect sum_{j!=i}S_j: every tensor relation belongs to the carrier, the original essential directions are independent modulo the carrier span, and potential outside that span cannot improve the maximum. Thus rank is sum_i e_i plus the carrier rank, and potential and nullity are unchanged.

If at most b C_i are multidimensional, normalize their independently generic coefficient directions to distinct coordinate slots, and use Rado for the remaining line carriers. Explicitly, with L_0 the list of nonzero line carriers and I_j the single heavy carrier assigned to slot j (empty in unused slots), carrier rank is

    min_{J subseteq L_0} [|L_0|-|J|+sum_{j=1}^b r_C(J union I_j)].     (4)

The span of the minimizing light lines is a potential witness of the corresponding deficiency: the projected light span in slot j has dimension r_C(J union I_j)-dim C_{I_j}, and the universal restriction inequality supplies the other direction. This is the established few-heavy carrier argument. It uses polynomial-time integer submodular minimization and the rank table only. If the full local augmentation by b copies of every incident nonzero separator satisfies the multidimensional carrier bound, every smaller augmentation (with the original bag sections kept) does too: removing virtual copies can only decrease each original section's intersection with the sum of the others, and virtual copies have dimension at most one. Hence the full test suffices once for every local rank and potential query below.

Alternatively, any local procedure that provides exact ranks and potential equality for the required augmentations can replace (4). In particular local families need not be few-heavy when another proved rank oracle is available. The final theorem with the explicit carrier test does not hide such an oracle.

## 4. Scalar rank dynamic programming

Root T. For a subtree v let H_v be its generic tensor image, R_v its dimension, and N_v its nullity (sum of its ORIGINAL section dimensions minus R_v). For a nonroot edge to its parent let d_v be the dimension of its response

    H_v intersect (L_parent tensor F^b).

Equivalently this response is L_parent tensor D_v for a coefficient subspace D_v of dimension d_v, because L_parent has dimension one. If the edge is zero put d_v=0. The coefficient field F includes all independent section parameters; extension by unused independent variables does not change any dimensions.

At a node v, augment the local original sections by d_w virtual independent generic copies of L_{vw} for each child w. Let R_loc be the rank of this augmented family, N_loc its nullity. When the parent edge is nonzero let R_plus be the rank after also adding b independent generic copies of L_parent. Then the exact recursion is

    R_v = R_loc + sum_{w child} (R_w-d_w),
    N_v = N_loc + sum_{w child} N_w,
    d_v = b+R_loc-R_plus   (nonzero parent edge).           (5)

For zero parent edge use d_v=0; at the root no parent response is required. Each node uses at most two local rank queries of (4), with at most b copies per incident edge.

Proof. Projection modulo V_v tensor F^b sends the child images to independent spaces: their ambient spatial projections modulo V_v are independent by Section 3, and tensoring by F^b preserves direct sums. The projection of H_w has rank R_w-d_w, and its kernel is exactly its response at L_{vw}. Thus the intersection of the total image with V_v tensor F^b is the sum of the local image and all child response images. The same assertion holds with any extra parent-line tensors inserted locally.

It remains to justify replacing the actual child coefficient responses by independently generic d_w-dimensional subspaces. This is an existence argument proving the ranks, not a formation step. The labels of distinct child subtrees and the local labels are disjoint. Applying any invertible GL_b change to ALL coefficient vectors in one child subtree preserves its rank and response dimension and sends its response subspace D_w to the transformed D_w. The group is transitive on d_w-dimensional subspaces; the changes can be chosen independently for different children. Given the generic local augmented rank, choose local directions and generic frames for the virtual d_w subspaces attaining it, with the frames full rank. This is a nonempty Zariski-open condition: the full frame rank and a nonzero witnessing minor can be attained simultaneously over an infinite field (or over a rational extension). First specialize child directions where the child's generic image and response dimensions are attained, and transform each child to the prescribed frame span. These transforms preserve the dimensions. The resulting total image realizes the generic local augmented rank. Conversely no local response of the prescribed dimensions can exceed the generic rank for independent frames, since each has some full-rank frame. This proves equality at generic original directions by the usual nonzero minor argument, and applies separately with the extra parent copies; the finitely many generic equalities hold simultaneously. No assumption of independence between multiple response lines of one child is made: the child exposes only its ONE boundary line. The proof cannot be generalized to a higher-dimensional spatial boundary merely by treating its dimension as a scalar.

The rank formula in (5) follows; subtract it from the domain dimension to get the nullity formula, noting that the augmented local domain has sum_i local dim U_i +sum_w d_w dimensions. The additional b parent copies span L_parent tensor F^b generically. Their rank increase is exactly b minus the actual response dimension, since the total image intersection with that square lies inside the local spatial bag. This proves the last formula and completes the induction.

## 5. Composition of exact potential witnesses

For a subtree define f_v(Z)=sum_{i in subtree}dim(Z intersect U_i)-b dim Z. Inductively we prove both

    max_Z f_v(Z)=N_v,
    max_{Z contains L_parent} f_v(Z)=N_v+d_v-b                (6)

when the parent boundary is a nonzero line. All spatial witnesses are over K. The second identity is essential to composition; the first by itself is insufficient.

The upper bound in the second identity is universal. Adding b labelled copies of L_parent with independent coefficient directions increases the tensor nullity from N_v to N_v+d_v by (5)'s rank-increment argument. For Z containing the parent line its augmented potential is f_v(Z)+b. The universal potential inequality then gives f_v(Z)<=N_v+d_v-b. The upper bound for the first identity is the usual P<=N.

For the local augmented family at node v, exactness by (4) gives an unconstrained maximizing Z_loc of value N_loc. If a parent-containing local witness is needed, add b parent copies. Exactness for that augmentation gives value N_loc+d_v, and a maximizer can be taken containing the parent line: enlarging by the line increases the virtual-copy contribution by b and the dimension penalty by at most b, while all original intersections do not decrease. Remove the parent-copy contribution to obtain a Z_loc containing the parent line and of original augmented value N_loc+d_v-b. This also covers a parent line already among child separator lines.

For every nonzero child interface L_{vw}, if Z_loc contains that line, choose the child constrained maximizer of value N_w+d_w-b. Otherwise choose a child unconstrained maximizer of value N_w. At zero child interface always choose unconstrained. Put Z=Z_loc+sum_w Z_w. The dimension of this sum is at most the sum of its dimensions minus one for every child for which the local witness contains its nonzero interface: at the moment of adding that child, the preceding sum already contains Z_loc and hence their common line. Other intersections only improve this bound. Every original section intersection with Z is at least the corresponding intersection with its local or child witness, since section labels belong to one bag. Consequently

    f_v(Z) >= f_loc(original sections only)(Z_loc)
                   + sum_w N_w
                   + sum_{w:nonzero L_{vw} contained in Z_loc} d_w.

The last sum is exactly the virtual-copy contribution to the local augmented potential. Thus f_v(Z) is at least sum_w N_w plus the chosen local augmented value, which is N_v for the unconstrained choice and N_v+d_v-b for the parent-containing choice by (5). In the latter case Z contains the parent line. The universal upper bounds prove (6). In particular at the root P=N. The leaf case is the same proof with no child terms. This argument remains valid if different child lines coincide or are linearly dependent in the local spatial bag; no separate contribution is double counted in rank because (3) and (4) account for their spans.

## 6. Formation, examples and limitations

For original rank-a coordinate sections U_i=ker X intersect K^{S_i}, with X generic a-row and |S_i|>a, r(J) is given by the generic-section theorem of Lovasz/Raz--Wigderson, arXiv:1901.09423, Theorem 5.5. Equivalently select the |S_i|-a anchor circuit supports in each S_i, using a fixed a-element anchor subset of that support. A labelled list of original (a+1)-circuits is independent iff every nonempty sublist I has union of original supports of size at least |I|+a. Forced-element min cuts give the independence test and greedy insertion gives rank. Thus all original and virtual rank queries have polynomial bit complexity, uniformly for variable a,b bounded by the explicit matrix dimensions. No common anchor set among different columns is assumed. The observed generic stress rank is the observation count minus N. For a=b=2 this is the protected generic rank-two completion contract.

The same r-only tree oracle applies to the quotient arrangement of [dual projection potentials](dual_projection_potential_20261211.md), where its sum-rank table (8) comes from original circuit projection ranks. In that case run the tree recognition on the actual query's quotient table, then return the port rank and cost-exact witness by the gap identity. The tree or partition may vary between queries; acceptance by a querywise test is not a hereditary guarantee that all outer submodular minimization queries will pass. The earlier safe partial-oracle principle handles this distinction.

The algorithm needs a polynomial number of r queries for maximum-weight tree formation, local tests and (4); (5) uses one bottom-up traversal and at most two local rank computations per bag. It stores only the tree, label lists, integer ranks, and response dimensions, not coefficient subspaces. Rank values are bounded by b times the explicit total section dimension. Polynomial-time submodular minimization counts its oracle and integer costs; no enumeration of all virtual boundary states or all subsets is implied.

**Example with genuinely different boundary lines and arbitrarily many heavy columns.** For a=b>=2, choose a path of k>=3 bags and disjoint (a+1)-row sets C_1,...,C_(k-1) at adjacent boundaries. In bag v choose a private set P_v of at least a+2 rows and b different private extra rows, one per column. Put b sections on supports P_v union the available C_(v-1), C_v union that section's extra row. Within a bag the common coordinate section has dimension at least two; across bags only adjacent ones share an (a+1)-row set. The automatic pair-intersection partition gives the bags. Their line-interface tree is verified by (2), since sums within a bag are the full moment sections on the union of its rows (their overlaps contain at least a rows), and successive bag intersections are exactly the shared moment lines. The b independent local normals span coefficient space, so the local images have full boundary responses. Each bag has b heavy sections and is injective before gluing; every shared line transmits all b dimensions from either side. Rank-nullity along the path gives N=P=b(k-1). The global carrier count is unbounded (each section has at least the common private moment subspace in its carrier), and there is no common a-row anchor set across the bags. Older saturation arguments can also handle this particular example; it is not claimed to separate every older certificate. Its role is to show automatic tree formation and the absence of a common boundary or global heavy-count bound.

**Example of a non-ground-generated virtual line.** In the generic two-moment code on rows 1,...,6, let V_1=span(c_123,c_456), and V_2=span(c_124,c_356,c_135). The first rank is two and the second three. The union rank is four by the support sparsity criterion (e.g. c_123 appended to the second list is independent); the ambient moment code has dimension four. Neither c_123 nor c_456 lies in V_2: appending either to its three generators satisfies the nonempty-sublist sparsity test (each pair uses at least four rows, each triple at least five, all four use six). The only original triple lines in V_1 are its two generators, because a nonzero combination involving both has all six coordinates nonzero. Thus the intersection line L is non-ground-generated even on the full triple ground set. Equation (3) computes virtual ranks involving it without recovering its coefficients. This small example itself is tractable by ordinary line matroid union; it tests the stronger boundary formation claim, not a new hardness regime.

**Failure of tree recognition with pairwise-only tests.** Three distinct lines in a plane have pairwise intersection zero, but their rank sum is two rather than three. All edge weights are zero, so (2) fails. The missing global relation would be ignored by a rule using only local pairwise overlaps. This is an exact rank-table falsifier, and explains why maximum-weight spanning tree equality, not merely small pair intersections, is necessary.

**Failure of a scalar interface for larger spatial dimension.** For b=2 and a two-dimensional shared spatial space B=span(e_1,e_2), one branch image e_1 tensor F^2 has response dimension two, and another e_2 tensor F^2 has the same response dimension but zero intersection with it; two copies of the first response instead have intersection dimension two. Applying GL_2 to coefficient space cannot change the spatial support. Hence response dimensions alone cannot decide gluing at a two-dimensional separator. These responses can be obtained by two distinct section labels on the same spatial line with independent directions. Even independent coefficient transformations of the branches do not repair the missing spatial data. This falsifies the proposed extension to arbitrary separators by dimensions only.

## 7. Arbitrary-dimensional interfaces that transmit zero or the whole square

The line-interface restriction is necessary only for partially transmitting interfaces. We can remove it for all zero/full responses, using saturation without ever forming a boundary basis.

Allow arbitrary nonnegative edge dimensions l_e in (1). For a fixed bag partition, the maximum-weight spanning-tree test (2) is unchanged, except that no edge is removed for having weight greater than one. Its proof, the independence of the projected branch spans, and the virtual rank formula (3) all remain valid with arbitrary l_e.

**Extended theorem (successful-query recognition).** At a node, allow each child interface to be a line of arbitrary response dimension, or an arbitrary-dimensional spatial interface whose response is known to be either zero or the entire L_e tensor F^b. After handling these responses as below, suppose the two required local quotient arrangements each have at most b multidimensional carriers (or satisfy another proved local exact rank/potential oracle). Compute the parent response dimension. Reject if a parent spatial interface of dimension greater than one has a response neither zero nor full. If no node rejects, the rank and potential are exact, with the same polynomial-bit complexity. This is a uniform algorithm on its successful recognition class; it is not an assumption that all high-dimensional responses are generically zero/full.

At node v, form the following conceptual augmented local arrangement. For each full child response use b copies of its ENTIRE spatial interface, with independent coefficient directions. For a partially responding line use d_w copies of its line. For a zero response use no copies. Its rank and nullity still obey the first two equations of (5), since a full response contributes b l_w=d_w dimensions, and zero contributes none. The proof of the generic-frame replacement applies only to the partial LINE responses, all other virtual images being identically zero or full at generic coefficient parameters.

Let S be the sum of the full incoming interfaces, including full line interfaces if desired. Its tensor square is saturated in the augmented local family, because b independent coefficient directions span all coefficient slots on each full interface. Therefore the augmented rank is b dim S plus the rank of the arrangement of ORIGINAL local sections and partially responding virtual lines, projected modulo S. The full incoming virtual sections disappear in that quotient. Their original dimensions are retained when computing augmented nullity.

To obtain the parent response, also saturate the parent interface L_parent by b virtual copies. The new rank equals b dim(S+L_parent) plus the rank of the same original/partial family projected modulo S+L_parent. In both cases the quotient rank table is just (3) with the fixed saturated edge list adjoined to every argument, minus the rank of that list. A quotient image of a partial virtual line can be zero or a line; it cannot increase the number of multidimensional sections. If the original bag has at most b multidimensional sections then both quotient rank tests automatically pass; the carrier test is a more general querywise sufficient condition. Each rank is obtained by (4) or a specified exact local procedure. Put

    d_v = b l_parent + R_loc - R_plus.

This tests the entire response exactly. If l_parent>1 and 0<d_v<b l_parent, reject the scalar summary at that edge. No large interface matrix is formed even to perform the rejection. A rejected input may be covered by an unrelated oracle.

The saturation fact used here also preserves the potential gap when the restricted family on S is saturated. For an arrangement D_i and a spatial S with S tensor F^b contained in the actual tensor image, let D_i' be its image modulo S. The nullity offset is sum_i dim(D_i intersect S)-b dim S. If the family restricted to S is surjective onto S tensor F^b, the potential has the same offset: its objective f is supermodular on the subspace lattice, since dimension is modular and intersection dimensions are supermodular. For any W<=S, its restricted kernel embeds into the kernel of the restricted family on S, whose dimension equals f(S) by saturation. Hence f(W)<=f(S). In our application S is generated by full virtual sections each included b times, so that surjectivity holds. Thus f(Z+S)>=f(Z)+f(S)-f(Z intersect S)>=f(Z), and a maximizing Z can be chosen containing S. For such Z the quotient intersection formula gives the claimed offset. If only the full square in the total image is known, without restricted-family saturation, the nullity shift still holds but this potential proof needs additional justification. Our use is the explicitly restricted-saturated case, never the weaker condition alone.

Consequently exact potential for each of the two quotient rank queries proves exactness for the local augmented family, both without and with the parent virtual copies. The constrained local witness containing the whole parent space has augmented value N_loc+d_v-b l_parent: a maximizer after adding b parent copies can be enlarged to contain the parent since their increased contribution exactly covers the dimension increase. The universal upper bound is the same as in Section 5 with b replaced by b l_parent in the constraint's augmentation term.

The induction for global witnesses now works at all accepted interfaces. For a full responding child, choose its constrained maximizer containing L_e, which has value N_w because d_w=b l_e. In the sum with the local witness, the dimension overlap is at least dim(Z_loc intersect L_e), so the net gain is b dim(Z_loc intersect L_e), exactly the contribution of the b virtual copies of that spatial interface. For a zero responding child choose its unconstrained maximizer, with no necessary overlap and no virtual contribution. For a partially responding line use precisely the rule from Section 5. Thus the same witness inequality is valid for all children. With or without the parent containment requirement it proves the exact nullity and constrained identity

    max_{Z contains L_parent} f_v(Z)=N_v+d_v-b l_parent.

The parent itself need not have line dimension for this identity: it is proved before the outgoing rejection test. At the root N=P on every accepted tree.

**High-dimensional zero response is not a low-dimensional spatial cut.** In an abstract example take V_A=P direct sum Q with dim P=dim Q=k>=2, local sections P and Q, and L the graph of any isomorphism P->Q. For b=2 the image is P tensor y_1 + Q tensor y_2. Its intersection with L tensor F^2 is zero, since equality of the coefficient vectors on the two isomorphic projections requires membership in the intersection of two distinct generic coefficient lines. Attach a second bag along L with two copies of L as its local sections, giving the full L tensor F^2 on that side. The two bag spatial spans share k dimensions but their tensor images are disjoint. Both local few-heavy tests pass, including the quotient by L; the algorithm correctly gives global N=P=0. Here the local response is determined by the rank increment on a high-dimensional virtual space, not by a generic assumption that spatial overlap transmits stress. This example is for the abstract rank-table theorem, not a claim that every such graph of an isomorphism is realized by original coordinate sections.

For a concrete family of original coordinate sections, the path construction in Section 6 can use boundary row sets C_j of ANY sizes >=a+1, not only a+1, while all distinct C_j remain disjoint. Every local bag has b heavy sections containing both its boundary moment spaces; the responses are full squares of dimensions b(|C_j|-a). The full algorithm accepts and gives N=P=b sum_j (|C_j|-a). It handles mixed boundary sizes and arbitrary rank parameters without large virtual-section bases. This family is also within older explicit saturation methods; the new theorem allows such full edges to coexist with zero high-dimensional and partial one-dimensional responses without an independent global saturation search.

The decisive remaining obstruction is a partially transmitting higher-dimensional interface whose response is not given as a known saturated spatial subspace. The example in Section 6 proves that two scalars cannot suffice there. The extension neither estimates that response by an envelope nor assumes independent coefficient directions for different spatial parts.

## 8. Attribution and review

Historical antecedents: the few-heavy tensor rank theorem and scalar common-boundary gluing (A contribution, 8–9 December 2026); the relation-space carrier theorem in the [pinned E6 supplement](https://github.com/ymkaddur/computer-science-problems/blob/f4777f9be63eb28cd9f6709745d29a7cf96e94b1/papers/gain_quotients_rank_two_completion/supplement_relation_spaces_signed_cycles.tex); the [G6 affine-forest result](https://github.com/ymkaddur/computer-science-problems/blob/d827da5954388f6ee465ddbfe3c109197e6150a3/research_programs/csp0003_coordinate_root_quotient/forest_interface_potential.md); Raz--Wigderson generic sections and Rado's theorem. Direct sums, rank-nullity and maximum spanning trees are established tools. The proposed new result is the exact tree recognition (2), virtual rank-table formula (3), scalar response recursion for distinct interfaces without a recursive augmentation explosion, and its constrained-potential witness composition. The scope includes arbitrary subspace arrangements with a rank oracle, not only affine planes, but depends on independent section labels across branches.

The original unrestricted CSP-0003 remains open, as does a general polynomial search for suitable decompositions or higher-dimensional responses. No general PIT, representation theorem, measured speedup or P versus NP implication is asserted. Review should attack the tree equality, independent GL action and generic frame argument, witness constraint at the parent, augmentation rank formation and the precise rejected cases. All mathematics and example counts were derived in writing; no model, experiment, solver, script, compiler or formal check was executed.

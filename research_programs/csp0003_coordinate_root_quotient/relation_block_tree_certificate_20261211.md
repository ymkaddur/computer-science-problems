# Relation-block trees: rank-table recognition without a common carrier basis

11 December 2026. Working proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. Protected statement and prior obstruction

Let U_1,...,U_s be subspaces of a finite-dimensional K-space, K an infinite field, and set

    r(J)=dim sum_{i in J} U_i,
    R=ker( direct sum_i U_i -> V ),  (u_i) -> sum_i u_i,
    R_J={u in R : u_i=0 for i outside J},
    a(J)=dim R_J=sum_{i in J} dim U_i-r(J).

Let pi_i be the i-th projection. The generic two-direction stress map is (u_i) -> (sum_i u_i,sum_i s_i u_i), with independent s_i over K. Its nullity N is the kernel dimension of L_s:R_{K(s)} -> V_{K(s)}, L_s(u)=sum_i s_i pi_i(u). Its potential P=max_Z [sum_i dim(Z intersect U_i)-2 dim Z] always satisfies P<=N. For generic rank-two completion U_i are the two-moment coordinate sections of original column neighborhoods. The original observation rank is |E|-N.

The [previous relation-space supplement](https://github.com/ymkaddur/computer-science-problems/blob/f4777f9be63eb28cd9f6709745d29a7cf96e94b1/papers/gain_quotients_rank_two_completion/supplement_relation_spaces_signed_cycles.tex) computes pair closure for relation dimension at most two, and gives a counterexample to reconstructing arbitrary closure from only the initial subfamily-sum rank table. We do not retract that obstruction. The question here is whether the same rank table recognizes many small independent relation systems even when they overlap in section labels, the total relation dimension is unbounded, and a chosen global basis does not split into disconnected matroid components.

## 2. A certificate using only subfamily ranks

Suppose a list of sets S_1,...,S_b of section labels satisfies the following conditions.

1. The sets admit a join tree: the nodes containing any section i form a connected subtree, with empty occurrence allowed. For every tree edge j--k, a(S_j intersect S_k)=0.
2. Sum_j a(S_j)=a([s]).
3. For each section i,

       sum_j [a(S_j)-a(S_j minus {i})]
           = a([s])-a([s] minus {i}).

4. Every a(S_j)<=2.

All dimensions here are obtained from r(J), without forming R, the pi_i, a common coordinate basis, or an intersection of newly generated subspaces.

**Theorem 1.** Under these conditions, put

    v_j = sum_i [a(S_j)-a(S_j minus {i})] - a(S_j).

Then

    N=P=sum_{j:a(S_j)=2} 1_{v_j=1}.

Moreover the full iterated pair closure of the arrangement decomposes into these blocks, and its dimension and each final intersection dimension with U_i are computable using the same rank table. The decision and dimension algorithm uses polynomially many rank-table queries in the size of the explicit certificate, even if a([s]) is unbounded.

Proof of the direct-sum assertions. Put R_j=R_{S_j}. If sum_j u^{(j)}=0 with u^{(j)} in R_j, take a leaf j of the join tree with neighbor k. Every label of S_j occurring anywhere else must occur in S_k by the connected-occurrence property. Thus u^{(j)} is supported on S_j intersect S_k. It is a relation, and condition 1 makes it zero. Delete the leaf and repeat; the one-node case is immediate. Thus sum R_j is direct. Since its dimension is the sum of their dimensions, condition 2 gives R=direct sum R_j.

Write W_{i,j}=pi_i R_j and W_i=pi_i R. Rank-nullity gives dim W_{i,j}=a(S_j)-a(S_j minus {i}), and similarly dim W_i=a([s])-a([s] minus {i}). Since R is the direct sum, the W_{i,j} span W_i. Condition 3 therefore makes this sum direct for every i. This extra condition is essential: a decomposition of the relation domain does not by itself imply a direct sum of its images.

Put V_j=sum_i W_{i,j}. These spaces too form a direct sum. To see this, suppose sum_j v_j=0 with v_j in V_j and choose a presentation v_j=sum_i w_{i,j}, w_{i,j} in W_{i,j}. The tuple (sum_j w_{i,j})_i is an element of R, since its total sum is zero. Decompose that relation as sum_j u^{(j)} with u^{(j)} in R_j. For each i both sides have components in the direct sum of W_{i,j}. Their unique decomposition gives pi_i u^{(j)}=w_{i,j}. Summing over i gives v_j=0. The relation space on the list (W_{i,j})_i is exactly R_j: every such relation is in R and its other block projections must be zero by the same uniqueness. Consequently dim V_j=sum_i dim W_{i,j}-dim R_j=v_j.

All generic stresses lie in the carriers W_i, by their first relation equation. The map L_s decomposes as the direct sum of its restrictions R_j -> (V_j)_{K(s)}, even though the same s_i may occur in multiple blocks. Direct summands in the target suffice; no independent copy of the shared slope is introduced.

Proof of the local rank rule. If dim R_j=0 its stress nullity is zero. If dim R_j=1, some projection is nonzero and the independent slope coefficients make L_s nonzero. If dim R_j=2 and some projection has rank two, its sole nonzero slope specialization witnesses rank two. Otherwise all nonzero projections have rank one. Write them as f_i tensor w_i, with f_i a nonzero functional on R_j and w_i a nonzero vector in V_j. The f_i span the two-dimensional dual because the coordinate projections collectively are injective. If two independent functionals have independent image lines, specializing only their two slopes to one gives rank two. Suppose instead every pair with independent functionals has proportional image lines. Choose one independent pair f_i,f_k. Every other nonzero functional is independent of at least one of these, so its image is on that common line as well. Hence dim V_j=1. Conversely if dim V_j=1, L_s has rank one, not zero, because some projection is nonzero and the slopes are independent. This proves nullity exactly 1 if dim R_j=2 and v_j=1, and zero otherwise.

In the latter exceptional block every nonzero W_{i,j} is the same line, and rank-nullity gives exactly three nonzero projections: sum_i dim W_{i,j}=v_j+2=3. Select that line for Z_j, with local potential 3-2=1. For the other blocks take Z_j=0. The direct sum Z=sum_j Z_j has dim Z=sum dim Z_j. Each U_i contains the direct sum of the corresponding intersections Z_j intersect W_{i,j}. Its potential is thus at least the sum of the local nullities N. The universal inequality gives P=N. This proof does not need to form the full iterated closure to compute N.

Closure proof. The carrier reduction is exact: W=sum_i W_i is the span of all relation components. If a sum of original section vectors belongs to W, subtract a tuple of vectors in W_i with that sum; the difference is a relation, forcing every original vector into its W_i. In particular U_i intersect W=W_i and the images modulo W are a direct sum. Hence every stage of pair closure starting at zero lies in W, and the closure equals that on the carriers. Inside W=direct sum V_j, each W_i=direct sum W_{i,j}; sums and intersections of these split subspaces distribute over the ambient direct sum. The entire pair-closure iteration splits into local iterations in V_j. The local relation dimension is <=2, and the initial projection kernel for label i has dimension a(S_j minus {i}); its intersection with the kernel for k has dimension a(S_j minus {i,k}). In dimensions zero, one or two these numbers determine the lattice generated by the initial kernels: only zero, the whole relation space and the original distinct lines occur under sums and intersections. Apply the relation-space recurrence of the preceding supplement in each block. For clarity, for closure S_t in a local block with kernels K_i^0 and K_i(S_t)=pi_i^{-1}(U_i intersect S_t), it is

    A_i=K_i(S_t)+sum_{k != i} intersection_{l not in {i,k}} K_l(S_t),
    K_i(S_{t+1})=A_i+intersection_{k != i} A_k,
    dim S_{t+1}=sum_i(dim A_i-dim K_i^0)-dim intersection_i A_i.

These identities follow by lifting quotient relations with at most two nonzero components, then using rank-nullity on the direct sum of their projected spaces. Empty intersections are the whole local relation space. For fewer than two labels the closure is zero. The finite label lattice computes the local dimensions and their stabilization (the increasing closure dimension is bounded by the local ambient dimension; the carrier dimension itself is at most sum of the original section dimensions). Finally sum the local stable closure dimensions and each local intersection dimension dim K_i(S_inf)-dim K_i^0. This computes dimensions, not an explicit expanded symbolic basis.

## 3. Formation of a useful class of certificates

The certificate above may be supplied. There is also a deterministic recognizer for a specific subclass requiring no supplied decomposition. Fix a constant ell>=2, for example ell=3. Enumerate all section subsets J of size at most ell and use a(J). Discard zero relation spaces. For each J replace it by its actual relation support

    S(J)={i in J : a(J)>a(J minus {i})}.

Indeed this is the union of supports of all relations in R_J, so R_J=R_{S(J)}. Deduplicate and remove spaces strictly contained in another enumerated space. Inclusion R_J subset R_L is tested by a(J intersect L)=a(J); equality is tested by equality of both dimensions and that intersection dimension. The retained sets have size at most ell.

Construct a maximum-weight spanning tree on the retained sets with edge weights |S_j intersect S_k|. For each label i present in k_i sets, at most k_i-1 tree edges can connect two sets containing it; equality holds exactly when those nodes are connected. Thus a join tree exists iff the maximum weight equals sum_i max(k_i-1,0), and the maximizing tree is a valid one if equality holds. If only one block exists, use the trivial tree. If no blocks exist and a([s])=0, the zero-relation case is immediate; otherwise reject. Test conditions 1-4 with the rank table. Rejection means only that this recognizer does not certify the instance; it is not evidence of dependence or of P<N.

For fixed ell, the enumeration, pairwise inclusion tests, maximum spanning tree, and remaining dimension tests use polynomially many rank queries in s. For coordinate sections U_i=H_row intersect K^{E_i}, the rank function is given by the generic codimension-two section theorem of Raz--Wigderson (arXiv:1901.09423v1, Theorem 5.5) on coordinate spaces, with normalization by nonzero scalings. Remove zero sections first. Equivalently choose two anchor rows per nonzero section and use its |E_i|-2 labelled triple basis. For every subfamily of these triple labels, independence means every nonempty sublist I has union of original supports of size >=|I|+2. Greedy rank with forced-label min-cut tests is polynomial-bit, as in the older few-heavy-column theorem. Thus the recognizer and rank/closure computation are polynomial-bit on the original explicit completion pattern for fixed ell. We do not claim polynomial in variable ell or a general search for all possible rank-table decompositions.

**A second, uniform formation test.** Form the ordinary graph on section labels with edge ij iff a({i,j})>0 (equivalently the two sections have a nonzero intersection). Take vertex sets of its biconnected blocks, counting bridges as two-vertex blocks and isolated vertices as singleton blocks. Distinct blocks intersect only in cut vertices. The block-cut forest gives a join forest on the blocks: replace each articulation node by a star on its incident block nodes, then connect different components by arbitrary empty-separator edges. Occurrences of every label remain connected, and each nonempty separator is a singleton with relation dimension zero. Conditions 2-4 now require only the rank table. Thus this second recognizer has polynomial bit complexity without any ell parameter, and can succeed even when maximal-small-support enumeration fails. It does not presume all relations are generated by pair overlaps; condition 2 is the test of that possibility for the chosen block domains. The block sets need not be cliques. Both recognition routes are sufficient tests; they need not return the same decomposition.

## 4. A genuinely overlapping family

Take k>=2, common row a, and fresh pairwise distinct rows b_j,c_j (1<=j<=k), plus private pairs of rows p_i,q_i for each section i. Let the central section 0 have support {p_0,q_0,a,b_1,c_1,...,b_k,c_k}. For each j, take two other sections (j,1),(j,2) with support {p_(j,l),q_(j,l),a,b_j,c_j}. All private anchor rows are distinct and never occur in another section. Every section is multidimensional; the number of such sections is 2k+1.

In a relation, a row private to one section must have zero coefficient in that section. The two leaf sections for j consequently have values in the line L_j of affine circuits on {a,b_j,c_j}. The central section contains all L_j. These lines are independent because each has a nonzero coefficient at its own b_j. Hence the full relation space is exactly the direct sum of the 2-dimensional relations on the three sections S_j={0,(j,1),(j,2)}, one block per j. The sets form a join tree (any tree with these sets as nodes has the running-intersection property), each separator {0} has no relation, and their projections onto section 0 are the independent L_j. The other projection sums are automatically direct. Thus v_j=1, and the theorem gives N=P=k, with closure span of the k lines. There is an important formation limitation: with the central section and one leaf from each of two blocks, a size-three support may contain the sum of two independent one-dimensional pair relations. Its relation space is not contained in any one S_j. Thus the naive maximal-small-support enumeration above need not return the desired certificate on this family. The supplied S_j certificate is valid, but the automatic recognizer can reject it. This is a falsifier of the tempting assertion that all maximal small-support relation spaces coincide with the intended components; the stated recognizer theorem only asserts correctness when its tests pass.

The second formation test succeeds: for coordinate sections a({i,l}) equals max(|E_i intersect E_l|-2,0), so the pair-relation graph is a star of triangles sharing section 0. Its biconnected blocks are exactly the S_j. No projection-comparison oracle or enumeration of all maximal cliques is needed. The candidate sets are directly formed and checked by Theorem 1.

Even choosing the natural labelled anchor triple basis in each U_i does not separate this example into independent matroid components. Let each section use its own private anchor pair. L_j has nonzero coefficients on all three anchor-basis vectors for a,b_j,c_j in each participating section. The intersection of the central section and either leaf is exactly L_j, so the six involved anchor-basis columns form a minimal dependence: the two separate bases are independent and every relation between them is proportional to the L_j relation with all six coefficients nonzero. These circuits connect all central basis columns via the anchor column for a, and each leaf basis to them. Thus the vector matroid on this concatenated chosen basis is connected, even though its carrier relation blocks split. This does not exclude other basis choices or older rank oracles; it demonstrates why the rank-table certificate is not identical to connected-component splitting for an arbitrarily chosen basis.

## 5. Boundaries, written checks and source attribution

For condition 3, the abstract three-copy line arrangement U_1=U_2=U_3=L gives a concrete falsifier of omitting projection directness. Choose S_1={1,2}, S_2={2,3}. Each local R_j has dimension one, their sum is direct, and the separator has zero relation. They span the two-dimensional full relation space. But their projections onto section 2 coincide. The local nullities vanish and the actual generic nullity is one, with potential one. Condition 3 rejects this example. This also distinguishes the new direct-sum result from a naive gluing rule on relation dimensions alone.

For condition 1, pairwise zero intersections of relation spaces need not imply joint independence; three distinct lines in a plane already show the linear-algebra failure. The join tree is used at the leaf step, not inferred from pairwise rank. A failed tree certificate is not proof of mathematical hardness. The exact local rank rule uses independent slope specialization only to witness nonzero rank, never requiring the algorithm to evaluate a generic matrix.

The generic-section and min-cut ingredients are standard and recovered in the earlier few-heavy-column proof (historical A contribution, 8 December 2026). Compare its equation (2), and the older saturation and one-dimensional boundary gluing results. The latter compose scalar stresses across a common ambient line with virtual copies; this note instead decomposes the relation domain across overlapping section labels and verifies direct projection by rank arithmetic. The previous relation-carrier recurrence and dimension-two result retain their attribution. New material here is the rank-table certificate for a relation-block direct sum, its projection condition and falsifier, the local rank rule without closure, and the explicit recognizer with its formation limitation. For the overlapping family the recognizer based on pairwise neighborhood intersections is a valid independent formation route.

CSP-0003 unrestricted remains open. This is a restricted characteristic-zero deterministic rank result and a dimension-only closure algorithm. No global potential representability, general PIT derandomization, actual formal verification, or independent review is asserted. All reasoning is written; no model, script, solver, experiment or compiler was run.

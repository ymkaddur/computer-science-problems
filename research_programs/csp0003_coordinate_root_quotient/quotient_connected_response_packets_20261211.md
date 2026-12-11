# Quotient-connected components transmit arbitrarily many independent hidden responses

11 December 2026. Working written proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. Statement

Use the tensor rank notation of [trace-generated cut interfaces](trace_generated_cut_interfaces_20261211.md) and [hidden response flag probes](hidden_response_flag_probes_20261211.md). Let the K-spatial sections U_i have independent generic coefficient vectors y_i in b dimensions. For a label family J write X_J=sum_{i in J}U_i, r(J)=dim_K X_J, H_J=sum_{i in J}(U_i)_F tensor y_i, R_J=dim H_J, N_J=sum dim U_i-R_J, and P_J=max_Z[sum dim(U_i intersect Z)-b dim Z].

Take a branch label set B and its disjoint outside set O, forming the actual spatial separator L=X_B intersect X_O. The missing invariant in a wide hidden response is not always its coefficient-space orbit as a whole. It can be the independence of its sources modulo the separator.

**Theorem.** The finest partition B=G_1 disjoint union ... disjoint union G_s for which the quotient spans (X_G+X_O)/X_O form a direct sum is deterministically computable in polynomially many queries to the original subfamily rank function r and polynomial-time integer submodular minimization. For each block put L_j=X_(G_j) intersect X_O. Then:

1. L=sum_j L_j, and the actual cut between G_j and all remaining original labels is precisely L_j.
2. The response on the wide cut is the sum of the independent-source responses of these blocks. The word independent here refers to disjoint generic coefficient labels, NOT linear independence of their coefficient directions.
3. If each block has a certified zero, full, scalar-line, exact-trace, or independently framed flag response on L_j, the original branch can be replaced by the corresponding separate messages. No single simultaneous GL_b orbit certificate for their union is required.
4. If the messages and local augmented families satisfy the existing exact-potential gluing conditions, P=N for the assembled arrangement.

This extends the previous hidden-flag method to arbitrarily many mutually independent generic sources even when their coefficient directions cannot collectively be independent vectors. It is a sufficient certificate, not a general algorithm for every hidden response.

## 2. Rank-only formation of the quotient components

For J subset B define the rank function

    q(J)=r(J union O)-r(O).

It is the dimension of X_J modulo X_O, or equally the image dimension of X_J in the quotient of X_B by L. It is integer, monotone and submodular. A partition into blocks G is a direct-sum partition exactly if sum_G q(G)=q(B), because the quotient spans together span the full quotient. No representation of that quotient is needed.

Within any current block G define, for A subset G,

    lambda_G(A)=q(A)+q(G minus A)-q(G).

This is nonnegative, integer, symmetric and submodular: both a submodular function and its complement-set transform are submodular. To find a nontrivial zero cut, fix one label s in G and successively force s in A and each other t not in A, minimizing lambda_G under those membership constraints by ordinary submodular minimization. Every nontrivial cut or its complement is covered. Split at a zero minimum and repeat on the new blocks. Singleton blocks require no test. There are fewer than |B| splits, polynomially many forced minimizations and rank queries. A zero cut means that the two quotient spans are genuinely disjoint; directness of all existing blocks is preserved on refinement.

The resulting partition is the finest one. Indeed any other direct partition of B induces a direct partition on every terminal block, since the spans of restricted label subsets lie in the independent quotient spaces of the other partition. If a terminal block met two parts nontrivially in labels, this would give a nontrivial zero cut in that block, including when some of the image spans are zero. Hence every terminal block lies in a part of every other direct partition. The terminal partition itself is direct by construction. This proves uniqueness as a partition of labels, including zero-image labels which end in singleton blocks.

This is the standard direct-sum/zero-connectivity principle for submodular ranks used here on a cut quotient. No novelty is claimed for ordinary rank connectivity or the submodular minimization algorithm.

## 3. Exact spatial and tensor decomposition

Write pi for projection modulo X_O. By construction the pi(X_(G_j)) form a direct sum. If x in X_(G_j) also belongs to X_O+sum_{k!=j}X_(G_k), its projection lies in the intersection of one direct summand with the sum of the others, so pi(x)=0. Thus

    X_(G_j) intersect (X_O+sum_{k!=j}X_(G_k))=L_j.        (1)

Likewise if x=sum_j x_j lies in L, with x_j in X_(G_j), then sum_j pi(x_j)=0 forces each x_j in L_j. Therefore L=sum_j L_j. The L_j themselves need not be disjoint or linearly independent.

Tensoring the quotient direct sum with F^b preserves directness. Let

    B_j=H_(G_j) intersect ((L_j)_F tensor F^b),
    d_j=dim B_j.

It follows that

    H_B intersect (L_F tensor F^b)=sum_j B_j,
    R_B=sum_j(R_(G_j)-d_j)+dim sum_j B_j.                 (2)

The proof is precisely kernel plus independent quotient images: in any sum of vectors from the H_(G_j) that belongs to L tensor F^b, their quotient projections vanish separately. Conversely all B_j lie in the desired intersection.

For the total arrangement with O, more directly,

    R_(B union O) = R_loc + sum_j (R_(G_j)-d_j),         (3)

where R_loc is the generic rank of the arrangement on the original labels of O and the separate response messages. An exact trace message keeps its original coefficient labels. A full or zero message is the known full square or zero. A partial line response can be sent by d_j copies of its spatial line with independent generic coefficient vectors. A flag response retains its full within-block flag structure. For the latter two representations the independent GL_b action is applied to the entire G_j block, one action per block. The G_j label sets are disjoint, so these changes do not affect each other or the outside labels. As in the preceding proofs, the orbit transitivity argument and a nonzero-minor specialization justify the actual generic rank in (3); assigning independently generic directions within a block without an established orbit certificate is forbidden.

If the virtual family of block j has domain dimension t_j and tensor nullity n_j=t_j-d_j, the total nullity satisfies

    N_(B union O)=N_loc+sum_j(N_(G_j)-n_j).              (4)

The subtraction is essential for dependent exact traces. For line, full-square and certified independent-frame flag messages n_j=0. Equations (2)--(4) hold even if the spatial separators L_j coincide or have overlapping spans, since their mutual dependencies are measured by the actual local augmented rank R_loc, not by adding response dimensions.

## 4. Potential transfer

For clarity first use only zero, full and scalar-line block messages. Suppose the original block and its augmentation by b copies of L_j are potential-exact, and the local augmented family on O and the messages is potential-exact. As in the earlier tree proofs, adding the full square of L_j increases the block nullity by d_j. Its augmented maximizing witness can be enlarged to contain L_j without decreasing the objective, since the b copies exactly pay the spatial dimension increase. Hence

    max_{Z contains L_j} f_(G_j)(Z)=N_(G_j)+d_j-b dim L_j.

Choose a maximizing local witness Z_0. A zero block uses an unconstrained maximizer. A partial line block uses a constrained maximizer when its line is in Z_0, otherwise an unconstrained maximizer. A full responding block always uses a maximizing witness containing L_j. Adding those block witnesses to Z_0, the dimension overlap saved on addition of each block is at least the intersection of its required contained subspace with Z_0; this is true even when previous additions have overlapping boundaries. For a partial line contained in Z_0 the net increase in its potential contribution after the dimension correction is N_(G_j)+d_j, and otherwise it is at least N_(G_j). For a full block it is at least N_(G_j)+b dim(Z_0 intersect L_j). These are exactly the virtual message contributions plus original block nullities. Thus the assembled potential is at least the right side of (4). The universal restriction inequality P<=N gives equality.

For dependent exact traces, use the supermodular witness-transfer argument (4) of the trace note: the extra contribution of block j is at least N_(G_j)-n_j plus the intersection contributions of its actual labelled traces to the local objective. For flags with line partial sections, use the line-probe constrained witness theorem of the flag note, with every required singleton/full augmentation certified. General multidimensional partial flags may transmit rank, but this proof makes NO claim of potential transfer unless their requisite separate witness condition has been established. Thus the restriction of those earlier theorems is preserved rather than silently removed.

The same gluing works in a tree: at an edge whose child subtree has labels B, replace that subtree by leaf bags G_j attached directly to the original parent. Other cut-side label sets are unchanged. By (1) the new cut separators are L_j, and their sum is the old L; the enlarged spatial parent bag is unchanged. The new leaf tests must be performed on the actual G_j arrangements. This is an exact refinement of a supplied tree, not a claim that one must always discard a useful existing subtree. A polynomial number of proposed refinements can be checked; no exhaustive decomposition search is needed for the sufficient recognition class.

## 5. Explicit formation on either Gale side

For a block G_j, any J subset G_j has

    dim(X_J+L_j)=q(J)+dim L_j,
    dim L_j=r(G_j)-q(G_j).

This follows since X_J intersect X_O=X_J intersect L_j. Thus the rank table for a leaf's full-boundary augmentation is available directly from the original ranks. At a parent with original sections indexed by J subset O and selected branches indexed by a set D, the virtual spatial rank is

    dim(X_J+sum_{j in D} L_j)
       =r(J union (union_{j in D}G_j))-sum_{j in D}q(G_j).

The independent quotient components prove this formula by subtracting the quotient dimension. In a larger tree use the actual-cut virtual rank formula of the trace note. A trace or flag containing further ground subspaces has their ordinary explicit support lists in the same queries. All separator copies retain separate label multiplicities for tensor-domain counts, while repeated copies do not increase the spatial rank.

On the original side of CSP-0003 use the known generic codimension-two section rank oracle (Raz--Wigderson). On the complementary Gale side use union-cardinality truncation on missing rows as in [Gale complement potentials](gale_complement_potential_20261211.md). The formation above never forms a Gale basis or quotient representation. Each local rank oracle is the corresponding certified few-heavy carrier Rado formula or another already proved procedure on these rank tables. For a fixed number of refinement rounds or polynomially supplied candidate tree, the total input and oracle complexity is polynomial bit complexity. If the tests reject, report UNCLASSIFIED; this does not establish a lower bound or dependence.

## 6. A family that exceeds the simultaneous flag budget

Let b=2 and take s>=3. Use original rows a,b,c_j,p_j for j=1,...,s, with all c_j,p_j distinct and a,b common. In the generic two-moment code, group G_j has three original light labels on triples abp_j, ac_jp_j, bc_jp_j. Its spatial span is the two-dimensional section on abc_jp_j; its three distinct lines have tensor rank 3, since assigning two independent lines to one slot and the third to the other witnesses independence.

Take the outside bag to contain two distinct column labels on the same row support {a,b,c_1,...,c_s}. Its spatial span L is the s-dimensional moment section on those rows. The common-anchor coordinate quotient identifies the child two-planes with the independent pairs of surviving coordinates c_j,p_j. Projection modulo X_O=L leaves one independent private p_j coordinate per group, so the G_j form the quotient components. Their cuts L_j are the lines on abc_j, with direct sum L.

No original child triple belongs to L: all have the private row p_j in their support. Thus all true traces are zero. But the three light labels, modulo L_j, project onto three copies of a nonzero spatial line. Their two-direction quotient image has rank 2, so the group response dimension is 3-2=1. Each line message is exact by the scalar response proof. The group coefficients are independent across groups; their generic response coefficient lines are pairwise distinct (independent GL_2 actions witness this), and for s>2 they cannot be put into a direct union of maximal coefficient flags in two dimensions. The old simultaneous independent-flag test on the full cut rejects, although the response splits spatially. Quotient-component refinement avoids that unnecessary orbit requirement.

The two outside labels fill the complete boundary square, giving local rank 2s even after the line messages. Equation (3) yields total tensor rank 2s+sum_j(3-1)=4s, and original domain dimension 2s+3s=5s. Hence N=s. The full spatial span of dimension 2s is also a potential witness of value 5s-4s=s. Equivalently the leaf augmentations (all lines) and outside few-heavy local tests are exact, so the potential gluing theorem applies. The original observation graph has 2+2s rows, 3s+2 columns and 11s+4 observations; the generic Jacobian rank is 10s+4. This is exactly its dimension ceiling 2[(2+2s)+(3s+2)]-4.

This family exhibits hidden responses beyond the one-frame flag budget. It does not separate every global few-heavy test (there are only two heavy original columns in this particular example). Combining such blocks with the earlier wide-interface path permits other local arrangements to be treated separately; any such use must actually pass the local tests.

**Falsifier to arbitrary splitting:** in a spatial plane take three distinct section lines and b=2, with L a fourth distinct line. Each individual trace and individual response on L is zero. The three combined tensors generically have rank 3, and their quotient modulo L has rank 2. Thus the combined boundary response has dimension one. Treating the three sections as independent sources on the boundary would predict zero. Their quotient spans are identical, so the rank-connectivity test correctly forbids that split. This is the connecting obstruction of the trace note, not a failure of the rank-only direct-sum test.

## 7. Provenance and remaining question

The historical E6 relation-carrier reduction and G6 affine-forest result isolate relations before representation; the new mechanism is to make the separation relative to the actual outgoing cut and independently transmit the resulting source components. It combines the earlier E7 actual-cut, trace, flag and Gale identities with standard submodular direct-sum recognition. No priority claim is made for the elementary direct-sum identities or generic GL action. No comprehensive literature priority has been established for their combination.

The unresolved obstruction is now localized further: a quotient-connected block can have a partial wide response with genuinely shared hidden dependencies, not captured by exact traces, one-frame flags or this decomposition. The certificate is polynomial only on the stated successful class; unrestricted CSP-0003, general PIT and P versus NP remain open. No experiment, solver, script for mathematical computation, model, compiler or formal verification was executed. This is a working written proof pending independent review.

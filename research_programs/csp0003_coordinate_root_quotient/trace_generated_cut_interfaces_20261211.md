# Trace-generated interfaces and a connecting obstruction for generic tensor rank

11 December 2026. Working proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. Contract: transmit original traces, not a basis of the response

Let K be an infinite field, V a finite-dimensional K-space, and U_i a finite labelled family of subspaces. Write F=K(y_i), with all entries of the b-vectors y_i independently generic. For a section family I, define

    H_I = sum_{i in I} (U_i)_F tensor y_i,
    R_I = dim H_I,
    N_I = sum_{i in I} dim U_i - R_I,
    f_I(Z) = sum_{i in I} dim(U_i intersect Z) - b dim Z,
    P_I = max_Z f_I(Z).

Spatial witnesses Z are over K. The restriction inequality P_I<=N_I holds universally. The coefficient dimension b is arbitrary, including variable b in an explicit input.

The preceding [tree amalgamation theorem](rank_only_tree_amalgamation_20261211.md) handles one-dimensional separators, and larger separators when the response is zero or full. This note handles a different, genuinely partial large-dimensional response. It retains the original coefficient LABEL on every transmitted trace. Copying that label into an independently generic direction would in general give the wrong rank.

Partition the original section labels into bags I_v of any rooted tree. Let X_J=sum_{i in J}U_i for a label set J, and V_v=X_{I_v}. For each edge e=vw let I_{e,v}, I_{e,w} be the label sets on the two sides. Define the actual cut separator

    L_e=X_{I_{e,v}} intersect X_{I_{e,w}}.

Unlike the previous line-interface theorem, we need not have L_e contained in V_v or V_w. Enlarge each spatial bag conceptually to

    S_v=V_v+sum_{e incident to v} L_e.

The enlargement introduces NO new section label. In particular it does not introduce any tensor image on an interface merely because that interface is spatially present.

For a child branch with original label set I_w, its response on its outgoing interface L_e is

    B_w=H_{I_w} intersect ((L_e)_F tensor F^b),
    d_w=dim B_w.

A candidate trace family consists of one K-subspace T_{e,i} <= U_i intersect L_e for each i in I_w (zero allowed). Call it exact when

    B_w=sum_{i in I_w} (T_{e,i})_F tensor y_i.             (1)

The right side is always contained in B_w. Therefore an independently proved exact rank, or even a certified lower bound, equal to d_w establishes (1). This is an equality certificate, not a conjecture that every response has such a form. Neither the traces nor the tensor response need to be expressed as symbolic vectors in the algorithm.

## 2. Arbitrary cut trees and virtual ranks

Fix a node v, and let B_e be the original label set in the branch incident to v through e, including the parent branch if there is one. Put X_e=X_{B_e}. Choose, for the proof only, a complement E_e to L_e in X_e.

**Lemma 1.** The sum S_v+sum_e E_e is direct modulo S_v and is the full original spatial span. In particular X_e intersect S_v=L_e. For a connected side of a cut, the span of its enlarged bags is its original section span.

Proof. Suppose z+sum_e x_e=0 with z in S_v and x_e in E_e. Express z=z_0+sum_e l_e, with z_0 in V_v and l_e in L_e. For a fixed e, x_e+l_e belongs to X_e and also to V_v+sum_{f!=e}X_f, hence to L_e by its definition as the full cut intersection. Thus x_e lies in L_e and is zero. This proves independence. Every original section lies in the displayed sum, so it spans. Every added separator on a connected side belongs to that side's original span: an internal cut has one of its two original sides contained in the connected side, and the outer boundary cut is contained in both original sides. This proves the last assertion. QED.

Let J be ANY subspace of S_v whose sum-ranks with original section spans can be queried; J need not lie in V_v. For D a set of distinct incident edges, let B_D=union_{e in D} B_e and l_e=dim L_e. Lemma 1 gives the exact virtual rank formula

    dim(J+sum_{e in D}L_e)
       = dim(J+X_{B_D})-sum_{e in D}(dim X_e-l_e).        (2)

Indeed replace each X_e by L_e+E_e and subtract the independent dimensions of the E_e. Each l_e is the difference of three ordinary subfamily ranks. Equation (2) computes the rank of the enlarged bag as well as local sums with virtual separator copies, using only original or explicitly ground-generated sum-ranks. Multiple copies of a separator do not change its spatial span.

This removes the earlier maximum-weight-tree equality requirement if actual cut separators are used instead of the adjacent-bag intersections. Every supplied label-partition tree has the enlarged spatial structure; the substantive issue is whether its local rank/response tests succeed. There is no assertion that arbitrary trees have small or easily transmitted separators.

## 3. Exact rank messages with dependent trace families

At each node use a local arrangement consisting of the original labels in I_v and the transmitted families from its children. Each exact trace uses the same original label i, and no label occurs twice in the local arrangement: the child subtrees are disjoint and exclude I_v. Denote the local tensor rank by R_loc and its domain dimension by D_loc, so N_loc=D_loc-R_loc. For each trace child w put

    t_w=sum_{i in I_w} dim T_{e,i},    n_w=t_w-d_w.

Here n_w is its trace tensor nullity and may be positive. Empty traces have t_w=d_w=n_w=0. One can also use the previous messages:
- for a zero response, no sections;
- for a full response on L_e, b copies of L_e with new independent generic directions;
- for a partially responding line, d_w copies of that line with new independent generic directions.

For the last two representations t_w=d_w and n_w=0. Their ranks are computed using (2). All introduced virtual labels are distinct.

Assume exact rank procedures for the local arrangement and, at a nonroot node, for its augmentation by b new copies of L_parent. Write R_plus for the latter rank. Then

    R_v = R_loc + sum_w (R_w-d_w),
    N_v = N_loc + sum_w (N_w-n_w),
    d_v = b dim L_parent + R_loc-R_plus.                (3)

Proof. Work in the quotient by S_v tensor F^b. The child images project into independent ambient subspaces by Lemma 1, and the projection of each has kernel B_w and rank R_w-d_w. Hence the intersection of the total image with S_v tensor F^b consists exactly of the local original image plus child responses. This remains true when the parent interface square is inserted. For exact traces the representation is an actual equality over the original generic coefficient field. For full/zero messages the represented subspace is independent of choices of frame. For a partial line message, a simultaneous GL_b change of all original coefficient vectors in that entire child subtree can send its coefficient response subspace to any subspace of the same dimension, leaving all other children and the local labels untouched. The usual specialization argument from the previous theorem shows that its replacement by an independent generic frame gives the correct generic local rank, both with and without the parent augmentation. The same proof works when some other children use exact traces, because their labels are disjoint from the transformed subtree's labels. No GL change is used to destroy correlations among traces of a single child.

This proves the rank identity. The original domain size equals D_loc+sum_w(D_w-t_w), where D_w is the original child domain size. Subtract the rank identity to obtain the nullity identity. The b independent parent copies span its full square, of dimension b dim L_parent. The rank increment is this dimension minus the actual response dimension. This gives the last identity. QED.

After computing (3) at a nonroot node, accept any of the certified message forms just described. In the exact trace test, independently query the rank of the candidate trace arrangement with the ORIGINAL labels and generic y_i; equality to d_v proves (1). A lower bound equal to d_v also suffices. For example partition the candidate labels into b slots and compute the sum of their spatial ranks in those slots. Specializing each direction to its assigned unit vector shows this sum is a lower bound. If it equals d_v, no full trace rank computation is needed. A deterministic greedy slot assignment is an optional sufficient test, not a claimed complete search. A trace rank greater than d_v would indicate an error in the input or computations, not a new successful certificate.

If none of the message forms is certified, return UNCLASSIFIED. At the root no outgoing response is required. This is a safe successful-query algorithm, not a claimed generic-rank decision on every input.

## 4. Potential composition without independent or complete traces

**Theorem 2.** Suppose every node succeeds in the rank algorithm and each of the two required local augmented families satisfies potential equals nullity. Then P_v=N_v on every subtree, hence P=N on the full arrangement. For the trace families themselves no potential-equality assumption is required; they need only be certified as rank-exact responses.

The proof uses the potential function f_I, which is supermodular on the lattice of spatial subspaces: intersection dimensions are supermodular and dim Z is modular. For an exact trace child take a maximizing original child witness A_w over K, with f_{I_w}(A_w)=N_w by induction. Let Z_loc be a maximizing local augmented witness and W=Z_loc intersect L_e. Define the new child witness Z_w=A_w+W. For T_i=T_{e,i} write f_T for its potential function. Then

    f_{I_w}(Z_w)
      >= N_w+f_{I_w}(W)-f_{I_w}(A_w intersect W)
      >= N_w+f_T(W)-f_T(A_w intersect W)
      >= N_w+f_T(W)-n_w.                               (4)

The middle inequality is important when candidate traces are smaller than the true intersections U_i intersect L_e. For T_i<=U_i the difference dim(U_i intersect Q)-dim(T_i intersect Q) is the dimension of the image of U_i intersect Q in U_i/T_i, hence is nondecreasing under inclusion of Q. Therefore f_{I_w}-f_T is nondecreasing. The last inequality follows from the universal potential bound for the trace map, even if its own potential is not exact. In particular no need to find a trace maximizer or to assume its sections are independent.

Since Z_w contains W, adding it to Z_loc saves at least dim W spatial dimensions. Together with (4) this contributes at least

    N_w-n_w+sum_i dim(T_i intersect Z_loc)

to the original objective in the assembled witness, beyond the local original-section terms. This is precisely the trace contribution in the local augmented potential plus its corrected child nullity.

For a zero response use a child maximizer without an additional constraint. For a partial line response of dimension d_w, use the child maximizer containing L_e when Z_loc contains that line, otherwise an unconstrained child maximizer. The constrained value is N_w+d_w-b. For a full response use a child maximizer containing L_e, of value N_w; the overlap with Z_loc saves at least dim(Z_loc intersect L_e), supplying the b virtual copies' contribution. These are the earlier witness rules. For completeness the requisite constrained identity follows by adding b copies of a nonzero parent L to the local family, using its assumed exact potential and rank R_plus, and gluing the resulting local witness by the very same child rules. The augmented subtree's nullity is N_v+d_v. Its maximizer can be enlarged to contain L because the b added copies' increase in intersection dimensions covers the entire spatial dimension increase. Removing their contribution gives the maximum of the original subtree objective under containment of L:

    max_{Z contains L} f_{I_v-subtree}(Z)
            = N_v+d_v-b dim L.

This argument applies at each induction step, with or without the parent augmentation, and needs no constraint assertion for arbitrary subspaces of L. Equation (4) supplies the necessary arbitrary-intersection rule for a trace child.

Finally sum Z_loc and all Z_w. The overlap savings just described can all be charged: when adding each Z_w the previous sum contains Z_loc. Each original section belongs to one subtree or the local bag, so its intersection dimension can only improve in the assembled witness. The resulting potential is at least N_loc+sum_w(N_w-n_w)=N_v, by (3). The universal opposite inequality proves equality. QED.

The same lower-bound argument, using local/child potential maximizers rather than assuming exactness, shows that if EVERY outgoing message is an exact trace then the final potential gap is at most the sum of the local augmented potential gaps (the trace nullity correction appears on both sides). Thus trace amalgamation cannot create a new gap when all local ones vanish. No gap bound is claimed for arbitrary guessed traces.

## 5. The missing information is an exact connecting map

Let I be any arrangement, L a K-subspace of its ambient space, T_i=U_i intersect L the TRUE traces, and U_i'= (U_i+L)/L the projected sections. Write N, N_T, N_Q for their three generic tensor nullities, R_T for the trace image rank, and d for the actual boundary response dimension. Rank-nullity immediately gives

    h := d-R_T = N_T+N_Q-N >=0.                         (5)

There is a more informative exact sequence. Let K_T, K_I, K_Q be the kernels of the three tensor maps (with original labels and the same coefficients). For a relation among the quotient sections, choose lifts to U_i; their tensor sum is in L tensor F^b. Its residue modulo the trace image is independent of the lifts. This defines a surjective connecting map to B/(sum_i T_i tensor y_i), since every boundary response comes from a tuple of original sections. A quotient relation lies in the kernel of this map iff its lifts can be adjusted by trace terms to have zero tensor sum. Thus

    0 -> K_T -> K_I -> K_Q -> B/(trace image) -> 0

is exact. Equation (5) follows again by taking dimensions. In particular the trace criterion is automatic if the quotient tensor map is injective: there is no quotient relation that can generate a hidden boundary response. A weaker sufficient criterion is that all quotient tensor relations lift to original ones, without assuming the absence of relations. This is a precise obstruction in the relation-space formulation of E6, rather than a bound on the number of cycles.

For a candidate T_i smaller than the true traces, its untransmitted response dimension is exactly h plus the rank difference between true and candidate trace images. This identifies two distinct possible failures: a genuine connecting obstruction or insufficient formation of traces. It is not justified to infer which from a failed candidate alone.

## 6. Formation from original support lists and the complementary side

For the rank-a row-code problem, U_i=ker X intersect K^{S_i}, where X is a generic a-row matrix, use the original-circuit support rank oracle of Raz--Wigderson as in the preceding notes. For a cut e take the intersection C_e of the two unions of ORIGINAL row supports on its sides. Always L_e<=ker X intersect K^{C_e}. If the cut rank l_e equals max(|C_e|-a,0), then L_e is exactly this coordinate section. Every true trace is then the section on S_i intersect C_e and can be formed by a fixed a-anchor basis within that support. This works uniformly even for variable a, without enumerating all (a+1)-subsets of the row set.

Even for noncoordinate separators, for fixed a one can enumerate the original (a+1)-circuit supports within each S_i. Test each such circuit for membership in the span of the opposite-side original sections by a rank comparison, keeping the ones that pass. Their span is a candidate T_i<=U_i intersect L_e. It need not be the whole intersection; the test (1) determines whether it suffices to transmit the tensor response. For rank two this enumeration is polynomial in the explicitly given row count. For variable a it may be exponential, so only the preceding coordinate-boundary test or a supplied polynomial-sized candidate list is claimed in that regime. Use an ordinary greedy independent subset of the kept circuit list as a basis of labels, not as a symbolic vector basis.

In both versions the spatial sums of local original and trace subspaces, together with any original branches X_e, are ranks of explicit circuit support lists. Equation (2) supplies the virtual full separator rank oracle. Quotients by saturated separator sums use the same table with the saturated edge list adjoined to every argument, subtracting its own rank. The rank and potential oracle for a family with at most b multidimensional relation carriers (few-heavy Rado) is available on these tables. As before, b copies of a full interface generate a restricted-saturated family on their sum; quotienting by this sum gives the known nullity and potential offsets. This lets one perform the two local tests in (3) without increasing the heavy-count bound merely by full virtual copies. The trace family rank may use the same few-heavy oracle or a successful slot lower bound, and does not have to satisfy potential equality. All tests are deterministic polynomial-bit for fixed a, with the noted coordinate alternative for variable a, supplied trees, and polynomial input/oracle size. At most the original number of labels is transmitted at any one edge, and each trace is formed by at most a polynomial number of ground-label queries. The total descriptions across all edges remain polynomial. No recursively expanded response basis, determinant evaluation, numerical sample of a generic point, or matrix representation is needed.

This also applies to the complementary arrangement of [Gale complement potentials](gale_complement_potential_20261211.md). There the ground elements are the coordinate restriction functionals on the row code, with uniform rank on row-index sets and section spans from missing-row lists. For each label, form the span of all ground elements belonging to its D_i and to the opposite-side span; these membership tests use the explicit uniform rank oracle. This is a polynomially formed candidate trace even when the true intersection is not generated by these ground elements. All sum-ranks for (2) remain union-and-truncation ranks. If the complementary tree accepts, the Gale gap identity transfers both rank and potential equality to the original graph. Thus the partial-wide trace certificate works on either side of the known tensor duality, not only on a common-anchor coordinate quotient.

For an implicit noncoordinate quotient with only a rank table of original section labels, (2) still holds but arbitrary intersections with individual sections cannot be formed from that table alone. The extra explicit ground support oracle just described is a necessary part of the stated formation algorithm. A supplied actual trace family with its augmented rank oracle is an alternative input contract.

## 7. Examples and falsifiers

**Unbounded partial-wide interfaces in the rank-two completion contract.** Take b=a=2 and a path with k>=3 bags, one original column per bag. Choose pairwise disjoint boundary row sets C_1,...,C_(k-1), each of size l_j+2 with l_j>=2, and disjoint private row sets P_v of at least four rows. The v-th column has support P_v union its adjacent boundary row sets. Each spatial separator is the full two-moment section on C_j: consecutive bags contain it, and the two cut-side row unions meet exactly there. The response of the left subtree to its outgoing boundary is L_j tensor y_v, where v is its last bag. Indeed all other subtree sections have zero coordinates on C_j, so every response must have the last section's coefficient direction there; conversely that last section contains L_j. Thus the response is genuinely partial of dimension l_j in a 2l_j-dimensional boundary square, and is exactly the original trace of one label. The same holds for any chosen orientation of the path.

Root the path at an endpoint. Every node has at most one incoming trace section and one original section. Their two generic directions are independent, so the local map is injective. For the parent-augmented test quotient by the parent square; at most two multidimensional sections remain. Both local exact tests follow from few-heavy Rado. Every edge message is one multidimensional section with the original adjacent label; n_w=0. The whole arrangement has N=P=0 by (3)--(4). The original global carrier family has k multidimensional spaces (each contains at least one boundary section of dimension >=2), so its few-heavy bound fails for k>2. The earlier scalar-wide tree rejects every nonroot response in this path. This new certificate is not just a scalar line decomposition or a common-anchor theorem.

**Dependent messages must be charged.** Let b=2 and a nonzero line L. A child with three labels each equal to L has full response dimension two but original nullity one. Let the parent have one section L+Kp of dimension two, where p is independent of L. The actual cut is L. If the child is transmitted as three original traces, t=3 and n_trace=1. The local image rank is three (the full L square and one extra line from p), with domain dimension five, so local nullity is two. Equation (3) gives total nullity two; adding child nullity without subtracting trace nullity gives the false value three. The example is also a coordinate-section instance: take three equal original triple supports and a parent support of four rows containing that triple. These exact counts expose double-counting of child relations.

**Hidden response with zero traces.** In a two-dimensional spatial plane take three distinct lines, with b=2. Their tensor images have rank three generically (two independent lines in the first coefficient slot and the third in the second witness it). A fourth line L distinct from them has a two-dimensional tensor square. The quotient arrangement consists of three copies of a one-dimensional space, so N_Q=1 and N=0, N_T=0. By (5) its boundary response dimension is one despite all true traces being zero. Take the spatial direct sum of two independent copies of this example, with distinct original labels, and take as boundary the direct sum of their fourth lines. The boundary dimension is now two, the response dimension is two out of four, all true traces are zero, and no trace family can represent it. Adding a parent with that boundary as its section realizes the cut in a two-bag tree. The trace algorithm rejects it, correctly exposing a genuine connecting obstruction rather than making an independent-response assumption. This is an abstract subspace counterexample, not asserted to be a generic original row-support example.

## 8. Attribution and review boundary

Antecedents: scalar common-boundary gluing (historical A contribution), the G6 affine-forest interface theorem, E6 carrier and relation-space recurrences, the prior E7 rank-only tree and Gale complement notes, and the Lovasz/Raz--Wigderson generic-section theorem. Equation (5) is a rank-nullity identity and its exact sequence is elementary linear algebra. The proposed new contribution is their combination: actual cut enlargement and virtual rank (2), same-label dependent trace transmission, the supermodular witness (4) for arbitrary local intersections, and explicit original/complement ground-support formation. The prior independent GL action remains confined to partial line messages. No priority claim is made for elementary exact sequences, saturation or the known Gale/tensor duality.

Review priorities: no label duplication or hidden genericity, proof of (2) for arbitrary cuts, trace-containment and nullity correction, the middle inequality in (4), the conditional induction for mixed message kinds, and input-size bounds. General CSP-0003, general PIT and P versus NP remain open. The connecting-map rank for a hidden partial-wide response still lacks a general combinatorial oracle; the result isolates that missing implication. All proof, calculations and counterexamples are written derivations; no model, solver, script, compiler, experiment or formal verifier was executed.

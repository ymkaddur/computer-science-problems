# Rank-only probes for hidden wide responses with simultaneous flags

11 December 2026. Working proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. The target beyond exact traces

Use the tensor rank, cut separators L_e and enlarged spatial bags S_v of [trace-generated cut interfaces](trace_generated_cut_interfaces_20261211.md). The response B of a branch on a cut L is its actual generic tensor image intersected with L_F tensor F^b. Define, for a spatial subspace Q<=L over the row field K,

    d(Q)=dim_F(B intersect (Q_F tensor F^b)).

In particular d(L) is the complete response dimension. These numbers can be computed without forming B: add b copies of Q with independent generic coefficient vectors, and subtract the resulting rank increase from b dim Q. At a node with accepted child messages, the two-rank formula in the preceding note computes this increment locally. A full augmented square can be quotiented out before the few-heavy carrier test, using the rank table for the probe Q. The extra probes need not be original sections.

We give an exact rank certificate for partial wide responses that may have no nonzero trace of any individual original section. Unlike exact traces, the new messages do NOT automatically preserve potential equality. They do preserve the protected generic rank under the explicit tests below.

## 2. Spatial splitting and coefficient intersections

Suppose L admits a K-basis of lines

    L = direct sum_{j=1}^ell l_j.

These are given as rank-query ground lines or explicitly supplied spatial subspaces with augmented rank queries. Put d_j=d(l_j). Each restriction of B to l_j tensor F^b has the unique form l_j tensor D_j with D_j a coefficient subspace of F^b of dimension d_j.

**Splitting test.** If sum_j d_j=d(L), then

    B = direct sum_j (l_j)_F tensor D_j.                (1)

The right side is contained in B, is direct because the l_j are spatially independent, and has the certified full dimension. This is an exact equality test, not a generic assertion about arbitrary boundaries.

Suppose (1) holds. For distinct i,j, any diagonal line q_ij in l_i+l_j different from either coordinate line has

    d(q_ij)=dim(D_i intersect D_j).                    (2)

To prove this choose nonzero vectors u_i,u_j on the two lines and write the diagonal generator as alpha u_i+beta u_j with alpha,beta nonzero. Its tensor with z lies in (1) iff alpha z belongs to D_i and beta z belongs to D_j, equivalently z lies in their intersection. No coefficient or orientation of the diagonal needs to be computed. Its spatial membership and distinction from the two basis lines are rank tests.

More generally, choose a subset J of the line indices and a hyperplane M in L_J=sum_{j in J}l_j that contains none of those individual lines. The quotient L_J/M has dimension one, and projection to it maps each l_j by a nonzero scalar. By (1) the projected coefficient image is exactly sum_{j in J}D_j. Therefore

    dim sum_{j in J}D_j = sum_{j in J}d_j - d(M).        (3)

When J contains a single line, M=0 suffices. For larger J, M can be formed by a spanning tree of available diagonal lines: for a tree on J take one q_ij for every edge. Their generators are independent by removing leaf coordinates successively. Their common annihilator is a line with no zero coordinate, since each tree edge relates two annihilator coordinates by a nonzero ratio. Hence their span is a hyperplane containing no coordinate line. This forms a valid probe with only ground labels, if a connected graph of the required diagonals is available. If not, reject this test rather than assuming a ground-generated hyperplane exists. Alternatively a supplied rank-query M can be verified by dimension and line-membership tests.

These identities reveal information genuinely absent from the single scalar d(L). They use only spatial rank probes and tensor rank increments, not the symbolic response or its coefficient vectors.

## 3. Simultaneous independent flags

Discard the indices with d_j=0 and put all indices with d_j=b in a set J_full. Their full response is S_full tensor F^b, where S_full=sum_{j in J_full}l_j. The remaining indices have 0<d_j<b.

Partition these partial indices into nonempty groups C_1,...,C_s, and order each group by nondecreasing d_j. Require:

1. In each group, every consecutive pair in that order admits a diagonal q_ij for which d(q_ij)=min(d_i,d_j).
2. Let j_r be the last index of group C_r. For their representative span choose a hyperplane M as in (3) and require d(M)=0. When there is only one group this test is vacuous.

By (2), within each group the coefficient spaces form an inclusion chain, including equality when dimensions match. Put h_r=d_{j_r}. By (3), condition 2 is precisely directness of their maximal coefficient spaces, and in particular sum_r h_r<=b. These are simultaneous conditions; checking pairwise zero intersection of the maximal spaces would not suffice.

**Theorem.** Under these conditions the branch response is equivalent, by a SINGLE invertible change in coefficient space F^b, to the response of the following virtual arrangement:
- b copies of S_full, if it is nonzero;
- for each group C_r and k=1,...,h_r, one spatial section

      W_{r,k}=sum_{j in C_r: d_j>=k} l_j

  with its own independently generic coefficient vector.

All virtual labels are fresh and belong only to this one child message. Its generic image dimension equals d(L). Its total domain dimension is also d(L), so its message nullity is zero.

Proof. Each chain of coefficient spaces has an adapted basis of its maximal space: extend a basis successively along the chain. Directness of the maximal spaces makes the union of those adapted bases linearly independent. Extend that union to a basis of F^b. Thus there is a simultaneous GL_b transformation sending these basis vectors to any prescribed independent frame of sum_r h_r vectors; the full response on S_full is invariant under that transformation. In the new frame, (1) is exactly the image of the stated virtual family. A generic independent choice of coefficient vectors for all W_{r,k} is such a frame, since their number is at most b. The b full-square directions can independently be chosen to span the whole coefficient space, and their spatial support is disjoint from that of every W_{r,k}. Hence this family has no kernel: the partial virtual directions are independent and the full-square domain is independent in its separate spatial summand. Summing the dimensions of W_{r,k} over k,r counts d_j once per level, giving sum_{partial j}d_j; the full part adds b dim S_full. The total is d(L). QED.

The proof is valid over the generic coefficient field. For generic rank computations at the parent, the GL transformation is an existence argument: specialize the branch on a nonempty open set where the certified rank identities hold and send its actual adapted frame to a maximizing frame in the parent local problem. Different branches have disjoint original section labels and may be transformed independently. Traces from other branches keep their original correlations. Conversely every certified branch response is in the orbit represented by this virtual family, giving the matching generic upper bound. This is the same two-direction rank proof used for scalar lines, now with the FULL chain/directness invariant preserved, not with separately randomized responses on each line.

A tree algorithm may mix exact traces, zero/full messages, scalar lines, and these flags. Use the same rank recursion (3) in the preceding note, subtracting d_w from each child rank and its trace nullity when computing nullity. The only new cost is the polynomial number of spatial probes at a node. Once the actual response is certified, the message has at most b partial virtual sections, plus b identical full-square copies; each section is a span of known ground lines. The full part can be saturated and removed as before. A single flag is the simplest special case. A collection of independent distinct response directions is another special case, with singleton groups. The group partition may be supplied or formed by simple tests (e.g. try all partials in one chain, or each partial as a singleton); no complete search for the optimal flags is claimed. There is no enumeration over coefficient subspaces.

## 4. Formation and rank cost

For original generic rank-two completion, ground lines are the affine circuits on original triples. Enumerate them and keep those lying in both side spans of the cut, by the original support rank oracle. Greedily choose a line basis of L from them; if they do not span L, this flag test rejects. For each needed diagonal, scan the ground lines and check rank two of the pair span and membership of the candidate, rejecting either equal coordinate line. This uses only circuit support rank. Form M by a spanning tree of the diagonal graph on the representative indices, or use an explicit supplied probe. The family of all ground triples is polynomial in the explicitly given number of rows. For variable row codimension a the same enumeration can be exponential; only a supplied polynomial-sized ground basis/probe list or another explicit formation rule is covered uniformly in a.

On the complementary Gale side the ground lines are coordinate restriction functionals, and their spatial rank table is just union cardinality truncated at m-a. A ground-generated cut and available diagonals can be tested by that table; many cuts lack a suitable diagonal, in which case the test must reject. We do not synthesize sums of vectors of unknown orientation from rank data. This formation limitation is explicit.

Every probe Q is ground-generated, lies inside the parent L, and thus in the enlarged local S_v. Its rank augmentation is formed by adding its ground list to the local rank queries (the virtual-cut rank formula of the preceding note accounts for any full separator copies). Use the few-heavy carrier rank test after quotienting full virtual squares; or another established exact local rank procedure on the formed rank table. For each probe whose rank procedure rejects, reject the proposed flag certificate. There are ell line probes, at most ell-1 successive diagonal probes within a supplied group partition, and one representative-hyperplane probe. A polynomial number of candidate partitions or bases may be tried; the stated algorithm never searches exponentially many partitions. Every accepted rank value is exact, with polynomial-bit input and oracle complexity. The certificate does not guarantee success on all trees or all boundary responses.

## 5. A hidden partial-wide response in an original completion pattern

Use the generic two-moment code on rows a,b,c,d,p,q, with six light section labels on triples

    abp, acp, bcp,       abq, adq, bdq.

Take these as a child bag. Take a parent label on the four-row support abcd. The child spatial span is the direct sum of the two-dimensional moment sections on abcp and abdq, since their coordinate intersection is just ab and has zero moment-section dimension. Each group of three child triples is a set of three distinct lines in its two-plane, and their generic two-direction tensor rank is three (assign two independent lines to one slot and the remaining line to the other). Thus R_child=6, N_child=0.

The boundary L is the two-dimensional moment section on abcd, with basis lines l_1=c_abc and l_2=c_abd. Each child plane contains its corresponding boundary line. The intersection of the three-dimensional tensor image of that plane with the two-dimensional boundary square has dimension one. To see it via rank-nullity, quotient the plane by that line: the three projected section lines are nonzero and identical as spatial lines, so their two-direction tensor rank is two. Hence d_1=d_2=1. The two planes split spatially, so the complete response dimension is two and the splitting test passes.

No original child triple line is contained in L: each contains its private row p or q with nonzero affine-circuit coefficient. Thus every true trace is zero and the connecting obstruction of the preceding note has dimension two. This is a genuine hidden partial-wide response in the original rank-two contract, not just an abstract subspace example.

The two coefficient response lines are independent generically, since the two groups have disjoint labels and their simultaneous GL_2 actions can be chosen independently. The ground diagonal c_acd lies in L and is distinct from each l_j (it has nonzero c and d coordinates); equation (2) gives d(c_acd)=0. Thus the singleton flag groups are directly certified. The virtual message consists of l_1,l_2 with independent directions. The parent section L has another independently generic direction. Its local image plus the message is all L tensor F^2, of rank four (on each coordinate line the two directions span F^2). Rank recursion gives R_total=4+6-2=8, equal to total original domain dimension 6+2. The generic stress nullity is zero, hence the universal potential inequality gives P=0 as well on this example.

The example is directly computable by the original few-heavy theorem too (only one multidimensional section), so it is evidence of genuinely hidden message formation rather than a claim of a globally new hardness regime. It can also be attached along a disjoint four-row boundary to the endpoint bag of the wide-interface path example in the preceding note. Add those four rows to that endpoint's original heavy support, with no other path bag touching them, and use the six light triples above as its additional leaf child. All path separators are wide and partially transmitted by traces, the new leaf separator is hidden and flag-certified, and every local few-heavy test still uses at most two multidimensional sections after the full-square quotients. The global heavy-carrier count is unbounded; neither the scalar-wide tree nor the trace-only message scheme handles that particular tree. The rank remains full original domain by the same rank recursion and independent directions on the disjoint endpoint boundary. No numerical experiment is used.

## 6. Exact obstructions and potential scope

**Pairwise disjoint is not direct.** Three distinct one-dimensional coefficient subspaces of a two-dimensional space have pairwise intersection zero, but their sum has dimension two, not three. Equation (3), not a pairwise test, detects this. This is the same distinction between local and global independence that invalidated pairwise cactus and rank-table shortcuts in the earlier notes.

**A cross-ratio obstruction beyond flags.** Take four independent spatial lines with generators e_1,...,e_4, and b=2. A split response B(lambda)=direct sum_j e_j tensor D_j has coefficient lines D_1=span(f_1), D_2=span(f_2), D_3=span(f_1+f_2), D_4=span(f_1+lambda f_2), for lambda distinct from zero and one. For different lambda these arrangements have exactly the same line dimensions, pairwise intersections and subfamily-sum ranks. But they are not in the same simultaneous GL_2 orbit with labelled spatial lines: preserving the first three coefficient lines forces a scalar transformation.

They can even be distinguished by a spatial rank probe. Take the two-plane Q defined in the e_j basis by x_3=x_1+x_2 and x_4=x_1+lambda x_2. A tensor response in Q tensor F^2 has coefficient vectors z_3=z_1+z_2, z_4=z_1+lambda z_2. Membership in the first three D_j forces z_1=alpha f_1,z_2=alpha f_2. For B(lambda) every alpha works, whereas for B(mu) with mu!=lambda only alpha=0 works. Thus d_lambda(Q)=1 and d_mu(Q)=0. The coefficient pairwise rank tables cannot replace the orbit geometry. These are abstract response-space counterexamples; no claim that every fixed cross-ratio family is produced by a generic original coordinate-section branch.

**Potential.** Exact trace messages have the supermodular witness-transfer rule of the preceding theorem. The flag message need not consist of subspaces of original labelled sections; its virtual directions and spatial supports may be generated by quotient relations. The trace argument does not automatically transfer P=N. The rank theorem is unconditional under its explicit tests, but global potential equality needs a separate proof when such a flag message is used (or follows from N=0 as in the example). There is a safe special extension for spatial saturation: if the certified response is S tensor F^b for a known ground-generated S<=L, with no other component, and both the child and its augmentation by b copies of S have exact potential, then the child has a maximizing witness containing S, because the augmentation's nullity is N_child+b dim S and a maximizer can be enlarged to contain S. The old full-message witness rule applies to this proper spatial subset of a larger separator. This special proof does not cover arbitrary partial flags.

The rank tests and exact orbit argument are a constructive route around some hidden responses, not a proof of a universal rank table for arbitrary coefficient configurations or a general potential gap equality.

## 7. A potential-exact certificate for hidden independent line responses

The preceding rank theorem can be strengthened to potential equality in a useful class, without enumerating all subsets of the outgoing boundary lines. Allow a full spatial summand S_full of the response, and assume every partial virtual section W_(r,k) is a line (equivalently the partial flag groups are singletons after equal spatial lines are identified). Several virtual copies of the same line l_j are allowed: their multiplicity is d_j. There is no assumption that these virtual line labels were original sections.

Write f for the original child's potential objective and N for its nullity. Suppose the child is already certified potential-exact, and the following constrained tests succeed:

- If S_full is nonzero, its augmentation by b full copies of S_full is potential-exact.
- For each partial spatial line l_j, its augmentation by b full copies of l_j is potential-exact.

These are at most one plus the number of partial spatial lines extra local tests. For a subtree, these augmentations are computed by inserting the indicated square in its top enlarged spatial bag, leaving all already certified child messages unchanged. The local augmented rank and exact potential suffice by the composition argument below. All full augmentation squares can be saturated before the local few-heavy test.

**Theorem (line-probe potential transfer).** In addition to the earlier exact trace, zero/full and scalar messages, an accepted tree may transmit the above independently framed partial lines and full spatial summand, with these extra constrained tests. If the required local augmentations are potential-exact, then the original global potential equals its generic nullity. No test of every subset of partial lines is needed.

Proof. The rank increment of adding b copies of a subspace Q inside the boundary is b dim Q-d(Q). Its domain increment is b dim Q, so its nullity increases by d(Q). If its augmented potential is exact, a maximizer can be enlarged to contain Q without decreasing its augmented value: the new copies' intersection increments cover the spatial dimension increase, while every other intersection is nondecreasing. Removing the virtual contribution proves

    max_{Z contains Q} f(Z) = N+d(Q)-b dim Q.            (4)

For each partial line l_j, choose A_j containing that line with f(A_j)=N-(b-d_j). For S_full choose A_* containing S_full with f(A_*)=N, since d(S_full)=b dim S_full; if S_full is zero choose any maximizing witness. For any finite J of partial indices, supermodularity and f(A intersect A')<=N give

    f(A_*+sum_{j in J} A_j)
        >= N-sum_{j in J}(b-d_j).                      (5)

This follows by induction: each addition loses at most b-d_j because the intersection's potential is at most N. It is the key compression of the exponentially many simultaneous containment tests.

Let Z_loc be a maximizing local augmented witness at the parent, and W=Z_loc intersect L. Let J consist exactly of the partial lines contained in W. Choose the child witness in (5). It contains S_full and every l_j for j in J, and so its intersection with the current assembled spatial witness contains

    (W intersect S_full) + sum_{j in J} l_j.

This sum is direct, because the l_j and S_full are independent spatial summands of the certified splitting. The saved spatial dimension is at least dim(W intersect S_full)+|J|. Consequently this child contributes at least

    N + b dim(W intersect S_full)+sum_{j in J} d_j

to the assembled potential after the overlap correction. The last two terms equal precisely the local potential contribution of its virtual message (b copies of S_full and d_j copies of each partial line). Its message nullity is zero, by the independent-frame theorem. Hence the same induction as in the trace theorem proves the global potential lower bound by the exact nullity; the universal opposite inequality supplies equality.

For local constraints on an outgoing probe, insert b copies of that probe and apply exactly the same argument. The child witnesses and their certified messages do not change; the probe lies in the enlarged spatial bag. Thus one may inductively establish the unconstrained value and every required constrained value at each node, including (4) for the next outgoing line probes and any full spatial summand. There is no circular appeal to the potential of an uncertified subtree. The rank-only augmented tests and the number of extra calls are polynomial in the given explicit ground-probe list. This proof assumes the rank orbit certification of the preceding sections; it does not replace that certification by potential information. QED.

**Positive-nullity example with hidden wide responses.** In Section 5 replace the single parent label on abcd by TWO original labels on that same four-row support, with independent generic coefficient vectors. The six child triple labels still have zero actual traces and hidden response of dimension two, splitting into l_1 and l_2 with independent coefficient directions. The child augmented by b=2 copies of either l_j consists entirely of lines, so its rank and potential are exact by the line-matroid-union theorem. Both extra constrained tests pass. Each parent local test, after saturation of any full probe, has at most two multidimensional sections, so the few-heavy oracle applies. The two parent labels fill the complete boundary square, and adding the hidden two-dimensional message does not increase its rank. Hence the total rank is 4+6-2=8, with original domain dimension 6+2+2=10. The theorem gives N=P=2. Directly, the full four-dimensional sum of the two child planes is a witness: it contains six lines and two parent planes, giving potential 6+4-2*4=2. This example does not rely on the trivial N=0 implication.

**Limit.** If a partial virtual section is multidimensional, the local parent witness may meet it in a proper subspace containing none of the chosen basis lines. Then the line-wise constrained tests need not pay for its intersection dimension. For example in a two-dimensional spatial partial section spanned by e_1,e_2, the line K(e_1+e_2) meets that section in dimension one while containing neither basis line. This is a falsifier of the proposed witness accounting by basis containment; it is not asserted to be an example of a true global potential gap. The present theorem deliberately excludes such virtual sections from the additional potential-exact claim. General flags remain rank-certified under the earlier conditions, without a potential conclusion.

## 8. Provenance

The antecedents are E6 relation spaces, G6 affine forest interfaces, the preceding E7 actual-cut and trace composition, and the known Rado and saturation identities. The splitting, diagonal and hyperplane tests are elementary tensor rank identities. The proposed new mechanism is their simultaneous use as a rank-only certificate of a GL orbit, with explicit virtual sections and original-support formation. The remaining general obstruction has actual cross-ratio information, even after split spatial support and all subfamily rank checks. This is a useful limitation for any attempt to eliminate general symbolic PIT by rank tables alone. No general CSP-0003 or PIT resolution, P versus NP implication, independent review or comprehensive priority assessment is asserted. No experiment, model, solver, script, compiler or formal checker was executed.

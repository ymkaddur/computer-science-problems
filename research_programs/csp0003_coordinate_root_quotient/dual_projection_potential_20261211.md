# Dual projection potentials and a rank-only oracle beyond separable response types

11 December 2026. Working proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. The exact contract

Use the common-anchor coordinate quotient and notation of [dual-type separation](dual_type_separation_20261211.md). Sections 1–5 start with disjoint surviving owner blocks E_i=K^{A_i}, and allow an arbitrary unowned coordinate set U; Section 6 proves a stronger criterion allowing overlapping owners. The coefficient dimension b>=2 is variable; the row-code codimension a>=1 is variable as well. In the concrete graph application K is the rational function field in a generic a-row matrix, and the light vectors x_r are restrictions of original (a+1)-coordinate circuit vectors. The following linear-algebraic results apply also to arbitrary K-subspaces.

Let V=K^U direct sum (direct sum_i E_i), where the E_i have disjoint coordinate supports. Write A for the union of their supports. With independent generic b-vectors y_i over K, let F=K(y_i:i), and H=sum_i (E_i)_F tensor y_i. The heavy-domain presentation of H is injective. For a selected label set T let W_T=span_K{x_r|Omega:r in T}, and define

    p_D(T)=dim_K projection_D W_T,
    g(T)=dim_F[(W_T tensor F^b+H)/H],
    cost(Z)=b dim Z-sum_i dim(Z intersect E_i).

The generic light rank is rho=min_T(q-|T|+g(T)), by the independently generic light coefficient vectors and Rado's theorem. For the residual stress nullity N=q-rho, the potential P=max_Z(#{r:x_r|Omega in Z}-cost(Z)) always satisfies P<=N. For any W_T contained in Z, g(T)<=cost(Z). All labels, including repeats and zero restrictions, are retained in rho.

Set W=W_T intersect K^A and u=p_U(T). As in the preceding projection notes, the port rank decomposes exactly:

    g(T)=b u+g_A(W),
    g_A(W)=dim_F[(W tensor F^b+H)/H].

The kernel of projection from the port image to K^U tensor F^b is precisely the owned image, since H has zero unowned projection and tensoring by F^b preserves the projection kernel.

The analogous identity for the *minimum possible witness cost* is also exact, without any rank-exactness hypothesis:

    min_{Z contains W_T} cost(Z)
      = b u + min_{Z_A contains W, Z_A <= K^A} cost(Z_A).       (1)

For the lower bound use Z intersect K^A; its owner intersections are unchanged, and the unowned projection of Z has dimension at least u. For the upper bound add u lifts of a basis of the unowned projection of W_T to any candidate Z_A. The lifts give exactly u new dimensions, and the new space meets K^A exactly in Z_A because their unowned projections are independent. Thus the cost increases by exactly bu.

## 2. A universal dual transformation of the owned problem

For an arbitrary K-subspace W of the owned direct sum, put D=W^* and define

    G_i = image((projection_{A_i}|W)^*: E_i^* -> D),
    d_i=dim G_i,
    r(J)=dim sum_{i in J} G_i.

The G_i span D. The crucial observation is that these are *restriction-functionals*, not generic coordinate sections in the original row space.

Let Q_i^*={phi in (F^b)^*: phi(y_i)=0}; it is a generic hyperplane of the common coefficient dual space of dimension b. The dual of the quotient map W_F tensor F^b -> (V_F tensor F^b)/H has image

    sum_i (G_i)_F tensor Q_i^*.

Consequently

    g_A(W) = dim_F sum_i (G_i)_F tensor Q_i^*.                 (2)

The heavy normals y_i are independent; their annihilator hyperplanes, although expressed using the same coefficient basis, have independently generic normals. The G_i are defined over K and do not depend on these normals.

**Dual witness identity (unrestricted W).** Put

    Psi(G)=max_{L<=D} [(b-1) sum_i dim(G_i intersect L)-b dim L].

Then

    min_{Z contains W, Z <= K^A} cost(Z)
        = (b-1) sum_i d_i - Psi(G).                           (3)

Proof. Let L be a subspace of D and Y its annihilator in W. By duality, dim projection_{A_i}Y=d_i-dim(G_i intersect L). Write u_i for these dimensions. The space Z=W+direct sum_i projection_{A_i}Y contains W. The direct sum contains Y, so dim Z<=dim L+sum_i u_i, and dim(Z intersect E_i)>=u_i. Thus cost(Z)<=b dim L+(b-1)sum_i u_i. Minimizing over L gives the upper bound in (3).

Conversely, take any Z containing W. Put Z_0=direct sum_i(Z intersect E_i), Y=W intersect Z_0, L=ann_D Y. The quotient W/Y embeds in Z/Z_0, so dim L<=dim Z-dim Z_0. Also sum_i dim projection_{A_i}Y<=dim Z_0. It follows that b dim L+(b-1)sum_i dim projection_{A_i}Y<=b dim Z-dim Z_0=cost(Z). Taking the minimum proves the reverse inequality. QED.

Let the nullity of the map from the direct sum of (G_i)_F tensor Q_i^* into D_F tensor F^b be nu=(b-1)sum_i d_i-g_A(W). The universal restriction inequality Psi(G)<=nu follows by restricting this map to the intersections with L. Equations (1)–(3) show that a cost-exact primal witness exists if and only if the *dual hyperplane arrangement* has Psi(G)=nu. In particular, if its weighted potential is exact, no primal eliminated-space basis has to be found. This is an equivalence of mathematical existence/optimality contracts, not an unrestricted polynomial algorithm for computing Psi.

The full rank function of the G_i is available in the original circuit input:

    r(J)=dim projection_{A_J} W
         = p_{U union A_J}(T)-p_U(T),                         (4)

where A_J=union_{i in J} A_i. Indeed the kernel of projection to U in projection_{U union A_J}W_T is exactly projection_{A_J}(W_T intersect K^A). This uses the image of the projection of the entire selected span; it is not the sum of ranks of eliminated relation generators.

## 3. Hyperplane tensor rank with few multidimensional carriers

The next theorem works for any K-subspace arrangement G_i in D and independent generic hyperplane normals in b dimensions. It generalizes the use of the few-heavy *line-tensor* theorem to its complementary hyperplane model.

**Theorem A.** Suppose at most b nonzero G_i have dimension greater than one. Call these indices I, with h=|I|<=b, and let L_0 be the list of all remaining nonzero line indices, with ell=|L_0|. Label the h heavy indices 1,...,h for this formula. Define I_j=I minus {j} for 1<=j<=h and I_j=I for h<j<=b. Then the generic rank in (2) is

    g_A(W)=min_{J subseteq L_0} [
         (b-1)(ell-|J|)+sum_{j=1}^b r(I_j union J)].          (5)

Moreover Psi(G)=nu. In particular the rank uses only the ordinary subfamily-sum rank function r, and is computable by polynomially many rank queries and integer submodular minimization.

Proof of (5). The h generic heavy normals are independent. Extend them to a coefficient basis, so that each heavy annihilator becomes the hyperplane missing its own coordinate slot. In slot j their total image is D_j=sum_{i in I_j}G_i. The heavy image therefore has rank sum_j dim D_j. Quotient by it; the remaining target splits into the b slots D/D_j.

A light line G_i=K v_i contributes the tensor of v_i with an independently generic (b-1)-dimensional hyperplane, projected into this quotient. That hyperplane can be represented by b-1 independently generic vectors in the coefficient space: full-rank b-by-(b-1) frames parameterize all hyperplanes, and generic rank is the maximum rank of the resulting image. More explicitly, any nonzero minor on such generic frames has a specialization at full frame rank, and the frames then span admissible hyperplanes. Expressing their normal coordinates by any nonzero minor chart shows that the same rank bound holds generically for independent normals. The reverse bound follows because every hyperplane has such a frame. Thus this replacement is used only for the proof, not symbolic formation of the frames.

Each of the b-1 representatives of a light line has the same available subspace

    V_i=direct sum_{j=1}^b span(v_i+D_j) in direct sum_j D/D_j.

The generic rank of independent representatives is given by Rado's independent-transversal rank formula on the list containing b-1 copies of each V_i. In its minimum over sublists, once at least one copy is selected for an index i, including all its copies changes no span and can only decrease the objective. Hence it suffices to minimize over the full index subsets J. The residual rank is min_J[(b-1)(ell-|J|)+dim sum_{i in J} V_i]. The latter span dimension is sum_j[r(I_j union J)-r(I_j)]. Add the heavy rank to get (5). The objective is a sum of rank functions plus a modular term, hence submodular, with integer polynomial-size values.

Proof of exact potential. Take a minimizing J and let B=sum_{i in I union J}G_i, V_J=sum_{i in J}G_i. Define

    e_i=dim B-dim sum_{k in (I minus {i}) union J}G_k (i in I).

Pass temporarily to B/V_J and the images of the heavy subspaces. In any family H_i spanning a space H, the relation carrier of H_i is R_i=H_i intersect sum_{k!=i}H_k, and C=sum_i R_i. The images of H_i modulo C are a direct sum and H_i intersect C=R_i: if sum of vectors from H_i lies in C, subtract a sum of carrier vectors representing that element to obtain a relation; each component of a relation lies in its R_i. It follows that the dimension of H/C is the sum of the individual essential dimensions dim H_i-dim R_i.

Let L in B be the preimage of this carrier for the heavy family in B/V_J. It contains every selected light line. By the carrier calculation,

    dim L=r(I union J)-sum_{i in I} e_i,
    dim(G_i intersect L)=d_i-e_i for each i in I.

The unselected light intersections can only increase the potential, so

    Psi(G) >= (b-1)[sum_{i in I}(d_i-e_i)+|J|]-b dim L.

Subtract from (b-1)sum_i d_i and substitute dim L. The resulting upper bound for (b-1)sum_i d_i-Psi(G) is

    (b-1)(ell-|J|)+b r(I union J)-sum_{i in I}e_i,

which equals the right side of (5) at its minimizer. Thus (b-1)sum d_i-Psi(G)<=g_A(W). The universal reverse inequality proves equality, or Psi(G)=nu. This argument covers J empty, h=0, zero essential dimensions and repeated or parallel light lines. QED.

### Carrier reduction before the dimension test

Theorem A can be applied after eliminating all essential (relation-free) directions in an arbitrary dual arrangement. Define C_i=G_i intersect sum_{k!=i}G_k, C=sum_i C_i, and

    e_i=d_i-dim C_i=r(all)-r(all minus {i}),
    r_C(J)=r(J)-sum_{i in J}e_i.

The same carrier proof shows r_C is the exact sum-rank function of the C_i. For the hyperplane tensor map, a relation has each coefficient component in the relation space of the G_i, hence each tensor component in C_i tensor F^b. Its simultaneous membership in G_i tensor Q_i^* reduces to C_i tensor Q_i^*, by the intersection identity for tensor products over a field. Conversely every carrier tensor relation is an original relation. Thus the nullity is preserved exactly, and the rank difference is (b-1)sum_i e_i.

The weighted potential is preserved as well. For any L<=D, the images of L intersect G_i modulo C form a direct sum contained in the image of L modulo C, because the quotient images of the G_i are a direct sum. Consequently

    (b-1)sum_i dim(L intersect G_i)-b dim L
       <= (b-1)sum_i dim(L intersect C_i)-b dim(L intersect C).

The reverse comparison of maxima follows by taking L inside C. Therefore Psi(G)=Psi(C), and a cost-exact result for the carrier arrangement proves one for the original dual arrangement. It suffices that at most b C_i (rather than at most b G_i) are multidimensional. All tests and the rank on the reduced arrangement use r alone. The criterion may hold for particular selected T even when the full family is not certified by the hereditary test below.

## 4. A hereditary recognition algorithm with arbitrary unowned components

The formula can be used uniformly without presupposing a symbolic basis. On the full input, deduplicate ORIGINAL light supports. For supports touching U compute the connected components of their vector matroid of projections to U, using p_U and fundamental circuits (as in [owner-local projection elimination](owner_local_projection_elimination_20261211.md)). Their projected spans are a direct sum. Independently projected components contribute no owned kernel to W_T for every T. For each other component C, consider its full owned boundary: the owners hit by at least one of its supports. Also consider the owners hit by each support disjoint from U.

Form a graph on owner labels by joining all the owners in each such boundary or owned-only support. Empty boundaries contribute nothing. Let B run over the connected components of this graph, including isolated owners. Every W=W_T intersect K^A is a direct sum of its restrictions to the disjoint coordinate sets A_B: the projection-matroid decomposition of the preceding note writes W as the sum of owned-only vectors and each selected unowned component's eliminated space; each generator lies entirely within one of the coordinate sets A_B. There is no assumption of directness within a block. Thus both the owned tensor rank and the minimum witness cost add across blocks, by using their separate quotients and direct sums of their witnesses.

Compute for the full input T_full the exact effective dimensions

    d_i^full=p_{U union A_i}(T_full)-p_U(T_full).

If in EACH block at most b of its owners have d_i^full>1, accept the class. In any selected T, W(T) is a subspace of W(T_full), so its projection dimensions can only decrease. Theorem A applies in every block for every T. This criterion does not bound the number or size of the original heavy owner blocks, the rank of the unowned projected matroid, the boundary size, or the treewidth or cycle rank of any incidence graph. It includes arbitrarily many nonseparable multicolored eliminated relations. No check on all possible T is required.

For every rank query T compute u and the subfamily-sum ranks (4) by original support rank. Use (5) in each block (or the carrier reduction, if useful), add the bu term, and minimize q-|T|+g(T) by submodular minimization. Equation (3) and Theorem A produce an exact cost witness in each block, and (1) supplies one for W_T. Therefore the residual rank and the original potential satisfy N=P on this class.

The projection oracle is the one established in the dual-type separation note: for the full original row kernel H_R of codimension a, add a basis of its coordinate section on R minus D to the original circuit list X. Then p_D(X)=rank of this union minus max(|R minus D|-a,0). The additional basis is the list of circuits with a fixed a-element complement anchor set and one other row. Raz--Wigderson's generic-section theorem (arXiv:1901.09423, Theorem 5.5) gives the support sparsity test |union of a nonempty sublist I|>=|I|+a for independence of the full circuit list. Forced-label min-cuts and greedy insertion implement rank in polynomial bit complexity. Retain all original removed and outside coordinates. Fundamental-circuit component formation, the graph on owners, and all projection dimensions are obtained by polynomially many rank queries. Formula (5) is a polynomial number of integer-rank-oracle calls to submodular minimization, followed by another such minimization for rho. The two nested polynomial algorithms remain polynomial in the explicitly supplied input, including a,b when bounded by original dimensions. All rank values are at most b|Omega|. No rank computation on a generic symbolic matrix is part of the algorithm.

For an original completion graph, use the common-anchor quotient and saturation offsets as in the preceding notes. For a=b=2 one may try every anchor pair; for variable a a fixed a-subset of the common intersection of heavy neighborhoods suffices for a recognizable sufficient class, without an assertion of success for every possible anchor choice. After saturating repeated-owner coordinates, require the remaining ownership blocks to be disjoint; this is automatic for b=2. This theorem concerns generic stress rank and algebraic independence, not completion of given numerical observations.

## 5. Exact examples and boundaries

**Nonseparable boundaries with arbitrarily many heavy columns.** Take m>=3 owners A_i={a_i,b_i}, a single unowned u, and original triples {u,a_i,b_i}, with two independent light labels per support. The row-side unowned projections are all nonzero and parallel. The full projected component has a boundary of 2m rows in m owners, so it fails the previous independent-projection, three-row, owner-local and rank-two dual-separability tests. Canceling the u coefficients leaves a space W of dimension m-1, whose projection into each owner is a line (all its possible values are multiples of that one original triple's binary part). Normalize the circuits at u, obtaining W isomorphic to the sum-zero hyperplane in K^m, with each coordinate map nonzero. Its G_i are the m coordinate restrictions, any m-1 independent. For b=2, formula (5) with no multidimensional G_i is the rank of the union of two copies of that line matroid; all m elements are independent in the union, since a set of m-1 and the remaining singleton can be assigned to different copies. Thus g(T_full)=2+m. Two independent residual labels per original support span both ports, so rho=g(T_full), q=2m and N=P=m-2. With two common anchors in the original rank-two graph, m heavy columns give 4m observations and 2m light columns give 6m, hence rank 9m+2 of 10m. There are arbitrarily many actual multidimensional heavy columns even though no effective dual owner is multidimensional.

**Arbitrary unowned incidence.** More generally choose any original triple support family on an arbitrary number of unowned rows and on at most one used owned coordinate in each of arbitrarily many padded owner blocks. Include two unused anchor rows common to all heavy columns and an additional unused surviving coordinate in each block, so every owner is a genuine heavy column. Each effective owned projection has dimension at most one automatically, regardless of the unowned relation structure. One may additionally allow up to two owners in each formed block with arbitrarily many used coordinates for rank two. This includes arbitrary unowned cycles, arbitrary support treewidth, and unbounded eliminated relation dimensions; neither a leaf condition nor a ground-generated eliminated space is needed. The count of unowned coordinates is charged by the exact projection rank rather than by their raw cardinality.

**Failure of the rank table for an unrestricted abstract dual arrangement.** In dimension three compare the three coordinate planes span(e_1,e_2), span(e_1,e_3), span(e_2,e_3) with the three planes span(e_1,e_2), span(e_1,e_3), span(e_1,e_2+e_3). Both have identical subfamily-sum ranks: each singleton has rank two and every pair and the triple have rank three. For b=2 each dual hyperplane is a generic line. In the first family every coordinate of D is covered by two independently generic lines, so its tensor rank is six. In the second, the common e_1 coordinate contributes two, and the three distinct lines in the remaining two-space contribute three: the latter tensors are independent by specializing two independent coefficient directions to cover two lines in one slot and the third in the other. The rank is five. The potential values differ by one. The example is the earlier abstract three-plane obstruction, now placed in the exact dual formulation. Any spanning arrangement of G_i arises as restriction functionals of some W in a direct sum of E_i by the injective dual embedding of D^* into the direct sum of G_i^*. Thus one cannot prove that *every* abstract owned quotient has rank determined by its full subfamily-sum rank table. This is not a realizability claim for these particular W from original generic circuit supports. The few-heavy/carrier hypothesis or a different mathematical invariant remains substantive.

**Why carrier recognition must not be extrapolated to all subsets.** Shrinking W amounts to quotienting D=W^*. Images of previously independent subspaces can acquire new relations under a quotient. For example take D=K^3, G_i its three coordinate lines and quotient by span(e_1-e_2); the formerly independent first two images become equal, introducing a carrier. In higher dimensions the same construction identifies whole disjoint planes and creates multidimensional carriers. Therefore a carrier criterion checked only at T_full is not in general a hereditary recognition argument. The full projection-dimension test in Section 4 is hereditary, whereas the carrier criterion is checked separately on any actual query.

## 6. A stronger, simpler quotient-carrier theorem, including overlapping owners

The preceding dual hyperplane theorem has a shorter route for its original coordinate-owner application, and that route proves a stronger recognizable class. We record it separately to distinguish the universal mathematical identity from the sufficient algorithmic criterion. Allow now arbitrary overlapping coordinate owner sets A_i, with fewer than b owners at each surviving coordinate, after the exact saturated-coordinate reduction. The unowned projection identity and the exact minimum-cost decomposition (1) still hold: every heavy space is wholly inside the owned coordinates. Work first on the owned space V_A, with W=W_T intersect V_A.

Let E_i'= (E_i+W)/W in V_A/W, let R' be the generic rank of sum_i (E_i')_F tensor y_i, and let nu', P' be its generic tensor nullity and ordinary potential

    P'=max_{L<=V_A/W}[sum_i dim(E_i' intersect L)-b dim L].

**Exact gap identity.** Quotienting the owned port problem by W gives

    g_A(W) = b dim W - sum_i dim E_i + R'
           = b dim W - sum_i dim(E_i intersect W) - nu'.       (6)

Indeed rank((W_F tensor F^b)+H)=b dim W+R'; subtract dim H=sum_i dim E_i, by coordinatewise injectivity before saturation. For every Z containing W, each quotient intersection E_i' intersect (Z/W) has dimension dim(E_i intersect Z)-dim(E_i intersect W). Therefore

    min_{Z contains W} cost(Z)
      = b dim W - sum_i dim(E_i intersect W) - P'.              (7)

These identities imply that the gap between the minimum witness cost and the port rank equals nu'-P' exactly. They are the quotient version of the dual witness identity, valid also for overlapping owner sets. Equation (6) is the same light-span quotient operation used in the earlier affine-forest rank proof; it is not claimed to be new. The important new step below is computing its generic rank and certifying its potential by a rank table, even when the quotient spaces are large and noncoordinate.

For any J of owner labels put A_J=union_{i in J} A_i. The sum-rank function of the quotient spaces is

    r'(J)=|A_J|-dim W+dim projection_{A minus A_J} W.            (8)

Indeed the sum is (K^{A_J}+W)/W. Every term in (8) comes from p_D on original supports by (4), with D a coordinate subset instead of an owner-index set. No symbolic formation of an E_i' is required.

Now eliminate the relation-free directions of the quotient arrangement by the ordinary carrier reduction. Write C_i=E_i' intersect sum_{j!=i}E_j', e_i=r'(all)-r'(all minus {i}), and C=sum C_i. The proof in Section 3 gives E_i' intersect C=C_i, directness of their images modulo C, and

    dim C_i=r'({i})-e_i,
    r_C(J)=r'(J)-sum_{i in J} e_i.

Every tensor relation lies in these carrier spaces, and the ordinary potential is unchanged: outside C the images of E_i' form a direct sum, so for any subspace L the sum of the outside intersection dimensions is at most dim(L mod C). Subtracting b times the dimension gives an upper bound by the carrier potential of L intersect C, and the reverse comparison follows by taking L in C. The quotient image rank is thus sum_i e_i plus the generic line-tensor rank on the C_i.

If at most b C_i are multidimensional, the historical few-heavy-column theorem applies. For completeness normalize the corresponding independent generic y_i to distinct coefficient slots. The heavy images occupy their own slots. A light line has one port in every remaining quotient slot; its independent generic coefficient vector gives a generic representative of that port subspace. By Rado the carrier rank is

    min_{J subseteq L_0} [
       |L_0|-|J| + sum_{j=1}^b r_C(J union {heavy j})],          (9)

where L_0 is the list of nonzero line carriers and the extra slots without a heavy index use r_C(J). For any minimizing J take the span of its lines as a potential witness: in slot j the projected light span has dimension r_C(J union {heavy j}) minus dim C_j, so the deficiency equals the potential at this span, or is bounded above by it if further light lines lie in the same span. The universal potential inequality gives equality. This is the A1 few-heavy argument, now applied to the implicit carrier of the owned light-span quotient. Equations (6)–(9) give an exact rank oracle and cost witness using only p_D, subfamily ranks and submodular minimization. In the disjoint case it subsumes the hereditary result of Section 4, with no need to form the dual hyperplanes.

**Hereditary overlapping-owner certificate.** To recognize a full input without checking every T, form projected matroid components of the unowned-touching original supports as before. Form a graph on owners joining (i) every pair sharing a surviving coordinate; (ii) all owners met by each owned-only support; and (iii) all owners met by the boundary of each dependent full projected matroid component. These conditions may be implemented by stars on each owner list instead of quadratic complete graphs. The resulting components have disjoint coordinate spaces and every W(T) splits across them, by exactly the same projected-matroid kernel argument as Section 4. All ranks, potential witnesses and nullities can be handled block by block; the final rank-minimizing subset T may be common to all blocks.

In each block let B_i be the exclusive coordinates of owner i (type {i}), and o_i=|A_i minus B_i| its number of shared coordinates. Let

    k_i=o_i+dim projection_{B_i} W(T_full).

For any selected T, the quotient essential dimension is

    e_i=|B_i|-dim projection_{B_i} W(T),

by subtracting (8) for all owners except i from its value for all owners. Consequently

    dim C_i
      = o_i+dim projection_{B_i} W(T)-dim(E_i intersect W(T))
      <= k_i.                                                  (10)

Thus the full-input criterion is that in each formed block at most b owners have k_i>1. This is hereditary, since the projections of W(T) have no greater dimensions than the full W(T_full). It permits arbitrary numbers of high-dimensional E_i, arbitrary unowned incidence, overlapping owners, and nonseparable type boundaries. The bound is conservative; if it fails, one may still test the actual carrier dimensions for individual rank queries. All k_i are computed by original support projection ranks, since dim projection_{B_i} W(T_full)=p_{U union B_i}(T_full)-p_U(T_full).

The recognition, rank oracle and minimization are deterministic polynomial-bit, uniformly in the explicit a,b parameters. They do not form the quotient vectors, the carrier bases, the generic y_i, or any of their tensor matrices. For the disjoint-owner setting o_i=0 and (10) gives precisely the sufficient projection-dimension bound of Section 4, now by the shorter quotient-carrier proof. For overlapping owners this extends it. The exact nullity/potential offset of saturated coordinates from the previous notes remains necessary; no claim is made that arbitrary heavy original sections have a common-anchor coordinate quotient.

**A genuinely overlapping example beyond dual-type separation.** Take a=b=3 and m>=5. For each k=1,...,m introduce a shared owned coordinate s_k belonging to exactly two owners, and give each of those two owners its own private coordinate used in no light support. All owner sets have size two, and there are 2m heavy columns on these sets plus three common anchor rows in the original graph. Introduce a single unowned u and the m-2 distinct light supports {u,s_1,s_2,s_k}, k=3,...,m, each repeated with three independent light coefficient vectors.

The projected matroid on u is a parallel class. Its dependent component meets all m distinct double-owner types, whose quotient response dimensions are one, so joint separability fails for m>3. Every owner has o_i=1 and zero projection on its private coordinate, hence k_i=1. All quotient carriers have dimension at most one by (10), regardless of the selected subset. For the full set the circuits span the whole 3-moment code on the m+1 rows u,s_1,...,s_m (each circuit has a unique s_k coordinate); the unowned projection has dimension one. Eliminating u gives the full 3-moment code on the m shared rows. Its restriction-functionals on the individual s_k form the uniform matroid of rank m-3: any at most m-3 of them are independent by generic coordinate projection of a moment kernel. The coefficient duals for the double-owner types are lines with independently generic directions, since each pair of heavy normals is disjoint from all others. They realize every generic line by choosing two independent normals in its annihilator. The rank of the owned image is therefore the rank of the union of three copies of that uniform line matroid, which is m for m>=5. Adding the unowned contribution gives g(T_full)=m+3. Three labels per support span all of its ports, so rho=g(T_full), q=3(m-2) and N=P=2m-9. In the original rank-three graph there are 10m heavy observations and 12(m-2) light observations, with rank 20m-15 of 22m-24. No support-separation certificate of the previous type accepts this full dependent boundary. This is an exact example, not an executed test.

**Querywise composition and limits.** A universal rank table for arbitrary abstract quotient arrangements still cannot be sufficient, by the three-plane example of Section 5. The proof depends on the actual quotient carrier test and on original circuit projection ranks. Nevertheless (6)–(9) provide a particularly cheap querywise certificate whenever at most b multidimensional carrier spaces remain, even if a full hereditary bound fails. The following multi-oracle principle can therefore use this additional test alongside the preceding ones.

## 7. A safe multi-oracle search principle

A uniform hereditary class is valuable, but it is not necessary to recognize the input in advance whenever the goal is exact rank on an individual graph. Suppose we have a polynomial collection of partial exact rank-value procedures for g(T): for example the all-owned transversal theorem, the owner-local projection oracle, the separability oracle, and the present dual criterion on individual T (including carriers). Each may reject a query for lack of a proved hypothesis. Fix a deterministic submodular minimization algorithm for the true submodular g(T)-|T|. At each of its requested subsets, use a procedure only when its explicit tests pass, supplying its exact integer value. If all reject, terminate with UNCLASSIFIED, not with a dependence or independence verdict. If the minimizer is returned, query its value and witness criterion explicitly. On any successful run all answers equal the true oracle values, so the deterministic minimization has the identical transcript it would have with the full oracle and returns the true minimum. If the minimizing subset has an exact cost witness from a successful procedure, it alone proves P=N, since no witness is needed at any nonminimizing subset. The total successful or failed run is polynomial if each partial oracle and its rejection check is polynomial and the underlying SFM has polynomial oracle complexity. This does not claim that a particular general input will succeed, nor that all SFM algorithms have the same acceptance class. It separates *successful proof search* from universal recognition, and permits combination of genuinely complementary mathematical oracles without a new representability conjecture. No such algorithm was run here.

## 8. Attribution and review obligations

The rank-nullity projection identity, generic coordinate-section rank, Hall/Rado, integer submodular minimization, and relation carrier reduction are established inputs. Compare Raz--Wigderson, [arXiv:1901.09423](https://arxiv.org/abs/1901.09423), Theorem 5.5, and BCDZ, [arXiv:2510.13777](https://arxiv.org/abs/2510.13777), Section 5. The historical few-heavy-column proof (A contribution, 8 December 2026) computes the line-tensor rank via coordinate slots and Rado; for b=2 the new dual arrangement is exactly that type of tensor problem. For b>2 the generic hyperplane input, its carrier potential witness, and the universal dual minimum-cost identity provide the complementary statement. The preceding E6 relation-space carrier result and its three-plane counterexample retain their attribution, as does the earlier G6 light-span quotient operation used in (6). New scope here: (1) and (3) as a dual transformation of the eliminated-owned optimization, (5) with its weighted carrier witness, (7)–(10) as an exact potential-gap transfer and hereditary rank-table certificate with overlapping owners, and the safe combination of partial value oracles. No claim is made of exhaustive literature priority, a general representability theorem, unrestricted CSP-0003 resolution, PIT derandomization or P versus NP. Review should check the generic-frame argument, the weighted potential and carrier identities, the overlap and saturation hypotheses, and the distinction between full hereditary recognition and querywise acceptance. All examples and algebra are written derivations; no model, compiler, solver, script or mathematical experiment was executed.

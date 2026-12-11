# Dual-type separation: determinant-free rank of multicolored eliminated relation spaces

11 December 2026. Working proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. Contract and exact criterion

The previous [owner-local elimination](owner_local_projection_elimination_20261211.md) treats arbitrarily large dependent unowned components if their surviving boundary belongs to one owner. This note treats multicolored boundaries without constructing the eliminated vectors, and extends the method to arbitrary coefficient dimension b, including overlapping heavy sections. It does not claim that every pattern satisfies the new criterion.

Let a,b>=1 be integers, R a finite original row set with |R|>a, and K the rational function field in the entries of a generic a-by-|R| matrix X. For every original (a+1)-element set r, let x_r be any nonzero generator of the one-dimensional space ker X intersect K^r. Its support is exactly r. For a surviving coordinate set Omega subset R, write x_r|D for restriction to D subset Omega (or to any D subset R when needed). The number of residual labels q includes repetitions of the same original support, each with its own independently generic coefficient vector in b dimensions.

There are h heavy sections E_i=K^{A_i}, i=1,...,h, with arbitrary coordinate sets A_i subset Omega, and independent generic b-vectors y_i over K. Let F be the field obtained by adjoining their entries. Suppose initially that no surviving coordinate belongs to b or more heavy sections. Put

    S_v={i:v in A_i},     U={v:S_v is empty}.

For each DISTINCT nonempty ownership type S occurring among the surviving coordinates, let D_S={v:S_v=S}, and d_S=b-|S|>0. These disjoint type blocks partition Omega minus U. Write H=sum_i (E_i)_F tensor y_i. The presentation of H is injective on the sum of the heavy domains: at each coordinate the corresponding |S_v| generic vectors are independent. Thus the quotient by H is the direct sum of K^U extended to F tensor F^b and the type blocks (K^{D_S})_F tensor (F^b/span{y_i:i in S}).

For selected residual labels T put W_T=span_K{x_r|Omega:r in T}, p_D(T)=dim_K span{x_r|D:r in T}, and

    g(T)=dim_F[(W_T tensor F^b+H)/H],
    cost(Z)=b dim_K Z-sum_i dim_K(Z intersect E_i).

The residual generic rank rho is min_T(q-|T|+g(T)) by the independent-transversal rank theorem applied to the b-dimensional ports of each light line. The proof is multilinear expansion in the independently generic light coefficient vectors, and Rado's theorem on independent representatives in the port spaces. The generic nullity after subtracting the injective heavy image is N=q-rho. As in earlier notes P=max_Z(#{r:x_r|Omega in Z}-cost(Z)) always satisfies P<=N. For any Z containing W_T, g(T)<=cost(Z) by restricting the heavy domains to Z. A cost-exact witness for every T therefore suffices for P=N.

Call a collection J of DISTINCT nonempty types separable if for every nonempty subcollection L subset J,

    sum_{S in L} d_S <= b - |intersection_{S in L} S|.          (1)

The empty collection is separable. The proposed full-input certificate is as follows.

(i) Every distinct original light support disjoint from U has a separable collection of surviving owned types.
(ii) Form the vector matroid of projections to U of the distinct original light supports touching U. For every connected component C of that projected matroid with dependent projections, the collection of nonempty types meeting its owned boundary (the union of its original supports intersected with Omega minus U) is separable. Components with independent projections are unrestricted.

**Theorem.** Under this polynomially recognizable certificate, for EVERY T,

    g(T) = b p_U(T) + sum_S d_S [p_{U union D_S}(T)-p_U(T)].     (2)

The sum is over the actual nonempty surviving types, not over all subsets of the heavy labels. Consequently the generic rank and potential equality are computable in deterministic polynomial bit complexity, uniformly even when a and b are part of the explicit input. No eliminated mixed-boundary relation space, quotient response vector, or large generic matrix is formed or evaluated by the algorithm. Common-anchor recognition in the original graph is discussed in Section 6.

## 2. Why type separability is exactly generic directness

For a type S define B_S=span_F{y_i:i in S} and Q_S=F^b/B_S. Its dual is the annihilator B_S^perp in (F^b)^*, of dimension d_S. The following lemma is independent of the row circuits.

**Lemma.** The dual spaces B_S^perp for S in J form a direct sum if and only if (1) holds.

Necessity: the sum of the dual spaces indexed by L lies in the annihilator of all y_i with i in the common intersection of those types. These shared generic vectors have rank |intersection S|, since each type has fewer than b labels. Thus the dimension of that sum is at most the right hand side of (1). Directness requires the inequality.

Sufficiency: the inequality for L=J implies that the total of the d_S is at most b. Assign to each S in J a disjoint coordinate block I_S of size d_S in a b-coordinate basis. For each heavy index i, specialize y_i to have zero coordinates on all I_S with i in S, and independent new indeterminates on the other coordinates. We will show that for every S, the columns y_i with i in S span the entire coordinate space on the complement of I_S.

Fix S and a nonempty set M subset S of its column labels. Their union of allowed coordinate positions is the complement of the union of blocks I_T for which M subset T. Put L={T in J:M subset T}; L contains S. By disjointness of blocks, the number of allowed positions is b-sum_{T in L}d_T, at least |intersection_{T in L}T| by (1), and hence at least |M|. Hall's marriage theorem gives a matching of the columns in S to distinct positions in the complement of I_S. Their square minor has a nonzero matching monomial in independent allowed indeterminates (different permutations use different matrix positions), so it is nonzero. There are finitely many S; the product of their nonzero minors is nonzero, establishing all required full ranks simultaneously. All the specialized B_S are therefore the complements of I_S; the duals are supported on the disjoint coordinate blocks I_S, proving directness at the specialization.

For a formal generic implication, choose on each B_S a nonzero |S|-minor at that specialization. In that coordinate chart a basis of B_S^perp is rational in the heavy entries with denominator a power of this minor. A minor of the concatenation of the dual bases is nonzero at the specialization; hence it is not the zero rational function in the original generic variables. This proves generic directness, without requiring the decision algorithm to evaluate any such minor. The specialization and charts belong to the proof only.

For d_S=1 this is the classical generic hyperplane-line incidence criterion of Ardila and Billey, *Flag arrangements and triangulations of products of simplices*, Proposition 2.1 and Theorem 2.2, [original preprint](https://fardila.com/Articles/flags.pdf), pp. 5–6 (read visually). The higher-dimensional directness statement also follows from generic-section/Dilworth-truncation methods. The elementary Hall specialization above gives a direct independent derivation for all the dimensions used here; the geometric criterion itself is not claimed to be new.

Equivalently, separability says that the simultaneous quotient map

    F^b -> direct sum_{S in J} Q_S

is surjective. This equivalence follows by duality. In particular any one quotient response may be prescribed while all other responses vanish. This is the mechanism eliminating the need to form the dual vectors.

## 3. Exact elimination of all unowned variables

Deduplicate only original supports for this step (repeated residual labels still appear in the final min--max). Partition those touching U into the full projected matroid components. Their projected spans are a direct sum. This property alone is enough: a combination with zero projection on U has zero such projection in each component separately. It remains valid for every selected T because restriction to a subfamily preserves directness of these ambient projected spans; an independently projected component still contributes no kernel.

Define A=Omega minus U and W_A(T)=W_T intersect K^A. The latter is the sum of the spans of selected supports disjoint from U, and the subspaces

    W_C(T)=span{x_r|Omega:r in T intersect C} intersect K^A

over the full projected components C. Every W_C is supported on the owned boundary of C, though it may have arbitrarily large dimension and may not be generated by restricted original circuits. This sum need not be direct on A; we will account for all its overlaps by projection ranks.

Projection of the port span onto K^U tensor F^b gives image dimension b p_U(T); its kernel is exactly the image of W_A(T) tensor F^b modulo H, because H has no unowned coordinates and tensoring by F^b preserves the projection kernel.

Consider any generating subspace L of W_A(T) just described, supported on a separable set J of types. Modulo H, the image of L tensor F^b is precisely

    direct sum_{S in J} (projection_{D_S} L)_F tensor Q_S.     (3)

Indeed every tensor image lies in the right hand side. Conversely for each w in L, surjectivity of the simultaneous quotient map permits a coefficient vector producing an arbitrary prescribed response in one Q_S and zero responses in all other Q_T, T in J. This isolates w|D_S tensor that response. Taking their spans gives the reverse inclusion. Thus (3) is true even when L has complicated coefficients depending on all row variables in K, and no field locality or gain-tree condition is required.

Apply (3) to all the generators and sum their images. Taking the sum on each coordinate type gives

    dim_F[(W_A(T) tensor F^b+H)/H]
      = sum_S d_S dim_K projection_{D_S} W_A(T).

The last dimension is exactly p_{U union D_S}(T)-p_U(T): in the projection of W_T onto U union D_S, the kernel of projection onto U is the projection onto D_S of W_T's elements with zero U coordinates. This proves (2). Notice that the difference is evaluated on ALL the selected labels, not separately on each component, so coincident boundary spans are not counted twice.

## 4. Potential witness with no hidden representation

Let Z_A be the direct sum over S of the actual K-subspaces projection_{D_S} W_A(T). It contains W_A(T) because the coordinate type blocks partition A. Every heavy coordinate space E_i contains exactly those whole type blocks with i in S; hence

    sum_i dim(Z_A intersect E_i) = sum_S |S| dim projection_{D_S} W_A(T).

Thus cost(Z_A)=sum_S d_S dim projection_{D_S} W_A(T). Choose p_U(T) elements of W_T lifting a basis of its unowned projection and add them to Z_A. The enlarged Z contains W_T, its dimension increases by exactly p_U(T), and its intersections with all heavy spaces do not decrease. Consequently cost(Z)<=the right hand side of (2)=g(T). The universal opposite inequality gives equality.

This is a K-subspace witness, not one allowed to depend on the independent light or heavy coefficient variables. A basis of Z_A or the lifts need not be computed to return the rank. As in the original min--max, maximize |T|-g(T) to obtain P>=N; the universal P<=N proves equality. This proves the claimed potential result rather than merely the dimension of a relaxed quotient.

## 5. All formation and bit costs

The projection rank p_D has an oracle on explicit ORIGINAL (a+1)-supports. In the full row kernel H_R=ker X, for W_X the span of their original circuit lines, the projection rank is

    p_D(X)=dim(W_X+H_{R minus D})-dim H_{R minus D},

where H_{R minus D}=H_R intersect K^{R minus D}. Its dimension is max(|R minus D|-a,0). If positive, choose a fixed a-element anchor subset of R minus D and one circuit on those anchors plus each remaining coordinate. These circuits form a basis, since each has a unique non-anchor coordinate. Only the support labels are needed.

For a collection I of original (a+1)-supports, their circuit lines are independent iff every nonempty subcollection J has |union_{r in J} r|>=|J|+a. This is the generic codimension-a section theorem of Lovasz and Raz--Wigderson, [arXiv:1901.09423](https://arxiv.org/abs/1901.09423), Theorem 5.5 and Section 7; the primary PDF theorem on p.21 was inspected visually. In this application each coordinate subspace has dimension a+1, and the partition formula for its generic section yields the stated sparsity test: every partition part contributes its union size minus a, so the minimum equals |I| exactly when every part satisfies the bound. Identical supports are parallel. For a proposed list I, force a selected label in a cut network with unit source capacities on labels, high capacity from label to every member of its support, and unit capacities from rows to sink. The minimum constrained cut equals min_{J containing forced label} (|I|-|J|+|union J|). Test against |I|+a, for each forced label. Greedy independent insertion gives rank. All numbers are polynomial-bit even when a varies; original support lists and the additional anchor lists have polynomial explicit size. This also covers D=empty.

To find the full projected matroid components, choose a basis using p_U and greedily adding supports. For each nonbasis element e, its fundamental circuit consists of e and precisely the basis elements b whose replacement by e preserves basis rank. The connected components of the graph joining all elements of each such circuit have disjoint basis subsets; each nonbasis vector lies in the span of its own subset. Hence their spans are a direct sum, and all steps use polynomially many projection rank queries. A touching support has nonzero projection since all original circuit coefficients on its support are nonzero generically.

Test separability of a proposed J without enumerating its subcollections. Use the complements [h] minus S. Writing d(J)=sum_{S in J}d_S, the cut network with source-to-type capacity d_S, high-capacity type-to-owner arcs on the complements, and unit owner-to-sink capacities has for any nonempty selected L the minimal corresponding cut value

    d(J)-sum_{S in L} d_S + |union_{S in L}([h] minus S)|.

Force one type at a time and require every such minimum to be at least d(J)+h-b. By taking complements, this is precisely (1). All capacities are integers of polynomial bit length, and the explicit complement incidences are at most h times the number of actual types. Empty collections pass automatically. Both certificate tests are therefore deterministic polynomial-bit.

For each T, equation (2) needs at most one projection rank per actual type plus the common p_U(T). g is inherently submodular (dimension of the sum of selected port spaces) even if an algebraic rewrite of (2) has a negative coefficient on p_U. Ordinary integer submodular minimization yields the final rank using polynomially many evaluations of g. All rank values are at most b|Omega|, and the input gives a,b no larger than the corresponding original dimensions in the matrix-completion application. No enumerating all subsets T, no symbolic matrix inversion, and no generic point selection is part of the algorithm. This is a polynomial-bit existence and construction result, not a measured runtime or a claim that submodular minimization is free.

## 6. Original graph recognition, examples and falsifiers

For a generic bipartite (a,b) tensor-code stress problem, suppose an a-element anchor row set is contained in every heavy column (degree at least a+2). Projection from the generic a-moment row kernel onto the other rows is an isomorphism: the a anchor columns of X are generically independent. Therefore all heavy sections become coordinate spaces, and light columns of degree a+1 become original circuit restrictions. Columns of degree at most a have zero column-stress domain. If some surviving coordinate belongs to at least b heavy sections, its full b-dimensional tensor image is saturated. Simultaneously quotient the span of all such coordinates, charging the exact nullity/potential offset: the sum of the section intersection dimensions with that coordinate span minus b times its dimension. For a light line removed entirely, charge its dimension once in the offset or keep it as a zero residual label, not both. This follows from the older saturation lemma: the saturated tensor image is contained in the actual image, and the supermodular potential has a maximizing subspace containing the saturated coordinate span. After removal, all |S_v|<b as required.

The anchors may be supplied. Without supplied anchors, choose a fixed a-subset of the intersection of heavy neighborhoods, if there is one, and run the test on that quotient. If there are no heavy columns choose any a anchors. This is uniform polynomial-time recognition of a sufficient class (relative to this deterministic choice); it is not a claim that every other anchor choice has the same certificate. If a is fixed, all anchor choices may alternatively be tried polynomially. All original dimensions, including isolated vertices, are retained. The final observation rank is |E| minus stress nullity including the saturation offset. For a=b this is the generic rank-a matrix-completion Jacobian in characteristic zero.

**Rank-two multicolor boundary, arbitrary owner interaction graph.** Let G be any simple graph on n vertices with m edges. For each vertex i take two owned rows a_i,b_i in its own heavy section, and for each edge e=ij take a fresh unowned row u_e. Use two distinct original triple supports {u_e,a_i,b_i} and {u_e,a_j,b_j}, with two independently generic light labels per support. The projected matroid on U is a parallel class of two supports for each edge, and these classes have disjoint unowned coordinates. Every class has a four-row boundary in TWO different owners. Each such pair of types is separable for b=2, regardless of the graph G; the entire owner-interaction graph may be complete, of arbitrarily high treewidth.

For all residual labels, p_U=m. Eliminating u_e gives a line on its four boundary rows, with all four coefficients nonzero. Its projection into owner i is a nonzero multiple of the binary affine vector on a_i,b_i anchored by u_e. One such line spans one dimension; two distinct u_e give independent vectors because the determinant has nonzero factors t_(a_i)-t_(b_i) and the difference of the two anchor parameters. Hence the sum at each owner has dimension min(2,deg_G(i)). Formula (2) gives g=2m+sum_i min(2,deg_G(i)). Because each original light support has two independently generic labels, those two columns span both of its ports, so the actual residual rank is g, not merely an upper bound. With q=4m,

    N=P=2m-sum_i min(2,deg_G(i)).

This may be read as a direct degree-count formula on the arbitrary graph G. For G=K_4, m=6, n=4, so N=4. The original observation pattern with two additional common anchors has 4n heavy observations and 3q light observations, total 88, rank 84. Each unowned component violates the three-original-row boundary condition and the previous single-owner condition; its eliminated line is not ground-generated by triples. Thus this is a genuinely new covered class, not an instance of the all-owned theorem.

**Variable dimension and overlapping owners.** Take a=b=3, a single unowned u, six owned rows a_1,...,a_6 with types {1,2}, {3,4}, {5,6} on successive pairs. Use two supports {u,a_1,a_2,a_3} and {u,a_4,a_5,a_6}, each with four labels. Add three common anchors to every heavy column; each heavy column contains the two rows of its type and is genuinely heavy. The three types have one-dimensional quotients and satisfy (1). The projected matroid consists of a parallel pair; elimination gives a six-row line (nonzero on each row). Its projections on the three type blocks have dimension one. Therefore g=3+3=6; each support's four labels span its three ports. N=P=8-6=2. No symbolic quotient line is formed by the algorithm.

**Falsifier to counting only total dimension or checking pairwise separability.** For b=3 choose types {1,2},{1,3},{1,4}, each with quotient dimension one. Every pair satisfies (1); all three fail because they share heavy label 1. Their duals lie in a common two-dimensional space and span exactly two dimensions generically (each pair independent). Take a single light vector nonzero on three such coordinate types. Its port rank is exactly two, while the formula that assumes three independently isolatable responses gives three. For an original rank-three graph use a light support on these three rows plus one common anchor; pad each type with another unused row so every heavy column has at least two owned coordinates. No unowned elimination is needed to realize the falsifier. Thus pairwise checks and the condition sum d_S<=b alone are insufficient; (1) charges all shared labels. This is a counterexample to the proposed weakened formula, not a counterexample to generic potential equality.

**Scope:** the certificate rejects mixed-boundary components whose type responses are not jointly separable, e.g. three different owners in the b=2 case. The all-owned rainbow-tree theorem covers many of these, so neither criterion is asserted to subsume the other for every input. Nor does an arbitrary eliminated multicolor space have to admit such a splitting. A general oracle for the dependent dual type interactions, noncoordinate heavy quotients, and unrestricted CSP-0003 remains open.

## 7. Attribution and audit

Known ingredients: the generic-section theorem, hyperplane-arrangement matroid, Hall and Rado, min-cut, submodular minimization, and the earlier rank-nullity saturation and projection identities. New proposed contribution is their combination into a hereditary rank-only certificate for arbitrary dimensions and overlapping owners, with the exact formula (2), a ground-field potential witness, and the multicolor eliminated relation examples. Compare [owner-local projection elimination](owner_local_projection_elimination_20261211.md), [all-owned rainbow-tree transversals](all_owned_rainbow_tree_transversal_20261211.md), and the earlier relation-space and affine-forest notes. BCDZ arXiv:2510.13777v1 Section 5 uses a different representation-based route; this note establishes no unrestricted equivalence to general PIT or P versus NP. Review should attack the simultaneous Hall specialization, matroid-component splitting for all T, exact quotient kernel, witness with overlapping heavy sets, and cost offsets. The dimension checks, examples, and falsifiers were derived by hand; no model, compiler, solver, script or numerical experiment was executed. Independent verification and comprehensive priority comparison remain pending.

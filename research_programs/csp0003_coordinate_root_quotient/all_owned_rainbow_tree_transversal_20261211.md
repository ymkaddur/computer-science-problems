# A rainbow-tree transversal theorem for all-owned affine ternary quotients

11 December 2026. Working proof in characteristic zero; independent review and comprehensive priority assessment pending.

## 1. Main result and protected contract

Let R be a finite original row set, let Omega be a surviving coordinate set, and let K=Q(t_v : v in R), with algebraically independent parameters. For three distinct original rows a,b,c put

    x_abc = (t_b-t_c)e_a + (t_c-t_a)e_b + (t_a-t_b)e_c,

and use its coordinate restriction to Omega when denoting it by x_r. Let V=K^Omega. Partition Omega into disjoint coordinate owner sets A_i, put E_i=K^{A_i}, and let F=K(s_i : i owners), with independent owner slopes. Take the owner image H=sum_i E_i tensor (1,s_i) over F. It is an injectively presented direct sum of dimension d=|Omega|. Let the labelled residual columns be the restrictions x_r tensored with independently generic (1,u_r). Each support is an ORIGINAL triple; equal original triples may have arbitrarily many residual labels. Zero restrictions are permitted.

For selected labels T let W_T be the K-span of their x_r and let

    g(T)=dim_F [(W_T tensor F^2+H)/H],
    rho=min_{T subseteq [q]} (q-|T|+g(T)),
    N=q-rho,
    cost(Z)=2 dim_K Z-sum_i dim_K(Z intersect E_i),
    P=max_{Z<=V} [#{r:x_r in Z}-cost(Z)].

Here rho is the generic residual rank by multilinearity in the independent u_r and Rado's independent-transversal rank formula. The maximum in P counts zero residual labels. The inequality P<=N follows by restricting the owner and residual domain to any Z. For any Z containing W_T, g(T)<=cost(Z), because H intersect (Z tensor F^2) contains the direct sum of (Z intersect E_i) tensor (1,s_i).

**Theorem A (all-owned).** For the above model, with NO restriction on the incidence graph, number of owners, number of monochromatic or mixed ternaries, dimension, cycles or relation span, g(T) is computable by a deterministic polynomial-bit combinatorial oracle. Furthermore for every T there exists Z over K containing W_T with cost(Z)=g(T). Consequently rho is computable in deterministic polynomial bit complexity by integer submodular minimization and P=N.

The earlier cactus and private-anchor criteria become optional special-purpose matching shortcuts, not required hypotheses of this theorem. The rank oracle below uses only factor balance, original triple-support rank queries, and independent transversals. It does not construct an explicit representation of the generic completion matroid.

## 2. The exact gain reduction and the structural lemma

Identify the dual of the quotient by H with coordinates y_v, one scalar per surviving row: a covector at v in owner i is proportional to the annihilator of (1,s_i). The two port equations for a selected residual support are equivalently

    sum_v x_r(v)y_v=0,   sum_v s_{i(v)}x_r(v)y_v=0.

Deduplicate identical original supports for this constraint system only. A nonzero singleton pins its coordinate. A binary with distinct owners pins both; with the same owner it is a single nonzero ratio. A full two-owner triple pins its singleton owner and gives a same-owner binary ratio. A full three-owner (rainbow) triple gives pair ratios, since the three quantities x_r(v)y_v belong to the line of affine circuits in the three distinct s_i. A full monochromatic triple gives just one three-term equation. Zero restrictions impose nothing.

Construct the gain graph from all ratio constraints, with pins recorded separately. A component is active iff it has no pin and its gain products are one on all fundamental cycles of a spanning tree. In an active component y_v=lambda_v z_C, where every lambda_v is a nonzero signed product of powers of irreducible differences among row parameters and among owner parameters. Otherwise all y_v=0. This is the earlier exact E6 gain reduction. All balance tests are polynomial-bit on exponent vectors; the factors are obtained from the support and owner labels, and distinct unordered pairs of independent variables give nonassociate linear polynomials after a fixed sign normalization. Let c be the number of active components for T.

Inside each active component, take connected components of the same-owner binary gains; call them binary groups. Include isolated vertices as singleton groups. Each group has one owner. A binary gain inside such a group comes from an original triple whose third row is either outside Omega or pinned in an inactive component. Thus its ratios use only row variables from that group and outside or inactive row variables. No owner-slope factors are needed for binary ratios. For each group B choose a representative coordinate and denote its internal normalized factors by mu_v in K, with mu_rep=1, so that y_v=mu_v z_B for v in B.

**Structural lemma.** After contracting binary groups, the bipartite incidence graph of groups and distinct rainbow triple nodes in an active component is a tree, with each rainbow node of degree three. Its edges carry the actual incident coordinates of each group.

Proof. No two distinct rainbow supports can share two coordinates in an active component: compare their ratios on those two coordinates. The row-difference factors involving their different third rows are distinct and cannot be canceled by the owner-slope factors (which use independent variables), contradicting the existence of a nonzero consistent y on the component. Consider the incidence graph before contraction with coordinate vertices, binary nodes for binary ratios, and rainbow nodes incident to their three coordinates. If it has a simple cycle containing a rainbow node, choose a shortest such cycle. For each rainbow node on it, its third coordinate is off the cycle, since a chord would give a shorter simple cycle containing a rainbow node. The same holds for any binary anchor, which lies outside the active component. Along the cycle multiply the pair ratios. For a chosen traversed rainbow triple on v,w,z with third row z, the row factor on the unordered pair {w,z} occurs with exponent +1 or -1. Cancellation could only come from the other cycle step incident to w, with third row z: z is off the cycle. That other step cannot be binary, since its anchor would then be inside the active component. Nor can it be a different rainbow node, since they would share w,z. The irreducible factor remains, contradicting balance. Thus no such cycle exists. Contracting binary groups cannot create a cycle: a cycle after contraction would lift along simple paths in the distinct binary groups to a simple incidence cycle containing rainbow nodes. A rainbow node has three distinct groups because its owners differ. Connectivity then proves the assertion. This proof includes parallel binary constraints; cycles entirely within binary groups need not be absent. QED.

A consequence is the established E6 nonmonochromatic potential witness. For an inactive component C take Z_C=K^C. For an active component on n_C coordinates with m binary groups and b rainbow nodes, the tree count gives m=2b+1. The binary constraint vectors span a direct sum of spaces in individual owners, of total dimension n_C-m: in each connected balanced group their annihilator is a line. Add all b rainbow circuit lines. The resulting Z_C over K has cost at most 2(n_C-m+b)-(n_C-m)=n_C-1. Let Z_0 be the direct sum of these component spaces. It contains every selected nonmonochromatic vector (for a two-owner triple use its binary part and its pinned singleton, and for a differently owned binary use the pinned coordinate lines). It also contains each active binary span and every inactive coordinate line. The inequality g_nonmono<=cost(Z_0) and the gain computation g_nonmono=d-c imply cost(Z_0)=d-c, with each active Z_C of cost exactly n_C-1.

## 3. Replace arbitrary interlocking monochromatic constraints by a partitioned matroid

Let mathcal B be the set of all active binary groups, each assigned to its active component C(B). Form a conceptual matrix A over K whose rows are distinct selected full monochromatic supports r, and whose columns are active binary groups B:

    A_{r,B}=sum_{v in supp(r) intersect B} x_r(v) mu_v.

The owner of a monochromatic row is unique, and A is block diagonal by owner after ordering its rows and columns. A contains neither owner slopes nor cross-group rainbow ratios. No entries of A are required by the algorithm below.

Once the nonmonochromatic gain equations have been solved, each binary group scalar has the form z_B=L_B z_{C(B)} with L_B in F nonzero. The remaining matrix M, on monochromatic rows and active-component columns, has

    M_{r,C} = sum_{B:C(B)=C} A_{r,B} L_B.

In particular g(T)=d-c+rank_F M.

Let r_A(S) be the column-matroid rank on S subseteq mathcal B. Define

    tau = max{|I| : I subseteq mathcal B, r_A(I)=|I|,
                      |I intersect {B:C(B)=C}|<=1 for every C}.

**Theorem B (transversal equality).** rank_F M=tau.

Upper bound: expand any nonzero k-minor of M multilinearly in its k component columns. A nonzero summand chooses exactly one group per chosen component and a nonzero k-minor of A on those groups. Therefore k<=tau. This part uses no genericity of the scalars L_B.

The reverse bound is not justified by treating L_B as independently generic. They satisfy many relations. Instead, we exhibit simultaneous specializations under which chosen group columns survive, with their own within-owner dependencies preserved.

### 3.1 Root-concentration specialization

Choose ONE binary group as root in each active-component incidence tree. The choice is arbitrary and independent of all other choices. Normalize the component scalar to the representative of its root group, so L_root=1. This merely scales columns of M by nonzero rational functions.

Orient each incidence tree away from its root group. At each rainbow node r, let a be the incident coordinate of the parent group and b,c its incident coordinates of the two child groups. The ratio from the parent group scalar to the child-group scalar at b is

    L_child/L_parent
      = (mu_a/mu_b) [(s_owner(c)-s_owner(a))/(s_owner(b)-s_owner(c))]
                         [(t_b-t_c)/(t_c-t_a)],

up to the fixed affine-circuit sign convention; the analogous expression holds at c. Every group has at most one parent rainbow node. For each rainbow node impose the specialization

    t_b=t_c.

The resulting identifications form a matching on the original row variables: each nonroot group is a child once, contributing one coordinate, and each root group is never a child. In particular every identified pair has DIFFERENT owners, both coordinates are active, and no variable belongs to two pairs. All inactive row variables, outside variables and s_i remain independent and untouched. The specialization therefore preserves algebraic independence of the variables of each one owner, together with all inactive and outside variables. More formally, on the polynomial ring in the variables of any single owner and all inactive/outside variables, it sends distinct generators to distinct independent generators of the specialized ring (identifying each pair to a fresh representative); its restriction is injective.

Every internal binary mu_v is defined and nonzero after this specialization, since its row factors pair a group coordinate with an inactive or outside anchor. For a traversed rainbow node, t_a is distinct from the newly identified t_b=t_c: the latter two coordinates are in child groups, and their matching pair contains neither a nor any other coordinate. Thus t_c-t_a and t_a-t_b are nonzero. All slope differences remain nonzero. The displayed parent-to-child ratios are defined and become zero for both children. Multiplying along the unique rooted paths proves that L_B is defined and specializes to zero for every nonroot group, and remains one for the root. No division by a vanishing child L_B is used: each L_B is expressed as the product of the displayed downward ratios along its path. This avoids an invalid symbolic elimination at the degenerate specialization.

It follows that each component column of the normalized M specializes to the chosen root column of the specialized A. This is a proof of nonidentity of rational minors, not an algorithm for finding numerical row parameters or an experimental evaluation. The original gain equations need not retain their generic rank at the specialization; only the chosen rational M minor and the path formulas must be defined there.

### 3.2 Preservation of the chosen minor

Take a maximizing independent selection I in the definition of tau. Root the corresponding component trees at the selected groups; root the other active-component trees arbitrarily. Because the columns of A split by owner, their independence is equivalent to independence within each owner's block. For each owner i choose |I intersect owner i| rows of that owner so that the corresponding square block minor on the selected groups is nonzero. Their union yields a tau-square minor of A, up to row and column permutations the product of these block minors.

Each owner's block minor is a rational function of the coordinates of that owner and of inactive/outside row variables only. Indeed all original monochromatic coefficients use three inside coordinates of that same owner; the binary mu factors use only group rows and inactive/outside anchors. The injection in Section 3.1 preserves its nonvanishing and all its denominators. We do not need algebraic independence ACROSS owners after specialization. A product of nonzero block minors over the specialized rational-function field is nonzero.

Take in the normalized M the same row set and the tau distinct selected component columns. Its specialization is precisely the selected A minor and is nonzero. Therefore the original M minor is nonzero. Nonzero column rescaling preserves generic rank. This proves rank_F M>=tau and completes Theorem B. QED.

The essential replacement of the earlier matching conjecture is that dependencies inside monochromatic owner spaces are retained as a column matroid, but dependence across different selected component columns is decided by independent transversals. The group-root proof eliminates the unknown symbolic coefficients between these two structures.

## 4. Formation of a rank oracle from original supports

Let S be any subset of active binary groups. For owner i put D_i(S)=union of the actual coordinates of groups in S belonging to i. Let L_i be the list of selected ORIGINAL triple supports giving same-owner binary gains in owner i (both full two-owner triples and truncated pairs, with their actual third row included). Let U_i be the selected full monochromatic triple supports of owner i. Define

    p_D(X)=dim_K span{ x_r restricted to D : r in X },

where x_r here is the original full affine circuit, and D is a subset of original rows. Then

    r_A(S)=sum_i [p_{D_i(S)}(L_i union U_i)-p_{D_i(S)}(L_i)].

Proof. An active binary gain constraint lies entirely within its group after restriction to its owner. Projection onto D_i(S) either preserves its two-coordinate binary vector or kills it. Constraints in inactive groups project to zero. The surviving binary spans are exactly the kernel of the direct-sum functionals x -> sum_{v in B} mu_v x(v) on the selected groups: each has codimension one by connectedness and balance. The dimension of the image of the projected monochromatic row span is thus the quotient dimension in brackets. Owner blocks have disjoint column and row sets, so their ranks add. QED.

There is a deterministic polynomial-bit oracle for p_D without constructing any of these projections as symbolic vectors. Put H_R=ker([1;t] on K^R), and H_{R minus D}=H_R intersect K^{R minus D}. For W_X the span of the original full affine circuits,

    p_D(X)=dim(W_X+H_{R minus D})-dim H_{R minus D}.

This follows from rank-nullity for the projection: W_X intersect H_{R minus D} is exactly its kernel. If the complement has at least three rows, add the |R minus D|-2 circuits given by two fixed complement anchors and each other complement row; they are independent by their unique other-row coordinate and span H_{R minus D}. Otherwise the complement code is zero. Thus both terms reduce to ranks of explicit lists of ORIGINAL triple supports. The generic codimension-two section theorem (Raz--Wigderson, arXiv:1901.09423v1, Theorem 5.5) gives the rank of the corresponding arrangement of lines: a sublist is independent iff every nonempty sublist I has |union_{r in I} supp(r)|>=|I|+2. The normalization to [1;t] follows by invertible column scalings of a generic two-row matrix and algebraic independence of the resulting slopes. Duplicate supports are parallel. The independence test uses a small-integer min-cut: for each forced selected label, a cut with labels I on the source side has cost |selected|-|I|+|N(I)| after using large-capacity incidence arcs. Require this minimum to be at least |selected|+2 for every forced label. Greedy independent insertion gives the rank. Every step has polynomial input size and bit complexity.

Consequently tau is computable by ordinary deterministic matroid intersection between this column matroid (using independence queries from r_A) and the partition matroid of the components. Equivalently, Rado's deficiency formula is

    tau=min_{J subseteq active components} [c-|J|+r_A(mathcal B(J))],

where mathcal B(J) denotes the groups of the components in J. The displayed rank is submodular in J, since the groups of distinct components are disjoint, and admits the above polynomial-bit value oracle. Integer submodular minimization gives the same answer and a minimizing J. This inner optimization uses at most d group labels and rank values in [0,d]. The outer submodular minimization for rho calls the resulting g oracle polynomially many times, so nesting the two polynomial algorithms remains polynomial. Gain-balance exponent vectors have polynomial length and bit size; the active-component and group construction is via finite incidence lists and connected components.

In particular the entire rank oracle uses neither a representation of the generic completion matroid nor the formation or evaluation of A, M, lambda or their large minors. The specializations in the proof establish correctness but are not part of its computation. This distinction is essential to the resource claim.

## 5. Potential witness from the same min--max

Choose J minimizing Rado's formula for tau. Start from Z_0 of Section 2, at cost d-c. For each active component C outside J, replace Z_C by K^C. This raises cost exactly once per replacement: the owner spaces are coordinate blocks, the component witnesses have direct-sum coordinate supports, and cost changes from |C|-1 to |C| on that component. Inactive components are already full.

Within the remaining active components J, consider each owner i separately. The projected monochromatic span modulo the projected binary spans on D_i(mathcal B(J)) has dimension given by the corresponding summand of r_A(mathcal B(J)). Choose a basis of that quotient from the projected monochromatic row vectors and add to Z the original residual lines corresponding to these chosen supports. All these original lines lie in E_i, so each increases cost by at most one: if it adds a dimension, it also adds a dimension to the intersection with E_i.

Every selected monochromatic vector lies in the resulting Z. To see this, subtract a K-linear combination of the selected basis vectors for its owner. On the active groups of J the difference belongs to their binary spans, which were included in Z_0. Its remaining coordinates lie in full component spaces. Hence the difference is already in Z. All other selected residuals were included in Z_0. Thus

    cost(Z)<=d-c+(c-|J|)+r_A(mathcal B(J))=d-c+tau=g(T).

The opposite inequality g(T)<=cost(Z) holds for every Z containing W_T. This proves equality and the witness assertion of Theorem A. By maximizing |T|-g(T), we get P>=q-rho=N; the universal P<=N completes the theorem. The witness exists over K, without arbitrary F-dependent subspaces or a representability assumption. The rank algorithm need not output its symbolic basis. A separate construction problem for an explicit small circuit basis remains if that is the required output.

## 6. Unowned elimination by projection: two broad hereditary extensions

Allow now disjoint owner blocks that do not cover Omega. Write A=union_i A_i and U=Omega minus A. In V=K^A direct sum K^U, let

    b(T)=dim_K projection_U W_T,  W_A(T)=W_T intersect K^A.

The exact general identities are

    g(T)=2b(T)+dim_F [(W_A(T) tensor F^2+H)/H].

Indeed project the image in (V tensor F^2)/H to K^U tensor F^2. The image is (projection_U W_T) tensor F^2, of dimension 2b(T). Its kernel is the image of W_A(T) tensor F^2 modulo H, since H lies wholly in the owned part. Tensoring by F^2 preserves the relevant kernel of a K-linear projection. If the owned term has an exact witness Z_A over K containing W_A(T), add any b(T) lifts from W_T spanning its unowned projection. The resulting space contains W_T and has cost at most cost(Z_A)+2b(T) (owner intersections cannot decrease). Therefore it is exact by the general inequality.

The missing object is W_A(T). It need not be generated by restricted original affine triples. The following two verifiable sufficient conditions bypass its symbolic formation for ALL T.

**Theorem C (independent unowned projections).** Deduplicate distinct original supports, and partition the list into those touching U and those not touching U. If the projected vectors on U of the first list are independent, every selected sublist inherits that fact. Hence W_A(T) is precisely the span of selected supports not touching U; b(T) is the number of distinct selected supports touching U. The independence condition is checked by p_U of Section 4. Apply Theorem A to the owned-only supports, including original outside anchors. The resulting formula and witness are polynomial-bit. This includes the unowned leaf-peeling criterion, since its successive private coordinates witness independence, but does not require any private vertex.

For example with unowned a,b,c, take the three full supports {a,b,p}, {b,c,q}, {c,a,r} with three distinct owned anchors p,q,r. Each unowned vertex is in two supports. The projected 3-by-3 cycle has two determinant terms whose ratio, up to sign, contains (t_b-t_p)/(t_a-t_p) and the corresponding factors for q,r. Unique factorization makes the two terms unequal. Thus the unowned projections are independent even though no leaf removal is possible.

**Theorem D (three-row boundary components).** Construct components of all distinct original supports touching U by connecting two supports when they share an unowned coordinate. For each component let B be its set of ORIGINAL rows outside U, including any rows outside Omega. If |B|<=3 for every such component, then for every selected T the owned intersection W_A(T) is generated by a polynomially formed list of projected original affine triples, and Theorem A gives the rank oracle and exact witnesses. There is no bound on the number, dimension, internal cycles or treewidth of these components.

Proof. Selected components refine the full components and inherit their boundary bound. The unowned coordinate sets of different selected components are disjoint. Thus a sum of residual vectors lies in the owned part iff the contribution from each selected unowned component separately has zero unowned projection, plus arbitrary selected supports not touching U. Every such contribution is a restriction of a combination of full original affine circuits having zero coefficients on U: projection to Omega did not delete any unowned coordinate. The original combination is supported on that component's B and has zero two moments. The full moment code on B has dimension max(|B|-2,0), at most one. Hence its owned restriction is either zero or the line generated by the original affine circuit on B if |B|=3. Decide which case holds by computing p_{Omega}(X)-p_U(X) for that component's selected original support list X, using the projection rank oracle; the difference is the dimension of the intersection, zero or one. If it is one, |B|=3 and the projected circuit is nonzero, so include its original triple B as a generator. Include also all selected owned-only supports. This constructs a generating list for W_A(T) without forming symbolic dependencies on U. The number of generators is bounded by the number of supports. Calculate b(T)=p_U(T), use Theorem A for the formed list, and apply the exact identity and witness argument. The full recognition uses only incidence components and their boundary sizes. QED.

The two tests may also be combined component by component: an unowned component may be eliminated by independent unowned projections or by the boundary rule. Restricting to T preserves either test. A boundary is counted on original rows, not just surviving owned coordinates, to avoid losing the moment equations at deleted anchors.

The exact projection identity gives a further conditional route for larger boundaries: enumerate every ORIGINAL triple whose restriction lies in the owned coordinates and test membership in W_T by projected triple rank; compare their span with dim W_A(T)=p_Omega(T)-p_U(T). When the dimensions agree the owned oracle applies. This is an effective value-query certificate, not a promise that every selected T has the required ground generation or a polynomial recognizer of that universal property.

## 7. Adversarial checks and genuinely cyclic examples

(1) Support-only matching fails even in one owner. Take surviving owner coordinates a,b,c,p in A and an owned coordinate w of a different owner; use three monochromatic triples {a,b,p},{b,c,p},{c,a,p}, and pin p,w with the truncated pair from {p,w,z} with z outside Omega. On a,b,c the three compressed equations have a common nonzero solution given by the affine moment relation after substituting y_p=0 (for example y_v proportional to t_v-t_p), and two equations are independent. The term graph has matching size three but rank two. Theorem B retains this dependency in A's column matroid. Thus the graph-only maximum matching oracle is false without stronger conditions; the new theorem corrects its cause rather than trying to find more cactus cases.

(2) Large owner-internal dependence in the presence of rainbow trees. Use n>=6 disjoint rainbow supports {a_v,b_v,c_v} with three owners A,B,C. Put all triples among the a_v in owner A, and also all triples among the b_v in owner B, and all triples among the c_v in owner C. Take two residual labels per distinct support. There are n active components, one rainbow node each, three singleton binary groups per component. Each owner block of A is the ordinary n-coordinate affine-circuit matrix of rank n-2. Its column matroid is uniform U_{n-2,n}: for any set of at most n-2 coordinate columns, no nonzero vector supported there belongs to the two-dimensional annihilator span of the all-ones vector and t (a linear polynomial with at least two distinct roots vanishes identically). Select n-2 groups of owner A and the remaining two of owner B, one per component. Thus tau=n (upper bound c=n), g=d=3n, rho=d because two labels span both ports, and N=P=q-3n with q=2n+6 binom(n,3). The full incidence has arbitrarily interlocking cycles and no private monochromatic anchor; each active component contains several special owners, so the earlier owner-separated criterion is inapplicable. Theorem B's proof shows why the internal rank loss within one owner does not force a global loss after independent transversal selection. If only A has monochromatic rows, tau=n-2, g=3n-2, illustrating a real rank deficit relative to support matching.

(3) Repeated groups of the same owner in one component. Take two rainbow nodes {a,b,c},{a',b',d} with a,a' in A, b,b' in B, c,d in C. Connect b,b' by a same-owner truncated binary with an outside anchor and no pins. The contracted graph is a tree, with two distinct A groups in a single active component. Add two monochromatic A triples {a,a',p},{a,a',q} and pin p,q by differently owned binaries with outside anchors. The projections of these two equations onto a,a' before component compression are independent, because their determinant is proportional to (t_a-t_a')(t_p-t_q). After compression they use only one active component column and have rank one: the column can be made nonzero by concentrating at the a group. Counting owner groups independently without the partition constraint would overestimate rank. Root choice and the partition constraint explicitly repair this failure.

(4) A boundary limitation. In an unowned-free arrangement of arbitrary vectors not given by affine circuits, the active-component tree property and the same-owner field injection may fail. For example arbitrary gain equations could couple all root coefficients identically, causing rank loss even when a group transversal is independent. Our result uses the actual affine three-row support and independent row/owner parameters, not generic abstract nonzero gains. The common-anchor structure in original graphs is also substantive. Neither the general pair-closure formation problem for arbitrary noncoordinate quotients nor arbitrary unowned cores has been solved here.

## 8. Input recognition and relation to CSP-0003

For an explicit bipartite completion pattern, suppose a pair of rows p,q exists such that every degree-at-least-four column contains them, with neighbor set {p,q} union A_i; all other columns have degree at most three. Projection from the generic two-moment row kernel onto Omega=R minus {p,q} is an isomorphism, and the heavy column sections become coordinate spaces. If some coordinate belongs to k>=2 heavy columns, its full tensor square is saturated, since the corresponding k independently generic slopes span F^2. Quotient these coordinate lines simultaneously. The exact nullity and potential offset is sum_{such v}(k_v-2), plus the number of residual label vectors supported entirely in the removed coordinates (zero in the final quotient). For precision: equivalently charge the full sum of original section intersection dimensions with the removed coordinate span, minus twice its dimension; then exclude zero residual labels from the reduced problem. Counting them instead as zero labels in P,N of the reduced residual formulation also works if they have not already been charged. A saturation proof is the older rank-nullity/supermodularity result on coordinate sections; the coordinate span is saturated by the heavy owner directions, and maxima of the potential can be taken containing it. The residual affine vectors are their original triples restricted to the surviving coordinates. Coordinates in exactly one heavy column are owned; those in no heavy column are unowned.

Theorem A applies whenever the remaining coordinates are all owned, and Theorems C/D permit further unowned patterns. Thus a deterministic algorithm can try all common anchor pairs, construct the incidence, remove repeated-owner coordinates with exact offsets, check the sufficient unowned tests, and compute the generic observation rank as |E|-N whenever the test passes. The reduction of degree-at-most-two columns follows because their column stress space has dimension zero. Recognition and every formation step are charged in polynomial bit complexity. The proof does not claim that every pattern has a common anchor pair, nor that higher-order closure in noncoordinate quotients is polynomial. The original general CSP-0003 remains unresolved.

## 9. Provenance and review obligations

Antecedents: the older rank-only coordinate-section theorem and saturation quotient, [E6 relation spaces and signed connector cycles](https://github.com/ymkaddur/computer-science-problems/blob/f4777f9be63eb28cd9f6709745d29a7cf96e94b1/papers/gain_quotients_rank_two_completion/supplement_relation_spaces_signed_cycles.tex), [G6 affine forest interfaces](https://github.com/ymkaddur/computer-science-problems/blob/d827da5954388f6ee465ddbfe3c109197e6150a3/research_programs/csp0003_coordinate_root_quotient/forest_interface_potential.md), and the [preceding hereditary cactus certificate](mixed_ternary_cactus_20261211.md). The structural lemma and nonmonochromatic witness are reconstructed from E6, not claimed as new. Rado's theorem, matroid intersection, generic-section rank, min-cut and submodular minimization are standard. BCDZ, arXiv:2510.13777v1, Section 5, reduce general deterministic rank to a global matroid representation condition; the present theorem avoids that route on the stated classes. Bernstein's orientation characterization (arXiv:1612.06797v2, Theorem 4.4) is a different combinatorial certificate; an efficient search for it is not assumed here.

New claims in this note are the general all-owned transversal equality by simultaneous root-concentration specialization, its rank-only formation and potential witness, and the exact hereditary unowned projection extensions. In particular this is a family-level replacement of the cactus rank procedure, not a claim of a numerical 10x/100x speedup. It proves deterministic bit-polynomial correctness and eliminates formation of generic rational-function matrices, not general PIT or P versus NP. Review should attack the active-tree lemma, disjoint matching of specialization pairs, preservation of each owner subfield, rank/partition min--max, original-triple projection oracle, potential witness over K, and saturation offsets. All arguments are written; no model, compiler, solver, script or numerical experiment was executed. Independent verification and comprehensive priority assessment pending.

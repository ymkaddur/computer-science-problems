# CSP-0003 coordinate-root quotient programme

This programme studies the deterministic rank-two generic matrix-completion oracle through the exact coordinate-root interpolation model.

The current result advances the full working manuscript in [`../../papers/three_exception_affine_correction/`](../../papers/three_exception_affine_correction/) to v0.10. The inherited arbitrary-overlap three-exception formula remains recorded in [`three_exception_affine_correction.md`](three_exception_affine_correction.md); the newest theorem contracts an arbitrary repeated exceptional background and then permits up to two singleton high-dimensional sections.

The result gives an exact affine-circuit representation of the coupled quotient rank, then absorbs the affine-motion correction into a second two-anchor-pair rank `r_Delta`, obtaining `dim(S_A intersect S_B)=r_A+r_B-r_Delta`. The correction has necessary-and-sufficient moment rank-increment tests for `c=0,1`, but these remain symbolic-rank tests; `delta=0` for `c>=2`. The nested-incidence subclass (third exceptional non-neighbour set disjoint from the first two, with at least two common neighbours) has a deterministic polynomial-bit algorithm via three `(1,2)`-sparsity matroid ranks. The earlier at-most-two-exception matroid-union theorem is also retained. New G4 work proves exact degree-two peeling to the graph 3-core and a cubic-core multiplicative gain-balance rank formula; it computes rank and factored stresses in deterministic polynomial bit time and includes graphs with more than two high-degree vertices on each side. The repeated-coordinate defect has a new copy-leaf peeling formula: its peeled contribution is the dual rank of the collapsed `(1,2)`-sparsity matroid, and only a copy core with minimum nonzero degree two remains. An empty copy core certifies full column rank; a nonempty core remains symbolic. GM-MDS/SFM construct bases of all `U_I` and their sum `U_*`. A scaled-evaluation isomorphism identifies the actual grouped multi-exception rank with a normalized rank-two completion Jacobian on its incidence graph. A leaf-padding reduction proves polynomial-time equivalence of rank functions with the natural rank-function extension of CSP-0003. For the original decision problem, the reduction to grouped-rank threshold is one-query many-one; the reverse direction is Turing. The BCDZ potential matroid and Tyomkyn linear-representability result give a separate conditional route, but representability of `P_{2,2}` is not established. The two-axis rigidity representation has an exact complete-bipartite rank formula and a `K4,4` counterexample to generic Laman rank. The withdrawn sum-rank shortcut is refuted by a minimum three-summand, two-dimensional counterexample. The copy-core residual and unrestricted grouped rank remain unresolved; CSP-0003 is not solved.

## v0.10 — repeated background plus two singleton sections

Let repeated exceptional support types have sections `V_a` and multiplicities `mu_a>=2`, and allow up to two singleton exceptional supports with sections `W_1,W_2`. Define

    V_R=sum_a V_a,
    kappa_R=sum_a mu_a dim(V_a)-2 dim(V_R),
    c_b=dim(W_b intersect V_R),
    P_b=M/(V_R+W_b).

Then

    Phi(E)=kappa_R+c_1+c_2+|J_3|-r_(P_1 union P_2)(J_3),
    r_P(E)=r_BR(E)=|E|-Phi(E).

The repeated types first saturate `V_R direct_sum V_R`. The quotient is exactly the earlier two-block problem in `C_col/V_R`, including the overlap constants `c_b`. Anchor triples form a basis `B_R` of `V_R`; extending `B_R` by each singleton anchor family forms `B_b`, and

    c_b=dim(W_b)+|B_R|-|B_b|,
    r_(P_b)(I)=r_Mhat(B_b union I)-|B_b|.

The complete cost is `O(L log L+(b+q^3)(m^2+b+q))` word operations and polynomial space. This class contains the historical smallest actual coordinate-root coupling example: its first two exceptional supports coincide and the third is singleton.

The exact three-singleton terminal identity is also recorded:

    max_U[-2 dim U+sum_i dim(U intersect A_i)]
      =dim(A_1 intersect A_2 intersect A_3).

Thus three singleton exceptional sections without residual lines have an exact triple-intersection deficiency. A subspace attaining equality and containing all residual line vectors absorbs those graph columns; common-core and full-axis incidence criteria are explicit. General three-singleton instances with unabsorbed residual lines remain the first mixed singleton frontier.

## v0.9 — duplicated exceptional sections

Let `C_col=ker([1;t_i])`, group every support of size at least four by identical support `S_a`, and assume each distinct exceptional type occurs `mu_a>=2` times. All remaining supports have size at most three. With

    V_a=C_col intersect K^(S_a),
    V_*=sum_a V_a,
    N=M/V_*,
    kappa=sum_a mu_a dim(V_a)-2 dim(V_*),

where `M` is the affine-circuit matroid on the labelled triple-support columns `J_3`, the new theorem proves

    Phi(E)=kappa+|J_3|-r_(N union N)(J_3),
    r_P(E)=r_BR(E)=|E|-Phi(E).

Potential proof: adding `V_a` to any candidate subspace changes the objective by at least `(mu_a-2)dim(V_a/(U intersect V_a))`, so an optimum contains `V_*`. The residual objective is the two-fold matroid-union deficiency of `M/V_*`. Completion proof: two generic coefficient directions from every repeated support type span the coefficient plane, so the exceptional image is exactly `V_* direct_sum V_*`, with kernel dimension `kappa`; quotienting leaves the standard union representation `[Vbar;Vbar D_s]`.

The contraction is formed without symbolic rank. Anchor each `S_a` at two coordinates and form its `|S_a|-2` labelled affine-circuit triples. Greedy `(1,2)`-sparsity extraction gives a basis `B_*` of `V_*`; then `r_(M/V_*)(I)=r_Mhat(B_* union I)-|B_*|`. Edmonds union gives exact rank, an independent-set partition and a min-max potential certificate. If `e=|E|`, `L=m+n+e`, `b=sum_a(|S_a|-2)` and `q=|J_3|`, the conservative cost, including deterministic support canonicalization and grouping, is `O(L log L+(b+q^3)(m^2+b+q))` word operations and polynomial space, with `O(log L)`-bit labels and counters.

The previous `m=4,n=3` example with three identical full supports is now a positive case with `kappa=2`. A new boundary uses singleton supports `1234`, `1256`, `3456` at `m=6,n=3`; it is minimum for the pairwise-trivial three-singleton pattern. Their two-dimensional sections are pairwise disjoint and span `C_col`, but the three graph subspaces have image dimension six rather than eight. The actual stress map is injective and `Phi=0`; hence this falsifies singleton coefficient-plane saturation without refuting potential/completion equality.

The theorem permits arbitrarily many exceptional columns and distinct exceptional types, but every type must be duplicated. The class is not deletion-closed, so this is a pointwise equality theorem rather than a global representation of one fixed-ground-set restriction. Version 0.10 adds up to two singleton types after repeated contraction. General three-singleton instances with unabsorbed residual lines, global `P_(2,2)` representability, general copy cores, unbounded noncubic cores and unrestricted CSP-0003 remain open. No Lean, mathematical-computation script, solver, compiler, experiment or model execution was used.
**G4 v0.6 continuation.** When every non-representative copy in the terminal core has degree two, its row matrix is a gain-incidence matrix on the graph whose vertices are triples and whose edges are copies. If `b_c` components are balanced and `X` is their factored kernel basis, then `rank C=|E_0|+|E_c|-b_c+rank(Cbar X)`. Pairwise disjoint representative-support sets with one singleton representative incidence per component force `rank(Cbar X)=b_c`, hence full column rank even with a nonempty copy core. A four-edge example has collapsed stress nullity two but full original rank. For a 3-core with fixed number `q` of noncubic vertices and fixed maximum degree `Delta`, the stress problem reduces to a `2q`-row interface matrix. Bounded-top-fanin depth-three PIT over a polynomial list of finite fields, together with a coefficient-height bound, gives exact polynomial-bit rank and stress recovery. This handles bounded-interface noncubic cores and all three-exception neighborhood-overlap patterns within that class, including bounded `c=0,1` cases. It does not cover unbounded `q` or `Delta`. Tyomkyn's 2026 counterexample refutes global Mason maximality, but does not decide equality of the specific BCDZ potential matroid `P_{2,2}` with generic birigidity.
**G4 v0.6 copy-core refinement.** For degree-two non-representative copies, the residual rank is exactly `rank(Cbar X)` after gain-graph reduction. If the number of balanced components `b_c` and maximum representative-copy incidence count `delta` are fixed, this remaining matrix has fixed column count and each entry is a sum of at most `delta` factored products. Its minors have constant top fan-in; the Saxena--Seshadhri finite-field PIT plus the coefficient-height prime-product argument computes its exact rank in deterministic polynomial bit time. The same pivot-minor/adjugate procedure recovers the stress basis. This handles dependent `Cbar X` cases, not only the earlier representative-support full-rank condition. If `b_c` or `delta` grows with the input, the general residual remains open.
## G4 v0.7 — audited direction-network characterizations

The v0.7 manuscript proves an arbitrary-degree duality for the repeated-coordinate affine-circuit matrix. For every copy of degree at least two, create a star on its incident triples; degree-zero copies are zero rows and degree-one copies force the unique incident stress coordinate to zero but add no star edge. Orient each star edge root-to-leaf, with incidence +1 at the tail and -1 at the head. If B is the resulting incidence matrix and Lambda is diagonal with the copy's coordinate on each star edge, then

    ker C_H ≅ ker(B^T) ∩ ker(B^T Lambda),
    rank C_H = |E| - m_D + rank([B^T; B^T Lambda]),
    m_D = sum_w (deg(w)-1)_+.

The proof gives inverse maps. A column stress x assigns flow c_(w,e)x_e to each non-root star edge. Conversely, at each triple, the two cycle equations force the three negative star-divergence contributions to be a unique scalar multiple of the affine-circuit coefficient triple; summing divergences over a star recovers the copy equation. Parallel edges from different copies are retained as distinct rows. The graph has |E| vertices and m_D edges; the stacked matrix has 2|E| rows, m_D columns, at most four nonzeros per column, entries 0, ±1, ±xi, degree-r minors and coefficient height at most r!. The number of monomials can be exponential. Stress/flow witness conversion is linear-size once a witness is supplied, but basis formation still requires exact symbolic rank.

For c=0,1, the moment constraint matrix T0 has a separate pinned-network representation. The graph has one vertex per ordinary column and a ground vertex; active copies contribute stars and pinned endpoints contribute edges to ground. Its cycle-space intersection is isomorphic to ker T0. The c=0 correction is exactly the rank of the two moment functionals on this space. For c=1, delta=1 exactly when m1-t_q m0 vanishes identically on the same space. The Monte Carlo baseline is case-specific: [T0;M] for c=0, [T0;m1-t_qm0] for c=1 after deleting the zero coordinate. It is polynomial-bit but randomized; no symbolic basis or derandomization is claimed.

The h=7 two-pair example induces a (2,2)-tight direction graph partitionable into two spanning trees, but its repeated-direction matrix has rank 13 rather than 14. It is minimal in the number of generic coordinate classes for the two-pair pattern, with two fixed anchors 0 and 1. Thus independent-direction matroid union cannot be applied after identifying directions by class.

For the unrestricted rank-two completion Jacobian, the stress space is the intersection of ordinary incidence and endpoint-weighted incidence kernels. The second matrix weights each endpoint by the opposite endpoint coordinate and is not a diagonal rescaling of incidence. At degree d the local stress dimension is max(0,d-2). K3,4 is the smallest noncubic simple 3-core and has stress dimension two, refuting a scalar-gain-per-component extension of the cubic theorem. Fixed q,Delta remain the only noncubic PIT class.

The multi-exception grouped rank remains the original rank-two completion Jacobian on its incidence graph and is polynomial-time equivalent to unrestricted CSP-0003 by the already established padding reduction. This network representation is not a deterministic rank algorithm. The BCDZ potential matroid P_{2,2} is not represented by the new copy-network theorem. Tyomkyn's linear-matroid-product theorem gives a sufficient implication conditional on representability of that specific P; global Mason maximality has been refuted but the P=BR question remains open. Li's 2026 unit-norm tight-frame Rado theorem is a methodological precedent only; its frame and norm constraints prevent direct transfer.

The cycle-space duality is retained as a proved written structural result after explicit sign, root, multiplicity, degree-zero and degree-one audit. It is not independently reviewed or formally verified. No deterministic polynomial-bit algorithm is claimed for the general c=0,1 oracle, unbounded copy-core, unbounded endpoint-weighted 3-core, grouped rank or CSP-0003.
## G4 v0.8 — BCDZ potential equals completion for line sections

Let C_col=ker([1; t_i]) be the generic [m,m-2] MDS code and V_j=C_col intersect K^{E_j}. If every column support has size at most three, each V_j is zero or a line. For each three-element support choose its affine-circuit generator v_j and let M be the vector matroid of these generators. Then

    Phi(E)=|J_3|-r_(M union M)(J_3),
    r_P(E)=|E|-|J_3|+r_(M union M)(J_3)=r_BR(E).

Thus, for any fixed allowed triple T_j in each column, the restriction of the BCDZ potential matroid to the union of those column supports is linearly represented by the generic rank-two completion Jacobian.

The potential identity follows because dim(U intersect V_j) is 1 exactly when v_j lies in U; maximizing over U is the deficiency max_I(|I|-2r_M(I)). The completion identity follows by eliminating each degree-three right-vertex stress into one scalar lambda_j. The remaining left-vertex stress equations form [V;V D_s]. Its generic column matroid is the union of two copies of M: a determinant minor has a nonzero coefficient at monomial product_{j in I_2}s_j exactly when the selected columns partition into two M-independent sets.

This is an effective deterministic polynomial-bit algorithm. The input is the bipartite incidence list. The M independence oracle is the (1,2)-sparsity test on the 3-uniform neighbourhood hypergraph, by Jordán-Kaszanitzky's one-dimensional affine-rigidity theorem; Streinu-Theran's hypergraph pebble game supplies a deterministic polynomial-time implementation. Edmonds' matroid-union algorithm computes the two-fold union rank and returns a min-max obstruction I. The subspace U_I=span(v_j:j in I) attains Phi. No symbolic Gaussian elimination, PIT, field specialization, generic-rank oracle or submodular optimization is hidden in the algorithm. Its decisions depend only on integer incidence data. A dependence certificate is the min-max set I; the explicit stress nullity is q-r_(M union M).

The algorithmic family |E_j|<=3 was already covered by the earlier at-most-two-exception completion theorem. The new result identifies the exact BCDZ potential-equality mechanism and supplies a matroid-union certificate; it does not enlarge the unrestricted CSP-0003 family.

The coordinate-support shortcut is false. For m=5,n=6, take three columns with support S1={1,2,3} and three with support S2={3,4,5}. The two coordinate sections V1,V2 are independent lines. Their span U=V1+V2 is the unique maximizer and Phi=2, whereas every coordinate-supported subspace achieves at most one. This is minimal within the two-distinct-3-support-line family: m>=5 is needed for the union of the supports to exceed four, and p,q>=3 (hence n>=6) are needed for a strict gap. Adding an unused sixth row gives the same example at m=n=6. It is not an Ingleton violation: on this instance r_P=r_BR=16 and two explicit stresses are given in the paper.

This result does not determine global representability of P_{2,2}. If any |E_j|>=4, then V_j may have dimension at least two, and multiple basis directions in the same block share the same scalar s_j. The ordinary two-fold matroid-union determinant argument no longer applies. Global BCDZ representability, general grouped rank, unbounded copy-core rank, the pinned c=0,1 oracle and CSP-0003 remain open.

### Two arbitrary-dimensional exceptional sections

Theorem 1.2 removes the line restriction for at most two columns. If V_1,V_2 are the two exceptional local sections and all other nonzero V_j are lines Kv_j, then

    Phi(E)=max_I (|I|-r_(M/V_1)(I)-r_(M/V_2)(I))
          = |J_3|-r_((M/V_1) union (M/V_2))(J_3).

For fixed I, W=span(v_j:j in I) is an optimal potential subspace: any extra directions from U intersect V_1 and V_2 in quotient dimensions a,b with common part c, and change the objective by at most -a-b+2c≤0. For the Jacobian stress map, quotient Wambient⊕Wambient by the two exceptional graph subspaces. The remaining line columns become (v_j mod V_2, z_j(v_j mod V_1)), with independent z_j=(s_j-s_2)/(s_j-s_1); hence their column matroid is the union of the two contractions.

The contraction M/V_a is computed without a field-rank oracle. Choose anchors p_a,q_a in E_{j_a}; the circuit triples {p_a,q_a,r} for r in E_{j_a}\\{p_a,q_a} form an explicit basis B_a of V_a. Then r_(M/V_a)(I)=r_{\hat M}(B_a union I)-|B_a|, so independence is exactly (1,2)-sparsity of the augmented triple family. Run the same deterministic pebble-game test and Edmonds union algorithm. The total number of augmented triples is at most |J_3|+m. This proves potential/completion equality and a polynomial-bit algorithm on the entire at-most-two-arbitrary-exception family; that completion family was already present in the earlier manuscript, so the new contribution is its BCDZ potential representation and certificate. Three or more arbitrary-dimensional local sections remain open.

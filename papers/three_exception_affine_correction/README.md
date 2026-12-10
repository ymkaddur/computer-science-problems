# Rank-Two Completion Quotients: Three-Exception Corrections and Stress-Core Structure

**Version:** 0.13 working paper, 10 December 2026.
**Linked problem:** CSP-0003.
**Byline:** UNKNOWN / BYLINE_PENDING.
**Proof:** WORKING_PROOF. **Lean:** NONE. **Independent review:** NONE. **Prior art:** PARTIAL. **PDF:** PDF_PENDING. **External status:** NOT_SUBMITTED.

## v0.13 — capacity forests and iterated pair closure

In the high-common-neighbour coloured quotient, form the bipartite graph between the surviving coordinates and the residual support-three columns. An owner coordinate has capacity one; an uncovered coordinate, which retains both coefficient rows, has capacity two. Let `nu_gamma` be the maximum capacitated matching size. If the support graph is a forest, or more generally if some maximum matching has acyclic selected support, then

    rank C_chi = nu_gamma,

    Phi_chi = |J_3|-nu_gamma
            = max_F (|F|-gamma(N(F))).

The rank lower bound is certified by a leaf-elimination determinant. A leaf owner row is an ordinary pivot. At an uncovered coordinate carrying two selected rows, a leaf column `r` is eliminated after replacing the second row by `row_2-u_r row_1`; all remaining entries at that coordinate become the nonzero factors `(u_f-u_r)x_f(a)`. The Hall-deficient set supplies the BCDZ maximizer and a complete saturation witness. Thus a strict specific-potential gap requires an essential cycle in every maximum capacitated matching certificate.

The graph has at most `3q` edges. Cloning each uncovered coordinate twice reduces the oracle to ordinary bipartite matching. With `s` exceptional columns, `e=|E|`, `L=h+n+e`, and `q=|J_3|`, the complete bound is

    O(hs + L log L + q sqrt(q+|Omega|))

word operations and linear auxiliary space. A matching, its leaf order and a Hall set are exact certificates. The result permits any number of colours and owner blocks of arbitrary dimension.

An isolated owner cycle is also exact. Its determinant has the two cyclic matching products. A cycle using different owner colours is generically nonsingular because the products contain different factors `u_r-s_i`; a monochromatic cycle factors to the ordinary affine-circuit matrix. Disjoint unions of these cycles and capacity forests therefore have deterministic exact ranks.

Outside the high-common-neighbour regime, define

    S_0=0,
    S_(t+1)=sum_(i<j) ((E_i+S_t) intersect (E_j+S_t)).

This stabilizes at the least subspace `S_infinity` whose exceptional quotient sections are pairwise disjoint. A BCDZ maximizer may be chosen to contain it, and the exceptional graph image contains `S_infinity direct_sum S_infinity`. A new realizable `h=7` example with

    I_1=56, I_2=347, I_3=123, I_4=124

has only the original pair line `U_1234`, but quotienting by that line creates a new one-dimensional intersection between the first two exceptional sections. Hence one-step pair saturation is not generally closed. Together with the v0.12 `h=6` example, this separates re-emergent pair overlaps from genuine higher-order relations.

## v0.12 — saturation defect and the non-distributive overlap core

In the v0.11 high-common-neighbour quotient, write

    Q = K^B direct_sum direct_sum_i E_i,
    H_chi = direct_sum_i E_i tensor (1,s_i).

For `W<=Q`, define

    delta(W)=dim((W tensor K^2) intersect H_chi),

    sigma(W)=max_(U>=W)
      [sum_i dim(U intersect E_i)-2(dim U-dim W)].

If `W_T` is the span of a labelled residual subset `T`, the completion nullity and BCDZ residual are exactly

    nu_chi=max_T [|T|-2dim W_T+delta(W_T)],

    Phi_chi=max_T [|T|-2dim W_T+sigma(W_T)].

The pointwise gap `delta(W)-sigma(W)` is the minimum, over `U>=W`, of two nonnegative terms: the dimension of the port kernel not captured by the owner parts of `U`, plus the cokernel dimension left when those owner graphs map to `(U/W) direct_sum (U/W)`. Thus `P=BR` on the instance exactly when some completion-nullity-maximizing residual span has a subspace that captures the whole port kernel and fills the quotient square. A strict gap on every completion maximizer would be a generic-code nonrepresentability certificate for the specific BCDZ potential, not merely an abstract Mason counterexample.

When every nonempty owner block `A_i` has size one, the defect always vanishes for any number of colours. Adjoin the owner coordinate vectors `e_i` to the residual affine-circuit vectors and call the resulting matroid `M^+` on

    G=J_3 disjoint_union O.

Then

    Phi(E)=kappa_Omega+|G|-r_(M^+ union M^+)(G)
          =|E|-r_BR(E).

Two common-neighbour anchors `p,q` represent owner `i` by the labelled triple `{p,q,a_i}`. Contracting the anchor basis of `U_Omega` turns `M^+` into an ordinary affine-circuit matroid. With `g=|G|`, `b=max(0,h-|Omega|-2)`, `e=|E|` and `L=h+n+e`, the complete deterministic cost is

    O(hs + L log L + (b+g^3)(h^2+b+g))

word operations and polynomial space. This handles arbitrarily many colours, repeated supports, parallel residual columns and arbitrary affine-circuit dependencies. The v0.11 three-colour example is a direct instance of this theorem.

Outside the high-common-neighbour regime, let `Bcal` be the distinct pair-support intersections `T_i intersect T_j` of size at least three, and let `S` be the sum of their coordinate sections. The exact dual quotient is

    S^perp=rho(P_Bcal),

where `P_Bcal` consists of vectors whose restriction to every block in `Bcal` is affine in the coordinate labels. Adding exceptional type `i` adds the condition “affine on `T_i`”, so every exceptional subfamily-sum rank is a difference of two dimensions of such piecewise-affine spaces. Anchor triples and `(1,2)`-sparsity compute all these dimensions from incidence.

A minimum non-distributive coordinate-root example has

    h=6,
    T_1=1234, T_2=1235, T_3=1456.

Only the pair block `123` contributes to `S`, so `dim S=1`, while the v0.11 coordinate set would give a three-dimensional space. In `C_col/S`, the exceptional images have dimensions `1,1,2`, every pair intersects trivially, but their sum has dimension three. This is a genuine one-dimensional three-way relation after all original pair intersections are removed. It is an actual CSP-0003 incidence obstruction, distinct from the inherited abstract tensor counterexamples.

## v0.11 — pair saturation and the coloured coordinate-root core

Let `I_1,...,I_s` be the non-neighbour sets of any number of exceptional columns, repeated supports included, and assume

    |union_i I_i| <= h-2.

Define

    Omega = intersection_(i<j)(I_i union I_j),
    A_i = Omega\I_i,
    B = intersection_i I_i.

Then the sum of all pairwise exceptional intersections is exactly the root space `U_Omega`. It can be forced into a BCDZ-potential maximizer, and its graph square is contained in the exceptional image. Evaluation on `Omega` identifies the quotient with `K^Omega`; the surviving image of exceptional column `i` is the coordinate block `K^(A_i)`. The sets `A_i` are pairwise disjoint.

If

    c_i = h-2-|I_i union Omega|,
    kappa_Omega = sum_i c_i - 2(h-2-|Omega|),

and `x_r` is the restricted affine-circuit vector of a labelled support-three column with independent scalar `u_r`, the exact residual matrix has rows

    a in B:   (x_r(a),u_r x_r(a)),
    a in A_i: (u_r-s_i)x_r(a).

Thus

    nullity_BR(E)=kappa_Omega+|J_3|-rank(C_chi),

while the BCDZ potential is `kappa_Omega` plus the explicit subspace maximum on the disjoint coordinate blocks. Equality of these two residual quantities is now the exact specific `P_(2,2)=BR_(2,2)` gate on this family.

When at most two owner sets `A_i` are nonempty, a coefficient-plane transformation reduces the coloured matrix to

    [X_(R_1); X_(R_2) D_z].

Its column matroid is the union of two affine-circuit contractions `M_(R_1) union M_(R_2)`. Anchor triples and the `(1,2)`-sparsity pebble game implement both contraction oracles, and Edmonds union computes the rank and a min-max certificate. For `s` exceptional columns, `q=|J_3|`, `e=|E|`, `L=h+n+e`, and total contraction-basis size `b`, the conservative complete cost is

    O(hs + L log L + (b+q^3)(h^2+b+q))

word operations and polynomial space. This theorem allows four or more singleton types; only the number of surviving owner colours matters. If `Omega` is empty, the exceptional columns saturate the whole coefficient plane and every residual line is absorbed.

Three owner colours are a real boundary. At `h=6`, take exceptional supports

    1456, 2456, 3456

and residual triples

    123, 124, 134, 234.

Here `Omega={1,2,3}`, each owner block is one coordinate and `kappa_Omega=1`. The four uncoloured restricted circuits form `U_(2,4)`, whose two-fold union has rank four, while the actual coloured matrix has rank three. The total stress nullity and BCDZ deficiency are both two, so the Jacobian rank is 22. This is a genuine coordinate-root falsifier of colour-forgetting, not an abstract tensor example and not a counterexample to the specific BCDZ potential.

Version 0.12 resolves arbitrary numbers of colours when every owner block is one-dimensional and gives the exact saturation-defect criterion for larger owner blocks. Outside the union-size hypothesis it replaces the informal non-distributive boundary by a piecewise-affine overlap system. Global representability and unrestricted CSP-0003 remain open.

## v0.10 — mixed repeated and singleton sections

The duplicated-section theorem now composes exactly with the earlier two-block theorem. Let the repeated exceptional support types have local sections `V_a` and multiplicities `mu_a>=2`, and allow at most two further exceptional supports `T_1,T_2` occurring once, with local sections `W_1,W_2`. Put

    V_R = sum_a V_a,
    kappa_R = sum_a mu_a dim(V_a) - 2 dim(V_R),
    c_b = dim(W_b intersect V_R),
    P_b = M/(V_R+W_b).

Then

    Phi(E) = kappa_R+c_1+c_2+|J_3|-r_(P_1 union P_2)(J_3),
    r_P(E) = r_BR(E) = |E|-Phi(E).

The potential proof first forces `V_R` into a maximizer, then applies the exact two-block theorem in `C_col/V_R`. The completion proof quotients by the repeated image `V_R direct_sum V_R`; the two singleton graphs are injective in the quotient and the residual line columns represent the union of `M/(V_R+W_1)` and `M/(V_R+W_2)`.

Formation remains incidence-only. A greedy `(1,2)`-sparse basis `B_R` represents `V_R`; extending it by the anchor basis of `W_b` gives a basis `B_b` of `V_R+W_b`, with

    c_b = dim(W_b)+|B_R|-|B_b|,
    r_(P_b)(I) = r_Mhat(B_b union I)-|B_b|.

With `e=|E|`, `L=m+n+e`, total distinct-support anchor count `b`, and `q=|J_3|`, the complete cost remains

    O(L log L + (b+q^3)(m^2+b+q))

word operations and polynomial space. The historical smallest actual coordinate-root coupling example is now covered: two exceptional columns share a support, the third is singleton, and the two residual columns are line sections.

For three singleton sections, the paper proves the universal identity

    max_U (-2 dim U + sum_i dim(U intersect A_i))
      = dim(A_1 intersect A_2 intersect A_3).

Hence three singleton exceptional columns with no support-three residual have an exact triple-intersection rank formula. More generally, if a formed subspace attains this equality and contains every residual line vector, its three graph subspaces fill `U direct_sum U` and absorb all those line columns. This yields common-core and full-axis incidence criteria. Version 0.11 performs pair saturation, while v0.12 resolves arbitrary one-dimensional owner colours and identifies the exact higher-dimensional saturation defect and non-distributive overlap quotient.

## v0.9 — multiplicity-two exceptional-section saturation

Let the distinct column supports of size at least four be `S_a`, and suppose every such support occurs with multiplicity `mu_a>=2`. Put

    V_a = C_col intersect K^(S_a),
    V_* = sum_a V_a,
    N = M/V_*,
    kappa = sum_a mu_a dim(V_a) - 2 dim(V_*),

where `M` is the affine-circuit matroid on the remaining labelled triple-support columns `J_3`. The new theorem proves

    Phi(E) = kappa + |J_3| - r_(N union N)(J_3),
    r_P(E) = r_BR(E)
           = |E| - kappa - |J_3| + r_(N union N)(J_3).

The potential proof is an exact saturation argument. Adding `V_a` to a candidate subspace changes the objective by at least

    (mu_a-2) dim(V_a/(U intersect V_a)),

so an optimum contains `V_*`. The residual objective is the ordinary two-fold union deficiency of `M/V_*`. On the completion side, two generic coefficient directions from every repeated support type span the coefficient plane. The exceptional graph subspaces therefore have image exactly `V_* direct_sum V_*`, with kernel dimension `kappa`; quotienting leaves the standard generic matrix `[Vbar;Vbar D_s]` for two copies of `M/V_*`.

The theorem has a deterministic incidence-only implementation. For each distinct exceptional support, anchor at two coordinates and form its `|S_a|-2` affine-circuit triples. Greedy `(1,2)`-sparsity extraction from their labelled union gives a basis `B_*` of `V_*`. Then

    r_(M/V_*)(I) = r_Mhat(B_* union I) - |B_*|,

so the same hypergraph pebble game is the contraction oracle for Edmonds union. With `e=|E|`, `L=m+n+e`, `b=sum_a(|S_a|-2)` and `q=|J_3|`, a conservative cost, including the input scan and deterministic grouping of equal support lists, is

    O(L log L + (b+q^3)(m^2+b+q))

word operations and polynomial space; labels and counters have `O(log L)` bits. The terminal union obstruction gives the exact potential maximizer `V_*+span{v_j:j in I}`. No symbolic rank, PIT, field specialization, solver or SFM call is hidden.

The old three-identical-full-support example is now a positive case: `mu=3`, `V_*=C_col`, `kappa=2`, hence `Phi=2`. A new sharp boundary uses three singleton four-supports on six rows,

    1234, 1256, 3456.

Their two-dimensional local sections are pairwise disjoint and span `C_col`, but their three graph subspaces have image dimension six rather than the saturated dimension eight. The actual stress map is injective and `Phi=0`, so this is not a potential/completion counterexample; it falsifies only the step that would let one singleton copy fill both coefficient axes. It is minimum for the pairwise-trivial three-singleton pattern.

This extends v0.8 from at most two arbitrary-dimensional sections to arbitrarily many exceptional support types when every type is duplicated. The family is not deletion-closed, so the theorem is stated pointwise rather than as one fixed-ground-set matroid restriction. Version 0.10 further permits up to two singleton exceptional types after the repeated background is contracted, v0.11 adds pair saturation, and v0.12 resolves arbitrary one-dimensional owner colours. Higher-dimensional positive-defect cores, global representability of `P_(2,2)`, and unrestricted CSP-0003 remain open.

## v0.7 — exact repeated-direction characterizations

For an arbitrary-degree labelled triple hypergraph, each copy of degree at least two contributes a star on its incident triples. Degree-zero copies are zero rows; degree-one copies force their unique incident stress coefficient to zero and contribute no star edge. Orient each star edge from root to leaf, with incidence entries +1 at the tail and -1 at the head. If B is the resulting incidence matrix and Lambda records the repeated coordinate on each star edge, then the stress space is exactly

    ker C_H ≅ ker(B^T) ∩ ker(B^T Lambda),
    rank C_H = |E| - m_D + rank([B^T; B^T Lambda]),
    m_D = sum_w (deg(w)-1)_+.

The inverse stress/flow map is proved explicitly by the two zero-moment equations at each triple and the zero total divergence on each copy-star. Equivalently, the second factor is the preimage of the graphic cycle space under Lambda; Lambda^{-1}Z means preimage, not an inverse matrix, since a fixed zero anchor makes Lambda singular. The matrix has 2|E| rows, m_D columns, at most four nonzeros per column, degree-r minors of coefficient height at most r!, and potentially exponentially many monomials. The map converts supplied witnesses in linear size, but does not compute a symbolic kernel basis or solve the unbounded rank problem.

For c=0,1, the moment constraint matrix is separately represented by a pinned repeated-direction graph: active copies give stars, pinned endpoints give edges to a ground vertex. Its cycle-space intersection carries the exact moment correction: rank of two functionals for c=0, and vanishing of m1-t_q m0 for c=1. The Monte Carlo baseline uses [T0;M] only for c=0; for c=1 it uses [T0;m1-t_qm0] after deleting the zero coordinate. No deterministic derandomization is claimed.

The h=7 two-pair example induces a (2,2)-tight direction graph partitionable into two spanning trees but with repeated-direction rank 13 rather than 14. It is minimal in the number of generic coordinate classes for that pattern, with two fixed pin anchors 0 and 1. This falsifies direct substitution of Whiteley's independent-direction two-forest criterion.

The unbounded noncubic 3-core is an endpoint-weighted incidence-kernel intersection, not the repeated-direction diagonal rescaling. K_{3,4} is the smallest noncubic simple 3-core and has stress dimension two. The grouped rank remains equivalent to the original rank-two completion Jacobian and hence to unrestricted CSP-0003 by the existing padding reduction. Li's 2026 unit-norm tight-frame Rado theorem is cited as methodological precedent only; its hypotheses do not match CSP-0003. BCDZ P_{2,2} representability remains open; Tyomkyn's representability theorem is conditional on that premise, and the global Mason maximality refutation does not settle it.

## v0.8 — exact BCDZ potential on line sections

For the generic [m,m-2] MDS code C_col=ker([1; t_i]), put V_j=C_col intersect K^{E_j}. If every column support has size at most three, each V_j is zero or a line. Let v_j generate the nonzero line for the three-element supports, and let M be their one-dimensional affine-circuit matroid. The exact identity is

    Phi(E) = |J_3| - r_(M union M)(J_3),
    r_P(E) = |E| - |J_3| + r_(M union M)(J_3)
           = r_BR(E).

In particular, for any fixed choice of at most three allowed row coordinates T_j per column, the restriction of P_{2,2}(m,n) to the ground set union_j(T_j x {j}) is represented by the generic rank-two completion Jacobian.

The proof has two parts. First, for line subspaces, maximizing -2 dim U + sum_j dim(U intersect V_j) is exactly the matroid-union deficiency max_I(|I|-2 r_M(I)). Second, the generic rank-two completion stress matrix after eliminating each degree-three right vertex is [V; V diag(s_j)]; its generic column matroid is M union M because determinant coefficients are indexed by the partition of columns between the two blocks.

Theorem 1.2 extends this to at most two arbitrary-dimensional exceptional sections V_1,V_2, with every other V_j a line or zero. It proves

    Phi(E) = |J_3| - r_((M/V_1) union (M/V_2))(J_3).

For a fixed set I of line columns, the best potential subspace is W_I=span(v_j:j in I): adding any further directions changes the objective by at most -a-b+2c≤0, where a,b are the new dimensions from V_1,V_2 and c their common quotient dimension. The resulting objective is |I|-r_(M/V_1)(I)-r_(M/V_2)(I). On the completion side, quotient W⊕W by the injective sum of the two exceptional graphs {(u,s_1u):u in V_1} and {(u,s_2u):u in V_2}. The remaining line columns become (v_j mod V_2, z_j(v_j mod V_1)) with independent z_j=(s_j-s_2)/(s_j-s_1), whose generic matroid is the union of the two contracted matroids.

Each contraction oracle is formed explicitly. Choose two anchor coordinates p_a,q_a in the exceptional support E_{j_a}; the |E_{j_a}|-2 circuit vectors on triples {p_a,q_a,r} form a basis B_a of V_a. Then r_(M/V_a)(I)=r_{\hat M}(B_a union I)-|B_a|. Thus independence is exactly (1,2)-sparsity of the augmented labelled triple hypergraph. The same pebble-game oracle and Edmonds union algorithm give a deterministic polynomial-bit algorithm. Within v0.8 this covers the complete at-most-two-arbitrary-exception family already treated by the paper's earlier completion algorithm; v0.9 extends beyond two exceptions under the multiplicity-two hypothesis above.

This yields a deterministic polynomial-bit algorithm: form the 3-uniform hypergraph of right-neighbourhood triples; test its one-dimensional affine-circuit matroid by the (1,2)-sparsity hypergraph pebble game; compute the union of two copies by Edmonds' augmenting-path matroid-union algorithm. The min-max obstruction I gives the maximizing subspace U_I=span(v_j:j in I), the exact Phi, and a compact dependence certificate. The computation uses only the incidence list and integer counts; it does not perform symbolic Gaussian elimination, PIT or generic-field specialization. Determinant degrees and coefficient heights remain polynomial (degree at most 2r and height at most r! 2^r), but the algorithm does not expand them.

The line-section determinant argument alone does not extend to an arbitrary singleton support of size four or more: then `dim V_j` can be at least two and all basis directions in that block share one scalar `s_j`. Theorem 1.2 handles at most two such blocks, v0.9 handles arbitrarily many duplicated types, and v0.10 combines both mechanisms. General three-singleton families with unabsorbed residual lines, global representability of `P_(2,2)` and unrestricted CSP-0003 remain open. The max-degree-three completion algorithm was already included in the earlier at-most-two-exception family; v0.8 identifies its exact BCDZ-potential equality mechanism rather than claiming a new unrestricted graph family.

The minimal two-line example has m=5,n=6, with triple supports S1={1,2,3} repeated three times and S2={3,4,5} repeated three times. Its unique potential maximizer is V1+V2, not a coordinate-supported subspace; Phi=2 while the best coordinate-supported value is 1. Adding an unused sixth row gives the same counterexample at m=n=6. This is not an Ingleton violation or a nonrepresentability proof: the line-section theorem gives r_P=r_BR=16 on this example.

The manuscript proves an exact arbitrary-overlap formula for the three-exception quotient in rank-two generic matrix completion. It first expresses the coupled intersection through three affine-circuit ranks and an affine-motion correction of dimension at most two, then absorbs that correction into a second glued circuit rank with two anchor pairs, giving `dim(S_A intersect S_B)=r_A+r_B-r_Delta`. The correction is characterized by necessary-and-sufficient rank-increment tests for `c=0,1`; these are exact but still require symbolic ranks. For `c>=2`, `delta=0`. A further nested-incidence condition gives a deterministic polynomial-bit three-exception algorithm through three `(1,2)`-sparsity matroid ranks. The earlier at-most-two-exception matroid-union algorithm is retained with its precise degree assumptions.

The paper also gives an `h=7` minimum instance for a two-pair dependence pattern in the actual joint construction: its hypergraph is `(1,2)`-sparse but its repeated-coordinate circuit matrix has rank one below its generic rigidity rank. A coordinate-class decomposition isolates this defect in a matrix with one row per duplicated coordinate class, and its annihilator has an exact affine-potential description. In v0.5, the rank-two Jacobian stress space was reduced exactly to the graph 3-core, with a gain-balance rank formula for cubic cores. In v0.6, two further structural reductions are proved. First, if every non-representative copy in the terminal copy core has degree two, its row matrix is a gain-incidence matrix on the graph whose vertices are triples and whose edges are copies. If `b_c` components are balanced and `X` is their factored kernel basis, then `rank C=|E_0|+|E_c|-b_c+rank(Cbar X)`. Pairwise disjoint representative-support sets with one singleton representative incidence per component force `rank(Cbar X)=b_c`, hence full column rank even with a nonempty copy core. A four-edge example has collapsed stress nullity two but full original rank. Second, a 3-core with a fixed number `q` of noncubic vertices and fixed maximum degree `Delta` has an exact `2q`-row interface stress matrix. Its minors are bounded-top-fanin depth-three circuits; Saxena--Seshadhri's deterministic black-box PIT over a polynomial list of finite fields, combined with an integer coefficient-height bound, gives exact polynomial-bit rank and stress-basis recovery. This covers all neighborhood-overlap patterns in the three-exception setting when the reduced graph has fixed interface size and degree bound, including bounded `c=0,1` cases. It does not cover unbounded `q` or `Delta`.

There is a further copy-core subclass in which the residual matrix `Cbar X` itself is polynomial-bit computable: if the number `b_c` of balanced copy-graph components and the maximum representative-copy incidence count `delta` are fixed, each entry of `Cbar X` is a sum of at most `delta` factored products. Its minors have constant top fan-in, so the same finite-field PIT and coefficient-height lifting compute the exact rank and stress basis, including dependent cases not covered by the representative-support pivot criterion.

For four or more exceptions, GM-MDS and submodular minimization give deterministic polynomial-bit bases for each `U_I` and their sum `U_*`. A scaled-evaluation isomorphism identifies the actual grouped exceptional sum with a normalized rank-two completion Jacobian on its incidence graph, equivalently a sparse two-axis rigidity matrix. A padding theorem proves polynomial-time equivalence of rank functions with the natural rank-function extension of CSP-0003. For the original decision problem, the reduction to grouped-rank threshold is one-query many-one; the reverse decision reduction is Turing, using at most `e` independence queries. The padding uses at most `4s+20` vertices and `4s+16` edges, including degree-zero right vertices. Tyomkyn's 2026 paper refutes global Mason maximality by a 32-edge circuit-hyperplane in `BR_{2,2}(9,9)`; this does not establish that the specific BCDZ potential matroid differs from generic birigidity. The potential representability/equality question remains open. The complete `K4,4` case has axis-rigidity rank 12 rather than its generic planar rigidity rank 13, so Laman's generic rank cannot be substituted. The withdrawn subfamily-sum tensor-rank formula is refuted by a counterexample minimal in three summands and ambient dimension two. General higher-degree copy-core residuals, unbounded noncubic interfaces, and unrestricted grouped rank remain open; the paper does not solve CSP-0003.

`main.pdf` is intentionally absent. E has no compute lease, so no TeX compiler, PDF build, Lean, script, solver, GPU or local test was run. The exact LaTeX source is `main.tex` and the bibliography is `references.bib`.
**Additional v0.6 copy-core class.** If the number `b_c` of balanced components of the degree-two copy graph and the maximum representative-copy incidence count `delta` are fixed, every entry of `Cbar X` is a sum of at most `delta` factored products. Its minors have constant top fan-in, so the same finite-field PIT and coefficient-height lifting compute the exact rank and stress basis, including dependent cases not covered by the representative-support pivot criterion.

# Moment potentials eliminate the recursive weight search in the H6 hypergraph construction

11 December 2026. Working written proof, independent review and comprehensive priority assessment pending.

## 1. Statement and provenance

The Frankl--Furedi six-vertex template H6 can be described on a cyclic set of five vertices Z/5Z and a sixth vertex infinity. Its edges are the five cyclic consecutive triples {i,i+1,i+2} and the five triples {i,i+2,infinity}. Every pair belongs to two edges and every four distinct vertices span exactly two edges.

A recursive H6 substitution chooses an arbitrary partition into six parts, including empty parts, places all cross triples prescribed by H6, and independently repeats the construction in each part. Stop at any finite depth, leaving edgeless leaves. The weights and depth may vary arbitrarily at each node. This family is K4-minus-free: four vertices meeting four parts span two edges; those meeting exactly three parts span at most two edges, and those meeting at most two parts cannot span three edges, by the recursive definition. This is the known Frankl--Furedi construction family.

For a 3-graph G on n>=1 vertices and real p>0, write

    Q_p(G) = (2/n^(p+2)) sum_{unordered pairs uv} d_G(uv)^p.

Equivalently sample an ordered pair of vertices independently and uniformly, with a repeated vertex assigned codegree zero, and take the p-th moment of codegree divided by n. The normalization differs from the codegree-squared Turan density convention by a factor tending to one as n grows.

**Theorem.** Every finite recursive H6 substitution, with arbitrary part sizes and arbitrary finite depth, satisfies

    Q_2(G) <= (4/43)(1-1/n^3).                          (1)

Equality is attained by the completely balanced depth-k substitution with n=6^k (including n=1). In fact a nontrivial equality construction must have every effective split balanced and all terminal parts singletons, up to vacuous one-part levels. Consequently the supremal asymptotic squared-codegree density of this ENTIRE recursive family is exactly 4/43. The proof below needs no external flag-algebra bound, search over weights, or numerical certificate.

This is NOT the full Balogh--Clemen--Lidicky conjecture that all K4-minus-free 3-graphs satisfy the asymptotic bound. The general conjecture remains open in the 3 December 2026 source explicitly discussed below. What has been eliminated is the infinite recursive weight optimization inside the proposed extremal construction.

Primary source: Balogh, Lidicky, Pfender and Volec, *The Turan density of K4-minus is 2/7*, Hexagon [2612.00285v2](https://hexagonmath.org/2612.00285v2), 3 December 2026, Sections 1.1, 8.2 and 9.6, PDF printed pages 2,17--18,24 inspected visually. Their Theorem 1.1 announces the ordinary-density result; Lemma 8.2 gives the cubic weight inequality using that theorem; Section 9.6 obtains the balanced value 4/43 and explicitly says the general squared-codegree conjecture remains open. The proof here provides an elementary route to the weight inequality and the sharp full recursive-family second moment without invoking the global theorem. This is a working mathematical transfer, not a claim of unsearched bibliographic priority.

## 2. A scalar principle for all codegree moments

Let x_i be the fraction of vertices in part i of a split, so x_i>=0 and sum_i x_i=1. Put

    c_ij(x)=sum_{k: ijk is an edge of H6} x_k,
    F_p(x)=sum_{i!=j} x_i x_j c_ij(x)^p,
    S_r(x)=sum_i x_i^r.

The exact finite recurrence is

    Q_p(G)=F_p(x)+sum_i x_i^(p+2) Q_p(G_i).             (2)

Indeed a cross pair in parts i,j has codegree exactly n c_ij(x), while a pair in part i has only internal codegree. This gives the two displayed terms after normalization, with empty parts contributing zero.

In particular the supremum of Q_p over all finite constructions, in the limit of arbitrarily many vertices, is

    C_p = sup_{x in simplex, S_(p+2)(x)<1}
                    F_p(x)/(1-S_(p+2)(x)).             (3)

A one-part split creates no edges at that level and may be deleted. For every other split, the definition of C_p implies F_p(x)+S_(p+2)(x) C_p<=C_p. Induction proves the upper bound for every finite tree with edgeless leaves. Conversely fix any nondegenerate x and repeat the same weights at every level to depth k. The recurrence is the geometric series with ratio S_(p+2)(x)<1. For fixed k these real weights can be approximated arbitrarily closely by finite part cardinalities as n tends to infinity, because (2) is continuous on the simplex. Let k tend to infinity afterwards. This proves the reverse supremum. The ratio is finite: the finite graph moments are at most one, and their fixed-weight limits give each ratio at most one. This argument uses no interchange of an unbounded-depth limit with a finite-cardinality rounding error.

Thus a single constant-dimensional inequality replaces a search over every possible recursive depth and weight distribution, simultaneously for every fixed moment p. Formula (3) is an exact reduction, not a solved optimization for every p.

## 3. The quadratic moment collapses to the cubic edge polynomial

Write E(x)=sum_{ijk in H6} x_i x_j x_k. For every edge ijk, the three sets of third vertices N(ij), N(ik), N(jk) partition the six vertices: the edge itself supplies its three distinct opposite vertices, and every outside vertex belongs to exactly one of the three sets because every four vertices span exactly two edges. Hence

    c_ij(x)+c_ik(x)+c_jk(x)=1.

Expand the squares by their second factor, using c_ij as the weighted sum of its neighbors. This yields

    F_2(x)
      = 2 sum_{ijk in H6} x_i x_j x_k
                   [c_ij(x)+c_ik(x)+c_jk(x)]
      = 2 E(x).                                         (4)

No weighted codegree matrix needs to be evaluated. For comparison F_1(x)=6 E(x).

The combinatorial properties used here follow directly from the cyclic description: an adjacent pair on the five-cycle lies in two consecutive triples; a nonadjacent pair lies in one consecutive triple and one infinity triple; each infinity pair lies in two infinity triples. For four vertices omitting infinity, omit one cyclic vertex and exactly two of the five consecutive triples remain. For infinity and three cyclic vertices, the cyclic triple either is consecutive (one diagonal pair, giving one additional infinity edge) or is not consecutive (two diagonal pairs, giving two infinity edges). Thus the pair and four-set assertions do not require enumeration of all hypergraphs.

## 4. An elementary cubic inequality independent of the global density theorem

**Lemma.** On the six-variable simplex,

    Phi(x)=21 E(x)+S_3(x)<=1,                            (5)

with equality only at the uniform vector or a simplex vertex.

This is the inequality of the source's Lemma 8.2(a),(b), after multiplying its f by 7/2. The source obtains the bound from its global Theorem 1.1 and then uses derivative equations for equality. The following direct proof instead evaluates all possible support sizes at a maximum of Phi. It needs no global extremal result.

Let S={i:x_i>0}, s=|S|, q=S_2(x). A maximum exists on the compact simplex. For s>=2 it is an interior point of its support face; the partial derivatives on that face have a common value lambda. Euler's homogeneous-polynomial identity gives lambda=3 Phi(x). Let mu_jk count the edges ijk with i in S. Summing the derivative equations over i in S gives

    s Phi(x)=7 sum_{j<k in S} mu_jk x_j x_k + q.          (6)

If s=6, every mu_jk=2, so 6 Phi=7-6q<=6 by q>=1/6, with equality only at the uniform vector.

If s=5, omit v. The five pairs forming the link of v are a 5-cycle, because that link is a simple 2-regular graph on five vertices. Call this set of pairs A, and the five complementary pairs B. The complementary graph is also a 5-cycle. Their mu values are respectively one and two. Put P_A=sum_A x_j x_k and P_B=sum_B x_j x_k. Since B has degree two at every vertex, 2xy<=x^2+y^2 gives P_B<=q. Equation (6) becomes

    5 Phi=7-6q-7P_A.

Also 1=q+2P_A+2P_B<=3q+2P_A, so 6q+4P_A>=2. Thus 5 Phi<=5-3P_A<5, since all five support weights are positive.

If s=4, its two edges have the form abc,abd. Put t=x_a+x_b, u=x_c+x_d, t+u=1. Then

    Phi <= t^3+u^3+x_a x_b(21u-3t)
         = 1-3tu+3x_a x_b(8u-1).

For u<=1/8 this is strictly less than one. Otherwise use x_a x_b<=t^2/4. The needed strict inequality t(8u-1)<4u follows from 8u^2-5u+1>0, whose discriminant is negative and leading coefficient positive. This covers all positive weights on that face without a stationary-point assumption.

If s=3 and its support is an edge, expand (x+y+z)^3. The six terms x^2 y, x^2 z, y^2 x, y^2 z, z^2 x, z^2 y have sum at least 6xyz by AM--GM. Hence 1-Phi=3 sum_sym x^2 y-15xyz>=3xyz>0. If its support is not an edge, or s=2, E=0 and S_3<1. Finally s=1 gives Phi=1. These cases prove the maximum bound, and every equality point is a maximum, so the equality classification follows. QED.

## 5. A quartic moment inequality and exact finite induction

We also have, on the same simplex,

    43 S_3(x)-42 S_4(x)>=1,                              (7)

with equality only at the uniform vector and simplex vertices.

Proof. Let f(t)=43t^3-42t^4. On [0,1/2], f''(t)=6t(43-84t)>=0, with strict convexity apart from the zero endpoint. If every x_i<=1/2, Jensen gives sum_i f(x_i)>=6 f(1/6)=1, and equality requires all x_i=1/6. If some x_i>1/2, note f(t)>=1 on [1/2,1], with strict inequality for 1/2<=t<1: its derivative t^2(129-168t) changes sign at most once from positive to negative, and the endpoint values are 11/4 and 1. All other terms are nonnegative. Equality then requires that x_i=1. QED.

Now by (4) and (5),

    F_2(x) <= (2/21)(1-S_3(x)).

By (7), 43(1-S_3)<=42(1-S_4). Consequently

    F_2(x) <= (4/43)(1-S_4(x)),                          (8)

and at any nondegenerate x equality is possible only at the uniform vector, where it holds by direct substitution. This is an exact certificate for the ratio in (3) at p=2.

To prove the finite strengthening (1), induct on the substitution depth. At a terminal edgeless part of size n>=1 it holds, with equality iff n=1. For any split of n vertices into positive n_i (ignore empty parts) use (2), (8) and the child bounds:

    Q_2(G)
      <= C(1-S_4)+C sum_i x_i^4(1-1/n_i^3)
       = C(1-sum_i n_i/n^4)
       = C(1-1/n^3),

where C=4/43. Equality at a nondegenerate split requires equality in (8) and in all positive child bounds. Thus it requires six equal nonempty parts and each child recursively attaining its own bound. The finite equality constructions, after deleting vacuous one-part splits, have all terminal parts of size one and all effective internal nodes balanced. Therefore their order is 6^k; conversely these balanced substitutions attain equality. This proves the theorem without any external density upper bound.

## 6. A general obstruction and a falsifier of moment-independent extremizers

For every K4-minus-free 3-graph G, let e=|E(G)| and N_1 be the number of four-vertex sets inducing exactly one edge. For each edge abc, every outside vertex extends at most one of the pairs ab,ac,bc to an edge; otherwise the four vertices would contain three edges. Therefore

    n-[d(ab)+d(ac)+d(bc)]

counts exactly the outside vertices inducing only the original edge. Sum over edges: each one-edge four-set is counted once, and each codegree d(p) occurs d(p) times. This gives the exact identity

    sum_{pairs p} d(p)^2 = n e-N_1.                     (9)

In particular, writing delta for ordinary edge density and q_1 for the one-edge four-set density, along any sequence with limiting densities,

    Q_2 -> delta/3 - q_1/12.

To exceed 4/43 one must have delta>12/43, and the desired full conjecture is equivalent to q_1>=4 delta-48/43. Using the external ordinary-density bound 2/7 confines counterexamples to a density interval of width 2/301 below the ordinary optimum. The exact counting identity is unconditional; this final interval uses the published ordinary-density claim, not a new verification of it. Moreover the external stability theorem gives Q_2 tending to 4/43 for any sequence with delta tending to 2/7: changing one triple changes three codegrees by one and the normalized sum by at most 12/n^3, so o(n^3) edit distance preserves this limit. Stability at the endpoint does not settle the intervening interval.

The balanced split is not a universal optimizer for all moments in (3). For uniform x the ratio is

    [(5/6) 3^(-p)]/[1-6^(-(p+1))].

For p=5 this is 160/46655. On three vertices of a single template edge use weights 1/4,1/4,1/2 and zero elsewhere. The ordered pair of the two quarter-weight parts alone contributes 1/256 to F_5; the ratio is at least this, and 1/256>160/46655 (46655>40960). Thus already the fifth moment favors an unbalanced split over the balanced construction. This explicit falsifier prohibits deriving all higher moments from ordinary edge-density extremality or from the quadratic inequality.

## 7. A continuum of exact moments: replace the quartic transfer by a universal power-sum theorem

The squared-moment inequality admits a stronger, independently derived generalization. In this section m denotes the number of weights, not the vertex count.

**Power-sum lemma.** For any integer m>=2, any real r>3, and any nonnegative x_1,...,x_m with sum one,

    (1-S_3(x)) <= A_(m,r) (1-S_r(x)),
    A_(m,r) = (1-m^(-2))/(1-m^(1-r)).                    (10)

Equality occurs only at the uniform vector and simplex vertices. At r=3 the identity holds for all weights.

Proof. Write A=A_(m,r) and f(t)=t^3-A t^r. It suffices to show sum f(x_i)>=1-A. Note 0<A<1 and

    f'(t)=t^2(3-Ar t^(r-3)),
    f''(t)=t(6-Ar(r-1)t^(r-3)).

The second derivative changes sign at most once from positive to negative on the positive axis; thus f' increases strictly up to its turning point and decreases strictly afterwards. Also f'(t)>0 for 0<t<=1/2: indeed r 2^(-(r-3))<3 for r>3 because its logarithmic derivative is 1/r-ln 2<0 on this interval of r.

Consider a global minimum on the compact simplex. If some coordinate is zero but at least two are positive, choose a positive coordinate of size at most 1/2. Moving a small amount of its mass to a zero coordinate decreases the objective, since f'(0)=0 and its positive-coordinate derivative is strictly positive. Such a boundary point is impossible. A vertex gives equality.

At an interior minimum the derivatives are all equal. Two coordinates in the strictly concave region of f cannot occur: the second variation transferring mass between them would be negative. If a coordinate is at the turning point of f', all are equal, because that is its unique maximum. If no coordinate is in the strictly concave region, equality of derivatives again gives uniformity. Otherwise one coordinate t is larger and all the remaining coordinates are equal to s=(1-t)/(m-1). This exhausts the possibilities (including the case where f'' has no sign change before one).

Let t vary from 1/m to one and put F(t)=f(t)+(m-1)f(s). For t>1/m,

    F'(t)=(t^2-s^2)[3-Ar H(t,s)],
    H(t,s)=(t^(r-1)-s^(r-1))/(t^2-s^2).

We claim H is strictly increasing along this path. Express it as

    H(t,s) = (r-1)/(t+s) * [ (1/(t-s)) integral_s^t u^(r-2) du ].

At fixed t+s, this average strictly increases with the length of the interval centered at (t+s)/2. Indeed the average of a strictly convex function on symmetric pairs about a fixed center increases with distance from the center, and integration over the unit interval gives the stated comparison. More explicitly, normalize by t+s: H is (t+s)^(r-3) times (r-1) times the average of z^(r-2) on the interval with endpoints s/(t+s) and t/(t+s). The normalized interval is centered at 1/2 and grows strictly with t; t+s is nondecreasing (constant when m=2), and r-3>0. This proves the claim.

Thus the sign of F' can change only from positive to negative, never from negative to positive. Its minimum is at an endpoint, and the endpoints are equal:

    F(1/m)=m^(-2)-A m^(1-r)=1-A=F(1).

Strict increase of H excludes an interior equality minimum. This finishes the proof of (10), with the asserted equality cases. For m=6, r=4 it recovers exactly (7). No numerical optimization or inequality certificate is assumed.

**Continuum theorem.** For every real p with 1<=p<=2, every finite recursive H6 construction satisfies

    Q_p(G) <= C_p (1-n^(-(p+1))),
    C_p = [(5/6) 3^(-p)]/[1-6^(-(p+1))].               (11)

The balanced substitutions on 6^k vertices attain equality, and these are the only nontrivial equality constructions up to vacuous levels. Consequently (3) is explicitly solved throughout this closed interval.

Proof. For p=1 the cross contribution is 6E. For 1<p<=2 expand one factor of the codegree exactly as in (4), to obtain

    F_p(x)=2 sum_{ijk in H6} x_i x_j x_k
                   [c_ij^(p-1)+c_ik^(p-1)+c_jk^(p-1)].

For each edge the three c's sum to one. Concavity of t^(p-1) on nonnegative t gives the bracket at most 3^(2-p). Zero-weight edges contribute zero, so no ambiguous zero power enters the p=1 case. By (5) and (10) at m=6, r=p+2 (use the identity for p=1),

    F_p <= (2/21)3^(2-p)(1-S_3)
        <= C_p (1-S_(p+2)).

Uniform weights give equality, and for p>1 the power-sum lemma makes every other nondegenerate equality impossible. For p=1 the cubic lemma gives that restriction. Use recurrence (2) and induct on depth: each positive part contributes x_i^(p+2) C_p(1-n_i^(-(p+1))), whose correction sums to C_p/n^(p+1) because x_i=n_i/n. Edgeless leaves attain equality only at size one. This proves (11) and the equality classification. The earlier finite quadratic formula and ordinary-density formula for the recursive family are the endpoints of this continuum. The explicit fifth-moment falsifier in Section 6 shows why a claim for arbitrary p would be false.

The new step is the power-sum ratio theorem, which also applies independently of H6 to recursive optimization problems with cubic weight budgets and higher-power contraction factors. This continuum result only concerns recursive H6 substitutions; it does not transfer the global K4-minus density theorem to other moments. In particular it leaves the general p=2 conjecture open.

## 8. Review and scope

The balanced 4/43 value and H6 combinatorics are attributed to the sources above; the cubic inequality is also in Lemma 8.2 of the 3 December paper. The direct maximizer proof in Section 4 is independent of its global flag-algebra theorem (the stationary-point mechanism has a clear antecedent in that lemma). The proposed new contribution is the exact all-moment recurrence/supremum, the collapse (4), the independent elementary proof of (5), the quartic transfer (7)--(8), and the finite sharp bound throughout arbitrary recursive substitutions. Full priority comparison remains pending. The separate 10 December manuscript Jeong--Park--Yang [Hexagon 2612.01018v1](https://hexagonmath.org/2612.01018v1) also announces ordinary density 2/7; its first PDF page was read visually, with author-reported Lean verification not replayed. Neither source proves the general squared-codegree conjecture in the passages used here.

This is an exact solution of the weight-and-depth optimization for a specified class, not an unrestricted solution of the open codegree-squared problem, and not a priority claim for the 2/7 theorem. The transfer from F6's moment/packing viewpoint is to a conserved local recursion and a direct nonnegative potential inequality, rather than a numerical optimization of certificates. Review should attack the full-support and boundary-support maximum cases, the moment normalization, the exact finite induction, and the distinction between ordinary-density stability and quadratic extremality. All algebra and inequalities were derived by hand; no model, experiment, solver, script, compiler or formal checker was executed.

# Two structural certificates and their limits: Eulerian minors and balanced rainbow triangles

10 December 2026 — research note. Written mathematical derivations, AI-assisted under human research direction; independent review and formal verification pending. No claim of priority or resolution of the full problems. Prior results below are attributed separately. No PDF has been built.

## 1. CSP-0076: exact linear-length spectral test and an intrinsic falsifier

The problem concerns the square Eulerian array M(n,k)=A(n+k,k), where A(m,k) counts permutations with k-1 excedances, for n,k>=1. Strict total positivity requires every finite ordered minor to have positive determinant.

The earlier [cross-ratio and spectral-envelope note](https://github.com/ymkaddur/computer-science-problems/blob/c111e2055d7002ee63a071dcd8b80f9aecafe4d5/research_programs/variable_cross_ratio_dominance_20261210.md) gives a sufficient criterion for a positive TP2 square B of order r. Write

    x_i = B(i,i+1) B(i+1,i) / (B(i,i) B(i+1,i+1)),
    q_i = sqrt(x_i),       0 <= x_i < 1  (1 <= i < r).

Here the strict inequalities are assumed for adjacent ordered 2-by-2 diagonal minors; the envelope argument also needs TP2 on the whole square. Define C with diagonal 1 and C(i,j)=q_i ... q_(j-1) for i<j, symmetrically below the diagonal, and H=C-I. The prior sufficient condition is lambda_max(H)<1. It is not a necessary condition on B.

**Lemma 1 (rational exact test of the envelope).** Put x_0=x_r=0. Form

    d_i = 1/(1-x_(i-1)) + x_i/(1-x_i) - 1/2,
    e_i = x_i/(1-x_i)^2.
    p_1 = d_1,
    p_i = d_i - e_(i-1)/p_(i-1),  i=2,...,r.

Stop and reject the certificate at the first nonpositive pivot. All pivots are positive if and only if lambda_max(H)<1. For rational entries the test uses O(r) rational field operations after the x_i have been supplied, without square roots or dense eigensolvers. It does not assert O(r) bit complexity, nor does it test TP2 on unsupplied entries.

*Proof.* C is positive definite: take independent variance-one variables Z_i and define Y_1=Z_1, Y_(i+1)=q_i Y_i+sqrt(1-x_i) Z_(i+1). Their covariance is C, and the triangular transformation is invertible. Equivalently, the inverse quadratic form is

    v_1^2 + sum_(i=1)^(r-1) (v_(i+1)-q_i v_i)^2/(1-x_i).

Consequently C^(-1)-I/2 is symmetric tridiagonal with diagonal d_i and squared off-diagonals e_i. It is positive definite exactly when C has all eigenvalues strictly below 2. Symmetric elimination of its first coordinate gives the displayed Schur-complement recurrence. Inductively, positive definiteness is equivalent to strictly positive successive pivots. If the pivot is zero or negative, the corresponding reduced quadratic form fails strict positivity, so stopping is valid. For r=1 the pivot is 1/2. For r=2 direct evaluation gives the original condition q_1<1. QED.

**Theorem 2 (failure inside the genuine Eulerian array).** For arbitrarily large n, the 3-by-3 minor on rows n,n+1,n+2 and columns 1,2,3 is strictly positive, but its spectral-envelope condition fails strictly.

*Proof.* Inclusion-exclusion for Eulerian numbers gives

    M(n,1)=1,
    M(n,2)=2^(n+2)-(n+3),
    M(n,3)=3^(n+3)-(n+4)2^(n+3)+binom(n+4,2).

For the specified minor,

    x_1 -> 1/2,       x_2 -> 2/3   as n -> infinity.

For the 3-by-3 envelope,

    det(I-H) = 1 - x_1 - x_2 - 3 x_1 x_2 -> -7/6.

Indeed its off-diagonals are -q_1,-q_2,-q_1q_2; expansion gives the displayed polynomial. Thus for all sufficiently large n, I-H has a negative eigenvalue, so lambda_max(H)>1. On the other hand, divide column j of the actual Eulerian minor by j^(n+j). The resulting matrix converges entrywise to (j^i) for i=0,1,2 and j=1,2,3. Its determinant is (2-1)(3-1)(3-2)=2. The positive column rescalings preserve sign; the actual minors are therefore eventually positive. The adjacent 2-by-2 conditions also hold eventually, by the same asymptotics. QED.

This rejects an attempted all-axis proof using the spectral envelope alone, not the Eulerian positivity conjecture. The exact test remains useful on specific subfamilies. The next viable route must retain actual off-diagonal entries or exploit recurrence/condensation rather than force positivity of the dominating envelope. The falsifier is an infinite tail, not a numerically observed exceptional minor.

## 2. CSP-0081: complementary triangles concentrate at a bounded number of hubs

Let K_(6t+1) be edge-coloured with six colours, each colour having degree t at each vertex; t is a positive even integer. A triangle of palette S uses each of the three distinct colours in S once. For complementary three-colour sets S and S^c, let A and B be their triangle families. Assume there is no vertex-disjoint pair consisting of one triangle of each family. Such a pair would be a rainbow 2K3. The earlier [complementary-type obstruction](https://github.com/ymkaddur/computer-science-problems/blob/c111e2055d7002ee63a071dcd8b80f9aecafe4d5/research_programs/rainbow_complementary_type_lp_obstruction_20261210.md) established the exact cross-intersection-one identity and a saturation exclusion.

**Lemma 3 (bounded codegree).** For any fixed palette, at most 2t triangles of that palette contain a prescribed vertex pair.

*Proof.* If the pair edge has a colour outside the palette there are none. Otherwise the two other colours must appear on the two remaining edges in one of two orders. Each order allows at most t third vertices by regularity at one endpoint. QED.

**Theorem 4 (large complementary families are stars with the same centre).** If |A|>18t and |B|>18t, there exists a vertex contained in every triangle of both families.

*Proof.* A cross pair cannot share two vertices, since the edge between them cannot have a colour in both disjoint palettes. By assumption every cross pair therefore meets in exactly one vertex.

If A has two disjoint triangles, every B triangle contains one vertex from each. There are nine pairs to choose; Lemma 3 gives |B|<=18t. Thus A is intersecting, and symmetry gives the same for B.

For an intersecting palette family F without a common vertex, fix a triangle T. For each v in T there is a triangle T_v in F avoiding v. Every triangle of F containing v meets T_v, hence contains one of the three pairs (v,w) with w in T_v. Lemma 3 gives at most 6t triangles through v. Since every triangle meets T, |F|<=18t. Applying this to A and B gives a centre w of B. If A contained a triangle avoiding w, then all B triangles would contain w and one of its three vertices, giving |B|<=6t, a contradiction. Thus w is common to both. QED.

**Corollary 5 (bounded deletion).** One can delete at most ten vertices so that in the remaining induced colouring, for each of the ten unordered complementary palette pairs, at least one family has size at most 18t. Indeed choose a common centre for each pair for which both original families exceed 18t; remove those centres. Deletion cannot increase the size of any remaining family. The sum of the smaller sizes over the ten pairs is at most 180t. Every surviving vertex has degree in each colour between max(0,t-10) and t.

In particular a counterexample has an almost complementary-free palette support after bounded deletion. The assertion is conditional on the absence of a disjoint complementary pair; it does not prove that the resulting reduced colouring is impossible, or that a star concentration can be realized by a balanced complete colouring.

## 3. Quantified non-saturation

Let B_2 be the number of triangles with exactly two colours. For colour a and vertex v, let d_a(v) count the missing colour-a edges among pairs of neighbours of v in colour a. Counting a triangle with two equal-colour edges at their common vertex gives

    B_2 = sum_(a,v) d_a(v).

If d_a(v)=0, the t+1 vertices consisting of v and its neighbours form a complete connected component in colour a, since all their t incident colour-a edges already occur there. Conversely, every vertex in such a component has defect zero. Remove all such components of colour a, leaving m_a vertices. If m_a>0, the remaining t-regular graph has m_a>=t+2 (a t-regular graph on t+1 vertices would itself be complete), and each remaining vertex has defect at least one. Also m_a is congruent to 6t+1 modulo t+1.

**Corollary 6.** If t != 4 then B_2>=6(t+2); for t>=6 one has the stronger B_2>=6(2t-3). If t=4 and B_2>0, then B_2>=10.

*Proof.* A complete decomposition into cliques of size t+1 requires t+1 to divide 6t+1=6(t+1)-5. For even positive t this is possible only for t=4. Hence all six remainders are nonempty when t!=4. For t>=6 their congruence class is t-4, whose smallest representative at least t+2 is 2t-3. For t=4 each nonempty remainder is a multiple of 5 at least 6, hence at least 10. Sum the defects. QED.

These bounds exclude additional candidate counts but do not yet match an upper bound on the slack in a hypothetical counterexample. An adequate next lemma must couple the reduced complementary-family support in Corollary 5 to regular-colour wedge counts; a pure numerical saturation argument is insufficient.

## Provenance and review obligations

- Eulerian definitions and the original positivity question are discussed in Y. Wang and A. L. B. Yang, [Total positivity of Narayana matrices](https://arxiv.org/abs/1702.07822). The external [Eulerian working-proof collection](https://github.com/1337isnot1337/solved-conjectures) and the earlier internal spectral note motivate the test; no external all-order proof is presumed.
- Rainbow context: [Erdos problem 811](https://www.erdosproblems.com/811), the earlier complementary-type note linked above, and the problem card [CSP-0081](../problems/CSP-0081.md). The card's primary bibliography is retained; this note treats the balanced six-colour 2K3 case only.
- New deductions here: exact rational pivot test, genuine Eulerian tail falsifier, palette-codegree star reduction, and quantified positive slack. All proofs are written and manually checked; formal replay, independent review, exhaustive priority assessment, and full conjecture resolution are pending. The cited earlier results are not claimed as new.

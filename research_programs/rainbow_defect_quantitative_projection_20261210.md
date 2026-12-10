# Finite rational projection and a forbidden-pattern density gap for balanced rainbow triangles

10 December 2026. Written mathematical continuation of the two companion defect-gap proofs, AI-assisted under human research direction. Independent review, formal verification and priority assessment are pending. This strengthens the necessary obstruction for CSP-0081; it does not settle the unrestricted Erdős–Tuza question.

## 1. Protected result and new contribution

In an exact balanced six-colouring of K_n, n=6t+1 and t positive even, call a labelled four-vertex configuration (x,y,w,z) a defect pattern when all vertices are distinct, xw and yw have the same colour different from xy, and xz and yz have different colours. Let N_bad count ordered occurrences of this pattern. With D_xy and Q_xy defined in [the quadratic incidence note](rainbow_robust_palette_reduction_20261210.md), and m_xy the number of third vertices seeing x,y in distinct colours,

    N_bad = 2 sum_(x<y) D_xy m_xy <= 5 sum_(x<y) Q_xy.

This is the exact bridge used in [the compactness proof](rainbow_defect_gap_20261210.md) and [the finite-profile companion](rainbow_macroscopic_defect_gap_20261210.md). Those two notes establish one and the same macroscopic defect-gap theorem by closely related proofs; they are not two distinct problem resolutions. The latter already gives an explicit finite edit exclusion for the periodic six-class template (Theorem B). The purpose here is to remove the remaining limit argument for the bounded weighted quotient and obtain a stronger density obstruction directly for N_bad.

**Theorem.** Define C=6 times 37!, rho=10^(-12)/C, and t_0=max(100,ceil(1/rho)). Apply the classical edge-coloured induced removal theorem to the fixed finite family of six-coloured complete four-vertex patterns admitting the configuration above, with allowed recolouring fraction rho^2. Let delta_rem>0 be its supplied threshold for copies relative to n^4, decreased to at most one if necessary. Then every counterexample with even t>=t_0 satisfies

    N_bad >= delta_rem n^4,
    sum_(x<y) Q_xy >= (delta_rem/5)n^4.                       (1)

The removal theorem is Yufei Zhao, [Graph Theory and Additive Combinatorics, Chapter 2](https://yufeizhao.com/gtacbook/2.pdf), Theorem 2.8.13, printed p. 83, whose statement has been inspected directly. We do not give a numerical value of delta_rem. The constants above specify the requested accuracy and order threshold in terms of that classical theorem. No effective or useful numerical bound is asserted without the removal parameter.

## 2. Exact rational projection of a bounded template

We first give the elementary quantitative replacement for the weighted limit.

**Lemma.** Let q<=36 and let A be any 0-1 matrix with q columns. Suppose w is a nonnegative q-vector with sum one and |(Aw)_j-1/6|<=eta for all j, where 0<=eta<1/C. Then there is a nonnegative vector z* of sum one such that Az*=(1/6)1 and

    ||w-z*||_1 <= 2C eta.                                    (2)

*Proof.* Consider the compact polytope in q+1 variables (z,s),

    z_i>=0,  sum_i z_i=1,   0<=s<=1,
    -s <= (Az)_j-1/6 <= s  for all j.

It contains (w,eta). Every vertex of a bounded polytope defined by these constraints has q+1 linearly independent active equalities, counting the sum constraint. This holds also for degenerate vertices: if the active normals did not span the ambient space, a nonzero orthogonal direction would permit a sufficiently small move of either sign without violating any constraint, contradicting extremality. Their matrix has entries in {-1,0,1}; the right-hand sides are integral multiples of 1/6. Its determinant is a nonzero integer of absolute value at most (q+1)!<=37! by the determinant expansion. By Cramer's rule every positive vertex coordinate s is at least 1/C.

Express (w,eta) as a convex combination of vertices. The total coefficient lambda of vertices with positive s is at most C eta<1. Renormalize the remaining coefficients (whose vertices have s=0) to obtain the desired z*. The diameter of the probability simplex in the l1 norm is two, so ||w-z*||_1<=2lambda<=2C eta. QED.

This is a fixed-dimensional rational existence estimate, not a claim that arbitrary approximately balanced graphs can be rounded to exact finite graphs. It projects only weights, preserving the colour labels of the quotient; some classes may receive zero weight. No linear program, determinant or numerical experiment was executed.

## 3. Application to the defect pattern

Suppose N_bad<delta_rem n^4. Every copy of a member of the finite forbidden family contains at least one of the ordered configurations being counted. Thus each forbidden member satisfies the coloured removal hypothesis. Recolour fewer than rho^2 n^2 edges to eliminate all of them.

Delete vertices incident to more than rho n edited edges. There are at most 2rho n such vertices, since each edited edge contributes two to the total incidence count. Write N for the remaining order. Every colour degree in the repaired induced graph differs from t by at most 3rho n. In particular its minimum degree in each colour exceeds N/7 (use n=6t+1 and n>=1/rho).

The absence of the defect pattern makes endpoints of the singleton edge of every bicoloured triangle twins: they have equal incidences to every third vertex. By the twin-equivalence argument of the preceding notes, the full twin quotient has constant cross colours and constant internal colour per nonsingleton class; every colour is a disjoint union of quotient cliques. Each clique contains total original vertex weight greater than N/7, hence there are at most six cliques per colour. Two clique partitions of different colours intersect in at most one quotient class per pair of cliques. Therefore there are at most 36 quotient classes.

Let w_i be their sizes divided by N, and define the 0-1 matrix A_(i,c),j by the indicated edge colour between distinct quotient classes i,j, or their fixed internal colour when i=j (assign any colour to a singleton's internal label). Then (Aw)_(i,c) is the corresponding repaired degree divided by N, plus at most 1/N from counting the vertex itself in its internal colour. Since the number of removed vertices is at most 2rho n,

    |(Aw)_(i,c)-1/6|
      <= [3rho n +1+(2rho n+1)/6]/N <= 12rho.

The last inequality uses n>=1/rho and N>n/2. Apply the lemma with eta=12rho<1/C to obtain z* with exact weighted degrees 1/6 and

    ||w-z*||_1 <= 24C rho = 24 times 10^(-12) =: beta.

After dropping zero-weight classes of z*, the quotient still has no bicoloured triple on distinct classes. By the elementary weight argument in Section 3 of the compactness proof (or Section 4 of the finite-profile companion), all positive weights are equal; there are at most 36, so each positive coordinate of z* is at least 1/36. Its corresponding actual class has w_i>1/72 and order greater than n/144.

If the z* template had complementary palettes, choose ordered distinct vertices from the six required class slots, allowing repeated class slots but distinct vertices. Each slot has at least n/200 available choices, because n>=1/rho and at most five previous vertices are excluded. There are at least (n/200)^6 choices. An edited edge can spoil at most 12 n^4 of them (six possible triangle edges and two endpoint orders). All edits together spoil fewer than 12rho^2 n^6 < (n/200)^6. Thus a rainbow 2K3 would remain in the original host, a contradiction.

The classification in the two preceding proofs therefore applies to z*: the positive template is one of the three complementary-free six-class templates, with all six weights 1/6. These are the five-outer-colour 1-factorization, the two-triangle cut template and the periodic cycle template. The finite weighted classification is proved there by clique sizes and their intersections, not by an unexecuted search.

For the six surviving positive classes the original sizes differ from t by at most beta n+(2rho n+1)/6. At most (2rho+beta)n original vertices lie outside their union, because the total w-weight on zero coordinates of z* is at most beta. Absorb those vertices arbitrarily into the six classes, obtaining a full partition. Their sizes still differ from t by less than t/100, since n<=7t, 1<=rho n and beta=24 times 10^(-12). The number of erroneous edges relative to the full template is at most the number of edits plus all edges incident to the absorbed vertices, hence less than

    [rho^2+2rho+beta] n^2 < t^2/10000.

These comparisons are deliberately loose. In the periodic case this is exactly the radius of Theorem B of [the finite-profile companion](rainbow_macroscopic_defect_gap_20261210.md), proved by its Hall matching and exact eight-type degree contradiction. It forces a rainbow 2K3.

In the five-outer-colour and two-triangle cases, every template palette has more than 9t^2 actual triangles: a realizing triple of classes supplies at least (99t/100)^3 triples, losing fewer than (t^2/10000)(6t-1) to erroneous edges; for t>=100 this exceeds 9t^2. Therefore no palette complementary to one of these can occur in a counterexample. In the first case this forbids any rainbow palette containing the missed colour. In the second it forbids every palette with two ABC colours and one XYZ colour. The full-host transversal theorem of Cinna Davis, [Erdős–Tuza's rainbow disjoint-triangles problem](https://itsdavis.com/solved-conjectures/docs/research-results/erdos-tuza-rainbow-triangles/) (page revision c553157, section "Every partition of the palette into three classes occurs on a triangle"), contradicts each restriction: use the missed colour as a singleton in the first case, and the partition {A},{B,C},{X,Y,Z} in the second. The theorem is prior work, also proved by the Gallai-based argument in the earlier robust palette note.

All cases contradict the no-pair hypothesis. This proves N_bad>=delta_rem n^4. The defect identity gives the second part of (1). QED.

## 4. A concrete local obstruction in any remaining counterexample

The stronger pattern-count conclusion implies a useful strengthening not contained merely in an abstract Q lower bound. Let delta=delta_rem and kappa=delta/4. Since N_bad=2 sum D_xy m_xy, the sum is at least (delta/2)n^4. Both D_xy and m_xy are bounded above by n. On pairs for which either D_xy<kappa n or m_xy<kappa n, their product is less than kappa n^2. There are fewer than n^2/2 unordered pairs, so their total contribution is at most (delta/8)n^4. The remaining pairs consequently contribute at least (3delta/8)n^4 and hence number at least (delta/4)n^2, using D_xy m_xy<=n^2.

For each remaining pair xy of colour c, one of the five colours a!=c has r_a(x,y)>=D_xy/5>=delta n/20, and m_xy>=delta n/4. Assign one such colour a to each pair. Pigeonholing over the 30 ordered pairs of distinct colours, there is a fixed c,a for which at least (delta/120)n^2 unordered pairs xy have all three properties:

- their edge has colour c;
- they have at least delta n/20 common neighbours in colour a;
- at least delta n/4 other vertices distinguish their two incident colour rows.

This identifies a necessary positive-density *local* configuration, not just a scalar slack aggregate. Any future proof by near-twinning or low-defect stability must exclude this configuration in a general no-pair colouring, or use a distinct mechanism that covers it. The theorem does not show that the configuration is impossible; balanced examples with rainbow pairs need not lack it.

## 5. Scope, resources and attribution

This contribution is the finite rational projection (2), its composition with the already proved explicit edit exclusion, and the pattern-density/local obstruction. It removes an asymptotic selection of weights but does not remove the graph removal theorem or evaluate its threshold. All operations in this proof are mathematical deductions; no solver, enumeration of colourings, Lean, model or computation was executed. Given an explicit quotient, the projection proof needs only the supplied 0-1 matrix and its bounded dimension; it is not an efficient algorithm to find the required recolouring or quotient. The original source, the classical removal theorem and the prior palette-partition proof retain their authorship. The two companion defect-gap proofs are not counted as separate resolutions. Independent review, priority search and the global macroscopic-defect case remain open.

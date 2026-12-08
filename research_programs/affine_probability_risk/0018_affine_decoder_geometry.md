# A-CLAIM-0018 — Sharp decoder-radius and sampling-risk obstructions for affine probability lifts

Status: working proof; classical Auerbach basis construction explicitly credited. Independent review and complete priority assessment pending.

Let K be a centrally symmetric compact convex body with nonempty interior in R^d, centered at the origin, d >= 1. Its Minkowski functional is the norm ||.||_K, with dual norm ||.||_{K,*}. Consider a finite affine probability lift p_i(x)=a_i+ell_i(x), nonnegative on K, summing to one, and fixed decoder vectors h_i in R^d satisfying sum_i p_i(x)h_i=x for every x in K. Exterior decoder vectors are allowed. A sample J at x has law p(x). There is no assumption of independence between its coordinates.

## Proposition 1 (sharp radius and central gauge risk)

Every such representation satisfies

    max_{i:a_i>0} ||h_i||_K >= d,
    E_{J~p(0)} ||h_J||_K^2 >= d^2.

Both bounds are attained simultaneously with 2d states, and that lift has exact stochastic transitions for every homothety x -> s x + (1-s) z, z in K, 0 <= s <= 1.

Proof. Symmetry and nonnegativity give a_i >= ||ell_i||_{K,*}. Normalization gives sum a_i=1, and unbiasedness on the interior implies the linear identity sum_i h_i tensor ell_i=I_d. Take the trace and apply duality and weighted Cauchy–Schwarz:

    d = sum_i ell_i(h_i)
      <= sum_i a_i ||h_i||_K
      <= (sum_i a_i ||h_i||_K^2)^(1/2)
      <= max_{a_i>0} ||h_i||_K.

States with a_i=0 have ell_i=0 and never contribute.

For attainment, take an Auerbach basis v_1,...,v_d of K with biorthogonal functionals ell_1,...,ell_d. For completeness, choose a tuple in K maximizing absolute determinant, which is positive by full dimension and exists by compactness. Replacing column i by x in K multiplies its determinant by ell_i(x); maximality implies |ell_i(x)|<=1. Since ell_i(v_i)=1, both primal and dual norms are one. Define

    h_{i,+}=d v_i, h_{i,-}=-d v_i,
    p_{i,+}(x)=(1+ell_i(x))/(2d),
    p_{i,-}(x)=(1-ell_i(x))/(2d).

These probabilities sum to one and their decoded mean is sum_i ell_i(x)v_i=x. Every decoder has gauge norm d. At the origin, the risk is exactly d^2. The probability transition for a common homothety is the column-stochastic matrix s I+(1-s)p(z) 1^T, by affinity of p. This proof asserts no general worst-case gauge squared-risk optimum away from the origin.

## Proposition 2 (cube: exact affine Euclidean minimax risk)

For K=[-1,1]^d, use Euclidean squared reconstruction loss ||h_J-x||_2^2. Among all finite affine unbiased probability lifts, allowing exterior decoder points, the infimum of the worst-case expected squared loss over K is exactly d^2. The optimum is attained with 2d states; it holds with an at-most-N budget whenever N>=2d.

Proof. Nonnegativity on the cube gives ||ell_i||_1<=a_i and hence ||ell_i||_2<=a_i. The trace argument with Euclidean Cauchy–Schwarz gives sum_i a_i||h_i||_2^2>=d^2, which is the risk at x=0. For the standard-coordinate Auerbach construction above, h_{i,+}=d e_i and h_{i,-}=-d e_i. Unbiasedness yields E||h_J-x||_2^2=d^2-||x||_2^2. Its maximum is d^2. This does not require the decoder itself to be affine as a function of x; it only requires fixed decoder points and affine probabilities.

## Contrast and research questions

The product-vertex lift for the cube (A-CLAIM-0016) uses 2^d states with probability polynomials of total degree d; it is internal and has Euclidean risk d-||x||_2^2, hence worst case d. Thus the exact affine-probability optimum and that nonlinear construction exhibit an explicit degree/radius/risk tradeoff. This does not prove a global minimax optimum among all nonlinear lifts.

Every affine unbiased lift needs at least d+1 states: the convex hull of its decoder points contains K. With exactly d+1 states the points form a full-dimensional simplex S containing K and the probabilities are its unique barycentric coordinates. Bounding the decoder radius by R is then exactly the nested-simplex condition K subset S subset R K. The resulting geometric containment problem has classical precedents; it is not asserted novel.

The proof connects the signed/exterior positive-realization construction of C with the internal classification in A-CLAIM-0016. Small probability dimension alone does not control sample risk or decoder radius. It uses no neural model or computational learning experiment. The mathematical claims are proved in this note, but not yet formally verified in Lean or independently reviewed.

Relevant literature: classical Auerbach bases; Nevskii and Ukhalov, Estimates for Interpolation Projectors and Related Problems in Computational Geometry (arXiv:2108.00880), relevant to simplex containment and interpolation norms (abstract examined; detailed equivalence and priority not established). C, positive_affine_realizations/main.tex, theorem 1 (original body read). The present trace argument and comparison are submitted for independent review, not claimed as globally novel.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

# A-CLAIM-0027 — Entropic leverage bounds for exterior acquisition

8 December 2026. Working proof. The entropy and relative-entropy inequalities, Gram determinant inequality, and elementary balancing argument are classical; priority of their application to this observation problem is unresolved. No external review or formal certificate is asserted.

## 1. Entropic duality for product constraints

Let H be a nonempty p-uniform hypergraph (p>=1), with n active vertices (every vertex belongs to a hyperedge). Define

    Z(H)=min { sum_v y_v : y_v>0, prod_{v in A} y_v>=1 for every hyperedge A }.

The feasible set contains y_v=1. The minimum exists: on a minimizing sublevel set sum y<=n, each coordinate is <=n and, by an incident edge, >=n^{-(p-1)}.

For a probability distribution pi on the hyperedges, choose an edge according to pi and a uniform vertex of that edge. Let P_pi be the resulting endpoint law, P_pi(v)=sum_{A contains v} pi(A)/p. Use natural logarithms and Shannon entropy H(P)=-sum P(v) log P(v), with 0 log 0=0.

Theorem. Z(H)=exp(max_pi H(P_pi)).

Proof. For any feasible y and any endpoint law P, averaging log of the product constraints gives sum_v P(v)log y_v>=0. Relative entropy of P with respect to the probability vector y/sum y is nonnegative, so
    log(sum y) >= H(P)+sum P(v)log y_v >= H(P).
For the opposite inequality, maximize entropy over the compact convex hull of edge-uniform probability vectors. A maximizer P* is strictly positive on every active vertex: mixing with the endpoint law of the uniform edge distribution, which is positive everywhere, would otherwise increase entropy, as the newly positive coordinates contribute order -t log t while the old positive coordinates change by O(t).
For any edge A, write Q_A for its uniform law. The one-sided derivative of entropy along (1-t)P*+t Q_A at t=0 is nonpositive. This is equivalent to
    -(1/p) sum_{v in A} log P*(v) <= H(P*).
Hence y_v=exp(H(P*)) P*(v) satisfies all product constraints and sums to exp(H(P*)). This proves equality and attains the primal optimum. Strict concavity of entropy makes the maximizing endpoint law unique; the edge distribution realizing it need not be unique. Strict convexity of sum exp(x_v) on the convex set sum_{v in A} x_v>=0 gives uniqueness of the positive product-cover minimizer.

Consequences. Z(H)<=n, with equality iff the uniform vertex law is an endpoint law, equivalently there exist nonnegative edge weights of equal incident sum one (a perfect fractional hypergraph matching in the degree-equality sense). For graphs this includes all nonempty regular graphs and all graphs with perfect matchings. For a graph star with q leaves, the endpoint law has center mass 1/2 and leaf mass total 1/2; its entropy maximizer distributes the latter uniformly. Thus Z=2 sqrt(q). The product-cover invariant is additive under vertex-disjoint union, directly by independence of the constraints. For a disjoint union of stars it equals 2 sum_i sqrt(q_i). This is not the fractional vertex cover number of the graph; the objective and constraints differ.

## 2. Exterior observation bound

Work over R or C with the standard Euclidean or Hermitian inner products. Let L:K^n -> K^k have orthonormal rows (LL*=I_k, 1<=k<=n). Write x_v for column v and p_v=||x_v||^2. The trace identity gives sum p_v=k. Let C_L be the restriction of Lambda^p L to the span of coordinate wedges of H, and sigma(L) its minimum gain on unit vectors (zero if noninjective). Hadamard's Gram determinant inequality gives, for each edge A,
    sigma(L)^2 <= ||wedge_{v in A} x_v||^2 <= prod_{v in A} p_v.
If sigma>0, every active p_v>0, and y_v=p_v/sigma^{2/p} is feasible for Z(H). Thus
    sigma(L) <= (k/Z(H))^{p/2}.
Also sigma<=1 since Lambda^p L is a contraction. This extends the regular-graph leverage bound beyond regularity and beyond p=2. It applies to the explicitly defined linear observation with arbitrary inverse, not to the total retained energy of orthogonal projection or to unrelated observation models.

Equality in the entropic bound requires the unique optimal leverages p_v=(k/Z) y_v, so in particular each must be <=1. On every hyperedge whose product constraint is tight at the optimum, the observed columns must be mutually perpendicular. If all product constraints are tight, every observed coordinate wedge has squared norm sigma^2. The Gram trace and minimum-eigenvalue condition then force the entire observation Gram matrix to be sigma^2 I. Conversely Parseval columns satisfying the optimal leverages, perpendicularity on all edges and pairwise orthogonal wedge outputs attain the bound. No claim that these geometric conditions follow merely from entropy optimality.

## 3. Exact higher-order matching families

Suppose H consists of m disjoint hyperedges of size p, so n=pm. The uniform endpoint law is feasible, hence Z=n. If binom(k,p)<m, there is no injective observation. For p<=k<=pm and m<=binom(k,p), choose a simple p-uniform hypergraph H' on k vertices with exactly m edges and degrees differing by at most one. Existence: minimize the sum of squared degrees among such hypergraphs. If d_u>=d_v+2, there is an edge A containing u but not v such that (A minus {u}) union {v} is not an edge. Otherwise replacement would inject the larger set of edges containing u not v into the smaller set containing v not u. Perform this replacement; the sum of squares decreases by 2(d_u-d_v-1), contradiction. Therefore all degrees differ by at most one. Since pm>=k every degree is positive.

Assign each original disjoint hyperedge to one edge of H'. Map its p vertices bijectively to the coordinate vectors of that assigned edge, scaled individually by 1/sqrt(d_j) at coordinate j. This produces an orthonormal-row matrix L: each coordinate j receives d_j columns of squared norm 1/d_j. Distinct original hyperedges have distinct coordinate wedge outputs and are orthogonal. Their lengths are products of the p reciprocal square roots of the degrees. Hence
    ceil(pm/k)^(-p/2) <= max_L sigma(L) <= (k/(pm))^(p/2).
If pm/k is an integer both bounds coincide and the sharp optimal gain is (k/(pm))^(p/2). At the minimal output dimension for a complete coordinate assignment m=binom(k,p), this is exactly binom(k-1,p-1)^(-p/2). For p=2 this recovers 0026, and for p=1 the feasible injective case forces k=m. For nonintegral average degree no exact optimum is asserted.

The dimension threshold for exact identification is thus precisely binom(k,p)>=m, and the maximum gain is within a factor (ceil(pm/k)/(pm/k))^(p/2) of the stated upper bound. The factor may be large when p varies; no uniform approximation guarantee in p follows.

## 4. Sharp irregular star-forest family

Let p=2 and H consist of h=t k stars each with q>=1 leaves, with integers t>=1 and k>=2tq+1. Then Z=2h sqrt(q). The gain bound is 1/(2t sqrt(q)). Construct a directed graph on Z/kZ with edges j -> j+d, 1<=d<=tq. Since tq<k/2, its unordered pairs are distinct. At every j partition these tq outgoing edges into t disjoint groups of q. Assign one original star to each group, map its center to e_j/sqrt(2t) and its leaves to the corresponding target coordinates scaled by 1/sqrt(2tq). There are t center columns and tq incoming leaf columns at each coordinate, whose squared norms total 1/2+1/2=1. Hence rows are orthonormal. Every edge observation is a distinct coordinate wedge of length 1/(2t sqrt(q)). The bound is attained exactly, including the irregular q>=2 cases.

This family has original ambient dimension t k(q+1). The sparse assignment is explicit; formation, index representation and reading the unknown edge coefficients still cost at least their actual input/output sizes. The gain is not a reduction in the number of free scalar degrees of freedom.

## 5. Reconstruction cost, review and limitations

For an injective linear observation with unrestricted input in its edge space and additive observation error of norm <=eta, minimax norm error is eta/sigma: pseudoinverse attains it and opposite inputs in a least-gain direction are indistinguishable under opposite legal errors. This is an exact deterministic, fixed-observation information bound. It does not imply a complexity bound on finding the optimal observation, forming a dense input, training, or numerical inversion. The displayed sparse constructions can use one scaled output coefficient per edge if that support is given, but exact real root factors and finite-precision arithmetic require separate cost accounting.

For the product-constrained entropy duality, the proof uses the classical Gibbs variational inequality and a finite-dimensional convex maximization. Searches for related entropy graph invariants, fusion frames and exterior compression were preliminary; no claim of novelty of these tools or of global priority. Compare the earlier geometric projection and Rado acquisition notes, and graph-entropy literature with its different feasible polytopes.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

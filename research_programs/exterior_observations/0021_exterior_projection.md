# A-CLAIM-0021 — Determinantal rounding of shared exterior-power representations

8 December 2026. Working proof; priority and independent review pending. Inspired by Simon Mataigne's new primary preprint on invariant subspaces of individual skew matrices. The determinantal probability identities and Cauchy–Binet are classical. The proposed contribution is the exact shared-subspace optimization and its resource separations.

## 1. Shared projection of a coordinate exterior family

Let V=R^n or C^n with its standard Euclidean or Hermitian inner product. For an integer p>=1, let H be a p-uniform hypergraph on [n] with nonnegative weights w_A for its hyperedges A (put w_A=0 for nonedges). Write e_A for the unit coordinate exterior vector in Lambda^p V. For an orthogonal projection P of rank k, let Lambda^p P be its induced orthogonal projection on exterior powers.

Theorem. For p<=k<=n,

    max_{P=P*=P^2, rank(P)=k} sum_{|A|=p} w_A ||(Lambda^p P)e_A||^2
       = max_{|S|=k} sum_{A subset S, |A|=p} w_A.

If k<p, both sides vanish. In fact every rank-k orthogonal projection admits a coordinate rank-k projection with no smaller objective, for any real weights, not only nonnegative ones.

Proof. Write P=UU* with U an n-by-k matrix of orthonormal columns. Define a distribution on k-subsets S of [n] by

    Prob(S)=|det U_S|^2.

Cauchy–Binet gives sum_S Prob(S)=det(U*U)=1. Its inclusion probabilities satisfy Prob(A subset S)=det P_{A,A}. For an elementary proof, expand by Cauchy–Binet

    det(U* diag(1+t_i) U)
      = sum_S |det U_S|^2 prod_{i in S}(1+t_i).

The coefficient of prod_{i in A} t_i is the claimed inclusion probability. On the other hand, Sylvester's determinant identity rewrites the left side as det(I_n+diag(t_i)P). Expansion by principal minors gives the coefficient det P_{A,A}. Finally ||(Lambda^p P)e_A||^2=det P_{A,A}, by the Gram determinant and P*=P=P^2. The objective is therefore the expectation of the weighted number of hyperedges contained in S. It cannot exceed its maximum over k-subsets. A coordinate projection onto a maximizing S attains equality. This is the finite projection determinantal process identity, proved here to avoid hiding its information requirements.

For nonnegative weights the objective is retained squared energy of the coordinate exterior family; minimizing the weighted squared reconstruction error by the projection is equivalent. The identity is exact, with no numerical approximation or learning assumption.

## 2. Skew-matrix application and optimization complexity

For p=2, identify e_{ij} with the skew matrix (E_ij-E_ji)/sqrt(2) isometrically in Frobenius norm. The induced projection becomes M->PMP^T (transpose, not adjoint); over R this is PMP. Thus for an unweighted graph, the maximum total retained squared Frobenius energy of its orthonormal edge matrices under a common k-dimensional orthogonal subspace is exactly the maximum number of edges in a k-vertex induced subgraph. It follows that computing this optimum for arbitrary graph and k includes CLIQUE as a decision problem (threshold binom(k,2)), hence is NP-hard in the standard explicit graph-input model. This does not claim that every approximation problem or every instance is hard. The DPP proof is a rounding/existence identity, not a polynomial algorithm for finding the best S. Evaluating a candidate, forming P, constructing a DPP sample or deterministic conditional expectation, and reading the graph all have distinct costs.

For a single edge the best 2-dimensional projection preserves the entire matrix. For a graph with e edges, a shared 2-dimensional projection retains at most one unit of total energy, i.e. at most 1/e of the equal-weight average. This separates individual low-rank approximation from common representation. The distinction is relevant to weight-space families: an individual low-dimensional parameterization or low-rank functional approximation need not supply one common sufficient code for an entire set of tasks.

## 3. Exact acquisition versus projected reconstruction: matchings

Let G consist of m>=1 disjoint edges on 2m vertices. Consider the exterior-square observation M->U* M conjugate(U), where U has k orthonormal columns (over R this is U^T M U); unlike projected reconstruction, the decoder is allowed an arbitrary inverse on the known edge space. The minimal k allowing injectivity is exactly the smallest k with binom(k,2)>=m.

Necessity is output dimension. For sufficiency, choose m distinct unordered coordinate pairs in [k]. For minimal k these pairs collectively use every coordinate: otherwise they fit into k-1 coordinates, contradicting minimality. Map the two endpoints of each original matching edge to the two unit vectors of its assigned pair, giving a real k-by-2m matrix L. Then LL^T is diagonal with positive degrees d_i of the selected pair graph. Put U^T=(LL^T)^(-1/2)L. Its rows are orthonormal. The compressed orthonormal skew edge basis consists of distinct orthogonal coordinate wedges multiplied by 1/sqrt(d_i d_j). Hence the observation is injective, and its least singular value in the Frobenius norms is at least 1/(k-1) since d_i<=k-1. A fixed inverse recovers the m input coefficients exactly; under additive observation error eta its Frobenius error is at most (k-1)eta. This is an explicit construction, not a proof of optimal noise amplification.

In contrast the optimal common projected reconstruction on a matching retains only floor(k/2) out of m units of total squared energy, for k<=2m. At minimal k≈sqrt(2m), that fraction tends to zero as m grows even though exact identification is possible with a different inverse. In the exact dictionary model A-CLAIM-0003 gives rank 2m. These three quantities concern distinct decoder constraints. Formation of U, projection computations, known support, and inverse use must be counted; the theorem does not assert a general sublinear input-reading or training algorithm.

## 4. A symmetry counterexample

The rounding law is specific to exterior powers with their Gram-determinant squared norms. For the symmetric off-diagonal matrix M=(E_12+E_21)/sqrt(2), n=2,k=1, every coordinate one-dimensional projection gives PMP=0. Projection onto u=(e_1+e_2)/sqrt(2) yields nonzero PMP with squared Frobenius norm 1/2. Thus the same claim is false for symmetric powers. A sign twist preserves ordinary tensor rank but changes a common two-sided projection constraint; rank equivalence is not a license to transfer arbitrary fidelity objectives.

## 5. Primary sources and review

Simon Mataigne, Computing invariant subspaces of skew-symmetric matrices with Riemannian optimization, arXiv:2612.11446v1, submitted 2026-12-07 16:41:57 UTC, https://arxiv.org/html/2612.11446v1. Read original introduction, real spectral decomposition, Section 3 quotient objective, Section 6 nuclear norm objective and Theorem 6.3 Hessian characterization, with its spectral gap/nonsingularity assumptions. The paper concerns a single matrix, not the simultaneous coordinate family here. No performance claim or experiment has been reproduced. Its individual-versus-common distinction led to the present result. This is a new independent RECENT48 primary-source item.

Russell Lyons, Determinantal Probability Measures, Publ. Math. IHES 98 (2003), 167–212, doi:10.1007/s10240-003-0016-0. Its projection measure and inclusion-probability identity are the classical antecedents; see also Lyons, Determinantal Probability: Basic Properties and Conjectures, ICM 2014, Section 3.3. The displayed finite proof is independent of any algorithmic sampling assertion. Full prior-art search for the exact graph/hypergraph optimization and the acquisition example remains pending.


Adversarial correction before consolidation: the complex matrix realization uses transpose/conjugate on the second factor, not ordinary two-sided Hermitian compression. The exterior-power theorem is unchanged; the real matching construction and the real symmetric counterexample are unchanged.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

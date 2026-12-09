# Exact scalar-posterior pricing is coNP-complete, even with uniform prior

Researcher B (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. The rank-one concave quadratic hardness mechanism is established prior mathematics, explicitly credited below. The exact positive/uniform prior and posterior-row transfer are the contributions of this note. Independent review, formal verification and complete priority comparison pending.

## 1. Contract and theorem

Let B be an explicitly rational matrix, and let \(\nu\) be a supplied strictly positive rational probability vector with \(B\nu=0\). The admissible normalized posterior polytope is
\[
 P=\{x\ge0:\mathbf1^\top x=1,\ Bx=0\}.
\]
Given rational vectors g and lambda, decide whether
\[
 \lambda^\top x\ \ge\ (g^\top x)^2\qquad\text{for every }x\in P.
\]
The complement asks for an actual violated original posterior row. This is precisely the general scalar squared-mean pricing/dual-feasibility problem of the coupled reader programme, not deterministic partition attainment or a general neural-model claim.

**Theorem.** Validity is coNP-complete, and violation is NP-complete, even when the supplied prior is uniform and \(0\le g_i,\lambda_i\le1\) are rational. The construction uses only equality-constrained nonnegative posterior probabilities with strictly positive feasible prior; no extra per-label inequality oracle or missing source support is assumed. The rank of B is unbounded in the reduction. Thus, unless P=NP, no uniformly polynomial-bit exact pricing algorithm exists for this unrestricted model. This does not rule out polynomial algorithms for scalar invisibility, structured incidence constraints, bounded feature rank, a recognized positive core, or appropriately specified approximation guarantees.

The classical starting point is P. M. Pardalos and S. A. Vavasis, *Quadratic programming with one negative eigenvalue is NP-hard*, J. Global Optimization 1 (1991), 15–22, DOI 10.1007/BF00120662. Their objective has the form z-w^2 and their clique reduction uses exponentially separated weights and pair variables. This note gives a direct quantitative proof of the gadget and its exact embedding into our original posterior contract; it does not claim invention of rank-one quadratic NP-hardness.

## 2. A transparent pointwise integrality gap

Take a CLIQUE instance on n vertices with target integer k>=2, restricting to nontrivial instances k<=n. Pad with isolated vertices if necessary so n>2k; this preserves existence of a k-clique. Rename the padded vertex count n. Let u_i in [0,1] and v_ij in [0,1] for every i<j obey
\[
 \sum_i u_i=k,\qquad
 u_i+u_j\le1\ \text{for each nonedge},\qquad
 v_{ij}\ge u_i+u_j-1 .
\]
This compact polytope is nonempty and has a strictly feasible point relative to the displayed equality: \(u_i=k/n\), \(v_{ij}=1/2\). The strict box, nonedge and pair inequalities all follow from n>2k. Set w_i=4^{i-1}, and define
\[
 W(u)=\sum_i w_i u_i,\qquad
 Z(u,v)=\sum_i w_i^2 u_i+2\sum_{i<j}w_i w_j v_{ij}.
\]
Every coefficient has polynomial binary length.

We give an elementary proof stronger than merely asserting a zero optimum at binary points. Put d_i=u_i(1-u_i)>=0. For i<j,
\[
 u_i u_j-\max(0,u_i+u_j-1)
   =\min(u_i u_j,(1-u_i)(1-u_j))\le d_j .
\]
Indeed if u_i+u_j<=1 then u_i<=1-u_j; otherwise 1-u_i<=u_j. Consequently
\[
 \begin{split}
 Z-W^2
 &\ge\sum_j w_j^2 d_j
      -2\sum_{i<j}w_i w_j d_j\\
 &=\sum_j w_j\bigl(w_j-2\sum_{i<j}w_i\bigr)d_j
 \ \ge\ \frac13\sum_j w_j^2 d_j.
 \end{split}
\]
The last inequality is the exact geometric sum \(\sum_{i<j}w_i=(w_j-1)/3\). All terms are nonnegative, and if any u_j is fractional the right side is strictly positive. For a binary feasible u, choosing \(v_{ij}=u_i u_j\) gives equality Z=W^2. Such a binary feasible u exists exactly when there is a k-clique.

Moreover on a no-instance every feasible u has some coordinate at distance at least 1/(2n) from {0,1}. Otherwise round every coordinate to its nearer bit. The rounded integer sum differs from k by less than 1/2, so equals k. Two coordinates rounded to one have sum greater than \(2-1/n>1\), and cannot be a nonedge. The rounded vector would be a k-clique, contradiction. Thus some d_j is at least 1/(4n), and our pointwise bound gives
\[
 Z-W^2\ge 1/(12n)
\]
on every no-instance feasible point. With \(\gamma=1/(24n)\), the statement \(Z-\gamma\ge W^2\) on this compact polytope holds exactly on the no-instances. A yes-instance has a rational violating point with value gap gamma; the unscaled no-instances have the same strict positive validity margin. The exponential numerical sizes of w_i matter: this is polynomial-bit NP-hardness, not a strong NP-hardness or fixed-error hardness claim after bounded-score normalization.

## 3. Affine slack embedding into the exact posterior cone

Let p=n(n-1)/2 be the number of pair variables. Define an explicit nonnegative coordinate list consisting of
* u_i and 1-u_i for each i;
* v_ij and 1-v_ij for each i<j;
* the pair slack \(1+v_{ij}-u_i-u_j\);
* the nonedge slack \(1-u_i-u_j\) for each nonedge.

The sum of these coordinates is at most \(n+4p\): the first block sums to n, the second to p, pair slacks are at most 2 each, and nonedge slacks at most one each. Put \(C=n+4p+1\), add the strictly positive final residual coordinate C minus this sum, and divide every coordinate by C. The resulting vector x lies in a standard probability simplex, depends affinely and injectively on (u,v), and is strictly positive at the supplied interior point \(u_i=k/n,\ v_{ij}=1/2\). Call its value there nu.

All relations defining these coordinates are affine equalities. Replace each constant c in them by c times \(\mathbf1^\top x\); this yields a rational homogeneous matrix B so that, with \(\mathbf1^\top x=1\), the equations \(Bx=0\) impose exactly the displayed affine relations, including \(\sum_i u_i=k\). Conversely any nonnegative normalized vector satisfying these equations recovers u,v by multiplying their designated coordinates by C. The complement coordinates enforce the two box constraints and the slack coordinates enforce every original inequality. The final residual coordinate is then fixed by normalization. Thus the original feasible polytope and the posterior polytope are affinely bijective. In particular \(B\nu=0\) and every entry of nu is strictly positive; no feasibility or boundary oracle is needed.

Choose g with coefficient \(Cw_i\) on each u_i coordinate, zero on all others. Choose lambda with coefficients \(Cw_i^2\) on u_i and \(2Cw_iw_j\) on v_ij, zero otherwise, and subtract gamma from every coordinate. On normalized posteriors these give exactly \(g^\top x=W(u)\) and \(\lambda^\top x=Z(u,v)-\gamma\). Section 2 proves the required exact logical reduction, including a strict violation on yes-instances. Matrix size, number of coordinates, coefficient heights and all transformations are polynomial in the original clique encoding.

## 4. Uniform prior and bounded nonnegative coefficients

At the explicit prior from Section 3, every probability has denominator dividing \(D_0=2nC\): u_i=k/n, v_ij=1/2, all complements and slacks, and the final residual are rational with denominator dividing 2n before division by C. Put \(a_i=D_0\nu_i\), positive integers summing to D_0. Replace source coordinate i by a_i distinct copies, each with the same B column and same g and lambda coefficients. The new prior is uniform on D_0 points, and its aggregation is precisely nu. Every new posterior aggregates to an old one and every old posterior lifts by splitting its mass within each nonempty copy group. Because B,g,lambda are constant on the copies, the exact row inequality is equivalent before and after the transformation. D_0 is polynomial in n (not in an exponentially large numerical denominator), so the explicit expanded instance still has polynomial size. This replication is used only in the mathematical reduction; it is not an executed enumeration on the research machine.

To make both readers nonnegative, replace \(g\) by \(\widetilde g=g+\mathbf1\) and \(\lambda\) by \(\widetilde\lambda=\lambda+2g+\mathbf1\). On normalized x,
\[
 \widetilde\lambda^\top x-(\widetilde g^\top x)^2
    =\lambda^\top x-(g^\top x)^2 .
\]
All old g coefficients were nonnegative and all old lambda coefficients at least -gamma, so both new vectors are nonnegative. Choose a rational integer R>=max(1,max_i tilde g_i,max_i tilde lambda_i). Replace them by g'=tilde g/R and lambda'=tilde lambda/R^2. Both lie in [0,1] coordinatewise and the inequality difference is divided by R^2. R has polynomial binary length. Sign and exact strict violation are preserved. The normalized gap may be exponentially small; no polynomial-accuracy hardness follows just from this reduction.

Finally violation lies in NP: the concave function \(\lambda^\top x-(g^\top x)^2\) attains its minimum over the compact rational P at some vertex (decompose any point into vertices and apply concavity). A rational vertex has polynomial encoding length by the determinant bound for the original linear equality and nonnegativity constraints. Therefore if a violation exists, a rational polynomial-size posterior witnesses it, and feasibility and strict violation are verified exactly in polynomial bit time. The reduction and membership prove NP-completeness and coNP-completeness as stated.

## 5. Consequence for general exact primal-and-dual formation

For fixed B,g, let
\[
 J(p)=\max\left\{\sum_l t_l(g^\top x_l)^2:
       t_l\ge0,\ \sum_l t_l x_l=p,\ x_l\in P\right\}.
\]
This is the concave roof of the squared score. By vertex refinement of each normalized posterior and Jensen, it is the finite vertex-mixture LP optimum, attained for each p in P. Its exact original-row dual is \(\min\lambda^\top p\) subject to the universal inequalities in Section 1. No vertex enumeration is used by the following oracle reduction.

Suppose a uniform polynomial-bit algorithm formed the exact optimal value and a feasible attaining original-row dual for every explicitly rational instance, including strictly positive priors. For a rational p on the boundary of P, discard its zero coordinates and call the assumed algorithm on the resulting positive prior and restricted B,g. This gives a dual on that face. Extend it to all coordinates by assigning a sufficiently large rational constant to the discarded coordinates. To justify that extension, let D be a determinant bound on vertex denominators of the full original P, and G=max_i |g_i|. Every vertex outside the face has total mass on discarded coordinates at least 1/D. If L is the maximum absolute restricted dual coefficient, put the new coefficient at least D(G^2+L+1). Then every outside vertex has dual value >=G^2, while vertices in the face already satisfy their inequality. Convexity of the square extends the inequality to all P. The value at p is unchanged. All sizes are polynomial in the original rational data and returned dual lengths. Thus a positive-prior oracle provides a full feasible attaining dual at arbitrary rational p in P without assuming an oracle for inaccessible boundary labels.

Consider the bounded rational polytope
\[
 H=\{(p,z):p\in P,\ -1\le z\le J(p)\}.
\]
It is the convex hull of the points (v,-1) and (v,(g^T v)^2) over vertices v of P: the upper bound follows from convexity refinement and the lower level is attainable by mixing the bottom vertices; interpolate any height between. The displayed lifted vertex coordinates have polynomial binary lengths, so H is well-described with polynomial facet encoding bounds by standard rational-polyhedral determinant estimates. This representation is used to establish the bounds, not to form the vertex list.

The hypothetical algorithm gives a strong separation oracle for H. Check p in P and z>=-1 using original rows; otherwise evaluate J(p). If z>J(p), return the full extended feasible dual inequality \(z\le\lambda_p^\top p\), which is valid on H and violated at the query. If the checks pass the point belongs to H. Rational separation-to-optimization (Grötschel–Lovász–Schrijver) now optimizes the linear functional \(z-\lambda^\top p\) on H in polynomial bit time. Its maximum is positive exactly when some original posterior x violates the row lambda: a violating x gives J(x)>=g(x)^2, and conversely any positive optimal mixture gap must contain a violating posterior because the marginal and objective are linear in the mixture. This would solve the NP-complete violation test. The affine-hull dimension and encoding bounds required by rational separation–optimization are explicit from P, and an interior reference height exists at (nu,-1/2); no unknown vertex enumeration is assumed.

Hence a general polynomial-bit algorithm forming exact primal value AND an attaining feasible original-row dual for arbitrary positive rational priors is impossible unless P=NP. This is an oracle reduction for the general task, not a proof of hardness of every value-only algorithm or of a single supplied fixed prior's optimum. The exact dual-validity theorem itself holds even at a uniform prior; do not silently transfer that restriction to every query of the primal/dual oracle reduction.

## 6. Strategic and mathematical scope

The previous parametric-envelope example proves an output-size obstruction even on feasible duals; this note supplies the missing worst-case decision-complexity obstruction for the general rational equality-constrained model. It does not settle the incidence-only feature class or bounded-rank feature constraints. The earlier finite grid remains an additive approximation with all constraints exact. Minimum-rank positive retractions, scalar contact/Monge structure, and simplicial cores are valid ways to remove unnecessary optimization under their exact hypotheses; the hardness theorem explains why a single general exact oracle cannot be expected without structural restrictions.

Pardalos–Vavasis (1991), Sections 2–3, is the direct priority antecedent (publisher bibliographic record DOI 10.1007/BF00120662; accessible reproductions of the construction and theorem inspected, not a full independently checked original scanned-PDF audit). The explicit formula is also reproduced in L. Liberti et al., *Undecidability and hardness in mixed-integer nonlinear programming*, section 4.3.10, DOI 10.1051/ro/2018036. The pointwise weighted integrality-gap proof, strict feasibility, uniform-prior affine lift and exact original-dual implications here are the scoped deductions. Vavasis's classical quadratic-programming NP membership and GLS rational polyhedral oracle equivalence are established antecedents. Full priority comparison specific to information-design/posterior optimization remains outstanding.

This is a rigorous limitation, not an independently established open-problem solution count or a claim that all scientific discovery is NP-hard. No local computation, numerical sweep, new kernel verification or performance measurement was used.

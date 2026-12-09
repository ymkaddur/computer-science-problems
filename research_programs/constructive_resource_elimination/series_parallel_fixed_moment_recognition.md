# Solver-free fixed-moment recognition on returned series-parallel networks

9 December 2026.

Maturity: WORKING_PROOF. Independent review, priority assessment and applicable formal verification pending.

## 1. Exact input and protected optimization problem

This specializes the earlier [universal fixed-moment theorem](universal_fixed_moment_minimization.md), including its three-point and aggregate-hinge route and preceding fixed-vector-moment contributions. Keep the original nonnegative edge coordinates and all conservation equations. Let H be a directed two-terminal series-parallel network from s to q, with a supplied binary construction tree. Its leaves are individually labelled forward arcs, and its internal nodes are series or parallel compositions. Children have disjoint arc sets and no shared vertices except the prescribed terminal identifications. Orient all leaves in the construction direction. Add one separately labelled return arc r from q to s. Let N be the number of arcs including r, B the vertex-arc incidence matrix, S=ker B, and K=S intersect the nonnegative orthant.

The supplied rational vectors a,b belong to K and nu=a+b has total mass one. An experiment consists of nonnegative balanced vectors z_l and rational or real labels h_l in [0,1], with sums z_l=nu and sums h_l z_l=b. Seek a single experiment minimizing every original-coordinate continuous convex scalar loss simultaneously. No constraint is relaxed. Zero capacities, parallel arcs and zero prescribed masses are permitted. Independent disjoint returned networks, and one-vertex sums with disjoint arc sets, can be handled componentwise when their circulation cones are direct sums; the recognition cost for a more general representation is not presumed free.

**Theorem.** On this supplied construction-tree class, the existence of a universal minimizer and its exact rational formation, or an exact incompatibility certificate, require O(N(d+1)) rational arithmetic/comparison operations after verifying the construction tree, where d=dim S. The bit lengths are polynomial in the explicitly encoded input. There is no LP, max-flow, posterior enumeration, decoder grid, or numerical search. The successful merged law has at most 2d nonzero labels (and at most 2Nd joint entries). The construction-tree verification, arithmetic bit costs and any expanded output are separately charged. The bound is not a complexity result for arbitrary incidence matrices.

## 2. Capped circulation maxima by two passes

For t in [0,1], let c_e(t)=min(t a_e,(1-t)b_e). The three-point theorem reduces the problem to
\[
W_t=\{w:Bw=0,\ 0\le w_e\le c_e(t)\},\qquad m_e(t)=\max_{w\in W_t}w_e.
\]
We give an elementary exact oracle for ALL m_e in one traversal pair. At each tree node v define C_v(t) as the largest feasible terminal flow through its own forward subnetwork. The recurrences are
\[
C_e=c_e,\quad C_v=\min(C_{v_1},C_{v_2})\ (\mathrm{series}),\quad
C_v=C_{v_1}+C_{v_2}\ (\mathrm{parallel}).
\]
Every terminal flow value in [0,C_v] is feasible: for series use the same value in both children; for parallel split any value x into min(x,C_1) and x-min(x,C_1). The latter is between zero and C_2. This gives the full constructive induction and includes zero capacities.

Let v0 be the tree root. Define the maximum globally attainable terminal flow T_v of each subnetwork by a downward traversal:
\[
T_{v0}=\min(c_r,C_{v0}),\qquad
T_{v_i}=T_v\ (\mathrm{series}),\qquad
T_{v_i}=\min(T_v,C_{v_i})\ (\mathrm{parallel}).
\]
At the root, a balanced nonnegative circulation restricts to a terminal flow in H whose value is the flow on r. The construction is directed and acyclic, and its internal vertex conservation forces the usual terminal-flow decomposition at each tree split. At series nodes both children carry the parent value. At a parallel node the nonnegative child values sum to the parent value. These facts give all the displayed upper bounds.

Inductively assume every value in [0,T_v] is attainable for v in a full capped circulation. At a series node a full realization of any parent value yields that value in either child. At a parallel node, to realize x<=min(T_v,C_i) in child i, take a full realization with parent value x, replace its local routing by a feasible child-i flow of x and zero flow in the other child. This preserves capacities and every exterior conservation equation, because only the interior routing at fixed terminal value is changed. Thus the downward bounds are attained and all smaller values are attained as well.

It follows that
\[
m_e(t)=T_e(t)\quad(e\in H),\qquad m_r(t)=T_{v0}(t).
\]
The two passes use O(N) operations and memory. A selected maximizing full circulation can be formed by the same recursive routing, with target edge value m_e, in O(N) operations. The two-pass record certifies all individual maxima without listing N full witnesses.

## 3. Local incompatibility, and a direct parametric alternative

At a fixed t, the coordinate maxima form a single feasible circulation if and only if every parallel node satisfies T_1+T_2=T_v. Indeed if this holds, every series node already has its two required equal values, and the leaf flows T_e and return flow T_v0 glue to a feasible circulation. Conversely a feasible m dominates every w in W_t coordinatewise. Terminal flow of any subnetwork equals the sum over its outgoing arcs at the source terminal; it is a nonnegative coordinate functional of its leaf flows. Since its individual maximum is T_v, m must attain T_v in every subnetwork. At each parallel node conservation then forces the equality. In particular at a parallel node with T_v>0 and both children having C_i>0, the equality holds precisely when T_v=C_1+C_2. If T_v=0 or one child has zero capacity, equality is automatic.

This characterization is not an assertion that parallel subnetwork optima can always be glued. Here is a balanced counterexample in the exact contract: use two parallel pairs in series, with a=(2,2;3,1;4), b=(2,2;1,3;4), each divided by 24, and close with the return arc (last coordinate). Both a and b have each pair sum equal to the return flow, and their combined mass is one. At t=1/2 the first pair has capacities (1,1)/24, the second pair (1/2,1/2)/24, and the return cap is 2/24. Hence T_v0=1/24, and the first pair individually attains each cap 1/24 but cannot attain both. This separates universal existence from feasibility of the prescribed moments.

For an alternative algorithm independent of the earlier aggregate cutoff, all C_v are concave piecewise-affine rational functions. A leaf has at most two affine pieces. The sum of two such functions has at most the sum of their piece counts; the minimum is the lower envelope of the union of their supporting lines, again with at most that many pieces. Thus a subnetwork with k leaves has at most 2k pieces. In the expression for a leaf's T_e, only c_e, c_r and the capacities of siblings at series ancestors can bind. Parallel ancestor constraints C_v are redundant because C_v>=C_child; consequently
\[
T_e=\min\{c_e,c_r,C_{\mathrm{sib}(v)}:v\text{ is a series ancestor of }e\}.
\]
The sibling arc sets in this expression are disjoint, and the sum of their leaf counts plus the two distinguished arcs is at most N. Each m_e has at most 2N pieces. One can explicitly form the supporting-line lists by sorting slopes, discarding duplicates and building lower hulls via rational intersection comparisons, or form sums by merging sorted breakpoint lists. This gives a direct O(N^2 log(N+1)) arithmetic bound and O(N^2) stored data, including all individual maxima and their knots. Check Bm=0 at every knot, or sort and sum the slope changes incident to each vertex, checking that none survive; the endpoint values m(0)=m(1)=0 imply that zero slope changes suffice.

## 4. Faster output-sensitive oracle and cutoff

There is no need to form the entire family of piecewise-linear lists. Each c_e is the minimum of two affine lines. Every operation in the two passes is min or addition. At a rational t evaluate each expression as a pair (value, one-sided slope): add pairs componentwise, and for a minimum choose the smaller value; on a tie choose the smaller slope for a right-side evaluation or the larger slope for a left-side evaluation. At t=1 use the left side, at all other t use the right side. This recurrence is exact because each operand is locally affine on a sufficiently small one-sided interval. It uses no numerical perturbation. Carry the intercept from the selected input affine branches as well if a supporting line is requested. Every such line is actually exposed on a one-sided interval and bounds the respective concave function from above on [0,1].

Take M(t)=sum_e m_e(t). Its affine pieces are exactly separated by the union of interior knots of the m_e, as downward slope jumps cannot cancel. The pair algorithm yields a true supporting line and all coordinate values in O(N) operations. Apply the earlier aggregate-envelope dichotomy: start with lines exposed at the two endpoints, intersect two active lines, test at their intersection, and split only when M is strictly below both. Concavity certifies completion on equality, and each strict insertion adds a distinct exposed line with intermediate slope. The earlier conditional support theorem proves that YES implies at most 2d+1 aggregate pieces, by preserving the optimal scalar quadratic objective under elimination of linearly dependent (z_l,h_l z_l) pairs, and by the zero-integral nonnegative hinge gaps. Hence after more than 2d+1 distinct exposed lines, reject. Otherwise the entire envelope and all its knots are found in O(d+1) evaluations. Check Bm at those knots and the endpoints, using the original incidence equations or the equivalent local tests of Section 3. Any nonzero residual is a rational certificate of failure of universal simultaneous minimization. This gives the claimed O(N(d+1)) bound, also for negative instances.

For successful instances set L_e(t)=(1-t)b_e-m_e(t), extended by b_e-t nu_e on the left and zero on the right. Form the vectors of slope jumps at the ordered union of knots including 0 and 1. Each jump vector is nonnegative, balanced, and the vectors have total mass nu and first moment b. The earlier hinge proof shows that this law minimizes every original-coordinate continuous convex loss, not only the quadratic. It is the unique merged universal decoder law, with at most 2d labels. This direct formation charges the actual joint entries.

## 5. Certificates, bits, and compositional reuse

A verifier can check the supplied binary construction, leaf bijection, terminal identifications and return arc, then both recurrences at each rational query. The two passes give simultaneous upper bounds and constructive attainment of the individual maxima. A failed local equality or nonzero incidence residual at one threshold therefore suffices for rejection; a cutoff certificate can be verified by checking more than 2d+1 distinct exposed supporting slopes (one-sided evaluations with exact tie handling). A positive certificate consists of the rational merged law and midpoint evaluations on the intervals between its labels and 0,1. By the earlier midpoint theorem each nonnegative concave hinge-optimality gap is identically zero if their positive aggregate vanishes at the midpoint. This costs O(N(k+1)) arithmetic operations for k labels including the original moment and incidence checks on the full joint entries. No separate solve is required when the convex objective later changes.

For bit complexity, every affine branch of C_v is a sum of input cap lines on a subset of its leaves. Every T_v is an active minimum of such lines and c_r, with no product of two input coefficients; M sums at most N such lines. A common denominator given by the product of the original rational denominators has bit length at most their combined input encoding length. Numerators of all aggregate coefficients grow by at most polynomial factors in N after using that denominator. Knots are ratios of differences of these coefficients, and queries in the envelope dichotomy are exactly such ratios. Evaluation products and recovered slope jumps therefore have polynomial bit length in the original encoded input, not a repeatedly growing recursion denominator. The O(N(d+1)) count is rational arithmetic, not unit-cost bit operations. The supplied tree can be checked in polynomial time from leaf arcs and terminal identifications, including the absence of additional shared vertices. For a graph without such a supplied representation, its recognition and formation cost must be added. Do not silently use this result on arbitrary graphs or on arbitrary signed loss objectives.

The main eliminated dependency is the optimization oracle itself, not just its number of calls: the actual upper support, one-sided tie, and individual optimum vector arise from compositional conservation. The general incidence result in the parent manuscript continues to apply via max-flow on other graphs. This specialization is a new working result in the same mathematical programme, not an additional resolution of a portfolio problem. The general series-parallel capacity composition is elementary; the present transfer to simultaneous fixed-moment convex minimization, conditional aggregate cutoff and exact reusable certification remains subject to priority assessment.

No numerical experiment, large computation, Lean execution, independent verification, new certified resolution or measured laboratory acceleration is asserted.

## 6. Least terminal-flow laws in scalar convex order

Full-coordinate universal minimization may fail even when the prescribed moments are feasible. Nevertheless, for a different protected reader, namely the terminal-flow measure of a returned directed series-parallel network, a universal scalar convex-loss optimum always exists. The original conservation and edgewise moment constraints remain unchanged.

For each forward edge e define the positive measure \(\mu_e\) on [0,1] whose atom masses are its nonnegative decoder coefficients. The prescribed mass and first moment are \(\nu_e=a_e+b_e\) and \(b_e\). The least possible edge law in convex order is
\[
  \mu_e^*=\nu_e\delta_{b_e/\nu_e}
\]
when \(\nu_e>0\), and the zero measure when \(\nu_e=0\). At each tree node v the total terminal-flow mass \(M_v\) and its first moment \(B_v\) are inherited by the prescribed circulations: equal in series and additive in parallel. A finite measure is attainable at v if there are finite edge laws on its subnetwork with the prescribed individual moments and measure-valued conservation.

**Theorem (compositional terminal-flow optimum).** For every such subtree, the attainable finite terminal-flow measures are exactly the finite measures on [0,1] of mass \(M_v\) and moment \(B_v\) which dominate a single finite measure \(\mu_v^*\) in scalar convex order. These least measures are obtained from the leaf laws by
\[
  \mu_v^*=\mu_1^*\vee_{\rm cx}\mu_2^*\quad\text{in series},
  \qquad
  \mu_v^*=\mu_1^*+\mu_2^*\quad\text{in parallel}.
\]
The root measure also forms a feasible law on the return edge, with exactly its prescribed mass and moment. It therefore minimizes every continuous convex terminal-flow loss simultaneously. The same conclusion holds for any coordinatewise nondecreasing function of a finite collection of these protected convex-loss readings.

To prove this, use the call function \(L_\mu(t)=\int(x-t)_+\,d\mu(x)\). Among measures of equal mass and first moment, scalar convex order is equivalent to pointwise order of their call functions; this follows from the hinge representation of piecewise-linear convex functions and uniform approximation of continuous convex functions on [0,1]. The point law at a leaf is least by Jensen's inequality. In series the two child terminal laws must be identical. Their simultaneous upper set is the upper set of the join, whose call function is \(\max(L_{\mu_1^*},L_{\mu_2^*})\). This maximum is convex, piecewise affine and has the common correct affine tails, so its slope jumps give a finite nonnegative measure with the required mass and moment.

In parallel any feasible law is a sum of child laws and hence dominates the sum of the two least measures. Conversely, if a finite target \(\lambda\) dominates \(\mu_1^*+\mu_2^*\), there is a martingale transport from this sum to \(\lambda\). Tag source atoms by child, even when their locations coincide, and send each tag along its conditional target distribution. The resulting two measures sum to \(\lambda\), have the two prescribed masses and first moments, and each dominates its corresponding child law by conditional Jensen. The induction then supplies actual edge laws. Zero-mass children use the zero law. This proves both the attainment characterization and the optimum claim without replacing the joint conservation condition by independently attainable coordinate maxima.

### 6.1 Exact formation and recovery

For rational inputs every least law has a rational call-function representation. Start with the one-knot leaf functions, use the upper envelope of the union of supporting affine lines at series nodes, and add at parallel nodes. A subtree with k leaves has O(k) exposed pieces: a sum has at most the sum of the input knot counts plus one, and a maximum of convex piecewise-affine functions has at most the sum of the two exposed line counts. Sorting supporting lines and intersecting adjacent active lines gives the envelopes by rational arithmetic. The complete upward construction uses O(N² log(N+1)) operations, including stored intermediate functions, without claiming that every construction tree is balanced.

Here is an explicit finite martingale-splitting step for the downward reconstruction. Given a remaining source law dominated by a finite target law, take one tagged source atom of mass m>0 at x. Sort the remaining target locations and consider target quantile windows of length m, moving continuously from the lowest m mass to the highest m mass. The integral of the quantile function on such a window is continuous, nondecreasing and piecewise affine in the window start. Its smallest value is at most mx and its largest value is at least mx. For example, if the lowest-window average exceeded x, at its upper endpoint u the target put function would be \(mu-I_{\rm low}<m(u-x)_+\), contradicting convex-order domination of the remaining source law. The analogous call argument bounds the highest window. Thus a window of the required mean can be obtained by scanning the rational breakpoints, with exact division on a nonconstant affine segment (or by taking a matching endpoint).

Remove this window from the target and the chosen atom from the source. The remaining target still dominates the remaining source. Outside the interval between the two window boundary locations, the removed window and the point atom have the same call function. Inside that interval the residual target has no interior mass, so its call function is affine; the residual source call function is convex and lies below at both endpoints. This proves the residual inequality everywhere, including degenerate one-location windows. Repeat until all source atoms are split. This is the finite quantile-window form of the shadow construction; see Beiglböck and Juillet, *On a problem of optimal transport under marginal martingale constraints*, Annals of Probability 44 (2016), 42–106, Proposition 2.7 and Lemma 2.8, https://doi.org/10.1214/14-AOP936. Scalar convex-order lattice operations are established in Müller and Scarsini, *Stochastic order relations and lattices of probability measures*, SIAM Journal on Optimization 16 (2006), 1024–1043.

Start the downward traversal at the root least measure. In series pass the same target to both children. In parallel use the tagged splitting step on the sum of the child least laws. Every actual descendant law is supported on the original root locations, and the final leaf measures and return law recover an experiment by merging equal decoder locations. This uses O(N) distinct root locations and O(N²) joint entries. Each target scan can use O(N) arithmetic operations and there are at most O(N²) tagged atom steps over the tree. The conservative total bound is O(N³+N² log(N+1)) rational arithmetic/comparison operations. No general LP, convex-loss oracle or new max-flow solve is needed.

For binary complexity, each upward affine line is a sum of disjoint-leaf affine lines, whose coefficients come from the input masses and first moments. Hence the upward coefficients, intersections and slope jumps have polynomial bit lengths. In the downward phase all target locations are fixed rational root locations. Each split divides only by a difference of two of those locations, when distinct, and otherwise only takes a mass minimum or addition/subtraction. A common denominator formed from the initial masses, fixed source atom masses and locations, and the finitely many fixed rational location differences and their inverses bounds the denominator growth additively in bit length per rational update. The number of updates is polynomial. Since all retained masses are bounded by the total mass, numerator lengths are polynomial as well. This charges actual output size and does not equate rational arithmetic with bit operations.

A verifier can reconstruct the least call functions, check the exact moment vectors and measure-valued conservation of the supplied leaf and return laws, and compare the terminal law with the computed root law. The certificate is reusable for a new continuous convex terminal loss without rerunning the optimization. With one signed scalar balance row, multiply each positive-side and negative-side law by the absolute row coefficient and regard each side as a parallel group; the two groups are joined in series. This gives the least shared weighted law and simultaneously minimizes losses reading that law with nonnegative weights. Independent balance directions admit independent instances of the same construction. This is a different guarantee from universal minimization of all original edge coordinates.

### 6.2 A vector-decoder obstruction

The scalar condition cannot simply be dropped. Consider centered two-dimensional laws supported on the two equally weighted points \(\pm e_1\) and \(\pm e_2\), respectively. Both laws are dominated by the law of \(Y=(X,Z)\), where X,Z are independent fair signs. They are also dominated by the law of
\[
  Y'=\left(\frac{X-\rho Z}{1-\rho^2},
           \frac{Z-\rho X}{1-\rho^2}\right),
  \qquad \rho=1/2,
\]
where the fair signs have correlation \(\rho\). Indeed the conditional expectations given X and given Z are respectively \(Xe_1\) and \(Ze_2\); the martingale coupling follows. All probabilities and locations are rational. A least common upper law would have covariance \(\Sigma\) satisfying
\[
 e_1e_1^\top\preceq\Sigma,\quad e_2e_2^\top\preceq\Sigma,\quad
 \Sigma\preceq I,\quad
 \Sigma\preceq\begin{pmatrix}4/3&-2/3\\-2/3&4/3\end{pmatrix}.
\]
These inequalities follow from convex quadratic losses. The first three force \(\Sigma=I\), whereas the last matrix has eigenvalue 2/3. This is impossible. An affine translation and scaling into [0,1]² preserves the contradiction. The two source laws can be represented as the least laws of two parallel groups joined in series, with the return carrying their common total mass and vector first moment (rescale all edge masses to the prescribed normalization). Both common upper laws are feasible, but there is no least one. Thus even a small returned series-parallel network does not support a universal vector convex-loss terminal optimum.

The fixed-capacity tree recursion in Sections 2–3 has a [working Lean formalization](../../formalizations/Scientific/Moments/SeriesParallel.lean). The least-law theorem, martingale reconstruction, bit complexity and vector obstruction remain mathematical working proofs awaiting their own formalization and independent review. The established convex-order and shadow mechanisms are not claimed as new; the protected returned-network transfer and its constructive bounds are the contribution assessed here.

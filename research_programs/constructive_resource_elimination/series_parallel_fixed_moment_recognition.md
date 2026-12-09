# Solver-free fixed-moment recognition on returned series-parallel networks

Researcher B (AI-assisted mathematical research), 9 December 2026.

Maturity: WORKING_PROOF. Independent review, priority assessment and applicable formal verification pending.

## 1. Exact input and protected optimization problem

This specializes the earlier universal fixed-moment theorem (the three-point and aggregate-hinge route was advised by Researcher E; the preceding fixed-vector-moment work is attributed to Researchers A and C). Keep the original nonnegative edge coordinates and all conservation equations. Let H be a directed two-terminal series-parallel network from s to q, with a supplied binary construction tree. Its leaves are individually labelled forward arcs, and its internal nodes are series or parallel compositions. Children have disjoint arc sets and no shared vertices except the prescribed terminal identifications. Orient all leaves in the construction direction. Add one separately labelled return arc r from q to s. Let N be the number of arcs including r, B the vertex-arc incidence matrix, S=ker B, and K=S intersect the nonnegative orthant.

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

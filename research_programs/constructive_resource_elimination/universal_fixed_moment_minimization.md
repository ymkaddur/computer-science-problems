# Exact simultaneous convex-loss minimization at prescribed vector moments

9 December 2026.
Maturity: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

The question extends the earlier fixed-vector-moment coefficient experiment and scalar convex-reader envelope method. The three-point/aggregate-hinge route builds on a prior advisory contribution, credited in [the provenance record](../../PROVENANCE.md). Here we prove the exact equivalence, a sharper conditional label cutoff, direct lifting from slope jumps (no final joint LP), a midpoint-only verification theorem, and a flow-only oracle on incidence cones. The problem is minimization with the ORIGINAL first moment prescribed, not the earlier maximization of a posterior score.

## 1. Protected contract and main theorem

Let \(K=S\cap\mathbb R^N_+\) where \(S=\ker B\) is explicitly rational, and let \(\nu,\omega\) be rational with \(\omega,\nu-\omega\in K\) and \(\mathbf1^\top\nu=1\). Every admissible finite experiment consists of labels \((z_l,h_l)\) with \(z_l\in K,\ h_l\in[0,1]\), satisfying exactly
\[
 \sum_l z_l=\nu,\qquad \sum_l h_lz_l=\omega .
\]
Zero labels are omitted. The coordinate loss for a continuous convex scalar function \(f:[0,1]\to\mathbb R\) is \(\sum_l (z_l)_j f(h_l)\). A universal minimizer minimizes every such loss in every original coordinate simultaneously, over all admissible finite experiments. Equivalently it minimizes all nonnegative linear combinations of those losses, including parameter-dependent nonnegative weights. It need not minimize a nonconvex or signed-weight objective. The feasibility of the original moments is never weakened.

Remove any zero coordinate of \(\nu\), since all admissible labels vanish there. In the retained coordinate space \(\nu>0\), so \(K\) spans \(S\); set \(d=\dim S\). The removed coordinates are restored as zeros. If a general pointed rational polyhedral cone is given by linear equalities and inequalities, it can first be embedded injectively by its complete normalized defining-row list as in the earlier positive-cone manuscript. The same theorem then concerns ALL those nonnegative defining-row losses. Preserving only a strict subset of the original readers does not justify the criterion in that embedding.

**Theorem 1.** Universal minimizer existence is decidable in deterministic polynomial bit time. If it exists, the algorithm constructs a rational experiment with at most \(2d\) nonzero labels, using \(O(d+1)\) calls to an exact LP oracle with \(O(N^2)\) primal variables (and the explicit equality rows). Otherwise it gives a finite exact obstruction: excessive exposed pieces of one concave envelope, or failure of an original linear balance equation at a rational threshold. No posterior extreme-ray enumeration, decoder grid, exponential parametric envelope, nonlinear conic optimization or final lift LP is required. The number of LP calls is not a bound on their individual arithmetic cost.

The formed experiment is unique at the level of its vector-valued decoder law after merging labels with the same decoder. It may have many equivalent split-label descriptions. For a supplied feasible experiment, at most one aggregate LP query per nonempty interval between distinct decoder levels and the endpoints suffices to certify universal optimality; no envelope formation is necessary.

## 2. Three-point compression and exact hinge minima

Write \(a=\nu-\omega,\ b=\omega\), and for \(0\le t\le1\) set
\[
 W_t=\{w\in K:t a-w\in K,\ (1-t)b-w\in K\},\qquad
 m_j(t)=\max_{w\in W_t}w_j .
\]
Each W_t is compact and nonempty. The constraints are precisely
\(Bw=0,\ 0\le w\le t a,\ w\le(1-t)b\).
In particular W_0=W_1={0}.

For each coordinate let \(L_j(t)\) be the smallest possible expected hinge loss \(\sum_l(z_l)_j(h_l-t)_+\). At any interior t, split a label with h<=t between 0 and t using affine barycentric weights, and one with h>=t between t and 1. This preserves its joint vector, first moment and hinge loss exactly, because the hinge is affine on each side. Merge the resulting labels to z_0,z_t,z_1 in K. The moment equations imply
\[
 w=t(1-t)z_t,\quad
 z_0=a-w/t,\quad z_1=b-w/(1-t),\quad z_t=w/[t(1-t)] .
\]
They establish a bijection between W_t and feasible three-point vector laws on {0,t,1}. Their hinge vector is \((1-t)b-w\). Thus
\[
 L_j(t)=(1-t)b_j-m_j(t).
\]
The same formula holds at the endpoints by the actual fixed moments. Each coordinate minimum is attained, even if those individual minima are mutually incompatible.

For each j, m_j is concave: interpolate two optimal feasible w's at their respective t values; the interpolated w is feasible at the interpolated t, giving the concavity inequality. More explicitly the dual of its LP is
\[
 \min\ t a^\top u+(1-t)b^\top v,\quad
 u,v\ge0,\quad u+v+B^\top y\ge e_j ,
\]
where y is unrestricted. The dual feasible region is independent of t, is nonempty, and has attained finite optimum for every t in [0,1]. Split y into nonnegative positive/negative variables and add nonnegative slacks. This produces a pointed standard-form polyhedron. Each objective has an optimal vertex. Hence m_j is the minimum of finitely many rational affine lines with coefficients of polynomial bit length in the original encoded LP data (Cramer's rule, after clearing denominators). This is an existence/size-of-coefficients argument, not enumeration of vertices.

L_j is convex piecewise affine. Extend it to the whole real line by L_j(t)=b_j-t nu_j for t<=0, and L_j(t)=0 for t>=1. These tails agree at the endpoints. Since \(m_j(t)\le t a_j\) and \(m_j(t)\le(1-t)b_j\), the interior L_j lies above both extended tail lines. By convexity on [0,1], the extension is convex: every secant leaving 0 to the right has slope at least -nu_j, and every secant ending at 1 from the left has slope at most 0. This also handles b_j=0 or a_j=0. The left slope is -nu_j and the right slope is zero. Its nonnegative slope jumps therefore define a unique finite scalar measure of total mass nu_j; its first moment is b_j by the left tail. This stop-loss representation is elementary integration of the piecewise-constant derivative; no continuous optimizer is assumed.

## 3. Exact joint compatibility without a lift LP

The following criterion is both necessary and sufficient:
\[
 \boxed{\quad Bm(t)=0\quad\text{for all }0\le t\le1.\quad}
\]
Necessity: a universal minimizer's hinge vector at any t equals L(t), since each coordinate hinge minimum is attained separately. By the three-point reduction w=(1-t)b-L(t) belongs to K, so it equals the coordinatewise maximum vector m(t) and has zero B-image.

Sufficiency: each m_j already obeys the coordinate lower and upper caps. If Bm=0, m(t) belongs to W_t and L(t) belongs to S for all t (also on its two tails). Let t_1<...<t_q be all distinct knots of the vector L on [0,1], including endpoint slope jumps if nonzero. Put
\[
 z_i=L'_+(t_i)-L'_-(t_i).
\]
Each coordinate of z_i is nonnegative and z_i belongs to S, because both slopes are limits of difference quotients in S. Therefore z_i belongs to K. Telescoping the slopes gives sum z_i=nu, and the stop-loss identity \(L(t)=\sum_i z_i(t_i-t)_+\) gives sum t_i z_i=b. This is the exact original vector-moment lift; no new feasibility LP is needed. It has coordinate hinge loss L_j at every t.

For any other finite experiment and any convex continuous f, restrict f to the finite union of its decoder support and that of the constructed experiment; interpolate by a convex piecewise affine function agreeing on those points. Its affine part contributes the same value to both experiments because the two original moments are identical. Its nonnegative linear combination of hinges is minimized by our law. This proves universality without any differentiability or finite slope assumption at 0 and 1. Conversely all hinge losses themselves are convex continuous. The vector hinge curve fixes every jump and hence the vector-valued decoder law uniquely. This proves the claimed uniqueness at the merged-label level.

At a failed threshold Bm(t)≠0, each independent coordinate optimum has an exact feasible maximizer and dual upper bound. Their combined target cannot belong to W_t. This certifies incompatibility of the actual coordinate objectives, not infeasibility of the original moments.

## 4. Conditional 2d-label bound

Suppose a universal minimizer exists. Since every coordinate's quadratic loss is then minimal, it minimizes their sum
\[
 Q(E)=\sum_l h_l^2\mathbf1^\top z_l .
\]
Among its finite labels, regard the vectors \((z_l,h_l z_l)\) in \(S\times S\). If more than 2d nonzero labels remain, choose a nontrivial linear dependence with coefficients c_l. The mass equation implies both signs occur among the c_l, since every z_l has positive total mass. Replace each label by the scaled label \((1+s c_l)z_l\) at its unchanged decoder h_l. Both signs of sufficiently small s are feasible and preserve the original two vector moments. Optimality of Q implies \(\sum_l c_l h_l^2\mathbf1^\top z_l=0\), since otherwise one small sign would improve it. Continue to a boundary of the nonnegative scaling interval where at least one label disappears. This preserves Q exactly. Repeat until at most 2d labels remain.

The resulting experiment is still universal, not merely sum-square optimal. For any admissible E, each hinge curve H^E_j(t) lies above L_j(t). Moreover
\[
 \int_0^1 H^E_j(t)\,dt=\tfrac12\sum_l (z_l)_j h_l^2 .
\]
The original universal law attains L_j. Equality of the total quadratic objective implies that the sum of the integrals of the continuous nonnegative gaps H^E_j-L_j is zero. Each gap therefore vanishes identically. Section 3 gives universality. This conditional argument does not require solving the general continuous quadratic minimization problem or enumerating its extreme measures. It sharpens the previously suggested 3d bound from preserving the entire second-moment vector: optimality of one scalar second-moment sum is enough.

Consequently, if YES, the entire union of nonzero hinge-law knots, including endpoints, has cardinality at most 2d. In particular the aggregate envelope on the closed interval has at most 2d+1 genuinely exposed affine pieces.

## 5. One aggregate envelope with an exact polynomial cutoff

Fix strictly positive rational weights c_j (for example all ones). Define
\[
 M(t)=\sum_j c_j m_j(t).
\]
This is a concave piecewise-affine function. Every interior knot of any m_j is a downward slope jump; no such jump can cancel in the strictly positive aggregate. Thus the interior knots of M are exactly the union of the interior knots of the individual functions. Affineness of M on an interval implies affineness of each m_j there. Endpoint slopes/jumps are recovered later from the actual m_j values and the specified tails.

One ordinary rational LP for M uses independent copies w^(j) of W_t and objective \(\sum_j c_j w^{(j)}_j\). It has N² nonnegative variables, the block equality rows and the explicit bounds. Its optimum gives every m_j, because the copies are independent and the weights are strictly positive. Its dual is likewise the direct product of the preceding dual blocks with the indicated weighted objectives. Alternatively absorb the weights into the right-hand objective vectors. Standard form gives a finite set of vertex affine lines with polynomial rational heights and M is their lower envelope.

Here is an exact supporting-line oracle. At a rational t, minimize the primary dual objective, and among its optima choose the smallest slope coefficient if t<1; at t=1 choose the largest slope. The secondary objective is bounded: if a recession direction of the primary optimal face improved this slope objective, its primary value at t would be zero, and it would force unbounded negative dual objective at a sufficiently close point in the indicated direction inside [0,1], contrary to the compact primal. A lexicographic optimum can be chosen at a vertex of the fixed standard-form dual polyhedron (the two minimizing faces are faces of it); thus its line coefficients have the original polynomial bit bounds. The chosen line is actually exposed on an interval on the indicated side: finitely many nonoptimal vertex lines have a strict gap at t, and among tied lines the selected slope is best for that side. The primary primal solution gives all m_j(t); a secondary optimum need not be separately formed if only values are requested. Exact LP solution and dual certificates, including the secondary optimality certificate, are charged.

Start with these endpoint lines at 0 and 1. On a subinterval [u,v] with known active exposed lines l and r at its endpoints, if the lines coincide, concavity and the supporting upper line show equality throughout. Otherwise the lines have different slopes, and their rational intersection s lies in [u,v]. Query M(s). If it equals l(s)=r(s), concavity on the two subintervals and the upper bounds show \(M=\min(l,r)\) throughout. If it is strictly below their intersection, s is interior and the new right-exposed line has slope strictly between the two: compare its value with l at u and s, and with r at s and v. Recurse on [u,s] and [s,v] using this line. Distinct pending open slope intervals are disjoint, so every strict insertion is a distinct genuinely exposed line. This is the classical dichotomic supported-point method with the new conditional cutoff. Terminate and reject immediately if more than 2d+1 genuinely exposed lines have appeared; Section 4 excludes any YES instance. Otherwise the finite recursion completes or reaches that cutoff with O(d+1) total primary and secondary LP calls.

Each query intersection is a ratio of differences of coefficients of two original-dual vertex lines; hence its bit length is polynomial in the fixed original input, not a repeatedly growing recursion denominator. Exact LP formation and arithmetic on this data are polynomial bit time. The number and size of stored lines are polynomial. The cutoff certificate can be checked using the line coefficients, primary optimality and the appropriate directional extremal-slope LP certificates. No unrestricted small-envelope assumption is made.

If enumeration completes, evaluate all coordinate m_j at the rational interior knots of M and its endpoints, using the aggregate LP with independent copies. On intervening intervals all coordinates are affine. Check Bm at those knots/endpoints only. If any fails, return the incompatibility certificate of Section 3. Otherwise form the rational slope jumps of L from consecutive rational knot values and its prescribed tails. They directly give the universal experiment. By Section 4 their number of nonzero jumps is at most 2d (the actual rational output may be smaller). This proves Theorem 1. Output all joint vectors with their original coordinates, not only their decoder values; their polynomial bit sizes follow from the LP and rational slope calculations.

## 6. Midpoint-only verification and a uniform approximate certificate

Given any feasible experiment E, form the vector curve
\[
 w^E(t)=(1-t)b-H^E(t),\qquad
 H^E_j(t)=\sum_l(z_l)_j(h_l-t)_+ .
\]
By Section 2 w^E(t) belongs to W_t. Partition [0,1] at its distinct decoder values and the endpoints. On each nonempty interval [u,v], w^E is affine and the gaps \(g_j(t)=m_j(t)-w_j^E(t)\) are nonnegative concave functions. Thus \(g(t)=\sum_j c_jg_j(t)\) is also nonnegative and concave there.

For any t in [u,v], the midpoint s=(u+v)/2 is a convex combination of t and the opposite endpoint, with coefficient on t at least 1/2. Concavity and nonnegativity imply \(g(t)\le2g(s)\). In particular zero aggregate gap at the SINGLE midpoint forces all coordinate gaps to vanish throughout the entire interval, including endpoints. Therefore one aggregate LP upper certificate at each interval midpoint, matching the actual aggregate w^E there, proves universal optimality. Neither the knots of the unknown envelope nor separate queries at the decoder knots are needed.

More generally if all these LP upper certificates give g(s)<=delta, the full aggregate gap is <=2delta uniformly on [0,1]. For any finite family of piecewise-linear convex functions f_j with total nonnegative slope increments Lambda_j, the regret of E relative to any competing feasible experiment in the sum of those coordinate losses is at most \(2\delta\sum_j\Lambda_j/c_j\). The reason is that each hinge difference is bounded by the coordinate gap, and affine parts cancel. The same bound holds for continuous convex functions with finite endpoint one-sided slopes by interpolation on the combined finite supports. A reader with unbounded slope variation must be handled separately. There is no assumed uniform bound for arbitrarily rescaled objectives.

For k distinct decoder values, the number of midpoint checks is at most k+1, and smaller when endpoints are among the decoders. Read and check every original joint label, its two moments and balance first; merge same decoders and sort. A candidate's primal feasibility and these LP upper certificates suffice for the verifier. Formation of the candidate and of the dual certificates is charged separately. This is a genuine reuse improvement: an unbounded family of subsequent convex losses shares one exact check, without optimizing each payoff. It does not claim that finding a universal or approximately universal candidate is always cheap.

## 7. A flow-only realization on incidence cones

Let B be the actual vertex-arc incidence matrix of an explicitly given directed multigraph (parallel arcs labelled separately, loops allowed). The nonnegative K vectors are circulations. Let
\[
 C_e(t)=\min(t a_e,(1-t)b_e).
\]
For an arc e:u->v with u!=v, its individual optimum m_e(t) equals
\[
 \min\{C_e(t),\ \operatorname{maxflow}_{v\to u}(G-e; C(t))\}.
\]
Indeed a feasible circulation with value x_e removes e to leave a v-to-u flow of value x_e, possibly together with zero-net circulations. Conversely take a return flow of that value and add e; every capacity is respected. If the maxflow exceeds the cap on e, scale its flow down to that cap (the zero case is immediate). A loop is independent of balance and has m_e=C_e. These are standard exact rational maxflow/mincut problems, with zero caps or disconnected return graph allowed. No simple-cycle enumeration is needed. The witness for each value is a feasible flow (or scaled flow) and a cut certificate, or the cap on e itself.

For the aggregate envelope algorithm one also needs a directional active affine line. This can be obtained from min-cut values with a charged small rational perturbation, rather than a parametric cut enumeration. At a rational t choose the active affine branch of every C_e on the immediate right (left at 1). Let c_e=C_e(t) and s_e its corresponding slope, and choose a rational common denominator D of all c_e (the product suffices). Let R=1+sum_e |s_e|. Every cut/cap value at t is a sum of c_e, so distinct values differ by at least 1/D; their slopes have absolute value <R. Choose a positive rational step h smaller than 1/(4DR) and within the current capacity interval and the domain, in the selected direction. There is a nonempty one-sided interval, and its rational endpoint is obtained from the finite original cap crossings \(t a_e=(1-t)b_e\). If both sides are identically zero, use slope zero. Form capacities at t+h (or t-h). They are nonnegative. For each edge, compute maxflow/mincut there and compare its returned cut value with the edge cap. Because any strictly larger cut/cap value at t cannot overtake the smaller one under this perturbation, an attaining cut or cap at the perturbed point is optimal at t and minimizes the right slope (maximizes left slope). Its actual active branch sum supplies the required affine supporting line at t for m_e. Any finite-domain capacity tie with zero value obeys the one-sided nonnegativity; no negative numerical capacities are used. Equal cuts with the same selected slope need no extra tie-breaking. All rational bit heights, including h, are polynomial in the input and the query t. The cut's unperturbed value gives m_e(t).

Sum these directional supporting lines with positive weights. They supply exactly the aggregate oracle of Section 5 with O(|E|) ordinary maxflow computations per query and polynomial-bit auxiliary arithmetic, and with no LP optimization calls. Knot checks and midpoint verification use the same flow certificates. Therefore the exact universal convex decoder-loss criterion and formation on an arbitrary incidence graph cost O((d+1)|E|) such maxflow calls, not exponential cycle or cut enumeration. This is NOT a general algorithm for optimizing one nonuniversal nonlinear decoder loss, and does not contradict the earlier bounded-width incidence PRICING theorem or the general quadratic posterior-pricing hardness: the objective and certificate contract here are prescribed vector moments and joint universal convex-loss minimization.

## 8. Structural necessity for all first-moment slices

If K is simplicial, the earlier coordinate-ray Jensen construction gives a universal minimizer for every admissible pair (nu,omega), with at most d labels. Conversely suppose every rational slice with strictly positive rational nu in K has a universal minimizer. Then K must be simplicial. This invokes classical finite-dimensional lattice geometry but supplies the precise bridge from the fixed-moment contract.

For positive x,y in K define the positive-common-lower-bound set \(V(x,y)=\{w\in K:x-w\in K,\ y-w\in K\}\). For rational x,y with x+y strictly positive, normalize their sum to a probability vector and take the first moment proportional to y. Applying the criterion at t=1/2 and scaling back shows V(x,y) has a greatest element in the cone order: m in W is componentwise greatest, and in S the componentwise order equals the cone order. This extends to every real x,y in K. Fix a positive interior rational e; choose rational x_n,y_n in K converging to x,y with x_n-x,y_n-y in K and x_n+y_n interior. Such approximants exist by adding a small positive multiple of e and approximating in the rational subspace closely enough to retain positive coordinates. Their greatest lower bounds are bounded by x_n,y_n componentwise, and any convergent subsequence has limit w in V(x,y) by closedness. Every element of V(x,y) lies below every approximating greatest lower bound, so it lies below w. Thus positive meets exist for all positive pairs, including boundary pairs and zero.

For positive x,y and any c in K, the meet of x+c,y+c is at least c. Subtracting c gives a positive common lower bound of x,y; adding c to the meet of x,y gives the reverse inequality. Hence these positive meets commute with translation by positive c. Now any arbitrary common lower bound z in S can be made positive by adding a sufficiently large c=R e. Since z+c is a positive common lower bound of x+c,y+c, translation implies z is below the positive meet of x,y. So this is the greatest lower bound in the full order, not merely among positive elements. Shift any arbitrary pair into K to construct its full meet, and use negation to construct joins. S is a vector lattice.

For completeness the finite-dimensional simplicial consequence is elementary. In a lattice ordered vector space, if 0<=u<=v+w with v,w>=0, write \(u_1=u\wedge v,\ u_2=u-u_1=(u-v)\vee0\). Then 0<=u_1<=v, 0<=u_2<=w and u_1+u_2=u. Iterate to split any positive element dominated by a sum of positive elements. Two distinct extreme rays of K cannot dominate a common nonzero vector, by extremality. If the finite list of distinct extreme rays of the pointed polyhedral cone were linearly dependent, separate the signs in a nontrivial dependence (both signs must occur since the cone is pointed) to obtain equality of two nonempty sums with positive coefficients on disjoint lists of rays. A single term on one side is dominated by the sum on the other. The lattice decomposition just proved splits it into positive terms each dominated by one ray on the other side. By extremality each nonzero summand must also belong to the initial ray, impossible. Therefore the rays are independent. Since they span S, there are exactly d; K is simplicial. This proves the all-slices equivalence, including rational-only hypotheses, without claiming every particular nonsimplicial slice fails.

## 9. Applications, verification boundary and antecedents

For a fixed polynomial common-factor coefficient experiment as in the scalar and coupled moment programme, the formed law preserves the given normalization vector, prescribed first-moment vector and all linear coefficient constraints. If the criterion succeeds, the same vector-valued decoder law minimizes every convex loss for all nonnegative parameter-dependent coefficient weights. Hence uniform squared risk about a prescribed parameter-dependent target can be evaluated on the one law, rather than optimized separately for each parameter. Exact univariate sign/root certification of that risk may be possible under the actual polynomial data and positive denominators; its costs and parameter domain are separate. If the criterion fails, it proves absence of this universal law only. A single minimax optimizer may still exist and be easy. It is not a solution of a variable-factor, dynamic stochastic realization or full state-complexity problem.

The cone order/lattice equivalence and Riesz decomposition are established mathematics (e.g. Vulikh, Introduction to the Theory of Partially Ordered Spaces; Kalauch, Ordered Vector Spaces, Proposition 1.4.1, and the classical finite-dimensional simplex results). The supporting-line recursion is the established biobjective dichotomic search (Cohon; Aneja-Nair; Bökler et al.). The previous scalar universal-reader theorem and the earlier joint hinge/simplicial coefficient theorem supply closely related ingredients; the aggregate three-point route is credited in [the provenance record](../../PROVENANCE.md). The new results here are the fixed-slice iff and direct slope-jump lift, the conditional 2d compression via one scalar square optimum, one aggregated polynomially truncated support search, the midpoint-only certificate and the exact incidence flow implementation. Full priority comparison of these combinations remains pending.

No local numerical experiment, model operation, compiler check, independent acceptance, measured acceleration or new certified resolution is claimed. Review should attack the endpoint and zero-coordinate handling, concavity/LP dual tie selection, conditional support proof, direct jump lift, midpoint nonnegative-concavity bound, rational perturbation of mincuts, and the positive-to-full lattice argument. Any transfer to an independently posed problem must match its actual original objective and constraints.


## 10. Simultaneous all-edge cut certificates on a supplied tree decomposition

The individual return-flow oracle of Section 7 need not be run separately for each edge. This section develops the bounded-width inside/outside cut interface suggested in the earlier advisory record and its source-intelligence transfer (see the centralized provenance). It preserves the same original coordinate maxima and the same aggregate hinge test.

**Theorem 2 (shared exact all-edge formation).** Let \(G=(V,E)\) be the actual directed multigraph of the prescribed-moment incidence problem, and supply a valid tree decomposition of its underlying undirected graph, with bags of size at most \(w+1\), B bags, and one assigned owning bag containing both endpoints of every labelled arc. Write \(N=|E|\), and let \(d\) be the dimension of the retained circulation subspace in Section 1. Conditional on verification of the supplied decomposition and ownership, each value-and-one-sided-support query of the aggregate envelope, including every individual \(m_e(t)\), takes
\[
 O(2^{w+1}(B+N)(w+1))
\]
rational arithmetic/comparison operations and \(O(2^{w+1}B+N(w+1))\) records, using no LP, max-flow, cut enumeration over the full vertex set, or parametric envelope enumeration. The exact universal minimizer decision and rational formation or incompatibility certificate take \(O((d+1)2^{w+1}(B+N)(w+1))\) such operations, plus actual output, reading and verifying the decomposition. A positive solution has at most \(2d\) decoder values, as in Section 4. All rational bit lengths are polynomial in the explicitly encoded data and the supplied decomposition, without pseudo-polynomial score or capacity magnitude dependence. The factor \(2^{w+1}\) and the actual supplied decomposition size are charged. No efficient treewidth recognizer or decomposition formation is hidden in the theorem.

### Shared directed cut problem

Fix \(t\in[0,1]\) and its capacities \(c_e=C_e(t)\) from Section 7. A directed cut is described by a Boolean assignment \(x:V\to\{0,1\}\) and has outgoing weight
\[
 \Phi(x)=\sum_{e=(u,v)} c_e\,{\bf1}\{x_u=1,\ x_v=0\}.
\]
Loops contribute zero. For a nonloop arc \(e=(u,v)\), Section 7 gives \(m_e=\min(c_e,\operatorname{maxflow}_{v\to u}(G-e))\). In the min-cut dual of that return flow the cut source v has value one, and target u has value zero. The deleted arc e itself is directed FROM the zero side TO the one side and never contributes to any such outgoing cut. Consequently
\[
 m_e(t)=\min\left(c_e,\ \min_{x_v=1,\ x_u=0}\Phi(x)\right).
\]
In particular a single shared cut objective on G suffices for ALL return queries, including multiple parallel arcs; only the two forced vertex values vary. There is no separate edge-deletion graph. Exact equality follows from the ordinary directed max-flow/min-cut theorem and the original circulation extension/scaling proof of Section 7. A loop's individual maximum is simply \(c_e\).

### The complete bag table by two traversals

For every bag \(X_i\), and assignment \(s_i:X_i\to\{0,1\}\), let
\[
 \psi_i(s_i)=\sum_{e\ {\rm owned\ by}\ i}c_e\,{\bf1}\{s_i(u)=1,\ s_i(v)=0\}.
\]
Use any tree root. Each vertex occurs in a connected set of bags, so a family of bag assignments consistent on every adjacent intersection corresponds to exactly one assignment of all graph vertices. Indeed all occurrences of a vertex agree along the tree path between them; conversely restriction of a global assignment is consistent. Every arc is counted exactly once by ownership.

For adjacent bags i,j, define \(\mu_{i\to j}\) indexed by assignments r on their separator \(X_i\cap X_j\). Its value is the minimum total owned cost over the component of the bag tree containing i after deletion of the tree edge ij, with r prescribed. All assignments on a separator can be extended (for example extend arbitrarily to a global Boolean assignment), so these minima are finite. The exact recurrence is
\[
 \mu_{i\to j}(r)=
 \min_{s_i|_{X_i\cap X_j}=r}
 \left(\psi_i(s_i)+
 \sum_{h\sim i,\ h\ne j}\mu_{h\to i}(s_i|_{X_h\cap X_i})\right).
\]
To prove it, condition on a bag assignment \(s_i\). The components of the other neighbours meet only on vertices in the bag: any vertex occurring in two such components also occurs at i by the running-intersection property. Thus independently attaining component assignments extend simultaneously and consistently. Conversely any feasible family restricts to each component, whose cost is at least the indicated message. Taking the minimum proves the equality. This is the usual exact min-sum tree recurrence, not an independence assumption about the original circulation variables.

Compute messages towards the root in one postorder traversal. Then traverse downwards, computing all opposite messages. Once all incoming messages at i are available, the table
\[
 F_i(s_i)=\psi_i(s_i)+
 \sum_{h\sim i}\mu_{h\to i}(s_i|_{X_h\cap X_i})
\]
is the global minimum of \(\Phi\) with the entire assignment of \(X_i\) fixed, by the same component argument. At the second traversal, for each outward message subtract only the recipient's incoming term from this sum and minimize over its separator. This shares the cost at a bag with many neighbours; it does not rebuild all the other terms for each neighbour.

For each nonloop e use its owning bag i. Scan the entries of \(F_i\) having \(s_i(v)=1,s_i(u)=0\), take their minimum and compare it with \(c_e\). That is exactly the required \(m_e\). This handles zero caps, disconnected digraphs, loops, parallel copies, arbitrary orientation and ties; the decomposition is for the underlying undirected graph only. An actual minimizing cut, if requested, is recovered by retaining an attaining bag assignment at each message entry, choosing an attaining owning-bag assignment and backtracking consistent assignments away from that bag. An arc's maximum attainment follows from the established max-flow/min-cut theorem; one does not need to form a separate maximizing circulation for each edge to decide joint compatibility. In particular a failed original balance equation is an exact incompatibility of the vector of individually attained maxima, not a cut infeasibility claim about the original moments.

### Exact one-sided support without small perturbations

At a rational t represent a capacity by a pair \((c_e(t),s_e)\), with \(s_e\) its immediately right-hand slope, or its immediately left-hand slope at t=1. The minimum of the two cap lines chooses the smaller value, with smaller slope breaking a right-side tie and larger slope breaking a left-side tie. Add pairs componentwise. Use the same directional lexicographic minimum for every finite minimization in the message recurrences, the final conditioned table and the comparison with the cap.

Every pair then describes a cut or cap affine branch that is genuinely active on a sufficiently small one-sided interval. To justify this induction, each finite set of candidate affine branches has a positive gap from its nonminimal values at the query. Among tied minima the stated slope rule is exactly the minimum just to the selected side. Finite sums and this minimization commute with the local one-sided affine representation. Since a cut weight is a sum of concave caps, it is concave, and the minimum over a finite set of cut weights and the cap remains concave. The returned line is therefore a global upper supporting line on [0,1]. It is also a sum of original input cap lines for a cut or a single cap line, so its coefficients have the original polynomial bit bounds; it is not a new unbounded algebraic function from symbolic elimination.

Summing the coordinate pairs with the positive rational weights of Section 5 produces the exact aggregate value and its directional supporting line. The aggregate's genuine interior knots are the union of those of the coordinates, because concave slope drops do not cancel. Use the established dichotomic supporting-line recursion and its conditional cutoff at \(2d+1\) exposed lines. On a YES instance the sparsity proof of Section 4 applies, and on a NO instance the same algorithm stops with an excessive-piece certificate or detects a failed balance at a rational knot. The direct slope-jump lift of Section 3 then gives the full rational vector law when accepted. No bound on the untruncated envelope complexity is assumed, and no separate balanced-decomposition theorem is necessary.

### Accounting and verification

With \(q=w+1\), each bag has at most \(2^q\) assignments. Forming owned costs and evaluating all arc maxima require O(\(2^q Nq\)) elementary operations including reading local endpoint locations; precompute the restriction maps to adjacent separators if useful. For each adjacent ordered message, scan all assignments of the sending bag and update the corresponding separator entry. The sums of incoming terms, computed once per bag assignment, and the subtract-one-recipient formation make this O(\(2^q Bq\)) total for the tree (the sum of tree degrees is \(2(B-1)\)). At every separator store values/slopes and optional attaining parent-bag assignments. Space is linear in the actual table size O(\(2^q B\)) plus the input, edge records and indexing. Explicit restriction maps, if stored, are bounded by O(\(2^q B\)) records after assigning assignment indices. The \(q\) factor is a conservative allowance for bit-index restriction work, not a claim that arbitrary q-bit arithmetic costs one bit operation.

Each reported sum corresponds to a subset of labelled arcs, each counted once. Even when computing an outgoing message by subtraction, its mathematical value is a sum of disjoint component contributions. Consequently every value/slope is bounded in binary height by sums of the input rational coefficients evaluated at t. The aggregate contains at most N such terms (weighted by its fixed input weights); intersections of two actual aggregate support lines have polynomial binary lengths in the original data. The conditional recursion therefore does not create growing-precision queries. The cost of O(d+1) oracle calls, and at most O(d+1) extra knot evaluations, is as claimed. Checking \(Bm=0\) uses the explicit incidence rows. Form all slope jumps and the actual output with O(N(d+1)) further rational arithmetic and record cost. Reading a large decomposition or displaying a dense channel remains charged. For a standalone certificate checker, supply and verify the tree-decomposition/ownership, messages and the min recurrence at every queried assignment, and check the returned constrained table minima. The proof of the recurrences applies simultaneously to every queried edge. A rejection witness at a threshold needs only these tables, the exact maxima and a nonzero balance residual; a positive law can be checked using the same single aggregate midpoint certificate per interval as Section 6. The formation and checking costs are polynomial in the stated width-sensitive representation, not necessarily equal to the optimal possible checking cost.

### Source, relation and limits

The inside/outside route is the J14 advisory suggestion, and the source-intelligence record identifies Arikati, Chaudhuri and Zaroliagis, *All-Pairs Min-Cut in Sparse Networks*, Journal of Algorithms 29 (1998), 82–110, and earlier bounded-terminal mimicking-network composition; Fernández-Baca and Slutzki, *Parametric Problems on Graphs of Bounded Tree-Width*, Journal of Algorithms 16 (1994), 408–430. These supply substantial established antecedents to shared directed cut/parametric computations. The present elementary specialized table and exact conditional aggregate cutoff transfer their structure to the original simultaneous moment-hinge contract. The recurrence itself is not a new general min-cut theorem. A useful distinction is that the table for each bag stores all Boolean separator assignments rather than one scalar external flow capacity; the latter generally loses information. Unlike a full all-pairs min-cut structure, only edge-endpoint pairs in owning bags are requested. Unlike explicit parametric enumeration, the universal-attainment conditional cutoff suffices on both yes and no instances.

This settles the stated solver-free shared oracle dependency in this structured research programme, not an independently published portfolio problem. It does not solve general nonlinear posterior pricing on unrestricted graphs or guarantee universality for nonuniversal moment instances. For the returned series-parallel case the previous two scalar passes retain a sharper specialized bound. The terminal convex-order result for that case protects a different scalar reader and does not follow from these cut tables. Independent review, exact formalization of the message recurrence and complete priority assessment remain outstanding; no new kernel check or benchmark is asserted.

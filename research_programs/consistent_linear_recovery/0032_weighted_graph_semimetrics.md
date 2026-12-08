# A-CLAIM-0032 — Directed semimetric reduction for weighted consistent recovery

9 December 2026 CET. Working proof; priority and independent review pending. This extends the weighted single-hyperplane result 0031 and Researcher B's unweighted circumference theorem. Difference constraints, Chebyshev centers and directed shortest paths are classical. The following exact finite-dimensional reformulation and weighted counterexample are the proposed contributions.

## Exact reduction

Let G=(V,E) be finite, connected, simple, with at least two vertices, and let every undirected edge uv have weight w_uv>0. Equip the potential space modulo constants with norm ||f||_w=max_(uv in E)|f(v)-f(u)|/w_uv. This is equivalently the weighted edge-difference subspace. Let J denote its radius-to-diameter Jung constant (centers lie in the same space).

Define D_w to be the compact polytope of real arrays d(u,v) on ordered vertex pairs satisfying
    d(u,u)=0, d(u,v)>=0,
    d(u,v)<=d(u,z)+d(z,v) for all u,v,z,
    d(u,v)+d(v,u)<=w_uv for uv in E.

No symmetry or separation of distinct vertices is required. Then
    J = max_(directed simple cycles C) max_(d in D_w)
            [sum_(uv in C) d(u,v)]/[sum_(uv in C) w_uv].
The bidirected graph includes the directed two-cycle of each edge. Every individual cycle optimization is a linear programme with O(|V|^2) variables and O(|V|^3+|E|) constraints. This is a finite exact characterization; the number of cycles can be exponential. It is not a polynomial-time design-level algorithm. For disconnected graphs with at least one edge, the space is a sup direct sum of its nontrivial components, and the Jung constant is the maximum of the component constants (projection gives the lower bound and independent centers the upper).

Proof. For any nonempty potential family F of diameter at most one, translate by one member, choose arbitrary representatives modulo constants, and set
    d(u,v)=sup_(f in F) [f(v)-f(u)].
The translation makes d nonnegative without changing any cycle sum. The triangle inequality is preserved by supremum, and the coordinate range condition gives d(u,v)+d(v,u)<=w_uv for all edges. The values are finite by connectedness and the diameter bound; indeed they are at most the ordinary shortest path distances after translation. Conversely for every d in D_w the family f_z(v)=d(z,v), z in V, has these same pairwise difference suprema: the triangle inequality gives f_z(v)-f_z(u)<=d(u,v), and z=u attains equality. Its diameter is at most one by the edge width constraints. Thus every such array is realized with at most |V| potentials.

A potential c covers a family with radius r precisely when
    c(v)-c(u)>=d(u,v)-r w_uv
on all directed arcs, using both directions. Such difference constraints are feasible iff every directed cycle has nonpositive total right-hand side. Necessity follows by telescoping. For sufficiency, choose c(v) as the maximum path weight from a fixed root for the right-hand side arc weights. Under the cycle condition cycles can be removed without decreasing path weight, so a finite maximum over simple paths exists, and appending an arc proves the required inequalities. A cycle of a walk can be decomposed into simple cycles, so testing simple cycles including length two suffices. Hence the family's radius is the maximum of the cycle ratios. For arbitrary d the nonnegative arrays are bounded by shortest path distances using the triangle and edge constraints; D_w is closed, nonempty and bounded. Every cycle optimum is attained. Taking the maximum over finitely many cycles yields the formula. For a family of diameter <=1, its radius <=J by scaling; conversely a sequence of diameter-one families gives the supremum J. This proves equality and existence of a finite extremal family.

## Cycle upper bound and a strict obstruction from a short chord

For any directed cycle C of perimeter W and largest weight M,
    sum_C d(u,v) <= W-M.
Indeed choose a family member attaining the maximum on the arc of weight M (the realization above is finite). On every other arc, the maximum difference exceeds that member's value by at most that arc's weight; on the selected arc it is zero. Sum around the cycle and use telescoping. Consequently J<=max_C(1-M/W). For a cycle without chords this upper bound, with two-cycles included, is sharp by 0031. It is not sharp for all weighted graphs.

Consider the four-cycle 0,1,2,3,0 with every perimeter edge weight one and the chord 02 of weight t>0. Then
    J = 1/2 + min(t,1)/4.
In particular for 0<t<1 the naive maximum-cycle formula gives 3/4, strictly larger than the true value.

Upper bound for t<=1. Fix any diameter<=1 family. Choose a representative f with f(0)=0, put x=f(1), z=f(3), y=f(2), and define u=x-y/2, v=z-y/2, s=y/t. In these linear coordinates the norm is
    max(|u|+(t/2)|s|, |v|+(t/2)|s|, |s|),
using max(|a+b|,|a-b|)=|a|+|b|. Each coordinate has range width at most one. Choose their interval midpoints to obtain radius <=(1+t/2)/2. This center is a legitimate potential. For t>=1 the general cycle bound gives <=3/4: four-cycles have that bound, triangles with weights 1,1,t have 1-max(1,t)/(2+t)<=2/3, and two-cycles give 1/2.

Sharpness for 0<t<=1. Write A=(2+t)/4, B=(2-t)/4, c=t/2, D=2B. Take the directed array
    [ 0   A   c   B ]
    [ B   0   A   D ]
    [ c   B   0   A ]
    [ A   D   B   0 ].
It has nonnegative entries, A=B+c, c<=2B, A<=3B. The triangle inequalities follow from these relations: the forward arc of length A has two-step alternatives B+c and B+D; the reverse arc of length B has alternatives A+c and A+D; the chord c has alternatives 2A and 2B; the other diagonal D has alternatives 2A and 2B. Repeated-vertex triangles follow from nonnegativity. The perimeter symmetrized lengths are one and chord length is t, so d belongs to D_w. Its clockwise cycle sum is 4A, giving J>=A by the formula. For t>=1 the same witness at t=1 is still feasible, giving 3/4.

Thus even when every edge weight is an actual shortest-path distance, a short chord can invalidate a candidate sharp weighted cycle law. It imposes a geometric constraint on the joint witness family, not a change of rank or dimension. For an explicit rational example t=1/2 the exact J is 5/8 instead of 3/4.

## Resource model and antecedents

For adversarial coordinate observations with tolerances delta*w_uv and a consistent decoder in the graph potential-difference subspace, the optimal worst-transcript error in the weighted norm is exactly 2 delta J. The usual radius/diameter argument: every feasible fibre has diameter <=2 delta, and a set of that diameter fits in a coordinate box of radius delta*w. At delta=0 the error is zero. The directed representation eliminates the need to optimize over arbitrary sets of histories or arbitrary decoder functions; it does not eliminate the cost of constructing the arrays or optimizing over cycles. For a given transcript, a separate difference-constraint optimization gives its conditional radius. Uniform adversarial loss, not independent stochastic noise. Related primary sources: B's robust_rank_one_acquisition circumference theorem; Alimov–Tsar'kov, Chebyshev centres, Jung constants, and their applications, Russian Math. Surveys (2019), radius convention and polyhedral centers; Dilworth–Kutzarova–Ostrovskii, Lipschitz-free spaces on finite metric spaces, Canadian J. Math. (2019), cut/cycle space connection. Targeted searches did not certify priority of the directed-semimetric formula. Independent review of triangle closure, gauge normalization, compactness, the exact chord witness and costs is pending.

# Four support-reduction certificates

2026-12-11. Written research notes: scoped proofs, antecedents and falsifiers. Independent review and priority audit pending; no claim of a resolved canonical open problem. No mathematical software or models executed.

## F7 — Quantitative compression of layered 1324 packing

Status: written proof, author adversarial check; originality and independent review pending. No computation executed. 2026-12-11. Transfer from F7's support elimination for simple patterns; the previous formula is not applicable directly to 1324.

### Statement
For a finite layered permuton (increasing sequence of decreasing blocks) with positive masses x_1,...,x_m summing to one, write S_i=sum_{j<=i} x_j and S_0=0. Its 1324 density is
L(x)=12 sum_i x_i^2 S_{i-1}(1-S_i).
For 0<delta<1/2 there exists a layered permuton with at most
M=7+4 floor(log_3(1/(2 delta)))
layers and density at least L(x)-8 delta^3.
Consequently, using the layered extremizer theorem for layered patterns cited in Sliacan–Stromquist, Improving bounds on packing densities of 4-point permutations, arXiv:1704.02959v3, section on 1324, the packing density p(1324) is approximated from below within epsilon by an explicit rational grid over O(log(1/epsilon)) layers. The number of grid points is exp(O(log^2(1/epsilon))); no claim of polynomial complexity in log(1/epsilon).

### Proof
Four independent points produce 1324 exactly when the two middle points come from the same decreasing layer and the first and fourth points come respectively from a strictly earlier and strictly later layer. The multinomial factor is 4!/2!=12, proving the formula.

Let adjacent layers have masses a,b, with total preceding mass L and total following mass R. The only altered terms in the density are those for these layers. Before merging their contribution divided by 12 is a^2 L(b+R)+b^2(L+a)R; after merging it is (a+b)^2 LR. Subtracting gives ab(2LR-aL-bR). If this is positive, merge. Repeating terminates in at most m-1 steps and never decreases density. At termination aL+bR>=2LR for every adjacent pair. If L,R>0 then a+b>=2 min(L,R).

Consider the stabilized layers as consecutive intervals in [0,1]. Separate the maximal initial collection of whole layers in [0,delta] and the maximal final collection in [1-delta,1]. At most three further layers have one of delta, 1/2, 1-delta strictly inside their interval. In the remaining central left interval [delta,1/2], group layers into successive disjoint adjacent pairs, ignoring a possible single leftover. For each pair, L>=delta, R>=1/2>=L; hence the cumulative mass after the pair is L+a+b>=3L. After r such pairs it is at least 3^r delta and at most 1/2. Therefore there are at most 2 floor(log_3(1/(2 delta)))+1 layers there. Reflection gives the identical bound in the central right interval [1/2,1-delta]. Zero-length or absent groups cause no difficulty.

Merge the initial collection into one decreasing layer and likewise the final collection, when nonempty. For the initial collection, any original occurrence affected by this change must use at least three points in it: if the inverted middle pair belongs to it, the first point also belongs to it; otherwise an occurrence uses at most one point of the initial collection. The analogous statement holds for the final collection. Coupling four independent uniform horizontal coordinates in the two permutons preserves their cross-layer orders. For a tail of mass t<=delta, the probability of at least three points there is 4t^3(1-t)+t^4<=4t^3. Thus the loss is at most 8 delta^3, and the layer count is at most two tail layers plus three crossing layers plus twice the central bound. This proves the assertion.

### Effective approximation
For 0<epsilon<1 choose delta=(epsilon/16)^(1/3), and M as above. The tail loss is at most epsilon/2. Permit zero weights to pad to exactly M layers. Round to multiples of 1/Q, with Q=ceil(4M/epsilon), by flooring the Q-scaled weights and distributing the leftover units to the largest remainders. Each weight error is at most 1/Q. The total variation distance of the two categorical distributions is at most M/(2Q). Couple four independent layer labels; when all match the pattern event matches (within-layer order decreasing). Thus the density error is at most 2M/Q<=epsilon/2. Enumerate the finite simplex grid only as a mathematical specification; it has binom(Q+M-1,M-1)<=(Q+1)^M points, each with density evaluated in O(M) rational arithmetic operations. The exact value of each term has denominator Q^4, numerator bit length O(log Q+log M). The supremum over finite layered permutons equals p(1324): for a finite layered permutation, independent sampling and sampling without replacement differ by probability at most 6/n; layered extremizers exist by the cited theorem; conversely each finite mass vector can be realized by a sequence of layered permutations.

### Adversarial checks and limits
- This is not a proof of the numerical optimum. It is an effective finite-dimensional reduction with explicit additive error.
- The previous simple-pattern support rule does not transfer: three equal decreasing layers give density 4/27; merging the first two makes density zero. The new sign test is necessary for a safe merge.
- The inequality uses the minimum of L,R, not the maximum. At the extreme tails L or R may vanish, and the multiplicative growth argument cannot apply; this is precisely why tails are treated by an occurrence probability bound.
- Whole-layer intervals are required; cutting a layer at delta could change the order of its points. Crossing layers are retained.
- For L=R=2/5 and a=b=1/10 the merge strictly improves density, providing a nonvacuous check.
- This proof does not assert that every optimizer has finitely many layers, nor that the best previously known flag-algebra upper bound is improved. Compare against prior layered-packing approximation and finite-support results before claiming novelty.

### Transfer
The local move reduces an unbounded support optimization to logarithmically many macroscopic blocks at additive precision epsilon. The general mechanism is: exact local polynomial merge, multiplicative growth in stationary support, and loss controlled by the minimum number of sampled points affected in a tail. Extending to other layered patterns requires rederiving both the merge polynomial and the tail event; the simple-pattern Hessian and this layered formula must not be conflated.

4I: primary extremal model; local merge diagnosis; explicit growth/tail proof; falsifier and model boundary. 4E: reconstruction, proof, written verification including edge cases, attribution/priority check outstanding. No program, solver, proof assistant, model or computational reservation used.

---

## F7 — Grouped deadline certificates for shifted matching-free families

Status: written theorem and author checks, independent review and priority pending. Source: D.-A. Bence-Muk, The Erdős Matching Conjecture for families with no three pairwise disjoint edges: the cases r=4,5 and 6, arXiv:2612.17085v1, §§2–4 (especially Lemmas 4.1–4.2). The source's canonical pair inequality is the j=2, one excluded edge, one common dominating edge case of the following extension. This is a general valid-inequality mechanism, not a resolution of the Erdős Matching Conjecture.

### Setup and theorem
Use [n]={1,...,n} and coordinatewise dominance of increasing r-tuples. Let F be a shifted r-uniform family with no k mutually disjoint members: e in F and f<=e coordinatewise imply f in F. Let C_1,...,C_l be pairwise disjoint r-sets, 0<=l<k, and let j=k-l. Let e^(1),...,e^(j) be increasing r-sets, repetitions permitted. Put U=[n] minus union C_h and write its elements s_1<s_2<... . The following are equivalent:

(i) there are mutually disjoint r-sets a^(1),...,a^(j) contained in U such that a^(t)<=e^(t) coordinatewise;

(ii) U has at least jr elements, and if d_1<=...<=d_(jr) is the sorted multiset of all jr coordinates of all e^(t), then s_q<=d_q for every q=1,...,jr;

(iii) for every integer threshold z, the number of coordinates in the multiset of all e^(t) that are <=z is at most |U intersection [z]|.

In the repeated-edge case e^(t)=e for all t, this becomes exactly s_(ji)<=e_i for i=1,...,r, that is, e>=beta_j(C)=(s_j,s_(2j),...,s_(rj)).

Whenever (i)–(iii) hold, form the set D of distinct source r-sets among C_1,...,C_l,e^(1),...,e^(j). Every indicator vector x of such a shifted matching-free family obeys the cut
sum_{b in D} x_b <= |D|-1.
In particular, for a single repeated source e distinct from all C_h:
x_e+sum_h x_(C_h)<=l.
Every e>=beta_j(C) follows by monotonicity from the canonical cut with beta_j(C) when that edge is distinct from the C_h (it is, since its elements lie in U).

### Proof
Think of the i-th coordinate of e^(t) as a slot with deadline e_i^(t). If a^(t) exist, they assign distinct available integers to all slots, each at most its deadline. Hence for any z, the slots whose deadlines are <=z consume that many distinct available integers <=z. This proves (iii); taking z=d_q proves (ii), including cardinality by taking z=n.
Conversely, sort all slots by deadline, breaking ties arbitrarily. Assign s_q to the q-th slot. By (ii), every assigned number is at most the slot deadline. Within each fixed t the deadlines strictly increase, so their assigned numbers strictly increase. This produces the required disjoint r-sets (i).
For repeated e, the sorted deadlines consist of exactly j copies of each e_i; the strongest of the j inequalities per block is s_(ji)<=e_i.
If all members of D belong to F, the shifted property forces every a^(t) into F. These are pairwise disjoint, avoid the C_h, and the C_h are already pairwise disjoint. They form a forbidden k-matching. Thus some x_b is zero, proving the cut. For the canonical case, any e>=beta_j(C) satisfies x_e<=x_beta, so the cut follows from the one involving beta_j(C).

### Exact scope and adversarial checks
- This is a finite combinatorial certificate of existence of dominated disjoint sets, not Hall's condition asserted without proof; the explicit sorted-deadline matching avoids constructing the large auxiliary bipartite graph.
- Distinctness of source edges matters: repeated dominance requirements consume multiple disjoint target edges but only one binary membership variable. Ordinary matching inequalities plus shift constraints give a multiplicity-weighted bound. For j identical requirements and l distinct fixed edges, that direct inequality is j*x_e+sum x_C<=j+l-1, which is weaker on the relaxed unit box for j>1 and l>=1 (e.g. all fixed x_C=1 and x_e=(j-1)/j). This comparison does not claim the witness extends to the entire LP.
- If j=1, this reduces to ordinary pairwise disjointness with one dominated set; if l=0 and all e identical, the resulting canonical cut x_beta<=0 is exactly the threshold exclusion.
- If |U|<jr, no dominated disjoint matching of size j can exist; threshold z=n detects this. If two fixed C_h intersect, the proof of a k-matching fails; the disjointness hypothesis is essential.
- A family not shifted need not contain the dominated sets. For example F={e} can satisfy membership of e while missing all other dominated sets. Never transfer this cut to unshifted families without a valid shifting reduction.
- For a mixed tuple of dominating edges, testing just the largest e or just its coordinatewise minimum is not equivalent to the full sorted-deadline condition.

### Research use and cost
For fixed disjoint C_h and j identical dominating requirements, replace exponentially many concrete dominated-matchings by one canonical threshold. For heterogeneous requirements use one sorted list of jr deadlines, which can be processed in O(jr log(jr)+n) elementary operations given a membership scan for U (the scan can also stop after jr available integers). This is only a written complexity bound; no script or search is executed. Generating every combination of C_h and e^(t) can still be exponential; no efficient separation oracle claimed. Further work: characterize which cuts dominate others when source edges themselves overlap, derive symmetry-compatible finite certificates for residual k,r cases, and test whether a smaller sufficient cut family gives the conjectured extremal values. Compare priority with prior shifting/LP literature before any novelty assertion.

4I×4E: reconstruct source's repeated pair compression; locate exact generalized feasibility mechanism; prove via sorted slots; audit duplicates, boundary cases and unshifted falsifier; preserve stronger vs weaker constraints and full cost; independent prior-art/verification pending. Written reasoning only.

---

## F7 — Conserved-moment support elimination and exact rounding
2026-12-11. Written mathematical derivation. No model, experiment, solver, script, compiler or formal prover used. Priority and independent review remain open.

### I. Rank-constrained elimination of interaction-free variables

Let K = {x in R^m: x >= 0, Ax=b}, where A includes the row 1^T with corresponding right-hand side 1. Let S be a polynomial with nonnegative real coefficients. Let Q be a continuous strictly convex function on K, Q <= 1 on K, and assume S(x)=0 whenever Q(x)=1. Define D(x)=S(x)/(1-Q(x)) on K with Q(x)<1. Fix x with D(x)>0.

An active monomial has nonzero coefficient and all of its variables in the positive support I of x. The active interaction graph on I joins two distinct indices if both occur in an active monomial. If J is an independent set in this graph and the columns A_J are linearly dependent, then there exists x' in K with positive denominator, strictly smaller support contained in I, and D(x')>D(x).

**Proof.** Take a nonzero h supported on J with Ah=0. The total mass row implies h has both signs. The maximal feasible line segment x+th, t in [t_-,t_+], contains t=0 in its interior, and each endpoint has at least one fewer positive coordinate. Variables outside I stay zero. Every monomial vanishing on I remains zero. After fixing coordinates outside J, each remaining active monomial uses at most one varying variable. Its restriction to the segment is a nonnegative constant times a nonnegative integer power of an affine nonnegative function; this is convex. Thus S is convex on the segment. Write P=D(x)>0, and F=S+P Q-P. It is strictly convex on this segment and F(x)=0. At least one endpoint has F>0 by strict Jensen. Such an endpoint cannot have Q=1, because S=0 there. At that endpoint F=(1-Q)(D-P)>0, giving D>P and support elimination. QED.

**Corollaries.**
1. At every positive-denominator positive local maximizer, columns indexed by each independent set of the active graph are independent. In particular |J|<=rank(A_J).
2. If the support admits a partition into k interaction-free classes J_i, every x with D(x)>0 can be replaced, after at most m-1 eliminations, by y with D(y)>=D(x) and |supp(y) intersect J_i|<=rank(A_{J_i}) for all i. Indeed the partition remains interaction-free as support only shrinks. Hence |supp(y)|<=sum_i rank(A_{J_i})<=k rank(A). A static coloring of the monomial interaction graph suffices; no optimal coloring is required. Strict improvement holds on every actual elimination. This is an existence/reduction theorem, not an algorithm for finding a global maximizer or a minimum coloring.
3. For weighted recursive inflation of a simple permutation pattern of length k>=4, S=k! sum_H prod_{i in H} x_i and Q=sum_i x_i^k. This meets the hypotheses: Q=1 on the simplex only at a vertex, where S=0. The unconstrained mass-only zero-codegree elimination in weighted_inflation_support_elimination_20261211.md is the special case J={i,j}, rank(A_J)=1. Moment constraints representing fixed masses or prescribed linear statistics are preserved exactly. The theorem does not assert a global bound on the chromatic number of pattern interaction graphs.
4. Conditional certificate for constrained colored-motif optimization: once an explicit nonnegative polynomial, strict convex denominator correction and linear conservation system have been derived, the same rank-based support bound applies. Nonlinear conditional-independence constraints and general entropy objectives are not covered. No solution is asserted for CSP0032 or CSP0033: their exact data and objective would first need an admissible representation.

**Cost.** Given a rational feasible x, explicitly supplied polynomial monomial list, rational A and Q=sum c_i x_i^p with fixed positive integer p>1 and rational c_i, and a supplied interaction-free partition, each step uses rank/nullspace computation and comparison of the two exact endpoint objectives. Do not treat discovery of the partition, formation of all monomials, or finding global optima as free. A rational kernel direction may be chosen as an integer circuit by clearing denominators of A and using signed minors of a maximal independent submatrix; if entries after clearing have magnitude <=M and rank r, the direction entries are bounded by r! M^r. If the current coordinates have common denominator D0, an endpoint determined by coordinate j has denominator dividing D0 |h_j|; therefore after <=m-1 eliminations the common-denominator bit length grows by at most (m-1) log2(max(2,r! M^r)). Polynomial bit cost for fixed or unary-encoded total degree and explicitly supplied rational input; for succinct binary exponents, exact evaluation can have exponentially large bit cost and is not included in this assertion.

**Adversarial failures.** Nonnegative coefficients are essential for the convexity argument: with x1+x2=1, S=2-x1²-x2² and Q=(x1²+x2²)/10, D is strictly maximal at x1=x2=1/2 even though no monomial uses both variables. Indeed with u=x1²+x2², (2-u)/(1-u/10) decreases in u. The denominator condition at Q=1 prevents treating a singular point with positive numerator as an admissible endpoint. Arbitrary dense interaction graphs need not offer any eliminable J. Arbitrary equalities can make every column of A on a support independent. A local rank test does not imply a bound independent of A or interaction complexity.

### II. Exact saturation for positive multilinear motif costs

Let P(y) be a multiaffine polynomial with nonnegative coefficients. Partition variables into disjoint classes B_j. Impose 0<=y_i<=u_i and sum_{i in B_j} y_i=s_j for each class. If the feasible set is nonempty, every feasible y can be transformed into another feasible y' with P(y')<=P(y) and at most one nonsaturated coordinate (strictly between 0 and u_i) in each class. If all u_i and s_j are integers, y' is integral.

**Proof.** If distinct i,j of the same class are nonsaturated, keep all other variables fixed. Then P=alpha+beta y_i+gamma y_j+delta y_i y_j with delta>=0. Along y_i+t,y_j-t it is a concave quadratic (possibly affine). On the maximal feasible segment, at least one endpoint has value no larger than the initial value by concavity. Move there. It saturates at least one coordinate and leaves all others unchanged; terminate after at most m such steps. In each class, if one coordinate remains nonsaturated it equals s_j minus the sum of saturated integer coordinates. Thus integral. Compactness gives a minimizer, and the same transformation proves existence of a saturated minimizer. QED.

This is a form of pairwise pipage rounding (Ageev and Sviridenko, Pipage Rounding, J. Comb. Optim. 8 (2004), DOI 10.1023/B:JOCO.0000038913.96607.c2). A direct antecedent in sparse halves is L. Eriksson, Breaking the Clebsch Barrier on Erdős Problem #128, AIRR ARR-2026-23V2TB4BYA9GZBG2 v1 (3 Dec 2026), §2, Thm 2.2–2.3, https://airr.science/papers/ARR-2026-23V2TB4BYA9GZBG2/ARR-2026-23V2TB4BYA9GZBG2-v1.pdf. The proof of the graph rounding lemma was read, including the visual PDF page 4; the author reports a general bound 0.0251 via a separate computational certificate, not replayed by F7. The exact rounding principle is not new. The formulation below makes class saturation and bit-cost dependence explicit, and the extension to disjoint quotas and multiaffine costs is a standard-style mathematical transfer; priority is not asserted.

**Transfer to sparse halves.** For a blow-up of a base graph H with independent vertex classes of integer sizes m_i and all-or-nothing interclass adjacencies, the induced edge count of a selection of y_i vertices from class i is exactly sum_{ij in E(H)} y_i y_j. The constraint for a half is sum y_i=floor(sum m_i/2). The theorem shows the continuous box/sum relaxation has exactly the integer optimum. An optimum needs at most one partially selected class, every other class entirely included or excluded. For a base on B>=1 vertices, enumerate a designated partial class and subsets of the B-1 other classes: at most B*2^(B-1) choices, discard if residual mass out of bounds. This includes saturated solutions. Evaluate each edge-count expression in O(|E(H)|+B) arithmetic operations with counts of O(log n) bits (edge count O(n²)). No enumeration of subsets of the n-vertex blow-up. For fixed base, the dependence on class sizes is only arithmetic in their bit-length. This supplies a precise reduction of all size vectors of a fixed Vega/Andrasfai-type base to a finite family of quadratic expressions subject to mass/degree restrictions; proving the universal n²/50 inequality across base families remains open. See Bispo–Mendonca–Mota arXiv:2612.17292v1.

The same applies to nonnegative counts of transversal motifs using at most one vertex of each independent class, and to objectives with several disjoint mass quotas. Repeated vertices from a class introduce factors such as binomial(y_i,2), so multiaffinity must not be presumed. Arbitrary overlapping conservation constraints also break the conclusion: impose x1=x2=t, x3=1-2t, 0<=t<=1/2, and P=x1*x2+x3/4. The value is t²-t/2+1/4, uniquely minimized at t=1/4 with value 3/16; endpoints both have value 1/4. Hence arbitrary constraints cannot be handled by the pair-exchange endpoint argument.

### III. Scientific audit and next decisive tests
- Hypothesis attacked: arbitrary fixed-marginal supports can be compressed without loss. Result I proves a sharp type of sufficient interaction/rank certificate; counterexamples exclude negative polynomial coefficients. Result II proves exact rounding for nonnegative multiaffine motif counts with disjoint quotas, and gives a falsifier for overlapping quotas. Entropy is not substituted for a positive polynomial without a separate representation theorem.
- Review: proofs checked by line-segment sign, denominator boundary, integer residual, and complexity including input and output. Independent review, historical priority and full formal verification pending.
- Direction I: determine which meaningful finite-context/pattern objectives admit a sparse interaction certificate with small rank(A); test whether quotient correction can be derived without changing the optimization objective.
- Direction II: apply to each exact base class in the sparse-half paper and replace enumeration over blow-up multiplicities by inequalities on the finite saturation choices; any claimed global proof must handle the unbounded base index and all parameter regimes.
- These are mathematically proved scoped statements, not canonical resolutions or measured speedups. No numerical experiment was performed.

---

## F7 — Exact harmonic-rank witness for finite-state Cesaro testing (CSP-0033)
2026-12-11. Written proof, independent review and internal/historical priority checks pending.
 
### Result
Let P(p)=sum_a p_a M_a be the stochastic transition matrix of an S-state homogeneous finite-memory machine under iid alphabet law p on [n]. M_a may be deterministic or stochastic. Restrict to states reachable under u=(1/n,...,1/n). Fix decision/reward vector d and uniform-reference chain P0=P(u). Let T be transient states and C_1,...,C_c the closed communicating classes. For C_j let pi_j be its unique stationary law and g_j=pi_j d|C_j. Let h(s) be the Cesaro expected reward from initial state s under P0; h|C_j=g_j and P0 h=h.

Construct a linear moment matrix A with first row all ones. For each transient state s include the row ((M_a h)_s)_a. For each closed class on which d is not constant, include |C_j|-1 coordinate rows of (pi_j M_a|C_j)_a, omitting one destination coordinate; all M_a leave C_j closed. Constant-reward classes need no stationary rows. Remove dependent rows. Write r=rank(A); then r<=1+|T|+sum_{j:d nonconstant on C_j}(|C_j|-1)<=S-c+1.

For every p with full alphabet support and Ap=Au, the Cesaro expected reward from EVERY initial state equals h(s). Moreover, for every eps with eps<1-r/n there is a strictly positive p with TV(p,u)>eps and this exact indistinguishability.

### Proof
Full alphabet support gives exactly the directed support graph of P0, so recurrent classes and transient set are unchanged. Within a nonconstant-reward closed class, the retained stationarity coordinates and total probability 1 imply pi_j P(p)|C_j=pi_j. Irreducibility gives uniqueness; periodicity does not affect the Cesaro limit. For a constant-reward class, the Cesaro reward is automatically its constant, regardless of the stationary law. Thus boundary values g_j are preserved for every class. On T, Ap=Au implies P(p)h=h. The transient block Q of P(p) has spectral radius <1: in a finite chain every transient state exits into a recurrent class almost surely. Therefore I-Q is invertible, and the harmonic extension with the given boundary values is unique. The Cesaro expected reward of P(p) is that harmonic extension, so it equals h for every starting state.

The compact polytope {q>=0:Aq=Au} has a vertex with at most r positive coordinates: if a vertex had linearly dependent positive-support columns, a nonzero kernel vector supported there would permit small perturbations in both directions. Its TV distance from u is at least 1-r/n (the complement of its support already carries that much mass under u). For eta in (0,1), p_eta=(1-eta)q+eta u is strictly positive, preserves all moments and satisfies TV(p_eta,u)=(1-eta)TV(q,u). Choose eta sufficiently small to exceed eps. QED.

### Implication and boundary
For binary reward accepting uniformity, if the uniform Cesaro acceptance is at least 1-delta with delta<1/2, an indistinguishable p_eta at TV>eps has acceptance at least 1-delta and therefore error >delta. Necessary condition: r>=n(1-eps); consequently S>=n(1-eps)+c-1 for the reachable-state count and at least n(1-eps) unconditionally. The exact rank, constant-decision classes and linear dependencies can sharpen the architecture-specific obstruction. This does not close the joint n,eps order or yield a product lower bound. If p has zeros, the class structure may change, so the mixture with u is essential; the sparse q itself need not preserve Cesaro reward. The proof covers randomized transitions as a lower-bound subclass extension, without executing any randomized or learned system.

### Comparison with antecedents
Berg–Ordentlich–Shayevitz, On The Memory Complexity of Uniformity Testing, COLT 2022, https://proceedings.mlr.press/v178/berg22a/berg22a.pdf, Lemma 6, proof of Theorem 2 irreducible case and §5.3 (PDF pp. 10–13; visual pp. 11 and 13 inspected). The paper already uses nullspace and stationary-moment indistinguishability for irreducible chains and proves Omega(n+1/eps) in its regime. Its reducible-case proof uses an approximate ergodic modification. The present route uses exact classwise stationary and single harmonic-reward constraints, no restart parameter or mixing-time control. The polytope-vertex witness allows TV arbitrarily close to 1-r/n. This is a scoped alternate proof/rank refinement; check overlap with earlier laboratory sparse Abel work and literature before claiming novelty. In particular do not present the linear-order lower bound as new.

### Finite-horizon analogue
Let V=span{1,d,P0 d,...} of dimension q<=S. If P(p)v=P0 v on a basis of V, then P(p)^t d=P0^t d for all t>=0 by induction. Conversely equality for every t and every initial state entails agreement on this subspace, since P(p)P0^t d=P0^(t+1)d and every stochastic matrix fixes 1. The condition is a linear system in p with <=1+S(q-1) rows including normalization. The same vertex-support argument yields an exact adversary for all single-time acceptance probabilities whenever its rank is <n(1-eps), without needing full transition-matrix equality. It does NOT entail equality of joint output trajectories; joint observation requires a larger subspace closed under output projections. This is the standard observable-subspace mechanism transferred to exact rank-constrained alphabet witnesses, not a claim of new automata minimization theory.

### Historical and execution
Read original WalshHadamard.lean (186 lines), WalshCodeAlgebra.lean (252 lines) and DecisionQuotient/CommonModeCancellation.lean (46), PairwiseContrast.lean (64), SoftmaxKL.lean (162). Composition is represented on spectral coordinates, and decision invariance ignores common-mode perturbations; these motivate selecting an observable subspace before representing transitions. Arbitrary Markov matrices need not commute or have a Walsh diagonalization: no such premise enters either proof. The source files were read only, never executed or compiled. Historical priority and independent mathematical review remain pending. Cost: forming P0, finding reachable SCCs, solving stationary/harmonic finite linear systems and forming A are charged; rank-nullspace elimination is polynomial in explicit rational input with degree/bit costs. No claim of sublinear access to all n input symbols.

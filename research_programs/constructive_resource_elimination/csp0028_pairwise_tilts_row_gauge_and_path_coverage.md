# Pairwise head transfers, row-gauge cancellation, and reader-specific graph compression

11 December 2026 — written mathematical working proof. No independent review, formal verification, PDF build, priority clearance, or certified problem resolution is claimed. This is a continuation of CSP-0028 in the ordinary-time model of Berg, Ordentlich and Shayevitz, [arXiv:2406.06312v3](https://arxiv.org/html/2406.06312v3), Sections I and VII. Its exact principal predecessor is [the head-mass tilt and facial load note](https://github.com/ymkaddur/computer-science-problems/blob/041eb034a60305f6ae3ce864bc58d841b7523c18/research_programs/constructive_resource_elimination/csp0028_head_tilt_and_facial_load.md) (PR 54, blob 11d60bd809804878879fabee26ebaa9575b49d1d). The class-sensitive dimension theorem is credited to D's [harmonic fibre](https://github.com/ymkaddur/computer-science-problems/blob/dc5fe7c472709d178b5ae72777fde4086cd0ba05/papers/csp0028_finite_elimination_window/harmonic_fibre.tex), PR 51. The new results here concern pairwise symbol transfers at multi-head null laws, quantitative row-gauge cancellation, selective reader truncation and transient-path coverage. Human-directed AI assistance; no conventional byline is asserted.

## 1. Protected contract and notation

A homogeneous randomized finite-state machine has one fixed initial state, a binary accepting reader g, and symbol-conditioned stochastic kernels K_a on S allocated states. It consumes one iid symbol per ordinary update, so P(p)=sum_a p_a K_a. On the reachable union graph of all symbols, write s for the number of states, T for the transient set, C_j for terminal classes, J for classes on which g is nonconstant, and

$$t=|T|,\quad d_j=|C_j|-1\ (j\in J),\quad D=\sum_{j\in J}d_j,\quad d=t+D.$$

Take D=0 and d_max=0 when J is empty, otherwise d_max=max_j d_j. All positive laws have that graph. R(p) is the initial-state ordinary Cesaro reader. The original pointwise ordinary-time limsup guarantee implies R>=1-delta on H_2(p)=H_0=alpha log_2 n, and R<=delta on H_2(p)<=H_0-epsilon. We assume fixed 0<alpha<1, epsilon>0, 0<delta<1/2, and n large enough that H_0>epsilon. For clarity all entropy functions from Section 2 onward use **nats**, H_0^e=alpha ln n, E=epsilon ln 2, h(x)=-x ln x-(1-x)ln(1-x), C=(1-delta)/delta. Let w_1 solve h(w_1)+w_1 ln(n-1)=H_0^e on the increasing branch, and B=(n-1)exp(-E/w_1). Then w_1→alpha and B/n→exp(-E/alpha).

The prior class-sensitive sparsification result: on a positive floor-regularized simplex of tail laws, with arbitrary fixed head masses (one or several fixed atoms), the scalar Cesaro reader has a dominating precursor of support at most max(1,d). The proof depends only on the tangent space of the variable tail. For the direct argument, take a scalar maximum of minimum support, with harmonic reader a, terminal stationary rows sigma_j and class Poisson columns h_j. The tangent feature vector is (Da)_T together with the zero-sum rows sigma_j D_j. Here D denotes a signed kernel perturbation only in this sentence, not the class-cost sum. The exact difference formula in the predecessor gives a nonzero annihilating functional on the feature space at a maximum (positive occupation of each reachable transient state, or nonconstant Poisson column in a mixed class). Therefore the tangent feature image has dimension at most d-1. A nonzero kernel direction preserves the harmonic reader and reaches a face; when d=0 the reader is constant on the positive slice. This works also when several atoms have prescribed masses and only the remaining symbols vary. No new assumption of uniform mixing, time bounds, precision or irreducibility is made.

As before, d>=B for a correct tester: sparsify the uniform-tail null at w_1 with a fixed positive floor sufficiently small to preserve a strict entropy deficit if d<B. This is a written theorem from the preceding work, not a certified resolution.

## 2. A finite two-head theorem for every pair of distinct symbols

For two symbols i,j, define their effective row difference L_ij as follows.

- Collapse the terminal classes to separate absorbing destinations when considering the transient rows. Count a transient row if the off-diagonal entries (including aggregate transition probabilities to these absorbing destinations) of K_i and K_j differ.
- In every mixed terminal class count each row whose off-diagonal entries within that class differ. Ignore the rows of constant-reader terminal classes.
- L_ij is the total count. Put ell_ij=min(d,L_ij).

This count depends only on the exact kernels and reachable graph, not on the input law. Rows within an already terminal class have no exits from it for any symbol. Differences between destinations inside one collapsed class do not affect its hitting probability. Its stationary class reader is accounted for separately. The distinction between aggregated transient rows and individual rows of mixed classes is essential.

Fix r in (0,1/2). Let N=n-2 and let w_2 be the increasing-branch solution of

$$h(w_2)+(1-w_2)h(r)+w_2\ln N=\alpha\ln n.$$

For fixed r and large n the solution exists (the left side starts at h(r) and its maximum is ln(N+exp(h(r))), which exceeds alpha ln n). It is in (0,1), and w_2→alpha. For the head (i,j) set their masses to (1-w_2)(1-r,r); the remaining mass w_2 has uniform tail. This is a null law for **every** pair. At any positive floor lambda, optimize on the fixed-head tail simplex and let q be the dominating precursor of support <=k=min(N,d) (d>=B>1 eventually). Its positive tail is rho=(1-lambda)q+lambda u_N and R(p)>=1-delta.

Let r' in (0,r), and replace the split r by r', keeping the total head mass and rho fixed. Define

$$a=r'/r,\quad b=(1-r')/(1-r),\quad \eta=\ln(b/a)=\operatorname{logit}(r)-\operatorname{logit}(r')>0.$$

For every effective row where K_i=K_j, all relevant edge weights are unchanged. In a changed row, each new positive edge weight divided by its old weight is between a and b: the individual i,j mass factors are a,b (with i assigned the latter), and the unchanged tail factor is 1. This follows by writing the ratio as a convex combination with weights proportional to the old edge contributions. Both kernels have the same graph.

Use the positive factored forest representation from PR 54. Every term of A or Z contains at most one ordinary edge from each effective row, and exactly d ordinary factors in total. (A is accepting weight and Z rejecting weight; their ratio is the reader odds.) Consequently every term changes by a factor in [a^ell_ij,b^ell_ij], where a<1<b. Sums preserve the bounds, and

$$\frac{R(p')}{1-R(p')}\ge \frac{R(p)}{1-R(p)}\exp(-\ell_{ij}\eta). \tag{2.1}$$

This is valid for reducible and periodic machines as an ordinary Cesaro comparison. It is not a transition-time error bound. If ell_ij eta<2 ln C, then R(p')>delta. Meanwhile the entropy bound is

$$H_e(p')\le h(w_2)+(1-w_2)h(r')+
 w_2[h(\lambda)+(1-\lambda)\ln k+\lambda\ln N].$$

A strict entropy deficit would yield an alternative at a fixed sufficiently small floor, contradicting R(p')>delta. Let the floor tend to zero in the *scalar entropy bound*, not in the Markov chain. By scalar continuity this proves the following finite necessary inequality, also at the endpoint ell_ij eta=2 ln C:

$$\boxed{\quad w_2\ln(N/k)+(1-w_2)[h(r)-h(r')]\le E. \quad} \tag{2.2}$$

If ell_ij=0 the same inequality holds for any r'∈[0,r], including r'=0 by a scalar limit. All choices of r', floor, and witness are made before applying the ordinary-time risk guarantee. No moving-input guarantee is used.

### 2.1. A multiplicative improvement under a bounded pair difference

Suppose along a sequence of testers some pair satisfies ell_ij<=L, with fixed positive finite L. Choose r fixed and r'=logistic(logit(r)-2 ln C/L), which belongs to (0,r). Then (2.2) yields

$$\liminf_{n\to\infty}\frac{d_n}{B_n}\ \ge\
 \exp\left(\frac{1-\alpha}{\alpha}[h(r)-h(r')]\right)>1. \tag{2.3}$$

This follows by exponentiation using k<=d, w_2→alpha, N/(n-1)→1. If the right side exceeds exp(E/alpha), k<=N already contradicts (2.2). Thus bounded differences between any pair impose a strictly stronger state constant, or can exclude the architecture. This hypothesis is not proved inevitable. For identical effective rows use r'↓0, yielding the bound with h(r')=0. In particular exact symbol lumping into a group of size m permits a larger entropy reduction: use a uniform head law on that group and shift it toward a point mass if all relevant rows are identical there. Its head entropy drop tends to (1-alpha)ln m. If this exceeds E, such a group is incompatible with a correct tester at large n. This last assertion needs no tail sparsification (the uniform tail already gives the contradiction); group size is fixed as n grows.

### 2.2. Simultaneous near-extremal separation of **all pairs**

Suppose d=B+O(ln n). Then eventually d<N since B/n→exp(-E/alpha)<1, so k=d. We prove uniformly over pairs that

$$\boxed{\quad
\liminf_{n\to\infty}\frac{\min_{i\ne j}\ell_{ij}}{\ln n}
\ge \frac{2\alpha\ln C}{E}.\quad} \tag{2.4}$$

The reference entropy equation gives, by the mean value theorem applied on a neighborhood of alpha,

$$w_1-w_2=\frac{(1-\alpha)h(r)+o(1)}{\ln n}.$$

To check: subtract h(w_2)+w_2 ln(n-1) from h(w_1)+w_1 ln(n-1). The difference is (1-w_2)h(r)+w_2 ln((n-2)/(n-1)); the derivative is ln(n-1)+h'(w), asymptotic to ln n. The slack in (2.2) is therefore

$$E-w_2\ln((n-2)/d)
=\frac{E(1-\alpha)h(r)/\alpha+o(1)}{\ln n}. \tag{2.5}$$

Indeed ln((n-2)/d)=E/w_1+O(ln n/n), so the error is o(1/ln n). Take a pair minimizing ell_ij. If its ell stays bounded along a subsequence (including zero), (2.3) contradicts d/B→1. Hence it tends to infinity. Put eta=2 ln C/ell and take the corresponding r'. Then

$$h(r)-h(r')=
 r(1-r)\ln((1-r)/r)\frac{2\ln C}{\ell}
 +O_r(\ell^{-2}).$$

This expansion is for fixed r. Insert it in (2.2) and (2.5). Since all factors apart from ell are common across pairs, it gives

$$\liminf\frac{\min\ell_{ij}}{\ln n}
\ge \frac{2\alpha\ln C}{E}
 \frac{r(1-r)\ln((1-r)/r)}{h(r)}.$$

The last ratio tends to 1 as r decreases to zero. Since the assertion holds for every fixed r∈(0,1/2), take the supremum of the bounds; no uniform expansion in a moving r is required. This proves (2.4). In particular L_ij satisfies the same bound. The condition differs from the single-symbol occurrence count in PR 54: symbols may all occur on many rows but be indistinguishable from one another on almost all of them.

For the weaker assumption d/B→1 the same finite inequality shows min ell_ij→infinity, without asserting a log n rate. The rate in (2.4) specifically uses d-B=O(ln n). These are necessary, not sufficient, conditions.

## 3. Quantitative cancellation of row factors

Here is a graph-aware refinement of the forest-degree odds estimate, including relative coefficients. Fix any two strictly positive laws p,p' on the same alphabet face with the same reachable graph, and let P,P' be their kernels. For each transient row after collapsing terminal classes, let l_v and u_v be the minimum and maximum of ln(P'_e/P_e) over its positive off-diagonal edges. Each such row has a positive outgoing edge off itself, since it is transient. Define

$$D_T=\sum_{v\in T}(u_v-l_v).$$

For a mixed terminal class C_j with |C_j|>=2 define l_v,u_v analogously within the class, and

$$L_j=\sum_{v\in C_j}l_v-\max_{v\in C_j}l_v,\qquad
U_j=\sum_{v\in C_j}u_v-\min_{v\in C_j}u_v,\qquad
D_j=U_j-L_j\ge0.$$

For constant-reader classes set D_j=0. Let D_(1), D_(2) be the largest two values among all terminal classes, padding with zero.

**Theorem (two-class distortion).** If 0<R(p),R(p')<1, then

$$\left|\ln\frac{R(p')}{1-R(p')}-\ln\frac{R(p)}{1-R(p)}\right|
\le D_T+D_{(1)}+D_{(2)}. \tag{3.1}$$

In fact one can replace D_T by the actual width of the log ratios of collapsed absorption forest weights; and D_j by the actual range of log ratios over the directed trees of that class. Proof:

(i) Each collapsed absorption forest uses exactly one non-self ordinary edge per transient row. (Use the minimal reset expansion as in PR 54, or the directed forests rooted at the terminal set.) All ratios F'_j/F_j of its positive weight sums lie in the same interval [exp(sum l_v),exp(sum u_v)]. Thus the ratios beta'_j/beta_j have multiplicative spread <=exp(D_T), because their common normalization cancels. All reachable terminal beta_j>0. If t=0 they are fixed.

(ii) A directed tree of a mixed class uses exactly one off-diagonal edge per nonroot row. Its log ratio lies in [L_j,U_j]. Hence the ratios of all its stationary masses pi'_v/pi_v have log spread at most D_j. This also applies to the ratios a'_j/a_j and z'_j/z_j of the stationary accepting and rejecting means when positive, as each ratio is a weighted average of stationary-density ratios. For constant classes the nonzero ratio is 1. For a mixed class all state masses are positive and both means lie strictly between zero and one.

(iii) Write the global accepting mass as sum beta_j a_j and its complement as sum beta_j z_j. The ratio of global acceptance at p' and p is a weighted average of beta'_j/beta_j times a'_j/a_j over nonzero acceptance contributions; the rejection ratio is a weighted average of the corresponding z ratios. The quotient lies between the smallest and largest pairwise quotients of these terms. For the same class, the beta factors cancel and the class odds change by at most exp(D_j) in either direction. For distinct classes, the beta-factor quotient is within exp(±D_T), and each individual a or z ratio is within exp(±D_j) because normalization puts 1 between the minimum and maximum stationary-density ratios. Thus a pair from j,k incurs at most D_T+D_j+D_k. This is bounded by the two-class sum. QED.

No forest expansion is needed to evaluate (3.1); scan positive effective row edges and their ratios, and compute row extrema. Given two actual kernels and the common graph, this is at most O(s²) arithmetic comparisons and logarithms, not a claim that the kernels, stationary witnesses or uniform path bounds are free to form. Building P from n arbitrary dense symbol tables has its separate O(ns²) input cost. The bound can be much smaller than the degree-based D_old=t+sum d_j because it uses only changed directions and at most two terminal-class penalties, not their product denominator's entire degree.

### 3.1. Exact holding-rate cancellation and counterexamples

If all positive off-diagonal edges in each transient row are multiplied by a common row-specific factor, D_T=0, so hitting probabilities are unchanged. If all edges in each mixed terminal row are multiplied by a row factor exp(c_v), then D_j=max c_v-min c_v, not (|C_j|-1) times that range. In one irreducible class this matches the exact time-change identity pi'_v proportional to pi_v exp(-c_v), obtained also by direct stationary flow balance. Changes of holding probabilities must maintain row stochasticity. The comparison imposes no claim about mixing speed after time change.

For a head-mass tilt p(v) of PR 54, write theta_e=p_i K_i(e)/P_e at the reference (aggregate edges after collapsing classes where appropriate). For t_*=w(1-v)/(v(1-w))>1, the ratio of edge weights is exactly

$$(v/w)\,[1+(t_*-1)\theta_e].$$

Every effective forest has a fixed number of ordinary edges. Thus the common log(v/w) terms cancel in D_T and in the class differences U_j-L_j. The remaining logarithms range between 0 and ln(t_*). In particular

$$D_T+D_{(1)}+D_{(2)}
\le [|T|+d_{(1)}+d_{(2)}]\ln t_*,$$

where d_(1),d_(2) are the two largest mixed-class costs (zero padded). If only one mixed class, use its cost once. This can improve the PR 54 head-load bound for reducible chains without needing the full affine packet. The formula using theta_e is more informative still: it can be evaluated at the compressed witness and along the entire tilt path, and cancels common factors within each row. A family with a uniform effective bound (3.1) <=K ln n * ln(t_*) for some head along all relevant compressed tails and tilts with ln(t_*)<=2 ln C/(K ln n) obeys the PR 54 stronger leading-constant argument with K in place of the raw monomial width. A strict comparison is taken inside that interval, then a scalar limit. This is an extra quantitative structural condition, not a consequence of positivity alone.

Example: if for every row all symbol kernels share the same conditional destination law given a non-self transition, mixtures have that same jump law; only row holding rates change. On the collapsed transient graph D_T=0. In each mixed class the head tilt changes the holding rates by factors in [v/w,(v/w)t_*], so D_j<=ln(t_*). Thus the full log odds change is at most 2 ln(t_*) (at most ln(t_*) when only one mixed class). Choose t_*>1 with 2 ln(t_*)<2 ln C independent of n, start from the uniform-tail null and reduce w_1 to the corresponding v. Its entropy deficit grows as (w_1-v)ln(n-1)+O(1)→infinity while its reader remains >delta. Consequently a correct large-n tester cannot be built solely from symbol-dependent holding rates, regardless of state count. A completely input-independent or constant reader is already impossible.

Neither absolute TV of rows nor the presence of positive edges can replace relative distortion. For two states, scale all non-self transitions by a common factor lambda>0, putting the remaining mass on the diagonal. The invariant reader is unchanged, and the absolute row differences tend to zero as lambda↓0, even when the ratio of accepting and rejecting stationary probabilities changes by a fixed factor between two input laws. This is a rigorous obstruction to substituting ordinary entrywise additive closeness into (3.1).

Classical relative entrywise stationary perturbation theory provides comparison rather than priority evidence: Thiede, Van Koten and Weare, [arXiv:1410.1431](https://arxiv.org/abs/1410.1431), study coordinate-sensitive log-stationary bounds. The particular two-class mixture argument and entropy-transfer deductions here are not claimed as their theorems.

## 4. A selective-reader lower bound for dispersed recurrent dimension

The class-sensitive theorem can save the cost of terminal classes not needed to attain a *strict decision contradiction*. At the uniform-tail null p0, put b_j=beta_j(p0) a_j(p0), nonnegative contributions to R(p0)>=1-delta. Retain all constant-accepting classes at no mixed-class cost. Write b_0 for their total contribution. For each mixed class the cost is d_j>0.

Fix tau in (delta,1-delta). If b_0>=tau choose no mixed classes. Otherwise let x=(tau-b_0)/(sum_{j∈J} b_j)<=tau/(1-delta). The fractional knapsack problem of selecting benefit tau-b_0 at minimum cost is feasible by choosing fraction x of every mixed class, so optimum cost <=xD. Order mixed classes by benefit/cost in decreasing order, select until the threshold is met, and round the last fractional selection up. The exchange proof of this greedy optimum transfers cost from a lower ratio to a higher ratio until at most one fractional selection is left; ties may be ordered arbitrarily. Rounding adds at most d_max. Thus some set J' of mixed classes of total cost <=tau D/(1-delta)+d_max, together with the retained constant classes, has accepting contribution >=tau.

Define a new fixed binary reader g' equal to g on retained classes and zero elsewhere, including transients. For every p (also boundary laws), g'<=g pointwise, so its ordinary Cesaro reader R'<=R. On full-support laws, g' has class-sensitive dimension d'=t+sum_{j∈J'}d_j, using the same kernels and reachable graph. At the null reference R'(p0)>=tau. Apply its sparse domination theorem with the original w_1 and a small positive floor. If max(1,d')<B, it gives an entropy alternative with R>=R'>=tau>delta, a contradiction. Let tau decrease to delta in the finite real upper bound on d', obtaining for B>1:

$$\boxed{\quad t+\frac{\delta}{1-\delta}D+d_{\max}\ \ge B.\quad} \tag{4.1}$$

No need to optimize the full reader or preserve its entire packet. The subset selection depends on the null law; the resulting reader is fixed before evaluating the alternative. If b_0>delta one may select only constant classes and infer t>=B directly (for B>1). More generally the exact minimum integral class cost of a subset whose reference benefit exceeds delta plus t must be at least B, with strict benefit as specified. This statement holds at every head reference, and also on every admissible alphabet face with that face's own graph, root and B.

Consequences:

* If t=o(n) and d_max=o(n), (4.1) implies liminf S/B >= (1-delta)/delta>1, with no assumption on holding probabilities. If T or a single mixed class dominates the dimension, this conclusion need not hold.
* If d/B→1, then d_max >=[(1-2delta)/(1-delta)]D-o(n). Thus any near-minimal tester whose recurrent mixed dimension is linear must have a mixed class carrying a positive fraction of that dimension.
* One large mixed class is the remaining difficult case; (4.1) is then weaker than d>=B. The theorem is not a universal leading-constant improvement.

For a finite counterexample to removing the largest-class term by knapsack alone, put all benefit on a single mixed class of cost D and choose tau>0 below that benefit. Every integral selection achieving tau needs cost D even if tau/(1-delta)<1. This is a combinatorial obstruction to the selection proof, not an assertion that the corresponding tester exists at near-minimal state size.

## 5. Transient subgraph selection and path coverage

Another reduction preserves only those accepting trajectories which do not use specified transient states. It needs no equality of transition packets.

Suppose the fixed initial state x0 is transient on the full-support graph. Fix U⊆T containing x0, and a set J' of mixed classes; keep all constant-accepting terminal classes. Construct a new machine with transient candidates U, the retained terminal classes, and a rejecting absorbing sink. Keep each transition within U or into a retained terminal class; send every other transition from U to the sink. Inside the retained classes keep the original kernels. This is a valid homogeneous randomized symbol-by-symbol machine, with the same initial state. For positive laws its Cesaro reader equals the contribution to R(p) from paths that visit only U before terminal entry and then enter a retained accepting-capable class. Indeed conditional on reaching a class its Cesaro mean is the class stationary reader (independent of entry state and time), while rejected paths contribute zero. This argument uses the transient finite hitting property and bounded convergence of Cesaro averages. Thus its reader is <=R(p) for every positive law. The state reduction cannot be inferred merely by deleting arbitrary recurrent vertices; such deletion can kill every recurrent trajectory eventually.

The new reachable graph may be smaller than the proposed one, and retained classes may be unreachable. Its reader dimension is at most |U|+sum_{j∈J'}d_j. Apply the class-sensitive domination theorem to this new machine at the uniform-tail null p0. If |U|+sum d_j <B and B>1, its reader at p0 must be <=delta; otherwise the same floor/entropy argument gives a positive alternative with original reader >delta. This is true for every U,J'. In the case with only constant-reader terminal classes, t>=B and J'=empty. Let M be the random number of distinct transient vertices visited before terminal entry (including x0), and A the event that the terminal class has reader 1. For uniform U of cardinality k∈[1,t] containing x0, conditioned on an original path with M=m, the probability of retaining all its transient vertices is

$$W_k(m)=\frac{(k-1)_{m-1}}{(t-1)_{m-1}}\quad(m\le k),$$

and zero for m>k, with W_1(1)=1 and the empty-product convention. Hence for every integer k<B,

$$\mathbb E_{p0}[1_A W_k(M)]\le\delta. \tag{5.1}$$

This is a new path analogue of the monomial subset identity in PAP-0040: the weighting is now over actual **ordinary Markov paths**, not rooted tree terms. It exploits graph deletion that provably preserves one-sided acceptance. For t>1 and k<t, a union bound on the omitted r=t-k vertices gives W_k(m)>=1-r(m-1)/(t-1). Since Pr(A)>=1-delta,

$$\mathbb E[1_A(M-1)]\ge (1-2\delta)\frac{t-1}{t-k}. \tag{5.2}$$

At t=B+O(ln n), choose k=ceil(B)-1 (for large n). The denominator is O(ln n) and positive, so accepting paths must visit Omega(n/ln n) distinct transient states in this unconditional expectation on every uniform-tail null. This excludes many narrow-path architectures at near-minimal state counts. The same proof works with retained mixed classes and with the conditional class acceptance mean as a bounded weight, using k+sum selected d_j<B. Long path coverage itself is not sufficient for correct testing: a deterministic path visiting every transient vertex and then always accepting, independent of symbols, has maximal coverage but fails the alternative. The remaining challenge is to connect coverage jointly with the symbol loads and relative coefficients, including the irreducible case.

## 6. A coefficient-blind obstruction to combining the necessary conditions

Let s be even. Let K_a=(1-zeta)Q_a+zeta U, where 0<zeta<1, U is the uniform-row kernel and Q_a are permutation matrices. All K_a are strictly positive and doubly stochastic, so every mixture P(p) has uniform stationary row, unique by positivity. Any binary reader with s/2 accepting states has R(p)=1/2 for all p (also boundary laws), and therefore cannot be a correct tester for nonempty separated promises.

This construction can have n distinct kernels and L_ij proportional to s for every pair, while s is proportional to n. For an explicit existence proof take s=2m and encode each label by a length-m binary word, using the word to choose whether to swap each of m disjoint pairs of states. A binary code of size n and minimum Hamming distance >=m/4 exists for all sufficiently large m proportional to n: greedily choose words, deleting balls of radius floor(m/4), each of size <=exp(m h(1/4)+o(m)); 2^m divided by this bound is exponential in m. The ball bound follows from binomial expansion or the elementary entropy upper bound for binomial coefficients. Each differing bit changes both rows of its pair, hence L_ij>=s/4. The strictly positive common reset means both accepting and rejecting tree polynomials include every degree-(s-1) monomial: for every rooted tree, every assignment of a symbol to its edges has positive weight. Thus each raw M_i=s-1, all sufficiently large face valuations agree, and all pairwise row separations are large. Yet A=Z as polynomials on the simplex (and by homogeneity on positive inputs). Their **coefficient-level cancellations** make the odds identically one. This is not a counterexample to the finite-state lower bound. It rigorously shows why necessary conditions based just on large monomial widths, support incidence, facial equality and pairwise row differences are not sufficient. To improve the universal leading constant we need restrictions on the actual root-conditioned weighted tree laws of a *correct*, near-minimal tester.

## 7. A new source comparison: partitioned tilts and the non-transfer of union closure

Independent discovery: Sepehr Jahangiri, [A Tilted Entropy Lemma for Union-Closed Families, arXiv:2612.17059v1](https://arxiv.org/html/2612.17059v1), submitted 10 December 2026 16:35:15 UTC. Read Sections 2–3 and their chain-rule construction; Sections 5–7 supply context for finite-size and multi-pivot limits. The mechanism partitions a set family according to pivot membership and reweights fibre probabilities while controlling entropy. Union closure provides the upper entropy comparison for a union of two independent draws; it is a separate structural hypothesis. The exact adaptation here is the chain rule for a fixed-head block: H(p)=h(w)+(1-w)H(r)+wH(rho). Reweighting the head block after tail sparsification changes the head term exactly, and (2.1) controls the reader penalty independently. In particular for any fixed head group G of size >=2 with positive split r and new positive split r', define ell_G=min(d, # effective rows on which the K_a for a∈G are not all identical). The same proof as Section 2, replacing a,b by min/max of {1,r'_a/r_a}, yields the finite inequality

$$w_G\ln((n-|G|)/k)+(1-w_G)[H(r)-H(r')]\le E$$

whenever ell_G ln(b/a)<=2 ln C, with w_G solving the corresponding null equation and k=min(n-|G|,d). This is an exact multi-pivot transfer of the partition idea combined with the new odds bound, not a transfer of the source's union-closed frequency constant. Rooted-tree edge sets are **not union-closed**: on a two-state graph with both directed non-self edges, the two rooted spanning trees each have one edge and their union is a directed cycle. Nor is the set of label supports of exactly degree-d monomials necessarily union-closed: two different single-label monomials of degree one give a direct counterexample. Therefore the source's independent-union entropy mechanism cannot be used to claim a frequency lower bound for our forest law without a new closure or coupling theorem. The paper's own constant remains a claim of its authors; no verification of all its conclusions or novelty is asserted.

## 8. Scientific frontier and formal DAG

The two-head theorem, row-gauge comparison, selective class bound, transient coverage condition and their counterexamples are written deductions with specified hypotheses. They preserve the unconditional additive logarithmic gain from PR 54. They do **not** close the universal multiplicative improvement. In particular for irreducible chains with arbitrarily small positive transition coefficients, neither (4.1) nor (5.2) ensures a smaller effective dimension; (3.1) can still be order s. Future work must exploit weighted root-conditioned forest distributions jointly across all head/pair nulls, not just necessary combinatorial support patterns.

Formalization targets (separate from any verified Lean receipts): finite product ratio of positive weights with at most ell changed row factors; spread of positive weighted averages; two-class mixture ratio; tail-support pivot for arbitrary fixed head masses; real entropy roots and scalar limits; fractional rounding; counting subsets of a visited transient set. None is claimed kernel-checked. The known D6 ordered-field solver and grounded-packet receipts cover their own declarations only; the new entropy and tree inequalities remain formalization obligations. No local or remote compute was executed, no models invoked, no independent reviewer impersonated, no existing source altered.

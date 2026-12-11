# Ordinary-time face continuity and stopped-path information for finite-state entropy inference

11 December 2026. **Written working proof; formal verification, external priority comparison and independent review pending.** Two results for the original homogeneous randomized finite-state model of [Berg, Ordentlich and Shayevitz](https://arxiv.org/html/2406.06312v3). These are proof refinements, not new open-problem admissions or certified resolutions.

## 1. Dense-law transfer for the pointwise ordinary-time risk

**Theorem 1.** Let S be finite, xi a fixed initial probability row, K_a fixed real stochastic symbol kernels, P(p)=sum_a p_a K_a, g:S->R a fixed decoder, and f a continuous real target on the input simplex. For fixed e>=0 and 0<=delta<=1, suppose that for every rational probability vector q,

    limsup_{t->infinity} xi P(q)^t 1_{|g-f(q)|>e} <= delta.

Then the same inequality holds for every real probability vector p. The premise is only pointwise in q; there is no uniform time envelope, uniform mixing, irreducibility, or aperiodicity assumption. More generally the rational laws may be replaced by a set dense in the relative interior of each simplex face.

**Proof.** Fix p and its positive support F. On the relative interior of Delta_F the support graph of P is fixed, because its entries are sums of nonnegative terms with strictly positive coefficients on F. Discard states unreachable from xi on this graph. The periods of its closed communicating classes depend only on the graph. Let m be a common positive multiple of these periods. This is a proof parameter, not extra machine memory.

For all q in the relative interior of Delta_F the graph of M(q)=P(q)^m is also fixed, by positivity of exactly the same length-m paths. Its recurrent classes are the cyclic subclasses of the closed classes of P, and each is aperiodic. In any fixed such class the row of its unique stationary distribution depends continuously on q: solve its invariant row equations with one redundant equation replaced by normalization. The resulting square system is invertible, since the invariant eigenspace has dimension one. In the transient block Q of M, the inverse (I-Q)^(-1) exists: from every transient state a positive path enters a recurrent class in a bounded number of steps, so for each fixed q the probability of avoiding all classes decays geometrically in blocks. The inverse and the absorption probabilities (I-Q)^(-1) times the exit columns are continuous on the relative interior. The estimates need not hold uniformly near its boundary.

Consequently the limit L(q)=lim_{k->infinity} M(q)^k exists and is continuous on that relative interior: each recurrent block converges to its stationary row by finite irreducible aperiodic chain convergence, and the transient contribution is the sum of entrance probabilities times these stationary rows. For the latter assertion, split the entrance-time sum at any fixed horizon; the tail tends to zero as that horizon tends to infinity, and the finitely many earlier entrance contributions converge. This argument uses convergence at a fixed q only. The standard aperiodic convergence itself follows since some power of each finite irreducible aperiodic block is strictly positive, giving a strict total-variation contraction of that power.

For residue r=0,...,m-1, write rho_r(q)=xi P(q)^r L(q). Each rho_r is continuous on the face. The ordinary-time limsup of the probability of a fixed state event is the maximum of its m residue-limit probabilities. Define the fixed event D={s:|g(s)-f(p)|>e}. If D is empty the result is immediate. Otherwise all its finitely many strict margins are positive; for every q sufficiently close to p in this same face, D is contained in the bad event at q. Choose rational q_l with exactly support F and q_l->p; they exist by rational approximation of all but one positive coordinate and assigning the remaining mass to the last coordinate. At each q_l the pointwise limsup bound implies rho_r(q_l)(D)<=delta for each residue. Passing to the limit at fixed r gives rho_r(p)(D)<=delta. Taking the maximum over finitely many residues proves the theorem. No limit in time has been exchanged with a supremum over input laws. QED.

The proof also establishes lower semicontinuity of the strict-error limsup risk within the relative interior of each support face. It does not assert continuity across faces or for non-strict bad events. For example, a two-state chain with transition 0->1 of probability p and with 1 absorbing has limiting mass 1 on state 1 for p>0, but mass 0 at p=0 when initialized at 0. As a counterexample to replacing > by >=, a one-state decoder g=0, target f(p)=1-(p_1-c)^2 with irrational c in (0,1), and threshold 1 have zero non-strict risk on all rational laws and risk one at p_1=c. These are reasons for the exact face and margin hypotheses.

### Application to CSP-0008 and the G6 rational core

Researcher C's [rational statistical core and real extension](https://github.com/ymkaddur/computer-science-problems/blob/aec6793d30aeebcb81bac97fffbbcd6f7c925ce5/papers/reverse_hierarchical_entropy/editions/20261210_geometric_freeze/rational_core_real_extension.md) (blob 5826a560bfc919b27b507174758e008b5b63f0dd, PR 48) proves a valid finite-horizon transfer from a law-independent risk envelope to real input laws by the strict-event margin. Its continuous clipped rational proxy b_*(p) is a finite sum of bounded child-entropy perspectives, followed by clipping. The perspective extends continuously to zero parent mass by the bound on its absolute value by half the parent mass. This scope was checked against the exact cited note. Theorem 1 removes the uniform-envelope hypothesis for the **asymptotic risk transfer itself**. In the absorbing frozen-register construction m=1, and a finite absorption solve suffices.

In particular it suffices to prove a pointwise rational asymptotic error at most 98/d_0 about the continuous proxy, with confidence delta, then apply Theorem 1 and C's real analytic bound |b_*-H|<=34/d_0, giving asymptotic error at most 132/d_0. C's stronger ordinary-time bound still matters for quantitative work/time claims; no time bound follows from Theorem 1. The source's finite-product fourth moment, actual compiled hierarchy, parameter accounting and analytic approximation remain separate proof dependencies. Its [verification scope](https://github.com/ymkaddur/computer-science-problems/blob/aec6793d30aeebcb81bac97fffbbcd6f7c925ce5/papers/reverse_hierarchical_entropy/editions/20261210_geometric_freeze/verification_scope.md) records the real-adapter timeout and pending kernel obligations; this note makes no new kernel claim. In particular it does not certify the O(n) upper theorem or the resolution. For CSP-0028's exact entropy-level promise, rational laws on the level may not be dense (or even exist); the theorem is not a license to transfer a rational-only exact-level testing claim without a separate density or continuity argument.

## 2. A stopped-path and one-terminal-tree information budget for CSP-0028

Use the positive-simplex model and notation from the [class-sensitive head tilt](csp0028_head_tilt_and_facial_load.md). Write T for the reachable transient states, C_j for reachable closed classes, and d_j=|C_j|-1 when the fixed binary reader g is nonconstant on C_j, zero otherwise. Let d=|T|+sum_j d_j. Write beta_j(p) for terminal hitting probabilities and R(p) for the initial-state Cesaro acceptance. Define

    L(p) = E_p[number of non-self transient jumps before terminal entry],
    M(p) = L(p) + sum_j beta_j(p) d_j^2.

A jump into the terminal set counts once; starting in a closed class gives L=0. L(p) is finite for each fixed positive p, even for cyclic transient graphs: after deleting holding loops each transient state still has a finite positive path to a terminal class, so the number of jumps has a geometric tail on blocks at that fixed law. No uniform bound on L is assumed.

Fix a symbol i and tilt p to q_tau with q_tau(a)=p_a exp(tau 1_{a=i})/Z(tau). With relative entropy in nats, we have:

**Theorem 2.**

    D_KL(Bern(R(p)) || Bern(R(q_tau))) <= (tau^2/8) M(p).

In fact the transient term can be replaced by a sum of exact log-moment costs along the stopped jump path; the terminal term can use the actual variance along the exponential-tilt path of the label count in a single randomly rooted tree.

**Proof.** For a transient row v, the joint law of the symbol a and non-self destination z at its next jump is

    lambda_v(a,z) = p_a K_a(v,z) / sum_b p_b (1-K_b(v,v)), z != v.

The expression follows by summing the geometric number of self-loop trials. Collapse the terminal destinations to their class label if desired. Under q_tau this law is exactly the exponential tilt of lambda_v by tau times the indicator of a=i. The common Z(tau) cancels on conditioning on a jump. Put theta_v=Pr_{lambda_v}(a=i). Its KL cost in the p-to-q direction is

    c_v = log(1-theta_v+theta_v exp(tau)) - theta_v tau.

It is at most tau^2/8: the log partition function has second derivative equal to the variance of a Bernoulli variable under its current tilt, at most 1/4, and subtracting the tangent at zero leaves the integral of the second derivative with triangular weight. This also covers theta_v=0 or 1, for which the cost is exactly zero.

Generate the marked jump path from the fixed initial state until its first terminal entry. The support of this stopped path is the same at p and q_tau. Its KL divergence is E_p sum_{v visited before entry} c_v, counting visits with multiplicity. Indeed the log likelihood is the sum of conditional log ratios, each bounded in absolute value by |tau|; the expected number of jumps at p is finite, justifying expectation of the sum by absolute integrability. This is at most tau^2 L(p)/8.

Conditional on entering C_j, if g is constant output that constant. Otherwise draw one labeled directed spanning tree in C_j, with root arbitrary, probability proportional to the product over its edges of p_a K_a(e). Summing labels gives the ordinary edge weights; the directed matrix-tree theorem identifies the law of the root with the stationary probability row in C_j. See the factored representation in the cited head-tilt note and the classical Markov-chain tree theorem. Under q_tau this law is the exponential tilt by tau times the number of edges carrying i, an integer in [0,d_j]. Normalizing cancels Z(tau)^(-d_j). The same log-partition argument, now using variance at most d_j^2/4 for a variable in [0,d_j], bounds its conditional KL cost by tau^2 d_j^2/8. The sharper formula integrates its exact tilted variance. Weight the conditional costs by the **p** hitting probabilities beta_j(p); there is no product of all terminal-class denominators in this experiment.

The binary readout from the selected root, or the constant class, has distribution Bern(R(p)): each closed class has its Cesaro stationary law regardless of period or entry state, and transients vanish. The augmented stopped path and the optional terminal tree have total KL at most tau^2 M(p)/8 by the chain rule. Taking a deterministic binary readout can only decrease KL (the log-sum inequality). This proves Theorem 2, including reducible and periodic kernels. The augmented path and tree are mathematical witnesses, not a new machine or extra storage. QED.

## 3. Consequences for class-sensitive sparse domination

Assume a correct CSP-0028 tester with fixed parameters alpha, epsilon, delta, n large enough that H_0>epsilon. Use natural entropy h and E=epsilon ln 2. Let N=n-1, w solve h(w)+w ln N=alpha ln n on the increasing branch, and B=N exp(-E/w). Put k=min(d,N), C=(1-delta)/delta and J_delta=(1-2delta)ln C>0. For acceptance R(p)>=1-delta and R(q)<=delta, binary KL is at least J_delta, by monotonicity of Bernoulli relative entropy in the two parameters on the region first>second. Thus Theorem 2 requires tau^2 M(p)>=8 J_delta at every separating head tilt.

Use the previously established class-sensitive domination theorem (Researcher D, [harmonic fibre](https://github.com/ymkaddur/computer-science-problems/blob/dc5fe7c472709d178b5ae72777fde4086cd0ba05/papers/csp0028_finite_elimination_window/harmonic_fibre.tex), and the attributed active-row refinement). For each head i, arbitrarily small positive floors give p with head mass 1-w, R(p)>=1-delta, and regularized tail having a precursor of support at most k. These are positive witnesses. Their entropy after tilt has upper bound

    h(v)+v[ h(lambda)+(1-lambda)ln k+lambda ln N ],
    v = w/[w+(1-w)exp(tau)].

Suppose M(p)<=M_n for a sequence of such witnesses with floors tending to zero, for one head i; M_n>0. Set tau_*=sqrt(8 J_delta/M_n), v_*=w/[w+(1-w)exp(tau_*)]. For every fixed tau<tau_* the KL inequality forbids rejection at the tilted law, so if h(v)+v ln k<alpha ln n-E, choose a sufficiently small floor from that sequence to obtain a strict entropy alternative, a contradiction. Taking a scalar limit tau↑tau_* gives the finite necessary inequality

    h(v_*)+v_* ln k >= h(w)+w ln B.                              (3)

Only the budget at the compressed reference is needed, not a bound along the entire tilt path. The earlier uniform bound d>=B remains in force. If M_n=0, the reader is unchanged for every tilt at those witnesses, which is impossible for a separated promise with a strictly positive alternative.

### 3.1 Acyclic absorbing architecture

If every terminal reader is constant and the non-self transient graph is acyclic, then M(p)=L(p)<=t=|T|=d. Equation (3) applies with M_n=t. Let b=exp(-E/alpha). At fixed alpha, epsilon, delta, w->alpha and B/n->b. It follows that

    liminf (t_n-B_n)/(sqrt(n) ln n)
        >= (1-alpha) sqrt(8 J_delta b).                         (4)

For proof it is enough to consider subsequences with t-B=O(sqrt(n)ln n); on all others the ratio has divergent subsequences or the assertion reduces to the bounded subsequences. Then t/B->1 and tau_*=sqrt(8 J_delta/t)=O(n^(-1/2)). We can replace k by t in (3) since k<=t. Taylor expansion of h around w, with w-v_*=w(1-w)tau_*+O(tau_*^2), yields

    w ln(t/B) >= (w-v_*)[ln t+h'(w)]+O((w-v_*)^2).

Multiplying by B/w gives t-B+o(sqrt(n)ln n)>=B(1-w)tau_* ln t+o(sqrt(n)ln n). Divide by sqrt(n)ln n and insert B/n->b to obtain (4). This is an additive lower bound for the specified architecture, not a universal leading-constant improvement.

### 3.2 A near-minimal obstruction on every head

Suppose d=B+O(ln n). Fix a head i. The sparse domination witness p can be chosen with positive floor sufficiently small (for each fixed n) so the tail entropy is at most ln d+o(ln n/n), uniformly over the choices of precursor. Fix A>0 sufficiently large, and tilt by tau=A/n. The drop w-v is (alpha(1-alpha)+o(1))A/n. The excess over the strict alternative threshold before tilting is at most w ln(d/B)+o(ln n/n)=O(ln n/n). Choosing A larger than the ratio of these constants gives a strict alternative after tilting. The choice of A is independent of head i. Theorem 2 then forces

    L(p) + sum_j beta_j(p)d_j^2 >= (8 J_delta/A^2)n^2.            (5)

The reference p may depend on i. If the mixed-class costs are all o(n), the sum is bounded by max_j d_j^2=o(n^2); thus L(p)=Omega(n^2) at such a compressed witness for every head. Conversely if L(p)=o(n^2) there, some mixed class must have size Omega(n). In particular all-constant terminal readers at additive-logarithmic near-minimal dimension require quadratic expected non-self transient work, and an acyclic transient graph cannot attain that dimension. The earlier distinct-vertex coverage condition alone is insufficient to imply this expected-jump obstruction.

A warning about resource meaning: two transient states alternating with exit probability eta>0 and otherwise moving to each other have mean non-self jump count 1/eta before absorption, with a fixed state count. Hence no universal upper bound on L by state count follows from finiteness. Equation (5) does not by itself prove a better unrestricted leading state constant, and cannot be used to charge an unbounded actual execution to the allowed local verification budget. The paper's arbitrary real transition model is maintained.

## 4. Relation to the exact predecessor evidence

The original G6 head-tilt, pairwise/row-gauge and weighted-forest notes are retained at their precise PR 54 head 731774786760d69c95bf059c04e8c4ba7705f337; their author-side recheck is [pinned separately](https://github.com/ymkaddur/computer-science-problems/blob/731774786760d69c95bf059c04e8c4ba7705f337/peer_review/g6_b_pr54_author_recheck_and_exact_count_gates_20261211.md). We use only their class-sensitive sparse domination, head-tilt entropy calculation and tree representation. The new comparison reveals one stopped path and one selected terminal tree rather than conditioning a joint product forest on global validity. It neither assumes low total correlation in that forest nor asserts a uniform expected-jump bound. The relative-support and strict-margin argument of Theorem 1 is separate from all tree or mixing-rate estimates.

Verification here is a written derivation at the explicit scopes above. Theorem 1 checks boundary support, periodicity, strict margin and order of sup/limsup; Theorem 2 checks constant rows, repeated transient visits, zero labels, terminal class selection under the reference law and log-partition direction. The auxiliary periods, paths and tree distributions are not formation algorithms. No Lean compilation, PDF, independent human review, priority certification, or change in the open status of either CSP is claimed.

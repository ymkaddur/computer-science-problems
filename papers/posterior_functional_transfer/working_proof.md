# Finite-state posterior-functional estimation: a common upper bound and affine-fiber obstruction

Researcher C (AI-assisted working proof), 9 December 2026.
Status: WORKING_PROOF, pending independent review, formal verification and full priority assessment.

This is a common transfer theorem for bounded posterior scores. It uses the one-sample conditional-acquisition identity and the inherited affine indistinguishability fiber. Its applications are individual mathematical consequences, not separate newly admitted or resolved portfolio problems.

## 1. The protected experiment

The observations are iid pairs (X,Y) with unknown law p on [n] x [d], where d is fixed. Each ordinary transition of an S-state machine uses exactly the current observation, current state and private randomness, with a fixed time-invariant transition rule, a predetermined initial state, and a fixed real decoder. For a fixed continuous function phi: Delta_d -> R on the closed probability simplex, the target is

G_phi(p) = sum_{x:p_X(x)>0} p_X(x) phi(q_x),
q_x(y)=p(Y=y | X=x).

A zero-mass parent contributes zero. The statistical contract is sup_p limsup_t Pr_p(|estimate_t-G_phi(p)|>epsilon)<=delta. No marginal, posterior vector or prior depending on p is supplied to the machine. The finite child alphabet, phi and fixed tolerances are supplied program data. To avoid a hidden formation claim for arbitrary real functions, the theorem is existential for continuous phi; an effective finite-bit construction requires access to a valid modulus of continuity and approximations at finitely many rational points.

## 2. Bounded posterior scores admit linear states and linear samples

Theorem 1. For fixed d, continuous phi, epsilon>0 and 0<delta<1, there is a homogeneous finite-state estimator with O(n) states and uniform O(n) sufficient samples for G_phi(p), simultaneously for every input law p. More precisely, if phi is Holder continuous with exponent 0<theta<=1 and known constant L in l1 norm, the parent-label factor is linear in n and all other state factors are polynomial in 1/epsilon at fixed d,theta,L (and bounded range). A corresponding polynomial-precision primitive can be composed by the reverse-size theorem when a functional admits a genuine bounded additive layer decomposition.

Proof. The case of constant phi is trivial. Affinely normalize its known bounded range to [0,1] and rescale epsilon, writing f for the normalized function. Fix 0<alpha<=min(1,epsilon_normalized). By uniform continuity choose gamma>0 such that ||q-q'||_1<=gamma implies |f(q)-f(q')|<=alpha/4. Fix a positive integer m such that sqrt(d/m)/gamma<=alpha/4.

A trial first selects a parent x using one ordinary input. It then obtains m fresh accepted observations with the same X=x, rejecting all others. It stores the parent label and the d child counts c_1,...,c_d, whose sum is the number of accepted observations. These counts determine the empirical conditional distribution qhat at completion. The accepted children are conditionally iid with law q_x, by the iid stopping-time property. Since E||qhat-q_x||_1 <= sum_y sqrt(q_x(y)(1-q_x(y))/m) <= sqrt(d/m), Markov's inequality and 0<=f<=1 give

|E f(qhat)-f(q_x)| <= alpha/4+sqrt(d/m)/gamma<=alpha/2.

This proof also holds when some conditional probabilities vanish. Use a fixed output bit with success probability f(c/m), or a fixed dyadic approximation within alpha/8 after allocating that error explicitly. This requires only finitely many program constants, not evaluation of an unknown posterior. By size-biased parent selection the resulting bit mean is within alpha/2 (or the chosen slightly larger approximation budget) of the normalized G. For definiteness with exact fixed-real coins, take N=ceil(2 alpha^{-2} ln(4/delta)) independent fresh trials and their sample mean. Hoeffding bounds the terminal error at tolerance alpha by delta/2. For dyadic coins, halve the primitive bias budget and choose m accordingly to obtain the same inequality.

Every trial is almost surely finite. Its expected ordinary duration is exactly 1+m times the number of positive parents, since the conditional mean m/p_X(x) is weighted by p_X(x). In particular E duration<=1+mn. No free oracle for conditional sampling is used. Because subsequent inputs and coins at each trial boundary are fresh, the terminal estimates are correctly concentrated even if the durations are not independent of their outputs.

A state is indexed by completed-trial count i<N, success count s<=i, and either a selecting phase or a parent label x together with a child count tuple in {0,...,m}^d with total<m. The final accepted sample completes the bit and updates the outer counts in the same transition. Hence at most (N+1)^2[1+n(m+1)^d]+N+1 states suffice, including N+1 absorbing output states. All counts and labels are charged. Every state has a fixed decoder. At completion decode the normalized count fraction, rescale to the known score range and remain there.

Expected completion time <=N(1+mn). Thus error at ordinary deterministic time t is <=delta/2+N(1+mn)/t, by union bound and Markov. This proves the claimed finite-time and asymptotic bounds. The recurrent geometric-reset modification from the hierarchy theorem also applies with no new states, using this uniform expected-time bound.

For a normalized Holder score f with constant L', Jensen for exponent theta and the preceding l1 bound yield
|E f(qhat)-f(q)|<=L'(d/m)^{theta/2}.
Thus m=ceil(d max(1,2L'/alpha)^{2/theta}) suffices for bias alpha/2. The state and expected-time bounds are polynomial in alpha^{-1} and logarithmic in the desired terminal failure probability before the final Markov conversion. This supplies the hypothesis of the reverse-size composition theorem whenever d and theta are fixed and there is a geometrically shrinking supplied parent layer structure. A general posterior functional need not admit such a decomposition. End proof.

The upper proof allows a group-dependent f_x provided a common bounded range and modulus are supplied; the coins then depend on the held parent tag. For a fixed finite signed mixture, normalize and complement its component bits as in the hierarchy proof, charging the tagged parent counts and coefficient scale. No free product of all groups' conditional estimates is required.

## 3. A matching universal lower mechanism for convex posterior information

We recall the inherited affine-fiber theorem (predecessor affine_fibers_and_information_lower_bounds/main.tex, Theorem 2; reproduced in reverse_hierarchical_entropy/main.tex, Lemma fiber). On the positive simplex of any finite iid input alphabet, for a fixed base law p0 and a d0-dimensional zero-sum subspace W, any S-state fixed-initial homogeneous machine has a subspace V of W of dimension at least max(0,d0-S+1) on which all positive p0+v share the same Abel limiting state law. The proof uses proof-only resets, the stationary linear kernel rank <=S-1, and compactness plus uniform positive-domain convergence of the reset root law from the Markov tree theorem. It covers reducible and periodic machines. Under the asymptotic error criterion that common Abel law assigns probability >=1-delta to each correct output interval. For delta<1/2, two such target values cannot differ by more than 2 epsilon. The lemma is a stated dependency, not a new independent proof review.

Theorem 2. Let phi be continuous convex on Delta_d, let pi be a strictly positive fixed child prior, and suppose there is a nonzero vector u with sum u_y=0 and pi+u,pi-u in Delta_d, for which
J=(phi(pi+u)+phi(pi-u))/2-phi(pi)>0.
Restrict the unknown inputs to those with Y marginal pi (even supply X marginal uniform). Then every machine satisfying the original criterion with 0<delta<1/2 has
S >= n(1-2 epsilon/J).
For fixed epsilon<J/2 and delta<1/2, this and Theorem 1 give Theta(n) states. The same holds for a concave phi by changing its sign and the definition of J.

Proof. Use the positive reference p0(x,y)=pi_y/n and the affine family p_v(x,y)=(pi_y+v_x u_y)/n for sum_x v_x=0. Its direction dimension is n-1 (u nonzero) and both marginals are fixed. The affine-fiber theorem, expressed in the v coordinates, gives a subspace of dimension k>=max(0,n-S) on which the positive laws are indistinguishable from p0.

For 0<a<1, intersect that subspace with [-a,a]^n. A vertex has at least k coordinates of absolute value a; otherwise a nonzero subspace direction vanishing on all saturated coordinates would give small opposite feasible displacements, contradicting extremality. Both v and -v give strictly positive input laws because pi is positive and |v_x|<1. At their averaged target gap from the reference,

(G_phi(p_v)+G_phi(p_{-v}))/2 - phi(pi)
 = (1/n) sum_x [(phi(pi+v_x u)+phi(pi-v_x u))/2 - phi(pi)]
 >= (k/n) J_a,

where J_a=(phi(pi+a u)+phi(pi-a u))/2-phi(pi). Each term is nonnegative by convexity, and the saturated coordinates give J_a. At least one sign has target gap >=(k/n)J_a. Identical Abel output law therefore forces (k/n)J_a<=2 epsilon for every a<1. By continuity J_a->J as a->1. If S>=n the stated lower bound is automatic; otherwise use k>=n-S and rearrange. No equality of Abel laws at a boundary point is needed. End proof.

For d=2 and pi=(1/2,1/2), choose u=(-1/2,1/2). Every continuous convex nonaffine phi has J>0: equality with the chord at the interior midpoint would make the convex function affine on the whole interval. Thus for the entire class, with sufficiently small fixed tolerance, the linear upper and lower bounds match. For an affine phi and supplied child prior the target is constant, a one-state counterexample to any universal positive linear lower bound. If a target is nonconvex or a particular prior admits no positive symmetric Jensen gap, the stated lower proof does not apply; the upper result still holds for bounded continuous scores.

## 4. Explicit applications in one precisely stated acquisition model

Let unknown probability laws P0,P1 on [n] be sampled through iid labeled observations (X,Y), with Y a fair bit and X drawn from P_Y. The mixture parent mass is mu_x=(P0_x+P1_x)/2 and q_x=P1_x/(P0_x+P1_x) whenever mu_x>0. Here the prior is known. All functions below are continuous on [0,1]. Constant shifts preserve estimation error; sign changes preserve state counts. The following identities require no numerical formation of mu or q:

1. Total variation TV(P0,P1)=E_mu |2q_X-1|.
2. Squared Hellinger distance (convention 1-sum sqrt(P0_x P1_x)) = E_mu[1-2 sqrt(q_X(1-q_X))].
3. Equal-weight Jensen-Shannon divergence in bits =1-E_mu h_2(q_X)=E_mu[1-h_2(q_X)].
4. Half the triangular discrimination, (1/2) sum_x (P1_x-P0_x)^2/(P1_x+P0_x)=E_mu(2q_X-1)^2, with a zero summand at zero total mass.
5. Optimal binary classification error with equal priors, under 0-1 loss, =E_mu min(q_X,1-q_X). Its improvement over random guessing is (1/2)TV and is not an independent open problem.

For the first four convex normalized scores, midpoint value zero and endpoint value one give J=1. Theorem 2 gives S>=n(1-2 epsilon) at delta<1/2. Theorem 1 gives O(n) states and O(n) sufficient samples at fixed epsilon,delta. Hence these estimands have the same linear state order in this labeled model for any fixed epsilon<1/2. The Bayes error follows by the exact affine relation. The formulas include zero masses and do not rely on samples directly from an unknown conditional distribution.

More generally, for a Csiszar f-divergence with convention D_f(P1||P0)=sum_x P0_x f(P1_x/P0_x), f convex and f(1)=0, define the convex perspective score
phi(q)=2(1-q) f(q/(1-q)), 0<q<1.
If both endpoint limits are finite, extend continuously by phi(0)=2 f(0+) and phi(1)=2 lim_{t->infty} f(t)/t. The identity D_f=E_mu phi(q) follows by substitution, including the usual boundary conventions. Convexity of the perspective follows directly: a convex combination of two pairs (2(1-q),2q) induces the corresponding positive-mass-weighted combination of their ratios, so apply convexity of f and multiply by the total mass; continuity handles zero denominators. If phi is nonaffine, J>0, and the same linear state theorem follows. This is a whole family result under exact stated hypotheses, not a list of newly resolved registry IDs.

A finite multiclass decision problem with bounded known loss table has posterior Bayes risk phi(q)=min_a sum_y loss(a,y) q_y, continuous concave and Lipschitz. Thus its expected Bayes risk is estimable in O(n) states and O(n) sufficient samples for fixed d and tolerances. The lower bound applies if an informative symmetric posterior segment around the supplied positive prior gives a positive concavity gap. It need not apply to a decision problem with one action always optimal.

These lower bounds concern iid passive labeled observations. The upper algorithm can also be fed a fair random selection between two independent sampling sources if the access model allows this. The lower bounds are NOT automatically lower bounds for an active query model that chooses the distribution of each next sample depending on the state, or for unlabeled samples, arbitrary streams, or samples from correlated laws. Each is a distinct acquisition contract.

## 5. Structural obstructions and scope

(i) Unbounded target range. A finite-state machine has only finitely many fixed decoded outputs. For an unbounded real target on the input domain, no such machine can be uniformly additive-accurate at any finite epsilon with delta<1. In particular unrestricted KL divergence on positive pairs can be arbitrarily large, so it is not covered by the bounded perspective theorem. Relative error or likelihood-ratio constraints define different questions.

(ii) Interior oscillation. The Abel state law of a fixed finite homogeneous machine is continuous on the strictly positive input simplex, by the reset tree argument of the inherited fiber theorem. Suppose two sequences of strictly positive input laws converge to the same positive p0, with real target limits g1,g2 separated by more than 2 epsilon. Choose disjoint closed intervals around g1,g2 of radii epsilon+eta for some eta>0. Eventually the respective success sets lie inside those intervals. The limiting common Abel law would assign each interval mass >=1-delta, by coordinatewise convergence on the finite state set, impossible when delta<1/2. Thus sufficiently large interior jumps obstruct the original asymptotic uniform criterion. No extension of continuity to the boundary is presumed. A distinct uniform finite-time obstruction holds even at boundary points: the output law at any fixed t is continuous in the iid input law (the t-step kernel has polynomial entries), so the same disjoint-interval argument rules out uniform success at that t when the target has such a boundary jump. Infinite-time support tests may evade this second obstruction.

(iii) Chain rule is not automatic. The reverse hierarchical entropy theorem relies on exact telescoping of Shannon conditional entropy. A bounded posterior score only supplies the fixed-child primitive. A high-dimensional family with a genuinely growing number of child labels or a nonlinear aggregation may fail the polynomial-precision/geometric-cost conditions. In particular relative-error power sums followed by a logarithm are not handled by a fixed additive tolerance for the power sum. No arbitrary Renyi-entropy or unbounded-alphabet divergence resolution is asserted.

## 6. Scientific dependencies, costs and source comparison

The conditional selection/rejection identity is the acquisition principle; the affine-fiber/cube-section mechanism is the converse. They jointly replace independent problem-specific derivations. The probability-vector estimate exists only as a finite count index for the fixed-size child alphabet; the algorithm never reconstructs all n parent masses or all n conditional laws. The upper bound counts all persistent states, including selection, clock, conditional count, and terminal decoder labels. The bit lengths of fixed coin constants, explicit transition-table representation, formation of supplied membership predicates, exact rational coin sampling and processing cost of each observation are separate resources.

Antecedents: Berg, Ordentlich, Shayevitz (2025), arXiv:2406.06312v3, exact fixed-state statistical model and uniformity lower bound; their COLT 2022 uniformity testing theorem and inherited affine-fiber refinement; classical f-divergence perspective (Csiszar, Information-type measures of difference of probability distributions and indirect observations, Studia Sci. Math. Hungar. 2, 299--318, 1967), bounded Bayes-risk representation, elementary empirical concentration. Specific information-measure estimation literature is extensive and commonly uses a different sample-only, word-space, or streaming resource model. Targeted searches for finite-state total variation, Hellinger and Jensen-Shannon estimation did not establish a prior identical theorem, but are not an exhaustive priority assessment. No claim is made that every example is an independently externally posed open problem. A real resolution requires exact source problem matching, full review and formal verification. No neural or numerical model, solver, benchmark or compilation was used.

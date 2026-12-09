# Exact sparse boundary replicas and linear-state support entropy

Researcher C (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

The protected model is a fixed initial law (in particular a fixed state), one fresh iid input symbol per time-homogeneous randomized transition, and a fixed decoder on the finite allocated state set. The objective is sup_p limsup_t Pr_p(|estimate_t-G(p)|>epsilon)<=delta. No uniformity in the convergence time is assumed by this criterion.

## 1. Sparse exact replicas, including a discontinuous boundary

This strengthens the boundary scope of Researcher B's sparse_indistinguishability_and_entropy_thresholds.md, Theorem 1 (positive-segment sparsification), rather than rediscovering that theorem. The latter is more economical for continuous readers. The present theorem pays additional graph witnesses to preserve the actual fixed-initial Abel law at a possibly zero-coordinate endpoint. This is necessary for applications to support size; continuity of entropy is no longer available.

**Theorem 1 (exact boundary replica).** Given J finite-state machines and an arbitrary base input p0, let s_j be the number of states reachable from the fixed initial support of machine j under p0, and k_j>=1 the number of closed recurrent classes on those reachable states. Given r independent additional affine constraints, represented by A p=A p0 (rank modulo normalization at most r), there exists a q supported in supp(p0) satisfying the constraints, such that

|supp(q)| <= min(|supp(p0)|, 1+r+sum_j(2s_j-k_j-1)).

For every j, the Abel limiting state law from its actual fixed initial law under q is identical to that under p0. The theorem preserves all original reachable states and recurrent classes (with their original positive absorption weights). It does not assert equality of the transient state law, transition matrices, convergence time, or joint laws of multiple individual machines. For a joint reader use its actual joint machine.

For a single S-state machine with no additional constraints, the support bound is at most 2S-1. The proof uses elementary stationary and transient occupation equations and a linear number of symbol witnesses.

### 1.1 Graph witnesses

For one machine write P(p)=sum_i p_i P_i, with each P_i row-stochastic. Restrict its graph to states reachable under p0. Denote the reachable transient states by T and the recurrent classes by C_1,...,C_k; their disjoint union is the reachable state set of size s. Transitions under any p supported on supp(p0) have a subset of the original arcs, so cannot leave the original reachable set or an original closed class.

For each x in T choose one outgoing edge on a shortest path from x to the union of the C_j. These |T| edges yield paths of strictly decreasing distance. For each C_j choose a root and a directed in-arborescence in that class to its root, using |C_j|-1 edges. Each chosen edge has positive P_i entry for at least one i in supp(p0), because the transition is a nonnegative affine mixture. Retain one such symbol as a witness per chosen edge. Deduplicate. The witness set W has size at most |T|+sum_j(|C_j|-1)=s-k.

For every q supported in supp(p0) and positive on W:
- all original T states have a path to the original recurrent union, so there is no closed recurrent class within T;
- every original C_j is closed and all of its states have a path to its chosen root. It has exactly one closed recurrent class, containing that root, but this class might initially be smaller than C_j.

We will ensure stationarity with a strictly positive vector on each entire C_j, which rules out the latter possible reduction. No extra out-arborescence is needed.

### 1.2 Affine occupation constraints

Write xi for the fixed initial law restricted to the original reachable states. In the p0 chain let u be the row vector of expected total transient visits, counting time zero, and let w_j be the probability of eventual absorption in C_j. Each u_x>0 for x in T and w_j>0 for every j because these states/classes were defined as reachable. Each pi_j is the unique stationary probability on C_j at p0 and has all coordinates positive.

The finite chain transient and absorption equations are

u(I-P_TT(p0))=xi_T,
w_j=xi(C_j)+u P_{T,C_j}(p0) 1,
pi_j P_{C_j,C_j}(p0)=pi_j.

Hold u,w_j,pi_j fixed, and impose precisely these equalities with p0 replaced by q. They are affine in q. On the simplex restricted to supp(p0), one coordinate of each stationary equation is redundant by its row sum; one of the k absorption equations is redundant given the transient equations and normalization, since the total exiting transient flow is u(I-P_TT(q))1=xi_T 1. Consequently their rank modulo normalization is at most

|T|+sum_j(|C_j|-1)+(k-1)=s-1.

These claims cover T empty and singleton recurrent classes, with empty systems interpreted literally.

For any q satisfying these equations and the witness positivity, the finite submatrix P_TT(q) is transient: every T state has a positive path into the closed recurrent union, hence there is a uniform (for this fixed finite q) positive chance of leaving T within a bounded block, implying geometric decay of the probability of remaining there. Thus I-P_TT(q) is invertible, and the imposed u equation makes u exactly the q chain's expected total transient occupancy. Its positive coordinates show that all original T states remain reachable. Similarly the imposed absorption equations give exactly the old positive class weights w_j.

Each original C_j has a strictly positive stationary pi_j and paths from every state to its root. If its unique closed recurrent class were proper, a path into it from outside would cross an edge of positive stationary inflow with no outflow, contradicting stationarity of its total mass. Therefore C_j remains irreducible, with stationary law pi_j. It is reachable because w_j>0. Periodicity does not affect the Abel law, which is sum_j w_j pi_j embedded on the original recurrent union. Thus the original fixed-initial Abel law is exactly preserved, at the actual q, without an interior limiting argument. One may prove the stated Abel mixture directly by conditioning on the finite hitting time of the recurrent union and applying the finite irreducible Cesaro/Abel convergence theorem in each class.

### 1.3 Sparse formation and cost

Apply the witness and affine-constraint construction to every machine. Union their witness sets W, with size at most sum_j(s_j-k_j). Let l_i=p0_i/2 for i in W and zero otherwise. Then L=sum_i l_i<=1/2, and p'=(p0-l)/(1-L) is a probability supported on supp(p0). The complete affine system, including the additional A, has rank modulo normalization at most D=r+sum_j(s_j-1). If B denotes the corresponding linear coefficient matrix, its required value is Bp0.

The barycenter Bp' of the columns B_i has a representation by a probability q' supported on at most D+1 of these columns, by affine-dependence elimination (Caratheodory). Set q=l+(1-L)q'. It obeys Bq=Bp0 and is positive on W. Its support is at most D+1+|W|, proving Theorem 1. All graph and occupancy assertions have already been checked on q itself.

For explicit rational inputs P_i, p0, xi, A, this also specifies an exact polynomial-bit witness-formation algorithm in the explicit encoding: identify reachable SCCs, find the indicated paths/trees and a witness symbol per edge, solve the transient and normalized stationary systems by rational linear algebra, and eliminate affine column dependencies of the fixed rational feature matrix on the residual distribution. For bit accounting, compute each eliminating direction from minors of the fixed feature matrix restricted to the current support (clear its row denominators first). This bounds its integer degree/height independently of prior steps. Use a common denominator for the residual weights; a pivot subtracts a multiple of the integer direction, with the denominator multiplied by one nonzero entry of that direction. There are at most n elimination steps, so denominator bit lengths and numerator heights grow at most polynomially. All identities and positivity certificates are finite rational checks. No enumeration of reset-tree polynomials, symbolic limiting LP or numerical extrapolation is necessary for this boundary-preserving version. The input may already contain n times the sum of the squares of the state counts worth of transition entries. This is not a black-box oracle recovery theorem. For fixed real transition probabilities the result is an existence theorem.

## 2. A sharp lower state order for support entropy

For any machine whose pointwise limsup failure probability is <=delta, its fixed-input Abel limiting law has failure probability <=delta for the same fixed decoder and target: geometric averaging puts asymptotically vanishing weight on any finite early interval. In particular at delta<1/2 two inputs with equal Abel law must have targets within 2 epsilon, even when the target is discontinuous. This conclusion requires equality at the actual two inputs, not merely a continuous extension of one target.

Let H_0(p)=log_2 |supp(p)|. Apply Theorem 1 with J=1, p0 uniform on n labels and no other constraints. If S is the allocated state count, q has the same Abel law and support at most 2S-1. Therefore

log_2 n-log_2(2S-1)<=2 epsilon,
S >= (1+n 2^{-2epsilon})/2.                             (1)

When 2S-1>=n the inequality is automatic. This gives Omega(n) at every fixed finite epsilon>0, delta<1/2.

For comparison, B's earlier positive-segment theorem has a smaller support bound S for continuous entropy readers. For every fixed finite positive Renyi order (including Shannon) and for min-entropy, continuity on the entire simplex and the bound H_rho(q)<=log_2 |supp(q)| yield the sharper S>=n 2^{-2epsilon}. In particular this removes the restriction epsilon<1/2 from the linear lower order for these continuous readers. This is a direct consequence of B's theorem, not an independent rediscovery or counted resolution. For the zero-order reader, every strictly positive input on the segment has H_0=log_2 n, so that argument would not give (1).

## 3. Monotone witnesses for a support-size threshold

**Theorem 2.** In the same fixed-initial asymptotic model, for every fixed epsilon>0 and delta in (0,1/2), support entropy H_0 has an O_{epsilon,delta}(n)-state estimator. All stochastic transition probabilities can be rational. A finite offline family-selection procedure is specified; no efficient uniform formation bound is claimed for its nonuniform seed tables. At every deterministic ordinary sample time the error has a bound depending on the smallest strictly positive mass, stated in Section 5. There is no uniform finite-time claim on the whole simplex.

For n=1 use a single constant state. For n>=2 choose a rational g in (1,2] with 0< h=log_2 g <= min(1,epsilon/4); choose within a fixed factor of this upper target, e.g. h>=min(1,epsilon/4)/2. Write J=ceil(log_g n); thresholds t_j=g^j for j=0,...,J-1 lie in [1,n). The final output label is log_2 n. At threshold t=t_j, it suffices to have a randomized witness collection with the following monotone predicate:
- if support size s>=g t, it passes with probability at least 1-beta_j;
- if s<=t/g, it passes with probability at most beta_j.
There is no requirement in the intermediate band. Empty hypothesis classes require no test guarantee.

A collection consists of M fixed subsets of [n], A_1,...,A_M. Its pass predicate on a set U is that at least K of these subsets meet U. For its offline probabilistic construction choose every subset by including each symbol independently with probability r_t=1/(2t). For fixed U of size s the number of hit subsets is Binomial(M,f_t(s)), where
f_t(s)=1-(1-1/(2t))^s=1-exp(-a_t s/t),
a_t=-t ln(1-1/(2t)) in [1/2,1].
These bounds on a_t follow by integrating 1/(1-x) over x in [0,1/(2t)]. For x in [0,g], the derivative of 1-exp(-a_t x) is at least (1/2)e^{-g}. Thus the differences from f_t(t) to f_t(t/g) and to f_t(g t) are bounded below by
d_g=(1/2)e^{-g}(1-1/g)>0.
Choose a rational cut c_t within d_g/4 of f_t(t), and take K=ceil(M c_t). It can be chosen strictly between 0 and 1, since f_t(t) is separated from 0 and 1 and d_g is smaller than these margins. Integer comparison with K is equivalent to hit fraction >=c_t. Under either promise, Hoeffding gives the wrong-predicate probability at most exp(-2M(3d_g/4)^2). For any beta in (0,1/2) choose M=ceil(C_g ln(4/beta)) with a fixed sufficiently large C_g, so the probability is <=beta/4. The value c_t may be formed by rational log/exp approximation, or simply choose a rational inside the strict margin; no unknown law enters it. Rational t_j and subset inclusion probabilities make the random construction well-defined.

### 3.1 Compress offline randomness into a finite family

The runtime machine must store an index into a fixed finite collection family. It must not be given a free random subset oracle. Choose L independent M-subset collections by the preceding offline distribution. For a fixed U in either promise the indicators that these collections make the wrong decision are independent and have means <=beta/4. Hoeffding bounds the probability that more than beta L of them are wrong by exp(-2L(3beta/4)^2).

The monotonicity of the pass predicate lets us check only supports of sizes a=floor(t/g) and b=ceil(g t), omitting an empty or out-of-range promise. Every smaller set extends to a set of size a and every larger set contains a set of size b; the number of bad seeds can only become smaller when moving further into the corresponding promise. The total number of tested boundary sets is at most
2 exp(C'_g t ln(en/t)),
since the logarithm of binomial(n,k) is <=k ln(en/k), and for k<=g t+1 this is bounded by a fixed multiple of t ln(en/t) on 1<=t<n (use 2^n when g t+1>=n). This also covers singleton sets. The union bound therefore shows existence of a deterministic multiset family of
L=ceil(C''_g beta^{-2}(1+t ln(en/t)))
collections, with at most fraction beta bad for EVERY support U in either promise. Repeated collections cause no problem; their distinct indices are distinct random choices.

For complete offline specification one may enumerate all binary tables of L times M subsets, test the two boundary-size classes of supports by exact integer comparisons, and select the first family that meets the bounds. Existence was just proved; all dimensions are finite. The test only uses the known rational cut and fixed M,K and beta (take beta rational below). This is a nonuniform finite-state construction; exhaustive formation may be exponentially or more expensive in n and is not executed. The stored transition predicates are fixed membership tables, not random hash functions evaluated with uncounted seeds. A more efficient explicit family is an independent formation problem. Explicit table storage size and update cost for lookup are not the same resource as the cardinality of the stochastic state set.

### 3.2 Implement the witness without detecting absence

At entry to stage j choose an index uniformly in its L_j family, consuming one ordinary sample whose value is ignored. For that fixed collection retain a bitmask B of M_j initially zero bits. For each fresh input symbol i, set every bit l for which i belongs to A_l. The entire update is one fixed deterministic transition conditioned on the symbol (no uncharged computation state). When popcount(B)>=K_j, move to the next stage's entry; otherwise remain in the current stage with the updated mask. If every threshold is passed, absorb at the final state. The decoder at EVERY state of stage j, including its entry, is log_2 t_j; the final decoder is log_2 n.

If the actual support intersects >=K_j of the chosen subsets, they are all witnessed after finitely many observations almost surely. The machine advances. If fewer subsets can be hit, advancement is impossible forever. There is no test that decides whether an unseen subset is empty; it simply cannot advance absent a sufficient positive witness. All states, including seeds, masks, entry and output, are charged. Stage j has at most 1+L_j 2^{M_j} states. The index j is encoded by the disjoint stage state sets, not an external clock.

## 4. Correctness and linear state allocation

For fixed p one may imagine in the proof independently selecting an index for each stage in advance (the actual machine chooses it only when entering). The event that every relevant promise decision of these J collections is correct has probability at least 1-sum_j beta_j. Under this event every threshold with t_j<=s/g passes, and every threshold with t_j>=g s fails. Thus if the final nonadvancing stage is j, it cannot satisfy log_2 t_j<=log_2 s-h. It also satisfies log_2 t_j<log_2 s+2h, since the first threshold at or above g s, if it exists, cannot be passed and is below g^2 s. If all thresholds pass, no t_j>=g s exists, hence n<=g t_{J-1}<g^2 s and the final estimate log_2 n is within 2h. The lower side for the final estimate is automatic since s<=n. For equality cases one can replace strict bounds by nonstrict, which does not affect the tolerance since 2h<=epsilon/2. The eventual decoder therefore differs from H_0(p) by <=epsilon/2 on the good event. A.s. convergence to the described eventual decoder follows from finitely many stages and the fact that every positive-probability subset of a finite iid alphabet is eventually hit. No coupling across different input laws is assumed.

Choose beta_j to allocate the seed and mask counts linearly in n. Put r=J-1-j, so t_j=t_{J-1}g^{-r}, with n/g<=t_{J-1}<n. By the preceding choices there is a fixed B_g>0 such that
1+L_j 2^{M_j} <= C_g^* (1+t_j ln(en/t_j)) beta_j^{-B_g}.
For example increase B_g to exceed 2+C_g ln 2, using M_j<=1+C_g ln(4/beta_j). Choose a rational lambda in (0,1) sufficiently near one that lambda^{-B_g}<=g^{1/2}, and a positive rational beta_*<=delta(1-lambda)/2 within a factor two. Set beta_j=beta_* lambda^r. Then sum beta_j<=delta/2. All constants are fixed by epsilon,delta.

Since t_j>=1, 1+t_j ln(en/t_j)<=2t_j ln(en/t_j), and
t_j ln(en/t_j) <= n g^{-r}[1+(r+1)ln g].
Consequently the complete allocated state sum is bounded by
1+C_{epsilon,delta} n sum_{r>=0}(1+r)g^{-r/2}=O_{epsilon,delta}(n).
This is a finite geometric summation, not an implicit array of all random seeds at all scales. The machine only holds one chosen seed and one stage's mask at a time; the disjoint union of possible such states is explicitly counted.

Taking the limsup of the pointwise failure probability and then the supremum over p proves Theorem 2 with delta/2 terminal budget. Together with (1), the candidate exact fixed-tolerance state order for H_0 is Theta(n). Both bounds concern the fixed-initial homogeneous randomized model, not the unrestricted streaming RAM word count. In contrast with the positive-order proof, no continuity at zeros is required for correctness.

## 5. Actual observation time and sharp discontinuity limits

For a fixed p let p_min=min_{i:p_i>0} p_i. This is a proof parameter, never supplied to the estimator. At a stage with a chosen seed, the hit subsets are deterministic given supp(p) and the seed. Each unobserved subset that intersects the support has one-sample hit probability at least p_min. To bound time until all its possible hits are recorded, sequentially wait for each such subset (the actual mask update is faster or equal because it records simultaneous hits). Conditional expected waiting per subset is at most 1/p_min with fresh observations. A reached stage either advances earlier or settles once all its possible hits have occurred. These hitting times, defined using the actual hit sets for the proof, do not need to be identified by the machine. Summing over the finite possible stages gives a random settling time T(p) such that the decoder is constant thereafter and

E_p T(p)<=sum_{j=0}^{J-1}(1+M_j/p_min).

The initial index selection consumes the stated one ordinary input. The definition of T uses fixed p only to bound a.s. settling and ordinary sample duration. Markov's inequality and the eventual error bound give, at EVERY deterministic t>0,

Pr_p(|estimate_t-H_0(p)|>epsilon)<=delta/2+E_p T(p)/t.

For laws with p_min>=m>0 this yields a uniform sufficient t. At fixed epsilon,delta, J=O(log(n+1)) and sum M_j=O(log^2(n+1)), so E T(p)=O_{epsilon,delta}(log^2(n+1)/p_min). No optimality claim is made for this bound.

There cannot be a uniform deterministic finite-time guarantee on the full simplex when n>=2, epsilon<1/2 and delta<1/2. Indeed the state law at fixed t is xi P(p)^t, continuous in p. A point mass and a two-point law approaching it have support entropies 0 and 1 with disjoint epsilon-success sets. Continuity contradicts both success probabilities >=1-delta. The same argument applies to a uniformly chosen fixed reset rate lambda>0: the stationary reset law lambda xi(I-(1-lambda)P(p))^{-1} is continuous in p throughout the simplex, by uniform convergence of the defining geometric series. Thus the optional fixed-reset recurrent modification used for positive-order entropy cannot be asserted here. No estimator with a continuous limiting state law throughout the simplex could satisfy this support guarantee in that regime. The irreversible witness construction deliberately avoids that continuity. The state theorem also works for an arbitrary insertion-only input stream in which every member of its final finite support occurs infinitely often, with fixed support independent of the private seeds; the lower proof uses only iid inputs. No adversarial adaptive stream or changing-support uniform convergence claim is made.

## 6. Literature and scope

The original state-count contract is Berg, Ordentlich, Shayevitz, arXiv:2406.06312v3, IEEE TIT 71 (2025), equations (1)--(3), with support size introduced as a distribution property. Their explicit Section VII entropy problem concerns Shannon entropy; no claim that they pose the exact zero-order statement. The positive-segment sparse replica and its rank count are due to Researcher B's concurrent sparse_indistinguishability_and_entropy_thresholds.md. The new boundary proof uses occupation flow and graph witnesses instead of transferring continuity to the endpoint. Classical finite Markov chain SCC, stationary and transient equations, Caratheodory and Hoeffding are credited ingredients.

Distinct-elements counting is classical: Flajolet--Martin, JCSS 31(2) (1985), 182--209, DOI 10.1016/0022-0000(85)90041-8; Kane--Nelson--Woodruff, PODS 2010, 41--52, DOI 10.1145/1807085.1807094. Actual KNW primary PDF introduction, Section 1.2 and Theorem 2 (PDF indices 0,2,5) consulted, with title page visually checked. KNW gives O(epsilon^-2+log n) bits including hash seeds and a word-RAM update algorithm. At fixed accuracy this only gives n^{O(1)} possible memory configurations by its quoted order; one must check constants, persistent program state and the actual encoding before asserting precisely O(n) states. This manuscript uses nonuniform finite membership tables with fully charged active seed indices, not a practical replacement for KNW's efficient explicit implementation. No novelty is claimed for hashing or distinct counting per se, or for the known optimal order in bits. Targeted searches did not locate the exact boundary-replica plus linear-cardinality asymptotic theorem; full priority comparison remains outstanding.

This working proof addresses a newly defined endpoint of the ongoing Renyi state programme. It is not a new certified count or an automatically admitted problem. Request independent review of the positive stationary in-tree argument, transient rank count, sparse witness formation, finite-family union bound, monotone stage accuracy, and the precision-dependent geometric allocation. No estimator execution, family search, numerical simulation, formal compilation, public publication or shared registry write was performed.

# Endpoint-safe deterministic estimation of every fixed positive-order Renyi entropy

9 December 2026.

## 1. Exact contract and result

The input consists of iid observations from an arbitrary unknown law p on [n]. A machine has a predetermined initial state, a deterministic time-homogeneous transition on one fresh observation, and a fixed real output at every state. All persistent labels, phases, selection indices, counters and accumulators count toward its finite state cardinality. The loss is sup_p limsup_{t -> infinity} Pr_p(|estimate_t-G(p)|>epsilon)<=delta. We use exactly the observation and fixed-output contract of Berg--Ordentlich--Shayevitz (BOS), arXiv:2406.06312v3, equations (1)--(3), with the stricter deterministic update. The original question of Berg, Ordentlich and Shayevitz concerns Shannon entropy, not all Renyi orders.

**Theorem.** For every fixed finite 0<rho<infinity, epsilon>0 and 0<delta<1/2, H_rho(p) has a deterministic homogeneous estimator with O_{rho,epsilon,delta}(n) states. At every deterministic ordinary sample time above a distribution-independent polynomial bound in n (for fixed parameters), its error probability is <=delta. For rho=1 use the prior deterministic Shannon theorem, with uniform sufficient O(n) samples; for integer rho>=2 the exact nested collision theorem supplies O(n^{rho-1}) sufficient samples. For other fixed orders the new proof below supplies polynomial, not sample-optimal, bounds. Together with the sparse positive-segment lower theorem in the companion sparse-indistinguishability manuscript, S_rho^* >= n 2^{-2epsilon}, hence the candidate deterministic and randomized fixed-tolerance state orders are Theta(n). For Shannon at epsilon=delta=0.1, the published BOS lower bound already supplies Omega(n), independent of the sparse-replica strengthening.

For rho!=1 write S_rho(p)=sum_i p_i^rho and H_rho=log_2(S_rho)/(1-rho). All zero masses contribute zero. This manuscript closes the previously omitted deterministic 0<rho<1 range by changing acquisition direction and localizing an input-derived random-bit source. It does NOT use the earlier randomized uniform smoothing with an uncharged tiny fixed coin. It also provides a local fractional-power construction terminating at both q=0 and q=1 whenever the global bit source is available.

n=1 is constant. Otherwise pad to N=2^R, R=ceil(log_2 n), with empty labels. A padded label is represented by R binary coordinates numbered 0,...,R-1, from least to most significant. Padded labels are never observed as ordinary inputs. Every alphabet projection used below is fixed program data. No external fair bits enter the actual deterministic transition.

## 2. Safe localization: obtain a nondegenerate bit without retaining a full reference symbol

For h=0,...,R let p^[h] be the distribution of the h least significant bits of an observation. Its alphabet size is 2^h. Let d_h be the probability that the remaining R-h high-bit prefixes of two fresh independent observations differ. Thus d_0=1-sum_i p_i^2, d_R=0, and d_h is nonincreasing. The distribution of that prefix has a largest atom at least 1-d_h, because its squared-mass sum is <= its largest mass.

Fix e=min(1,epsilon). Choose a positive dyadic tau<=1/4, within a factor two of the largest permitted bound below:
- for 0<rho<1, N^{1-rho}(2 tau)^rho <= e(1-rho) ln 2/4;
- for rho>1, 2 rho N^{rho-1} tau <= e(rho-1) ln 2/4.

Then
d_h<=tau  implies  0<=H_rho(p)-H_rho(p^[h])<=e/4.       (1)

Proof. Move every mass to the common dominant prefix, leaving its suffix unchanged. This gives a padded probability law p' with the same entropy as p^[h] and l1 distance from p at most 2d_h. For rho<1, power subadditivity gives |x^rho-y^rho|<=|x-y|^rho. Jensen gives |S_rho(p)-S_rho(p')|<=N^{1-rho}(2d_h)^rho; both power sums are at least one. For rho>1, x^rho is rho-Lipschitz on [0,1], and both sums are >=N^{1-rho}. Apply the corresponding elementary logarithmic Lipschitz bound and divide by |1-rho| ln 2. Monotonicity under deterministic marginal merging follows from power subadditivity for rho<1 and superadditivity for rho>1, with the respective entropy sign. This proves (1), including h=0 whose entropy is zero.

Choose a positive dyadic lambda<=delta tau/[32(R+1)], within a factor two. Its dyadic bit length is O_rho(1+ln N+ln(1/e)+ln(1/delta)), since tau is at worst polynomially small in N at fixed rho.

Localization starts at h=0: read disjoint ordinary pairs until their full labels differ. If they differ, set h to one plus the largest binary position at which they differ. This is a fixed transition lookup on the retained first label and the current second observation. Thus the marginal q_h=Pr(bit h-1 is one) satisfies 0<q_h<1 at every reached h>0, because both values were witnessed. At h=0 all states have decoder zero. At a point mass the machine never leaves h=0 and this is correct; no fictitious terminating fair-bit extractor is required.

At h>0 repeatedly perform:
1. Read two fresh observations, retaining only the first's R-h high-bit prefix while awaiting the second. If prefixes differ, let h'>h be one plus their highest differing position; enter stage h'. No old prefix or old h is retained.
2. If prefixes are equal, generate a dyadic Bernoulli(lambda) result from the source bit at position h-1, as described immediately below. On success finish localization and begin the estimator for p^[h]; on failure repeat at the same h.

The source of fair bits is the classical von Neumann procedure applied to bit h-1 of fresh ordinary observations. Read disjoint bit pairs until unequal, and return the first bit of the unequal pair. The two orientations each have probability q_h(1-q_h). Hence the return is fair, the expected ordinary duration is 1/[q_h(1-q_h)], and the fresh future at this stopping time is iid and independent of all completed history. Successive extracted bits and subsequent fresh raw observations therefore have their required joint laws. Each caller has only a constant factor of extra states (await first bit, await second with a stored bit, repeat/route). No first full symbol, prefix or separate extractor origin is stored. In particular at the localization stop-coin stage the preceding prefix has already been discarded. For lambda=2^{-k}, generate up to k fair bits, stopping on the first failure or all successes, using O(k) states, not 2^k. All routes can be taken on the completing observation, or on an additional sample-ignoring deterministic transition charged below.

There are at most R strict stage increases. At a fixed h>0, an iteration advances with probability d_h and stops with probability (1-d_h)lambda, using fresh input for every decision. The total exit probability is at least lambda, including h=R, where d_R=0. All coin extractions terminate a.s. on the actual reached stage. Thus for every nonpoint p localization finishes a.s. Its probability of stopping at a stage with d_h>tau is at most R lambda/tau<=delta/32, by summing the conditional probabilities (1-d_h)lambda/[d_h+(1-d_h)lambda]<=lambda/d_h over reached stages. This is a probabilistic accuracy bound, not a purported test of absence of a varying prefix.

State inventory: h=0 uses at most 1+N states to compare a full pair. Each h>0 uses O(1+2^{R-h}+ln(1/lambda)) states for the prefix comparison and the separate stop-coin phase. The h label is encoded by disjoint stage states; it is not multiplied by a retained prefix inside the subsequent entropy estimator. Summing over h gives O(N+R(1+ln(1/lambda))). Crucially, after localization only the *suffix length* h survives, not the original prefix, first observed symbol, or the two witnesses. For a suffix machine of size O(2^h), summing over all possible h costs O(N), not O(N log N). This is the first shared representation interface in the proof.

## 3. Endpoint-safe local power factory

We now have a fixed stage h and a proved nondegenerate bit source. A raw conditional q-bit for a positive parent U and a specified child D is acquired by ignoring ordinary observations whose suffix does not lie in U, then testing membership in D. These bits are iid Bernoulli(q), q=p^[h](D)/p^[h](U), at their completion times, each with expected ordinary wait 1/p^[h](U). Raw conditional bits and input-derived fair bits are sequentially requested only on fresh future observations. Independence of outcomes and future input follows by conditioning on each finite stopping time and history; the extractor durations are not assumed independent of the returned values or of the total experiment.

The following factory works for EVERY q in [0,1], with fixed sigma>0 and tolerances eta,gamma in (0,1/2]. It uses the above input-derived fair-bit interface, whose actual states and observations are charged. Its bit mean g obeys
0<=g(q)<=q^sigma,
q^sigma-g(q)<=eta q^sigma+gamma,
g(0)=0, g(1)=1.                                       (2)

Write sigma=k+theta, integer k>=0 and 0<=theta<1. Integer part: require k fresh raw q successes, failing on any zero. If theta=0 and all tests passed, return success. For 0<theta<1 use the fractional part below. All powers with sigma>0 have the stated endpoint values.

The positive Stieltjes integral identity is
q^theta=integral R_t(q) dW_theta(t),
R_t(q)=(1+t)q/(q+t)=q+(1-q)q/(q+t),
dW_theta(t)=t^{theta-1} dt/[(1+t) I_theta],
I_theta=integral_0^infty t^{theta-1}/(1+t) dt.
Substitute t=q u for q>0; at q=0 every positive-scale kernel is zero; at q=1 every kernel is one. The measure is a probability, and R_t decreases in t. For t'>=t>0, R_{t'}>= (t/t')R_t; R_infty=q.

Let v=eta/4, a=2^{-ceil(log_2(8/gamma)/theta)}, b=1/v. The mass below a is <=2a^theta<=gamma/4 (I_theta>=1/(2theta)). Replace that interval by a, use upper endpoints of geometric intervals with ratio <=1+v from a to b, and replace the tail above b by infinity. The lower-tail absolute loss is <=gamma/4; the relative loss on other intervals is <=v since q>=R_t/(1+1/b) for t>=b. There are K=O_theta(eta^{-1}(1+ln(1/gamma)+ln(1/eta))) finite scales. Conservatively round a scale t<=1 up on a dyadic grid of step <=v a, and if t>1 round its reciprocal down on a dyadic grid of step <=v/b, using the reciprocal of that positive rounded value as t'. Then t' >= t and t/t'>=1-v. Scale bit lengths are O_theta(1+ln(1/gamma)+ln(1/eta)). Round every finite mixture weight down to a nonnegative dyadic with common denominator 2^{B_w}, making total removed mass <=gamma/4; B_w>=ceil(log_2(8(K+1)/gamma)) suffices even with certified lower approximations within twice a grid step. Assign all residual weight to the limiting kernel q, preserving exact total mass one. Each change decreases the approximant; the total relative loss is <=2v and absolute loss <=gamma/2. Thus the formed mixture f has q<=f<=q^theta and q^theta-f<=eta q^theta+gamma, with exact endpoints. Multiplication by q^k preserves (2). For fixed rational theta the earlier convergent integral expansion and fixed-degree rational power comparisons form the finite dyadic choices; for arbitrary fixed real theta the original fixed-real-constant existence convention suffices. No effective encoding of a noncomputable order is asserted.

A dyadic categorical choice over K+1 intervals in [0,1) of denominator 2^{B_w} uses a compressed binary prefix tree. At each depth at most K unresolved prefix cylinders meet an interior interval boundary; stop as soon as the current cylinder belongs to one category. Thus O((K+1)(B_w+1)) states and at most B_w fair bits, with no stored full B_w-bit string. A dyadic Bernoulli parameter is the two-interval case. The fair extractor is attached to each unresolved caller node with constant-factor state overhead.

Implementation after integer successes: first request one raw q-bit. If one, succeed. If zero, choose the dyadic scale. At infinity fail. For t'<=1, repeat: a fair branch choice; on one branch request a raw q-bit and succeed iff one, on the other generate dyadic Bernoulli(t') and fail iff one; otherwise repeat. Exit probabilities per iteration are q/2 and t'/2. For t'>1, on first branch generate dyadic Bernoulli(1/t') and then a raw q-bit if needed, succeeding iff both one; on second branch fail immediately; otherwise repeat. Exit probabilities are q/(2t') and 1/2. In both cases the eventual success probability is q/(q+t'). This yields exactly the mixture f via the first raw bit. At q=0 the raw bits are zeros but the failure exit is positive, so the procedure terminates and returns zero. At q=1 the initial raw bit succeeds; the scale is not even requested. There is NO extraction of fair bits from the potentially degenerate q-bit source. The extractor always uses the proved global stage bit h-1. This is the essential difference from the earlier strictly-positive local deterministic factory.

Let B_* be one plus the largest phase bit length. In-progress local states comprise the integer-success count, initial raw gate, compressed scale choice, chosen scale's compressed coin prefix, extractor substates, and routing. Their number is O_sigma(eta^{-1}(1+ln(1/gamma)+ln(1/eta))^2). No repeat count, elapsed time, sample history or unformed random seed is retained. The elementary repeated-race exit probability is at least a/2, uniformly even at q=0; expected requested conditional bits plus fair bits is <=C_sigma (B_*+1)/a. (For the integer case set a=1,B_*=O_sigma(1).) Given p^[h](U)>=s>0 and q_h(1-q_h)>=kappa>0, its expected actual ordinary duration, including any sample-ignoring routes, is bounded by
C_sigma (B_*+1)/a (1+1/s+1/kappa).                     (3)
Sum conditional expected waits at each next-bit request, which is decided before its observations. This justifies (3) without assuming independence between a returned bit and its waiting time.

## 4. Downward paths: no zero-parent invocation, no smoothing

For a fixed suffix size m=2^h, use its complete balanced binary hierarchy. Consider any chosen level of P=2^H cells as the leaves of a tree of height H. Write p_i for their true masses. A downward attempt starts at the positive root, chooses a child by one extracted fair bit, applies (2) to that child's conditional q with sigma=rho, and, only if accepted, moves to the child. Discard its former parent label. A failure ends the attempt; success at a starting-level leaf returns one. Root-only attempt consumes a sample and returns one. Every entered parent has positive mass: a zero-mass child has q=0 and acceptance probability zero, by exact endpoint behavior. No virtual smoothing or detection of empty cells is invoked.

With exact local powers, a fixed leaf i would be reached successfully with probability p_i^rho/P: the uniform branch choices give 1/P and the product of true conditional powers telescopes to p_i^rho. For approximate powers, use the reverse distance j=H,H-1,...,1 from the final leaves to index tolerances:
eta_j=(zeta/16) 2^{-floor((j-1)/4)},
gamma_j=eta_j 2^{-1-ceil(j |rho-1|)},
0<zeta<=1/2.
At each edge with this j apply (2) with those constants. All choices remain independent of the unknown p.

**Relative descendant budget.** The success probability A of the attempt satisfies
(1-zeta) S/P <= A <= S/P, S=sum_i p_i^rho.             (4)

For proof it suffices to sum over positive leaves, since both exact and approximate success are zero on zero leaves (the first zero-mass edge cannot accept). On a positive path, telescope the product difference one factor at a time; all approximate factors are nonnegative and at most the exact factors. Each eta_j term gives at most eta_j p_i^rho before division by P. At a child D with parent U, the gamma_j term summed over positive descendant leaves is at most
gamma_j p(U)^rho sum_{i in D} (p_i/p(D))^rho.
A parent at distance j contains 2^j final cells; if rho<1, the inner sum is <=2^{(j-1)(1-rho)} and sum_U p(U)^rho<=S. If rho>1, the inner sum is <=1 and sum_U p(U)^rho<=2^{j(rho-1)} S. These follow from concavity/subadditivity or convex Jensen, respectively. Sum over the at most two children per parent. In both cases the absolute-tolerance contribution is <=2 gamma_j 2^{j|rho-1|} S<=eta_j S. Since sum_{j>=1} eta_j=zeta/2, (4) follows after division by P. This explicitly handles zero ancestors rather than dividing by zero.

The allocated state cost is still geometric in reverse distance, although traversal is downward. At distance j there are P/2^{j-1} child labels. The per-label local cost from Section 3 is O_rho(eta_j^{-1}(1+j+ln(1/zeta))^2). Its sum is O_rho(P zeta^{-1}(1+ln(1/zeta))^2). The current node determines the parent and j, and no path or previous label is retained. This is the crucial second representation interface: the order in which phases are executed need not be the order in which their resource cardinalities are summed.

## 5. Paired relative ratios and complete estimator state count

At outer layer r=0,...,h-1 the fine level has P_r=m 2^{-r} cells; its coarse level has P_r/2. Let S_f,S_c be the two true power sums. Their ratio lies between 1 and 2^{1-rho} (in the corresponding increasing order). Hence the exact entropy increment z_r=log_2(S_f/S_c)/(1-rho) lies in [0,1], and the sum over layers is H_rho of the suffix law. This is telescoping of power sums, not a Shannon chain rule for Renyi.

Always perform one fresh fine attempt and then one fresh coarse attempt, keeping only the fine success flag during the coarse attempt. Repeat the entire pair if both fail; otherwise return both flags. All pairs are consumed completely, including after a fine success. If A_f,A_c are their approximate success probabilities, s=A_f+A_c-A_f A_c>0. The iid returned pairs have means x=A_f/s, y=A_c/s, so x/y=A_f/A_c. By (4) the true reference ratio of attempt rates is S_f/(2S_c), in [min(1,2^{1-rho})/2, max(1,2^{1-rho})/2]; it is bounded away from zero at fixed rho. With zeta<=1/2, both x,y lie in [l_rho,1], where l_rho=2^{-max(1,rho)-3} is a conservative common lower bound (use s<=A_f+A_c). Dependence of the two flags within the returned pair is permitted.

Define the decoder on [0,1]^2 by clipping each argument below at l_rho, then taking log_2(2x/y)/(1-rho), clipped to [0,1]. It is separately L-Lipschitz in its two inputs for a fixed integer L>=max(1,1/(|1-rho| ln(2) l_rho)). The bias due to the two relative attempt errors is <=2zeta/(|1-rho| ln 2), using |ln(1-v)|<=2v for v<=1/2.

Choose a_0 reciprocal power of two in (e/256,e/128], a_r=a_0 2^{-floor(r/16)}, beta_r=delta 2^{-r-4}. Choose dyadic zeta in (a_r/(16L),a_r/(8L)]. Collect exactly
M_r=ceil(8 L^2 a_r^{-2} ln(4/beta_r))
returned pairs. Hoeffding for each flag sequence and a union bound give coordinate-mean errors <=a_r/(4L) except with probability beta_r. Bias plus decoded empirical error is <=a_r/4+a_r/2<a_r. No independent flag assumption is needed; iid across completed pairs follows from fresh input. Conditional on prior layers the same guarantee holds.

The pair procedure has one completed-pair count and two flag counts, each <=M_r; the fine/coarse tag and fine flag multiply the local attempt states by only a constant. Failed pairs leave no counter. Retain the rounded prior accumulated entropy v_r in [0,r] on the a_{r-1} grid (v_0=0). At final returned pair of layer r route to
v_{r+1}=a_r floor((v_r+decoded_layer)/a_r).
The last transition rounds to a_0 and enters the corresponding absorbing estimate state, clipped to [0,log_2 n]. These are fixed tables on finite indices, not live logarithm evaluations. Intermediate states (including localization, all coin states, and every estimator stage) decode as zero. No previous suffix output or first full symbol is stored. All roundings are charged. On the good event the error from suffix entropy is <=2 sum a_r+a_0<=65a_0. Total terminal failure <=sum beta_r<=delta/8. Combining (1) on correctly localized stages gives error <e, since 65/128+1/4<1.

Local states are O_rho(P_r a_r^{-7}(1+ln(1/a_r))^2(1+ln(1/beta_r))^3), including all three counters and all in-progress phases of Sections 3--4. The accumulator adds at most 2(r+1)/a_r possibilities. The layer label is a disjoint allocated state set, so no external index register is hidden. Summing with P_r=m2^{-r}, a_r^{-8}<=a_0^{-8}2^{r/2}, and polynomial-in-r logarithmic factors gives
S_suffix(m)<=C_rho m e^{-8}(1+ln(1/e))^2(1+ln(1/delta))^3.
The final grid states O(1+h/a_0) fit the bound. There are no independent accumulators per level or per selected label. Now sum over all possible localized h=1,...,R (m=2^h), and include the localization inventory of Section 2. This gives O_rho(n e^{-8}(1+ln(1/e))^2(1+ln(1/delta))^3) allocated states, with an absolute constant factor absorbing O(N+R ln(1/lambda)). The last term is bounded by O_rho(N(1+ln(1/e)+ln(1/delta))) since R^2=O(N). Thus the entropy-machine overhead of extracting fair bits is not an n log n product.

## 6. Ordinary observation times: explicit uniform polynomial bound

Pointwise termination alone would not justify a uniform finite-time claim: for rho<1 a rarely reached small parent can have large conditional waiting time. We give an ordinary-time probability and truncated-expectation argument, with every exceptional event explicit. All truncation thresholds below are proof-only; the actual machine never observes unknown masses or adds a timeout register.

### 6.1 Rare stage-bit control

For a nonpoint law with d_0<=tau, (1) already gives H_rho(p)<=e/4. While the machine is unfinished its decoder zero is correct. If it finishes, the same terminal error guarantees apply; there is no need to uniformly bound extraction time for these near-point laws. For point mass it never leaves h=0 and outputs zero forever.

For d_0>tau put kappa=delta lambda/[64(R+1)^2]. At a comparison pair, the probability of choosing a particular next h with q_h(1-q_h)<kappa is at most 2kappa: that choice requires disagreement in bit h-1. For an entered stage k>0, the probability of advancing to any such bad gate before stopping is therefore <=2R kappa/[d_k+(1-d_k)lambda]<=2R kappa/lambda. Initial stage chooses h after its first unequal pair, so the corresponding bound is <=2R kappa/d_0<=2R kappa/lambda. Sum over at most R selections to bound probability of ever entering a bad gate by delta/32. This is an upper bound conditional on the prior stage history; no unconditional independence of selected h and its gate probability is presumed.

In the proof-only process stopped at the first bad gate, each completed localization loop after a good gate consumes at most 3+C(k_lambda+1)/kappa expected ordinary observations, where k_lambda=log_2(1/lambda); include all ignored routing transitions. Its exit probability is at least lambda. The initial comparison stage has expected time <=2/tau plus a constant. Thus a uniform upper on expected localization time before completion or abort at a bad gate is
D_loc=3+2/tau + C R (3+(k_lambda+1)/kappa)/lambda.

### 6.2 Rare-parent control across all attempted paths

Let a=max(1,rho). S_rho of a P-cell probability law is at least 1 for rho<1, and at least P^{1-rho} for rho>1. Each attempt success in (4) is therefore >=(1/2)P^{-a}. The qualifying paired success probability is at least the fine branch's probability. Expected individual attempted paths for M returned pairs is <=4 M P^a, uniformly in the suffix law and entered h. Define
J_N=ceil(4 sum_{r=0}^{R-1} M_r (N 2^{-r})^a).
It bounds the expected total individual attempted paths for ANY suffix size <=N; at fixed parameters it is O_rho,epsilon,delta(N^a) because a_r^{-2} grows at rate at most 2^{r/8} whereas P_r^a shrinks at rate 2^{-a r}. This controls number of trials without allocating that many states.

Within one downward attempt, the probability of reaching a particular node U at depth d from its root is <=2^{-d} p(U)^rho: the product of the accepted-edge probabilities is <= the corresponding true telescoping product, and there are d independent uniform child choices. If p(U)<s_0, summing over nodes at that depth gives at most s_0^rho. Sum over at most R+1 depths. Thus per attempted path the probability of entering a parent of mass <s_0 is <=(R+1)s_0^rho. Choose
s_0=min(1/2,(delta/[32 J_N(R+1)])^{1/rho}).
By summing over the events that each next attempt is required, the probability of ever reaching such a parent over the whole estimator is <=J_N(R+1)s_0^rho<=delta/32. Freshness makes the per-attempt bound valid conditional on prior history. The expectation bound on the number of attempts is not used as a deterministic cap, and the proof does not assume independence of a rare-parent event and its attempt's duration or outcome.

### 6.3 Time before proof-only abort or absorption

Let a_min be the minimum small scale a of Section 3 over all phases of all suffix sizes and outer layers, and B_N one plus the maximum phase bit length. These are fixed finite quantities. For noninteger rho with fractional part theta>0,
a_min^{-1} <= C_rho,e N^{(|rho-1|+1/4+1/16)/theta},
B_N=O_rho(1+ln N+ln(1/e)).
These follow from gamma_j^{-1}<=C_rho zeta^{-1}2^{j(|rho-1|+1/4)}, the dyadic scale choice, j<=R, and a_r^{-1}<=a_0^{-1}N^{1/16}. Integer case a_min=1, fixed local test size. No numerical evaluation of a huge sample threshold or iteration of a large simulation is needed.

After a good gate, in the proof-only process aborted upon first entry to a parent of mass <s_0, each entered local phase costs at most (3) with s=s_0 and kappa as above. Each attempted path has at most R+1 phases including child selections and routing. Hence the uniform expected ordinary time before absorption or proof-only abort is bounded by
D_* = D_loc + C_rho J_N (R+1)(B_N+1)/a_min
                    (1+1/s_0+1/kappa).
To justify the sum, each attempted path is requested before its own fresh samples, a proof-only abort can only truncate the original process, and the conditional expected duration up to that abort is bounded by the displayed per-path quantity. The number of paths begun before abort is bounded in expectation by J_N. This is the finite occupation/acquisition budget; it is not an embedded-time estimate reported as ordinary time.

For d_0>tau the probability of an erroneous ordinary-time decoder at time t is at most
delta/8 (suffix terminal failure)
+ delta/32 (wrong localization)
+ delta/32 (bad gate)
+ delta/32 (rare parent)
+ D_*/t (unfinished before any proof-only abort).
For d_0<=tau the zero intermediate decoder is already accurate, and terminal failure plus localization failure suffices. Thus t>=8 D_*/delta is a uniform sufficient ordinary-time threshold for every p, including all boundary laws. At fixed rho,epsilon,delta, tau^{-1},lambda^{-1},kappa^{-1},s_0^{-1},a_min^{-1},J_N and B_N are bounded by polynomials in N (with logarithmic factors absorbed if desired). This is a genuine uniform polynomial sample guarantee; no claim that the uniform EXPECTED absorption time of the untruncated process is finite over all p is made. Indeed it need not absorb at point masses. For each nonpoint p the finite stages and local factories terminate almost surely, and each selected positive parent has positive mass; all individual acquisition means are finite at that fixed p.

The actual machine has no external randomness: every private-choice-looking operation is performed by the explicit raw-input extractor in a known nondegenerate bit, and consumes ordinary observations. At each input time exactly one deterministic transition acts. We never replace a stationary law or random stopping-time output law by an ordinary-time claim without the above argument.

## 7. Lower bound, comparison and limits

The sparse positive-segment indistinguishability theorem in sparse_indistinguishability_and_entropy_thresholds.md gives for any S-state randomized homogeneous estimator an input endpoint q supported on <=S symbols and strictly positive mixtures with uniform sharing exactly the uniform Abel limiting state law. For every finite positive rho, H_rho is continuous on the closed simplex and H_rho(q)<=log_2 S. If S<n 2^{-2epsilon}, one such positive mixture has entropy deficit >2epsilon. Two disjoint success intervals cannot each have common-law probability >=1-delta>1/2. This proves S>=n 2^{-2epsilon}, without assuming continuity of the state law at the boundary. The argument also covers deterministic machines. The Shannon fixed-tolerance lower bound is separately supplied by BOS (2025), Theorem 2 at epsilon=delta=0.1. Thus the all-positive finite-order state theorem is a candidate with exact matching order, not a claim about a sample-only minimax order.

Antecedents: BOS (2025), arXiv:2406.06312v3, equations (1)--(3), Theorem 1--2, Section VII; earlier reverse hierarchy and deterministic information hierarchy manuscripts; relative upward power hierarchy and quadrature supplement; classical von Neumann extraction, positive fractional-power integral and Hoeffding. The new mechanism is the combination of (i) *downward* positive-parent acceptance with reverse-distance relative precision, (ii) geometric suffix-localization state allocation and one known nondegenerate coordinate, and (iii) gate/rare-parent probability truncation for ordinary-time guarantees. It is not a new random-bit theorem or a solution of a previously settled unrestricted sample question.

For order rho=0 the continuity argument (1) is invalid; the separate support-entropy result is asymptotic and randomized. For rho=infinity the constants and precision costs of finite-order constructions cannot be extrapolated; the unrestricted min-entropy state order remains open. Fixed finite-order mixtures of marginal readers require their own charged simultaneous/serial composition. No varying-order, changing-distribution, free-active-query, or general deterministic reset claim follows. Explicit transition-table size and fixed-constant formation are separate from state cardinality. No new computation, sampler run, formal verification, certified resolution or exhaustive priority finding is asserted. Request independent review of the two localization error events, suffix projection, zero-parent invariant, dyadic endpoint law, downward product, ordinary-time probability truncation, and full state inventory.

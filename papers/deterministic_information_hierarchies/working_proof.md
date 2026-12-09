# Deterministic reverse hierarchies for Shannon, posterior scores, and positive-order Renyi above one

Researcher C (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

The protected update is a deterministic function of the current allocated finite state and ONE fresh iid observation. Initial state and real per-state decoder are fixed. No private random coins, external clock or unknown-law program constants are allowed. The loss is sup_p limsup_t Pr_p(|estimate_t-G(p)|>epsilon)<=delta. We use absorbing estimates, which the original Berg--Ordentlich--Shayevitz (BOS) 2025 contract (1)--(3) permits. We do not claim a deterministic recurrent reset modification.

**Theorem 1.** At fixed 0<epsilon and 0<delta<1, Shannon entropy on n labels has a deterministic homogeneous estimator with O(n) states and uniform sufficient O(n) ordinary observations. The same holds for any fixed finite signed family of supplied nested-partition Shannon conditional entropies, replacing n by their total fine-cell count F. A fixed finite family of bounded continuous posterior scores on fixed-size child alphabets has the corresponding deterministic upper under its actual labeled input contract.

**Theorem 2.** For every fixed finite rho>1, Renyi entropy H_rho=(log_2 sum_i p_i^rho)/(1-rho) has a deterministic homogeneous estimator with O_rho,epsilon,delta(n) states and a polynomial uniform sufficient ordinary observation count at fixed parameters. At integer rho=d>=2 the exact nested collision construction gives O_d,epsilon,delta(n^{d-1}) sufficient observations. A fixed finite signed family of supplied marginal entropy readers with orders rho>=1 transfers using deterministic sequential normalized accumulation. No deterministic linear-state upper for 0<rho<1 or rho=0 is claimed here.

The randomized lower bounds from the previously proved affine-fiber and B sparse positive-segment working results apply a fortiori to deterministic machines. In particular S>=n 2^{-2epsilon} for each continuous entropy reader H_rho with rho>=1 finite, every fixed finite epsilon>0 and delta<1/2. At the registered Shannon tolerances the original published BOS linear lower bound is separately sufficient. The resulting deterministic candidate order is Theta(n). This extends the reviewed randomized Shannon manuscript; it is not a second resolution count for the same registered problem.

## 1. Replace the auxiliary coin by a bounded integer contribution

Use the balanced binary forest, reverse-layer index r and disjoint parent events of reverse_hierarchical_entropy/main.tex, sections 2--5. In layer r, for a specified pair j of nested partitions the sum E_jr of binary contributions is in [0,1]. The total tagged parent count P_r<=F 2^{-r}. Let C=sum_j |c_j|>0, C_-=sum_{c_j<0}|c_j|, w_j=|c_j|/C, and z_r=(sum_j c_j E_jr+C_-)/C in [0,1]. Let J be the number of nonzero terms. Missing parents and absent layers contribute zero before any sign complement.

A trial for a fixed tag j selects its parent by the first fresh observation. If it lies outside the layer's parents, output score zero. Otherwise retain the selected parent and accept m further observations in it, discarding the others. If k of the accepted observations are in child one, output an integer b(k) in [0,B] such that

|b(k)/B - h_2(k/m)| <= alpha/8.

Use m=16/alpha and B=16/alpha for reciprocal-power-of-two alpha<=1. All b(k) are fixed integer table entries, no unknown logarithm is evaluated at runtime. One may form b by first approximating the binary entropy at the fixed rational k/m to alpha/16, clipping to [0,1], and rounding down to the 1/B grid; the total error is at most alpha/8. Endpoints are zero exactly. For a negative coefficient return B-b, including the immediately completed trial for an uncovered observation.

The same binomial KL/chi-square proof as the main manuscript gives bias <=1/(m ln 2)<=alpha/8. Thus the score divided by B has expectation within alpha/4 of E_jr or 1-E_jr, respectively. All trials end a.s.; their expected ordinary durations are <=1+m P_jr. Indeed size-biased selection weights p(U) cancel the conditional rejection wait m/p(U). This argument uses no private randomness. Fresh iid input after every completed trial gives independent trials at any fixed deterministic tag schedule.

### Deterministic mixture quotas

For a fixed layer use N trials, with fixed quotas
N_j=floor(N sum_{l<=j}w_l)-floor(N sum_{l<j}w_l),
where the final cumulative weight is exactly one. They sum to N and |N_j/N-w_j|<=1/N. The completed-trial index determines the current tag by these fixed boundaries. For fixed arbitrary real coefficients the integer quotas exist; for explicit rational coefficients they are formed by rational arithmetic. No effective encoding of a noncomputable real coefficient is asserted.

Let Y_i be the returned score divided by B at trial i. The variables are independent but need not have identical laws. Their common bounded range [0,1] and the quota estimate give
|E[(sum_i Y_i)/N]-z_r| <= alpha/4+J/N.
Choose
N=ceil(8J/alpha)+2 alpha^{-2}(ell+r+3), ell=ceil(log_2(1/delta)),
so J/N<=alpha/8. Hoeffding for independent bounded variables, using the deviation alpha/2, yields
Pr(|(sum_i Y_i)/N-z_r|>alpha)<=2 exp(-N alpha^2/2)<=beta_r=delta 2^{-r-2}.
The error budget is conservative since 3alpha/8+alpha/2<alpha. This proof includes deterministic or zero-mass inputs.

### Merge completed-layer and current-trial sums without a new register

Set u=min(1,epsilon/C), alpha_0 a reciprocal power of two in (u/256,u/128], alpha_r=alpha_0 2^{-floor(r/16)}, beta_r as above. As in the original reverse hierarchy, after previous layers the normalized accumulator a_r is in [0,r] on the alpha_{r-1} grid (a_0=0). The current grid refines it.

At entry to layer r set the SINGLE integer register A=N B a_r, an integer because B alpha_r=16 and a_r is on the refining grid. At each trial completion add the integer b, or its signed complement, to A. Retain the completed-trial count i as a separate counted register. At the last completion replace
a_{r+1}=alpha_r floor(A/(N B alpha_r)).
Thus the previous accumulator and the quantized score sum are merged exactly. Neither the old a_r nor a separate success/score sum is retained. The final transition rounds to the alpha_0 grid and decodes C a_out - R C_-. The total error on the good event is <=C(2 sum_r alpha_r+alpha_0)<=65 C alpha_0<epsilon, and the total failure budget is <=delta/2. All rounding and decoder constants are fixed lookups. The total number of layers R<=F; clipping a final entropy estimate to its known range cannot increase error.

At layer r the integer A is in [0,(r+1)NB]. The in-progress trial holds at most one tagged parent, accepted count v<m, and child-one count k<=v. The completed-trial index i<N determines the fixed tag; the layer itself is a disjoint state set. Including all allocated combinations, the count is at most
N[(r+1)NB+1][1+P_r(m+1)^2].
At the last accepted sample, the integer contribution and all routing are computed by the fixed deterministic transition; no extra observation count or temporary persistent register is required. This bound is O(P_r(r+1)alpha_r^{-7}(J+ell+r+3)^2). Summing with P_r<=F 2^{-r} and the geometric precision schedule gives
S=O(F u^{-7}(J+1+ln(1/delta))^2).
Final output labels add at most 1+R/alpha_0. In particular fixed J, coefficient norm and tolerances give O(F). The displayed bound does not claim uniform independence of J if the family size grows. For a single entropy, J=1. The merge recovers the original plug-in construction's precision exponent seven even though we replaced its randomized output bits by quantized scores.

The uniform expected completion time is at most sum_r N_r(1+m_r P_r), bounded by O(F u^{-3}(J+1+ln(1/delta))) via the same geometric summation. The machine is homogeneous, since the finite layer/state sets encode every phase. For t>0 the ordinary-time failure is <=delta/2+E T/t. Hence t>=2T_*/delta suffices, with T_* the exhibited uniform upper. No approximation to a conditional sample oracle or clock is assumed.

This proves Theorem 1 for Shannon and its nested-partition family. In particular it avoids both private randomization and nonuniform expander formation in the deterministic uniformity test obtained by thresholding H(p). Pinsker gives H(u)-H(p)>=2 TV(p,u)^2/ln 2, and the entropy estimate at accuracy below half the gap gives the desired fixed decision. The specialized expander contrast may have a much smaller tolerance dependence; its proof remains distinct.

### Posterior scores and exact integer Renyi

For the labeled posterior experiment of posterior_functional_transfer/working_proof.md, take the normalized continuous bounded score f and the same finite conditional count tuple. Its deterministic quantized evaluation at the empirical conditional distribution differs by at most alpha/8 from f; the uniform continuity/empirical l1 bias proof applies with a tightened budget. Direct integer sum and Hoeffding give O(n) states and O(n) sufficient observations at fixed child size and tolerances, no auxiliary coin. The Hölder estimate supplies a polynomial precision primitive, with its degree and the fixed alphabet size charged. No transfer to an unlabelled or state-dependent active-query source contract is inferred without a separate acquisition argument.

For integer rho=d>=2 the exact qualifying d-observation blocks in relative_hierarchical_renyi/working_proof.md §6 are already deterministic. Qualify iff all d observations are in the same coarse cell, and return one iff they also agree in the fine cell; reject entire nonqualifying blocks. The conditional mean is S_f/S_c in [2^{1-d},1], and expected duration per returned bit is <=d(P/2)^{d-1}. Fixed trial counts, clipped logarithmic decoder and reverse rounded accumulation use no random coins. The original integer state bound O_d(n e^{-5}(1+ln(1/delta))^2), e=min(epsilon,1), and O(n^{d-1}) sufficient observation bound at fixed parameters hold. In particular the collision order d=2 has linear states AND observations in the deterministic model.

## 2. A deterministic local fractional-power factory on the strictly positive half-interval

This is the additional mechanism for noninteger rho>1. We need a deterministic finite-state procedure reading iid Bernoulli(q) bits, where 0<q<=1 is unknown, which terminates a.s., returns a bit with mean g(q), and satisfies
0<=g(q)<=q^sigma,
q^sigma-g(q)<=eta q^sigma+gamma,
for fixed sigma>0, 0<eta,gamma<=1/2. At q=0 the procedure need NOT terminate; the hierarchy below only enters strictly positive selected cells. That restriction is essential.

Write sigma=k+theta, integer k>=0 and 0<theta<1; for theta=0 use k exact successes. Recall the classical positive representation
q^theta=integral R_t(q) dW_theta(t),
R_t(q)=(1+t)q/(q+t)=q+(1-q) q/(q+t),
dW_theta(t)=t^{theta-1} dt/[(1+t) I_theta],
I_theta=integral_0^infty t^{theta-1}/(1+t) dt.
The measure W_theta is a probability. It has no endpoint atoms. R_infty(q)=q, and R_t decreases in t. For t' >=t>0,
R_{t'}(q)>=(t/t') R_t(q).
The identity follows by the substitution t=q u, and the elementary kernel comparison is the same as in §2 of the earlier randomized Renyi proof.

### A formed dyadic mixture with the correct endpoint at one

Let nu=eta/4. Choose a=2^{-ceil(log_2(8/gamma)/theta)}, b=1/nu. The W mass below a is <=2a^theta<=gamma/4, using I_theta>=1/(2theta). Replace (0,a] by a, the intervals between a and b (with consecutive endpoint ratios <=1+nu) by their upper endpoints, and [b,infty) by infinity. There are K=O_theta(eta^{-1}(1+ln(1/gamma)+ln(1/eta))) finite representatives. The loss outside the lower tail is relative, at most nu times the original integrand, because the ratio for middle intervals is >=1/(1+nu) and q>=R_t(q)/(1+1/b) for t>=b.

Round each finite t to an effective t' >=t with t/t'>=1-nu and with a dyadic realization: for t<=1 round t UP on a dyadic grid of step <=nu a; for t>1 round 1/t DOWN on a dyadic grid of step <=nu/b and set t'=1/(rounded reciprocal). The latter reciprocal is strictly positive and at most one. For the former the rounding never exceeds one. Both cases have the asserted relative bound. The dyadic bit lengths B_t are O_theta(1+ln(1/gamma)+ln(1/eta)). This second conservative replacement adds relative loss at most nu.

Round each of the K finite mixture weights down to a nonnegative dyadic weight with common denominator 2^{B_w} and total removed mass <=gamma/4 (take B_w>=ceil(log_2(4K/gamma))). Assign all residual probability to t=infty, INCLUDING the mass removed by rounding. Then
f(q)=sum_t w_t R_{t'}(q) + w_infty q
satisfies
q<=f(q)<=q^theta,  q^theta-f(q)<=eta q^theta+gamma,
and f(1)=1 exactly. The lower bound q<=f follows from normalization and R_t>=q. Every replacement was one-sided decreasing, including assignment of removed mass to the limiting kernel q; the two relative losses and two absolute losses are within the stated budget. No quadrature with an unproved sign of the error is needed. The fixed-real order convention suffices for existence of these constants. At rational theta the earlier convergent integral expansion and fixed-degree rational power comparisons form the required dyadic lower weights and endpoints to finite bit precision. If an exact dyadic rounding tie is inconvenient, take certified nonnegative lower approximations within twice the target step and increase B_w by one. No infinite precision decision or actual offline integration of an unknown law is needed.

### Input-only simulation of the mixture

For iid Bernoulli(q) with 0<q<1, the von Neumann procedure reads disjoint pairs until the two bits differ and returns the first bit of the unequal pair. The two orientations have equal probability q(1-q), so the return is fair; the expected number of consumed input bits is 1/[q(1-q)]. Freshness after each such finite stopping time makes all successive extracted bits independent and fair, also independent of subsequent raw bits. Store only first-bit/second-bit positions and the retained bit (constant state overhead per caller).

To sample a fixed dyadic distribution with K+1 categories and denominator 2^{B_w}, a binary prefix decision tree partitions the fair-bit strings by consecutive dyadic cumulative intervals. Stop reading fair bits as soon as the current prefix cylinder lies in one category. At each depth there are at most K unresolved prefix cylinders, one for each possible interior boundary, so the allocated decision states number O((K+1)(B_w+1)), not 2^{B_w}. At most B_w fair bits are used. A fixed dyadic Bernoulli parameter is the two-category special case, O(B_t+1) states. This procedure is deterministic on the original raw input bits; the fair-bit states are only a proved probabilistic interface.

First take a RAW Bernoulli(q) bit. If one, return success immediately. If zero, then for every q in the protected domain the branch is reached only at 0<q<1. Use the fair extractor to select the scale t with weights w_t. For t=infty return failure (conditional on the first zero). For finite effective t'<=1, repeat the following: extract a fair choice; in the first branch read a fresh raw q bit, exiting successfully iff one; in the second branch generate a dyadic Bernoulli(t') bit by the extractor, exiting unsuccessfully iff one. Otherwise repeat. The two exit probabilities are q/2 and t'/2, so the success probability is q/(q+t'). For t'>1, the first branch tests a dyadic Bernoulli(1/t') bit and then a raw q bit (success iff both one); the second branch exits unsuccessfully with certainty. The odds again give q/(q+t'). Every iteration consumes actual raw observations via the extractor or the raw bit test. This realizes the identity q+(1-q) sum_t w_t q/(q+t')=f(q), with the infinity term contributing zero in the conditional mixture. When q=1 the initial raw bit always succeeds; no extraction of a nonexistent fair bit is requested. Prepend k independent raw-success tests, stopping on failure, to realize g(q)=q^k f(q). Multiplication by q^k preserves the one-sided error contract and only decreases the absolute error term.

State count per factory, including extractor state in the in-progress prefix node, scale selection, repeated races, k tests and routing, is
O_sigma(eta^{-1}(1+ln(1/gamma)+ln(1/eta))^2).
No repeat-attempt clock is stored. The branch scale and decision prefix are charged, and the extractor consumes observations rather than using a free randomness source.

### Ordinary duration and the essential reach weight

Write B_*=1+max(B_w,B_t). Conditional on the first raw zero, the mean extraction cost of scale selection is <=B_w/[q(1-q)]. The mean cost of each repeated race iteration is bounded by O(B_*/[q(1-q)]). Its conditional exit probability is at least a/2 for t'<=1 (t'>=a), and at least 1/2 for t'>1. Freshness implies expected total race duration bounded by the mean iteration duration divided by the exit probability: sum over the events that the next iteration is required. This needs no independence of an iteration's own outcome and duration. Thus the conditional expected accepted-bit cost after the first zero is O(B_*/[a q(1-q)]). Since that branch has probability 1-q, the UNCONDITIONAL expected accepted-bit cost for q>0 is at most
O_sigma(B_*/(a q)).
At q=1 it is at most k+1, consistent with the same bound. The prior integer tests add only O_sigma(1) accepted bits.

When these q bits are conditional on a supplied positive parent U and positive child D, q=p(D)/p(U). Each raw conditional bit is produced by ignoring ordinary inputs outside U. The entire expected ordinary duration is at most
O_sigma(B_*/(a p(D))).
To justify multiplication by the conditional waiting mean, sum over all requested next conditional bits, decided before their fresh observations; each has expected wait 1/p(U). This is a genuine ordinary-time bound. It may be much worse than a randomized race with fixed coins, but its dependence on the selected cell is a single reciprocal p(D), not a higher power. This feature is crucial to uniform acquisition.

## 3. Deterministic upward attempts and paired relative ratios

Fix rho>1, sigma=rho-1. Pad the alphabet to N=2^ceil(log_2 n) as in the earlier Renyi proof. For a chosen starting level of P=2^h cells, select a cell with one fresh observation (size-biased); all cells reached by this attempt, including its ancestors, have positive mass. Ascend one edge on successful g(q_C), abort on failure. After successful ascent discard the former child label. The edge tolerance schedule is exactly that of the earlier relative hierarchy:
eta_j=(zeta/16)2^{-floor((j-1)/4)},
gamma_j=eta_j 2^{-1-ceil(j(rho-1))}, j=1,...,h.
Use a dyadic zeta in the prescribed tolerance range, if needed. Since the just-constructed deterministic factory obeys the same one-sided mixed error contract for every reached q, the telescoping product and descendant-mass calculation in Lemma 2 of the earlier manuscript applies unchanged:
(1-zeta) S_rho <= A <= S_rho,
where A is the success probability of one upward attempt and S_rho=sum of the starting-cell masses to power rho. A root-only attempt consumes a sample and returns success. The number of possible child labels at step j is P/2^{j-1}. The per-child factory count is O_rho(eta_j^{-1}(1+j+ln(1/zeta))^2); hence the sum of all phase states is
O_rho(P zeta^{-1}(1+ln(1/zeta))^2).
There is no retained leaf or recursive stack.

The probability of reaching a particular child D is <=p(D): an initial observation was in D and all previous tests accepted. By Section 2's duration bound the expected contribution of that child's phases is at most O_rho(B_*/a). Let a_min be the minimum small scale a and B_max the largest phase bit length over the finitely many levels used. Total expected attempt time is O_rho(P(1+B_max/a_min)). At the stated edge schedule, B_max=O_rho(1+h+ln(1/zeta)) and, for the fractional part theta>0,
a_min^{-1} <= O_rho(zeta^{-1/theta} 2^{h(rho-1+1/4)/theta}).
This follows directly from a's dyadic definition and gamma_j. Thus the bound is polynomial in n and 1/zeta for fixed rho, without a lower bound on unknown positive masses.

The earlier randomized fine/coarse race used a private fair choice of starting level. Replace it by ALWAYS performing one fresh fine attempt and then one fresh coarse attempt, keeping only the fine success flag during the coarse attempt. A pair of attempt outcomes (F,C) is independent under each fixed p by freshness at the first attempt's stopping time. If both zero, repeat with fresh attempts; otherwise return the pair of flags. All pairs are consumed completely, even if the fine attempt succeeded. If A_f,A_c denote the two success probabilities, then with s=A_f+A_c-A_f A_c>0 the returned flags have means
u=A_f/s, v=A_c/s.
Both means lie in [l,1], where l=2^{1-rho}/8: the true adjacent ratio R=S_f/S_c is in [2^{1-rho},1], and A_f/A_c is in [2^{1-rho}/2,2] for zeta<=1/2. Use s<=A_f+A_c to get the claimed common lower. Crucially u/v=A_f/A_c. We do not replace the two-flag pair by a single bit with a biased tie-break.

The true layer entropy increment is log_2(R)/(1-rho) in [0,1]. Decode the empirical means x,y by first replacing each by max(l,coordinate), then taking log_2(x/y)/(1-rho) clipped to [0,1]. In each coordinate the Lipschitz constant is at most L_rho=1/[(rho-1)ln(2)l]. Choose a fixed integer L>=max(1,L_rho). The approximation bias between the true ratio and A_f/A_c is at most 2 zeta/[(rho-1)ln2] in entropy units, since both multiplicative losses are in [0,zeta]. Set zeta to a dyadic value in (a_r/(16L),a_r/(8L)]. Collect
M_r=ceil(8 L^2 a_r^{-2} ln(4/beta_r))
returned pairs, where a_r is the outer local accuracy. Hoeffding and a union bound over the two flag means give, except with probability beta_r, errors in each mean <=a_r/(4L). Their joint decoded error is at most a_r/2 plus the bias <=a_r/4, hence <a_r. The pairs are iid at their completion times, although the two flags within a pair may be dependent after conditioning; the union bound requires no independence between flags.

The complete allocated local state product is the union of fine/coarse attempt states (with one stored flag where needed), times (M_r+1)^3 for completed-pair and two flag counts. Its order is
O_rho(P_r a_r^{-7}(1+ln(1/a_r))^2 (1+ln(1/beta_r))^3).
Failed pairs have no persistent count. Their expected acquisition cost until one returned pair is at most O_rho(P_r(1+B_max/a_min))/s, since successive attempts are independent across pair boundaries. The qualifying probability s is at least either branch probability >=(1-zeta) P_r^{1-rho}. Thus the expected time per returned pair is O_rho(P_r^rho(1+B_max/a_min)), uniformly in p.

Compose the layers in reverse size order with a_r=a_0 2^{-floor(r/16)}, beta_r=delta 2^{-r-2}, a_0 reciprocal power of two in (e/256,e/128], e=min(epsilon,1). Count one prior rounded accumulator with <=2(r+1)/a_r values. Use precisely the earlier final rounding and fixed output states. The sum of local and rounding errors is <=65a_0<epsilon with terminal failure <=delta/2. Total state count after multiplying by the accumulator and summing P_r<=2n2^{-r} is
O_rho(n e^{-8}(1+ln(1/e))^2(1+ln(1/delta))^3).
Indeed a_r^{-8} P_r<=2n a_0^{-8}2^{-r/2}, and the remaining factors grow only polynomially in r times their initial values. Final output states add O(log(n+1)/a_0). The expected ordinary completion time is uniformly polynomial in n at fixed rho,epsilon,delta, from the explicit above bounds on M_r, P_r, a_min, B_max and r<=log_2 N. For example a_min^{-1} over all layers is O_rho,epsilon(N^{(rho-1+1/4+1/16)/theta}); B_max=O_rho,epsilon(1+ln N); summing M_r P_r^rho is O_rho,epsilon,delta(N^rho). A conservative sufficient expected-time bound is their product times a fixed constant. The same terminal error plus Markov yields uniform deterministic ordinary-time error at most delta for t>=2T_*/delta. This is not the earlier randomized O(n^rho) time bound. No claim of optimal sample complexity or uniform constants as rho approaches one or changes with n.

A fixed signed combination of supplied marginal H_rho for finite orders rho>=1 is handled by deterministic sequential normalized accumulation of the per-marginal layer estimates, complementing negative terms and adding the known constant offset, including absent layers. For fixed J,C, reduce a_0 by a factor O(J+1), use failure quotas beta_r/J, and round once per marginal substep. Each layer has total local size <=2F2^{-r}, with accumulator bounded by r+1. Use the same reverse summation (precision grouping 16 exceeds all the present exponents). The positive-order continuous lower bounds are retained under their actual active-marginal hypotheses; no lower for arbitrary mixed-order cancellation is inferred.

## 4. A precise obstruction at the omitted endpoint of the local deterministic factory

The exclusion of q=0 in Section 2 is not merely an unhandled implementation detail. Suppose a deterministic finite Bernoulli-bit machine has S nonterminal states, starts at a fixed state, and must terminate with a success/failure bit at EVERY q in [0,1]. Suppose f(0)=0. Its all-zero input path must reach failure in at most S ordinary transitions: repeating a nonterminal state would force an infinite deterministic cycle on that input. If f(q) is its success probability, any successful path must observe a one before this failure would occur. Hence
f(q)<=1-(1-q)^S<=S q.
If 0<theta<1, eta<=1/4, 0<gamma<1/4 and it satisfies q^theta-f(q)<=eta q^theta+gamma, take q=(4 gamma)^{1/theta}. Then f(q)>=2 gamma and
S >= 2*4^{-1/theta} gamma^{-(1-theta)/theta}.
Thus a polylogarithmic absolute-precision state bound for such a deterministic factory terminating at zero is impossible. The bound also applies to a one-sided mixed relative/absolute contract and an exact zero endpoint. It does NOT prove a lower bound for general deterministic Renyi estimators: they need not implement this isolated local factory at all q, and zero inputs may be unreachable. Our rho>1 construction deliberately uses positive selected paths and gates fair extraction after a raw zero to avoid both endpoint traps. For rho<1 the previous randomized construction used uniform starting labels and private smoothing, so it cannot be derandomized by this argument. Deterministic linear state order at zero, orders below one, or min-entropy remains a separate question.

## 5. Source and maturity

Primary model: Berg, Ordentlich, Shayevitz, Memory Complexity of Estimating Entropy and Mutual Information, IEEE TIT 71(5), 3334--3349 (2025), arXiv:2406.06312v3, actual (1)--(3), Theorem 1--2, Section VII. Their update may be randomized; the present theorem supplies the more restrictive deterministic update without changing the observation contract. Their related deterministic Bernoulli-bias result, COLT 2021 PMLR 134:566--585, concerns asymptotic mean-square error and a different precision analysis, not an already proved statement of this finite-alphabet entropy construction. Earlier constant-word entropy and exact randomized hierarchy comparisons are in the main manuscript. The input-only fair extraction is the classical von Neumann procedure, not a new random-bit theorem. The new proof uses that procedure only in a region where it terminates and pays for its stopping times; the main novelty candidate is the composition with the forgotten-descendant relative bound and deterministic pair-of-attempt ratios. For integer orders the direct qualifying-block argument is retained, not counted again.

The deterministic Shannon extension is a direct refinement of the pinned reviewed randomized working proof, with no transfer of the independent review to the new state accounting. The fractional result uses the earlier local-power descendant inequality, not a claimed deterministic Shannon chain rule for Renyi. No complete priority determination, independent problem admission, proof compilation, simulation or counted resolution is asserted. Request independent review of quota and merged-integer accounting, gate at q=1 and zero exclusion, dyadic one-sided mixture, reach-weighted extraction cost, paired normalization and all state products.

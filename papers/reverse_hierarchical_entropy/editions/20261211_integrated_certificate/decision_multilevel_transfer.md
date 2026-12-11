# Multilevel acquisition and sharp information-score transfer for binary decision profiles

11 December 2026. Written mathematical supplement to the integrated C7 entropy edition. This is a separate theorem in the labeled binary-experiment model of the [serial certificate](../20261211_serial_certificate/decision_risk_compression.md), not a new verification or a change to the original Shannon risk contract. The multilevel telescoping/antithetic sampling idea is classical; see M. B. Giles and A.-L. Haji-Ali, *Multilevel Nested Simulation for Efficient Risk Estimation*, SIAM/ASA JUQ 7 (2019), 497–525, DOI [10.1137/18M1173186](https://doi.org/10.1137/18M1173186), and A.-L. Haji-Ali and J. Spence, [arXiv:2308.07835](https://arxiv.org/abs/2308.07835). The contribution examined here is the explicit capped finite-state implementation, rare-parent work cancellation, and transfer through the decision-profile metric. No exhaustive priority claim is made.

## 1. Statement

Under the equally weighted labeled mixture model, write posterior law nu = sum_i m_i delta_(z_i), with m_i=(p_i+q_i)/2 and z_i=q_i/(p_i+q_i) at positive mass. Every actual observation is one iid labeled category. The reader is a fixed finite rational law of mean 1/2 at every state. The loss is the binary decision discrepancy d_B defined in the preceding supplement.

For 0<epsilon,delta<1, there exists a deterministic homogeneous absorbing estimator with

$$S\le n\,2^{O(\varepsilon^{-1/2})}\operatorname{poly}(\varepsilon^{-1},\delta^{-1}),\qquad
T=O(n\varepsilon^{-3}\delta^{-1}(1+\log(1/\varepsilon))^2),$$

and ordinary-time error at most delta/2+T/t for every integer t>=1. T bounds mean absorption work. Thus the precision exponent of the previous expected-work upper bound improves from 6 to 3, up to logarithms, while retaining the same memory-bit order in the regime of that supplement. This is an upper bound and does not assert an optimal time exponent. The earlier packing and alphabet lower bounds continue to apply without change. The full Wasserstein and scalar Shannon estimation problems have different contracts.

## 2. Acquire one call value by coupled multilevel increments

Let M be the least power of two >=64/epsilon, h=1/M, and R=log_2 M. Use the same dyadic midpoint queries, endpoints and splitting rule as in the serial supplement. The target call function is C(u)=E_nu[(z-u)_+]. Put k_l=2^l for l=0,...,K, with K the least integer satisfying k_K>=16 M^2.

A trial at level l selects one category with a fresh labeled sample. It collects exactly k_l subsequent labels of that category; all outside-category samples are genuine ordinary self-loops. At l=0 emit f_u(B)=(B-u)_+ for the collected label B. At l>=1 split the collected labels into two equal consecutive blocks and let X,Y be their respective empirical label-one fractions. Emit the signed rational score

$$D_l=f_u((X+Y)/2)-(f_u(X)+f_u(Y))/2,\qquad f_u(x)=(x-u)_+.$$

The two halves are conditional iid given the selected category; the usual finite accepted-step recursion gives their law. There is no assumption of independence between their ordinary waiting times. Convexity gives D_l<=0, and the 1-Lipschitz property gives |D_l|<=|X-Y|/2. For every fixed posterior z,

$$\mathbb E[D_l^2\mid z]\le\tfrac14\mathbb E[(X-Y)^2\mid z]
=z(1-z)/k_l\le1/(4k_l).$$

This also bounds the variance after the selecting category is averaged. At level zero the variance is at most 1/4. The expectations telescope:

$$\sum_{l=0}^K\mathbb E D_l=\mathbb E f_u(J/k_K),$$

where conditionally J is binomial(k_K,z). The difference from C(u) is at most 1/(2 sqrt(k_K))<=h/8. Crucially, the second moment of each correction is inversely proportional to its length. Repeating the finest estimator alone pays the entire k_K cost for every variance-reduction sample.

Every trial at level l costs in expectation at most 1+n k_l ordinary observations: conditional accepted work k_l/m_i multiplied by selecting mass m_i cancels the inverse; zero-mass parents are never selected. This bound is uniform in the selected query u and in every prior history at the root.

## 3. Uniform accuracy with an explicit query cap

Set Q=16 ceil(sqrt(M))+4. For each query and level choose N_l to be the least power of two at least max(1,64 Q M^2(K+1)/(delta k_l)). Use fresh trials and sum their level sample means. The full finite ideal product variance is at most

$$\sum_{l=0}^K \frac{1}{4k_lN_l}\le\frac{\delta}{256QM^2}.$$

At deviation h/4 Chebyshev gives probability <=delta/(16Q). Round the resulting signed estimate to the nearest h-grid value, then clip to [0,1] (the true call is in that interval). Its error from C(u) is less than h on success. At every previous adaptive history the same bound holds for the next queried u. Therefore the probability of any inaccurate queried value among at most Q queries is <=delta/16, also when the set of queries is selected adaptively. We may weaken this to delta/2.

Enforce a hard cap of Q queries as well as the previous hard tree-code cap B=128 ceil(sqrt(M)); go to the default absorbing mean-1/2 law on attempted overflow. On any prefix of the good event, at each depth r the split residual sum is <= M 2^(-r) and the number of splits is at most 2^r, as proved in Section 4 of the serial supplement. Consequently at most 4 sqrt(M) splits occur. A full binary tree has 2 times the number of splits plus one nodes, so at most 8 sqrt(M)+1 queries can occur on a good execution. Even a partially processed tree has this bound on visited nodes. Thus neither cap can be triggered on the good event: if Q queries have been processed without a bad estimate, the bound already contradicts reaching Q. The previous midpoint-chord argument and convex minorant reconstruction now give a valid rational mean-1/2 posterior law and d_B error <=28h<epsilon. All off-good readers still satisfy the output validity contract by the default checks.

## 4. Literal carrier, exact arithmetic and work

At a given query store the current level l, trial count up to N_l, a signed integer accumulator, and the root or category/within-trial collection phase. The primitive only needs the selected category, accepted count and two half-block counts. This has at most 1+n k_K(k_K+1)^2 allocated phases; no free count or array of labels is used. Because all k_l,N_l and M are powers of two, an exact common denominator H=2M k_K max_l N_l suffices for every partial sum of the level sample means. Every partial sum has absolute value at most K+1, even on an erroneous history. Allocate integer slots from -(K+1)H to (K+1)H. Fixed integer additions at the completion of a trial implement the corresponding D_l/N_l; the last trial of a query forms its clipped rounded midpoint value and updates the tree. Root selection and collection both consume exactly one ordinary input per transition. The query count and any extra location/level/counter slots are bounded by polynomials in M,delta^(-1). At a terminal tree code use its fixed convex-hull reader, with the same invalid-code fallback as before.

There are fewer than 2^(B+1) tree codes. Multiplying by the finite polynomial scalar counters and the single n-dependent primitive factor proves the allocated state bound, including malformed but allocated combinations. Explicit table and rational-reader formation costs polynomial in the table size and scalar parameters, as before; no efficient global convex optimization oracle is required. This is a deterministic machine with fixed transitions.

Since N_l k_l <= 2 k_l + 128 Q M^2(K+1)/delta, the uniform expected ordinary work of one query is at most

$$\sum_l N_l(1+n k_l)
=O(n(k_K+QM^2(K+1)^2/\delta)).$$

At most Q queries are executed even on bad histories. Multiply by Q, using Q=O(sqrt(M)), k_K=O(M^2), K=O(1+log M); this yields the asserted T. To transfer the ideal finite adaptive product and work to the real machine, use finite backward recursion on the remaining query/level/trial budget and then on each accepted-step count. At a positive parent the harmonic expectation is unchanged under a rejection, and the residual work of the collector has unit ordinary drift after division by parent mass. At a root its selecting mass cancels that inverse. The continuation after a return is the exact fixed map of the signed integer emission, including either cap or termination. The resulting bounded terminal-event reader is conserved under ordinary updates and the nonnegative work reader has unit drift on reachable active states. Its initial value is <=T by the same uniform conditional work envelope at each root and the finite cap. Telescoping and monotone survival give active mass <=T/t, so the ordinary risk is bounded by the ideal terminal failure plus T/t. This reasoning holds directly over real input laws.

This reduction uses both a curvature-adaptive query budget and coupled multilevel corrections. If one keeps Q=M or uses independent fine/coarse estimators, the stated improvement does not follow. No high-confidence amplification or sharper time lower bound is claimed.

## 5. Sharp transfer from decision discrepancy to Jensen--Shannon and Hellinger

Let nu,mu have mean 1/2 on [0,1], with call distance D=sup_u |C_nu(u)-C_mu(u)|. For any continuous concave piecewise-linear f with finite endpoint slopes s_-,s_+, the finite slope-jump representation gives

$$|\mathbb E_\nu f-\mathbb E_\mu f|\le(s_--s_+)D.$$

This extends to continuous concave functions with finite endpoint slopes by piecewise-linear chord approximation: uniform convergence follows from continuity, and the total downward slope variation of every interpolation is bounded by the same endpoint-slope difference. The affine terms cancel exactly because both laws have the same mean. Thus the decision discrepancy d_B is sufficient for far more than a finite list of decision values, but some non-Lipschitz scores require a different accuracy conversion.

For 0<a<=1/2 truncate the endpoint curvature of binary entropy h_2 by replacing the function on [0,a] and [1-a,1] by its chords, leaving the interior unchanged. Call the resulting concave function f_a. Its endpoint slope difference is 2 h_2(a)/a <= 2(log_2(1/a)+1/ln 2). On [0,a], for g(x)=-(1-x)log_2(1-x),

$$h_2(x)-(x/a)h_2(a)=x\log_2(a/x)+g(x)-(x/a)g(a).$$

Here x log_2(a/x)<=a/(e ln 2), 0<=g(x)<=x/ln 2, and g(a)>=0. Concavity and symmetry imply 0<=h_2-f_a<=2a/ln 2 on the whole interval. Therefore

$$|\mathbb E_\nu h_2-\mathbb E_\mu h_2|
\le4a/\ln2+2(\log_2(1/a)+1/\ln2)D.$$

Taking a=D when 0<D<=1/2 gives O(D log(1/D)); the D=0 case follows by taking a->0. For the Hellinger score f(z)=2 sqrt(z(1-z)), the analogous endpoint chords have slope difference <=4/sqrt(a) and uniform approximation error <=2 sqrt(a). The same proof gives error <=4 sqrt(a)+4D/sqrt(a), hence <=8 sqrt(D) with a=D. Under the labeled mixture, JSD in bits is 1-E h_2, and squared Hellinger distance (1-sum sqrt(p_i q_i)) is 1-E f. These transfer estimates apply on the very same good decision-profile event, not on independent error events.

Both orders are sharp for these scores as functions of D (and, within constant factors, of d_B). Take nu=(delta_0+delta_1)/2 and mu=(delta_a+delta_(1-a))/2. Direct evaluation of the two call functions gives D=a/2; the entropy expectation gap is h_2(a), and the Hellinger-score gap is 2 sqrt(a(1-a)). These are realizable posterior laws on two categories with uniform mixture masses, and the examples satisfy the common-mean condition. Thus a claim of uniform O(D) error transfer to either non-Lipschitz score is false. These sharp conversions do not imply that these scores cannot be estimated more efficiently by specialized scalar machines. Nor do they transfer the better decision-risk exponent to the full Wasserstein metric at the same tolerance.

The entire supplement is a written theorem with explicit finite-state resource accounting. The prior 69 audited kernel declarations concern the original unweighted Shannon program and its finite algebra interfaces, not this new adaptive signed multilevel program. Separate formalization, independent review and literature priority assessment remain outstanding.

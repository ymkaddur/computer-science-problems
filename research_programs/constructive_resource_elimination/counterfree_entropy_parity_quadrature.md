# Counter-free parity quadrature for reverse-hierarchy finite-state entropy estimation

Status: WORKING_PROOF; written symbolic derivation, independent review and formal verification pending.
Depends on the [reverse-hierarchy decomposition and accumulator analysis](../../papers/reverse_hierarchical_entropy/main.tex), reviewed separately at its 368-line revision. This is a new local primitive and resource analysis, not a second resolution count for CSP-0008.

## 1. Protected contract and theorem

The source is an arbitrary iid distribution p on a finite alphabet. One input sample per homogeneous randomized transition; initial state, transition probabilities, and output attached to each state are fixed before sampling. No external clock, parameter-dependent initial state, free sample-rejection oracle, or uncharged stored integer. Fix a finite supplied list of pairs of nested partitions with real coefficients c_j. Let G be the signed sum of the corresponding Shannon conditional entropies in bits. Let F be the sum of their fine-cell counts, C=sum_j |c_j|, u=min(1,epsilon/(2C)) when C>0, L_u=1+ln(1/u), and Q=1+ln(1/delta)+ln(1+L_u). Assume epsilon>0 and 0<delta<1. The C=0 case is constant.

**Theorem.** There is such a machine with
\[
 S=O(Fu^{-3}L_u^2Q),\qquad \sup_p \mathbb E_p T=O(Fu^{-2}L_u^2Q^2),
\]
where T is its time of final absorption. At absorption the estimate is within epsilon of G with probability at least 1-delta/2, uniformly over p. For every deterministic ordinary sample time t >= 2 T_*/delta, with T_* the exhibited uniform upper bound for E T, error probability is at most delta. At fixed epsilon, delta, C, this is O(F) states and ordinary sufficient samples. For rational coefficients, all random transition probabilities can be rational, with an explicit finite formation algorithm. For arbitrary real coefficients the transition-probability convention is that of the original finite-state model; no rational encoding of arbitrary reals is asserted.

This improves the *upper bound's dependence on accuracy and confidence*, relative to the reverse-hierarchy O(F u^{-7}(1+ln(1/delta))^2) state bound and O(F u^{-3}(1+ln(1/delta))) expected acquisition bound. It is not a new lower bound, nor a measured acceleration ratio, nor a claim to improve expected time uniformly in every parameter regime.

## 2. Positive parity representation

Write h(q)=-q log_2 q-(1-q)log_2(1-q), with endpoint continuity. Integrating the Taylor series of the log ratio, and then using nonnegative convergence at the endpoints, gives
\[
 h(q)=\sum_{k\ge1}a_k(1-t^k),\quad t=(1-2q)^2,\quad
 a_k=\frac{1}{\ln 2\,(2k)(2k-1)},\quad \sum a_k=1.
\]
Indeed \(\sum a_k=\frac1{\ln2}\int_0^1\frac{1-x}{1-x^2}\,dx=1\), since \(a_k=\frac1{\ln2}\int_0^1(1-x)x^{2k-2}dx\).
Consequently
\[
 \frac{h(q)}2=\frac1{2\ln2}\int_0^1 f_t(x)\,dx,\qquad
 f_t(x)=\frac{1-t}{(1+x)(1-tx^2)}.
\]
For t=1 define f_1(x)=0 for x<1; the endpoint does not affect the integral. The integrands are nonnegative and at most one. For a fixed x in [0,1), take at least one pair of independent Bernoulli(q) observations, maintaining the parity of all accepted bits. After each pair continue with probability x^2; otherwise return the odd-parity indicator. The number K of pairs has law (1-x^2)x^{2(k-1)}. Conditional on K=k, even-minus-odd parity probability is t^k. Thus the output has mean
\[
 b_t(x)=\frac{1-t}{2(1-tx^2)}.
\]
Only a parity bit, position in a pair, and the selected x-index are needed. No counter for K is formed. Expected accepted input count is 2/(1-x^2), finite for every selected x. The untruncated continuous mixture need not have finite expected time; finite positive approximation below is essential.

## 3. Uniform positive rational quadrature with charged formation

For 0<alpha<=1 set eta=alpha/16. Let J be the least positive integer with 2^{-J}<=eta/4. Use intervals I_j=[1-2^{-j},1-2^{-j-1}] for 0<=j<J. Their centers and radii are c_j=1-3*2^{-j-2} and r_j=2^{-j-2}; the omitted tail contributes at most eta/4 for every t.

Uniform analytic control does not depend on q. On the complex circle |z-c_j|=2r_j one has |z|<=1-r_j and Re z>=-1/4. Thus for t<1, |(1-t)/(1-t z^2)|<=1, |1+z|>=3/4, and |f_t(z)|<=4/3. For t=1 the zero function has the same bound. The Taylor polynomial at c_j of degree 2m-1 has error at most (8/3)2^{-2m} on I_j by the Cauchy coefficient bound and geometric summation.

Use the m-node Gauss-Legendre rule on [-1,1], translated to each I_j, with positive weights. Its exactness through degree 2m-1 bounds the integral-versus-quadrature error by (16/3)2^{-2m} times the interval length. Choose m so that this coefficient is <=eta/4. Then J,m=O(1+ln(1/alpha)), with no dependence on input probabilities. These are classical polynomial quadrature facts, not an asserted new quadrature theorem.

Rationalize once on the reference interval. Choose rational nodes xi_s in [-1,1] within zeta=eta/100 of the exact Gauss nodes, and nonnegative rational normalized weights theta_s summing to one with total absolute error <=zeta from the exact normalized weights. This can be done by approximating the positive weights with absolute error <=zeta/(4m), clipping at zero and normalizing. Set x_js=c_j+r_j xi_s and lambda_js=2r_j theta_s. All x_js are strictly below 1. On I_j, differentiation gives |f'_t(x)|<=1+2/(1-x)<=1+1/r_j (including t=1 by its zero definition). Indeed the ratio (1-t)/(1-tx^2) is in [0,1], and t/(1-tx^2)<=1/(1-x^2). Rationalizing nodes and weights therefore incurs error at most (2 zeta+zeta) times the interval length. Summing, for every t in [0,1],
\[
 |S_t-I_t|\le\eta,\qquad S_t=\sum_{js}\lambda_{js} f_t(x_{js}),\quad I_t=\int_0^1 f_t(x)\,dx.
\]
Put D=S_0; I_0=ln 2 and D>=1/4. Choose (j,s) with rational probability pi_js=lambda_js/((1+x_js)D), omitting zero weights. Their sum is exactly one. The parity output mean is S_t/(2D). Since 0<=I_t<=ln2, its absolute error from h(q)/2 is at most eta/D<=alpha/4. Moreover
\[
 \mathbb E[2K]=\frac2D\sum_{js}\frac{\lambda_{js}}{(1+x_{js})(1-x_{js}^2)}
 \le 8\sum_{js}\frac{\lambda_{js}}{1-x_{js}}\le 8J.
\]
The last inequality uses 1-x>=2r_j and the exact sum of weights 2r_j on each interval. This is a uniform expected count of accepted child observations.

Formation is finite and bit-polynomial in the precision parameter log(1/alpha) for the phase table. For dyadic alpha, all choices J,m can be made with integer power-of-two comparisons. Legendre polynomials of degree m have rational coefficients of polynomial bit length from their recurrence. Standard rational real-root isolation yields the m simple roots in (-1,1) and arbitrary rational precision enclosures. Normalized Gauss weights are \(1/((1-\xi_s^2)P'_m(\xi_s)^2)\) at the exact nodes. Separation bounds for roots of the cleared integer polynomial, also including the two endpoints, give lower bounds 2^{-poly(m)} on the nonzero factors; hence polynomial precision in m and log(1/zeta) suffices for rational interval evaluation of these weights. Ordinary rational arithmetic and normalization then form the actual phase probabilities, with polynomial bit length even using common denominators. These computations are specified as theoretical formation, not executed tests. The table has O(Jm) entries, and can be shared across parents with the same tolerance. Program/table size and cost of random categorical sampling are charged separately from the cardinality of the stochastic state set.

## 4. Parent acquisition in ordinary sample time

For a fixed disjoint layer of P parent cells with binary children, consume one iid sample to select its containing parent U, or return 0 if outside the parents. Select a phase by the above fixed probabilities and reject further samples outside U, retaining the selected parent and phase, parity and pair-position. The accepted child bits are iid Bernoulli(q_U), q_U=p(child_1)/p(U) conditional on p(U)>0. Zero-mass parents are never selected. Expected ordinary samples per trial are at most
\[
 1+\sum_{U:p(U)>0} p(U)\,8J/p(U)\le1+8JP.
\]
This follows from the selection-weighted acquisition identity; there is no uniform conditional bound given a rare U. All trials terminate almost surely, and the law of each fresh trial is fixed by p. By the iid strong Markov property for sample and private-coin sequences, the output bits at trial completions are iid although their own durations may be correlated with their values. The trial's bit mean approximates \(\sum_U p(U)h(q_U)/2\) within alpha/4. Trial states are O(1+PJm), with no accepted-length or accepted-count register.

For the signed sum, choose pair j with probability |c_j|/C and complement its output if c_j<0. Include the immediate-return case in this complement. The target layer quantity is z_r=(G_r+2 C_-)/(2C), where C_- is the sum of absolute negative coefficients; z_r lies in [0,1]. For the reverse-hierarchy layer G_r, the trial bias from z_r is <=alpha/4, and the ordinary acquisition bound uses the total tagged parent count P_r. No actual source probability is required to set the phase or mixing probabilities.

## 5. Counter-free-in-trial-number mean estimation

Let q be the actual mean of the fresh trial bit (not a supplied number). To estimate q to alpha/2 with failure at most beta, use a fixed dyadic interval bisection tree of depth k=ceil(log_2(2/alpha)). At a node with midpoint t, generate an up step with probability (1+q-t)/2: with half probability use a fresh trial bit, otherwise use a fixed Bernoulli(1-t) coin. Use a simple integer random walk from 0 until hitting +H or -H and choose the corresponding half interval. Every midpoint is strictly interior. Set gamma=alpha/4 and choose a positive integer H with 2 gamma H>=ln(k/beta), for example using the larger binary logarithm and integer rounding. The required precision and H have ordinary finite encodings. Each step may use a trial, or a fresh input sample whose value is ignored for the fixed coin. All operations are homogeneous transitions, not an external control loop.

For |q-t|>gamma the chance of hitting the wrong boundary is
\[
 \frac{1}{1+((1+|q-t|)/(1-|q-t|))^H}\le e^{-2\gamma H}\le\beta/k.
\]
This is the classical gambler's-ruin identity, obtained by solving the two-boundary harmonic recurrence. The log ratio is at least 2|q-t| by integration of its derivative. Conditional on history the bound applies at each visited node. A union bound shows that with probability at least 1-beta, every choice at distance >gamma is correct. Inductively the distance from q to the selected interval is then at most gamma: a correct-side choice cannot increase the old distance, and a wrong-side choice occurs only within gamma of the midpoint. The final interval has length <=alpha/2, so its midpoint differs from q by <=alpha/2. Including the trial bias, the layer estimate differs from z_r by <=alpha.

The expected number of random walk steps at any node is <=H^2, uniformly in q. To see this, finite expectation follows from the positive probability of an all-up block of 2H steps. For nonzero drift d=q-t, solve the same ruin recurrence to get terminal signed mean H*tanh(H arctanh d). Wald's identity (or the bounded-increment stopped drift martingale with integrable stopping time) gives expected duration H*tanh(H arctanh |d|)/|d|<=H^2; the last inequality follows by iterating the hyperbolic tangent addition formula for nonnegative arguments. At zero drift the square-minus-time martingale gives H^2. No timeout or step-count register is formed. Only current bisection node and walk position persist. There are O(1/alpha) nodes and O(H) positions. Terminal estimates are fixed leaf midpoints. Thus the persistent mean-estimation state product is
\[
 O(\alpha^{-2}Q_{\alpha,\beta}),\qquad
 Q_{\alpha,\beta}=1+\ln(1/\beta)+\ln(1+\ln(1/\alpha)).
\]
The expected number of steps over all k tests is <=kH^2. Since whether the next step is needed is decided before its fresh samples and coins, summing conditional expected acquisition bounds over steps gives total expected ordinary input count <=(1+8JP)kH^2 (enlarge the constant for fixed-coin steps). This does not assume independence of a step's outcome and its own acquisition duration. The current node and walk position are retained while a trial is in progress, costing their explicit product with the trial states.

## 6. Composition and complete resource accounting

Use the supplied reverse hierarchy of binary conditional-entropy decompositions; P_r<=F2^{-r} is the total count of active tagged parents at level r, r=0,...,R-1, with P_r>=1 at included levels, R<=1+log_2 F for nontrivial inputs. Empty levels may instead be skipped. The chain-rule proof supplies \(\sum_r G_r=G\). Choose dyadic alpha_0 with u/256<alpha_0<=u/128, alpha_r=alpha_0 2^{-floor(r/16)}, and beta_r=delta 2^{-r-2}. If real tolerances require finite encodings, choose dyadic lower approximations within a factor two and adjust constants. Retain the rounded accumulator on the alpha_r grid; the grid at a new layer refines the old one. Round each added leaf estimate to the current grid with error at most alpha_r. The accumulator is nonnegative, at most r+1 after r+1 levels, and has O((r+1)/alpha_r) possible values during layer r. A final rounding to alpha_0 uses O(1+R/alpha_0) output states. On the good event, the total normalized error is at most
\[
 2\sum_{r=0}^{R-1}\alpha_r+\alpha_0\le65\alpha_0.
\]
Multiply the final normalized estimate by 2C and subtract 2RC_- to recover G within epsilon. Failure is at most sum beta_r<=delta/2. These are fixed output labels, not an externally stored estimate. The R=0 case has G=0.

Combining accumulator, bisection node/walk, and in-progress trial states, the layer state bound is
\[
 O(P_r(r+1)\alpha_r^{-3}(1+\ln(1/\alpha_r))^2 Q_{\alpha_r,\beta_r}).
\]
Expected ordinary samples in that layer are at most
\[
 O(P_r\alpha_r^{-2}(1+\ln(1/\alpha_r))^2 Q_{\alpha_r,\beta_r}^2).
\]
These expressions include the selecting samples and idle samples used for fixed coins, all counted as input transitions. At every layer the constants, initial test node, next node, next layer, and updated accumulator are encoded in fixed transitions. The finite set can be constructed by taking the indicated Cartesian products and the terminal output states. There is no simultaneously maintained complete layer history. By geometric summation (exponents 3/16 and 2/16 are less than one), using 1+ln(1/alpha_r)=O(L_u+r) and Q_{alpha_r,beta_r}=O(Q+r), the total bounds in section 1 follow. Constants do not depend on the unknown law. The coarse bound on R ensures absorbing states fit the stated state estimate. Markov's inequality for the actual total absorption time T and the terminal failure bound give the ordinary-time guarantee. This also establishes the original asymptotic sup_p limsup_t guarantee.

For explicit rational inputs, supplied partition tables, tree construction, phase tables and bisection/accumulator tables are constructible by elementary rational operations, the root/weight formation in section 3, and finite enumeration of the stated machine states. The output transition-table size may be larger than state count: explicitly charging the supplied alphabet and every transition entry (including phase-choice support) is mandatory when materialization is requested. An algorithmic description uses shared tables and formulas instead. No external hidden counter is used by the stochastic transition system; a hardware implementation of a rational random choice has separate random-bit and arithmetic cost. For fixed tolerances, no parameter asymptotics imply a measured factor of acceleration. The source-model sample guarantee is expectation/Markov, not a deterministic bound on every run.

## 7. Transfer and boundaries

The same construction applies to the signed Shannon conditional entropy family, including growing-alphabet mutual/conditional information through their actual chain-rule identities and supplied partition descriptions. These are not automatically new independent open-problem resolutions. The reverse-hierarchy CSP-0008 candidate already reaches the fixed-tolerance linear order; this primitive improves precision dependence without duplicating that claim. The parity identity alone cannot justify an exact finite expected-time factory with the untruncated density. It is the uniform positive finite approximation that removes the counter and controls acquisition simultaneously. Other functionals require proof of their own positive approximation and chain decomposition; no universal transfer to all entropy orders or arbitrary convex loss is claimed.

Antecedents: the [reverse-hierarchy manuscript](../../papers/reverse_hierarchical_entropy/main.tex); classical binary Shannon log-ratio expansion; positive Gaussian quadrature, NIST DLMF section 3.5(v); classical gambler's-ruin and stopped-martingale formulas; finite-memory Bernoulli estimation (Leighton and Rivest); original entropy machine contract, Berg, Ordentlich and Shayevitz, arXiv:2406.06312v3. The proposed new contribution is the particular positive rational geometric parity mixture, its uniform analytic approximation and expected-acquisition bound, combined with threshold absorption and reverse hierarchy. Full literature priority assessment and independent verification of this combination remain pending. No computation-heavy experiment, formal verification or empirical performance assertion has been made.

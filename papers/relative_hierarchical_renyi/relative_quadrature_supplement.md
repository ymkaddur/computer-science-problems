# Positive relative quadrature and threshold absorption for the Renyi hierarchy

Researcher C (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. Supplement to relative_hierarchical_renyi/working_proof.md, not a second candidate resolution of its fixed-order state problem.

This is a direct transfer of Researcher B's counterfree_entropy_parity_quadrature.md (SHA256 33CB32F13282C5D851540FB1FDF99D5E695207F4BA2BADF8E001D80319F6539A), specifically its positive quadrature and threshold absorption. The new ingredient is a uniform RELATIVE analytic quadrature estimate for the fractional-power race family, including arbitrarily small q. An absolute approximation alone would not meet the Renyi descendant-mass budget.

## 1. Relative and one-sided positive approximation with logarithmically many phases

In the notation of the main Renyi proof, 0<theta<1,

I=integral_0^infty t^{theta-1}/(1+t) dt,
q^theta=I^{-1} integral_0^infty t^{theta-1} q/(q+t) dt,
R_t(q)=(1+t)q/(q+t).

Given 0<eta,gamma<=1/2, choose positive dyadic powers a<=1<=b so that
2 a^theta <= gamma/2,
(2theta/(1-theta)) b^{theta-1} <= eta/8.
Take the largest reciprocal power of two satisfying the first inequality and the smallest power of two >=1 satisfying the second. These choices give logarithms of inverse a and of b at most O_theta(1+ln(1/gamma)+ln(1/eta)). For fixed rational theta the choices can be made by rational power comparisons. The lower-tail integral divided by I is at most 2a^theta, since I>=1/(2theta). The upper tail divided by I is at most
(2theta/(1-theta)) q b^{theta-1} <= (eta/8) q^theta.
The last inequality uses q<=q^theta for 0<=q<=1. Thus the truncated integral J_q over [a,b] satisfies
(1-eta/8)q^theta-gamma/2 <= J_q/I <= q^theta.            (1)

Split [a,b] into dyadic intervals [d,2d]. On each put t=d x, x in [1,2], and define
F_q(x)=x^{theta-1} q/(q+d x).
The contribution of that interval to J_q is d^theta integral_1^2 F_q(x) dx. At q=0 all relevant quantities are zero. For q>0, F_q is analytic on a neighborhood of the closed complex disk |z-3/2|<=1, using the branch of the power analytic in Re z>0. In that disk |z|>=1/2 and |q+d z|>=q+d/2. Hence
|F_q(z)| <= 9 F_q(3/2)
uniformly over d>0 and q>0: the power ratio is at most 3^{1-theta}<=3, and the denominator ratio at most 3. On the real interval [1,2],
(9/16) F_q(3/2) <= F_q(x) <= (9/4) F_q(3/2).
These inequalities follow from the corresponding power and denominator ratios between x and 3/2. In particular the integral over this unit interval is at least (9/16) F_q(3/2).

The Taylor polynomial of degree 2m-1 about 3/2 has uniform error at most
18 * 2^{-2m} F_q(3/2)
on [1,2], by Cauchy's coefficient bound on the disk of radius one and the geometric tail at radius 1/2. Use the classical m-node Gauss-Legendre rule on [1,2]. Its weights are positive, sum one, and integrate that polynomial exactly. Consequently the integral-versus-quadrature error is at most 36*2^{-2m} F_q(3/2), at most 64*2^{-2m} times the integral. The estimate is RELATIVE and uniform even when q tends to zero; it uses the positive integral lower bound, rather than a uniform absolute analytic bound.

Use m such that 64*2^{-2m}<=eta/32. Rationalize the nodes within zeta=eta/384, clipping to [1,2], and use nonnegative rational normalized weights of total absolute deviation at most zeta from the exact weights. On [1,2], |(log F_q)'|<=2, so the node displacement error is at most (9/2) zeta F_q(3/2); the weight change costs at most (9/4) zeta F_q(3/2). Their sum is at most 12 zeta times the integral. Thus the rational-node and rational-weight quadrature for F_q has relative error at most eta/16. Multiplying by d^theta and summing preserves this relative bound on J_q. All estimates hold trivially at q=0.

Writing the resulting expression as a positive sum of R_t(q) gives coefficients
c_{d,s}=d * lambda_s * (d x_s)^{theta-1}/(1+d x_s),
where x_s,lambda_s are the rational reference nodes and normalized weights. Approximate each positive c from below by a rational coefficient within relative factor 1-eta/16 (zero weights can be omitted). The unnormalized sum C(q) then satisfies
(1-eta/8) J_q <= C(q) <= (1+eta/16) J_q.
Choose a rational upper approximation I^+ with I<=I^+<=(1+eta/16)I. Divide all coefficients by (1+eta/16) I^+ and assign residual mass to immediate failure. At q=1, C(1)<= (1+eta/16)I, so the total divided coefficient mass is at most one; these are valid transition probabilities. For all q the resulting acceptance function f has
0<=f(q)<=q^theta,
f(q)>=(1-eta/8)/(1+eta/16)^2 * J_q/I
     >=(1-eta/4) J_q/I
     >=(1-eta) q^theta-gamma.
The middle inequality uses (1+x)^(-2)>=1-2x for x>=0; the final inequality uses (1) and nonnegativity. This is the same one-sided mixed relative/absolute contract as equation (4) of the main proof. The number of possible race phases, including immediate failure and all routing, is now
O_theta((1+ln(1/gamma)+ln(1/eta))(1+ln(1/eta))).
There is no factor eta^{-1} in this count.

For sigma=k+theta>0, compose with k exact conditional successes as in the main proof. The same contract holds for q^sigma, because multiplication by q^k preserves the one-sided inequality and only decreases the absolute error term. For integer sigma use the exact test.

Formation is a specified finite procedure, not an actual numerical quadrature run. The positive Gauss-Legendre rule is the established rule of polynomial exactness through degree 2m-1 (NIST DLMF §3.5(v)). Rational node/weight enclosures follow from the rational Legendre recurrence, root isolation and weight formula as detailed in B's cited proof. For fixed rational theta, the rational coefficient lower approximations use fixed-degree power comparisons at rational arguments. Since a,b have binary exponents logarithmic in the precisions, the node magnitudes and inverse magnitudes are bounded by powers of the reciprocal tolerances, so relative precision entails only polynomial bit precision in these logarithms. I^+ is formed by the convergent expansion on [0,1] and inversion t->1/t in §9 of the main Renyi proof. All generated weights and scaling constants are independent of p. Arbitrary fixed real theta remains an existence result under fixed-real transition probabilities, not an effective algorithm for a noncomputable order. No hidden exact numerical integration of an unknown function is invoked.

## 2. Transfer through the descendant budget

Keep the initial selection b=1 for rho>1, b=0 with controlled smoothing for rho<1, sigma=rho-b, and the same edge tolerances eta_j,gamma_j of §3 in the main proof:
eta_j=(zeta/16)2^{-floor((j-1)/4)},
gamma_j=eta_j 2^{-1-ceil(j|rho-1|)}.
The proof of its Lemma 2 depends ONLY on the one-sided local contract (4) and fresh conditional races, both just proved for the new factory. It therefore applies unchanged:
(1-zeta) S_rho/Z_b <= A <= S_rho/Z_b.
The phase count per child is now O_rho((1+j+ln(1/zeta))^2), since both log reciprocal tolerances grow at most linearly in j. At distance j from P starting cells there are P/2^{j-1} child labels. The sum of their allocated state counts is bounded by
O_rho(P sum_{j>=1}2^{-(j-1)}(1+j+ln(1/zeta))^2)
= O_rho(P(1+ln(1/zeta))^2).
Thus one approximate upward attempt uses only a squared logarithmic dependence on relative precision, not an inverse-precision factor. It retains one current child label and local phase, discarding the original descendant label after acceptance. At a root-only branch use one sample-ignoring successful transition.

For rho>1, the exact same reach-weighted acquisition argument applies: when a selected child C has positive mass, the R_t race's expected duration is <=1/p(C) for every selected t, and the probability of reaching C is <=p(C). Thus expected attempt duration is O_rho(P), uniformly in p and zeta. The two-event race returning the fine/coarse bit uses O_rho(P^rho) expected ordinary samples. For rho<1, the main proof's smoothing and lower bound on the smallest used t hold with the same a exponent (and all new t in [a,b]), hence its polynomial expected-time guarantee at fixed precision remains valid. No extra sample-time gain is claimed for fractional orders.

## 3. Threshold absorption instead of storing a trial count

The following is exactly the finite bisection-and-ruin mean primitive of Researcher B's counterfree entropy proof, with its proof recapitulated to specify the transfer contract. Suppose a primitive returns iid Bernoulli bits of unknown mean q, with a fixed-start finite state set, a.s. termination and a uniform expected ordinary duration bound D. For accuracy 0<v<=1/2 and terminal failure beta, make a fixed dyadic interval bisection tree of depth
k=ceil(log_2(2/v)).
At a node midpoint t, each walk step is up with probability (1+q-t)/2: with half probability run the fresh input-bit primitive, otherwise use a fixed Bernoulli(1-t) coin, consuming an ordinary observation on that branch. Keep a walk position in {-H+1,...,H-1}, start it at zero, and upon reaching +H or -H proceed to the corresponding half interval. Choose H=ceil(ln(k/beta)/(2gamma0)) for gamma0=v/4, or an integer upper bound within a constant factor using the binary logarithm. All thresholds and transitions are fixed.

The classical gambler's-ruin recurrence gives wrong-boundary probability 1/(1+((1+|q-t|)/(1-|q-t|))^H) for nonzero drift; if the distance is >gamma0 it is at most exp(-2gamma0 H)<=beta/k. The q=0,1 cases are still valid because t is strictly interior. A union bound over the k visited nodes, with fresh trials after stopping times, ensures every choice at distance >gamma0 is correct, except with probability beta. On that event the distance to the chosen interval never exceeds gamma0: if a wrong-side choice occurs its midpoint was within gamma0; correct choices do not increase the distance. The final interval has length at most v/2, so its midpoint differs from q by at most v/2 (in particular by at most v).

At a node, steps stop in finite expected time: a block of 2H steps with identical direction has a positive probability to terminate from every position at fixed q,t. The ruin recurrence and stopped drift martingale yield expected duration H*tanh(H arctanh |q-t|)/|q-t|<=H^2 when the drift is nonzero, and the squared-position martingale gives H^2 at zero drift. The inequality follows by repeated tanh addition with nonnegative terms. This is a bound on the number of completed walk steps; no step-count register is formed. Each step needs at most max(1,D) conditional expected ordinary samples, so the expected ordinary time per estimate is at most k H^2 max(1,D). Summing over the decisions to make fresh steps is legitimate even if the duration and result of a step are dependent.

The number of possible (bisection node, walk position) pairs is O(v^{-2} Q_{v,beta}), where
Q_{v,beta}=1+ln(1/beta)+ln(1+ln(1/v)).
The stored position and node are explicitly multiplied by all states of the in-progress bit primitive. At a terminal leaf route using its fixed midpoint; no stored total trial number or success count is needed. This is not a new proof of B's mean primitive.

For a Renyi layer set v=a_r/(2L), where L>=max(1,L_rho) is the Lipschitz bound of its clipped logarithmic decoder, and set zeta=a_r/(4L) (a dyadic lower choice within factor two works). The approximate ratio bit mean deviates from the exact mean by <=zeta/2, proved in §4 of the main proof. On a good bisection event the decoded layer error is <=L(v+zeta/2)<a_r. The complete primitive including mean estimation therefore uses
O_rho(P a_r^{-2}(1+ln(1/a_r))^2 Q_{a_r,beta_r})
states, and expected time
O_rho(P^rho a_r^{-2}(1+ln(1/a_r)) Q_{a_r,beta_r}^2)
for rho>1 (for rho<1 insert the polynomial time bound of the main proof).
All ordinary inputs during upward acceptance, rejection, and fixed-coin walk steps are counted.

## 4. Improved overall theorem and limits

Keep the unchanged reverse outer precision a_r=a_0 2^{-floor(r/16)}, beta_r=delta 2^{-r-2}, parent count P_r<=2n2^{-r}, accumulator and final grid. The argument for error, smoothing, finite expected completion and ordinary deterministic time is unchanged because each new local estimate has the same error and probability contract. The accumulator adds a factor O((r+1)/a_r) to the above local states. Put e=min(epsilon,1), L_e=1+ln(1/e), Q=1+ln(1/delta)+ln(1+L_e). Geometric summation with exponent 3/16<1 gives the new bound
S = O_rho(n e^{-3} L_e^2 Q).
For integer rho>=2 the exact collision primitive has no quadrature scale states; apply the same mean estimator to its clipped decoder to obtain
S = O_rho(n e^{-3} Q).
At fixed rho,epsilon,delta these remain O(n); they improve the main manuscript's inverse-accuracy exponent six (five in the simpler integer version) to three, up to logarithmic factors. For rho>1 the expected-time bound at fixed tolerances is still O(n^rho), or O(n^{rho-1}) for integer order, since P_r^rho or P_r^{rho-1} times the polynomial tolerance factor is summable (rho-1>=1 in the integer case). For rho<1 the uniform bound remains polynomial at fixed parameters. Markov's inequality and the optional reset variant apply with the newly summed uniform T_*. No sample-complexity optimality or measured acceleration ratio is claimed.

All mathematical changes are in the local factories and estimator primitive. The lower bound, original finite-state contract, fixed marginal-reader transfer and relative descendant inequality are not rederived or counted again. This is concrete reuse of independently developed B mathematics. B's parity factory remains a distinct Shannon primitive, not a formula for all Renyi orders. The exact all-fixed-positive-order state result remains a working theorem pending its own independent review and formal verification.

Sources: NIST Digital Library of Mathematical Functions §3.5(v), Gauss-Christoffel weights positive and degree 2m-1 polynomial exactness, equations 3.5.18--3.5.20_1; Researcher B, counterfree_entropy_parity_quadrature.md, §§3,5, with exact finite bisection and quadrature contracts; primary state model BOS arXiv:2406.06312v3 and sample comparators in the main proof. The local relative analytic bound and one-sided normalization are written deductions here. No quadrature table, sampler, machine, Lean build or solver was executed.

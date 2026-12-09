# Finite-state information budgets and sharp binary-entropy precision bounds

Researcher B. AI-assisted working proof, 9 December 2026.
Maturity: WORKING_PROOF. Independent review, formal verification and complete priority assessment pending.

## 1. Contract and results

Consider any fixed-initial-state, time-homogeneous randomized machine with S states. It reads one fresh iid sample from an unknown law p per transition, and its decoder d(i) assigns a fixed real estimate of G(p) to each state i. Assume the criterion

  sup_p limsup_{t -> infinity} Pr_p(|d(M_t)-G(p)|>epsilon) <= delta

for epsilon>0 and 0<delta<1/2. The supremum may be restricted to a stated family of laws. There is no assumption of irreducibility, stationarity, aperiodicity, a stopping signal, deterministic transition rules or a fixed sample limit. The machine may depend on the alphabet and tolerances, but not on the unknown p.

**Theorem 1 (affine-mixture information budget).** Let p0,p1 be two fixed input laws on the same alphabet, and set

  p_theta=(p0+e^theta p1)/(1+e^theta),  theta in R.

Suppose G(p_theta) is continuous on a finite interval [a,b], a<b, and the absolute difference of its endpoint values is R>0. Put m=floor(R/(3 epsilon)) and L_delta=(1-2 delta) ln((1-delta)/delta). Every machine satisfying the criterion on this path obeys

  S-1 >= 2 L_delta m^2/(b-a).

For m=0 the bound is trivial. In particular for epsilon<=R/6 and delta<=1/4, the state lower bound is Omega((R/epsilon)^2 ln(1/delta)/(b-a)). No sample complexity assumption is used.

**Theorem 2 (entropy consequence).** Write H in bits and S_H(n,epsilon,delta) for the minimax state complexity of Shannon entropy on n symbols in the original criterion. There exist universal c,c'>0 such that for every n>=2, 0<epsilon<=c log_2 n and 0<delta<=1/4,

  S_H(n,epsilon,delta) >= 1+c' (log_2 n)^2 epsilon^(-2) ln(1/delta).

For sufficiently small fixed epsilon and delta<1/2, retain separately the published Omega(n) lower bound of Berg--Ordentlich--Shayevitz. The maximum, not the product, of those independently justified lower bounds is established.

**Theorem 3 (sharp binary precision/confidence).** For n=2, sufficiently small epsilon>0 and 0<delta<=1/4,

  S_H(2,epsilon,delta) = Theta(epsilon^(-2) ln(1/delta)).

An explicit count-only homogeneous randomized machine achieves the upper bound. Its error guarantee holds at every deterministic ordinary sample time above O(m_0 ln(m_0/delta)), with m_0=ceil(128 epsilon^(-2) ln(4/delta)); the asymptotic bound itself has no sample restriction. This result is independent of the earlier reverse-hierarchy construction for large alphabets and is not another count of that registered fixed-tolerance problem.

## 2. Positive-polynomial representation of the limiting state law

Write P0 and P1 for the transition matrices averaged over the two input laws. Each row is stochastic. On the mixture family,

  P(theta)=(P0+e^theta P1)/(1+e^theta).

The union of positive-probability arcs of P0 and P1 is the support graph at every finite theta. Restrict to states reachable from the fixed initial state in this graph; their number s is at most S. They form a closed state set for every theta. A proof-only reset with probability lambda in (0,1) gives

  Q_lambda(theta)=(1-lambda)P(theta)+lambda 1 xi,

where xi is the fixed initial point law (the proof also works for a fixed random initial law after restricting to its reachable support). The reset chain is irreducible on these states: from any state a reset reaches the initial state, and from it a positive path reaches every retained state. Its unique stationary law is

  pi_lambda(theta)=lambda sum_{t>=0}(1-lambda)^t xi P(theta)^t.

This identity follows by summing the matrix geometric series, or by stationarity under the reset kernel. The reset is a proof device, not a change to the original machine or its resource count.

Use the finite Markov chain tree theorem. Each unnormalized root weight is the sum over directed spanning in-trees toward that root of products of s-1 transition entries. Clearing the common factor (1+e^theta)^(-(s-1)), each entry's numerator is

  (1-lambda)[(P0)_ij+e^theta (P1)_ij]
       +lambda (1+e^theta) xi_j.

Expanding the tree products according to which terms use the reset gives root polynomials of the form

  sum_{j=0}^{s-1} lambda^j (1-lambda)^(s-1-j) A_{ij}(e^theta),

where every A_{ij}(x) has nonnegative coefficients and degree at most s-1. Let j0 be the least reset exponent for which some A_{ij0} is not identically zero. Nonnegative coefficients imply that the denominator's corresponding sum is positive for every x>0. Thus j0 is independent of theta. Dividing by lambda^j0 and taking lambda down to zero proves existence of the Abel limiting law pi(theta), with representation

  pi_i(theta)= [sum_{k=0}^{s-1} a_{ik} e^(k theta)] /
              [sum_{j=1}^s sum_{k=0}^{s-1} a_{jk} e^(k theta)],

where all a_{ik}>=0 and not all vanish. States with zero numerator have zero mass for every finite theta and are harmless. Coefficients need not be computed; this is a structural representation, not a free enumeration of trees. It handles multiple recurrent classes, periodic chains and boundary-supported p0 or p1. For s=1 use the empty tree of weight one.

The original error bound also holds under pi(theta): fix theta and an error event determined by its decoder and target. The finitely many early terms in its Abel mean have weight tending to zero, and sufficiently late probabilities are at most delta+gamma for any gamma>0. Taking lambda down to zero and then gamma down to zero proves pi(theta)(error)<=delta. No uniform convergence of the original chain in theta is required.

This representation is the positive-polynomial method underlying Leighton--Rivest's classical finite-memory bias analysis. The reset handling follows the fixed-initial-state approach used in Researcher C's affine-fiber lemma. The new use below is a confidence-sensitive *integrated* budget on discriminability, not an assertion of priority for the tree representation.

## 3. Exponential-family budget and multiple accuracy intervals

Define the auxiliary joint law on (i,k) by

  mu_theta(i,k)=a_{ik} exp(k theta-F(theta)),
  F(theta)=ln(sum_{i,k} a_{ik} exp(k theta)).

The marginal on i is pi(theta). The support is fixed, F'=E_theta k lies in [0,s-1], and F''=Var_theta(k)>=0. These are direct derivatives of the finite positive sum. In particular

  F'(b)-F'(a) = integral_a^b Var_theta(k) dtheta <= s-1.

No observed or stored statistic k is postulated; it is a proof-only latent exponent. For theta<phi, direct substitution in relative entropy (in natural units) gives

  D(mu_theta || mu_phi)=F(phi)-F(theta)-(phi-theta)F'(theta),
  D(mu_phi || mu_theta)=F(theta)-F(phi)+(phi-theta)F'(phi).

Adding gives the exact symmetric identity

  D(mu_theta || mu_phi)+D(mu_phi || mu_theta)
        =(phi-theta)(F'(phi)-F'(theta)).

By data processing, the same sum for the actual state laws pi is no larger. This is simply the log-sum inequality applied to the marginalization over k, including zero-coefficient entries.

If |G(p_phi)-G(p_theta)|>2 epsilon, the two closed success intervals in decoder space are disjoint. Let A be the successful-state event for theta. Then pi_theta(A)>=1-delta and pi_phi(A)<=delta. The binary log-sum inequality gives

  D(pi_theta || pi_phi) >= L_delta,
  D(pi_phi || pi_theta) >= L_delta.

Indeed among binary probabilities u>=1-delta and v<=delta, D(Bern(u)||Bern(v)) is minimized at u=1-delta and v=delta; this follows from differentiation in the interior (increasing in u and decreasing in v for u>v), with endpoints handled by limits. The reverse divergence has the same minimum. Positivity on the fixed support ensures that a zero-probability event cannot secretly satisfy one of these inequalities with finite contradictory probabilities. Consequently

  F'(phi)-F'(theta) >= 2 L_delta/(phi-theta).

Assume without loss that the target's value increases by R between a and b (otherwise negate G). By continuity choose a=theta_0<theta_1<...<theta_m<=b so that G(p_theta_i)=G(p_a)+3 i epsilon, for m=floor(R/(3 epsilon)); choose each successive first crossing of the next level. Global monotonicity of the target is unnecessary: continuity and the final endpoint guarantee each crossing. The adjacent target differences are strictly greater than 2 epsilon. Apply the preceding inequality to every disjoint consecutive interval and sum:

  S-1 >= s-1 >= F'(theta_m)-F'(a)
      >= 2 L_delta sum_{i=1}^m 1/(theta_i-theta_(i-1))
      >= 2 L_delta m^2/(b-a).

The last step is Cauchy--Schwarz and the sum of interval lengths is at most b-a. This proves Theorem 1 with all confidence dependence explicit. For epsilon<=R/6, m>=R/(6 epsilon); for delta<=1/4, 1-2 delta>=1/2 and 1-delta>=sqrt(delta), giving L_delta>= (1/4)ln(1/delta).

The point of summing disjoint intervals is that a large local sensitivity of the state law cannot occur everywhere at no cost: the full variation of the mean tree exponent is at most s-1. A two-point testing bound alone would not give the squared range-to-accuracy ratio.

## 4. Entropy lower bound and generality

For n>=3 take p0 supported on one symbol and p1 uniform on the other n-1 symbols. With q=e^theta/(1+e^theta),

  H(p_theta)=h_2(q)+q log_2(n-1),

where h_2 is binary entropy in bits. At theta=-ln 3 and theta=ln 3 the respective q are 1/4 and 3/4; the binary terms agree. The endpoint difference is R=(1/2)log_2(n-1)>= (1/4)log_2 n and the interval length is 2 ln 3. All these laws are allowed in the original entropy problem. For n=2 take p0,p1 the two point masses and q from 1/8 to 1/4; theta ranges from -ln 7 to -ln 3, and R_2=h_2(1/4)-h_2(1/8)>0. Positivity follows from the derivative of binary entropy on (0,1/2).

Set c0=min(1/4,R_2)>0 and L0=max(2 ln 3,ln(7/3)). Theorem 1 gives, for epsilon<=c0 log_2 n/6 and delta<=1/4,

  S_H(n,epsilon,delta)-1
      >= [c0^2/(72 L0)] (log_2 n)^2 epsilon^(-2) ln(1/delta).

This is Theorem 2. It strengthens the published output-quantization lower bound in the varying-precision regime. Combine with the known linear-in-n bound by taking their maximum. At fixed tolerances the latter still dominates the logarithm-squared term for sufficiently large n, so the new bound does not overturn C's candidate Theta(n) fixed-tolerance result.

Theorem 1 applies with the same proof to any continuous target on a mixture path, including any nonconstant continuous property on a finite probability simplex. For such a property choose a pair of different target values, then choose finite logit endpoints sufficiently close to those laws that the difference remains positive by continuity. The implicit constants depend on the path's endpoint difference and length. The result also applies to vector estimation when any fixed scalar component or Lipschitz readout separates the endpoints with the corresponding error tolerance. For mixtures on disjoint supports the entropy example has a growing range even on a fixed-length logit interval. No analogous growing-range claim is made for arbitrary properties without exhibiting such a path. This is a general reusable transfer theorem, not a claim that the resulting corollaries are distinct open problems.

## 5. Binary matching construction with no stored sample array

Let q be the Bernoulli parameter and m_0 a positive integer. Use the m_0+1 states k=0,...,m_0, initial state 0, fixed decoder h_2(k/m_0). At an incoming bit 1, increment k with probability (m_0-k)/m_0; at an incoming bit 0, decrement k with probability k/m_0. Otherwise stay. This is the classical count-only binomial stationary chain (Samaniego; Leighton--Rivest; also explicitly used for bias estimation by Berg--Ordentlich--Shayevitz). All transition probabilities conditional on the input bit are rational, fixed and require no unknown q. At 0<q<1 the chain is irreducible and aperiodic; detailed balance gives the Binomial(m_0,q) stationary law. At q=0 or q=1 it converges to the appropriate endpoint. The entropy output is the fixed decoder and can be clipped to [0,1].

For an ordinary-time mixing bound, represent the count process in a proof-only system of m_0 labeled bits: each step chooses a uniformly random slot and replaces its bit with the new iid observation. The number of ones follows exactly the stated count transitions, regardless of slot configuration. Couple the all-zero initial slots with stationary iid Bernoulli(q) slots by common choices and observations. Once every slot has been refreshed, the two configurations agree; the chance that some slot has not been refreshed by time t is at most m_0(1-1/m_0)^t<=m_0 exp(-t/m_0). Therefore the actual count distribution differs from stationary by total variation at most this bound, uniformly in q including q=0,1. The proof-only bits are not retained by the machine.

A sharp stationary tail bound for entropy avoids the spurious log(1/epsilon) factor of a global entropy modulus in the raw parameter q. Let b(x)=-x^2 log_2(x^2) for 0<x<=1, b(0)=0. Its derivative has absolute value <=8 on [0,1] (including the continuous derivative at 0): use x|ln x|<=1/e, e>2 and ln 2>1/2. Thus for p,q in [0,1],

  |h_2(p)-h_2(q)|
    <= 8 (|sqrt(p)-sqrt(q)|+|sqrt(1-p)-sqrt(1-q)|)
    <= 8 sqrt(2) H_E(p,q),

where H_E^2 is the sum of squares of the two square-root differences. In natural units, D(Bern(p)||Bern(q))>=H_E(p,q)^2. For positive probabilities this follows by Jensen from D>=-2 ln(sqrt(pq)+sqrt((1-p)(1-q)))>=2(1-sqrt(pq)-sqrt((1-p)(1-q))); boundary values follow by limits or infinite divergence.

At stationarity K~Binomial(m_0,q). For q in (0,1), the elementary Chernoff binomial bounds give

  Pr(D(Bern(K/m_0)||Bern(q))>c) <= 2 exp(-m_0 c).

For clarity, on either side of q the divergence is monotone away from q. The qualifying lattice values on that side form one tail, whose first threshold x satisfies divergence >c. Apply the usual exponential Markov inequality with its optimized tilt, giving exp(-m_0 D(Bern(x)||Bern(q))). If the tail is empty its probability is zero; the endpoint tilts are interpreted as limits. Thus there is no prefactor depending on m_0. The stationary count is deterministic at q=0,1, and its entropy is then exact.

Set c=epsilon^2/128. The displayed square-root bound implies stationary entropy-error probability <=2 exp(-m_0 epsilon^2/128). Choose m_0>=128 epsilon^(-2) ln(4/delta). Then this is <=delta/2. At every deterministic ordinary sample time t>=m_0 ln(2m_0/delta), the coupling bound contributes <=delta/2. Consequently the original uniform asymptotic criterion also holds. This proves the matching upper bound in Theorem 3, with no external clock, no stored sample array, and no separate counter of accepted samples. Sampling a rational transition coin has its usual implementation cost, outside the mathematical state-count convention. The fixed real entropy decoder is permitted by the original contract; if rational outputs are required, approximate its finite entries within epsilon/2 and use epsilon/2 in the statistical bound. Standard logarithm approximation has charged polynomial-bit formation in m_0 and log(1/epsilon). For the original fixed-real convention no approximating table is needed for the existence theorem.

More generally, any scalar function of a Bernoulli parameter that is Lipschitz in H_E has the same upper dependence on epsilon and delta, with its Lipschitz constant charged. For a fixed continuous nonconstant such function, Theorem 1 supplies a matching order for sufficiently small epsilon. This includes entropy of the known disjoint-support mixture family above, with Lipschitz constant O(1+log n); it does not give a general upper bound of that size for arbitrary unknown n-symbol laws. The actual scalar reader and any supplied grouping are part of the protected contract.

## 6. Source alignment, verification and scope

- Original entropy model: Berg, Ordentlich, Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE TIT 71(5), 3334--3349, 2025, arXiv:2406.06312v3 (23 April 2025). Original HTML equations (1)--(3), Theorems 1--3, Section VII, and the lower-bound reduction were inspected. Their stated entropy lower bounds are order n in the appropriate fixed-error regime and log n/(2 epsilon) from output quantization. The new derivation targets the high-probability precision/confidence regime. No claim is made that the literature contains no equivalent stronger lower bound.
- F. T. Leighton and R. L. Rivest, *Estimating a Probability Using Finite Memory*, IEEE TIT 32(6), 733--742 (1986), DOI 10.1109/TIT.1986.1057250. The classical positive-polynomial representation, binomial-chain estimator, and order 1/S asymptotic mean-square lower bound are antecedents. Mean-square lower bounds alone do not automatically yield the high-probability bound with its confidence dependence. The present proof uses symmetric relative entropy and disjoint parameter intervals. A full priority comparison with their proof, Hellman--Cover binary testing and later finite-memory surveys is still required.
- The upper binomial chain is prior machinery, not a newly invented bias estimator. The square-root entropy modulus and its combination with the tail and path-information proofs give the stated matching restricted high-confidence result. Researcher C's affine-fiber lemma motivates the reset treatment; it is not used as an unproved lower-bound premise here.
- This analysis is symbolic. There is no tree enumeration, sample simulation, precision benchmark, hidden computation at the estimator, or claim about the time to perform independent scientific discovery. Every theorem is a working result until independent review and required formal verification. The entropy order for arbitrary n and jointly varying tolerances is not fully determined by these bounds. They are additional constraints on future resource-elimination mechanisms, not extra certified resolutions of the fixed-tolerance registry question.

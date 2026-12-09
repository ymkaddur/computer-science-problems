# Cell-resolved log-ratio accumulation for finite-memory information estimation

Status: WORKING_PROOF; original written mathematical argument; independent review, priority assessment and formal verification pending.
Date: 2026-12-09.
Author: Researcher C (AI-assisted mathematical research).

## 1. Contract and result

The input is an iid sequence on a finite alphabet X with unknown law p. A randomized time-homogeneous finite-state machine starts at a fixed state; its transition uses one fresh observation and private randomness, and its decoder is a fixed function of the state. The target criterion is

sup_p limsup_{t -> infinity} Pr_p(|estimate_t - target(p)| > epsilon) <= delta.

There is no external clock, uncounted persistent sample, or input-dependent advice. Fixed real transition constants are permitted in this state-count model. This is the contract of Berg, Ordentlich and Shayevitz, Memory Complexity of Estimating Entropy and Mutual Information, IEEE Transactions on Information Theory (2025), arXiv:2406.06312v3, equation (3).

Let j index finitely many supplied pairs of nested partitions (fine B_j, coarse A_j) of X, with a fixed coefficient c_j. Remove zero coefficients. Put C=sum_j |c_j|>0, F=sum_j |B_j|, W=sum_j |c_j||B_j|, and let B>=1 bound the number of fine cells in each coarse cell of every pair. Let G(p)=sum_j c_j H(B_j|A_j) in natural units. We construct an estimator of G/ln 2 with

S <= 2(M+1) F L = O_{epsilon,delta,C}( F (1+ln B)^2 )

for all p, with explicit M,L below. B=1 is trivial (constant zero); C=0 is likewise trivial. The general state count holds for fixed positive epsilon and 0<delta<1, with no restriction on alphabet probabilities. In particular S_H(n)=O_{epsilon,delta}(n(1+ln n)^2). This improves the previously derived scale-interleaved upper bound O(n ln^2 n ln ln n / ln ln ln n) at fixed tolerances by eliminating the truncated-exponential success counter. It does not settle the linear-state entropy question.

The construction uses a cell-resolved rather than already-averaged log ratio. The decisive inequality is that the aggregate second-order log error has a bound independent of the logarithmic range.

## 2. Positive cell integrands and their squared mass

For a fine cell b contained in its coarse cell A, put p_b=p(b), p_A=p(A), and v=p_b/p_A if p_b>0. Define

g_v(t)=1/(1+v exp(t)), rho(t)=g_1(t),
h_b(t)=p_b[g_v(t)-g_1(t)].

Set h_b identically zero for p_b=0. For positive p_b, 0<v<=1 and 0<=h_b<=p_b. Integration of the two logistic functions (or substitution z=exp(t)) gives

integral_R (g_v-g_1) dt = ln(1/v).

For t<=0, the difference is at most exp(t); for t>=0 it is at most exp(-t)/v. The weighted reciprocal mass sum is

sum_{b:p_b>0} p_b/v = sum_A p_A number_of_positive_fine_cells(A) <= B.

Consequently, truncation to [-A_0,U] costs at most exp(-A_0)+B exp(-U) for each conditional entropy. Choose

eta=min(epsilon ln 2,C,1),
A_0=ln(16C/eta), U=ln(16CB/eta), D=A_0+U,
Delta_0=eta/[32C(1+C)], L=ceil(D/Delta_0), Delta=D/L,
t_l=-A_0+l Delta, 0<=l<L.

The summed truncation cost over signed coefficients is at most eta/8. Each g_v and g_1 is decreasing in t, with range at most one; the left Riemann sum error for their difference is at most 2 Delta. Weighted summation therefore adds at most 2 C Delta <= eta/16. In particular

|G - sum_{j,b,l} Delta c_j h_b(t_l)| <= 3 eta/16.

Next, p_b<=v and x ln(1/x)<=1/e on [0,1] imply

sum_b p_b^2 ln(1/v) <= (1/e) sum_b p_b = 1/e.

Since h_b^2 <= p_b h_b, the same finite-grid error bound gives

Delta sum_{b,l} h_b(t_l)^2 <= sum_b p_b^2 [ln(1/v)+2 Delta]
                              <= 1/e+2 Delta < 1

for each partition pair. We have Delta<=1/32 and Delta C<=1/32. The elementary integral bound |ln(1+u)-u|<=u^2 for |u|<=1/2 now yields

G^sharp(p)=sum_{j,b,l} ln(1+Delta c_j h_b(t_l)),
|G^sharp-G| <= 3 eta/16 + Delta sum_j c_j^2
             <= 7 eta/32 < eta/4.

This is the key elimination: no polynomial approximation of exp of an averaged signal, and hence no success count of increasing order. The squared-mass budget, rather than a uniform per-log approximation accuracy of order 1/ln B, pays for the logarithmic linearization. Signs of c_j are permitted.

## 3. Two-state cell race

For each preassigned cell b and grid scale t_l, its label and scale are determined by the current position. At a start state, with probability 1/2 skip and output a temporary bit Z=0 immediately. Otherwise use the fresh observation: if it lies in b and an independent coin of probability 1-rho passes, enter the one auxiliary race state; otherwise finish with Z=0.

In the race state, with the next fresh observation, succeed (Z=1) if it lies in A minus b and a rho coin passes; fail (Z=0) if it lies in b; otherwise remain. These cases are disjoint. The exit and success probabilities per step are

d=rho(p_A-p_b)+p_b = rho p_A+(1-rho)p_b,
r=rho(p_A-p_b).

If p_b>0, d>0. The success probability of the race is r/d=(1-v)g_v. Its entry probability is w=p_b(1-rho)/2. Since

g_v-g_1=(1-rho)(1-v)g_v,

the episode's temporary bit has expectation w r/d=h_b/2. When p_b=0 the auxiliary state is never entered; no undefined ratio is used. If p_b=p_A, the signal is zero, as required.

For a uniform finite-time bound and to remove any issue concerning rare-cell exits, first add an abort coin of probability

lambda=min(1/2, eta/(32 D W))>0

to each race step. Abort terminates with Z=0, otherwise run the original race step. Then d_lambda=lambda+(1-lambda)d >= d and >=lambda, r_lambda=(1-lambda)r. Define h_b^lambda=2w r_lambda/d_lambda, including zero when w=0. For positive p_b,

h_b-h_b^lambda = 2w (r/d) lambda/d_lambda <= lambda,

because 2w<=d<=d_lambda and r/d<=1. Thus in particular 0<=h_b-h_b^lambda<=2lambda for every cell. Each log's derivative in its argument is bounded by 2 on the relevant interval. Define

G_lambda^sharp=sum_{j,b,l} ln(1+Delta c_j h_b^lambda(t_l)).

The total perturbation is at most 4 lambda D W <= eta/8. Therefore

|G_lambda^sharp-G| <= 3 eta/8.

The modified race has expected bit h_b^lambda/2. The mean episode length is ell=1+w/d_lambda<=3/2, uniformly over p and every position, as w<=d/2. This bound does not require independence of episode duration and output. Without the abort, the same mean bound applies whenever entered, but a uniform per-race exit floor does not follow.

## 4. Embedded chain and exact ordinary-time concentration

Write K=FL for the number of cell-scale positions in one block. Fix any order of these positions, indexed by u=0,...,K-1. Let g_u denote ln(1+Delta c_j h_b^lambda(t_l)) at position u. The sum of the g_u is G_lambda^sharp, abbreviated G_* in this section.

Choose

R=C ln B+eta,
h=min(eta/8, eta^2/[32 ln(4/delta)]),
M=ceil(2R/h), x_a=-R+a h, 0<=a<=M,
N=(M+1)K, gamma=exp(-R/K)/8.

The machine position k=aK+u has a start state and one race state. At the end of its bit-generation episode (including immediate finish), make one of three mutually exclusive moves: up with probability gamma exp(-x_a/K)(1+2 Delta c_j Z), down with probability gamma, or hold with the remaining probability. Suppress attempted moves outside 0,...,N-1 by holding instead. Each move and all of its randomization are part of the transition which completes the episode. No bit is stored afterwards.

These probabilities are nonnegative and their sum is at most one: x_a>=-R, gamma<=1/8, and |2 Delta c_j|<=1/16. Embedded at the episode starts, this is a finite birth-death chain, with upward rate at interior edges gamma exp(-x_a/K)(1+Delta c_j h_b^lambda), downward rate gamma. Its stationary probability pi_k is positive and satisfies the adjacent ratio

pi_{k+1}/pi_k=exp(g_u-x_a/K).

All adjacent edges have positive rates for every p, including degenerate laws. Across K steps from position (a,u) to (a+1,u), one uses K-u thresholds x_a and u thresholds x_{a+1}. Hence

ln[pi_{(a+1)K+u}/pi_{aK+u}] = G_* - x_a -(u/K)h.

This proves directly that

pi(a|u) proportional to exp[-h(a-mu_u)^2/2],
q=(G_*+R)/h, mu_u=q+1/2-u/K.

The deterministic bias bound and |G|<=C ln B imply q in [0,M].

For the upper tail x_a-G_*>eta/2, let r0=floor(eta/(4h))>=eta/(8h). The index a-r0 is feasible since a-q>eta/(2h) and q>=0. The log weight advantage at the shifted index is

h r0 (a-mu_u-r0/2) >= eta^2/(32h),

using h<=eta/8, |mu_u-q|<=1/2 and r0<=eta/(4h). The shift is injective. Summing shifted weights and dividing by the original normalizer gives an upper-tail probability <=exp(-eta^2/(32h)). The lower tail follows by shifting up r0; feasibility follows from q<=M. Thus

Pr_pi(|x_a-G_*|>eta/2 | u) <= 2 exp(-eta^2/(32h)) <= delta/2

for every phase u.

Ordinary time is not episode time. Write w_u,d_lambda,u for the entry and exit probabilities, ell_u=1+w_u/d_lambda,u, and bar_ell=sum_k pi_k ell_u. The actual stationary probabilities of the nonlazy machine are

mu(start,k)=pi_k/bar_ell,
mu(race,k)=pi_k w_u/(d_lambda,u bar_ell).

The race-state balance follows from its entry and self-loop; the start-state balance is exactly the embedded return-chain balance. These weights sum to one. Unreachable race states have zero mass. Summing the two weights gives position mass pi_k ell_u/bar_ell. Since ell_u is independent of level a, conditional on u the ordinary-time level law is the same Gaussian as above. Mixture over u preserves the tail bound. This explicit occupancy argument neither assumes equal phase durations nor independently samples a stationary phase.

Add laziness 1/2 to every ordinary transition (ignore that sample). This preserves mu and makes the reachable chain aperiodic. The start states communicate because of the positive immediate-skip up and down moves; every reachable race state communicates with its start component via exit. Thus the reachable finite chain is irreducible, with convergence from the fixed initial start state k=0.

Decode x_a/ln 2 from either state at position k; clip to the known target range where appropriate, which cannot worsen error. The stationary bad-event probability is at most delta/2 since 3 eta/8+eta/2<eta<=epsilon ln 2. Pointwise convergence for every p implies the original sup_p limsup_t guarantee. No limiting interchange is necessary.

There are exactly two allocated states per position, so S<=2(M+1)FL, with L=O_{epsilon,C}(1+ln B), M=O_{epsilon,delta,C}(1+ln B). There is no scale register, held random cell, repeated-success counter, independent entropy estimate, or stationary-distribution calculation outside this count. The preassigned cell-scale position is counted, not free.

## 5. Optional uniform sample-time guarantee

The following explicit conservative bound shows finite-time uniformity without numerical mixing experiments. It is not a claim of improved sample complexity over earlier constructions.

Since |ln(1+z)|<=2|z| for |z|<=1/2, the positive integral and quadrature bounds imply

sum_u |g_u| <= V=2(C ln B+2 C Delta).

For z=u/K and k=aK+u define

psi(k)=(G_*+R)(k/K) - h(k/K)(k/K-1)/2,
beta=V+h/8, J0=2 Delta C+(R+h)/K.

From the adjacent-ratio identity,

ln(pi_k/pi_0)-psi(k)
 = sum_{v<u}g_v - z G_* + h(z^2-z)/2.

The first two terms together have absolute value <=sum_v |g_v|, because each coefficient has magnitude <=1. Thus the difference is bounded by beta. The reference exp(psi) is unimodal on the integer interval by concavity. Every adjacent log ratio has absolute value <=J0.

For any real f0 on positions, the variance identity and path Cauchy-Schwarz give

Var_pi(f0) <= N^2 exp(2 beta+J0) sum_{k=0}^{N-2} pi_k [f0(k+1)-f0(k)]^2.

Indeed, the crossing-pair mass at an edge is (sum_{i<=k} pi_i)(sum_{j>=k+1} pi_j). On at least one of the two sides unimodality bounds psi by its adjacent endpoint value. The comparison to pi then bounds that side's mass by N exp(2 beta) max(pi_k,pi_{k+1}) <= N exp(2 beta+J0) pi_k. The other side has mass <=1, and each path length is <=N. This proves the inequality, without enumerating states or pairs computationally.

Let P denote the nonlazy ordinary transition and E(f)=(1/2) sum_{s,t} mu_s P(s,t)[f(t)-f(s)]^2. No reversibility of P is required. Put f0(k)=f(start,k) and extend f0 to the race states at that position. The direct entry edges imply

sum_s mu_s (f(s)-f0(s))^2 <= 2 E(f)/lambda

because mu(race,k)/[mu(start,k)w_u]=1/d_lambda,u<=1/lambda on reachable races. On every nonboundary upward edge, the immediate-skip probability gives a direct start-to-start transition of probability at least a_*=(1/2)gamma exp(-(R+h)/K). Thus

E(f) >= a_*/(2 bar_ell) sum_k pi_k [f0(k+1)-f0(k)]^2.

The ordinary position distribution has density ell_u/bar_ell <=3/(2 bar_ell) relative to pi. By minimizing squared deviations over constants,

Var_mu(f0) <= (3/a_*) N^2 exp(2 beta+J0) E(f).

Combining the two variance bounds,

Var_mu(f) <= C_* E(f),
C_*=4/lambda + (6/a_*) N^2 exp(2 beta+J0).

For Q=(I+P)/2, Jensen contraction in L2(mu) and stationarity imply
||Qf||^2 <= ||f||^2 - E(f)/2 on centered functions. In detail the cross term is <f,Pf>=||f||^2-E(f), while ||Pf||^2<=||f||^2. The identical argument applies to the adjoint, so total variation distance from stationarity after t lazy steps, from the fixed initial start state, is at most

(1/2) exp(-t/(4 C_*))/sqrt(mu(start,0)).

Each whole or partial block contributes at most V+R to ln(pi_k/pi_0), because sum |g_u|<=V and -x_a<=R. Hence pi_0>=exp(-A_*)/N, A_*=(M+1)(V+R), and mu(start,0)>=2 exp(-A_*)/(3N). At every integer time

t >= ceil(4 C_* [ln(1/delta)+(A_*+ln(3N/2))/2])

the total variation distance is <=delta/2, and the estimation error probability is <=delta. For fixed tolerances and C, the displayed bound is polynomial in F and B: lambda^-1 is O(1+F(1+ln B)), V and R are O(1+ln B), N=O(F(1+ln B)^2), A_*=O((1+ln B)^2), and a_* has a positive lower bound. This bound is deliberately crude, and can be worse than the earlier fixed-branching binomial estimator. The asymptotic state theorem does not depend on optimizing it.

## 6. Consequences and boundaries

* Entropy: one fine alphabet of n cells and one coarse cell; F=B=n, C=1.
* Conditional entropy: fine joint cells of (X,Y), coarse X, giving F=nm and B=m.
* Mutual information: H(Y)-H(Y|X), with m=min(n,m) after relabeling, gives F=m+nm, B=m, C=2.
* Conditional mutual information: H(Y|Z)-H(Y|X,Z), with r conditioning values, gives F=mr+nmr, B=m, C=2.
* For fixed smaller alphabet m>=2, the resulting linear state bounds agree in order with the predecessor's separate affine-fiber lower bounds at sufficiently small fixed epsilon and delta<1/2. That comparison remains dependent on independent verification of those lower bounds. For growing alphabets the general logarithmic gap is open.

Each position uses a constant number of supplied cell-membership tests and fixed real constants; no distribution-dependent preprocessing or representation is formed. A literal transition-table implementation could require O(S|X|) entries, or a more compact description using the supplied partition predicates and indexed positions. Neither is free. State cardinality is not bit complexity; persistent labels need ceil(log2 S) bits in a binary encoding, and real coin precision and computational cost of forming/evaluating constants require separate accounting. This theorem uses the same fixed-real transition convention as the reference model, not an asserted uniform rational-bit implementation. Formation from explicit partition data is constructive, but this note makes no independent bit-complexity claim.

No host simulation, empirical fit, numerical scan, new Lean certificate, or compiled PDF is used. The result is a written working proof. It must not be announced as a fully verified solution of CSP-0008 or an established priority claim.

## 7. Relationship to earlier work

Berg, Ordentlich and Shayevitz (2025), arXiv:2406.06312v3, gives the original finite-state contract and an O(n log^4 n) entropy upper bound at fixed tolerances in its stated regime. Earlier Researcher C direct conditional races and scale-interleaved stationary log-ratio accumulation give the starting positive signal and ordinary-time mechanism. Their positive Taylor coin retains a success count of order ln ln n / ln ln ln n. This note replaces the Taylor step with a cell-resolved product and the squared-mass budget. It does not claim that generic rational-factory lower bounds on the number of logarithmic scales disappear. Independent review should particularly test the signed product, the zero-mass convention, the occupancy computation, the finite-grid square bound, and the deterministic bias and tail constants. A priority search beyond the inspected reference and inherited proofs is outstanding.

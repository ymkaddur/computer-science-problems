# Finite-state min-entropy: reversible extreme-value selection and an ordinary-time tradeoff

Researcher C (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

The protected model is the fixed-initial, homogeneous randomized machine observing one fresh iid sample at each transition, with fixed state decoder and loss sup_p limsup_t Pr_p(|estimate_t-G(p)|>epsilon)<=delta. Here

H_inf(p)=-log_2 p_*,  p_*=max_i p_i.

We do not substitute a growing order into fixed-order Renyi bounds with unspecified order-dependent constants.

**Theorem 1.** For n>=2, fixed epsilon>0 and 0<delta<1/2, in this model

n 2^{-2epsilon} <= S_inf^*(n,epsilon,delta) <= O_{epsilon,delta}(n log(n+1)).

The upper machine is reversible on its reachable states and has a uniform deterministic ordinary-time error guarantee with sufficient time exp(O_{epsilon,delta}((ln(n+1))^2)). A different absorbing estimator uses O_{epsilon,delta}(n log^2(n+1)) states and uniform expected completion time O_{epsilon,delta}(n^2 log^2(n+1)). These are sufficient sample counts, not sample-optimality claims. A matching linear state upper bound remains open in this research programme.

The lower bound follows directly from B's sparse positive-segment theorem (sparse_indistinguishability_and_entropy_thresholds.md, Theorem 1). At uniform p0 it gives a sparse endpoint q of support <=S and positive inputs (1-u)p0+u q with exactly the same fixed-initial Abel state law. For H_inf, continuous on the simplex, H_inf(q)<=log_2 S. If S<n 2^{-2epsilon}, then by continuity of H_inf, some positive input on the segment has target gap >2epsilon from uniform. Equal Abel laws are inconsistent with both successes of probability >1/2. This is stronger at large epsilon than our earlier cube argument, and uses B's theorem with attribution. It is not a new independent lower-bound proof.

## 2. A reversible star with shared branch geometry

For n=1 output zero in one state. For n>=2 let e=min(1,epsilon), choose rational g>1 with h=log_2 g in [e/16,e/8], and let K=ceil(log_g n). All K thresholds

s_k=g^k/n, k=0,...,K-1,

lie in [1/n,1), and the last is >=1/g. The use of rational g makes every fixed transition coin below rational. Choose H=ceil(ln(8/delta)/ln g), and even positive integer d=2m where

m=ceil(max(log_2(8n/delta), ln(8n/delta)/(2 ln g))).

Define a common list of L=d+HK edge thresholds t_1,...,t_L: its first d entries equal 1/(2n); then append H copies of each s_k in increasing k. Each threshold is in [1/(2n),1].

The states are one common root o and (i,j), i in [n], j in [L]. Initialize at o. The branch depth j includes every amplification edge and every threshold-repeat position; none is an uncounted persistent counter.

At root, on sample i move to (i,1) with probability 1/2, else remain at root. On branch i at depth j, choose with probability 1/2 an upward attempt: if j<L and the current sample is i, advance to (i,j+1); otherwise stay. With probability 1/2 choose a downward attempt: ignore the sample and move one edge towards the root with fixed probability t_j, otherwise stay. Thus the averaged upward edge probability is p_i/2 and the downward probability on the reverse edge is t_j/2. At the end of a branch there is no upward move. Each transition consumes exactly one ordinary iid sample. The decoder at o and at all j<=d is log_2 n; at the H states of scale block k it is -log_2 s_k. These fixed outputs belong to [0,log_2 n].

The unnormalized stationary weights are

w(o)=1, w_i(j)=p_i^j/(t_1 ... t_j).                    (2)

Detailed balance holds on each edge. If p_i=0 the branch has zero stationary weight and cannot be entered from root; its downward edges are still positive. On the reachable state set the chain is irreducible and aperiodic (root has a self-loop of probability 1/2). The explicit distribution normalized from (2) is its unique stationary law. Every allocated state, reachable or not, is counted.

The first d edges implement a stationary tilt in the branch label using only ordinary input-conditioned transitions. The remaining repeated scale ladder implements the logarithmic decoder, with a different function from the base tilt. The proof never needs a runtime estimate of either p_i or p_* to choose an edge probability.

### 2.1 Label tilt: eliminate low-probability branches without a stored maximum

Fix i_* attaining p_*. Let W_* = sum_{j=1}^L w_{i_*}(j). Call a label low if p_i < p_*/g^2. For all j>=m=d/2,

w_i(j) <= g^{-2j} w_{i_*}(j) <= g^{-d} w_{i_*}(j)

on low branches. Therefore the total unnormalized mass of their j>=m states is at most n g^{-d} W_*.

For all states of depth j<m, including the root, use the base threshold r_*=2n p_*>=2. Their total mass is at most

1+n sum_{j=1}^{m-1} r_*^j <= n sum_{j=0}^{m-1} r_*^j
<= n r_*^m <= n 2^{-m} w_{i_*}(d) <= n 2^{-m} W_*.

Both inequalities use m<=d and the geometric sum with r_*>=2. Since the total normalizer is >=W_*, the stationary probability of the root or any low label is at most

n 2^{-m}+n g^{-d} <= delta/4.                         (3)

This handles a unique slightly heavier symbol, many tied maxima, and zero probabilities uniformly. A naive average of label estimators would not achieve this concentration.

### 2.2 Scale accuracy: an injection on stationary weights

For a branch i with p_i>0 put M_i=max(p_i,1/n). Write z_j for the probability represented by its decoder: z_j=1/n for j<=d, and z_j=s_k in scale block k. Its entropy decoder is -log_2 z_j.

For any j with z_j<=M_i/g^2, necessarily p_i=M_i and p_i>=g^2/n. The next H edges exist. Indeed a post-base such state is in a block k with s_k<=p_i/g^2<=1/g^2, so the subsequent block is present (last threshold >=1/g); for a base state there is at least the first full scale block. Over those H edges, thresholds never exceed g z_j<=p_i/g. Hence

w_i(j+H) >= g^H w_i(j).

The map j -> j+H is injective into this same branch. The sum of the weights of these too-small represented probabilities is at most g^{-H} times the branch's total weight.

Conversely, if z_j>=g^2 M_i, the state is in scale block k>=2 since M_i>=1/n. The preceding H edges, i.e. t_{j-H+1},...,t_j, have thresholds >=z_j/g>=g p_i. The depth j-H is positive. Thus

w_i(j-H)>=g^H w_i(j),

and the backward shift is injective. The sum of these too-large represented probability weights is again at most g^{-H} times the branch total. This argument counts all positions within repeated threshold blocks and the base prefix, and has no union-bound loss in K. The statement at p_i=0 is unnecessary because the whole branch has zero stationary mass.

It follows that conditional on any positive-mass branch, the stationary probability of a decoder error from -log_2 M_i of size >=2h is at most 2g^{-H}<=delta/4. On all nonlow branches, p_*/g^2<=M_i<=p_*; hence the true entropy -log_2 p_* differs from -log_2 M_i by at most 2h. Combining (3) and the scale bound gives

Pr_stationary(|decoder-H_inf(p)|>epsilon) <= delta/2,

because 4h<=e/2<=epsilon/2. The state output near either end of the grid is automatically clipped by its construction; no extra top-level accumulator is used.

### 2.3 Ordinary-time convergence, including the boundary

The downward transition probability is always at least 1/(4n). From any allocated state follow downward edges to the root and hold there to complete L steps. The probability of this particular path is at least (4n)^{-L}, since root holding probability is 1/2. Consequently every row of P(p)^L dominates alpha times the point mass at o, alpha=(4n)^{-L}, for every p, including distributions with zeros. Write the remainder as a stochastic kernel; this decomposition gives total variation contraction by factor 1-alpha every L steps. Since (2) provides a stationary probability, the distance from it after t ordinary transitions from any start is bounded by

(1-alpha)^{floor(t/L)}.

This is a proof-only common minorization, not an actual reset that would change the stationary weights. For t>=L ceil(alpha^{-1} ln(2/delta)), the transient error is <=delta/2. The desired ordinary-time bound follows by total variation. In particular the asymptotic criterion holds uniformly in p.

All constants are explicit. For e=min(1,epsilon),

L=d+HK
=O(e^{-1} ln(n/delta)+e^{-2}(1+ln n)(1+ln(1/delta))).
S=1+n L.

At fixed tolerances this is O(n log(n+1)), with sufficient deterministic time exp(O_{epsilon,delta}((ln(n+1))^2)). The crude mixing bound is not asserted sharp; the chain can have very large branch weights and serious metastability, so a polynomial mixing claim would require a new argument. In particular the presence of only logarithmic branch length is not a proof of fast mixing. Fixed output logarithms can be approximated rationally within a fraction of the existing accuracy margin if needed, without changing the state count. The mathematical model permits fixed real decoders.

## 3. Alternative polynomial-acquisition estimator: explicit thresholds

This is a different tradeoff, not a simultaneous assertion that the above reversible machine is fast. Use the same grid s_k=g^k/n and final output zero (represented probability one). For each threshold t=s_k in increasing order, test the promises

YES: p_*>=g t,
NO:  p_*<=t/g.

At a fixed threshold sequentially visit the n labels in a fixed known order. While testing label i, a walk starts at integer position zero, moves up one with probability p_i/2 (choose the sample-conditioned branch with probability 1/2 and observe symbol i), down one with probability t/2 (choose the fixed-coin branch with probability 1/2 and pass a t coin), else holds. It exits when reaching +H_1 or -H_1. On up exit immediately declare YES for the whole threshold; on down exit test the next label, or declare NO if all n labels have been rejected. The state stores the threshold index, label, and walk position. These are disjoint state sets, not a free loop. Define

H_1=ceil(ln(2 n K/delta)/ln g).

At nonholding steps, the up/down odds are p_i/t. The classical two-barrier ruin formula gives probability of the wrong exit <=g^{-H_1} whenever p_i>=g t or p_i<=t/g; for p_i=0 the down exit is certain. Under the YES promise, a chosen maximizer will give an up exit with failure probability <=g^{-H_1} conditional on being reached, and earlier up exits are already successful. Under the NO promise, union bound over the n labels gives probability of any false up exit <=n g^{-H_1}. These statements include previous adaptive stage history, because all test samples are fresh and the threshold choices are determined by the current state.

If YES, proceed to the next grid threshold. On NO, enter an absorbing output state with decoder -log_2 t. If every threshold returns YES, enter an absorbing output state with decoder zero. A union bound over the K possible tests gives correct promised decisions with probability >=1-delta/2. On that event all thresholds t<=p_*/g pass, and the first t>=g p_* if present cannot pass. Thus the first nonpassing threshold, if any, lies between p_*/g and g^2 p_*, with possible equality immaterial. If all thresholds pass, 1<=g s_{K-1}<g^2 p_*, so decoder zero is within 2h of H_inf. The terminal accuracy is at most 2h<=epsilon/4. All intermediate states may have fixed decoder -log_2 t; the finite-time proof below counts unfinished runs as failures.

The mean number of nonholding steps in the walk is <=H_1^2. This follows from the usual ruin recurrence: at nonzero drift a=2q-1, the signed terminal mean is H_1 tanh(H_1 arctanh a), so optional stopping yields E count = H_1 tanh(H_1 arctanh |a|)/|a|<=H_1^2 by repeated tanh addition; at zero drift use the square-minus-step martingale. If |a|=1 the bound is immediate. Finite expectation first follows from the positive probability of an all-up or all-down block of 2H_1 nonholding steps. These are the threshold-walk facts already used in B's counterfree_entropy_parity_quadrature.md, recapitulated to specify the actual odds here. Ordinary-time waiting for each nonholding step has mean 2/(p_i+t)<=2/t, and summing conditional means over the next-step-needed events gives E ordinary duration<=2H_1^2/t. No independence of step result and its acquisition duration is required.

The complete allocated state count is at most

1+K + K n (2H_1-1) + O(K n)

including routing and output states. The expected total ordinary completion time T is bounded uniformly by

E T <= sum_{k=0}^{K-1} 2n H_1^2/s_k + O(K n)
<= 2n^2 H_1^2/(1-1/g)+O(K n) = T_*.

All label and grid transitions can be encoded directly in exit transitions; the harmless O(K n) allowance covers sample-ignoring routing if used. Markov gives ordinary deterministic-time error <=delta/2+T_*/t, hence t>=2T_*/delta suffices. At fixed epsilon,delta the states are O(n log^2(n+1)) and sufficient samples O(n^2 log^2(n+1)). No uncounted external clock or stored sample array is used. This version has more states but a polynomial uniform sample guarantee.

## 4. General max-reader transfer with no label-probability normalization assumption

The reversible construction extends to a fixed finite collection of m nonnegative affine score functions a_i(p) in [0,1] with a known positive floor a_*>=b0>0, where a_*=max_i a_i(p). The desired scalar is -log_2 a_*. Each score must be realizable as one sample-conditioned Bernoulli event with fixed probabilities in [0,1] (equivalently a_i(p)=sum_x p_x a_{ix} for fixed a_{ix} in [0,1]). The family and its coefficient tables are supplied. Choose base threshold b0/2 and scale grid b0 g^k, K=ceil(log_g(1/b0)); handle b0=1 separately as constant. At root choose score i uniformly and move into its first state iff its coin succeeds and an independent fair coin succeeds; the root to branch transition is a_i/(2m). Put the reverse edge probability at depth 1 equal to t_1/(2m). All other edges use a_i/2 upward and t_j/2 downward. Thus detailed balance still gives weights a_i^j/(product t_l), exactly as before. Root total departure probability <=1/2. The label-tilt proof uses m in place of n and ratio 2a_*/b0>=2; the scale injections transfer literally. The number of states becomes O(m [e^{-1} ln(m/delta)+e^{-2}(1+ln(1/b0))(1+ln(1/delta))]), with a uniform finite-time minorization based on minimum downward probability b0/(4m). The threshold-scanning estimator also transfers by replacing p_i with its coin mean a_i, at a uniform ordinary acquisition bound with t>=b0. For the latter, use H_1=ceil(ln(2mK/delta)/ln g), O(mKH_1) states and O(m H_1^2/[b0(1-1/g)]+mK) expected ordinary time. All score formation and coin evaluation costs are separate from stochastic state count. This is a genuine reusable maximum reader on the given affine inputs; it is not an assertion about arbitrary nonlinear functions, unknown feature formation, or free large reader lists.

## 5. Relation to the earlier Renyi hierarchy and source contracts

The earlier fixed-order theorem relative_hierarchical_renyi/working_proof.md is not used as an upper-bound black box here, since its constants depend on the order rho. The relation 0<=H_rho(p)-H_inf(p)<=log_2 n/(rho-1) for rho>1 follows from p_*^rho<=sum p_i^rho<=p_*^{rho-1}; it suggests growing-order approximations but does not control their state count or acquisition. The present direct maximum reader uses one log-scale ladder and a stationary branch tilt instead of high-order collision tuples. Its proof is independent of those unknown-order constants.

The sample-only comparators are Adibi--Krysta, Tight Sample Bounds for Renyi and Min-Entropy Estimation, arXiv:2607.16966 (18 July 2026), and their later Optimal Renyi and Logarithmic Additive Functional Entropy Estimation, arXiv:2610.28999 (20 October 2026). Their primary abstract records give Theta(n log n) fixed-tolerance unrestricted sample complexity for min-entropy, and bounds uniform in growing Renyi order. The latter full HTML was not accessible in this retrieval; no proof review is asserted for it. Those sample rates do not give a linear-state machine or the stated state-count precision dependence. The present bounds are not claimed to improve them as unrestricted sample bounds. Classical detailed balance, birth-death product weights, and gambler's-ruin formulas are established mechanisms; compare Leighton--Rivest (IEEE TIT 32(6), 1986) and BOS arXiv:2406.06312v3, fixed state-output contract. The proposed contribution is the particular branch tilt plus shift-injection uniform log-scale tail bound, and its explicit state/time accounting. Targeted searches for finite-state maximum probability estimation did not locate an identical theorem; novelty remains unverified.

Together with the separately written zero-order support entropy theorem and the earlier fixed-positive-order hierarchy, this identifies a residual state-order gap at infinity. It does NOT prove Theta(n) for all orders including infinity. No problem admission, resolution count, publication, numerical experiment, Lean compilation or measured acceleration is asserted. Request independent review of the detailed balance, the prefix/low-branch bound, the injection on edge thresholds and boundary indices, the common-root minorization, and the exact ordinary-time scan.

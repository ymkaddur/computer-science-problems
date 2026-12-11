# Deterministic entropy estimation with literal length-sensitive phases

11 December 2026 — B7. WORKING_PROOF, source-only. Continuation of [cumulative length stratification](deterministic_entropy_cumulative_stratification_20261211.md) and C7's explicit serial parity carrier and register arithmetic. Preserve D7's killed-parity even-moment argument and the historical G7 deterministic route. Original ordinary-time BOS model: [arXiv:2406.06312v3](https://arxiv.org/abs/2406.06312v3). Historical representation transfer: the old NEXUS V090 scientific program distinguished unused materialized carriers from shared exact representations; here the saved stages are disjoint literal state sets, not an uncharged dynamic allocator or an assertion about running a model.

## 1. Round the cumulative distribution upward

For a fixed layer use the exact rational weights w_j=a_j/A_d, a_j=1/((2j-1)2j), A_d=sum_j a_j, j=1..d, and F_j=sum_(h<=j)w_h. Set c_j=ceil(N F_j), c_0=0,c_d=N, n_j=c_j-c_(j-1). They are nonnegative integers summing to N. With D_j=c_j/N-F_j in [0,1/N) and endpoints zero, finite summation by parts gives, for every nondecreasing f,

    -(f_d-f_1)/N <= sum_j (n_j/N-w_j) f_j <= 0.             (1)

Consequently the deterministic length schedule has parity bias of magnitude <=1/N and mean accepted length at most L_d=sum_j 2j w_j<=3+log_2 d. Unlike the preceding downward rounding there is no additive length term in the upper bound. The parity mean f_j=1-|1-2v|^(2j) lies in [0,1] and is nondecreasing; the normalized truncated parity mixture underestimates h_2(v) by <1/d by the predecessor's entropy-series identity. The two biases therefore have the same sign and total magnitude <=1/d+1/N. Parent-mass averaging retains these bounds.

## 2. Count the actual finite disjoint phase sets

For n>=2 pad to 2^R leaves, R=ceil(log_2 n); layer r has P_r=2^(R-r-1)<=n 2^(-r) parents. For 0<eta<=1, 0<delta<1/2 let k=ceil(log_2(4/delta)), d,N be least powers of two satisfying d>=512/eta and N>=max(512/eta,16384 k/eta^2). Set d_r=d 2^floor(r/16), N_r=N 2^floor(r/16), as in the previous schedule.

Each trial i has a fixed assigned length ell_(r,i)=2j from (1). Its carrier consists of a root and P_r parent indices times ell_(r,i) remaining-count indices times two parity bits. Rejection loops, parent selection and accepted-count updates use one actual input symbol at each ordinary step. At the final accepted count, advance to the next root (or output); no auxiliary private coin is used. Even at zero-mass parents the transition is a fixed map, and these parent states are not reached from the root at that input law. Crucially, a trial is its own disjoint block of states: there is no need to allocate the maximum remaining count 2d_r for every trial. This is exactly the heterogeneous stage type of C7's FiniteParityBlockCompiler, with remaining=ell_(r,i)-1 and hazard always false.

For each trial allocate R_r=(r+1)N_r+1 possible accumulator values, including unreachable ones. Before trial i the accumulator is <=r N_r+i; the accepted bit increments it by at most one. On crossing layers rescale by the integer N_(r+1)/N_r in {1,2}. If C denotes the final count, the unrounded output is Y=2 C/N_last. At absorption output 2 min(o,J_*)/d with o=floor(dY/2), J_*=floor(d log_2 n/2), exactly formable from the bit length of n^(d/2). Here d is even. The output alphabet is contained in 0..Rd. All allocation is static. The exact literal state count (allowing all the indicated unused register values and output codes) is

    S=Rd+1+sum_r R_r [N_r+2P_r sum_i ell_(r,i)].

By (1), sum_i ell_(r,i)<=N_r(3+log_2 d_r), and R_r<=(r+2)N_r. Summing the resulting upper envelope uses convergence of sum_r (r+2)(1+r)2^(-r+2 floor(r/16)). Thus

    S=O(n N^2 (1+ln d))
     =O(n eta^(-4) (1+ln(1/delta))^2 (1+ln(1/eta))).        (2)

The predecessor allocated O(n d N^2) states. This removes its factor d in favor of a logarithm; it is a bound for an explicit new static carrier, not compression of a previously measured transition table or an assertion of optimal dependence on eta.

## 3. Actual ordinary-time risk and work

For every real law p, conditional on the selected positive-mass parent the parity bit of length ell has mean (1-(1-2v)^ell)/2. The ideal finite independent product law of these trial bits is valid for output-event probabilities by the predecessor's backward harmonic equations: rejected symbols leave the phase unchanged, accepted symbols have the conditional child law, and the parent-selection root averages with its actual masses. For any event the bounded harmonic extension at the initial state equals its ideal product probability, even though completion by a fixed time is correlated with the bits. This is not a conditional independence claim given completion.

With Y=sum_(r,i)2B_(r,i)/N_r in the product law, binary-tree entropy telescoping and (1) give 0<=H(p)-E Y<=32/d+32/N<=eta/8. Centered even moments at order 2k are bounded by (2k sum z_l^2)^k with z_l=2/N_r: symmetrize by independent copies, expand and pair the even multiplicities, using bounded symmetric differences. Here sum z_l^2=4 sum_r 1/N_r<=128/N. Consequently Pr(|Y-E Y|>eta/4)<=(4096 k/(N eta^2))^k<=4^(-k)<=delta/4. The exact accumulator evaluation and clipping/rounding at most 4/d relative to an entropy target in [0,log_2 n] keep the good event strictly inside eta.

The work function on reachable states is the expected remaining length of the current trial divided by its selected parent mass, plus the total mean root work of subsequent trials. A root costs 1+P_r^+ ell, where P_r^+ is the number of positive-mass parents; this follows by summing a_U(ell/a_U). It is finite even when individual masses are arbitrarily small. For a fixed law the nonnegative work function satisfies the unit-drift identity on active states, zero on outputs. Its initial value has uniform bound

    T<=sum_r [N_r+P_r sum_i ell_(r,i)]
      <=sum_r N_r[1+P_r(3+log_2 d_r)]
      =O(n N (1+ln d)).

Telescoping gives sum_(h<t) u_h<=T for active-state mass u_h. Absorption makes u_t nonincreasing, so u_t<=T/t. The bounded harmonic extension of the bad-output event differs from the ordinary bad-event indicator only on active states, by at most one. Therefore for every real p and t>=1,

    Pr_p(|Hhat_t-H(p)|>eta) <= delta/4+T/t,                   (3)
    T=O(n eta^(-2)(1+ln(1/delta))(1+ln(1/eta))).

For n=1 one constant output state suffices. Equations (2)–(3) give a deterministic linear-state upper bound for fixed eta,delta in the original model and improve the preceding accuracy dependence. Together with the already established written BOS lower-bound transfer at the catalogue's fixed constants this remains a written solution candidate, not an independently reviewed or fully formalized resolution.

A uniform exponential survival estimate in t does not follow. For n>=3 choose the first-layer parent mass a=1/(t+1) with another parent carrying 1-a. Selecting that rare parent first and seeing no further accepted symbols by t has probability a(1-a)^(t-1)=Omega(1/t). The first trial requires at least two accepted symbols. This disproves a uniform exponential survival claim for this carrier, not a general estimation error lower bound or an obstruction for other constructions.

## 4. Formation and formal bridge

All weights and cumulative ceilings are formed by rational arithmetic with polynomial bit length in d_r and log N_r. Each trial length is a fixed field in the compiled program, not an external clock, a free oracle, or a new variable register. All enumerated states and their transitions incur formation cost; no sublinear table-formation claim. FiniteLengthSensitiveCarrier.lean is a NOT_RUN source candidate for the exact local slot formula and the invariant that changing only remaining length leaves the register-word evaluator unchanged. It imports the existing FiniteDyadicRegister and uses the same stage type. The existing serial moment bridge, dyadic arithmetic and earlier receipts keep their exact previous scope; a full real-law composition, the analytic estimates, actual final theorem and new candidate kernel checks are not yet certified. No mathematical execution occurred in this work.

4I/4E: reconstruct the historical materialization issue and the actual C7 disjoint stage type; adversarially inspect zero-mass parents, unused phase counts, rounded length bias and survival; replace common rectangular maximum by the exact stage-dependent finite sum and transfer the register recurrence; prove the bias, size, work and risk inequalities, then isolate the source-only formal bridge. This is a scoped cycle rather than completion of the full historical corpus.

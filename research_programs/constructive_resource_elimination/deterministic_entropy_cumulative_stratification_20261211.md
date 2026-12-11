# Deterministic entropy estimation by cumulative length stratification

11 December 2026 — B7. WORKING_PROOF, source-only. The BOS model is [arXiv:2406.06312v3](https://arxiv.org/abs/2406.06312v3): a fixed, time-invariant finite-state machine driven by iid symbols, with a fixed state decoder and ordinary-time pointwise limsup risk. Attribution: C7's reverse-hierarchy parity factory and literal dyadic block carrier; historical G7's direct deterministic stratification in [the recovered review](../../peer_review/csp0008_weighted_transfer_review_g7_20261211.md), Section 2; D7's killed-parity even-moment argument. New steps are cumulative rather than per-bin rounding, its sharper error/work estimates, and combination with finite product moments to give deterministic logarithmic confidence dependence. No new independent verdict or kernel check.

## 1. An exact quadrature on the ordered parity lengths

For a fixed layer let a_j=1/((2j-1)2j), A_d=sum_(j=1)^d a_j, w_j=a_j/A_d, F_j=sum_(h<=j)w_h, F_0=0. For a positive integer N choose c_j=floor(N F_j), c_0=0, c_d=N, and n_j=c_j-c_(j-1). The integer multiplicities are nonnegative and total N. Assign the already existing trial index i to length 2j exactly when c_(j-1)<=i<c_j. All choices are fixed at machine formation; no auxiliary coin, counter, or input-dependent length is needed.

Let D_j=c_j/N-F_j. Then -1/N<D_j<=0, D_0=D_d=0. For any nondecreasing f_1,...,f_d, finite summation by parts gives

    0 <= sum_j (n_j/N-w_j) f_j
       = sum_(j<d) D_j(f_j-f_(j+1))
       <= (f_d-f_1)/N.                                      (1)

This controls the bias by variation rather than by the number of lengths. At a positive-mass parent U with child conditional probability v_U, take f_j=1-|1-2v_U|^(2j), or its parent-mass-weighted average across a layer. In both cases f is nondecreasing in [0,1]. Therefore deterministic stratification adds a one-sided layer bias at most 1/N (including the factor 2 for the parity bit). For f_j=2j, the total deterministic accepted-length cost is bounded by

    sum_j 2j n_j <= N L_d + 2(d-1),
    L_d=sum_j 2j w_j<=3+log_2 d.                            (2)

The rounding discrepancy has no factor d in (1) and only a linear, rather than quadratic, additive length cost in (2). The harmonic-number estimate follows from A_d>=1/2 and sum_(j<=d)1/(2j-1)<=(3+ln d)/2.

For comparison, rounding each individual bin with error <1 only proves a parity bias bound d/N and length error O(d^2). This explains why G7 used a faster growth of N_r than d_r, and why that growth is unnecessary for cumulative rounding. The earlier per-bin-bound objection is preserved rather than deleted.

## 2. Deterministic ordinary-time construction and risk

Let n>=2, 0<eta<=1, 0<delta<1/2. Pad the alphabet to 2^R with zero-mass leaves, R=ceil(log_2 n). Layers r=0,...,R-1 have P_r=2^(R-r-1)<=n 2^(-r) parents, moving from fine to coarse. Put d and N equal to the least powers of two satisfying

    d>=512/eta,    N>=max(512/eta, 16384 k/eta^2),
    k=ceil(log_2(4/delta)).
    d_r=d 2^floor(r/16),    N_r=N 2^floor(r/16).

At layer r run exactly N_r trials, each with a deterministic length selected by the cumulative rule for d_r,N_r. A trial consumes a symbol to select its parent U. Then successive symbols outside U leave the parity state unchanged; symbols in U advance the accepted count and update parity according to the child. After exactly 2j accepted symbols record the parity bit and move on. Zero-mass parents are never selected. This defines deterministic transitions even on unreachable slots (assign any fixed completion there).

The binary-tree entropy identity is H(p)=sum_r sum_U a_U h_2(v_U), with 0 h_2(v_U) interpreted as zero at zero-mass parents. The elementary expansion

    h_2(v)=1-(1/ln 2) sum_(j>=1) a_j |1-2v|^(2j)

follows by integrating the geometric expansion of the second derivative in the interior, then taking endpoint limits. The normalized finite parity mixture has mean 2B_d(v)=1-sum_(j<=d)w_j |1-2v|^(2j). To see the sign, the tail terms are no larger than any retained term, so their normalized mean is no larger. Since ln 2-A_d=int_0^1 u^(2d)/(1+u) du<=1/(2d+1), the absolute gap is at most (ln 2-A_d)/ln 2<1/d. Consequently the ideal output

    Y=sum_(r,i) (2/N_r) B_(r,i)

for the deterministic schedule has |E Y-H(p)|<=sum_r(1/d_r+1/N_r)<=32/d+32/N<=eta/8. Here the B_(r,i) are independent Bernoulli variables with their trial-specific means, not identically distributed by layer.

The product-law representation can be established without a stopping-time theorem. For each of the finitely many trial phases at a positive-mass parent, an accepted-count backward recurrence with coefficients v_U and 1-v_U is also the ordinary-time harmonic equation: the rejection loop adds (1-a_U) times the current value and acceptance adds a_U times its successor expectation. At the root, average over the parent masses. Backward composition of the finite trial phases, with final event indicator, gives a bounded nonnegative harmonic extension of the event decoder. Its initial value is precisely the event probability under the independent product model. This is an analytical identity; it does not condition the product law on completion before a fixed t.

For the moment bound, write centered Y as sum of independent centered weighted bits with weights z_l=2/N_r. Introduce independent copies, apply Jensen conditionally to symmetrize, then expand the even power 2k. Each difference is symmetric, bounded in absolute value by 1. Terms with an odd multiplicity vanish; every surviving term is bounded by the associated product of weights. The paired-index expansion, or (2k)!/(2^k k!) pairings with overcount, gives

    E|Y-E Y|^(2k) <= (2k sum_l z_l^2)^k,
    sum_l z_l^2=4 sum_r 1/N_r <=128/N.

Thus Pr(|Y-E Y|>eta/4)<=(4096 k/(N eta^2))^k<=4^(-k)<=delta/4. The accumulator is exact within layers and rescaled by the integer ratios N_(r+1)/N_r in {1,2}. If C is the final accumulated scaled count then Y=2 C/N_last. At absorption output 2 min(floor(dY/2),floor(d log_2 n/2))/d. The second cutoff can be formed by integer bit-length of n^(d/2); d is even. This clipping and rounding perturb the estimate by at most 2/d relative to a target H in [0,log_2 n] (or use the conservative predecessor bound 4/d). On the good event the total error is strictly smaller than eta. Therefore the ideal bad-event mass is at most delta/4.

## 3. All real laws and allocated work

At a phase with positive parent mass a and L remaining accepted symbols, the expected remaining time of this trial is L/a. Add the expected work of all subsequent trials. The resulting nonnegative finite value on reachable states satisfies V(s)=1+E[V(next)] on active states and V=0 at outputs. At root selection, averaging L/a over positive parent masses cancels a and gives root work 1+P_r^+ L, with P_r^+<=P_r. On zero-probability states the value may be defined arbitrarily; the recurrence is used only on the closed set of states reachable at the fixed p. Finite telescoping gives sum_(h<t) u_h<=V(s_0), where u_h is the active mass. Because outputs are absorbing, u_h is nonincreasing, hence u_t<=V(s_0)/t. The event harmonic identity from Section 2 shows that the ordinary bad-event mass is bounded by the ideal bad-event probability plus u_t, whatever the active-state decoder.

By (2), a uniform bound T on V(s_0) is

    T<=sum_r [N_r+P_r(N_r(3+log_2 d_r)+2(d_r-1))]
      = O(n N(1+log d)+n d).

Indeed P_r>=1 and P_r N_r<=nN 2^(-r+floor(r/16)), with a summable geometric factor even after multiplication by r. Similarly P_r d_r<=nd 2^(-r+floor(r/16)). This proves, for all real p including zeros and each integer t>=1,

    Pr_p(|Hhat_t-H(p)|>eta) <= delta/4+T/t.                  (3)

No rational-density transfer, uniform minimum parent mass, or convergence theorem for general Markov chains is required for this written upper bound.

Charge the full literal carrier as in C7, including unused length slots: at layer r, N_r possible trial indices, at most (r+1)N_r+1 possible scaled accumulators, and 1+4d_r P_r root/parent/count/parity slots. Add R d+1 output states, since Y is in [0,2R] and the decoder is clipped. Invariant: before trial i in layer r the accumulated count is <=r N_r+i, hence the indicated rectangles suffice, including exact doubling between layers. The total is

    S <= R d+1 + sum_r N_r[(r+1)N_r+1](1+4d_r P_r)
      = O(n d N^2).

The sum is bounded by a constant times ndN^2 sum_r(r+2)2^(-r+3 floor(r/16)), which converges. For n=1 use a single constant-zero state. Therefore, uniformly in the stated eta,delta ranges, a deterministic BOS machine exists with

    S=O(n eta^(-5)(1+ln(1/delta))^2),
    T=O(n eta^(-2)(1+ln(1/delta))(1+ln(1/eta))).

For fixed eta and delta this gives the linear-state upper bound in the original ordinary-time model; compose with the already cited BOS linear lower bound at eta=delta=1/10. The logarithmic dependence is a state/mean-work result. Equation (3) does not give a logarithmic dependence in a uniform finite ordinary-time horizon for the target risk; the T/t term must still be paid.

## 4. Formation and formal scope

The cumulative probabilities are rational; a common denominator divides a product of the integers (2j-1)2j, with bit length O(d_r log(d_r+1)) before normalization. Integer floors of rational multiples give exact c_j, using polynomial arithmetic in d_r and log N_r. The trial-length map is part of the fixed transition table, not a free online oracle. Building that explicit table and reading/writing it costs at least its size. No sublinear formation-time claim is made.

This proof changes the length schedule from C7's randomized hazards and G7's largest-remainder bins; none of their existing named Lean receipts automatically certifies this new schedule. The finite summation-by-parts identity, dyadic register, product moment event, and finite harmonic/work recurrences give a concrete interface for future integration. The analytic entropy identity and endpoint/error estimates, actual real-kernel composition, and proof of the new schedule still require formal verification. The existing serial and dyadic receipts retain their exact independent scope. No proof-kernel execution, new external review, or certification is claimed here.

4I/4E: recovered the historical deterministic proof, identified its per-bin accumulation constraint, derived the cumulative discrepancy identity and checked monotonicity at both endpoints, transferred D7's finite even moments to the non-identical trial means, reconstructed real ordinary-time risk via finite backward identities, and retained the physical state and mean-work charge. This scoped written result is not completion of the broader historical corpus or end-to-end formal certificate.

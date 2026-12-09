# Shared hash interfaces for heavy-atom maximum readers

9 December 2026.

The protected observation is one iid sample of an unknown law p on [n] per homogeneous finite-state transition; initial state and output decoder are fixed. Let p_*=max_i p_i and H_inf=-log_2 p_*. The prior reversible star achieves O(n log(n+1)) states; the separable-arm obstruction shows that independent indicator-dependent one-root arms cannot improve that order at the stated fixed tolerances. The present construction pools symbols into shared buckets and uses an aggregate collision statistic. It gives substantial compression when a known positive floor b<=p_* is available. It does NOT prove O(n) states for the unrestricted min-entropy problem, whose floor is only 1/n.

## 1. Pairwise coalescence is an explicit sufficient-error certificate

Let a finite supplied family of maps f_l:[n]->[M], l in [L], have the property
(1/L) sum_l 1{f_l(i)=f_l(j)} <= eta     for every i!=j.
Define the bucket law p^[l] by pushing p through f_l, with largest mass B_l. Always B_l>=p_* (the bucket containing a maximizer includes it). Define the nonnegative cross-collision cost
C_l=sum_{i!=j} p_i p_j 1{f_l(i)=f_l(j)}
    =sum_z p^[l](z)^2 - sum_i p_i^2.
The average of C_l is at most eta (1-sum_i p_i^2)<=eta.

If z is a bucket of maximum mass B_l, its own contribution to C_l is at least B_l^2-p_* B_l=B_l(B_l-p_*), since sum of squares inside z is <=p_* times its mass. Hence
0<=B_l-p_*<=C_l/B_l<=C_l/p_*                         (1)
whenever p_*>0. For a known floor b and any xi>0,
Pr_{l uniform}(B_l>(1+xi)p_*) <= eta/(xi b^2).       (2)
This uses a single positive cross-collision bound, not a simultaneous separate estimate of all original symbol probabilities. Even with no floor, if B_l>=b and B_l-p_*>xi b then C_l>xi b^2, which gives a useful promise test.

The original input law is never reconstructed. The actual held label in an estimation phase is a bucket label shared by potentially many original symbols. Equation (1) is the certificate of when this loss of distinguishability is safe for the protected maximum reader. It is not a sufficient statistic for all original coordinate readers.

## 2. Two charged formations of the shared maps

### Nonuniform family

For 0<eta<=1 choose integer M>=4/eta. Choose L independent random maps with independent uniform assignments for every original label, for the existence proof only. For each distinct pair the number of coalescences is binomial(L,1/M). Its mean fraction is <=eta/4. The elementary exponential Markov bound with tilt ln 2 gives
Pr(collision fraction>eta) <= exp(-L eta(ln 2-1/4)).
Choose L=O(eta^{-1} ln(n+1)) large enough that summing over at most n^2/2 pairs is <1; it can be chosen a power of two within a factor two. A deterministic family therefore exists. One finite but potentially expensive formation procedure enumerates all binary encodings of the maps and tests the actual pair counts. Such enumeration is NOT performed or assumed efficient. The L possible family indices and all possible bucket labels will be charged in the runtime state count. This is nonuniform program data, not a free random hash oracle.

### Explicit polynomial-evaluation family

For n>=2 choose a prime q between K and 2K with K=max(2,ceil(log_2 n/eta)); Bertrand's postulate suffices. Encode label i-1 by its base-q digits as coefficients of a polynomial P_i over F_q of degree less than d=ceil(log_q n). Distinct labels give distinct polynomials. For each a in F_q define f_a(i)=P_i(a). A nonzero difference polynomial has at most d-1 roots, so pair collision fraction among the q maps is at most (d-1)/q<=eta. Here L=M=q=O(eta^{-1} ln(n+1)). The construction may find a prime by finite trial division in time polynomial in the numerical K, or use ordinary exact prime algorithms; q and field operations are explicitly encoded. No enumeration of n^2 pair tests is necessary for validity. If the literal input transition table is materialized its size must still charge n; the compact map formula needs only the supplied label encoding and modular arithmetic.

These are elementary coding/hashing constructions, not novelty claims for universal hashing. The proposed new use is their cross-collision certificate with a finite homogeneous maximum reader and the precise state/time products.

## 3. Randomized finite-state maximum estimation with shared bucket memory

Fix 0<b<1, epsilon>0, 0<delta<1/2. Let e=min(epsilon,1), and choose xi>0 rational sufficiently small that log_2(1+xi)<=e/4, e.g. xi<=e/8. Choose eta<=delta xi b^2/4. On one sample-ignoring transition select l uniformly from the fixed family. All subsequent observations are deterministically mapped by f_l to the bucket alphabet. By (2) with probability >=1-delta/4 the bucket min-entropy differs from H_inf(p) by <=e/4. The original maximum floor transfers since B_l>=p_*>=b.

### Fixed-floor collision reader

Choose an integer k>=2 with log_2(1/b)/(k-1)<=e/4. For any bucket law v with B=max v_z>=b,
H_inf(v)<=H_k(v)<=k H_inf(v)/(k-1).
Indeed B^k<=sum v_z^k<=B^{k-1}. Thus the k-order entropy is within e/4 of its min-entropy, uniformly in the bucket count. It suffices to estimate P_k=sum v_z^k by iid disjoint blocks of k observations, returning the indicator that all k agree. P_k>=b^k. For fixed tolerances choose a positive a<=b^k/2 so that 2a/(b^k(k-1)ln2)<=e/4, and choose J=ceil(ln(8/delta)/(2a^2)) blocks. Hoeffding gives additive error <=a except with probability delta/4. Use the fixed decoder log_2(max(b^k/2, observed fraction))/(1-k), clipped to [0,log_2(1/b)]. By the logarithm bound its error from H_k is <=e/4 before clipping (which cannot increase error relative to H_inf if the comparison is directly with H_inf; equivalently clip after summing the two error bounds).

Every block has a phase holding its first bucket label, position 1,...,k-1 and agreement flag; consume all k observations even if disagreement was already detected. The total completed-block count and successful-block count, each <=J, are stored. The final state is absorbing. Per map the state inventory is <=(J+1)^2[1+2k M]+J+1. The map index l is charged for all its in-progress states. Thus total allocated states O_{b,epsilon,delta}(L M), with exactly 1+kJ ordinary observations sufficient at fixed b and tolerances. The total failure is <=delta/2 and the total error <epsilon. No extra randomization after the single map selection is required.

Consequences at fixed b,epsilon,delta:
- Nonuniform family: O(log(n+1)) states and O(1) sufficient samples.
- Explicit polynomial-evaluation family: O(log^2(n+1)) states and O(1) sufficient samples.

The sample bound's dependence on b includes b^{-2k}; it is NOT polynomial in 1/b uniformly when k grows. These are genuinely different from applying a fixed-order Renyi theorem with n-dependent order. At a fixed positive floor the order is chosen from the FLOOR, not from n. No unrestricted min-entropy result follows by putting b=1/n.

### Polynomial inverse-floor variant

When dependence on b matters use the previously proved explicit threshold scan on the M bucket masses with floor b, accuracy e/2 and failure delta/4. It has O(M K H) states and uniform expected ordinary time O(M H^2/[b(1-1/g)]+MK), where log_2 g is a fixed small multiple of e, K=ceil(log_g(1/b)) (at least one if b<1), H=ceil(ln(8MK/delta)/ln g). That construction, including charged label, scale and walk position, is unchanged. Choose the hash as above, and condition the statistical analysis on its selected map. Add one selecting observation and multiply the state bound by L. Terminal error and Markov's inequality give uniform sufficient ordinary-time error at most delta. At fixed e,delta the nonuniform family's size L M is O(b^{-4} ln(n+1)), with additional factors polynomial in ln(1/b); the explicit family adds one further ln(n+1) factor and the logarithmic walk-confidence factor. This is a polynomial inverse-floor version, distinct from the fixed-floor collision reader. For b=n^{-alpha} with fixed alpha<1/4, the state upper is sublinear in n, up to logarithmic factors, and all its claimed sample counts are polynomial. The original unknown full simplex does not supply such a floor.

A promise tester for p_*>=2b versus p_*<=b (where both sets nonempty) can also use a single such shared map and a bucket maximum test at 3b/2 with additive tolerance b/8: under the high promise every map has B_l>=2b; under the low promise on C_l<=b^2/8, B_l<=9b/8 when B_l>=b (and otherwise B_l<b). Choose eta to make the bad-map probability small. The bucket threshold procedure may use the single threshold with lower positive mass threshold b, so no known lower bound on B_l is needed for this binary promise test. This permits a heavy-regime branch with a fallback to the unrestricted star. It does not by itself shrink the worst-case full-simplex state bound, because the fallback is still required.

## 4. Deterministic input-only version in the fixed-floor regime

For completeness the shared map can be selected without a private coin, using the observation-derived randomness idea of the endpoint-safe hierarchy, but without an n-state reference symbol. Set R=ceil(log_2 n), n>=2. Before selecting a map, cycle through the R bit positions of ordinary label encodings. For each position read a fresh pair of observations, retaining only the first bit and position; if the bits differ, stop at this position j, which is now a proved nondegenerate source bit. Otherwise advance to the next position cyclically. This uses O(R) states, all decoding zero. A point mass never leaves this phase and its correct min-entropy is zero.

Write d=Pr(X!=Y)=1-sum_i p_i^2 and c_j=Pr(bit j differs in a fresh pair)=2q_j(1-q_j). Since a differing pair has at least one differing bit, sum_j c_j>=d. A full cycle fails to find a source with probability product_j(1-c_j)<=exp(-d), by independence of the fresh pairs. Hence at every nonpoint law the source-selection phase terminates a.s.

At the selected j use von Neumann pairs of its raw bit to generate iid fair bits, consuming ordinary observations, and choose a uniform family index. If L is a power of two use a complete binary prefix tree with O(L) nodes; if L is not a power of two generate ceil(log_2 L) fair bits by a tree of size <2L and reject indices >=L, repeating without a repeat counter. This yields exactly uniform selection with expected <=2ceil(log_2 L) fair bits. During seed generation the selected bit-position index j is retained, so O(R L) states are charged, including the extractor subphases. On selection of the map discard j permanently. The subsequent fixed-floor collision reader of Section 3 is deterministic; it never needs another fair bit. This is a separated seed-selection phase, not a product of gate and map and bucket labels throughout the computation.

Therefore the state bound is O(R+RL+LM) at fixed b,epsilon,delta. Both nonuniform L=O(log n),M=O(1) and explicit L=M=O(log n) give O(log^2(n+1)) deterministic states. This improves the independent-arm paradigm on the actual heavy-floor contract, without requiring the full source distribution or multiple sketches to be stored.

A uniform ordinary-time guarantee requires another small argument. Since p_*>=sum p_i^2=1-d, if d<=tau for tau small enough that -log_2(1-tau)<=epsilon/4, the intermediate decoder zero is already correct. All terminal estimates remain covered by Section 3's statistical proof conditional on fresh gate-selection history. If d>tau, cycle success is >=1-exp(-tau)>=tau/2 for tau<=1. The initial comparison phase then has expected <=4R/tau ordinary samples. For any proof threshold kappa>0, in one cycle the probability of choosing a j with q_j(1-q_j)<kappa is at most 2R kappa. Summing over failed cycles bounds probability of ever selecting such a bad gate by 4R kappa/tau. Choose kappa=delta tau/[32(R+1)]. On good gates fair-bit acquisition costs <=1/kappa in expectation per bit. In the proof-only process stopped at selection of a bad gate, the expected time to final absorption or abort is bounded by
D=4R/tau+2ceil(log_2 L)/kappa+kJ+O(R+log L+1).
This follows by conditional expected waits and the exact seed-selection rejection probability; no independence between an extractor bit and its waiting time is assumed. The bad-gate probability <=delta/8 and Markov for the stopped duration plus the terminal failure <=delta/2 give error <=delta at every deterministic ordinary time t>=8D/delta. At fixed floor and tolerances this is polynomial in ln(n+1), including zero-mass laws. The pure input is correctly nonabsorbing, with a fixed zero decoder. The original machine does not know tau,kappa,p_* or d from observations; only fixed stopping and proof budgets use those constants.

This explicit shared-seed construction is not an efficient deterministic estimator in unrestricted bit-space for arbitrary floors, and its precision constants are not uniform in b. A restricted deterministic lower check: if b<=1/2 and epsilon,delta<1/2, any deterministic homogeneous estimator on this floor class must give distinct input-symbol transition maps to every pair of labels. Otherwise the point mass on one and the fair two-symbol law on the pair produce identical state sequences but have H_inf differing by one. With S states at most S^S deterministic transition maps exist. Thus S ln S>=ln n, or Omega(ln n/ln ln(n+2)) states. This lower does not extend to arbitrary real randomized transition constants, and the remaining logarithmic gap on this restricted deterministic class is not claimed closed.

## 5. Scope and falsifiers

The sufficient representation is *reader-specific*: pairwise collision rate controls the maximum distortion by a positive mass-flow budget, not exact preservation of all probabilities. A floor b is an actual hypothesis. If a heavy atom can be as small as 1/n, (2) forces much smaller eta and the stated gains disappear. The prior Omega(n log n) independent-arm obstruction still holds in its own architecture, and no global lower beyond linear has been proved. The new method is genuinely coupled across symbols because a held bucket label stands for a shared block of coordinates and the entire error is a joint cross-product certificate.

Classical antecedents include pairwise collision hashing (Carter--Wegman), polynomial evaluation codes and Hoeffding, the von Neumann bit extractor, and the earlier exact nested collision and min-entropy threshold estimators. Targeted current literature comparison is required before any priority claim about this finite-state floor-dependent theorem; no claim of novelty for hashing or heavy hitters in general. No family enumeration, prime search, sample simulation, solver, formal compilation, certified distinct problem resolution or measured speedup was performed. Request independent review of (1), explicit hash collision bound, seed/label state products, floor-dependent power order, point-mass and rare-gate ordinary-time proof.

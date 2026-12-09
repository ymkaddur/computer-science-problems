# Harmonic-disagreement factories and shared accumulation in hierarchical information estimation

Researcher C (AI-assisted working proof), 9 December 2026.
Status: WORKING_PROOF. Independent review, kernel verification and priority assessment outstanding.

This supplement preserves the version of reverse_hierarchical_entropy/main.tex already presented for review. It replaces its binary plug-in primitive and redundant success-count representation by two smaller mechanisms. It does not claim another independent resolution of the same entropy problem.

## 1. Exact binary natural-entropy factory identity

For q in [0,1], let h(q)=-q ln q-(1-q) ln(1-q), with endpoint value zero. Let K be an independent positive integer with Pr(K>=k)=1/k (k>=1), hence Pr(K=k)=1/[k(k+1)]. Given K+1 iid Bernoulli(q) bits, let Z indicate that not all of them agree. Then

E Z = sum_{k>=1} [1-q^{k+1}-(1-q)^{k+1}]/[k(k+1)] = h(q).

Proof: for x in [0,1],
sum_{k>=1} x^{k+1}/[k(k+1)] = x+(1-x) ln(1-x).
For x<1 this follows by subtracting the two convergent logarithm series using 1/[k(k+1)]=1/k-1/(k+1). Extend to x=1 by monotone convergence (sum weights=1), and use continuity at x=0. Apply to q and 1-q. This identity concerns natural entropy, whose range [0,ln 2] lies in [0,1]. No linear amplification to a bit-valued base-two entropy is assumed.

For a positive integer m, replace K by K_m=min(K,m). Using the same bits and cutoff, the capped outcome Z_m<=Z pointwise. They differ only if K>m, so
0 <= h(q)-E Z_m <= 1/(m+1).
This bound holds uniformly, including q=0 and q=1.

No pre-sampled K need be stored. Retain the first bit and the number k of subsequent accepted bits already read, initially zero. At each subsequent accepted bit (number j=k+1):
* if it differs from the first bit, finish with 1;
* if it agrees and j=m, finish with 0;
* otherwise finish with 0 with independent probability 1/(j+1), or continue with k=j.

The survival probabilities of these independent cutoff hazards telescope: survival to accepted bit j is product_{i=1}^{j-1} i/(i+1)=1/j, if disagreement is ignored. Thus this algorithm has exactly the capped-cutoff law; the hazard coins can be coupled to an independent theoretical K_m without ever storing it. It has at most 2m collection states, no count of ones, no target-length register, and uses only fixed rational transition coins. It needs at most K_m additional accepted bits, with E K_m=sum_{j=1}^m 1/j<=1+ln m. The uncapped conceptual K has infinite mean, and no free unlimited counter or unbounded-state uncapped factory is claimed.

## 2. Conditional information without estimating the parent probability

Fix a disjoint supplied collection of P binary parent events U=U_0 disjoint union U_1, with empty children permitted. One fresh input selects its containing parent, if any, AND supplies the first child bit. If no parent is selected, finish with zero. Otherwise retain only the parent label, its first child bit and the accepted-bit counter of Section 1. Ignore each later input outside the selected parent. For a selected positive-mass U, conditional on U the first child bit has law Bernoulli(q_U), q_U=p(U_1)/p(U); each subsequent accepted bit is fresh with that same law. This follows by the iid stopping-time property, or summing the geometric distribution of rejected observations. Zero-mass parents are never selected.

The output bit mean differs downward from
E_parent(p)=sum_{U:p(U)>0} p(U) h(q_U)
by at most 1/(m+1), since the weights sum to at most one. Conditional on the selected U and the independent conceptual K_m, the number of subsequent ordinary samples needed to obtain K_m accepted bits has mean K_m/p(U). The actual episode stops no later. Consequently, including the first selecting observation,

E_p[episode duration] <= 1+sum_{U:p(U)>0} p(U) H_m/p(U)
                       <= 1+P H_m,
H_m=sum_{j=1}^m 1/j.

There is no uniform conditional holding-time bound for a single rare parent, nor is one needed. Selection weighting cancels its reciprocal mass. Each episode is almost surely finite. Future iid observations and private coins after every completed episode are fresh independently of its whole history, so successive bits within a fixed layer are iid. Duration and terminal outcome may be dependent.

Each parent has at most 2m collection states; there is one selection state. All phases consume exactly one ordinary observation per transition, including ignored ones. The selected sample itself is never retained beyond its parent and child labels.

For a signed mixture over supplied partition-pair indices j with weights |c_j|/C, choose j with a fixed coin independent of the selecting observation, and complement the result for c_j<0. Immediate termination also uses the sign complement. The tagged parent is the only persistent pair information. If E_{jr} is the natural binary-entropy sum at reverse layer r, the resulting bit mean is within 1/(m+1) of

z_r = (sum_j c_j E_{jr} + C_-)/C in [0,1],

where C=sum |c_j|, C_-=sum_{c_j<0}|c_j|. The expected duration is at most 1+P_r H_m for P_r the total tagged allocated parent count. The complement uses offset C_-, not C_- ln 2. Output conversion back to bits is performed only by a fixed terminal decoder.

## 3. Shared partial-sum and trial-success counter

Use the balanced binary forest of reverse_hierarchical_entropy/main.tex: pad each coarse cell's fine children to a complete binary tree, and process its internal nodes by reverse depth. For a total of F supplied fine cells, P_r<=F 2^{-r}, with 1<=P_r for 0<=r<R, R the maximum height. The entropy chain rule gives the natural target G_nat=sum_r sum_j c_j E_{jr}. The desired bit target is G=G_nat/ln 2. R=0 or C=0 gives a constant machine.

Let epsilon>0, 0<delta<1, u=min(1,epsilon ln 2/C). Choose alpha0 to be a reciprocal power of two with u/256<alpha0<=u/128. Set
alpha_r=alpha0 2^{-floor(r/16)}, ell=ceil(log_2(1/delta)),
m_r=4/alpha_r,
N_r=least power of two >=2 alpha_r^{-2}(ell+r+3).

All are fixed before the input law is observed. In particular m_r is a positive integer and
2 alpha_r^{-2}(ell+r+3)<=N_r<4 alpha_r^{-2}(ell+r+3).
Perform N_r fresh episodes in layer r. Their bits have a common mean within alpha_r/4 of z_r. With sample mean zhat_r, Hoeffding gives
Pr(|zhat_r-z_r|>alpha_r) <= 2 exp(-N_r alpha_r^2/2)
                         <= delta 2^{-r-2}.
The weaker alpha_r/2 bias bound suffices for this estimate. It is valid conditional on all previous completed layers.

At the start of layer r the rounded accumulated value a_r lies in [0,r] and on the alpha_{r-1} grid (a_0=0). Since the dyadic N_r is a multiple of 1/alpha_r and alpha_{r-1} is an integer multiple of alpha_r, N_r a_r is an integer. Retain the single shared integer
A=N_r a_r + s,
where s is the number of successful episodes so far in the current layer. There is NO separate stored a_r or s. Every episode completion increments A by its bit, advances a trial index i by one, and on the final completion forms
a_{r+1}=alpha_r floor(A_updated/(N_r alpha_r)).
This needs neither recovering a_r nor knowing s separately: A_updated/N_r is precisely a_r+zhat_r. A transition to the next layer initializes its shared counter from the new rounded value, with i=0. At the final layer round once to the alpha0 grid and enter the absorbing output label for a_out. Its fixed decoder is (C a_out-R C_-)/ln 2, clipped to the actual known target range when appropriate (entropy [0,log_2 n]). Before completion every state also has a fixed decoder; no elapsed-time input is provided.

By the triangle inequality and downward rounding error, the simultaneous good event (probability >=1-delta/2) implies
|a_out-sum_r z_r| <=2 sum_r alpha_r+alpha0 <=65 alpha0.
The sum of alpha_r over all nonnegative r is 32 alpha0. The output error in bits is at most 65 C alpha0/ln 2<epsilon. This argument does not require independence of estimates from their durations. Nor does it require access to any completed per-layer estimate.

## 4. Every allocated state and the improved cost

For 0<=r<R, use a disjoint layer state set. Its state data:
* i in {0,...,N_r-1}, the completed-trial count;
* A in {0,...,(r+1)N_r}, the shared integer (unreachable combinations may be counted);
* a selection flag, or a tagged parent, first child bit, and counter k in {0,...,m_r-1}.

A selection transition chooses j and parent with the current sample or immediately completes the episode. A collection transition checks membership, ignores outside samples or applies Section 1. The terminal sign complement, shared counter update, and layer change occur within the same randomized transition. The final decoder can be assigned at the absorbing state; no arithmetic value beyond its index is retained in runtime state. Program constants are fixed. This is a single time-invariant finite-state transition map on the disjoint union.

The allocated state count in layer r is at most
S_r <= N_r ((r+1)N_r+1)(1+2P_r m_r)
    <= 384 P_r (r+1) alpha_r^{-5}(ell+r+3)^2.
Indeed ((r+1)N_r+1)<=2(r+1)N_r, 1+2P_r m_r<=3P_r m_r, m_r=4/alpha_r, N_r<4 alpha_r^{-2}(ell+r+3).

There are at most 1+floor(R/alpha0)<=1+F/alpha0 absorbing states. Thus
S <= 384 F alpha0^{-5}(ell+3)^2
       sum_{r>=0}(r+1)^3 2^{-r+5 floor(r/16)}
       + 1+F/alpha0
  = O(F max(1,C/epsilon)^5 (1+ln(1/delta))^2).
For an explicit constant group r=16k+j, 0<=j<16, use (r+1)^3<=16^3 (k+1)^3<=16^3 2^{3k}; the remaining ratio in k is 2^{-8}. The sum is below 16384, without a numerical scan.

At fixed tolerances this remains O(F) states, now with accuracy exponent five instead of seven in the first hierarchy proof. State cardinality is not memory-word count or bit-time. The shared counter identity and the smaller harmonic factory contribute separate savings: one shared register replaces the separate accumulated scalar and trial-success registers, and the inner binomial success count disappears. The trial clock and accepted-bit counter remain in the state count.

The actual total sample stopping time T is almost surely finite. Its expected value is bounded by the fixed constant
T_* = sum_{r<R} N_r(1+P_r H_{m_r})
    <= 8 F alpha0^{-2} sum_{r>=0} 2^{-r+2 floor(r/16)}
                   (ell+r+3) (1+ln(4/alpha0)+r ln 2/16)
    = O(F max(1,C/epsilon)^2 (1+ln(1/delta))
                                  (1+ln max(1,C/epsilon))).
The inequality uses P_r>=1, H_m>=1, and ln m_r=ln(4/alpha0)+floor(r/16) ln2. The series converges by geometric decay and polynomial factors. If a rational bound is desired, use H_m<=1+ceil(log_2 m) and the displayed finite sum. No algorithm must evaluate T_* from the unknown distribution.

At every ordinary deterministic sample time t>=2T_*/delta,
Pr_p(|estimate_t-G(p)|>epsilon)<=delta/2+Pr_p(T>t)<=delta,
uniformly in p. At infinite time the same fixed-initial-state sup_p limsup_t criterion holds. There is no free stopping signal: the output is fixed by the absorbing state even if the external observer stops earlier or later.

The recurrent reset construction of the main hierarchy proof transfers unchanged: independently reset each step with fixed probability lambda<=min(1/2,delta/(4T_*)), e.g. a dyadic within a factor two of this positive bound. The stationary geometric-age mixture has bad mass <=delta/2+lambda E T<=3delta/4 and the first common reset couples within TV (1-lambda)^t. Thus it gives ordinary-time error <=delta for t>=lambda^{-1} ln(4/delta) with no extra states; the reachable chain is irreducible and aperiodic for each p. This assertion concerns a fixed iid law, not changing data.

## 5. General nonnegative disagreement-score representation

For a fixed child alphabet of size d, replace the binary first child bit by its child label. Let w_k>=0, k>=1, sum w_k=1, and W(j)=sum_{k>=j} w_k. For any posterior q on d labels define
Psi(q)=sum_{k>=1} w_k [1-sum_{a=1}^d q_a^{k+1}].
It is in [0,1], continuous (uniform convergence by summable weights) and concave (negative nonnegative sum of convex power functions). Choose the conceptual independent K with law w_k, cap at m and stop on first disagreement. For a same-label accepted bit at step j<m with W(j)>0, stop failure with probability w_j/W(j); otherwise continue. Unreachable W(j)=0 phases can terminate arbitrarily. The capped law is exact and the uniform bias is <=W(m+1). Per selected parent there are at most d m collection states. Its selection-weighted unconditional expected duration is <=1+P sum_{j=1}^m W(j), for disjoint parents of positive probability, by the same conditional acquisition argument.

This covers a family of bounded trace impurity scores with a single probability-generating mechanism. Examples: w_1=1 gives Gini impurity 1-sum q_a^2; w_{k0}=1 gives the power impurity 1-sum q_a^{k0+1}; harmonic weights give -sum_a (1-q_a) ln(1-q_a), equal to natural Shannon entropy when d=2. The latter is not Shannon entropy for arbitrary d. If W(m+1)=O(m^{-s}) for some fixed s>0 then a polynomial-accuracy finite-state primitive results, suitable for the reverse-size composition theorem whenever the target has an actual bounded additive layer decomposition. No such decomposition is assumed for arbitrary nonlinear entropy or divergence. In particular, relative moment precision for logarithmic Renyi entropy cannot be inferred merely from additive collision estimation. The different scores here are consequences of a common identity, not counted independently as resolved open problems.

## 6. Source, formation and status

The harmonic cutoff law, classical logarithm series, entropy chain rule, iid conditioning, concentration and the stopping/accumulation arguments are the mathematical ingredients. The immediate comparator is the complete saved reverse hierarchy proof and its published-paper contract (Berg, Ordentlich, Shayevitz, IEEE TIT 71(5), 3334--3349, arXiv:2406.06312v3, equations (1)--(3), Theorems 1--3 and Section VII). Their fixed-initial autonomous state criterion allows absorbing machines; even the recurrent variant is covered here. The known classical limited-space work of Acharya et al. (1911.07976) and Aliakbarpour et al. (2205.09804) obtains linear sample dependence at fixed tolerances; the asserted advance is the joint explicit state bound and precision schedule, not linear sample dependence alone. This supplement does not declare global novelty for the harmonic identity or Bernoulli factories. Targeted further comparison with Bernoulli factory and entropy estimation literature is required before promotion.

For Shannon entropy, F=n; for conditional/mutual/conditional mutual information use the same signed nested partitions in the main hierarchy proof. The prior affine-fiber lower bound yields the matching linear state order at its stated sufficiently small fixed tolerances. The positive integer cutoff and sample schedule use only rational transition probabilities for entropy, and rational mixtures for supplied rational c_j; the fixed output coefficient 1/ln2 is allowed by the original state model. A literal transition table and membership formation may be larger than the state count and are separately charged; random-bit implementation of rational hazards is distinct from the original random transition convention. Output range clipping is allowed by the fixed decoder. There is no approximate logarithm table to form during the machine's operation. No empirical model, numerical computation, host experiment, new Lean verification, or publication of a resolution is claimed.

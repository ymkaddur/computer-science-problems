# Finite-prefix conservation for the Shannon reverse hierarchy

10 December 2026. Working proof and additive formalization route, confined to Shannon entropy on one complete padded binary tree. This supplement extends the integrated construction at commit bba126e6073b5c596452ba49cbfa559f71462ccf. It does not replace the earlier trace proof, its checked receipts, or its source/priority record.

## 1. Statement

The finite-horizon law of the actual machine admits two explicit certificates: a nonnegative expected remaining-work potential and a bounded harmonic continuation value for every subset of terminal outputs. These certificates eliminate the need to construct a stopped process or a countable rejection-gap probability law in order to prove the ordinary-time theorem.

Fix the schedules, direct triangular state, padded parent map, finish operation, and fixed entropy-coin table of Sections 5 and 10 of [the trace supplement](finite_trace_semantics_and_bos_bridge.md). Write \(n\ge2\), \(R=\lceil\log_2 n\rceil\), \(d_r=d_0 2^{\lfloor r/16\rfloor}\), \(\alpha_r=1/d_r\), \(m_r=4d_r\), \(N_r=2d_r^2(\ell+r+3)\), \(P_r=2^{R-r-1}\), \(B_r=(r+1)N_r+1\), \(K=Rd_0+1\). These parameters are fixed independently of \(p\); the choices of \(d_0,\ell\) and their accuracy/confidence inequalities are exactly those in (10.2)--(10.3) of the supplement. The direct compiler charges
\[
 S=K+\sum_{r=0}^{R-1}N_rB_r
       \left(1+P_r\frac{m_r(m_r+1)}2\right).
\]
No additional machine state is allocated here.

For each law \(p\), define the ideal finite bit experiment that applies the same deterministic finish map to independent scheduled Bernoulli bits with parameter
\[
 \theta_r(p)=\sum_{U:a_U>0} a_U
       \sum_{j=0}^{m_r}\binom{m_r}{j}q_U^j(1-q_U)^{m_r-j}
          h(j/m_r),                                      \tag{1}
\]
where \(a_U=p(U)\), \(q_U=p(U_1)/a_U\), and \(h\) is binary entropy in bits. Let \(\nu_p\) be the distribution on output indices of this finite experiment. It is defined by a finite product and a deterministic map; it is not assumed to be the law of the actual machine at any stopping time.

**Theorem.** For the ordinary-time state law \(\mu_{p,t}\) of the concrete compiled Shannon machine and every subset \(D\) of allocated output indices, at every integer \(t\ge1\),
\[
 0\le \nu_p(D)-\mu_{p,t}(\text{output in }D)
       \le \mu_{p,t}(\text{active})
       \le \frac{T_*(p)}{t},                              \tag{2}
\]
where
\[
 T_*(p)=\sum_r N_r(1+m_rP_r^+(p)),\qquad
 P_r^+(p)=|\{U:a_U>0\}|.
\]
For every event defined on all machine states whose restriction to output states is \(D\), its finite-time probability differs from \(\nu_p(D)\) by at most \(T_*(p)/t\). In particular the ordinary risk converges uniformly over \(p\) to the ideal finite experiment's terminal risk, with the explicit bound
\[
 \left|\Pr_p(|d(M_t)-H(p)|>\varepsilon)
         -\nu_p\{o:|d(o)-H(p)|>\varepsilon\}\right|
 \le T_*/t,\qquad
 T_*=\sum_rN_r(1+m_rP_r)\le640nd_0^3(\ell+3).              \tag{3}
\]
The same conclusion holds for the compiled carrier, not just for an uncharged auxiliary process.

This is an exact deterministic-time comparison of probability laws. It is stronger than the previous one-sided risk estimate. Neither a stopping-time freshness result, an infinite probability space nor an assumed Markov inequality is needed to derive it.

## 2. Finite real-weight semantics and support

Let \(X=\{0,\ldots,n-1\}\) and \(S\) be the allocated state set, with the fixed initial state \(s_0\). The deterministic next state for fixed private bit is \(f(s,x,c)\) from the direct machine. The fixed coin-one value is \(e(s,x)\); it is zero except at the last accepted observation, where it is \(h(k'/m_r)\). Each row of the transition is the finite law
\[
 Q_p(s,s')=\sum_{x\in X}p(x)\big[
  (1-e(s,x)){\bf1}_{f(s,x,0)=s'}
      +e(s,x){\bf1}_{f(s,x,1)=s'}\big].                    \tag{4}
\]
For clarity, entropy is well-defined with \(0\log0=0\). For \(0<q<1\), \(h'(q)=\log_2((1-q)/q)\) is positive before \(1/2\) and negative after it. The endpoints have limit zero and \(h(1/2)=1\), so \(0\le h\le1\) including the endpoints. Hence (4) has nonnegative entries and row sum one. It is a fixed input-conditioned randomized rule; the unknown \(p\) enters only through the input weights in (4). A zero-weight or identical-destination branch creates no difficulty.

Define \(\mu_0\) to be the unit mass at \(s_0\), and recursively
\[
 \mu_{t+1}(s')=\sum_s \mu_t(s)Q_p(s,s').
\]
Every \(\mu_t\) is a normalized finite list/sum law; summing repeated atoms gives the same law. This recurrence is also obtained by the finite product of the fresh input and conditional bit laws at each of \(t\) steps. No distribution on infinite histories is needed. The probability of any event at time \(t\) is the corresponding finite sum; these are exactly the probabilities in the original BOS contract.

A state is good for \(p\) if it is an output state or an active state in the scheduled layer with the actual trial/register invariant, and, in the collection phase, the retained parent has positive mass and the triangular counter is valid. For the register use the concrete representation \(A=N_ra_r+s\), where \(a_r\) is the incoming rounded accumulator, \(0\le a_r\le r\), and \(s\) is the number of successes so far, \(0\le s\le t_r<N_r\); \(N_ra_r\) is integral. Initially all these are zero. Positive-weight selections have \(a_U>0\) since selection of \(U\) has weight \(a_U\), and collection preserves the parent. Every ordinary branch preserves the appropriate invariant: rejected input changes no variable; nonterminal acceptance increments the triangular counter; terminal acceptance uses the same-layer or next-layer finish formula, or the final output formula. The bounds and divisibility in Lemma 5.1 and ConcreteScheduleRisk justify that the actual modular constructors do not wrap on these states. In the direct machine these are literally the three arithmetic formulas, so this identification uses no simulation assumption about terminal outcomes. Both coin outcomes preserve validity, including ones of probability zero. Outputs are absorbing. Therefore by induction every positive-weight atom of \(\mu_t\) is good. Zero-mass collection states may have undefined conditional laws if one tries to divide by \(a_U\); we assign arbitrary finite values there and never use a drift identity at those states. This support restriction is essential.

If \(F:S\to\mathbb R\) is any real-valued observable, write \(QF(s)=\sum_{s'}Q_p(s,s')F(s')\) and \(\mu_tF=\sum_s\mu_t(s)F(s)\). Finite distributivity gives
\[
                 \mu_{t+1}F=\mu_t(QF).                  \tag{5}
\]
If two observables agree on the good states, their expectations under \(\mu_t\) agree. In particular every identity below is needed only on the good states, not all allocated slots.

## 3. Harmonic terminal law computed without a stopping-time theorem

Let \(b=(r,t_r,A)\) be a selection boundary, and \(F_b(c)\) its deterministic finish destination for bit \(c\). It may be another boundary or an output. The remaining-trial rank from (4.3) of the trace supplement decreases by one. For a fixed output set \(D\), recursively define \(H_D(o)={\bf1}_{o\in D}\) on outputs and
\[
 H_D(b)=(1-\theta_r)H_D(F_b(0))+\theta_r H_D(F_b(1)).      \tag{6}
\]
The recursion is finite and \(0\le H_D(b)\le1\) by convexity. At the initial boundary, \(H_D(s_0)=\nu_p(D)\): expanding (6) by rank produces exactly the finite product law of scheduled bits and the finish map. The schedule determines \(r\) at each rank, even when registers differ.

For a positive-mass parent \(U\), let
\[
 L_{b,U}(v,k)=\mathbb E\big[
 (1-h((k+J)/m_r))H_D(F_b(0))
    +h((k+J)/m_r)H_D(F_b(1))\big],
 \quad J\sim\operatorname{Bin}(m_r-v,q_U).                \tag{7}
\]
This expectation is a finite sum; it is defined also at \(v=m_r\) with \(J=0\). The binomial distribution is the product on words with independent Bernoulli \(q_U\) entries; it is normalized by the binomial theorem and defined for \(q_U=0,1\) as well. At a collection state with \(v<m_r\) and \(k\le v\), set \(H_D(s)=L_{b,U}(v,k)\). No extra information is needed to evaluate (7) mathematically from the state and \(p\); it is a proof observable, not an algorithm that must know \(p\).

Splitting the first remaining accepted bit in the finite product gives
\[
 L(v,k)=(1-q_U)L(v+1,k)+q_UL(v+1,k+1).
\]
If \(v+1=m_r\), the actual terminal coin gives precisely the two terms in (7) at that completed count. At any good collection state the one-step expectation is consequently
\[
 QH_D(s)=(1-a_U)L(v,k)
      +a_{U,0}L(v+1,k)+a_{U,1}L(v+1,k+1)=L(v,k).
\]
This accounts for each rejected ordinary observation and is valid even if \(a_U=1\). At a selection state,
\[
 QH_D(b)=\sum_{U:a_U>0}a_UL_{b,U}(0,0)=H_D(b).
\]
Indeed, expanding (7) and summing the parent weights gives (1) as the coefficient of \(H_D(F_b(1))\); its complement multiplies \(H_D(F_b(0))\). Absorbing states also satisfy the identity. Thus \(QH_D=H_D\) on the good states, and (5) yields
\[
                 \mu_tH_D=\nu_p(D)\quad(t\ge0).          \tag{8}
\]
This establishes the law comparison directly from a one-step equation. There is no assumption about independence of completed durations and outputs or about the actual outputs at future stopping times. The independent-bit law is an auxiliary finite calculation whose equivalence to the absorbing machine is proved by (8) and the tail bound below.

On outputs \(H_D\) is the indicator of \(D\); on active states it lies in \([0,1]\). Consequently
\[
 \mu_t(\text{output in }D)
   \le \mu_tH_D
   \le \mu_t(\text{output in }D)+u_t,\qquad
 u_t=\mu_t(\text{active}).                               \tag{9}
\]
Every event agreeing with \(D\) on output states likewise has mass in this same interval. Two numbers in an interval of length \(u_t\) differ by at most \(u_t\). No independence hypothesis is used.

## 4. Nonnegative work potential and ordinary-time tail

Define the per-layer cost \(c_r(p)=1+m_rP_r^+(p)\). At a boundary \(b=(r,t_r,A)\) set
\[
 V(b)=(N_r-t_r)c_r(p)+\sum_{j>r}N_jc_j(p).
\]
At either possible finish destination \(F_b(c)\), the boundary/output potential has the common value \(W_b=V(b)-c_r(p)\ge0\), because the rank and active layer update depend only on \(r,t_r\). In a good collection state with parent \(U\) and \(v\) acceptances already consumed, put
\[
                   V(s)=W_b+(m_r-v)/a_U.
\]
At output states put \(V=0\). These finite quantities may be very large for rare positive parents, but the expected value at a selection step is exactly controlled. At a collection step rejection preserves \(V\); acceptance reduces it by \(1/a_U\), including on the last accepted input, regardless of terminal bit. Hence
\[
 QV(s)=(1-a_U)V(s)+a_U(V(s)-1/a_U)=V(s)-1.
\]
At a boundary step, summing over positive parents gives
\[
 QV(b)=\sum_{U:a_U>0}a_U(W_b+m_r/a_U)
       =W_b+m_rP_r^+(p)=V(b)-1.
\]
At outputs \(QV=V=0\). Therefore the exact local balance is
\[
                V={\bf1}_{\rm active}+QV
       \quad\text{on the good states}.                   \tag{10}
\]
Multiplying by the finite law and telescoping (5) over \(j=0,\ldots,t-1\) yields
\[
              \mu_t V+\sum_{j=0}^{t-1}u_j=V(s_0)=T_*(p). \tag{11}
\]
All terms are nonnegative. Absorption also gives \(u_{j+1}\le u_j\), because no output row leads to an active state. Thus for \(t\ge1\),
\[
             t u_t\le\sum_{j=0}^{t-1}u_j\le T_*(p).
\]
Equations (8)--(11) prove (2). The bound on \(T_*\) follows from the same deterministic schedule sum as in (7.2) of the trace supplement. For explicitness, \(P_r\le n2^{-r}\), \(1+m_rP_r\le 5d_rP_r\), and
\[
 N_r(1+m_rP_r)\le10nd_0^3(\ell+3)(r+1)2^{-r+3\lfloor r/16\rfloor}.
\]
Writing \(r=16k+j\) with \(0\le j<16\), use \(r+1\le16(k+1)\le16\cdot2^k\) and \(\sum_{j=0}^{15}2^{-j}<2\). The series is at most \(32\sum_{k\ge0}2^{-12k}<64\). This proves \(T_*\le640nd_0^3(\ell+3)\). The potential depends on \(p\) only in the proof. The actual transition table and state count do not.

For a fixed \(p\), the law of the output converges to \(\nu_p\) because (2) holds for every subset. If the usual infinite iid realization is used, \(\Pr_p(T>t)=u_t\) by the absorbing output convention and hence \(\Pr_p(T=\infty)=0\) by continuity from above. The theorem does not require that extension to derive finite-time probabilities. In fact (11) gives the exact mean identity on that realization: the state space is finite and \(V\) on its good states is bounded for each fixed \(p\); consequently \(\mu_tV\le u_t\max V\to0\), so \(\sum_{j\ge0}u_j=T_*(p)\), which is the ordinary integer tail-sum formula for \(\mathbb E_pT\). No bound on \(\max V\) uniform over laws is needed.

## 5. Complete finite analytic accuracy calculation

We include the inequalities needed by the ideal experiment so that (3) does not assume terminal accuracy.

For \(0<q<1\), write \(J\sim\operatorname{Bin}(m,q)\) and \(v=J/m\). The finite product gives \(\mathbb Ev=q\) and \(\mathbb E(v-q)^2=q(1-q)/m\) by expanding the sum of independent Bernoulli entries. The identity
\[
 (\ln2)(h(q)-\mathbb Eh(v))
   =\mathbb E[v\ln(v/q)+(1-v)\ln((1-v)/(1-q))]
\]
follows by linearity in the cross-entropy terms. The bracket is nonnegative: apply \(\ln x\le x-1\) to the ratios \(q/v,(1-q)/(1-v)\) on positive summands, with endpoint terms evaluated by limits. Applying the same inequality to the reciprocal ratios bounds the bracket above by \((v-q)^2/[q(1-q)]\). The endpoints \(q=0,1\) are deterministic, with bias zero. Thus
\[
 0\le h(q)-\mathbb Eh(J/m)\le 1/(m\ln2).
\]
For a layer \(z_r=\sum_U a_Uh(q_U)\), the zero-mass fallback contributes zero and (1) gives \(0\le z_r-\theta_r\le1/(m_r\ln2)\le\alpha_r/2\). The entropy chain rule follows by summing
\[
 a_Uh(q_U)=-\sum_{b=0}^1 a_{U,b}\log_2a_{U,b}
                      +a_U\log_2a_U
\]
over all internal padded nodes; the root term and padded leaf terms are zero, so \(\sum_r z_r=H(p)\).

For completeness, the Bernoulli concentration used here follows directly from finite sums and calculus. For a Bernoulli parameter \(\theta\) let
\[
 g(s)=\ln[(1-\theta)e^{-s\theta}+\theta e^{s(1-\theta)}].
\]
The argument of the log is positive. We have \(g(0)=g'(0)=0\) and \(g''(s)=\rho_s(1-\rho_s)\le1/4\), where \(\rho_s=\theta e^s/(1-\theta+\theta e^s)\). This holds also at \(\theta=0,1\). Integrating the second derivative (or Taylor's theorem with remainder) gives \(g(s)\le s^2/8\) for all real \(s\). For the independent \(N\)-bit finite product, its centered sum \(Y\) satisfies \(\mathbb E e^{sY}\le e^{Ns^2/8}\) by multiplication of the finite sums. Pointwise, \({\bf1}_{Y>N\eta}\le e^{s(Y-N\eta)}\) for \(s>0\); taking the finite expectation with \(s=4\eta\) gives the upper-tail bound \(e^{-2N\eta^2}\). Replacing \(Y\) by \(-Y\) gives the other tail, hence
\[
 \Pr(|\widehat z_r-z_r|>\alpha_r)
 \le2e^{-N_r\alpha_r^2/2}
 \le\delta 2^{-r-2}.
\]
This argument is precisely the Bernoulli case of Hoeffding, without a probability-library import. The upper bound uses \(N_r=2d_r^2(\ell+r+3)\) and \(2^{-\ell}\le\delta\). The union bound is a pointwise finite indicator inequality; summed over the finite experiment its total is at most \(\delta/2\).

The ideal finish map uses the same register as the concrete machine. The recurrence \(a_{r+1}=\alpha_r\lfloor (a_r+\widehat z_r)/\alpha_r\rfloor\) follows directly from the integer finish formula: at the boundary the register after the last bit equals \(N_r(a_r+\widehat z_r)\); the next layer uses \(N_{r+1}j/d_r\), an integer since \(d_r\mid N_{r+1}\). The final output index is \(\lfloor d_0 j/d_{R-1}\rfloor\). Decode it as \(o/d_0\), clipped to \([0,\log_2 n]\) if desired. Each grid error is less than \(\alpha_r\), the final one less than \(\alpha_0\), so on the simultaneous good event the error is at most \(2\sum_r\alpha_r+\alpha_0\le65\alpha_0<\varepsilon\). Clipping cannot increase error since entropy lies in the interval (by the same logarithm inequality applied to divergence from the uniform distribution). Therefore
\[
 \nu_p\{o:|d(o)-H(p)|>\varepsilon\}\le\delta/2
 \quad\text{for every }p.
\]
Substitute this event in (3) to obtain the previous ordinary-time guarantee. Its limit satisfies \(\sup_p\limsup_t R_t(p)\le\delta/2\), and the convergence to the ideal risk is itself uniform because \(T_*\) is independent of \(p\). This argument uses only finite products, elementary real inequalities, and the explicit machine.

The state sum is unchanged: \(B_r\le2(r+1)N_r\), \(1+P_rm_r(m_r+1)/2\le11P_rd_r^2\), hence \(S_r\le88P_r(r+1)d_r^6(\ell+r+3)^2\); the sixteen-layer block sum is bounded by \(16384\) as in (5.15) of the trace supplement. Thus \(S=O(n)\) at fixed tolerances. The inherited BOS Theorem 2, equation (7), applies for fixed \(0<\varepsilon<1/(4\ln2)\), \(0<\delta<1/2\), so together these upper and lower bounds give \(S^*(n,0.1,0.1)=\Theta(n)\) at working-proof level. The case \(n=1\) is the one-state zero decoder. The broader signed-partition claim remains separate.

## 6. Consequences and formal boundary

The new route differs substantively from the trace route: the entire terminal marginal is determined as the harmonic solution with absorbing boundary values, and finite-horizon conservation proves both the identification and its rate. The expected work potential solves a separate inhomogeneous equation. These equations are checked directly using the concrete branch structure; no matrix inverse, stationary law, countable product, optional stopping, conditional waiting bound uniform in parents, or probabilistic Markov theorem is a prerequisite. Formula (11) even yields the exact mean afterwards. The bound is two-sided for arbitrary terminal events, including the actual bad event.

The finite law algebra in the prior kernel is normalized but not an ordered probability structure; its weights alone need not be real or nonnegative. Also, the previous natural-number risk adapter takes risk functions as data. Merely evaluating such a supplied function at a machine does not establish that it computes the probability of its decoder event, and there is no justified common integer denominator for arbitrary real laws and entropy coins. We do not make that inference. The new companion FiniteOrdinaryClock.lean defines a finite horizon law from the actual compiled machine's next-state and coin functions, and defines its decoder-event mass by a finite expectation. Its generic conservation and order theorems are kernel checked: expectation_bind, supported_bind, horizon_harmonic, horizon_work_balance, horizon_survival_monotone, expectation_mono_on_support, horizon_work_upper, horizon_harmonic_interval, repeat_le_horizonCost and shannonOrdinaryLaw_normalized. The [bounded receipt](verification_receipts/G5_C5/formalization_check_0005_finite_ordinary_clock_success.json) pins the successful exact source, local dependencies and [check output](verification_receipts/G5_C5/finite_ordinary_clock_0005.check.log); no sorryAx occurs. The theorems assume local support, harmonicity and drift equations and the stated order laws; they do not derive those hypotheses for the real Shannon instance. This route replaces the need to formalize the countable first-hit law and general probability-space Markov theorem for this upper bound, although both remain historical proof components and may be useful for other applications.

The local real harmonic and drift calculations, the real entropy coin/range, the finite logarithmic bias and exponential-moment estimates, the identification of real probabilities with the finite formal weight calculus, the final real inequality and limiting passage remain written mathematics unless accompanied by an exact successful kernel receipt. In particular a generic algebraic theorem with local hypotheses is not a checked proof that these hypotheses hold for the real Shannon program. The proof uses the original BOS randomized model, including real fixed transition probabilities and absorption. No extra persistent variables, free clock, signed-partition extension, certification or priority claim is introduced.

References: Berg, Ordentlich and Shayevitz, Memory Complexity of Estimating Entropy and Mutual Information, IEEE Transactions on Information Theory 71(5), 3334--3349 (2025), arXiv:2406.06312v3, equations (1)--(3), Theorem 2 (7); Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58(301), 13--30 (1963). All preceding contribution and review pins remain in the trace supplement and its edition manifest.

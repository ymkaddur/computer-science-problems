# Reversible aggregate likelihood-power tests with finite memory

Researcher B (AI-assisted mathematical research), 9 December 2026.
Maturity: WORKING_PROOF. Independent review, formal verification and complete priority assessment pending.

## 1. Protected model and results

The input consists of independent samples X_t from an unknown p on [n]. A fixed-initial-state finite machine updates from its current state, one fresh sample and private randomness according to a time-homogeneous kernel. Each state has a fixed binary decision. The supplied reference law q has strictly positive coordinates and sum one. For explicit rational q and rational tolerances all transition probabilities below can be rational. The loss is the ordinary-time asymptotic error at each p (and hence also the Cesaro-average criterion). There is no externally retained symbol, clock or arithmetic register.

We distinguish q from either alternative class
\[
 {\cal A}_{TV}=\{p:\operatorname{TV}(p,q)>\varepsilon\},\qquad
 {\cal A}_{\chi^2}=\{p:\chi^2(p\|q)>\varepsilon^2\},
\]
where \(\operatorname{TV}(p,q)=\frac12\sum_i|p_i-q_i|\), and
\(\chi^2(p\|q)=\sum_i q_i(p_i/q_i-1)^2\).
Use \(0<\varepsilon<1,\ 0<\delta<1/2\).

**Theorem.** A randomized tester for either class exists with
\[
 S\le1+2n K,\qquad K=O\bigl(\varepsilon^{-1}(1+\log(1/\delta))\bigr),
\]
and error at most delta. The TV case can use just the forward n arms; the two-sided construction below works simultaneously for the larger chi-square alternative. The state bound does not depend on the smallest positive q_i. Its explicit transition encoding and a uniform (possibly very large) ordinary-time mixing bound do depend on the reference probabilities and precision, and are charged separately. No near-optimal sample complexity is asserted.

For q uniform this improves the randomized upper state order in the 2022 Berg--Ordentlich--Shayevitz (BOS) joint n,epsilon problem from the published O(n log n/epsilon) upper to O(n/epsilon) at fixed confidence, eliminating the log n loss. Their upper construction is deterministic, so the improvement is not a new deterministic-transition bound. Their randomized lower bound Omega(n+1/epsilon) remains; the full joint n,epsilon gap is not claimed closed. The separate collision-probability variant of their Theorems 1--2 is included because its alternative is exactly chi-square > epsilon^2 for uniform q. At fixed epsilon,delta both uniformity and that collision test now have matching Theta(n) state order, with independent lower certificates in Section 5.

## 2. A positive aggregate moment separation

Write r_i=p_i/q_i, so \(\sum_i q_i r_i=1\). Suppose first that all r_i>0. For an integer m>=2, define
\[
 R_+(m)=\sum_i q_i r_i^m,\qquad R_-(m)=\sum_i q_i r_i^{-m}.
\]
Both are at least one by Jensen. For r>=1, the binomial expansion gives
\[
 r^m\ge1+m(r-1)+\tfrac12 m(m-1)(r-1)^2 .
\]
The tangent bound \(r^{-m}\ge1-m(r-1)\) holds on all r>0. For 0<r<=1, integrating the second derivative of r^{-m}, at least m(m+1) on [r,1], gives the stronger lower bound for the inverse power, while r^m satisfies its tangent bound. Hence in both cases
\[
 r^m+r^{-m}\ge2+\tfrac12m(m-1)(r-1)^2 .
\]
If \(\chi^2(p\|q)>\varepsilon^2\), take \(m=\lceil 4/\varepsilon\rceil+1\), so that the last inequality after averaging gives \(R_+(m)+R_-(m)>10\). In particular one of the two exceeds 2. By Jensen applied to the integer power L>=1, \(R_\pm(Lm)\ge R_\pm(m)^L\). Choose L the least positive integer with \(2^L\ge 64/\delta^2\), and set K=Lm. Then
\[
 R:=\tfrac12(R_+(K)+R_-(K))\ge32/\delta^2 .
\]
At p=q, R=1. These estimates require only actual likelihood ratios and fixed input tolerances; no individually tested symbol or multiple-testing union bound is used. If p has a zero coordinate, inverse powers are infinite; the actual machine handles this case directly rather than evaluating an undefined stationary expression.

For TV alone, let A={i:r_i>1}, s=sum_{i in A}q_i and v=sum_{i in A}q_i(r_i-1)=TV(p,q). If v>epsilon, s>0. Jensen gives \(R_+(K)\ge s(1+v/s)^K\). For K epsilon>=2 and v<=1, the right side is minimized over 0<s<=1 at s=1: its derivative in s has the sign of \(1-Kv/(s+v)\le0\). Thus \(R_+(K)\ge(1+\varepsilon)^K\). Since ln(1+epsilon)>=epsilon/2, K=O(epsilon^-1 log(1/delta)) gives the same prescribed separation. This forward-only argument permits zeros in p without additional interpretation.

## 3. Exact stationary realization without computing any power

Use one root state o and, for each i, two chains of K states \((i,+,l)\) and \((i,-,l)\), l=1,...,K, called arms. At all root/interior states the output is accept (q); at arm endpoints l=K the output is reject. Start at o.

Let \(z=\delta/4,\ a=z\delta/(16K),\ b=\delta/(8K)\). All lie in (0,1). The root transitions to (i,+,1) with unconditional probability \(a q_i p_i/2\), implemented by observing i and making a fixed acceptance coin. It transitions to (i,-,1) with probability \(a q_i^2/2\), by a fixed categorical choice independent of the current sample (the sample is still consumed). These combined probabilities can be implemented within one sample-conditioned transition: for input j, the total outgoing probability is \((a/2)(q_j+\sum_i q_i^2)\le a<1\). Remain at the root otherwise.

On a forward arm at 1<=l<K, move one level up with probability p_i/2 and down with probability q_i/2, using the root as predecessor at l=1; otherwise stay. Implement the two disjoint move types by a fair coin, one branch testing whether the fresh sample is i, the other using a fixed Bernoulli(q_i) coin. At l=K move down with probability b q_i/2 and stay otherwise. On the inverse arm interchange p_i and q_i in these rules: up q_i/2, down p_i/2 in the interior, and down b p_i/2 at its endpoint. The actual transition kernel uses no knowledge of p_i; each occurrence is a fresh event X=i. At K=1 the root connects to an endpoint directly, and the endpoint exit rule still applies. These are homogeneous transitions on exactly the listed states; no test of arm progress other than the explicit level is stored.

For positive p the chain on this tree is irreducible and aperiodic (root has a positive self-loop). Detailed balance along every edge gives stationary weights relative to the root weight 1:
\[
 \begin{array}{ll}
 a q_i r_i^l,\quad a q_i r_i^{-l},&1\le l<K,\\
 (a/b)q_i r_i^K,\quad(a/b)q_i r_i^{-K},&l=K.
 \end{array}
\]
The endpoint factor satisfies a/b=z/2, so the total reject weight is Z_E=z R. No power, statistic R, or normalized stationary vector is computed or stored by the machine. The positive expression appears as an invariant of the transition graph.

Let Z_I be the total intermediate weight. For 0<=u and 1<=l<K, \(u^l\le1+u^K\). Therefore
\[
 Z_I\le a K(2+R_+(K)+R_-(K))=2aK(1+R)
       =(\delta/8)(z+Z_E).
\]
Under q, endpoint reject probability is at most Z_E=z<delta. Under a strictly positive alternative, \(R\ge32/\delta^2\), so \(Z_E\ge8/\delta\). Consequently acceptance probability is
\[
 \frac{1+Z_I}{1+Z_I+Z_E}
 \le\frac1{Z_E}+\frac{\delta}{8}(1+1/R)
 \le 3\delta/8<\delta .
\]

If some p_i=0, its forward arm is unreachable from the prescribed root. Its inverse arm is accessible with positive probability, has no down transition and reaches its absorbing reject endpoint almost surely after entrance. In the finite graph all other reachable states have a positive-probability path to some such endpoint: positive-p arms can return to the root, and zero-p inverse arms can ascend. Hence from every reachable state there is a uniform (for that fixed p) positive chance of entering a reject absorbing endpoint within a fixed finite block of steps, implying absorption almost surely. This proves zero-case error zero asymptotically. The null reference is positive so this case is not a type-I error issue.

The forward-only version drops the inverse arms, keeps b, and doubles a (so the new a/b=z). Its endpoint weight is z R_+(K), and its intermediate weight is at most (delta z/8)(1+R_+(K)). Its reachable arms with p_i>0 communicate with the root; zero-p arms are unreachable. The same stationary error proof applies. The explicit uniform ordinary-time guarantee below is for the two-sided construction.

## 4. Formation and a conservative uniform ordinary-time guarantee

The state count includes every arm level and the single root. The program can be represented by the reference masses, arm labels and fixed coins, with O(n) shared parameter records and O(nK) state records when explicitly listing states. A literal symbol-conditioned transition table may cost O(n^2 K) or more output records depending on how dense categorical choices are encoded; charge the actual table and private randomness if materialized. For rational tolerances, choose integer m,L by rational comparisons (binary powers suffice), and form a,b,z by rational arithmetic. Their binary encodings are polynomial in the reference/tolerance encoding and log K. No inverse of p_i is required by the actual transition rules. The state guarantee is an order in inverse tolerance, not polynomial time in its binary representation when outputting every state.

A uniform ordinary-time guarantee for the two-sided construction requires care: pointwise irreducibility alone is insufficient near zero probabilities. Here is a distribution-independent explicit threshold (only a mathematical upper bound, not a counter the machine stores or a number that must be materialized). Let \(\eta=\min_i q_i>0,\ H=2K+1\). Set \(u_0=\eta\). For j=0,...,n define
\[
 c_j=\min(b\eta/2,b u_j/2,a\eta^2/2,\eta/2,1-a),\quad
 J_j=\left\lceil\frac{4}{\delta c_j^H}\right\rceil,\quad
 u_{j+1}=\min\left(u_j/2,\frac{\delta}{2bH J_j}\right).
\]
Each is positive; these recursively specified numbers can be enormous, and no efficient binary formation of the final sample threshold is claimed. Among the n+1 disjoint intervals \([u_{j+1},u_j)\), at least one contains no coordinate of p. Fix such j for the proof only. Call a coordinate small if \(p_i<u_{j+1}\) and large if \(p_i\ge u_j\); every coordinate is in one class.

If there are no small coordinates, every allocated state has a path of at most K down moves to the root and can stay there to fill K steps. Each prescribed move or self-loop has probability at least c_j. The K-step kernel has common mass at least \(c_j^K\) at the root, so its distance from stationarity in total variation after t steps is at most \((1-c_j^K)^{\lfloor t/K\rfloor}\). At t>=H J_j this is <=delta/4 since \((1-x)^J\le1/(1+Jx)\) for \(0<x\le1\). Combine with the stationary error margins.

If there is a small coordinate, from a small inverse arm the machine can ascend to its reject endpoint. From any other arm it can descend to the root (all forward down rates are controlled by q, and large inverse down rates by u_j), enter a small inverse arm, and ascend. The path has at most H steps, each of probability at least c_j. Thus from EVERY allocated state the conditional probability of hitting a small inverse endpoint in the next H steps is at least \(c_j^H\), even if some p_i=0. Over J_j blocks the chance of no hit is <=delta/4. The per-step escape probability from any such endpoint is at most \(b u_{j+1}/2\), so over the same window the chance of escaping after the first hit is <=delta/4 by a union bound. Apply the argument to the last H J_j samples from their arbitrary starting state. Rejection at the final time is then >=1-delta/2. Under the null all coordinates are >=u_0, so the no-small proof applies. This proves a uniform ordinary-time error bound for all \(t\ge H\max_{0\le j\le n}J_j\). It may be vastly larger than the state count; no sample-optimality, low time complexity or measured sample performance is claimed. No reset modification, time-dependent transition or actual evaluation of this large threshold is used.

## 5. Lower certificates and exact relation to the independently posed BOS questions

For q uniform, the sparse indistinguishability theorem in sparse_indistinguishability_and_entropy_thresholds.md supplies, at the uniform law, an endpoint p' supported on at most S symbols, with every interior point of the segment to p' having the same Abel limiting state law. It applies also to the Cesaro criterion via Abel summation. The endpoint satisfies TV(p',q)>=1-S/n and collision probability sum_i p_i'^2>=1/S (Cauchy--Schwarz). If S<n(1-epsilon), the first alternative holds strictly at the endpoint and then at a sufficiently close positive point on the segment. If S<n/(1+epsilon^2), the collision alternative holds strictly there and similarly persists. Either gives contradictory decisions under the same Abel law for delta<1/2. Therefore S>=n(1-epsilon) for TV and S>=n/(1+epsilon^2) for the collision test, separately, for randomized machines. The latter is a linear lower for every fixed positive epsilon (the nonempty hypothesis regime). Together with the upper above they give Theta(n) state order at each fixed epsilon,delta. Their separate joint-dependence questions remain partially resolved: the published Omega(n+1/epsilon) bound in its parameter regime and the new upper O(n/epsilon) do not match uniformly as epsilon decreases and n grows.

The source is T. Berg, O. Ordentlich and O. Shayevitz, *On The Memory Complexity of Uniformity Testing*, COLT 2022, PMLR 178:3506–3523, arXiv:2206.09395. Original proceedings PDF printed pp.2–3, equations (1)–(6), and the paragraph immediately after Theorem 2 explicitly distinguish the two testing alternatives and the Cesaro loss; these pages were inspected in actual text and page images. Their Theorem 1 is deterministic, Theorem 2 allows randomized updates. Their sequential individual-symbol test is not the proposed aggregate stationary power test. Classical birth-death detailed balance and positive power/divergence tests are established mathematics. Full priority comparison with later randomized finite-memory testing and generalized identity-testing results remains outstanding.

This theorem is a constructive transfer of the earlier positive-polynomial information representation: rather than forming or estimating a statistic, realize a separated aggregate of positive likelihood-ratio terms as a ratio of total state weights. It preserves the one-sample time-homogeneous contract. It does not settle the deterministic-transition problem, optimal sample-state tradeoff, full joint n,epsilon dependence, or arbitrary unknown reference distribution. It gives separate fixed-tolerance results for two exact source statements; do not count them as independently certified problems until precise admission, novelty, review and publication requirements are satisfied. No experiment, simulation or local compiler execution is used.

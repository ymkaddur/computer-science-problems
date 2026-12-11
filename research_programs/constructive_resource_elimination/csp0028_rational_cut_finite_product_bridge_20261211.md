# A single rational cut certificate with a finite positive-product real shell

**Working proof and formal dependency reduction, 11 December 2026.** This note integrates the rational boundary construction and additive cut expansion of [revision 1efcb26](https://github.com/ymkaddur/computer-science-problems/blob/1efcb26b6c285ca4bc1365c7d08e1b9d4225bca8/research_programs/constructive_resource_elimination/csp0028_additive_cut_rational_boundary_20261211.md). It replaces its finite signed-row norm shell by a positive multiplicative induction, and gives one rational padded certificate for both irreducible and reducible graphs. All hypotheses of the real ordinary-time theorem are retained. The candidate Lean sources are not new kernel receipts.

## 1. Finite comparison without signed rows or a norm

Let \(P,Q\) be finite stochastic matrices over an ordered field with common initial probability row \(\xi\), and assume
\[
 P_{ij}\le(1+\omega)Q_{ij},\qquad Q_{ij}\le(1+\omega)P_{ij},
 \qquad \omega\ge0 .
\tag{1}
\]
For \(\mu_t^P=\xi P^t,\ \mu_t^Q=\xi Q^t\) induction gives the two coordinatewise inequalities
\[
 \mu_t^P(i)\le(1+\omega)^t\mu_t^Q(i),\qquad
 \mu_t^Q(i)\le(1+\omega)^t\mu_t^P(i).
\tag{2}
\]
At \(t=0\) they are equalities. At the next step every term of the nonnegative row sum is bounded by the product of the preceding bound and the corresponding entry bound in (1). This proves (2), including zero entries, without dividing by a coordinate. Consequently for any \(0\le g\le1\) either of the two readers is at most \((1+\omega)^t\) times the other.

For an integer \(T\ge1\) with \(2T\omega\le1\), one has \((1+\omega)^t\le1+2t\omega\) for \(0\le t\le T\). Indeed, if the bound holds at \(t\), multiplication by \(1+\omega\) adds the excess term \(2t\omega^2\le\omega\), giving the bound at \(t+1\). This is finite induction, not a series expansion or a logarithmic estimate. Since each reader expectation is in \([0,1]\), both signs of their difference are bounded by \(2T\omega\) throughout the prefix.

The same estimate holds for every common convex combination of reader times \(0,\ldots,T\), including the exact reset-padded row
\[
 b_T(P,z)=z\sum_{t=0}^{T-1}(1-z)^t\mu_t^P+(1-z)^T\mu_T^P ,
 \qquad 0<z<1 .
\tag{3}
\]
The coefficient sum is exactly one by finite telescoping. We have thus reduced the finite real transfer to positivity, scalar arithmetic, probability normalization and a finite integer induction. We do not claim that this finite induction is a sharp uniform-in-time relative estimate. For example, the probability of no exit through \(T\) updates in a wait state with transition probability \(a>0\) is \((1-a)^T\); with fixed \(\omega>0\), replacing \(a\) by \((1+\omega)a\) changes the reader by an amount bounded away from zero as \(a\downarrow0\) and \(T=\lfloor1/a\rfloor\), although the absolute one-step discrepancy tends to zero. This falsifies a uniform-in-time bound proportional to absolute entry error, not every possible uniform relative estimate. The factor \(T\omega\) is charged to the second, proof-only approximation.

## 2. One rational certificate for the complete real lower argument

Recall the affine-family setting. The actual vertex input laws \(p_i\), \(1\le i\le N\), have strictly positive real coordinates; their mixtures are \(p(q)=\sum q_i p_i\). A rational coefficient vector \(q^0\) defines an **exact real** null law, and every coefficient vector of support at most \(k\ge1\) defines a promised alternative. Both promise classes are nonempty and disjoint. The finite homogeneous randomized machine starts at a fixed state, consumes one independent symbol per ordinary update, has arbitrary real stochastic symbol rows, fixed binary reader \(g\), and pointwise limiting upper error \(0\le\delta<1/2\) in each promise. We prove \(S\ge k+2\) for its allocated state count \(S\).

Assume otherwise, restrict to its reachable carrier of \(s\le S\le k+1\) states, and put \(\gamma=(1-2\delta)/2>0\). A constant reader cannot satisfy the two risk promises, so \(s\ge2\). Choose rational \(0<\tau\le\gamma/(16s)\), \(0<e\le\tau/64\). The actual real kernels \(P_i\) at the vertex input laws have a common positive graph, since all input symbols have positive mass and the symbol rows are nonnegative. Round each row to a rational stochastic row \(\widehat P_i\) retaining its exact zero pattern and relative entry error at most \(e\). Rounding all positive entries except a largest one down to a sufficiently fine denominator and assigning the residual to that entry proves existence for a finite row with any positive-entry floor. These choices precede the construction of any alternative. By termwise comparison they apply uniformly to all mixtures \(P(q),\widehat P(q)\), even at a boundary of the coefficient simplex. They do not change the actual real input law.

At the rational reference form the stationary/grounded reader packet by the attributed finite positive-elimination theorem. If the common graph is irreducible, the rational bisection and final linear pivot of [1efcb26, Section 2](https://github.com/ymkaddur/computer-science-problems/blob/1efcb26b6c285ca4bc1365c7d08e1b9d4225bca8/research_programs/constructive_resource_elimination/csp0028_additive_cut_rational_boundary_20261211.md) give a rational \(q^1\) with support at most \(s-1\) and stationary reader at least the reference reader minus a chosen rational \(\zeta_b\le\gamma/8\). The rational bracket is allowed to meet a singular matrix; there one pivots in its kernel rather than inverting it. Its residual bound and common-graph minimum-flow argument guarantee the reader estimate at the actual rational stationary row of the sparse mixture. If the graph is reducible, use the earlier rational class-feature reduction: its \(d=|T|+\sum_{j:g|_{C_j}\ {\rm nonconstant}}(|C_j|-1)\) features preserve nonconstant closed-class stationary values and increase, or preserve, the transient harmonic coordinates. A one-sided pivot when \(T\ne\varnothing\) yields support \(\le d\le s-1\). If there are multiple closed classes and no transients the ordinary affine pivot gives support \(\le d+1\le s-1\). The actual rational harmonic reader for the new proxy is no smaller by the nonnegative killed inverse. Both cases therefore give fixed rational coefficients \(q^1\) with support \(\le s-1\le k\).

For each proxy kernel \(\widehat P(q^j)\), \(j=0,1\), form rational columns \(a_j,h_j\) with
\[
 \widehat P(q^j)a_j=a_j,\quad
 (I-\widehat P(q^j))h_j=g-a_j,\quad
 \Pi_j=\xi a_j,\quad \Pi_1\ge\Pi_0-\zeta_b.
\tag{4}
\]
In the irreducible case \(a_j\) is the constant stationary reader; in the reducible case it is the harmonic extension of the closed-class values. Formation is finite: ground one anchor in every closed class, use a positive killed solve on the remaining states (each can reach an anchor), and obtain the omitted Poisson equations by multiplying by the positive stationary row of the corresponding closed class. All matrices and right-hand sides in these solves are rational. This reuses the established packet construction, and allows one padded comparison theorem rather than a separate ordinary-window theorem for the irreducible branch.

Only now apply the actual risk promises to the two fixed real laws \(p(q^0)\) and \(p(q^1)\). Their pointwise limiting upper errors give a common finite cutoff \(L\) after which the actual null-minus-alternative acceptance gap is at least \(\gamma\). This uses slack \((1-2\delta)/4\) on each law and the definition of its individual limsup; it asserts no cutoff uniform over a continuum of laws. Choose a rational \(0<z<1\) with
\[
 z(L+1)\le\gamma/16,\qquad
 z[\operatorname{osc}h_0+\operatorname{osc}h_1]\le\gamma/8.
\]
Let \(c=1-z\). Form the rational reset comparators
\[
 Q_j=c\,\widehat P(q^j)+z\mathbf1\xi,\qquad
 \sigma_j(I-c\,\widehat P(q^j))=z\xi .
\]
The unique nonnegative rational row \(\sigma_j\) is formed by the transposed positive killed solver (all leaks are \(z\)); its mass is one by summing the equation. It is positive on the reachable carrier by propagation along positive edges from the initial support. The reset graph is irreducible because any state can reset to the initial support and reach every other reachable state. In particular \(\sigma_j Q_j=\sigma_j\). Pairing its equation with the two columns in (4) gives
\[
 \sigma_j a_j=\Pi_j,\qquad
 |\sigma_j g-\Pi_j|\le z\operatorname{osc}h_j .
\]
The latter inequality follows since both \(\xi\) and \(\sigma_j\widehat P(q^j)\) are probability rows. It follows that \(\sigma_0g-\sigma_1g\le\gamma/4\).

For each fixed rational reset comparator choose a positive rational lower bound \(f_j\) on its positive off-diagonal stationary edge flows. Every proper nonempty cut has one positive crossing edge by irreducibility, so its balanced reference flow is at least \(f_j\). Put
\[
 \ell=(1-e)/(1+e),\quad u=(1+e)/(1-e).
\]
Since \(2(u-\ell)/\ell=8e/(1-e)^2\le\tau/2\) under \(e\le\tau/64,\ \tau\le1/s\), choose a common finite integer \(H\ge\max(1,L)\) with \(c^{H+1}<\ell\tau\min(f_0,f_1)/4\). Existence follows, for example, from \(c^{H+1}\le1/(1+(H+1)z)\). These choices use only the rational reference certificates and the two actual risk cutoffs.

At this point choose the **second** rational stochastic kernels \(\widetilde P_j\) approximating the two actual kernels \(P(q^j)\) with relative error at most \(\min(e,\omega/2)\), where \(0<\omega\le\min(1,\gamma/[64(1+H)])\) is rational. The second approximation can be arbitrarily fine without changing the first proxies, witness, cutoff, discount, comparator or horizon. For each of its entries the two inequalities (1) hold relative to its actual kernel: \(1+\omega/2\le1+\omega\) and \(1/(1-\omega/2)\le1+\omega\) for \(\omega\le1\). By Section 1 the difference of each actual padded reader and its second rational padded reader is at most \(2H\omega\le\gamma/32\). Also \(R_j=c\widetilde P_j+z\mathbf1\xi\) satisfies \(\ell Q_j\le R_j\le uQ_j\), because the first and second proxies approximate the same actual kernel with relative error at most \(e\), and the reset term is identical and nonnegative.

The rational padded law \(b_H^j=b_H(\widetilde P_j,z)\) has exact residual
\[
 b_H^j R_j-b_H^j=c^{H+1}(\widetilde\mu_{H+1}^j-\widetilde\mu_H^j).
\tag{5}
\]
Its cut defect is therefore bounded above by \(\rho=c^{H+1}\). The rational additive cut theorem applies with \((s-1)\tau\le1\) and \(\ell\tau>2(u-\ell)+\rho/f_j\). It gives \(|b_H^jg-\sigma_jg|\le(s-1)\tau\le\gamma/16\). This theorem's proof uses the sets \(\{i:b_H^j(i)\le(1+m\tau)\sigma_j(i)\}\), their nonempty initial set by mass balance, and their strict growth until they cover all states, by comparison of incoming and outgoing cut flows. Thus no real tree formula, real stationary solve or sorted permutation is needed. The entire middle of the proof is over \(\mathbb Q\).

On the other hand, the two actual padded readers must differ by at least \(\gamma-(1+\gamma)zL\ge7\gamma/8\): the total early mass of (3) is at most \(zL\), and the final padded time is at least \(L\). The rational comparison and finite product transfers above bound the same gap from above by
\[
 \gamma/4+2(\gamma/16)+2(\gamma/32)
 =7\gamma/16,
\]
a contradiction. This proves the claimed \(S\ge k+2\) under the original real promises. A reader with finitely many real values in \([0,1]\) can be rationalized separately with uniform error \(\le\gamma/64\) and its class-equality pattern preserved, charging two additional reader errors; the strict gap survives. The original deterministic binary reader needs no such approximation.

The important order of choices is first proxy, fixed sparse rational witness, actual risk cutoff, rational reset comparator, finite horizon, second proxy. The risk is never applied to either rationalized program as if it were the original. The proof does not assert that a rational null law exists at the target real entropy level.

## 3. Exact entropy linkage and scope

For intermediate Shannon testing (CSP-0028), \(n\ge2,\ N=n-1,\ 0<\alpha<1\), take the unique real \(w\in(0,N/(N+1))\) satisfying \(h_2(w)+w\log_2N=\alpha\log_2n\). This follows from the real continuous scalar function with derivative \(\log_2[N(1-w)/w]>0\) and its endpoint values. The actual null is \((1-w,wu_N)\), with \(u_N\) uniform. If \(s-1=m<N2^{-\varepsilon/w}\), choose one positive dyadic \(\lambda\) sufficiently small that
\[
 w[(1-\lambda)\log_2(N/m)-h_2(\lambda)]>\varepsilon .
\]
Use the actual positive vertex laws \((1-w,w[(1-\lambda)e_i+\lambda u_N])\) and rational reference coefficients \(u_N\). Every \(m\)-supported precursor gives entropy strictly below the alternative threshold by the finite binary mixture entropy bound; the reference stays exact. Section 2 gives the contradiction and hence \(S\ge1+\lceil N2^{-\varepsilon/w}\rceil\) on the nonempty contract. The class-sensitive weaker bounds already proved by the explicit class-feature construction are unchanged. For fixed positive \(\alpha,\varepsilon\), \(w\to\alpha\) from \(0\le h_2(w)\le1\), so the lower order is linear.

For CSP-0008 the same affine separation at the uniform law with positive smoothed point vertices and a fixed threshold reader yields \(S\ge1+\lceil n2^{-2\eta}\rceil\) when \(\log_2n>2\eta\); see the exact smoothing argument in the preceding manuscript. Conversely an estimator with error tolerance strictly below half the intermediate gap supplies the tester with the same states, by thresholding at the midpoint. The new [serial mean-work clock and killed quadrature block construction](csp0008_mean_work_exponential_clock_20261211.md) supplies a written upper bound at every fixed positive tolerance and \(0<\delta<1/2\), with the original ordinary-time risk. Thus the principal \(\Theta(n)\) order is again an end-to-end written composition, without a new independent resolution claim. The earlier Rényi, min-entropy, TV and reverse-KL transfers use the same affine-family certificate under their original nonempty-promise and support hypotheses. Support entropy (order zero) is excluded.

## 4. Formal and cost boundary

The mathematical proof needs no real-library instance for the **middle cut comparison**, nor a real Poisson solve. The exact real root, strict entropy smoothing, normalized rational approximation, eventual risk cutoff, and the finite positive-product real shell are still necessary. In particular a generic ordered-field theorem or a concrete rational cut theorem cannot by itself prove a claim about arbitrary real symbol kernels.

The accompanying source-only candidates are:
* `CSP0028RatThresholdPrefix.lean`, a rational specialization of the preceding concrete-real padded threshold module. It imports the exact Lean core `Init.GrindInstances.Ring.Rat` and uses the existing finite residual and Boolean cover-growth sources. The final candidate `rat_formed_padded_reader_bound` constructs the rational reset reference, rather than assuming it: the transposed killed-system solver supplies the row, its equation supplies mass one, positivity propagates from positive initial mass along paths, finite minima give the edge-flow floor, and the reset produces positive paths between all reachable states. The trimmed graph certificate and scalar horizon margin remain explicit inputs. The Rat order interface and lemma names were inspected at pinned Lean source commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, not executed.
* `CSP0028FiniteProductTransfer.lean`, a generic ordered-field proof candidate for finite trajectory domination, the scalar growth estimate, and both signs of a bounded reader difference. It reuses the exact prior ordinary row recursion.
* `CSP0028FiniteMeanWorkClock.lean`, a generic local work-to-multiplicative-weight inequality and actual finite active-mass iteration for the upper theorem.
* `CSP0028RatFiniteComposition.lean`, the concrete rational specialization of the finite-product and local-weight statements.

The rational reference packet and sparse witness formation are written and reuse the exact earlier generic kernel declarations under their hypotheses; concrete kernel composition of the full rational witness, minimum-flow certificate and risk proof is not asserted. All new declarations are **NOT_RUN**. A guarded standalone check of the Boolean cover module was prepared, but the running WSL distribution ceased before the atomic reservation claim, so the preflight exited 75 without executing Lean. No resource cap was increased, no alternate environment started, and no existing failure or receipt changed. The 29 preceding named declarations retain only their earlier verified scopes.

For explicitly encoded rational vertex matrices, the prior rational bisection/linear solve and flow-floor costs remain charged. Computing the first approximation of arbitrary unencoded real coefficients is not assumed to be an efficient algorithm. The second approximation's denominator can depend on \(H\); a sufficient relative tolerance is \(O(\gamma/H)\), in addition to the chosen support floor. Its precision is a proof cost, not persistent memory or sample complexity. The auxiliary horizon can be huge because it depends on actual risk cutoffs and rational edge flows; no uniform runtime for an arbitrary tester is inferred. The real reader comparison is now a finite positive product, not a norm or infinite stochastic process. No new proof-kernel, PDF, independent review or priority receipt is claimed.

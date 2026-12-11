# Finite cut certificates for the real entropy-testing lower bound

**Working proof, 11 December 2026.** This is a new supplement to the relative-tree proof in [PR 56, exact revision 95540e2](https://github.com/ymkaddur/computer-science-problems/blob/95540e221cb4632cd50caab6666bdafdc56db109/research_programs/constructive_resource_elimination/csp0028_relative_tree_transfer_20261211.md). It retains the original arbitrary-real, ordinary-time model. No new kernel execution, independent review, priority certification or canonical status change is claimed.

## 1. Main contribution

Let \(P\) be a real stochastic matrix and \(\widehat P\) a rational stochastic matrix, with entrywise relative error
\[
 (1-e)P_{ij}\le\widehat P_{ij}\le(1+e)P_{ij},\qquad 0<e<1.
\]
Let \(\xi\) be a fixed rational initial probability row (in particular the original deterministic initial state). Restrict to the \(s\) states reachable from its support. Put \(c=1-z\), with rational \(0<z<1\). The reset matrices
\[
 R=cP+z\mathbf 1\xi,\qquad \widehat R=c\widehat P+z\mathbf 1\xi
\]
are used only for analysis. Let \(\sigma\) be the stationary probability row of the rational reset matrix, formed by the previous finite positive-elimination theorem. Define the actual, normalized, finite real row
\[
 b_H=z\sum_{t=0}^{H-1} c^t \xi P^t+c^H\xi P^H .
\]
For \(s\ge2\) put \(A=(1+e)/(1-e)\) and
\[
 F_*=\min_{i\ne j:\widehat R_{ij}>0}\sigma_i\widehat R_{ij}>0,
 \qquad
 E_H=\frac{(1+e)c^{H+1}}{F_*}\sum_{j=0}^{s-2}A^j .
\]
For every \(H\ge0\), and every reader \(g\) with entries in \([0,1]\), we prove
\[
 \boxed{\quad |b_Hg-\sigma g|\le \frac{A^{s-1}-1+E_H}{4}.\quad} \tag{1}
\]
For \(s=1\) the difference is identically zero. When \((s-1)e\le1/8\), the first numerator term is at most \(3(s-1)e\). The finite horizon can be chosen after the rational certificate, without changing the relative perturbation tolerance. No real stationary distribution, real tree evaluation, real matrix inverse, infinite sum, or Markov limit is needed in this theorem or its class-sensitive entropy application.

Relative conditioning of invariant distributions itself has longstanding antecedents, including O'Cinneide's entrywise perturbation analysis (1993) and Thiede--Van Koten--Weare (2015). The claim here is the explicit finite approximate-invariance cut certificate and its integration with the original real entropy promise; priority of the cut argument or constants is not asserted.

## 2. Direct real tree identity: audit and independent finite proof

Let \(V\) be a finite nonempty set and \(M=(M_{ij})\) a real nonnegative stochastic matrix. For root \(u\) let \(\mathcal T_u\) be the finite set of functions on \(V\setminus\{u\}\) to \(V\) whose forward trajectories reach \(u\). Equivalently these give directed spanning trees toward \(u\). Include all such functions, even if some edge weight is zero. Define
\[
 \tau_u=\sum_{f\in\mathcal T_u}\prod_{i\ne u}M_{i,f(i)}.
\]
For fixed \(v\), consider the finite set \(\mathcal U_v\) of functions \(F:V\to V\) with exactly one directed cycle, containing \(v\) and of length at least two. Every remaining vertex eventually reaches the cycle. This set has two bijective parametrizations:
* choose \(u\ne v\) and \(f\in\mathcal T_u\), and add the edge \(u\to v\). The unique cycle is the new edge and the tree path from \(v\) to \(u\). Conversely, in \(F\) remove the edge from the unique predecessor \(u\) of \(v\) **on the cycle**; all trajectories now reach \(u\);
* choose \(w\ne v\) and \(f\in\mathcal T_v\), and add \(v\to w\). Conversely remove the outgoing edge of \(v\) in \(F\); all trajectories reach \(v\), and \(w=F(v)\).

In both parametrizations the product over all edges of \(F\) is the corresponding tree weight times the marked edge weight. Each of the two finite sums therefore equals the same sum over \(\mathcal U_v\):
\[
 \sum_{u\ne v}\tau_u M_{uv}=\tau_v\sum_{w\ne v}M_{vw}.
\]
Adding \(\tau_v M_{vv}\) and using row normalization gives \(\sum_u\tau_u M_{uv}=\tau_v\). No division by an edge weight occurs; zero transitions and self-loops are handled without an exception in the identity. The identity before normalization is a polynomial identity over any commutative semiring with the stated row sums.

If the graph is strongly connected, choose at each nonroot vertex a positive outgoing edge decreasing shortest-path distance to the root. This is a tree of positive product. Thus every \(\tau_v>0\), the total weight is positive, and \(\tau/\sum_v\tau_v\) is an actual real stationary probability row. At \(s=1\) the empty tree has product one. For reset matrices on the reachable carrier, strong connectivity follows by resetting to an initial-support state from which a given target is reachable. These arguments justify the real instantiation of the *written* tree proof in PR 56; the more precise locator in Aldous--Fill is Chapter 9, Corollary 9.11, following Theorem 9.10. A formal proof of the bijections has not been kernel-checked.

One can recover the preceding relative-tree bound by comparing the \(s-1\) factors and normalizing. We instead remove this combinatorial obligation entirely from the primary proof below.

## 3. Approximate-invariance comparison by ordered cuts

Here is a general finite theorem. Let \(Q,\widetilde Q\) be stochastic matrices on \(s\ge2\) states, \(\widetilde Q\) irreducible, with a strictly positive stationary probability row \(\sigma\). Suppose
\[
 l\widetilde Q_{ij}\le Q_{ij}\le u\widetilde Q_{ij}\quad(i\ne j),\qquad 0<l\le u.
\]
Let \(b\) be any probability row, not necessarily positive, and assume for all subsets \(C\)
\[
 \left|\sum_{i\in C}(bQ-b)_i\right|\le \rho .
\]
Set \(r_i=b_i/\sigma_i\), and order the states so \(r_1\le\cdots\le r_s\). Ties can be ordered arbitrarily. For each \(k=1,\ldots,s-1\), put \(C=\{1,\ldots,k\}\). For a row \(a\) and a matrix \(M\), define \(\Phi_{a,M}(C,D)=\sum_{i\in C,j\in D}a_i M_{ij}\). Direct finite summation using row stochasticity gives
\[
 (bQ-b)(C)=\Phi_{b,Q}(C^c,C)-\Phi_{b,Q}(C,C^c).
\]
In particular stationarity of \(\sigma\) gives equal reference flows
\[
 F_C=\Phi_{\sigma,\widetilde Q}(C,C^c)=\Phi_{\sigma,\widetilde Q}(C^c,C)>0.
\]
The strict inequality follows from irreducibility: a path from any vertex in \(C\) to one outside crosses a positive edge. Thus \(F_C\ge F_*\), the minimum positive off-diagonal stationary edge flow (a minimum of at most \(s(s-1)\) numbers).

Using the sorted ratios term by term, the actual outgoing flow is at most \(u r_k F_C\), and incoming flow at least \(l r_{k+1} F_C\). The cut identity and the upper defect bound give
\[
 l r_{k+1}F_C-u r_kF_C\le\rho,\qquad
 r_{k+1}\le (u/l)r_k+\rho/(lF_*).
\]
Inductively with \(A=u/l\) and \(m=s-1\),
\[
 r_s\le A^m r_1 +\frac{\rho}{lF_*}\sum_{j=0}^{m-1}A^j .
\tag{2}
\]
Only a finite order of real scalars, finite sums, and positive division were used. There is no assumption of positive coordinates of \(b\). Because \(\sum_i\sigma_i r_i=1\), we have \(r_1\le1\le r_s\). If the two endpoints coincide, all ratios are one. Otherwise, writing \(a=r_1,b'=r_s\), for each \(x\in[a,b']\),
\[
 (x-1)_+\le \frac{(b'-1)(x-a)}{b'-a}.
\]
Indeed for \(x\le1\) the right side is nonnegative, and for \(x\ge1\) subtracting the left side gives \((1-a)(b'-x)/(b'-a)\ge0\). Summing at the ratios with weights \(\sigma_i\) proves
\[
 \operatorname{TV}(b,\sigma)=\sum_i\sigma_i(r_i-1)_+
 \le\frac{(b'-1)(1-a)}{b'-a}\le\frac{b'-a}{4}.
\]
The last step follows from \(((b'-1)-(1-a))^2\ge0\). Hence for every \(0\le g\le1\),
\[
 |bg-\sigma g|\le\frac{A^m-1+\rho(lF_*)^{-1}\sum_{j=0}^{m-1}A^j}{4}.
\tag{3}
\]
This holds even if the right-hand side exceeds one. When \(\rho=0\) the cut proof independently recovers relative stationary comparison, without tree enumeration or solving a system for \(b\). When \(Q=\widetilde Q\), \(\rho=0\), it also proves uniqueness.

The requirement of a quantitative positive cut flow for a *nonstationary* row cannot simply be removed: for the two-state chain with both off-diagonal rates \(a>0\), take \(b=(1,0)\), \(\sigma=(1/2,1/2)\), \(Q=\widetilde Q\). The cut defect is \(a\to0\) as \(a\downarrow0\), but the total-variation error is \(1/2\). This is not a failure of the relative stationary bound. It explains why our proof controls the residual after fixing the rational comparator, rather than asserts uniform closeness from an unscaled residual.

## 4. Padded finite prefixes and rational comparator formation

Return to Section 1. The relative symbol comparison implies
\[
 (1+e)^{-1}\widehat R_{ij}\le R_{ij}\le(1-e)^{-1}\widehat R_{ij}.
\]
The identical reset term satisfies both inequalities, and zero entries cause no division. Let \(\mu_t=\xi P^t\). Each row is a probability row by finite multiplication. The coefficients in \(b_H\) sum to \(z\sum_{t=0}^{H-1}c^t+c^H=1\), including \(H=0\). Direct expansion gives the exact residual identity
\[
 b_H R-b_H=c^{H+1}(\mu_{H+1}-\mu_H).
\tag{4}
\]
For example, the coefficient of \(\mu_H\) on the left after cancellation is \(zc^H-c^H=-c^{H+1}\). Consequently the absolute defect on every cut is at most \(c^{H+1}\); no approximation or limit enters.

For the rational comparator, let \(\widehat Q=c\widehat P\) and use the transpose form of the existing positive finite solver with right-hand side \(z\xi\). All rows have leakage exactly \(z>0\); every state satisfies the length-zero escape condition. This yields a unique nonnegative rational row
\[
 \sigma(I-\widehat Q)=z\xi.
\]
Summing yields \(z\sigma\mathbf1=z\), so \(\sigma\mathbf1=1\). The equation \(\sigma=z\xi+c\sigma\widehat P\) implies positivity on the initial support and propagation along every positive edge, so all reachable coordinates are positive. Thus \(\sigma\widehat R=\sigma\); the reset graph is strongly connected. This formation uses no stationary tree formula, even for the proxy. The old checked ordered-field killed-chain solver is exactly the required algebraic input, with all leakage and mass conditions discharged here in writing.

Substituting \(l=1/(1+e)\), \(u=1/(1-e)\), \(\rho=c^{H+1}\) into (3) proves (1). When \(me\le1/8\), Bernoulli's inequality and \(\binom mj\le m^j\) give
\[
 A^m=\frac{(1+e)^m}{(1-e)^m}\le (1-me)^{-2}\le1+3me .
\]
For any prescribed \(b_0>0\), choose \(H\) large enough for \(E_H\le b_0\). An explicit finite selection follows from \((1-z)^j\le1/(1+jz)\) by the integer Bernoulli inequality, with all denominators positive. The required horizon depends on \(F_*\) and \(z\), but the perturbation tolerance \(e\) does not. This is a proof horizon, not a sample-complexity assertion for an arbitrary machine.

## 5. End-to-end class-sensitive lower theorem

The target is the intermediate entropy promise of Berg--Ordentlich--Shayevitz [BOS], Section VII. Let \(n\ge2\), \(N=n-1\), \(0<\alpha<1\), \(\varepsilon>0\), \(0\le\delta<1/2\). A homogeneous finite machine with deterministic initial state, real stochastic symbol rows \(K_i\), and fixed binary equality-reader \(g\) consumes one iid symbol per ordinary update. For all distributions \(p\) of entropy \(\alpha\log_2 n\), the pointwise limiting upper error is at most \(\delta\); for all distributions with entropy at most \(\alpha\log_2n-\varepsilon\) the same holds. Define
\[
 f(w)=h_2(w)+w\log_2N,\qquad
 f(w_n)=\alpha\log_2 n,\quad 0<w_n<N/(N+1),
 \quad B_n=N2^{-\varepsilon/w_n}.
\]
The continuous scalar function \(f\) has endpoint values \(0,\log_2n\) and derivative \(\log_2[N(1-w)/w]>0\) on the open interval; hence this root exists uniquely, including \(N=1\). In particular the actual null is the exact real law \(p^0=(1-w_n,w_n u_N)\), where \(u_N\) is the uniform tail. Only a separate auxiliary law will be rationalized.

Restrict to the states reachable from the initial state by the union of positive edges of the symbol matrices. This set is closed under all symbol matrices. All positive input laws have exactly this union support, because a sum of nonnegative terms with strictly positive symbol weights is positive exactly when some term is positive. Let \(T\) be its transient set, \(C_j\) its closed irreducible classes and
\[
 d=|T|+\sum_{j:g|_{C_j}\ {\rm nonconstant}}(|C_j|-1).
\]
The claims are \(d+1\ge B_n\), and \(d\ge B_n\) if \(T\ne\varnothing\). This recovers the earlier class-sensitive theorem by a new finite route.

**Formation before choosing a cutoff.** Suppose \(k=d+1<B_n\), or \(T\ne\varnothing\) and \(k=d<B_n\). These hypotheses imply \(1\le k<N\). Set \(\gamma=(1-2\delta)/2>0\) and choose positive rational \(e\le\gamma/(64\max(1,s-1))\). Approximate each symbol row by a normalized rational row with its exact zero pattern and relative entry error at most \(e/3\). A common denominator \(D\) suffices by rounding down all positive coordinates except a largest coordinate, then assigning the residual to that coordinate: every error is at most \(s/D\), so \(D\ge3s/(e\kappa)\), with \(\kappa\) the least positive symbol entry, is sufficient. Choose rational \(\widehat w\) approximating both \(w\) and \(1-w\) to relative error \(e/3\). For all tail laws \(q\), the real and proxy mixtures at \((1-w,wq)\), \((1-\widehat w,\widehat w q)\) satisfy the entrywise comparison with \(e\): \((1-e/3)^2\ge1-e\) and \((1+e/3)^2\le1+e\) for \(0<e<1\). This uniform comparison does not require the later positive smoothing floor. The original binary reader and deterministic initial state are already rational.

**Rational certificate and sparse witness.** Form the rational harmonic column \(a_0\) and grounded Poisson column \(h_0\) at the rational full-support reference. For each closed class its stationary row \(\sigma_j\) is formed by grounding one anchor and positive elimination (all other vertices have a path to the anchor). All except the anchor balance equations hold by the solve; the remaining one follows from conservation of total row mass. Normalize by its positive total. The class value is \(\sigma_j g\); harmonic extension to the transient set uses a killed solve with nonnegative right-hand side. On all nonanchors the Poisson equation is another killed solve. At each anchor the omitted residual vanishes after multiplication by the class stationary row: all other residuals vanish, the stationary term cancels, the reader is centered, and the anchor mass is positive. This is precisely the previously checked grounded-packet construction, with the finite escape order supplied by sorting vertices by distance to their respective anchors. Transients reach a closed class because the finite condensation graph has sink components. These observations discharge graph hypotheses in writing.

For tail symbols take \(d\) rational features: \((\widehat K_i a_0)_v\) for \(v\in T\), and the row coordinates \((\sigma_j\widehat K_i)_v\) on mixed-reader classes excluding one anchor in each. For the latter the omitted coordinate is forced by the unit row sum; constant-reader classes need no stationary feature. The uniform tail expectation of these features has a rational convex representation of support at most \(d+1\): whenever more coefficients are positive, the augmented feature columns with leading 1 have a nontrivial rational linear dependence. Orient the dependence to have a negative entry and move to the first zero coefficient, preserving all features and nonnegativity. This finite procedure terminates. If \(T\ne\varnothing\) and exactly \(d+1\) coefficients remain, either another null direction exists or the feature map on the zero-sum tangent space is onto \(\mathbb Q^d\). In the latter case choose a rational direction increasing one transient feature and preserving all others, and move to the first zero. Thus in both cases a rational precursor \(q_*\) has support at most \(k\).

Choose a strictly positive dyadic \(\lambda<1\) with
\[
 w[(1-\lambda)\log_2(N/k)-h_2(\lambda)]>\varepsilon .
\]
This exists by the strict inequality \(k<B_n\). Alternatively use \(h_2(2^{-j})\le(j+2)2^{-j}\), which follows from \(-(1-\lambda)\ln(1-\lambda)\le\lambda\) and \(\ln 2>1/2\), and select a finite integer \(j\). Set \(q_1=(1-\lambda)q_*+\lambda u_N\), \(q_0=u_N\). Entropy of a binary mixture is at most its selector entropy plus conditional entropy (expand the finite joint law); entropy on at most \(k\) points is at most \(\log_2 k\), by concavity of \(\log\). The chain rule for the first atom now gives \(H(p(q_1))<\alpha\log_2 n-\varepsilon\). Both actual laws have full support. The root was never rounded in these laws.

For both rational proxy mixtures \(\widehat P_j\) the support graph is unchanged. The preserved class equations give the same terminal reader values. The one-sided transient features ensure \(\widehat P_1a_0\ge a_0\) on \(T\) (equality in the exact-fibre case). Subtracting the transient harmonic equations, the difference satisfies a killed system with nonnegative right-hand side. Positivity of the finite inverse implies \(a_1\ge a_0\). Let \(h_1\) be its formed grounded Poisson column. Thus with \(\Pi_j=\xi a_j\),
\[
 \Pi_1\ge\Pi_0,\qquad
 \widehat P_j a_j=a_j,\qquad (I-\widehat P_j)h_j=g-a_j .
\]
The previous kernel-checked generic comparison and formation declarations cover the finite algebra under their explicit grounding and scalar hypotheses; the particular rational type, graph construction, sparse pivots and entropy linkage are not claimed kernel-checked by this manuscript.

**Two fixed actual laws and one finite contradiction.** The pointwise risk assumptions applied to these two actual laws give finite individual cutoffs with slack \((1-2\delta)/4\); take their maximum \(L\). Thus the actual real reader difference is at least \(\gamma\) for all ordinary times \(t\ge L\). Choose rational \(0<z<1\) so
\[
 z(L+1)\le\gamma/16,\qquad
 z[\operatorname{osc}h_0+\operatorname{osc}h_1]\le\gamma/8 .
\]
For each proxy form the rational reset comparator \(\sigma^z_j\) as in Section 4. From its exact equation and the rational harmonic/Poisson identities,
\[
 \sigma^z_j a_j=\Pi_j,\qquad
 |\sigma^z_j g-\Pi_j|
 =|z(\xi-\sigma^z_j\widehat P_j)h_j|
 \le z\,\operatorname{osc}h_j .
\tag{5}
\]
The last two rows are probability rows, so the difference of their expectations is at most the oscillation.

Choose a common integer \(H\ge L\) so the finite residual terms \(E_H\) of both proxies in (1) are at most \(\gamma/8\). Both \(F_*\) are positive rational constants fixed before this choice; if \(s=1\), (1) has zero error. Each padded actual prefix places at most \(1-c^L\le zL\le\gamma/16\) mass on times earlier than \(L\). Its final term is at time \(H\), already within the good reader-gap region. Hence the actual padded reader difference is at least
\[
 b_H^0g-b_H^1g\ge\gamma-(1+\gamma)(1-c^L)\ge7\gamma/8.
\]
But (1), (5) and \(\Pi_0-\Pi_1\le0\) give
\[
 b_H^0g-b_H^1g
 \le 2\frac{3(s-1)e+\gamma/8}{4}+\gamma/8
 \le 27\gamma/128<7\gamma/8 .
\]
Contradiction. The constants use only \(\gamma\le1\), and are deliberately slack. The actual rows are finite real rows throughout. No limiting real stationary distribution is introduced, and no correctness is presumed for the auxiliary rational program. This proves both asserted bounds in the stated real model.

In particular \(s\ge d+1\ge B_n\), since the class count is at least one. For fixed \(\alpha,\varepsilon\), \(0\le h_2(w_n)\le1\) in the root equation gives \(w_n\to\alpha\), so \(B_n=\Omega(n)\). The case \(N=1\) or an empty lower promise does not trigger a contradictory support hypothesis; \(B_n<1\) if \(\varepsilon\ge\alpha\log_2 n\).

## 6. Stronger universal integer bound without a moving-law joint limit

The previous sparse-reader optimization [SR] proves \(s\ge1+\lceil B_n\rceil\) when the lower promise is nonempty. We give an alternative finite-grid composition of its fixed-discount sparsity argument. It retains compactness of a finite-dimensional simplex, but removes its joint Markov/discount limit and uses no compactness of stochastic trajectories. This section is not needed for Section 5.

When the lower promise is nonempty, correctness forces \(g\) nonconstant on the reachable carrier and \(s\ge2\). Suppose \(k=s-1<B_n\). Select the same \(e\) as in Section 5 and a fixed dyadic \(\lambda>0\) giving strict entropy separation for **every** tail precursor of support at most \(k\). Use the same rational symbol rows and weight \(\widehat w\). Write \(q\) for a precursor, and now let \(P(q),\widehat P(q)\) denote the actual and proxy mixtures with tail \((1-\lambda)q+\lambda u_N\).

Choose an integer \(D\ge kN/(e\lambda)\) and let \(\mathcal G\) be the finite set of all tail probability vectors with coordinates integer multiples of \(1/D\) and support at most \(k\). For any real \(q_*\) of such support, round down all but one coordinate of its support and assign the residual to the last. The result \(q'\in\mathcal G\) has coordinate error at most \(k/D\). Thus each smoothed tail coordinate differs relatively by at most \(e\), because the original smoothed coordinates are at least \(\lambda/N\). Nonnegative symbol mixtures and the unchanged first atom give the same relative comparison for \(\widehat P(q')\) and \(\widehat P(q_*)\), and for their reset matrices with **any** \(z\). The bound depends on the smoothing floor for this grid; unlike the first proxy precision, it is not asserted independent of \(\lambda\).

All actual laws \(p(q)\), \(q\in\mathcal G\), are fixed strict alternatives. The actual uniform-tail null is also fixed. Pointwise risk therefore supplies one finite cutoff \(L\) for this *finite set*, by taking a maximum of its individual cutoffs; this is not a uniform cutoff over all distributions. Choose rational \(z>0\) with \(z(L+1)\le\gamma/16\). For each rational proxy use the rational reset stationary row and Section 4, with a sufficiently long common finite prefix for each null/alternative pair. Because \(E_H\le\gamma/8\) can be achieved, its comparison cost on each row is at most \((3\gamma/64+\gamma/8)/4=11\gamma/256\). If \(F_z(q)=\sigma_z(q)g\) is the reset proxy reader, the actual padded gap \(\ge7\gamma/8\) consequently implies
\[
 F_z(u_N)-F_z(q)\ge7\gamma/8-22\gamma/256>\gamma/2
 \qquad(q\in\mathcal G).
\tag{6}
\]

At this fixed \(z\) maximize \(F_z\) over the full real precursor simplex, choosing a maximizer of minimum support. The maximization step is the established [SR] fixed-discount argument; for completeness its finite algebra is as follows. All reset chains are irreducible on the same carrier. Section 2's finite tree formula shows that their stationary rows are continuous in \(q\) (finite polynomials with a positive normalizer), including boundary precursors. Alternatively finite elimination gives continuous rational functions with nonzero pivots. Existence of a maximum follows by compactness, and support sizes are integers. At a maximizer \(q_*\), let \(\sigma\) be its reset stationary row and \(v\) the solution of \((I-c\widehat P(q_*))v=zg\), formed by positive elimination, now over the reals. If \(v\) were constant, stochasticity and \(z>0\) would force \(g\) constant, contrary to correctness.

For a zero-sum tangent \(u\) supported on the positive coordinates of \(q_*\), write \(D_u=\widehat w(1-\lambda)\sum_i u_i\widehat K_i\). Both small signs of \(t\) are feasible. Subtract the two stationary equations and multiply by \(v\); the exact finite identity is
\[
 z[F_z(q_*+tu)-F_z(q_*)]=ct\,\sigma_z(q_*+tu)D_u v .
\]
Continuity and the two feasible signs imply \(\sigma D_uv=0\) (otherwise choose the improving sign); no derivative theorem is needed. Also \(\sigma D_u\mathbf1=0\). The space of possible rows \(\sigma D_u\) therefore has dimension at most \(s-2\), since \(\mathbf1,v\) are independent. If the support size exceeds \(s-1\), the zero-sum tangent space has larger dimension, so some nonzero \(u\) has \(\sigma D_u=0\). Move to the first zero weight along this direction. The same row \(\sigma\) is stationary for the new reset matrix and remains normalized; uniqueness follows either from Section 3 with identical matrices and zero residual, or directly from the positive killed solver. Its reader is unchanged, contradicting minimal support. Thus a maximizer exists with support at most \(k\).

Approximate this real sparse maximizer by \(q'\in\mathcal G\) as above. Apply Section 3 with zero residual to the exact stationary rows of the two reset matrices, with entrywise relative error \(e\). It gives \(|F_z(q_*)-F_z(q')|\le3(s-1)e/4\le3\gamma/256\). Since \(F_z(q_*)\ge F_z(u_N)\), this contradicts (6). The strengthened integer lower bound follows. For an empty lower promise the strengthening is not asserted. For \(s=1\) and two nonempty promises, the fixed reader cannot have both risks below \(1/2\).

The finite grid may have \(\sum_{j=1}^k\binom Nj\binom{D-1}{j-1}\) points (interpret binomial coefficients outside their range as zero). It is an existence argument, not a polynomial algorithm to find the witness; no finite-grid enumeration is required in the lower proof of Section 5. The crucial quantifier correction is to fix this grid and all its actual laws **before** choosing the common cutoff and discount. A maximizing law chosen separately for every discount without uniform control would not justify an eventual-risk contradiction.

## 7. Transfer to CSP-0008 and fixed-tolerance upper composition

For an estimator with error tolerance \(\eta>0\), use the fixed threshold \(\alpha\log_2 n-\varepsilon/2\), declaring equality for estimates at or above it. If \(\varepsilon>2\eta\), every estimate within \(\eta\) of either promised entropy is classified correctly. This is pointwise event containment at every ordinary time, with exactly the same states, and survives the original sup of pointwise limsups. Taking \(\alpha=1/2,\varepsilon=3\eta\) proves the real \(\Omega(n)\) estimator lower bound at every fixed \(\eta>0,0\le\delta<1/2\). Conversely the upper estimator at \(\eta=\varepsilon/3\) yields the threshold tester.

We have rechecked the written upper construction [P], Sections 5.1--5.6, rather than claim new ownership or a new kernel receipt. For the fixed-accuracy, fixed-confidence principal theorem, its simpler variance schedule suffices; the higher even-moment argument is not needed. Here is the full chain of constants and actual-carrier obligations used:
* \(d_0=\lceil\max(1,128/\eta)\rceil,\ \kappa=\lceil32/\delta\rceil,\ R=\lceil\log_2n\rceil\), for \(0<\delta<1/2\). At depth \(r=0,\ldots,R-1\) counted from the leaves, let \(d_r=d_0 2^{\lfloor r/16\rfloor},\, P_r=2^{R-r-1}\le n2^{-r},\,m_r=4d_r,\,N_r=\kappa d_r^2\).
* A selected parent \(U\) has mass \(a_U\), and conditional child probability \(q_U\) when \(a_U>0\). The finite binary entropy chain rule gives the layer contribution \(\sum_U a_U h_2(q_U)\); their sum equals \(H(p)\), including padded zero leaves. The conditional binomial plug-in using \(m_r\) accepted child symbols has bias at most \(1/(m_r\ln 2)\le1/(2d_r)\): write the bias as the finite expectation of binary relative entropy and use \(\ln x\le x-1\), followed by the binomial variance. Endpoint child laws are deterministic. The fixed rational coin can be chosen within \(1/(4d_r)\) of the plug-in entropy values. The previous finite polynomial table with \(L=8d_r\) and dyadic grid denominator at least \(8d_r\) gives that approximation explicitly; no state stores a real logarithm.
* During collection abort to bit zero with probability \(e_r=1/(8m_rP_rd_r)\), consuming one symbol on every update. The one-output harmonic probability at counters \((v,j)\) is
\[
 \left(\frac{(1-e_r)a_U}{e_r+(1-e_r)a_U}\right)^{m_r-v}
 {\mathbb E}\,c_r(j+J),
\]
where \(J\) is the finite binomial sum of the remaining accepted children and \(c_r\) the fixed coin table. This identity is checked by separating the abort, reject-self-loop, and the two accepted-symbol cases. For \(a_U=0\) selection has zero probability; the killed state value is zero. Since \(a_U(1-b_U)\le e_r\) for the factor \(b_U\), the parent-weighted abort bias is at most \(m_rP_re_r=1/(8d_r)\). Thus the total absolute bias is at most \((7/8)\sum_r1/d_r\le28/d_0\).
* At a trial boundary the harmonic output-event value is the convex combination of the two successor-boundary values with that layer's bit mean. Induction backwards over the finite remaining trial count, and the harmonic formula inside collection, identify the ideal output with independent Bernoulli bits followed by the deterministic rounding register. This is an identity of finite probability laws, not a claim that the actual bits are independent conditioned on completion by a fixed time. The centered sum of layer averages has variance at most \(\sum_r 1/(4N_r)\le16/(3\kappa d_0^2)\); Markov's inequality for its square bounds the probability of deviation exceeding \(1/d_0\) by \(\delta/6\).
* The register is \(A=N_r a_r+s_i\) after \(i<N_r\) trials, where \(a_r\in[0,r]\) is the rounded incoming total and \(s_i\le i\) the successes. The previous grid divisor \(d_{r-1}\) divides \(N_r\), so all register updates are integers. At the last bit, round \(d_r(A+c)/N_r\) down and rescale to the next grid; the maximum register value is \((r+1)N_r\), which is allocated. The final output grid and clipping contribute the same losses as [P]. The rounding, bias, deviation and clipping add to at most \(33/d_0+28/d_0+1/d_0+1/d_0<\eta\). The range of the fixed decoder is \([0,\log_2n]\).
* There are \(N_r[(r+1)N_r+1]\) selection states; collection adds \(P_rm_r(m_r+1)/2\) counter choices per selection state. With \(Rd_0+1\) absorbing outputs the exact allocated count is
\[
 S=Rd_0+1+\sum_{r<R}N_r[(r+1)N_r+1]\left(1+P_r m_r(m_r+1)/2\right).
\]
The summands are at most \(22n\kappa^2d_0^6(r+1)2^{-r+6\lfloor r/16\rfloor}\). Split \(r=16j+l\), use \(r+1\le16(j+1)\le16\cdot2^j\), and sum the two finite geometric bounds: the coefficient sum is less than \(32/(1-2^{-9})<64\). Also \(Rd_0+1\le nd_0\) for \(n\ge2\). Thus \(S\le n(1408\kappa^2 d_0^6+d_0)=O(n)\) at fixed tolerances.
* At every reachable trial boundary, assign the remaining work budget equal to the sum of \(1+1/e_r\) over remaining trials. Each collection state has the subsequent-boundary budget plus \(1/e_r\), and each output zero. The potential lies in \([0,M]\) with \(M=\sum_rN_r(1+1/e_r)<132n\kappa d_0^4\). It decreases in expectation by at least one at every active state. For active mass \(u_t\), absorption implies monotonicity and finite telescoping gives \(2M\,u_{t+2M}\le M u_t\). Thus \(u_t\le2^{-\lfloor t/(2M)\rfloor}\); this holds for the actual ordinary-time law and requires no independence of durations. The harmonic output-event argument bounds the actual error by the ideal error plus \(u_t\), since both probabilities lie between the current bad-output mass and that mass plus \(u_t\). Hence the original pointwise limiting risk is at most \(\delta/6\), uniformly in \(p\).

This written composition proves the fixed-parameter order \(\Theta(n)\) for both problems, using [P]'s attributed upper construction. Its earlier even-moment schedule and multiplicative clock also supply the sharper stated confidence dependence \(O(n(1+\log(1/\delta))^2)\) states and \(O(n(1+\log(1/\delta)))\) sufficient samples at fixed accuracy; that stronger result is not newly established by the variance argument here. Zero-error upper complexity is not asserted. The statement of the principal order and the full proof are now explicit, with no supplied certificate assumed to contain the conclusion; scientific certification, priority and complete machine-level formal verification remain separate gates.

## 8. Exact regressions and formal boundary

For \(P_{01}=1/4,\widehat P_{01}=9/32\), state 1 absorbing, \(\xi=(1,0),z=1/3\), the rational comparator is \(\sigma=(16/25,9/25)\), with both off-diagonal stationary edge flows \(3/25\). At \(H=1\), \(\mu_1=(3/4,1/4)\), \(\mu_2=(9/16,7/16)\), \(b_1=(5/6,1/6)\). Equation (4) gives \((-1/12,1/12)\). The cut \(C=\{1\}\) (state 1) has incoming \(5/36\), outgoing \(1/18\), difference \(1/12\). The lower ratio is \(25/54\) and the higher \(125/96\); at \(e=1/8\), using the exact defect bound \(\rho=1/12\), (2) reads \(125/96\le(9/7)(25/54)+25/32\). Cross multiplication verifies the inequality. The actual reader discrepancy for \(g=(0,1)\) at this finite prefix is \(29/150\). No convergence was presumed; the earlier exact reset values \(1/3,9/25\) are distinct from this finite prefix. In a deterministic two-cycle \(P\), the ordinary reader can oscillate forever, but (4) and the cut proof are still valid for each \(H\). At \(H=0\) the padded row is \(\xi\) and the residual is \(c(\mu_1-\mu_0)\), so no empty-sum anomaly arises. At \(s=1\) both probability rows coincide. The example of tiny equal off-diagonal rates in Section 3 falsifies removal of the cut-flow factor from a nonzero residual bound.

The mathematical core is now finite algebra: (i) list-sum mass and cut partition identity, (ii) weighted cut comparison, (iii) finite sorting and affine recurrence (2), (iv) bounded-reader comparison, (v) exact real prefix identity (4). The rational comparator uses the existing finite solver with all positive leaks; its packet uses the earlier grounded formation and symbol-mixture comparison. The first route does not need a formal real tree bijection, analytic stationary distribution, joint limit, spectral theory, or measure-space probability. The strengthened route of Section 6 still needs scalar continuity and compactness. The entropy root, binary mixture inequality, actual rational approximation, graph-to-grounding certificates, sparse pivots, scalar risk cutoff and literal upper compiler must still be represented in the kernel. A proof of (4) alone, a generic field theorem, or a supplied finite packet is not the formal principal theorem.

The [source-only candidate supplement](supplements/csp0028_finite_cut_20261211/README.md) includes the actual prefix recurrence, cut defect, finite flow cancellation and unnormalized single-cut inequality in the existing Init-only algebra, and a separate concrete-real specialization. Both sources are **NOT_RUN**; the latter still requires the pinned Mathlib field instance and the rational comparator embedding. The former imports exact previously checked sources from PR 51, which has not been merged into the base of PR 56. This keeps the candidate outside the main formalization build and avoids falsely implying that those dependencies are present or have been rechecked.

Cost: the cut proof requires at most \(s-1\) sorted cuts. A rational reset row can be formed by \(O(s^3)\) exact arithmetic operations; its minimum positive edge flow by \(O(s^2)\). No enumeration of real trees, exponentially many cuts, or actual real inverse is needed. For a supplied finite real row the ratio sorting uses \(O(s\log s)\) comparisons and direct evaluation of these cuts at most \(O(s^3)\) operations (or incremental \(O(s^2)\) updates); computing a padded prefix directly would cost \(O(Hs^2)\) real arithmetic operations. None of these are claimed cheap for arbitrary unencoded real data, and the proof does not run this computation. Earlier sparse-fibre feature formation and rational bit-size qualifications are retained. The horizon and stationary edge flow can be very small/large in the relevant units; their appearance in the finite certificate is not a uniform sample bound. No local mathematical job or PDF build was executed, and no extra kernel-checked declaration is claimed. This is a scoped written proof, with a concrete shorter formal route.

## Sources and attribution

* [BOS] Berg, Ordentlich, Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, arXiv:2406.06312v3, Section VII, [original](https://arxiv.org/html/2406.06312v3).
* Aldous and Fill, *Reversible Markov Chains and Random Walks on Graphs*, [Chapter 9.2, Theorem 9.10 and Corollary 9.11](https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch9.S2.html). Tree stationarity is classical.
* C. A. O'Cinneide, *Entrywise perturbation theory and error analysis for Markov chains*, Numerische Mathematik 65 (1993), 109--120. This is antecedent literature for entrywise relative conditioning; no assertion of a new stationary perturbation theorem. E. Thiede, B. Van Koten, J. Weare, *Sharp Entrywise Perturbation Bounds for Markov Chains*, SIAM J. Matrix Anal. Appl. 36 (2015), 917--941, [arXiv:1410.1431](https://arxiv.org/abs/1410.1431).
* [P] *Rational proxy certificates and a bounded-bias ordinary clock*, exact predecessor revision 0cdb890ad72d4900fb2e1c3805e1f700966316af, [source](https://github.com/ymkaddur/computer-science-problems/blob/0cdb890ad72d4900fb2e1c3805e1f700966316af/research_programs/constructive_resource_elimination/csp0028_rational_proxy_and_killed_clock_20261211.md). The rational packet, class-sensitive pivot, entropy smoothing and upper construction are reused with attribution.
* [SR] *Sparse reader domination without a full affine packet*, exact revision 85529fd9239bc3c919508c14c341bf6a4a220c09, [source](https://github.com/ymkaddur/computer-science-problems/blob/85529fd9239bc3c919508c14c341bf6a4a220c09/research_programs/constructive_resource_elimination/csp0028_sparse_reader_optimization.md), Sections 2--4. The fixed-discount sparsity and stronger universal integer bound are prior work; Section 6 gives a different finite-grid transfer.

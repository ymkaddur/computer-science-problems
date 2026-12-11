# Finite parity blocks with bounded-bias killing and an ordinary-time exponential clock

**Working proof, 11 December 2026.** This construction combines the attributed reverse-hierarchical rational parity factory and literal block schedule of [C7 weighted transfer] with the finite even-moment and multiplicative clock methods of [D6 killed clock]. Its new contribution is their joint allocation and exact killed parity recursion: logarithmic confidence dependence in the sufficient ordinary horizon and squared logarithmic dependence in the allocated states, with a smaller accuracy exponent in the state bound than the earlier killed binomial plug-in construction. All input laws remain arbitrary real. It is not a new claim of the original linear-order lower bound, nor a uniform improvement of every existing upper bound.

## 1. Statement

For \(n\ge2,\ 0<\eta\le1,\ 0<\delta<1/2\), there exists a homogeneous randomized finite-state Shannon entropy estimator in the BOS model, with one iid symbol consumed at each ordinary update, fixed rational transition rows, deterministic start and fixed reader in \([0,\log_2 n]\), for which
\[
 S=O\!\left(n\eta^{-5}(1+\log(1/\delta))^2\right),
 \qquad
 t_*=O\!\left(n\eta^{-3}(1+\log(1/\eta))(1+\log(1/\delta))\right)
\tag{1}
\]
suffice for \(\Pr_p(|\widehat H_t-H(p)|>\eta)\le\delta\) for every real law \(p\) and every ordinary \(t\ge t_*\). The constants are absolute. No uncharged time index, external stop, stored input law or nonrational coin is used. At \(n=1\) a constant zero reader suffices. For larger tolerances one may use the machine for a smaller tolerance.

The upper bound is written mathematics. Together with the attributed lower bounds and the new rational-boundary transfer in the companion manuscript, it gives the written fixed-positive-tolerance order \(\Theta(n)\) for CSP-0008 and, by the fixed threshold reader, CSP-0028. The joint dependence on all parameters is not claimed optimal.

## 2. Finite parity approximation without an infinite series

Define
\[
 a_j=\frac1{(2j-1)2j},\quad A_d=\sum_{j=1}^d a_j,\qquad
 F_d(x)=\sum_{j=1}^d a_jx^{2j}.
\]
The following proof of the scalar approximation uses finite polynomials and elementary differentiation, rather than evaluating an infinite expansion of a stochastic expectation. Let \(F(x)=\tfrac12[(1+x)\ln(1+x)+(1-x)\ln(1-x)]\), using the continuous endpoint convention. Then
\[
 F(0)=F_d(0)=F'(0)=F_d'(0)=0,\qquad
 F''(x)-F_d''(x)=\frac{x^{2d}}{1-x^2}\ge0\quad(0\le x<1).
\]
The mean value theorem twice gives that \(F-F_d\) is nonnegative and nondecreasing. By endpoint continuity its maximum is \(\ln2-A_d\). For completeness the latter has a finite bound: put
\(L_d(x)=\sum_{j=1}^{2d}(-1)^{j+1}x^j/j\).
Then \(L_d(1)=A_d,\ L_d(0)=0\), and
\[
 0\le(\ln(1+x)-L_d(x))'=\frac{x^{2d}}{1+x}\le x^{2d}
 \quad(0\le x\le1).
\]
Comparing to the derivative of \(x^{2d+1}/(2d+1)\) gives \(0\le R_d=\ln2-A_d\le1/(2d+1)\). Thus \(0\le F-F_d\le R_d\). Since \(A_d\ge1/2\), \(\ln2\ge A_d\), and \(0\le C_d(x)=1-F_d(x)/A_d\le1\), one has
\[
 h_2(v)=1-F(|1-2v|)/\ln2,\quad
 |h_2(v)-C_d(|1-2v|)|\le R_d/\ln2<1/d .
\tag{2}
\]
Indeed \(h_2=(A_d/\ln2)C_d+(R_d-(F-F_d))/\ln2\). The formula includes both endpoints \(v=0,1\) and the midpoint.

The attributed parity factory chooses an even accepted length \(2j\) with probability \(a_j/A_d\), independently of accepted child bits of mean \(v\), and returns their parity. Its mean is \(B_d(v)=C_d(|1-2v|)/2\) by the finite product of the sign expectations \(1-2v\). The choice of length is implemented by the rational hazard \(a_j/\sum_{i=j}^d a_i\) at accepted even length \(2j\), with forced termination at \(2d\); the probability of reaching that hazard is the corresponding remaining weight divided by \(A_d\), by finite cancellation. The expected accepted length is
\[
 L_d^{\rm acc}=\sum_{j=1}^d 2j\,a_j/A_d
 =\sum_{j=1}^d(2j-1)^{-1}/A_d\le 3+\log_2 d
\tag{3}
\]
for integer \(d\) a power of two. Use \(A_d\ge1/2\) and the finite harmonic sum bound \(1+\tfrac12\sum_{i<d}1/i\le(3+\ln d)/2\) for \(d\ge2\); the case \(d=1\) is immediate. One may alternatively prove the last bound without integration by grouping indices in dyadic blocks: the odd terms after \(j=1\) are at most \(1/[2(j-1)]\), and the sum of \(1/i\) for \(i=1,\ldots,2^k-1\) is at most \(k\) by summing \(k\) dyadic blocks. This gives \(L_d^{\rm acc}\le2+\log_2 d\), which is already sufficient for (3).

## 3. Killing one primitive: exact real row identity and bias

A layer contains \(P\) parents, each a disjoint pair of children in the binary hierarchy. A fresh input symbol selects its parent \(U\) with mass \(a=p(U)\), and child-one conditional probability \(v\) when \(a>0\). The factory then accepts only observations in \(U\), updating the accepted count and parity. Modify every ordinary collection update: with fixed rational probability \(e\in(0,1)\) abort directly to the bit-zero finish destination, consuming that observation; otherwise use the original collection update. The two sources of randomization (abort and length hazard) can be combined into one fixed randomized row. Each state/input row has at most three destinations. No extra state is required.

For \(a>0\) put \(b=a(1-e)/(e+(1-e)a)\). The mean bit in the modified primitive is exactly
\[
 B_{d,e}(a,v)=\sum_{j=1}^d(a_j/A_d)b^{2j}\,\frac{1-(1-2v)^{2j}}2 .
\tag{4}
\]
This is a finite harmonic identity, not a premise that infinitely many waiting times have been sampled. To verify it, write the accepted-step backward recursion through the finite remaining count/hazards with terminal parity indicator. The ordinary row has abort value zero, rejection self-loop probability \((1-e)(1-a)\), and accepted total probability \((1-e)a\). Solving its harmonic scalar equation multiplies the accepted-step expectation by \(b\). Repeated finite substitution produces (4), because each completed length has exactly \(2j\) accepted steps. The same calculation works with arbitrary bounded continuation values at the two finish destinations, using the bit-zero continuation at an abort. A zero-mass parent is never selected; the killed value of an unreachable collection state is defined by the abort recursion, with no division by a zero mass. A reader harmonic at the root and all reachable slots therefore exists directly over the actual real law.

Since \(0\le b\le1\), and \(1-b^k\le k(1-b)\) for integer \(k\ge1\) by a finite geometric identity,
\[
 0\le B_d(v)-B_{d,e}(a,v)\le L_d^{\rm acc}(1-b)
 \le eL_d^{\rm acc}/a .
\]
The last step uses \(1-b=e/(e+(1-e)a)\) and \(e+(1-e)a\ge a\). After parent selection, the total layer bit loss is at most \(eP L_d^{\rm acc}\); the parent mass cancels the reciprocal rare-parent penalty. Choose
\[
 \ell_d=3+\log_2 d,\qquad e=1/(8P d\ell_d).
\tag{5}
\]
This is rational and less than one for \(P\ge1\). If the layer entropy contribution is \(z_U=\sum_{U:a>0}a h_2(v)\) and the killed layer bit mean is \(\theta=\sum_{U:a>0}a B_{d,e}(a,v)\), (2)--(5) give
\[
 |2\theta-z_U|\le 1/d+2/(8d)=5/(4d).
\tag{6}
\]
This direct finite calculation works for every real input law; it does not use a rational-density extension of the conditional probabilities or an independent-duration assumption.

## 4. Literal block allocation and finite moment bound

Set \(R=\lceil\log_2 n\rceil\) and pad the alphabet by zero-mass leaves to a complete binary tree. Count layers \(r=0,\ldots,R-1\) from deepest to root; \(P_r=2^{R-r-1}\le n2^{-r}\). The finite chain rule gives \(H(p)=\sum_r z_r\), where \(z_r=\sum_{U:a_U>0}a_Uh_2(v_U)\); expand the child entropy terms and cancel all internal terms, with \(0\log0=0\).

Choose \(k=\lceil\log_2(2/\delta)\rceil\), and let \(d,N\) be the least powers of two satisfying
\[
 d\ge512/\eta,\qquad N\ge16384 k/\eta^2.
\]
Let \(d_r=d2^{\lfloor r/16\rfloor}\), \(N_r=N2^{\lfloor r/16\rfloor}\), and use (5) with \(P=P_r,d=d_r\). At each layer execute exactly \(N_r\) trials of its killed parity factory. One slot records the layer, number \(i<N_r\) of completed trials, accumulator integer \(0\le j\le(r+1)N_r\), and a factory phase: root or one of \(4d_rP_r\) parent/count/parity slots. On returning bit \(c\in\{0,1\}\) increment \(j\) by \(c\), and move to the next root. At block completion rescale \(j\) by \(N_{r+1}/N_r\) (an integer) and reset \(i=0\). By induction before trial \(i\), \(j\le rN_r+i\); hence all reachable indices are allocated. At the final exit use output index \(o=\lfloor d j/N_{R-1}\rfloor\), \(0\le o\le Rd\). All absorbing outputs are individually absorbing for all input symbols. Set \(J_*=\operatorname{bitlength}(n^{d/2})-1=\lfloor d\log_2n/2\rfloor\); the fixed reader is \(2\min(o,J_*)/d\) there and zero on active states. The latter is in the BOS range. The full allocated count is exactly the same as the attributed un-killed block construction,
\[
 S=Rd+1+\sum_{r=0}^{R-1}N_r[(r+1)N_r+1](1+4d_rP_r).
\tag{7}
\]
Killing does not introduce a clock register or any additional carrier states. Unreachable invalid slots may be sent to a fixed output.

For any set of absorbing outputs, define a function equal to its indicator on outputs; extend backwards over the finite ordered trial boundaries by the root bit mean \(\theta_r\), and through the factory by the harmonic recursion of Section 3 with those two finish values. This function \(G\) takes values in \([0,1]\), is harmonic for the actual one-observation kernel \(Q_p\), and its initial value equals the corresponding event probability in a finite independent product of \(\operatorname{Bern}(\theta_r)\) bits, \(N_r\) in each layer, followed by the same integer rescaling and rounding. This is a finite backward-recursion identity; independence in the ideal product is not an assumption about the actual completion clock or a conditional law given completion by time \(t\). Hence for every ordinary time \(t\), the actual probability of any output-related event differs from the ideal event probability by at most the active mass \(u_t=\mu_t(A)\): both lie between the current bad-output mass and that mass plus \(u_t\), by harmonic conservation.

The ideal unrounded output is \(Y=2\sum_{r,i}E_{ri}/N_r\). By (6), and grouping the finite layer sums into blocks of 16,
\[
 |\mathbb E Y-H(p)|\le(5/4)\sum_r1/d_r\le40/d,\quad
 \sum_{r,i}(2/N_r)^2=4\sum_r1/N_r\le128/N .
\tag{8}
\]
For completeness, the following finite even-moment argument is the attributed D6 technique. Given independent centered bits with weights \(w_i\), take an independent copy of the bits. Conditional Jensen for the convex even power bounds the \(2k\)-th moment of their centered sum by the \(2k\)-th moment of the sum of the weighted bit differences. Those differences are independent and symmetric, of magnitude at most one. Terms with an odd index multiplicity vanish in the finite expansion. Any term with all multiplicities even is bounded by the product of its absolute weights; the index tuple can be paired at equal indices. Summing over the \((2k-1)!!\le(2k)^k\) pairings overcounts only nonnegative terms, giving the bound \((2k\sum_iw_i^2)^k\). Jensen here is a finite inequality; it follows from the polynomial tangent inequality for \(x^{2k}\), whose second derivative is nonnegative. Applying the pointwise indicator inequality and (8) gives
\[
 \Pr\{|Y-\mathbb E Y|>\eta/4\}
 \le (4096k/(N\eta^2))^k\le4^{-k}\le\delta/2.
\tag{9}
\]
All moment sums are finite; no asymptotic normal law or exponential-moment integration is used. The output rounding and clipping increase the absolute error relative to \(H(p)\in[0,\log_2n]\) by at most \(4/d\). Consequently on the good event the error is at most \(\eta/4+44/d<\eta\). This proves the ideal bad-output bound \(\delta/2\).

## 5. Multiplicative ordinary-time certificate

In layer \(r\) put \(B_r=1/e_r=8P_rd_r(3+\log_2 d_r)\), a positive integer. Put \(B=\max_rB_r\), \(M=\sum_rN_r(1+B_r)\) and \(\zeta=1+1/(2B)>1\). There is a direct finite weight construction using no stopped law, product of actual durations, or exponential-moment assumption.

Work backwards through the finite trial boundaries. For a trial in layer \(r\) let \(W_{\rm after}\) be the weight at the next boundary (use auxiliary value 1 for the last finish, and actual weight zero on absorbing outputs). Assign weight \(c_rW_{\rm after}\) on every collection slot of this trial and \(\zeta c_rW_{\rm after}\) on its selection boundary, where
\[
 c_r=\frac{\zeta e_r}{1-\zeta(1-e_r)}\ge1 .
\]
The denominator is positive since \(h=\zeta-1=1/(2B)\le e_r/2\), and \(c_r=\zeta[(1-e_r)c_r+e_r]\). Each selection consumes one step and moves to its collection weight. Each collection update finishes with probability at least \(e_r\), and otherwise stays within the same weight. Thus \(\zeta Q_p W\le W\) on every reachable slot, including final exits; \(W\ge1\) on every active slot and zero on outputs. Consequently \(u_t\le\mu_t W\le\zeta^{-t}W(s_0)\) by finite induction.

For \(x=h/e_r\le1/2\), \((1-x)^{-1}\le1+2x\) follows by multiplying positive denominators; the integer Bernoulli inequality gives \(1+2h/e_r\le\zeta^{2B_r}\). Hence \(c_r\le\zeta^{1+2B_r}\), and the factor per trial boundary is \(\zeta c_r\le\zeta^{2(1+B_r)}\). Multiplying over all trials gives \(W(s_0)\le\zeta^{2M}\). Also \(\zeta^{2B}\ge2\). Thus at every \(t\ge2M+2Bk\), \(u_t\le2^{-k}\le\delta/2\). Combining with (9) yields the asserted uniform ordinary-time risk at every such time. Neither the enormous auxiliary weight nor \(k\) is stored in the tested machine.

## 6. All costs and comparisons

In (7) bound \(1+4d_rP_r\le5d_rP_r\), \((r+1)N_r+1\le(r+2)N_r\). Each summand is bounded by \(5ndN^2(r+2)2^{-r+3\lfloor r/16\rfloor}\); grouping \(r=16j+i\), \(0\le i<16\), gives a finite sum bounded by an absolute multiple of \(ndN^2\). The output count is \(O(nd)\). The same grouping bounds \(B\le8nd(3+\log_2 d)\) and \(M=O(nNd(1+\log d))\), since \(N_r B_r\le8nNd\,2^{-r+2\lfloor r/16\rfloor}(3+\log_2d+\lfloor r/16\rfloor)\). Both sums are geometric with a linear factor. These estimates give (1) with \(t_*=2M+2Bk\). All rows are rational: the parity hazards are ratios of finite rational sums with denominator dividing \((2d_r)!\), the abort denominator is \(8P_rd_r(3+\log_2d_r)\), and all register operations use integers. A literal table has \(O(nS)\) input/state pairs with at most three destinations per row, with rational bit lengths charged. Formation is polynomial in the explicit \(n,d,N\) parameters as in C7's literal block construction; no sublinear table-formation claim.

Compared with the C7 un-killed variance block machine, this composition replaces the \(\delta^{-2}\) state coefficient by \((1+\log(1/\delta))^2\) and gives an explicit exponential completion certificate. It incurs additional accuracy cost in the sufficient horizon through \(d\); for fixed confidence and very small \(\eta\), the earlier mean-work comparison can be preferable. Compared with the D6 killed binomial plug-in clock (state envelope \(O(n\eta^{-6}(1+\log(1/\delta))^2)\), horizon \(O(n\eta^{-4}(1+\log(1/\delta)))\)), the present parity construction has one fewer accuracy power in states and a sufficient horizon \(O(n\eta^{-3}(1+\log(1/\eta))(1+\log(1/\delta)))\). These comparisons hold only for their displayed sufficient bounds, not for optimal machines or all existing constructions; the C6 frozen quadrature route has a different, more favorable joint state envelope for some parameters.

Exact adversarial checks: at \(d=1\), \(v=1/4\), the ideal parity mean is \(3/8\) and the accepted length exactly two. With \(a=1/4,e=1/8\) (a test hazard, not (5)), \(b=7/11\) and the killed mean is \(147/968=(3/8)(7/11)^2\); the loss is at most \(eL_d^{\rm acc}/a=1\) and the tighter bound \(L_d^{\rm acc}(1-b)=8/11\) also holds. At a deterministic child, the old parity and killed mean are both zero. At \(a=0\) selection cannot occur and the killed recursion has a finite work bound without conditional division. A common error is to apply a constant per-layer error across an unbounded number of layers; here the finite dyadic envelope bounds the total bias and moment weights. An un-killed mean-work bound alone would not give the exponential clock, and a claim of independent actual bits conditioned on ordinary completion would be invalid. The harmonic finite-product identification avoids that premise.

**Formal boundary.** This manuscript supplies the scalar derivative comparison, finite harmonic recursion for actual real kernels, literal allocation, finite even-moment proof and ordinary clock as written arguments. Prior checked finite-law and rational clock declarations retain only their exact scopes. The derivative/entropy identities, complete real finite-product and carrier compilation, and integrated risk theorem are not claimed kernel-checked. No new mathematical execution, PDF build, independent verdict or priority determination is claimed.

## References

* T. Berg, O. Ordentlich, O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Trans. Information Theory 71(5), 3334--3349, 2025, DOI 10.1109/TIT.2025.3547871, [arXiv:2406.06312v3](https://arxiv.org/html/2406.06312v3).
* *Absorption-weighted perturbations and a rational block proof for finite-state Shannon entropy estimation*, C7 weighted transfer, exact canonical revision 99a4a8a4139eef88ea3a9736ccef950139c842e1, [source](https://github.com/ymkaddur/computer-science-problems/blob/99a4a8a4139eef88ea3a9736ccef950139c842e1/papers/reverse_hierarchical_entropy/editions/20261211_weighted_transfer/main.tex). The rational parity factory, hierarchy and exact un-killed register allocation are attributed to this and its cited earlier C editions.
* *Geometrically frozen refresh registers for finite-state Shannon entropy estimation*, C6, same canonical revision, [source](https://github.com/ymkaddur/computer-science-problems/blob/99a4a8a4139eef88ea3a9736ccef950139c842e1/papers/reverse_hierarchical_entropy/editions/20261210_geometric_freeze/main.tex), for the distinct frozen-space tradeoffs.
* *Rational proxy certificates and a bounded-bias ordinary clock*, D6 exact revision 0cdb890ad72d4900fb2e1c3805e1f700966316af, [source](https://github.com/ymkaddur/computer-science-problems/blob/0cdb890ad72d4900fb2e1c3805e1f700966316af/research_programs/constructive_resource_elimination/csp0028_rational_proxy_and_killed_clock_20261211.md), Sections 5.4--5.6. Even moments, killing and the multiplicative clock are antecedents; this note gives the actual parity-block composition and its charged bounds.

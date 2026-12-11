# Overlapping-grid short-walk estimation with an ordinary exponential clock

**Working proof, 11 December 2026.** A composition of the attributed B7 counter-free threshold-walk idea, the C6 positive rational three-state disagreement quadrature, and D7's killed-factory and serial mean-work clock. The new mechanism uses shrinking overlapping dyadic intervals with merged grid centers, and majority amplification of *short* walks instead of a single long confidence-dependent walk. This removes one inverse-accuracy power from the preceding D7 block-machine state envelope while retaining its sufficient ordinary-time horizon. The complete risk and state allocation are given below; no external stopping clock, numerical experiment, new kernel verification, or priority claim is assumed.

## 1. Statement

For \(n\ge2,\ 0<\eta\le1,\ 0<\delta<1/2\), there is a homogeneous randomized Shannon estimator in the BOS model with fixed rational transition rows, deterministic initial state, and fixed rational decoder in \([0,\log_2 n]\), consuming one iid symbol per ordinary update, for which
\[
 \boxed{
 S=O(n\eta^{-3}L_\eta^2 L_\delta^2),\qquad
 t_*=O(n\eta^{-2}L_\eta L_\delta)
 }
\tag{1}
\]
suffice for \(\Pr_p(|\widehat H_t-H(p)|>\eta)\le\delta\) at every integer \(t\ge t_*\) and every actual real input law \(p\). Here \(L_\eta=1+\log_2(1/\eta)\) and \(L_\delta=1+\log_2(1/\delta)\), with absolute implied constants. The binary-alphabet degenerate input laws are included. For \(n=1\) use the constant zero output.

The preceding [D7 killed-quadrature block construction](https://github.com/ymkaddur/computer-science-problems/blob/d4778f1ecc313727f24329805015a751bdb7d13e/research_programs/constructive_resource_elimination/csp0008_mean_work_exponential_clock_20261211.md) has \(O(n\eta^{-4}L_\eta^2L_\delta^2)\) states and the same sufficient time order. The new bound replaces the exact trial-number times success-counter product of that construction with an overlapping-center grid and short comparison walks. This is a joint *sufficient-bound* improvement relative to that specific construction; it does not assert an optimal joint order. B7's earlier long threshold-walk estimator has a more favorable confidence coefficient in some regimes but a different expected-time bound. C6's frozen refresh constructions are also distinct tradeoffs.

## 2. A finite sign trial of a bounded Bernoulli mean

Let \(\theta\in[0,1]\) be the actual mean of a primitive bit, and let \(b\in[0,1]\) be a fixed threshold. A comparison step chooses with probability \(1/2\) a fresh primitive bit, otherwise a fixed \(\operatorname{Bern}(1-b)\) bit. Thus its up probability is \(p=(1+\theta-b)/2\), its down probability \(1-p\), and its drift is \(\Delta=\theta-b\). A choice or fixed coin consumes an ordinary input; all transitions are fixed once the threshold and primitive parameters are specified.

Use integer positions \(-H,\ldots,H\), starting from zero, and absorb at either endpoint. At the positive endpoint return sign plus and at the negative endpoint sign minus. If \(0<p<1\) and \(\Delta\ne0\), the two-boundary harmonic difference equation \(u_i=p u_{i+1}+(1-p)u_{i-1}\), \(u_{-H}=0,u_H=1\), has the usual geometric solution, verified by substitution. For \(\Delta=0\) the affine solution works. For \(p=0,1\) the path to its deterministic endpoint supplies the value directly. In all cases the finite stopped system has a unique bounded solution: from every active position there is a positive path to an endpoint, so a nonzero maximum absolute difference between two solutions would propagate to an endpoint, contradicting its zero boundary. This is a finite harmonic assertion, not an assumption of convergence of the actual ordinary-time chain.

For \(\Delta>0\), the probability of the wrong endpoint in this harmonic law at zero is
\[
 \frac1{1+((1+\Delta)/(1-\Delta))^H},
\tag{2}
\]
with value zero at \(\Delta=1\). The formula for \(\Delta<0\) follows by reflection. Fix a margin \(a/4\), \(0<a\le1\), and take the integer \(H=\lceil4/a\rceil\). For \(|\Delta|\ge a/4\) and \(|\Delta|<1\), the ratio \((1+|\Delta|)/(1-|\Delta|)\ge1+2|\Delta|\); the finite Bernoulli inequality gives its \(H\)-th power at least \(1+2|\Delta|H\ge3\). Thus the sign trial errs with probability at most \(1/4\). No logarithm or exponential estimate is needed for this constant-confidence step. At thresholds outside \([0,1]\), use the exact deterministic comparison in one ordinary update instead.

A uniform finite work column exists with no division by the drift. For \(\Delta\ge0\), put \(V(i)=4H^2-(i+H)^2\) at active walk positions and zero at endpoints. The unmodified quadratic at the endpoints is nonnegative. For an active \(i\), evaluating it at both adjacent positions before resetting endpoint values to zero gives
\[
 V(i)-[pV(i+1)+(1-p)V(i-1)]\ge1+2(i+H)\Delta\ge1.
\tag{3}
\]
For \(\Delta<0\), reflect \(i\) in the formula. Thus \(0\le V\le4H^2\) for the actual walk law, including zero and arbitrarily small drift. This analytic potential is not a stored counter or a value that the machine computes from the unknown \(\theta\).

## 3. Majority with a fixed number of short walks

Run \(M=8b_0\) sign trials at the same threshold from position zero, where \(b_0\ge1\) is an integer. Retain the number of plus outcomes and the number of completed walks; take the majority, with any fixed tie decision. For \(|\theta-b|\ge a/4\), each ideal wrong-sign bit has mean at most \(1/4\). Their finite product law is obtained by successive backward harmonic evaluation through the sign trials; their ordinary durations need not be independent of their signs. For wrong-sign indicators \(X_i\),
\[
 \Pr\{\text{wrong majority}\}
 \le 3^{-M/2}\mathbb E 3^{\sum_iX_i}
 \le (3/4)^{M/2}
 \le 2^{-b_0},
\tag{4}
\]
since \(\mathbb E3^{X_i}\le3/2\) and \((3/4)^4<1/2\). All products are finite. The index and plus-count register use at most \((M+1)^2\) slots. The walk-position register requires only \(2H-1=O(1/a)\) slots, independent of \(b_0\). This differs from a single walk of confidence-dependent length \(O(b_0/a)\), whose worst work is quadratic in that length at zero drift.

## 4. Overlapping interval search with a merged grid

Start with center \(c=1/2\) and radius \(a_0=1/2\). At depth \(h\) use radius \(a_h=2^{-(h+1)}\) and a center in \(\{j a_h:0\le j\le 1/a_h\}\). Suppose the true mean \(\theta\) belongs to the current interval \([c-a_h,c+a_h]\). Run the two majority comparisons at thresholds \(c-a_h/4\) and \(c+a_h/4\), both with margin \(a_h/4\). The two tests can be executed in fixed order even when the first is decisive. If the first says minus, choose next center \(c-a_h/2\). Otherwise if the second says plus, choose \(c+a_h/2\); otherwise choose \(c\). The next radius is \(a_h/2\). At \(c=0\) the negative threshold is answered plus deterministically; at \(c=1\) the threshold above one is answered minus deterministically. Hence no center outside the unit interval can be reached.

Call a comparison good if it is correct whenever its threshold distance is strictly greater than its margin. On the event both comparisons at this depth are good, the selected next interval contains \(\theta\). Indeed, a selected left interval can only have \(\theta\le c\), and the previous invariant gives \(\theta\ge c-a_h\); similarly a selected right interval contains \(\theta\). In the middle branch, the two nonextreme decisions force \(c-a_h/2\le\theta\le c+a_h/2\). Equality at a margin is harmless. Consequently after \(l\) successful depths the error of the final center is at most \(1/(2\cdot2^l)\).

The intervals overlap; an incorrect sign near a threshold does not permanently exclude the target. Centers are merged according to their exact dyadic value, **not** by keeping a distinct tree node for every sign history. At depth \(h\) there are at most \(1/a_h+1=O(2^h)\) centers. This is essential: a literal ternary history tree would incur \(3^h\) nodes. The center and sign-walk position together have \(O(4^h)\) slots; no history beyond the current center and the one prior comparison sign within its two-test depth is stored.

## 5. Entropy acquisition, precision and confidence

Let \(R=\lceil\log_2n\rceil\); pad to \(2^R\) leaves of a binary tree, with zero masses at added leaves. At layer \(r=0,\ldots,R-1\) from the deepest level let \(P_r=2^{R-r-1}\le n2^{-r}\) be the parent count, and let \(z_r=\sum_{U:p(U)>0} p(U)h_2(p(U_1)/p(U))\). The finite chain rule gives \(H(p)=\sum_r z_r\) by cancelling all internal mass-log terms.

Choose \(d_0\) as the least power of two at least \(512/\eta\) and \(k=\lceil\log_2(8/\delta)\rceil\). Put
\[
 d_r=d_0 2^{\lfloor r/16\rfloor},\quad
 l_r=\log_2 d_r,\quad K_r=4+\log_2d_r,\quad
 b_{rh}=k+r+l_r-h\quad(0\le h<l_r).
\tag{5}
\]
Use the attributed C6 positive rational quadrature: on \(K_r\) dyadic intervals choose a positive rational rule exact through degree \(3K_r\), yielding \(J_r\le K_r(3K_r+1)\) scales \(u_i<1\) and normalized positive weights. Its constructive formation and bit costs, uniform half-entropy approximation \(<1/(2d_r)\), and weighted accepted work \(\le16K_r\) were reconstructed in the earlier cycle. See the [original C6 quadrature source](https://github.com/ymkaddur/computer-science-problems/blob/99a4a8a4139eef88ea3a9736ccef950139c842e1/papers/reverse_hierarchical_entropy/editions/20261210_resolvent_quadrature/main.tex), exact blob `24caf29d1260cc622666125f22749bf9a0d43734`. This is a stated constructive ingredient of the present proof, not a new verification claim.

The primitive uses a balanced rational scale tree of depth at most \(D_r=\lceil\log_2J_r\rceil\), a parent-selection input, and three ordinary collection slots per scale-parent. If a parent has positive mass \(a\), rejected symbols are self-loops and the accepted-work column scales by \(1/a\). Kill each collection update independently with fixed probability \(e_r=1/(128P_rd_rK_r)\), returning zero. The exact killed-system comparison of the [D7 mean-work clock manuscript](csp0008_mean_work_exponential_clock_20261211.md), Section 2, shows a loss in layer bit mean at most \(e_rP_r16K_r=1/(8d_r)\). Thus its actual harmonic bit mean \(\theta_r\in[0,1]\) satisfies
\[
 |2\theta_r-z_r|\le 5/(4d_r).
\tag{6}
\]
Its mean ordinary work from the root is at most \(C_r^0=D_r+1+16P_rK_r\), and the local residual work is bounded by \(B_r^0=D_r+1+128P_rd_rK_r\), for every actual law and every reachable stage. These inequalities follow by the finite killed inverse and selection-weight cancellation, not by imposing a lower bound on unknown parent masses. The zero-mass parent is never selected; the killed equations nevertheless totalize all allocated collection rows with finite work. The scale tree and parent choice are not killed.

Apply Sections 2–4 to this primitive at each layer \(r\), with \(l_r\) depths and \(M_{rh}=8b_{rh}\) walks per threshold comparison. At each center and history the conditional probability of a wrong sign beyond its margin is at most \(2^{-b_{rh}}\) by (4). The finite ideal law of all sign outcomes is obtained from the actual harmonic equations by backward substitution through this fixed finite decision schedule, preserving dependence of chosen thresholds on earlier results. Therefore a finite union bound over the two comparisons at each depth gives total bad-interval probability at most
\[
 2\sum_{r<R}\sum_{h<l_r}2^{-b_{rh}}\le4\cdot2^{-k}\le\delta/2.
\tag{7}
\]
It is not a union bound over all possible centers: at a depth only the two actually selected comparisons are used, and the bound holds conditional on every preceding history.

## 6. Literal homogeneous state allocation and accuracy

Use a half-entropy accumulator on the grid \(1/d_r\) in layer \(r\). Before that layer its integer value \(j\) satisfies \(0\le j\le r d_r\), initially zero. After the last interval step add \(\lfloor d_r c_{\rm final}\rfloor\) to \(j\); on passing to the next layer rescale by \(d_{r+1}/d_r\), an integer. At the final exit use output index \(\lfloor d_0 j'/d_r\rfloor\in[0,Rd_0]\) and read \(2\min(o,J_*)/d_0\), with \(J_*=\lfloor d_0\log_2 n/2\rfloor\) computed as the bit length of \(n^{d_0/2}\) minus one. Active states read zero and outputs absorb for all inputs.

On the ideal good event (7), the mean-estimate error in half-entropy units is at most \(1/(2d_r)\). Equation (6) adds \(5/(8d_r)\), and layer rounding adds at most \(1/d_r\), hence the sum of errors is at most \((17/8)\sum_r1/d_r\le68/d_0\). Final rounding and clipping increase the absolute error relative to \(H(p)/2\in[0,\log_2n/2]\) by at most \(2/d_0\). Doubling gives error at most \(140/d_0<\eta\). The decoder is rational and within the original range.

Here is an explicit bound for all allocated states. At depth \(h\) in layer \(r\), store the outer accumulator, the current center (at most \(1/a_h+1\) values), which of the two comparisons is in progress and the first comparison result (at most four possibilities), the majority counters (at most \((M_{rh}+1)^2\) slots), and the local walk position (at most \(2H_h-1\) slots, \(H_h=4/a_h\)). For a step of the walk, store a primitive phase, or its fixed-coin/choice/return phase. This costs at most \(F_r+6\) slots with \(F_r=(2+3P_r)J_r-1\). The constant six is sufficient: one selection slot chooses primitive or fixed coin, one fixed-coin slot consumes and ignores its symbol, two sign-update slots consume and ignore their symbols, and up to two transition/administrative slots; one may merge the latter into finish transitions. Each primitive bit returns into the corresponding sign-update slot. A boundary-reaching update increments the majority counter and enters either the next walk root, the second comparison, the next depth, or the next layer/output. The updates are fixed arithmetic maps of the stored integer indices. No separate uncharged walk-length, trial time or history register is used. Deterministic out-of-range threshold responses may directly increment the appropriate majority counter in one ordinary update. Any unused combination of indices may be totalized by sending it to the zero output. This supplies a literal (possibly padded) state inventory bounded by
\[
 Rd_0+1+
 \sum_{r<R}(rd_r+1)
 \sum_{h<l_r}4(1/a_h+1)(M_{rh}+1)^2(2H_h-1)(F_r+6).
\tag{8}
\]
Each update consumes one symbol. Private rational coins are allowed by the BOS randomized-transition convention and can be combined into the corresponding fixed stochastic row; no auxiliary random-bit source that advances ordinary time for free is assumed.

Since \(F_r+6=O(P_rK_r^2)\), and
\[
 \sum_{h<l_r}4^h(k+r+l_r-h+1)^2
 \le C d_r^2(k+r+1)^2,
\]
by writing \(j=l_r-1-h\) and summing the geometric-polynomial envelope \(4^{-j}(j+2)^2\), the layer allocation is \(O((r+1)d_r^3 P_rK_r^2(k+r+1)^2)\). Grouping \(r=16j+i\), \(0\le i<16\), gives an absolute summable envelope using \(P_r\le n2^{-r}\), \(d_r^3=d_0^3 2^{3j}\), and \(K_r=K_0+j\). Since \(K_0,k\ge1\), the resulting polynomial in \(j+1\) times \(2^{-13j}\) sums to an absolute constant times the leading coefficients. Therefore (8) is \(O(nd_0^3K_0^2 k^2)\), as in (1). All phases at rare parents and all unused registers have been charged.

## 7. A uniform ordinary-time clock for the entire adaptive schedule

A comparison sign trial consists of a walk with primitive acquisition between walk-position updates. We now form its local finite work column; bounding the number of ideal trials is insufficient for the actual ordinary-time statement.

For layer \(r\) choose integer \(C_r=C_r^0+6\), bounding the mean ordinary work of one comparison step including all fixed selection, coin and update slots. Similarly \(B_r^{\rm step}=B_r^0+6\) bounds its local residual work. These are valid regardless of the current threshold, center or accumulator because the primitive is unchanged and the fixed-coin branch needs only boundedly many ordinary updates. At an active walk root of position \(i\), take \(U(i)=C_r V(i)\) with the actual sign-dependent quadratic (3). At any interior slot of a step started from \(i\), define its work value as its nonnegative finite remaining work to the next walk root or endpoint, plus the harmonic expectation of \(U\) at that next root (zero at a terminal sign). The finite killed collection system and finite tree/coin recursions form these two columns exactly; neither an actual independent duration law nor a real matrix-limit theorem is required. At interior slots the resulting work has unit drift. At a root the expected cost plus continuation is at most \(C_r+C_r\mathbb E V(i')\le C_r V(i)\) by (3), so its drift is at least one. All root values are bounded by \(4C_rH_h^2\). All interior residual values are at most \(B_r^{\rm step}+4C_rH_h^2\), since the continuation is a harmonic expectation of a bounded root column. The sign-hitting harmonic law from Section 2 has the same actual ordinary transition identity when extended through the step primitive, using its two conditional bit values. Thus its finite comparison probabilities and work bound concern the same machine.

Regard each sign trial as one stage in D7's serial mean-work clock. The number and order of these stages are fixed by (5), even though their thresholds depend on past comparisons. The clock proof only requires uniform local root and residual bounds across all possible incoming boundary states. Dummy out-of-range tests can be included as one-step sign stages with these same upper bounds. Take the integer bounds
\[
 A=\sum_{r<R}\sum_{h<l_r}2M_{rh}(4C_rH_h^2+2),\qquad
 B=\max_{r,h}\bigl(B_r^{\rm step}+4C_rH_h^2+2\bigr).
\tag{9}
\]
The two extra units safely cover any fixed administrative updates in entering or leaving a comparison; one may instead fold all such operations into the update transitions already counted. Since \(C_r=O(P_r K_r)\) and \(B_r^{\rm step}=O(P_rd_rK_r)\), the geometric-depth and geometric-layer sums give
\[
 A=O(nd_0^2K_0 k),\qquad B=O(nd_0^2K_0).
\tag{10}
\]
In particular the worst remaining work of a sign trial is of the scale \(H_h^2\), *not* that of a long walk with boundary \(b_{rh}H_h\). This is why the majority construction retains the confidence-linear sufficient time despite its squared-logarithmic majority register.

For completeness the serial clock sets \(h_*=1/(2B)\), \(\zeta=1+h_*\), multiplies the local positive weight \(1+2h_*V_{\rm work}\) by the product of future root factors, and sets weight zero on final outputs. The local drift inequality implies \(\zeta Q W\le W\) as established in the preceding manuscript; the next root weight is bounded by the appropriate future product regardless of the adaptive center. Finite iteration and integer Bernoulli bounds yield actual active mass at most \(2^{-k}\) when \(t\ge2A+2Bk\). The terminal event reader is formed backwards through the finite sequence of all sign trials using their harmonic exit laws (conditional on the fixed current registers). It is bounded in \([0,1]\), is harmonic in the actual ordinary machine, and agrees with the bad-event indicator on final outputs. Thus ordinary bad-event probability is at most the ideal probability (7) plus the active mass. This is at most \(\delta/2+2^{-k}\le\delta\). Equation (10) gives the sufficient horizon in (1). No random stopping time is part of the estimator contract.

## 8. Boundaries, formation and relationship to previous proofs

- The overlap is necessary for the adaptive margin schedule. In ordinary disjoint bisection, a mistaken sign near a coarse midpoint may discard the target, creating a persistent error much larger than the requested final accuracy. Here the exact interval inclusion at each good depth repairs that. Replacing the merged centers by the entire ternary history tree loses the stated state exponent.
- Small or zero drift is not assumed to be easy to classify. No sign requirement is imposed inside the indifference margin. Nevertheless the actual work is uniformly bounded there by (3), and majority amplification is finite. At the deterministic endpoints the harmonic and work formulas still apply without a division by zero.
- Counting only expected acquisition is insufficient to obtain a confidence-dependent uniform ordinary horizon in the presence of rare parents. The killed local work bound and the serial clock are both used. A product law of sign outcomes obtained by harmonic recursion does not assert independence of their ordinary durations.
- All precision parameters in (5), the walk lengths, thresholds, majority bounds, scale weights, kill coins and register updates are fixed rationals or integers determined before observing \(p\). Arbitrary real tolerances can use integer/power-of-two bounds via the inequalities defining \(d_0,k\); exact real formation complexity for unencoded tolerances is not claimed. For explicitly encoded rational tolerances, formation uses integer comparisons, the earlier polynomial-bit quadrature rule, and literal enumeration of (8) with \(O(nS)\) input/state rows and bounded successor lists. All arithmetic bit sizes and output representation costs are charged; there is no claim of a sublinear table materialization.
- Compared to the attributed B7 long-walk bisection in [Counter-free parity quadrature](https://github.com/ymkaddur/computer-science-problems/blob/1043b45997d6108762f080ddd629d0d12fd4dd72/research_programs/constructive_resource_elimination/counterfree_entropy_parity_quadrature.md), exact blob `ab81b44784d33b1efb1e2cdde109aca5e9e22c44`, the overlap changes the precision schedule and short-majority changes the confidence-time dependence. The preceding B7 proof gives a different state-confidence tradeoff and expected work; we do not claim priority for gambler's ruin, binary search, majority or concentration. The new ordinary exponential clock uses D7 cycle 0004 and the C6 acquisition mechanism, with all earlier attributions preserved. The frozen refresh alternatives of C6 retain their own space-time tradeoffs.
- Together with the [graph-free Krylov lower route](csp0028_krylov_observable_sparse_certificate_20261211.md) and the sharper previous sparse bounds, this gives a written \(\Theta(n)\) order at fixed positive tolerances in the original CSP-0008 and CSP-0028 model. For the intermediate-entropy tester threshold the fixed decoder at \(\alpha\log_2n-\varepsilon/2\) after choosing accuracy less than \(\varepsilon/2\); the event containment is pointwise at every ordinary time. No new canonical problem resolution or kernel certification is asserted.
- **Verification boundary.** Equations (2)–(4) are finite scalar/harmonic and moment identities; (3) and Section 7 give actual work columns rather than assume a stopped-work oracle. The previous positive quadrature formation, finite killed solver, harmonic serial interfaces and D7 mean-work clock are attributed antecedents. This manuscript has not been kernel-checked, independently reviewed, or exhaustively priority-checked. The shared reserve was initially occupied by C7, then no running WSL distribution was observed; no Lean execution or model was started. No new formal receipt or measured speedup is claimed.

**Primary model:** Berg, Ordentlich, Shayevitz, [Memory Complexity of Estimating Entropy and Mutual Information](https://arxiv.org/html/2406.06312v3). **Historical sources:** the pinned C6 positive moment quadrature, C6 geometric-freeze edition, B7 counter-free threshold-walk manuscript above, and D7's two killed block and serial clock papers at revisions `1efcb26b6c285ca4bc1365c7d08e1b9d4225bca8` and `d4778f1ecc313727f24329805015a751bdb7d13e`.

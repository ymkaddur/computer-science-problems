# Serial mean-work exponential certificates and killed quadrature blocks

**Working proof, 11 December 2026.** Extends the killed parity block construction at [revision 1efcb26](https://github.com/ymkaddur/computer-science-problems/blob/1efcb26b6c285ca4bc1365c7d08e1b9d4225bca8/research_programs/constructive_resource_elimination/csp0008_killed_parity_block_20261211.md). It distinguishes the finite work potential of a selected stage from its worst reachable value. This removes a factor of the accuracy denominator from the sufficient ordinary-time horizon, without extra persistent states. The same certificate applies to the earlier positive rational disagreement-quadrature primitive. The finite-work and exponential-moment ideas have classical antecedents; no exhaustive priority or independent review is claimed.

## 1. A general finite serial clock

Let an arbitrary finite homogeneous stochastic machine execute a fixed finite ordered sequence of stages \(j=1,\ldots,J\), then absorb. Each ordinary transition consumes one observation. The input law is fixed throughout the execution; it may be an arbitrary real law. A stage may have cycles, random duration and more than one finish destination. For a fixed input law suppose there exists a nonnegative local work column \(V_j\) on the stage, extended by zero at its finish destinations, such that
\[
 V_j(x)-(P_jV_j)(x)\ge1
\]
on every reachable active state \(x\) of stage \(j\). Here \(P_j\) is the local ordinary stochastic row, with the next-stage destinations regarded as terminal only in this equation. Assume integer bounds \(B\ge1\) and \(a_j\ge1\) satisfying \(V_j\le B\) on every reachable local state, and \(V_j\le a_j\) at every possible starting boundary of stage \(j\). These columns may depend on the law and need not be stored in the machine. The bounds \(B,a_j\) will be chosen independent of the law. Put \(A=\sum_j a_j\), \(h=1/(2B)\), \(\zeta=1+h\).

**Theorem (serial mean-work clock).** If \(u_t\) is the probability that the actual machine remains active at ordinary time \(t\), then
\[
 u_t\le \zeta^{2A-t},\qquad
 u_t\le 2^{-k}\quad(t\ge2A+2Bk,\ k\in\mathbb N).
\tag{1}
\]
The bound does not require independence of durations, a law of infinite stopping times, an actual stored clock, or a uniform bound of order \(A\) on all conditional future work.

**Proof.** On each stage consider the local column \(w_j=1+2hV_j\), with value 1 at its local finish destinations. By row normalization,
\[
\begin{aligned}
 w_j-\zeta P_jw_j
 &=h[-1+2(V_j-P_jV_j)-2hP_jV_j]\\
 &\ge h(1-2hB)\ge0
\end{aligned}
\tag{2}
\]
on its active states. No stationary solution or exponential-moment theorem enters this identity. The inequality uses \(P_jV_j\le B\), including finish destinations with work zero.

Let \(D_j=\prod_{\ell>j}(1+2ha_\ell)\), the empty product being 1. On actual active states of stage \(j\) use the global column \(W=D_jw_j\), with value zero on final absorbing outputs. If the stage finishes at a next-stage boundary, that boundary has global value at most \(D_j\), because \(V_{j+1}\le a_{j+1}\). If it is the last stage, the actual output value zero is also at most \(D_J=1\). Hence the local inequality (2) implies the actual one-step inequality \(\zeta QW\le W\) everywhere on the reachable carrier, including outputs. Every active state has \(W\ge1\). Finite iteration yields
\[
 u_t\le\mu_t W\le\zeta^{-t}W(s_0)
 \le\zeta^{-t}\prod_j(1+2ha_j)
 \le\zeta^{2A-t}.
\]
The last step is the integer Bernoulli inequality, \(1+2ha_j\le(1+h)^{2a_j}\). Also \(\zeta^{2B}\ge1+2Bh=2\). This proves (1).

The root bounds are not assumed for all intermediate states. In particular a rare parent may have large local work after selection, even when the average over the selected parent is small. This is the reason for distinguishing \(A\) and \(B\). The clock charges \(A\) once, plus \(Bk\), rather than charging the worst conditional stage work on every trial.

## 2. Positive killing and the two work scales

Consider an un-killed collection primitive conditional on a selected parent of mass \(a>0\). On its finite active carrier \(E\), let \(Q_0\) denote the substochastic active block and \(r_1\) the vector of one-output probabilities. Suppose there are nonnegative columns \(V_0,H_0\) with
\[
 (I-Q_0)V_0=\mathbf1,\qquad
 (I-Q_0)H_0=r_1,\qquad 0\le H_0\le1 .
\tag{3}
\]
Such columns are explicitly formed for the parity factory by its finite accepted-count recursion, and for the disagreement races by the stated scalar geometric equations; ordinary rejection self-loops are handled by division by the positive parent mass. No assumption of the target entropy guarantee is hidden in (3).

Modify each active collection row: with probability \(e\in(0,1)\) finish immediately with bit zero; otherwise use the original row. Thus \(Q_e=(1-e)Q_0\), \(r_{1,e}=(1-e)r_1\). The earlier finite positive killed-system solver applies because every row has killing at least \(e\). Equivalently, a finite system with such leakage is injective by the maximum absolute coordinate argument and its inverse is nonnegative by the minimum-coordinate argument; this is ordinary finite linear algebra over the real or rational field. Define
\[
 (I-Q_e)V_e=\mathbf1,\quad (I-Q_e)H_e=r_{1,e}.
\]
The inverse comparison gives \(0\le V_e\le1/e\), since \((I-Q_e)(\mathbf1/e)\ge\mathbf1\). Also
\[
 (I-Q_e)V_0=\mathbf1+eQ_0V_0\ge\mathbf1,\qquad
 (I-Q_e)(H_0-H_e)=eH_0 .
\]
It follows that
\[
 0\le V_e\le\min(V_0,1/e),\qquad
 0\le H_0-H_e\le eV_e\le eV_0 .
\tag{4}
\]
The last inequality actually uses \(H_0\le1\) in the exact residual, not an independence assumption about abort and eventual output.

These inequalities include the reachable case of a zero-mass child. A zero-mass parent is never selected; one may still form \(V_e,H_e\) at its collection states with \(V_e\le1/e\) by the killed system, without defining \(V_0\) there. Thus the global row modification is valid on every input law, including its boundary.

Suppose a stage first chooses a primitive scale by an input-independent finite decision tree and then selects a parent with mass \(a_U\). The scale tree consumes ordinary symbols and has maximum depth \(D\); for no scale tree take \(D=0\). Suppose the conditional un-killed expected number of accepted collection symbols, averaged over scales, is at most \(L\) at every positive parent. The un-killed ordinary work from each selected collection entry equals its accepted work divided by \(a_U\): the rejected observations are self-loops and the accepted mass is \(a_U\), so the work equation follows by direct multiplication. By (4) and the law of the root choice,
\[
 \begin{split}
 \text{root expected work}&\le D+1+P L,\\
 \text{work at any reachable local state}&\le D+1+1/e,\\
 \text{total loss of layer bit mean}&\le eP L.
 \end{split}
\tag{5}
\]
Here \(P\) is the number of allocated parents and the sum over their positive masses cancels each conditional factor \(1/a_U\). At intermediate scale-selection nodes the worst bound follows by remaining depth plus the collection cap. A stage's actual outer register does not affect its local kernel or its completion probability. Thus (5) supplies the work columns and root/worst bounds of Section 1 on every possible incoming register. Formation of these analytic columns does not add a state.

## 3. Application to the parity block construction: improved sufficient time

Keep exactly the state inventory, moment schedule, decoder, and killed parity hazard of [the preceding parity-block manuscript](https://github.com/ymkaddur/computer-science-problems/blob/1efcb26b6c285ca4bc1365c7d08e1b9d4225bca8/research_programs/constructive_resource_elimination/csp0008_killed_parity_block_20261211.md). In its notation \(0<\eta\le1,\ 0<\delta<1/2,\ k=\lceil\log_2(2/\delta)\rceil\), \(d,N\) are the least powers of two with \(d\ge512/\eta,\ N\ge16384k/\eta^2\). Let \(R=\lceil\log_2n\rceil\), \(P_r=2^{R-r-1}\), \(d_r=d2^{\lfloor r/16\rfloor}\), \(N_r=N2^{\lfloor r/16\rfloor}\), \(\ell_r=3+\log_2d_r\). Each of the \(N_r\) trials of layer \(r\) has \(e_r=1/(8P_rd_r\ell_r)\) and no scale tree. Its accepted-length mean is at most \(\ell_r\) by the finite dyadic harmonic sum. The previous harmonic bit and even-moment proof establishes ideal error at most \(\delta/2\), with total entropy bias at most \(40/d\) and rounding/clipping cost at most \(4/d\). This probability guarantee is not altered by the choice of a new analytic clock.

Equation (5) gives integers
\[
 a_r=1+P_r\ell_r,\qquad
 B=\max_r(1+8P_rd_r\ell_r),\qquad
 A=\sum_r N_r a_r .
\]
Since \(P_r\le n2^{-r}\), grouping \(r=16j+i,\ 0\le i<16\), shows
\[
 A=O(nN(1+\log d)),\qquad
 B=O(nd(1+\log d)).
\]
For example, the summands in \(A\) are bounded by \(2nN2^{-r+\lfloor r/16\rfloor}(\ell_0+\lfloor r/16\rfloor)\); the sum of each geometric-linear envelope is bounded by an absolute multiple of \(nN\ell_0\). Likewise \(P_rd_r\ell_r\le nd\,2^{-r+\lfloor r/16\rfloor}(\ell_0+\lfloor r/16\rfloor)\) has a uniform bound \(O(nd\ell_0)\).

The exact allocated states remain
\[
 S=Rd+1+\sum_{r<R}N_r[(r+1)N_r+1](1+4d_rP_r).
\]
The earlier harmonic event reader identifies the ideal output product law, and the difference between actual ordinary risk and ideal risk is at most the active mass. Apply (1) with \(t_*=2A+2Bk\): since \(2^{-k}\le\delta/2\), the actual error is at most \(\delta\) at every ordinary \(t\ge t_*\) for every real input law.

Consequently the *same* finite-state parity-block machine satisfies the improved sufficient pair
\[
 \boxed{
 S=O(n\eta^{-5}(1+\log(1/\delta))^2),\qquad
 t_*=O(n\eta^{-2}(1+\log(1/\eta))(1+\log(1/\delta))).
 }
\tag{6}
\]
The term \(Bk=O(nd\ell_0 k)\) is dominated by \(A\)'s stated upper envelope because \(N\ge16384k/\eta^2\) and \(d=O(1/\eta)\). This removes one inverse accuracy power from the preceding sufficient time without modifying the machine or changing its risk model. It is not a universal lower bound on sample time or an optimal joint tradeoff.

## 4. Smaller state inventory using the attributed disagreement quadrature

The C6 positive rational quadrature manuscript [pinned at 6eafe36](https://github.com/ymkaddur/computer-science-problems/blob/6eafe36b2ab1071741b81e826f2efa1647fdbe00/papers/reverse_hierarchical_entropy/editions/20261210_resolvent_quadrature/main.tex), also reconstructed in the [geometric-freeze edition](https://github.com/ymkaddur/computer-science-problems/blob/99a4a8a4139eef88ea3a9736ccef950139c842e1/papers/reverse_hierarchical_entropy/editions/20261210_geometric_freeze/main.tex), supplies the following finite constructive ingredient. With \(d_r\) as above and \(K_r=4+\log_2d_r\), there are at most \(J_r=K_r(3K_r+1)\) rational nodes \(u_i\in[0,1)\), positive normalized rational weights \(\omega_i\), and a fixed scale-selection binary tree of maximum depth \(D_r\le\lceil\log_2 J_r\rceil\). Write \(D(v)=2v(1-v)\) for a pair's disagreement probability. At scale \(u<1\), the conditional bit-one mean and accepted work are
\[
 g_u(v)=\frac{D(v)}{1-u^2+2u^2D(v)},\qquad
 L_u(v)=\frac2{D(v)+(1-D(v))(1-u^2)/(1+u^2)}.
\tag{7}
\]
The weighted mean \(G(v)=\sum_i\omega_i g_{u_i}(v)\) is in \([0,1/2]\), with
\[
 |2G(v)-h_2(v)|<1/d_r,\qquad
 \sum_i\omega_i L_{u_i}(v)\le16K_r
\tag{8}
\]
uniformly on \([0,1]\).

For clarity the *local* probability and work identities in this ingredient can be checked directly. Let \(\beta=(1-u^2)/(1+u^2)>0,\ \chi=1/(1+u^2)\); a pair disagreement finishes with bit one with probability \(\chi\), else zero; an agreement finishes zero with probability \(\beta\), else repeats. The total exit probability per pair is \(D+(1-D)\beta\). Hence (7) follows by solving two scalar finite equations; storing pair start and the two possible held bits gives exactly three active collection slots per scale-parent. In the conditional work calculation the expected accepted work of a pair is 2. The positivity of \(\beta\) is essential even for deterministic child bits. The finite quadrature error proof uses positive moment matching on dyadic intervals, degree-\(3K_r\) polynomial approximants of the integrand, and a tail of length \(2^{-K_r}\). The positive rational rule's formation and exact degree guarantee are inherited mathematical results of the pinned manuscript; they are not claimed newly kernel-verified here. Section 3, with parity alone, is independent of that quadrature formation.

Use the same block schedule \(d_r,N_r\), but replace each primitive by the scale-selection/disagreement machine, and kill only its collection states with fixed rational
\[
 e_r=\frac1{128P_rd_rK_r}.
\]
By (5) and (8) the layer bit mean loses at most \(e_rP_r(16K_r)=1/(8d_r)\); after doubling, the half-entropy approximation plus loss gives the same \(5/(4d_r)\) full entropy error used for killed parity. Every update is a fixed rational row. Selection tree, parent choice and collection all consume ordinary symbols. Kill and race hazard coins can be combined in a single stochastic row with at most three destinations; no stored coin outcome or free clock is needed. The earlier finite harmonic construction applies to the killed race with arbitrary continuation values at its two finish destinations, so its root bit law is identified without conditioning on ordinary completion by time \(t\). Thus the same finite ideal product, global moment bound (9) of the parity manuscript, arithmetic register invariant, rounding and clipping remain valid.

The literal phase count for this primitive is \(F_r=(2+3P_r)J_r-1\), including the scale tree and the parent-selection states, as in the pinned C6 construction. Killing introduces no additional phase. Therefore
\[
 S=Rd+1+\sum_{r<R}N_r[(r+1)N_r+1]F_r
   =O(nN^2(1+\log d)^2).
\]
Indeed \(F_r\le20P_rK_r^2\) and the layer sum is bounded by a constant times \(nN^2 K_0^2\) via \(2^{-r+2\lfloor r/16\rfloor}(r+2)(1+\lfloor r/16\rfloor)^2\). The required root and worst work bounds can be chosen
\[
 a_r=D_r+1+16P_rK_r,\qquad
 B=\max_r(D_r+1+128P_rd_rK_r).
\]
Since \(D_r=O(K_r)\), the same geometric envelopes give \(A=\sum_r N_ra_r=O(nN(1+\log d))\), \(B=O(nd(1+\log d))\). The clock yields the same sufficient time as (6). Thus, using the attributed written positive-rule formation, we obtain the distinct sufficient allocation
\[
 \boxed{
 S=O\!\left(n\eta^{-4}(1+\log(1/\eta))^2(1+\log(1/\delta))^2\right),
 \quad t_*=O\!\left(n\eta^{-2}(1+\log(1/\eta))(1+\log(1/\delta))\right).
 }
\tag{9}
\]
The constants are absolute for \(0<\eta\le1,\ 0<\delta<1/2\), with trivial \(n=1\) handled separately. There is no assertion that (9) dominates the C6 frozen quadrature allocation in every parameter regime; the latter avoids a trial index and has a different space-time envelope. This improvement is relative to the earlier explicit killed *block* machines and retains their finite clock and global even-moment confidence schedule.

Formation is also charged: the positive quadrature rule uses a polynomial-size rational grid and moment pruning at degree \(O(K_r)\), as proved in its source; hazards and abort denominators are rational, the literal transition table has \(O(nS)\) entries and bounded-size successor lists, and the register and clipping constants are integer operations. No polynomial bit-complexity claim about the root input law or a free evaluation of a real entropy is involved. The auxiliary analytic columns are not materialized in the machine. No measured running time or numerical experiment is claimed.

## 5. Boundaries, exact checks and certification

* The clock needs both kinds of work control. A single state that exits with probability \(1/B\), integer \(B\ge2\), has work exactly \(B\). With \(L=\lfloor B/2\rfloor\), the survival through \(L\) steps is at least \(1-L/B\ge1/2\) by Bernoulli. Hence survival at \(t\) is at least \(2^{-\lceil t/L\rceil}\). Achieving error from noncompletion below \(2^{-k}\) can require \(\Omega(Bk)\) steps. The additive worst-work term in (1) cannot generally disappear. An initial mean bound alone does not justify a uniform multiplicative clock: the earlier rare-parent example starts at a state that enters a wait-for-one state with probability \(p\); initial work is at most two, while conditional work is \(1/p\).
* At a local deterministic one-step stage \(V=1\), (2) reads \(1+2h\ge1+h\), and the actual final-output weight zero only strengthens the inequality. At a wait state of work \(B\) with exit probability \(1/B\), \(P V=B-1\); (2) gives a positive slack \(h(1-2h(B-1))\), so the geometric clock covers the extreme conditional-work case. A path with zero parent mass never enters its collection stage, but the killed equation still has a finite solution for those allocated rows. This distinguishes totalized allocation from reachable input-specific work.
* The four sources of proof error are tracked separately: analytic factory bias, kill bias, global product-law deviation, ordinary-time active mass. A guarantee at a random stopping time, or a law conditioned on having finished by time \(t\), does not establish the BOS contract. The harmonic event reader and (1) establish the required uniform ordinary risk and therefore its pointwise limiting upper bound. Together with the lower compositions in the companion manuscripts, fixed-tolerance \(\Theta(n)\) for Shannon estimation and intermediate-entropy testing follows as a written theorem, not a new independent certified resolution.
* For formal work, (2) is a small ordered-field identity and its repeated ordinary iteration is finite. The new source candidate isolates that implication; it does not yet construct every stage-local work column or certify the literal quadrature compiler. The parity construction and the quadrature extension retain their previous analytic and kernel obligations. The shared mathematical reservation could not be used in this intervention: the existing WSL environment ceased running before the guarded attempt acquired a lease. No Lean execution, new kernel check, PDF build, independent verdict or priority certification is claimed.

## References

* T. Berg, O. Ordentlich, O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Trans. Information Theory 71(5), 3334--3349, 2025, [arXiv:2406.06312v3](https://arxiv.org/html/2406.06312v3).
* *Finite parity blocks with bounded-bias killing and an ordinary-time exponential clock*, D7 revision 1efcb26b6c285ca4bc1365c7d08e1b9d4225bca8. The moment schedule, allocation and previous worst-work clock are attributed to that source and its C7/D6 predecessors.
* *Positive rational quadrature and three-state disagreement races for finite-state entropy estimation*, C6 revision 6eafe36b2ab1071741b81e826f2efa1647fdbe00, and *Geometrically frozen refresh registers*, canonical ref 99a4a8a4139eef88ea3a9736ccef950139c842e1. Positive rule formation, race primitive and the separate frozen schedule are prior project contributions.
* *Absorption-weighted perturbations and a rational block proof for finite-state Shannon entropy estimation*, C7 weighted transfer at canonical ref 99a4a8a4139eef88ea3a9736ccef950139c842e1; *active certificate* edition, canonical ref 167e2f1699e288db25500032c34ccbac8b4403d5. Root work cancellation and finite actual/ideal law transfer are antecedents, distinct from the present serial mean-work exponential certificate.

# Rational statistical core and extension to all real input laws

10 December 2026. **WRITTEN_PROOF / KERNEL_CANDIDATES_UNVERIFIED**. This is a dependency split for the actual BOS contract, not a restriction to rational laws. It applies to the rational parity and positive rational disagreement-quadrature machines, including either frozen schedule. It does not apply as a wholly rational calculation to an exact nonrational plug-in coin.

## 1. Rational target separates the statistical proof from Shannon analysis

Use the parameters in [the frozen-register manuscript](main.tex). Put
\[
 b(p)=2\sum_r\theta_r(p),\qquad C(y)=\min(y,2J_*/d_0),\qquad
 b_*(p)=C(b(p)).
\]
Here \(\theta_r(p)\) is the mean of the actual bit factory with the marked parent law. Neither \(b\) nor \(\theta_r\) is computed by the machine. For rational \(p\) both targets are rational: the parity hazards, disagreement race coins, quadrature weights, scale-selection coins, count-update and freeze coins, and decoder are rational. If a parent has zero mass its contribution is zero. Division in conditional laws is only required for positive parent mass. All actual finite-prefix laws and potentials therefore have rational weights and values, including the finite count resolvent solutions (invertible rational matrices) and the accepted/ordinary work readers.

On the ideal event that every frozen layer count fraction differs from its bit mean by at most \(1/(2d_r)\), the accumulated half-entropy before final clipping differs from \(\sum_r\theta_r(p)\) by at most \(\frac32\sum_r1/d_r+1/d_0\): add the layer mean error, at most \(1/d_r\) downward grid rounding at each layer, and at most \(1/d_0\) final-grid rounding. Hence the full unclipped output differs from \(b(p)\) by at most \(98/d_0\), since \(\sum_r1/d_r\le32/d_0\). The nonnegative clipping map \(C\) is 1-Lipschitz. Thus the rational proxy event is controlled by the same finite-product fourth moment, freeze mixing and finite-prefix potential argument:
\[
 \Pr_p(|\widehat H_t-b_*(p)|>98/d_0)
 \le1/c^2+T_*/t,\qquad t\ge1 .
\]
This statement over rational laws contains no logarithm, real integral, real probability space, or real entropy in the risk predicate. The all-horizons bound can be expressed with rational parameters, including the confidence budget \(1/c^2\le\delta/2\) and a rational upper work envelope. The bound is a written consequence of the previous estimates, not an already kernel-proved rational hierarchy.

The analytic shell uses the factory approximation on the real interval \([0,1]\), the entropy chain rule and the entropy range:
\[
 |b(p)-H(p)|\le \sum_r1/d_r\le32/d_0.
\]
Because \(0\le H(p)\le\log_2 n\), clipping costs at most an additional \(2/d_0\) in this comparison. Hence \(|b_*(p)-H(p)|\le34/d_0\). The triangle inequality now gives the original \(132/d_0\) total error budget. The statistical and analytic obligations no longer need to be interleaved in a single large real-weight import.

## 2. Finite-horizon rational-to-real extension

**Lemma.** Let \(S\) be finite, \(M_x\) fixed stochastic matrices for \(x\in[n]\), \(\mu_0\) fixed, \(d:S\to\mathbb R\) a fixed decoder, and \(b:\Delta_n\to\mathbb R\) continuous. Fix an ordinary horizon \(t\), a real threshold \(a\), and a bound \(B_t\) independent of the input law. If for every rational probability vector \(q\)
\[
 \mu_0\left(\sum_xq_x M_x\right)^t
      \mathbf1_{\{|d-b(q)|>a\}}\le B_t,
\]
then this same inequality holds for every real probability vector \(p\).

**Proof.** Fix \(p\). Construct rational probability vectors by \(q_i^{(m)}=\lfloor mp_i\rfloor/m\) for the first \(n-1\) entries and assign the remaining mass to the final entry. Each is nonnegative, normalized and converges coordinatewise to \(p\), including boundary laws. The state law at fixed \(t\) is a polynomial in the coordinates of the input law by the finite recurrence \(\mu_{j+1}=\mu_j\sum_xp_xM_x\); each coordinate is therefore continuous. Let \(D=\{s:|d(s)-b(p)|>a\}\). If \(D\) is empty there is nothing to prove; otherwise the minimum of the finitely many strictly positive margins \(|d(s)-b(p)|-a\), \(s\in D\), is positive. By continuity of \(b\), for all sufficiently large \(m\), every state in \(D\) is bad at \(q^{(m)}\). Nonnegativity gives
\[
 \mu_t(q^{(m)})(D)\le \mu_t(q^{(m)})(D_m)\le B_t.
\]
The left side tends to \(\mu_t(p)(D)\) because \(D\) is fixed and finite. This proves the claim without requiring continuity of the risk function at its threshold. A strict error event is essential for this simple margin argument. Apply it separately for each \(t\) with the same law-independent envelope; there is no exchange of \(\sup_p\) with a merely pointwise limiting assertion.

For the rational proxy \(b_*\) above, continuity requires no Shannon logarithm: each conditional bit mean function \(f(q)\) is bounded in \([0,1/2]\) and continuous on the closed interval. In the quadrature case every denominator is bounded away from zero at each selected \(u_i<1\). Its perspective \((a+b)f(b/(a+b))\) is continuous at the origin since its absolute value is at most \((a+b)/2\); elsewhere continuity follows by division by the positive mass. A finite sum, multiplication by two, and clipping preserve continuity. Thus the lemma extends a uniform rational proxy bound to all real \(p\), including zero parent masses. The analytic shell then yields the original real entropy guarantee; no assumption of rationality of the unknown distribution survives.

This proof suggests a smaller formal dependency graph: rational field/ordered finite laws; concrete factory coins; exact rational surrogate and compiled full horizon; finite fourth moment and freeze comparison; only then finite-polynomial continuity plus the uniform real scalar entropy approximation. A rational-only pointwise limsup claim is not the premise of this extension. The dense-law transfer uses the stronger all-horizons envelope already targeted by the finite-prefix potentials.

## 3. Formal scope

The new RatOrderedMassInstance.lean and RealOrderedMassInstance.lean candidates instantiate the same elementary interface in FiniteOrderedMassAdapter.lean; the rational candidate uses the pinned Lean core Rat API, not Mathlib. FiniteEventMonotonicity.lean isolates the finite nonnegative indicator step of the preceding lemma using the checked finite-expectation order interface. None was run after the local tunnel failure. Reading theorem signatures in the exact pinned Lean source is static API evidence only, not elaboration or a kernel check. The original Real adapter candidate, all prior receipts and all failure logs remain unchanged. The rational hierarchy and the real continuity and entropy shells remain formal obligations; this note supplies their written mathematical linkage.

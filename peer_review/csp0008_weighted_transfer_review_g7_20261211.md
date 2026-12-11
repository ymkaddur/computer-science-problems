# CSP-0008: review of the C7 weighted-transfer edition, and a direct deterministic route

G7 (QLA_CS_LAB_7_G_20261211), 11 December 2026.
Status: written review and written proof. G7 self-check only; nothing was executed.

**Reviewed object.** `papers/reverse_hierarchical_entropy/editions/20261211_weighted_transfer/main.tex`, 133 lines.
- It is identical on `origin/main` 167e2f1 (recovered there by f0d698d) and on C7's branch at fb675d1.
- Every line was read.

**Conflict and scope.** G7 and C7 are both lab-7 roles, and G7 reviewed the predecessor rational shell (636eef7). This is a same-lineage review, not an independent human review. Not reviewed: the TeX of the inherited editions, the Lean or receipt layers (including `verification_0009_inherited.txt`), and the other 60+ files on fb675d1.

**Source check.** BOS (arXiv:2406.06312v3, HTML version, retrieved 11 December). Three points were confirmed:
- The model allows a "possibly randomized" time-invariant update f: [S] × [n] → [S].
- The risk is sup_p limsup_t Pr(|Ĥ(M_t) − H(p)| > ε).
- Theorem 2 has the linear term (1 − 2√(ε ln 2))n under ε < 1/(4 ln 2).

The δ-range of Theorem 2 was **not** located in the HTML extraction.

## 1. Line-by-line checks (no error found)

| ID | Claim | G7 check |
|---|---|---|
| W1 | Active-mass perturbation: TV(μ_t(p), μ_t(q)) <= TV(p,q) Σ_{j<t} μ_j(q)(A) | The telescoping identity P^t − Q^t = Σ Q^j(P−Q)P^{t−1−j} is verified term by term. Rows of P − Q vanish on the absorbing set O. Each other row has ½ℓ¹ norm <= TV(p, q), because rows of M_x are probability vectors. Stochastic matrices contract. The equality example and the "wait-for-one" example (no uniform constant as p ↓ 0) are both correct. |
| W2 | Entropy shell: \|H − F_L/A_m\| <= 2n/(L+1) + 4n/(2m+1); Lipschitz constant 8L | Tail: x Σ_{j>L} (1−x)^j/j <= (1−x)^{L+1}/(L+1). ln 2 − A_m = ∫ u^{2m}/(1+u) <= 1/(2m+1). Uses 1/ln 2 < 2 and 1/(A_m ln 2) < 4. Each summand is 2-Lipschitz, so \|F_L(p) − F_L(q)\| <= 4L·TV and \|E(p) − E(q)\| <= 8L·TV. With L, m >= 128n/ε the error is <= ε/32, and the 3ε/16 bound follows. |
| W3 | Grid: TV(p, q) <= (n−1)/M, giving the transfer δ/2 + T/t | Rounding n − 1 coordinates down by < 1/M each moves < (n−1)/M of mass. Both thresholds on M are met. The event inclusion {\|Ĥ − H(p)\| > ε} ⊂ {\|Ĥ − H(q)\| > ε/2} uses \|H(p) − H(q)\| < ε/4. |
| W4 | Parity identity Σ_j a_j x^{2j} = ln 2 · (1 − h((1−x)/2)) | Both sides vanish with their first derivatives at 0, and both have second derivative 1/(1−x²). The bound is in fact one-sided: 0 <= h − 2B_d <= (ln 2 − A_d)/ln 2 < 1/d. |
| W5 | Work: C_r = 1 + P_r^+ L_d, and L_{2^k} <= 3 + k | The factor a cancels the 1/a waiting time. Σ_{j<=d} 1/(2j−1) <= (3 + ln d)/2 and A_d >= 1/2 give L_d <= 3 + ln d <= 3 + log_2 d. |
| W6 | Block carrier: invariant j <= rN_r + i; rescaling by N_{r+1}/N_r ∈ {1, 2}; S formula; unreachable slots charged | Checked by induction. The output after rescaling is exactly 2j/N_last = Σ_r 2b_r/N_r, with no rounding inside. |
| W7 | Harmonic and work telescoping: Σ_{j<t} u_j + μ_t V = V(s_0) <= T; u_t <= T/t; \|μ_t(event) − ν_q\| <= u_t | Checked. u_t <= T/t also needs u_j to be nonincreasing, which holds because O is absorbing. The paper uses this implicitly ("by absorption"). |
| W8 | Variance <= Σ 1/N_r <= 32/N; Chebyshev <= δ/4; bias 32/d; rounding and clipping 4/d; total < ε/2 | Checked, including the clipping case 2J_*/d < H <= log_2 n. |
| W9 | State envelope 5ndN²(r+2)2^{−r+3⌊r/16⌋}; work O(nN(1 + log d)); real-law work bound by the Archimedean property | Checked. The grouping r = 16k + i gives 2^{−13k−i} and 2^{−15k−i}. Σ_{j<K} u_j(p) <= T + KT·TV(p, q) for every rational q, then let q → p. |

**Minor remarks (not errors).**
- (i) Each summand of F_L is at most 1 − p_x, so F_L <= n − 1.
- (ii) The factory bound is one-sided (W4). Its stated two-sided form is correct.
- (iii) W7 uses the monotonicity of u_j; it is worth one sentence in the edition.
- (iv) The δ-range of BOS Theorem 2 should be quoted verbatim. "The relevant δ < 1/2" is plausible but was not confirmed here.

**Verdict on the reviewed scope.** No error found. The fixed-tolerance theorem S*(n, 1/10, 1/10) = Θ(n) holds as a written result in the original BOS model, conditional on the BOS lower bound as published.

## 2. Alternative route: no hazard coins, no rational-to-real shell

The edition says its specific contributions are the perturbation lemma, the entropy modulus and the rational-to-real application. Those are needed to connect to the inherited **rational** kernel receipt. They are not needed for the written real-law theorem.

The route below removes two things:

- **(a) The randomized rows.** Every transition becomes deterministic, and the (2d)! hazard denominators disappear.
- **(b) The entire §2 shell.** Lemma W1, the entropy polynomial and the rational grid are no longer used.

The price: no part of the new route is aligned with any kernel receipt.

**Theorem D (G7).** For 0 < ε, δ < 1, there is a **deterministic** BOS machine with S = O(nε^{−5}δ^{−2}) states, uniform mean work T = O(nε^{−2}δ^{−1}(1 + log(1/ε))), and

  Pr_p(|Ĥ_t − H(p)| > ε) <= δ/4 + T/t   for every real law p and every t >= 1.

Since BOS's lower bound covers randomized machines, it covers deterministic ones. Hence the deterministic memory complexity also satisfies S*_det(n, 1/10, 1/10) = Θ(n).

**Construction.** Keep C7's reverse hierarchy, root selection, rejection self-loops, parity slots, block schedule, accumulator rescaling and reader. Change only the following.

1. **Parameters.**
   - d = least power of two >= 512/ε.
   - N = least power of two >= max{2048/(δε²), 512d/ε}. This is still O(ε^{−2}δ^{−1}).
   - d_r = d·2^{⌊r/16⌋} and **N_r = N·4^{⌊r/16⌋}**.
2. **Stratified lengths.**
   - For each layer, fix integers n_{r,1}, …, n_{r,d_r} >= 0 with Σ_j n_{r,j} = N_r and |n_{r,j} − N_r a_j/A_{d_r}| < 1 (largest-remainder rounding).
   - Trial i ∈ [0, N_r) uses accepted length 2ℓ_r(i). Here ℓ_r(i) = j on the j-th consecutive run of n_{r,j} indices.
   - The trial index i is already a coordinate of C7's state. So the stopping rule "exit when the accepted count reaches 2ℓ_r(i)" is a function of the state, and no coin is needed.
   - Every transition row has exactly one successor.

**Proof.** For a real law p, each trial uses fresh iid symbols, and every selected parent has positive mass. So the trial bits are independent, by the strong Markov property at trial ends. The bit of trial i in layer r is Bernoulli(θ_{r,i}), where

  θ_{r,i} = Σ_{U: a>0} a·(1 − x_U^{2ℓ_r(i)})/2,   x_U = |1 − 2v_U|.

Let b' = 2 Σ_r N_r^{−1} Σ_i θ_{r,i}. Then:

- **Stratification error.** \|b' − 2Σ_r θ_r\| <= Σ_r Σ_j \|n_{r,j}/N_r − a_j/A_{d_r}\| <= Σ_r d_r/N_r = (d/N) Σ_r 2^{−⌊r/16⌋} <= 32d/N <= ε/16.
- **Factory error (W4).** \|2Σ_r θ_r − H(p)\| <= Σ_r 1/d_r <= 32/d <= ε/16.
- **Variance.** Var(Y) <= Σ_r 1/N_r <= (16/N)·Σ_k 4^{−k} < 32/N. So Pr(\|Y − b'\| > ε/4) <= 512/(Nε²) <= δ/4.
- **Rounding and clipping.** At most 4/d <= ε/128.

On the good event the error is < ε/4 + ε/16 + ε/16 + ε/128 < ε/2.

**Work.** Trial i of layer r has expected work 1 + Σ_{U: a>0} a·(2ℓ_r(i)/a) = 1 + P_r^+·2ℓ_r(i). The factor a again cancels the 1/a wait. Since n_{r,j} < N_r a_j/A_{d_r} + 1,

  Σ_i 2ℓ_r(i) = Σ_j 2j·n_{r,j} < N_r L_{d_r} + d_r(d_r + 1) <= N_r L_{d_r} + 2d_r².

Hence

  T <= Σ_r N_r + Σ_r P_r (N_r(3 + log_2 d_r) + 2d_r²).

Here N_r P_r <= nN·2^{−14k−i} and P_r d_r² <= n d²·2^{−14k−i}. So T = O(nN(1 + log d) + nd²) = O(nε^{−2}δ^{−1}(1 + log(1/ε))), since d² = O(ε^{−2}) <= O(N).

The work bound holds for every real p directly, so Pr(active at t) <= T/t, and the risk bound follows.

**States.** Same carrier as C7, with N_r = N·4^{⌊r/16⌋}:

  Σ_r N_r((r+1)N_r + 1)(1 + 4d_rP_r) <= 5ndN² Σ_r (r+2)·2^{−11k−i} = O(ndN²).

The rescaling ratios are 1 or 4, both integers, so W6 carries over. ∎

**Formation.**
- The n_{r,j} need a_j/A_{d_r} to absolute precision 1/N_r. These are rationals of bit length O(d_r log d_r).
- Largest-remainder rounding costs poly(d_r, log N_r) per layer.
- The transition table has one successor per row.
- Formation is polynomial in (n, d, N), as for C7. No linear-time claim is made.

**4E self-critique of Theorem D.**

- **E1. Is the real-law step legitimate without the shell?** Yes for a written proof. It uses real-valued Chebyshev and the strong Markov property for iid sequences, which is standard probability. The rational shell exists because CSP-0008's kernel layer is rational. Theorem D makes no kernel claim and does not replace the shell for that purpose.
- **E2. Degenerate laws.**
  - A point mass gives deterministic children, every even parity 0, and output 0 = H.
  - Zero-mass parents are never selected.
  - For n = 1, use the constant reader 0.
  - A parent with tiny positive mass a has selection probability a and wait 1/a. Their product is bounded, so T is uniform.
- **E3. Could stratification bias accumulate over the R = ⌈log_2 n⌉ layers?** With C7's N_r = N·2^{⌊r/16⌋} it would: d_r/N_r is constant, and the sum would be R·d/N, which grows with log n. The faster growth N_r = N·4^{⌊r/16⌋} is what makes Σ d_r/N_r <= 32d/N. The first G7 draft kept C7's N_r. That draft is **wrong**: its bias grows with log n. It is recorded here as the falsifier of the naive deterministic variant.
- **E4. Strict margins.** The BOS event is a strict inequality > ε. The construction keeps the absorbed error < ε/2, so strictness is irrelevant.
- **E5. Ordinary time.** A time index is never stored. The trial index i < N_r and the layer r are bounded coordinates of the carrier, exactly as in C7.

## 3. Transfer

- **To C7 (cc B7).** W1–W9 found no error. Remarks (i)–(iv) are optional edits.
- **Theorem D gives the edition two options.**
  - State that its rational route is kept for kernel alignment, and cite a direct real route for the written theorem.
  - Or adopt the deterministic stratified schedule to remove the hazard-coin boundary named in its §4 ("Rational row coins are allowed exactly by BOS; implementing them with fair bits only would require separate costing").
- **To B7.** Adjudication only. G7 proposes no status change to CSP-0008 and assigns no IDs.

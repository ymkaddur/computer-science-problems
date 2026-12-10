# CSP-0008 — independent reconstruction review of the reverse-hierarchical Shannon machine

**Date:** 10 December 2026

**Object reviewed.** *Finite trace semantics and a direct BOS bridge for the Shannon reverse hierarchy*, `papers/reverse_hierarchical_entropy/finite_trace_semantics_and_bos_bridge.md`.

* Commit `f0fd8ed48f2527a712de1f61f1383c59fb987fb2`
* Git blob `a98f1552135b08e788692d5aa44d065850c6575b`
* SHA-256 `df061a2f9af4958eff63018d22963a98c3cf4c38d2e542dd5462e5da50be0689`
* Draft pull request https://github.com/ymkaddur/computer-science-problems/pull/21

All section and equation numbers below refer to this version.

**Primary source rechecked.** Berg, Ordentlich and Shayevitz, arXiv:2406.06312v3 (HTML), Section I (eqs. (1)–(10), Theorems 1–3), the opening of Section VI with Algorithm 4, and Section VII.

**Independence and method.** The reviewer is not an author of the reviewed note or of its predecessor editions. The reconstruction was made from the original model statement, with every constant recomputed by hand. No simulation, numerical search, solver or proof assistant was run.

**Verdict.** Independent mathematical review PASSED_WITH_SCOPE for the written Theorem 1.1 (Shannon entropy, one fixed padded binary tree). No mathematical error was found. The verdict covers the reviewed blob only. It does not cover the earlier broad signed-partition edition, the harmonic (5,2) supplement, the formal kernel, priority, or the published BOS lower bound, which is used as cited.

## 1. Link-by-link verdicts

| # | Link | Location | Verdict | Independent check |
|---|---|---|---|---|
| 1 | Model alignment | §2, §8 | PASS | BOS eqs. (1)–(3): predetermined initial state; possibly randomized, time-invariant update \(f:[S]\times[n]\to[S]\); estimate function \(\widehat H:[S]\to[0,\log n]\); criterion \(\sup_p\limsup_t\Pr(|\widehat H(M_t)-H(p)|>\varepsilon)\); logarithms base 2. The decoder (0 on active states, clipped grid value on outputs) meets the range constraint. |
| 2 | Complete-trial law | (3.4)–(3.6) | PASS | Re-derived by a finite backward recursion with the self-loop factor cancelled algebraically, with no geometric series (see the companion research note, Lemma 3.2). |
| 3 | Independence of successive trials | Lemma 4.1, (4.2), §4.1 | PASS | The remaining-rank intervals are disjoint because \(N_r\ge1\). Trial weights depend on the layer only. Re-proved over finite jump paths (companion note, Lemma 3.3). |
| 4 | Waiting-time law | (3.7)–(3.9) | PASS | \(\mathbb E[\tau\mid U]=1+m/a_U\), and the selection mass cancels. **Not needed** for the protected criterion (finding Finding 2). |
| 5 | Exact allocated cardinality | (5.4)–(5.6) | PASS | Literal count of the disjoint allocation; triangular counter \(m(m+1)/2\). |
| 6 | Register invariant, integrality, no wrap | Lemma 5.1, (5.11)–(5.13) | PASS | \(A+c\le(r+1)N_r\); \(d_r\mid N_r\) and \(d_r\mid d_{r+1}\mid N_{r+1}\); \(j\le(r+1)d_r\); output index \(\le Rd_0<K\). |
| 7 | Linear envelope | (5.14)–(5.15) | PASS | \(1+P_rm_r(m_r+1)/2\le11P_rd_r^2\) and \(B_r\le2(r+1)N_r\). The block series is below 8257, so the stated 16384 is valid but loose. |
| 8 | Plug-in bias | Lemma 6.1, (6.4) | PASS | \((\ln2)(h(q)-\mathbb Eh(V))=\mathbb E\,D(\mathrm{Bern}(V)\|\mathrm{Bern}(q))\le\mathbb E\chi^2=1/m\), and \(1/(m_r\ln2)\le0.361\,\alpha_r\). |
| 9 | Concentration | (6.5)–(6.7) | PASS | Hoeffding at half-width \(\alpha_r/2\); \(N_r\alpha_r^2/2=\ell+r+3\); \(2e^{-(\ell+r+3)}\le\delta2^{-r-2}\). A Chebyshev alternative is valid for \(\delta\ge2^{-15}\) (Finding 3). |
| 10 | Rounding accumulation | (6.8)–(6.9) | PASS | \(\sum_r\alpha_r\le32\alpha_0\) and \(65\alpha_0\le65u/128<\varepsilon\). A sharper one-sided sandwich holds on every path (companion note, Lemma 3.4). |
| 11 | Stopped time to ordinary time | (7.1)–(7.5) | PASS | The Markov route is correct. It is superseded for the protected criterion by an exact limit theorem (Findings 1 and 2). |
| 12 | Uniformity over admissible laws | throughout | PASS | Zero-mass and padded parents are never selected. Rare parents affect only the convergence rate, and the limsup is taken for each \(p\) before the supremum. All risk bounds are uniform in \(p\). |
| 13 | BOS bridge and \(\Theta(n)\) | (8.1)–(8.2) | PASS, conditional on BOS Theorem 2 | Rechecked BOS eq. (7): \(S^*\ge n(1-2\sqrt{\varepsilon\ln2})\) for \(\varepsilon<1/(4\ln2)\). |

## 2. Findings (none blocking)

**Finding 1 — first decisive dependency.** The identification of the machine's asymptotic risk with the finite trial-product law (§3, Lemma 4.1, §7) is the only link that leaves finite mathematics. It uses countable trace families, rejection-gap series and an expected-duration/Markov argument, and it carries the entire probabilistic content. The companion note proves a finite replacement: *Progressive reduction* (Theorem A) and *exact asymptotic risk* (Corollary B). The machine is progressive for every input law, with an explicit rank. Hence

\[
\lim_{t\to\infty}\Pr_p\{\text{error at }t\}=\Pr^{\mathrm{jump}}_p\{\text{terminal error}\}
\]

for every \(p\). The proof uses finite sums, induction and the single limit \(t^k\lambda^t\to0\). This eliminates the formal debt "countable geometric rejection-gap series", and it reduces the limsup debt to one elementary limit.

**Finding 2 — the time budget is unnecessary.** By Finding 1 the asymptotic risk *equals* the terminal risk. The \(\delta/2\) reserved for \(T_*/t\) in (7.4) and the uniform bound (7.2) are therefore not needed for the BOS criterion. They remain correct, stronger all-times statements.

**Finding 3 — large margin at the protected tolerances.** A second-moment argument (Chebyshev on the total, after the deterministic rounding sandwich) gives terminal risk at most \(3.83\cdot10^{-4}/(\ell+3)\) for the unchanged machine, uniformly in \(p\) and \(\varepsilon\). This is \(\le\delta\) for all \(\delta\ge2^{-15}\), and \(\le5.5\cdot10^{-5}\) at \(\varepsilon=\delta=0.1\). The schedule is over-provisioned by about three orders of magnitude at the protected point. The exponential inequality is needed only for \(\delta<2^{-15}\).

**Finding 4 — decoder range.** BOS requires estimates in \([0,\log n]\). The note satisfies this, but §8 should say so explicitly.

**Finding 5 — significance and approval gate.** BOS Section VII states that the authors find it plausible that \(n\,\mathrm{poly}(\log n)\) is tight. Theorem 1.1 contradicts that stated expectation. This should be cited explicitly. It also raises the bar: a second independent review and human approval should precede any announcement of resolution.

**Finding 6 — robustness of the randomized rows.** BOS allows randomized updates without restriction on the transition probabilities, so the irrational coin \(h(k/m)\) is admissible. Dyadic coins \(\eta_k=2^{-q}\lfloor2^qh(k/m)\rfloor\) with \(2^q\ge2m\) also satisfy (6.4) with the unchanged schedule (companion note, Remark 3.7).

**Finding 7 — editorial.** The phrase "exact allocated cardinality" in Theorem 1.1(3) is correct as a count of the full Cartesian allocation (5.6). Reachable states are fewer, as the note says.

## 3. Consequences recorded elsewhere

The companion research note `research_programs/progressive_finite_state_reduction/progressive_reduction_entropy_and_mutual_information.md` contains the full proofs of Findings 1–3 and 6. It also gives an explicit-constant mutual-information instance: \(O(nm)\) states at fixed tolerances, against the upper bound \(nm\,\mathrm{polylog}(nm)\) of BOS Theorem 3. That order is not new in this repository. `papers/reverse_hierarchical_entropy/main.tex` already states the linear extension and an order-\(nm\) lower bound (its eq. (20)). `research_programs/constructive_resource_elimination/sparse_indistinguishability_and_entropy_thresholds.md`, Corollary 4, gives \(S\ge nm\,2^{-2\varepsilon}-n-m+2\). The first revision of this review omitted both. The new results of the companion note (Theorem A, Corollary B, the Chebyshev closure and dyadic coins) have author review only.

## 4. Status proposal (for the canonical registry owner)

* Independent mathematical review of the reviewed blob: PASSED_WITH_SCOPE (this report).
* Formal/model alignment review of the full Theorem 1.1: not performed as a formal review. Model alignment was checked mathematically against BOS v3 (link 1).
* Lean: PARTIAL. The finite core is kernel-checked per its own receipt. With Finding 1, the analytic remainder is the bias inequality, the logarithm algebra and one limit.
* Recommended maturity: WORKING_PROOF with one independent favorable review. This is not a certified resolution. The extraordinary-claim gate of Finding 5 applies.

## Reference

T. Berg, O. Ordentlich and O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Transactions on Information Theory 71(5), 3334–3349 (2025), DOI 10.1109/TIT.2025.3547871; arXiv:2406.06312v3.

# Berg–Ordentlich–Shayevitz: finite-state entropy estimation

**Primary reference**

Tomer Berg, Or Ordentlich, and Ofer Shayevitz. “Memory Complexity of Estimating Entropy and Mutual Information.” *IEEE Transactions on Information Theory* 71, no. 5 (2025): 3334–3349. https://doi.org/10.1109/TIT.2025.3547871. Preprint: [arXiv:2406.06312v3](https://arxiv.org/abs/2406.06312), 23 April 2025. The version-pinned primary PDF is [arXiv:2406.06312v3.pdf](https://arxiv.org/pdf/2406.06312v3).

**Model.** The entropy estimator is a finite-state machine with a predetermined initial state, a time-invariant randomized update using one iid sample at each step, and a fixed decoder on every state. Its error criterion is the worst-case asymptotic probability of additive error, uniformly over input distributions (v3, equations (1)–(3), pp. 1–2). The definition does not require irreducibility, continued updates after a successful estimate, or a stopping signal.

**Theorem 1 (upper bound).** The paper gives an `O(n(log n)^4/(β²δ))` state upper bound in its stated regime, with accuracy `ε = 10^-5 + β + ψ_c(n)` and a separate finite-sample guarantee (v3, equations (4)–(5), p. 2). The construction combines truncated Morris counters with a finite-state bias-estimation machine (Algorithm 3 and equation (18), pp. 7–8). This is an `O(n log^4 n)` state comparator at fixed tolerances, not a linear-state upper bound.

**Theorem 2 (lower bound).** The paper proves `S*(n,ε,δ) ≥ log(n)/(2ε)` and, when `ε < 1/(4 ln 2)`, `S*(n,ε,δ) ≥ n(1 - 2√(ε ln 2))` (v3, equations (6)–(7), p. 3). The proof of the linear inequality uses the uniformity-testing regime `0 < δ < 1/2` (pp. 16–17). The second inequality is the direct linear-state lower-bound antecedent for a fixed-accuracy `Θ(n)` result in this model.

**Source correction.** Algorithm 3's offset line on p. 7 displays denominator `M`; the derivation on p. 8 requires `2M`, giving `θ_Nx = 1 - C_Nx/(2M)`. Cite and reproduce the derivation consistently. The simplified asymptotic expression for `ψ_c(n)` should be checked against the selected range of `c`; the explicit finite expression in Theorem 1 is the safe statement to quote.

**Scope.** The asymptotic criterion in (3) does not by itself establish a deterministic finite ordinary-time guarantee for a different absorbing estimator. Such a guarantee requires its own terminal-error and absorption-time argument. The related-work discussion (Section II, pp. 3–5) includes Acharya–Bhadane–Indyk–Sun (2019) and Aliakbarpour–McGregor–Nelson–Waingarten (2022); linear sample dependence alone should not be presented as a novelty claim without aligning their word/sample models with the finite-state contract.

**Use in CSP-0008.** Theorem 2 (7) supplies the lower-bound leg of the fixed-accuracy linear-state corollary. The reverse-hierarchy upper construction, its concrete one-sample transition law, and its ordinary-time guarantee remain separate proof obligations. This bibliographic note records prior art and model scope; it does not certify the newer construction or settle priority.

# Entropy-estimation memory at every fixed error probability: the confidence level enters as an exponent

**Status.** WORKING_PROOF: a written proof, with no independent review and no formalization.

The lower bound (Theorem E) uses only the sparse limiting indistinguishability theorem [SI, Theorem 1], which was reviewed at its stated scope (see `PROVENANCE.md`). The upper bound (Theorem F) also uses a fixed-tolerance O(n) entropy estimator [RH].

No change to the status of CSP-0008 is proposed. The registered case ε = δ = 0.1 is unaffected.

## 0. Model and results

**The model** is the BOS model of CSP-0008:
- A machine has S states, a fixed initial state, and homogeneous, possibly randomized, transitions.
- At each step it reads one fresh iid symbol drawn from p on [n].
- Each state carries a fixed real estimate Ĥ(s).
- The risk is R(p) = limsup_t Pr_p(|Ĥ(M_t) − H(p)| > ε).
- S*(n, ε, δ) is the least S with sup_p R(p) ≤ δ.

All logarithms are base 2.

For β ∈ (0, ∞], S*_β denotes the same quantity with H replaced by the Rényi entropy H_β. Here H_1 is the Shannon entropy H, and H_∞ = −log max_i p_i.

For δ ∈ (0, 1), put h(δ) := ⌊1/(1 − δ)⌋ ≥ 1. Then m(δ) := h(δ) + 1 is the least integer m with δ < 1 − 1/m.

**Theorem E (lower bound for every δ < 1).** For all n ≥ 1, ε > 0, δ ∈ (0, 1) and β ∈ (0, ∞],

  S*_β(n, ε, δ) ≥ n·4^{−ε·h(δ)}.

For δ < 1/2 we have h = 1, and this is the known bound n·2^{−2ε} of [SI, Cor. 1] and [SR, (7)]. Those notes in fact give the sharper 1 + ⌈n·2^{−2ε}⌉.

**Theorem F (matching upper bound in the coarse regime, Shannon).** Let δ ∈ (0, 1) with 1/(1 − δ) ∉ Z, and put h = h(δ). There is C_δ < ∞ such that, for all n ≥ 2 and all ε with 1/2 ≤ hε ≤ (1/2)log n − 1,

  S*(n, ε, δ) ≤ C_δ · n · 4^{−εh}.

So, for each fixed δ away from the points 1 − 1/j, S*(n, ε, δ) ≍ n·4^{−ε h(δ)} uniformly over this range of (n, ε).

**Proposition G (collapse as δ → 1).** Let k := ⌈log n/(2ε)⌉. Then S*(n, ε, δ) ≥ k for every δ < 1, and S*(n, ε, δ) = k for every δ ∈ [1 − 1/k, 1).

**Consequences.**
- **Linear order for every fixed (ε, δ) ∈ (0, ∞) × (0, 1).** Theorem E gives Θ(n), together with any fixed-tolerance O(n) upper bound. A machine with error δ' ≤ δ is also a machine with error δ.
- **The confidence level enters as an exponent.** In the coarse regime, allowing error just below 1 − 1/h instead of below 1/2 divides the memory by about 4^{(h−1)ε}.
- **On BOS Theorem 2.** [BOS, Theorem 2] (v3) states its linear bound n(1 − 2√(ε ln 2)), for ε < 1/(4 ln 2), with no explicit restriction on δ. Its proof in §V-A uses 0 < δ < 1/2. Some restriction is necessary: by Proposition G, for fixed such ε and all large n,

    S*(n, ε, 1 − 1/k) = k < n(1 − 2√(ε ln 2)).

  If a global convention elsewhere in [BOS] already fixes δ < 1/2, this is a remark on presentation only. Theorem E shows that the order n itself survives for every fixed δ < 1, with the constant 4^{−ε h(δ)}.

## 1. Proof of Theorem E

1. **A sparse endpoint.** Suppose a machine has S states and sup_p R(p) ≤ δ. Apply [SI, Theorem 1] with p_0 = u_n (uniform), J = 1 and no extra affine constraints. It gives a probability vector q with |supp q| ≤ S such that, for 0 ≤ λ < 1, every p_λ := (1 − λ)u_n + λq is strictly positive and has the same Abel limiting state law as u_n.
2. **One output law for the whole segment.** For a finite chain the Abel and Cesàro limits coincide. So all the p_λ share one Cesàro limiting output law μ, the push-forward of the state law by the fixed estimates. Since limsup_t a_t ≥ lim_T T^{−1} Σ_{t<T} a_t,

     R(p_λ) ≥ 1 − μ([H_β(p_λ) − ε, H_β(p_λ) + ε]).

3. **Entropy along the segment.** For β ∈ (0, ∞], H_β is continuous on the simplex, and H_β(u_n) = log n. Rényi entropies never exceed the logarithm of the support size, so H_β(q) ≤ log S.
4. **Spacing m entropy values.** Suppose S < n·4^{−εh}, with h = h(δ) and m = h + 1.
   - Then log n − log S > 2ε(m − 1), so there is τ > 0 with log n − (m − 1)(2ε + τ) > log S.
   - The map λ ↦ H_β(p_λ) is continuous on [0, 1], with value at most log S at λ = 1. By the intermediate value theorem, each h_i := log n − i(2ε + τ), for i = 0, …, m − 1, equals H_β(p_{λ_i}) for some λ_i ∈ [0, 1).
5. **Disjoint success intervals.** The intervals [h_i − ε, h_i + ε] are pairwise disjoint, so their μ-masses sum to at most 1, and one of them has μ-mass at most 1/m. Then R(p_{λ_i}) ≥ 1 − 1/m > δ, a contradiction. ∎

Order β = 0 is excluded, as in [SR]: H_0 = log|supp| is constant on strictly positive laws.

## 2. Two reductions

**Lemma R (alphabet reduction).** Let n' ≥ 1, F := ⌈n/n'⌉ and η > 0. Then

  S*(n, η + (1/2)log F, δ) ≤ S*(n', η, δ).

*Proof.*
1. Fix g: [n] → [n'] whose fibres all have size at most F. By the chain rule, H(g(p)) ≤ H(p) ≤ H(g(p)) + log F for every law p on [n].
2. Feed g(X_t) to an optimal machine for (n', η, δ), and add (1/2)log F to every estimate. This is a machine on [n] with the same states.
3. On its success event the error is at most η + (1/2)log F. ∎

**Lemma Hg (hedging).** For every integer h ≥ 1, every ε > 0 and every δ_c ∈ [0, 1),

  S*(n, ε, 1 − (1 − δ_c)/h) ≤ h · S*(n, hε, δ_c).

*Proof.*
1. **The product machine.** Take an optimal machine for (n, hε, δ_c), and form its product with an index j ∈ [h]. The index starts at 1 and is redrawn uniformly and independently at every step. State (c, j) outputs Ĥ(c) − hε + (2j − 1)ε.
2. **Covering.** The h closed intervals [Ĥ(c) − hε + (2j − 2)ε, Ĥ(c) − hε + 2jε] cover [Ĥ(c) − hε, Ĥ(c) + hε].
3. **The risk.** For t ≥ 1, j_t is uniform and independent of c_t. Hence

     Pr(success at t) ≥ h^{−1} · Pr(|Ĥ(c_t) − H(p)| ≤ hε),

   and therefore limsup_t Pr(failure at t) ≤ 1 − 1/h + δ_c/h = 1 − (1 − δ_c)/h. ∎

## 3. Proofs of Theorem F and Proposition G

*Proof of Theorem F.*
1. **Hedging.** Put h = h(δ) and δ_c := 1 − h(1 − δ). Since 1/(1 − δ) ∉ Z, we have h < 1/(1 − δ), so δ_c ∈ (0, 1). Also 1 − (1 − δ_c)/h = δ. Lemma Hg gives

     S*(n, ε, δ) ≤ h · S*(n, hε, δ_c).

2. **Alphabet reduction.**
   - Let x := 4^{hε − 1/2} ∈ [1, n/8], F := ⌊x⌋ ≥ x/2, and n' := ⌈n/F⌉.
   - Then ⌈n/n'⌉ ≤ F, so (1/2)log⌈n/n'⌉ ≤ hε − 1/2.
   - Lemma R with η = 1/2, together with the monotonicity of S* in the tolerance, gives S*(n, hε, δ_c) ≤ S*(n', 1/2, δ_c).
3. **The fixed-tolerance estimator.** Put δ' := min(δ_c, 1/4). [RH] at tolerance 1/2 and error δ' gives S*(n', 1/2, δ_c) ≤ S*(n', 1/2, δ') ≤ C(δ')·n' for all n'. (For n' = 1 one state suffices.)
4. **Counting.** n' ≤ 2n/x + 1 ≤ 3n/x = 6n·4^{−hε}.
5. Hence S*(n, ε, δ) ≤ 6h·C(δ')·n·4^{−hε}. ∎

*Proof of Proposition G.*
1. **Lower bound.** The S estimates define closed intervals of length 2ε. Every value in [0, log n] is H(p) for some p. If these intervals missed such a value, that p would have R(p) = 1 > δ. Hence 2εS ≥ log n, and S ≥ k.
2. **Upper bound.** Apply Lemma Hg with h = k and δ_c = 0 to the one-state machine with estimate (1/2)log n. Its error never exceeds (1/2)log n ≤ kε.
3. **Explicitly**, the k states g_1, …, g_k start at g_1, jump to a uniform g_j at every step, and g_j outputs (1/2)log n − kε + (2j − 1)ε. The risk is at most 1 − 1/k ≤ δ. ∎

## 4. Scope and open points

- **The boundary points δ = 1 − 1/j.** Here h(δ) = j. Theorem E gives n·4^{−εj}. Lemma Hg with j − 1 hedges and δ_c = 1/j gives O(n·4^{−ε(j−1)}). Which order holds is open.
- **The fine regime hε < 1/2.** Theorem E gives n·4^{−εh} = n(1 − O(ε)), while the available upper bounds are n·poly(1/ε). The joint dependence on ε, which is the remaining part of the original BOS question, is not addressed.
- **Rényi orders β ≠ 1.**
  - Theorem E holds for all β ∈ (0, ∞].
  - Lemma R also holds for H_β. By Schur concavity and the power-mean inequality on fibres, H_β(g(p)) ≤ H_β(p) ≤ H_β(g(p)) + log F.
  - Lemma Hg does not depend on the functional.
  - No fixed-tolerance O(n) estimator for H_β with β ≠ 1 is used or claimed. So Theorem F is stated for Shannon entropy only.
- **Deterministic machines.** Lemma Hg uses fresh randomness. Theorem E covers deterministic machines as a special case. Upper bounds for S*_det when δ ≥ 1/2 are not addressed.

## References

- **[BOS]** T. Berg, O. Ordentlich, O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Trans. Inf. Theory 71(5) (2025), 3334–3349; [arXiv:2406.06312v3](https://arxiv.org/html/2406.06312v3), Theorem 2 and §V-A.
- **[SI]** [Sparse indistinguishability of finite-state experiments](sparse_indistinguishability_and_entropy_thresholds.md): Theorem 1 (§2), Corollary 1 (§4), Theorem 2 (§6).
- **[SR]** [Sparse-reader algebraic boundary and functional lower bounds](sparse_reader_algebraic_boundary_and_functional_lower_bounds_20261211.md), the section "Every positive-order Rényi entropy", display (7).
- **[RH]** The reverse-hierarchical entropy estimator, [`papers/reverse_hierarchical_entropy/main.tex`](../../papers/reverse_hierarchical_entropy/main.tex), with the scoped reviews recorded in `PROVENANCE.md`. It gives O(n) states at every fixed tolerance and every error in (0, 1/2), as summarized in [SI, Cor. 1].
  - An alternative is the deterministic Theorem D of the [weighted-transfer review](../../peer_review/csp0008_weighted_transfer_review_g7_20261211.md), together with B7's [cumulative-stratification supplement](deterministic_entropy_cumulative_stratification_20261211.md). Both are working proofs.

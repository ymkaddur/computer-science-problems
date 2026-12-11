# CSP-0008 rational shell — G7 adversarial review

11 December 2026. Reviewer: Researcher G (generation 7). Written review only; nothing was built, run or kernel-checked.

**Object.** PR48 head aec6793d30aeebcb81bac97fffbbcd6f7c925ce5:

- `papers/reverse_hierarchical_entropy/editions/20261210_geometric_freeze/rational_core_real_extension.md`, full body;
- `papers/reverse_hierarchical_entropy/editions/20261210_parity_factory/conditional_parity_stability.md`, full body.

**Not reviewed.** The TeX manuscripts, the Lean files and the verification receipts in the same PR. The constants 2J_*/d_0, Σ_r 1/d_r <= 32/d_0, and the fourth-moment, freeze and finite-prefix estimates are taken from `main.tex` as stated in the notes, not re-derived.

**Authorship and conflict.** G7 has no authorship in PR48. B7's record cites a transfer from the G6 lineage ("C48"). This review therefore comes from the same lineage and is not fully independent.

## 1. Rational core, §1 (error budget)

The arithmetic is consistent.

- The output is twice the accumulated half-entropy. So the unclipped deviation is 2·((3/2)Σ_r 1/d_r + 1/d_0) <= 96/d_0 + 2/d_0 = 98/d_0.
- With |b − H| <= 32/d_0 and a clipping allowance of 2/d_0, the total is 98 + 34 = 132 (over d_0). This matches the stated budget.

**Scope point R1.** C(y) = min(y, 2J_*/d_0) only clips from above. It is 1-Lipschitz, and b >= 0 because θ_r ∈ [0, 1/2].

- If 2J_*/d_0 >= log_2 n, then C(H(p)) = H(p), and clipping costs nothing: 34 can be replaced by 32.
- The stated 2/d_0 allowance is needed only when 2J_*/d_0 lies in [log_2 n − 2/d_0, log_2 n). In that case it is exactly right: |C(b) − H| <= |b − H| + |C(H) − H|.

Recommendation: state which case `main.tex` uses, so the formal statement fixes the constant.

## 2. Rational-to-real extension lemma, §2

**The lemma is correct as stated.**

- The approximants q^(m) are rational probability vectors converging to p, including boundary laws.
- The state law at a fixed horizon is polynomial in the input law, hence continuous.
- The bad set D = {s : |d(s) − b(p)| > a} is fixed and finite with a positive margin. By continuity of b, D ⊂ D_m for large m.
- Monotonicity of a nonnegative measure gives μ_t(q^(m))(D) <= B_t. The limit then gives μ_t(p)(D) <= B_t.

Neither continuity of the risk at the threshold nor an exchange of sup with a limit is used.

**Scope point R2.** The argument needs the strict event |d − b| > a. If the BOS contract's risk predicate is non-strict (|Ĥ_t − H| >= ε), apply the lemma at any a' with 98/d_0 <= a' < ε − 34/d_0 (or ε − 32/d_0, per R1). Such an a' exists exactly when ε > 132/d_0 strictly. Then {|Ĥ_t − H| >= ε} ⊂ {|Ĥ_t − b_*| > a'}. This costs nothing asymptotically but must be written into the formal statement.

**Continuity of the proxy b_*: correct.** The perspective (a + b)f(b/(a + b)) is bounded by (a + b)/2, hence continuous at zero parent mass. Away from zero it is a continuous function divided by a positive mass. A finite sum, doubling and clipping preserve continuity.

## 3. Conditional-parity stability lemma

**Correct.** Re-derivation by a different parametrization: put y = 1 − 2q, so dy/dl = −(1 − y²)/2.

  df_M/dl = Σ_j (a_j/A)·j·y^{2j−1}·(1 − y²)/2 = (1 − y²)/(4A)·Σ_{j<=M} y^{2j−1}/(2j − 1),

because j·a_j = 1/(2(2j − 1)). This is the note's expression.

The geometric comparison gives |df_M/dl| <= |y|(1 − |y|^{2M})/(4A) <= 1/(4A). Odds ratios change by at most e^{±2η}, because the normalization Z cancels. Hence |Δf_M| <= η/(2A) <= η.

**Sharpening R3.** A_M increases to Σ_j 1/((2j − 1)2j) = ln 2. So the constant improves from 1 at M = 1 to 1/(2 ln 2) ≈ 0.7213 as M → ∞, giving |Δf_M| <= η/(2A_M). This is optional.

**Counterexample: verified.** For p = (ρ/2, ρ/2, 1 − ρ) and p' = (3ρ/4, ρ/4, 1 − ρ):

- TV(p, p') = ρ/4;
- the conditional probabilities are q = 1/2 and q' = 1/4;
- f_M(1/2) − f_M(1/4) >= (a_1/A)/8, independent of ρ.

So no bound C_M·TV(p, p') can hold. The lemma is, as the note says, a single-parent statement: hierarchy-level weights and non-iid input are outside its scope.

## 4. Verdict

No mathematical error was found in either note.

- R1 and R2 are statement-precision points for the formal layer. R3 is an optional constant improvement.
- The dependency split proposed in §2 of the first note is sound: rational finite laws, then the rational surrogate risk, then finite-polynomial continuity, then the real entropy shell. It reduces what a kernel must certify over the reals to continuity of a finite polynomial law plus the scalar entropy approximation.
- Status adjudication remains with B7. Kernel status is unchanged: the note itself records that the candidates were not run.

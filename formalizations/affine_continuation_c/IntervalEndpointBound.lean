import Mathlib

/- Verified algebraic core of the interval lower bound (Lean 4.33.1).
   The reachability and invariant-cover extraction are not formalized here.
   No project-specific axioms or placeholders. -/

namespace ContinuationInformation

theorem endpoint_bound (l u prev a : ℝ)
    (hl : 0 < l) (ha : 0 < a)
    (h : ∀ δ : ℝ, 0 < δ → δ < a * l →
      u - a * (u-l) - δ ≤ prev) :
    u - prev ≤ a * (u-l) := by
  by_contra hn
  have hp : 0 < u - prev - a * (u-l) := by linarith
  let δ : ℝ := min (a*l/2) ((u-prev-a*(u-l))/2)
  have hal : 0 < a*l := mul_pos ha hl
  have hd : 0 < δ := by
    dsimp [δ]
    exact lt_min (by linarith) (by linarith)
  have hdlt : δ < a*l := by
    have hh : δ ≤ a*l/2 := min_le_left _ _
    linarith
  have hsmall : δ ≤ (u-prev-a*(u-l))/2 := min_le_right _ _
  have hx := h δ hd hdlt
  linarith

theorem chain_bound (u : ℕ → ℝ) (w a : ℝ) (n : ℕ)
    (h0 : u 0 ≤ w)
    (hstep : ∀ i : ℕ, u (i+1) ≤ u i + a*w) :
    u n ≤ w + (n : ℝ)*a*w := by
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    have h := hstep n
    push_cast
    linarith

theorem error_from_cover (w a : ℝ) (n : ℕ)
    (ha : 0 ≤ a)
    (h : 1 ≤ w + (n : ℝ)*a*w) :
    1 / (1 + (n : ℝ)*a) ≤ w := by
  have hn : 0 ≤ (n : ℝ) := Nat.cast_nonneg n
  have hd : 0 < 1+(n : ℝ)*a := by
    have hp := mul_nonneg hn ha
    linarith
  apply (div_le_iff₀ hd).mpr
  nlinarith

end ContinuationInformation

#print axioms ContinuationInformation.endpoint_bound
#print axioms ContinuationInformation.chain_bound
#print axioms ContinuationInformation.error_from_cover

import Mathlib

/-! Sharp scalar optimization underlying the exact-contrast,
approximate-total minimax formula. The weighted fiber duality
and all-histories interpretation are separate manuscript proofs. -/

namespace ContrastMass

theorem mass_gap_factorization (s t w : ℝ) :
    (s - t) * ((w + s ^ 2) * (w + t ^ 2)) -
      (w * (s ^ 2 - t ^ 2)) * (s + t) =
      (s - t) * (w - s * t) ^ 2 := by ring

theorem mass_ratio_bound (s t w : ℝ) (hst : t ≤ s)
    (hw : 0 < w) (hden : 0 < s + t) :
    w * (s ^ 2 - t ^ 2) / ((w + s ^ 2) * (w + t ^ 2)) ≤
      (s - t) / (s + t) := by
  have hp : 0 < (w + s ^ 2) * (w + t ^ 2) :=
    mul_pos (add_pos_of_pos_of_nonneg hw (sq_nonneg s))
      (add_pos_of_pos_of_nonneg hw (sq_nonneg t))
  apply (div_le_div_iff₀ hp hden).2
  have h := mass_gap_factorization s t w
  have hn := mul_nonneg (sub_nonneg.mpr hst) (sq_nonneg (w - s * t))
  linarith

theorem mass_ratio_attained (s t : ℝ) (hs : 0 < s) (ht : 0 < t) :
    (s * t) * (s ^ 2 - t ^ 2) /
      ((s * t + s ^ 2) * (s * t + t ^ 2)) = (s - t) / (s + t) := by
  have hp : 0 < (s * t + s ^ 2) * (s * t + t ^ 2) :=
    mul_pos (add_pos_of_pos_of_nonneg (mul_pos hs ht) (sq_nonneg s))
      (add_pos_of_pos_of_nonneg (mul_pos hs ht) (sq_nonneg t))
  apply (div_eq_div_iff (ne_of_gt hp) (ne_of_gt (add_pos hs ht))).2
  have h := mass_gap_factorization s t (s * t)
  simp at h
  linarith

#print axioms mass_gap_factorization
#print axioms mass_ratio_bound
#print axioms mass_ratio_attained

end ContrastMass

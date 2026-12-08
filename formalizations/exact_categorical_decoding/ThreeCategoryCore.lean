import Mathlib

/-! Sharp scalar threshold for the PARTITION reduction
and comparison of the two three-category radius formulas.
The finite game and complexity results are prose proofs. -/

namespace ExactCategorical

theorem fixed_four_gap (t : ℝ) (ht : 0 ≤ t) :
    1/3 - (4*t/(1+3*t)-t) = (3*t-1)^2/(3*(1+3*t)) := by
  have h : 0 < 1+3*t := by linarith
  field_simp [ne_of_gt h]
  ring

theorem fixed_four_equality (t : ℝ) (ht : 0 ≤ t) :
    4*t/(1+3*t)-t = 1/3 ↔ t = 1/3 := by
  have h := fixed_four_gap t ht
  have hd : 0 < 3*(1+3*t) := by positivity
  constructor
  · intro he
    rw [he,sub_self] at h
    have hz := (div_eq_zero_iff.mp h.symm).resolve_right (ne_of_gt hd)
    nlinarith
  · intro he
    rw [he]
    norm_num

theorem three_category_switch (G : ℝ) (hG : 1 < G) :
    (G-1)/(2*(G+1)) ≤ 2*(G-1)/(3*(G+2)) ↔ 2 ≤ G := by
  have ha : 0 < 2*(G+1) := by linarith
  have hb : 0 < 3*(G+2) := by linarith
  rw [div_le_div_iff₀ ha hb]
  constructor
  · intro h
    by_contra! hlt
    nlinarith [mul_pos (sub_pos.mpr hG) (sub_pos.mpr hlt)]
  · intro h
    nlinarith [mul_nonneg (sub_nonneg.mpr (le_of_lt hG)) (sub_nonneg.mpr h)]

/-- Constructive three-interval feasibility, independent
of a particular distribution or moment map. -/
theorem three_interval_fill (l₁ l₂ l₃ u₁ u₂ u₃ T : ℝ)
    (h₁ : l₁ ≤ u₁) (h₂ : l₂ ≤ u₂) (h₃ : l₃ ≤ u₃)
    (hl : l₁+l₂+l₃ ≤ T) (hu : T ≤ u₁+u₂+u₃) :
    ∃ a b c : ℝ, l₁ ≤ a ∧ a ≤ u₁ ∧ l₂ ≤ b ∧ b ≤ u₂ ∧
      l₃ ≤ c ∧ c ≤ u₃ ∧ a+b+c=T := by
  let a := min u₁ (T-l₂-l₃)
  have ha₁ : l₁ ≤ a := le_min h₁ (by linarith)
  have ha₂ : a ≤ u₁ := min_le_left _ _
  have ha₃ : a ≤ T-l₂-l₃ := min_le_right _ _
  have ha₄ : T-u₂-u₃ ≤ a := le_min (by linarith) (by linarith)
  let b := min u₂ (T-a-l₃)
  have hb₁ : l₂ ≤ b := le_min h₂ (by linarith)
  have hb₂ : b ≤ u₂ := min_le_left _ _
  have hb₃ : b ≤ T-a-l₃ := min_le_right _ _
  have hb₄ : T-a-u₃ ≤ b := le_min (by linarith) (by linarith)
  refine ⟨a,b,T-a-b,ha₁,ha₂,hb₁,hb₂,by linarith,by linarith,by ring⟩

#print axioms fixed_four_gap
#print axioms fixed_four_equality
#print axioms three_category_switch
#print axioms three_interval_fill
end ExactCategorical

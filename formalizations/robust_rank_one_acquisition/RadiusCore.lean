import Mathlib

/-! Exact scalar minimax relative decoder and finite cycle-centre
balance. These are components of the graph information theorem.
The shortest-path, LP duality and entire adaptive theorem are prose. -/
namespace RobustRankOne

theorem harmonic_error_lower (L U a : ℝ)
    (hL : 0 < L) (hU : L ≤ U) (e : ℝ)
    (h₁ : |a / L - 1| ≤ e) (h₂ : |a / U - 1| ≤ e) :
    (U-L)/(U+L) ≤ e := by
  have hp : 0 < U := lt_of_lt_of_le hL hU
  have hsum : 0 < U+L := by linarith
  have hl := (abs_le.mp h₁).2
  have hu := (abs_le.mp h₂).1
  have hla : a/L ≤ 1+e := by linarith
  have hua : 1-e ≤ a/U := by linarith
  have hA := (div_le_iff₀ hL).mp hla
  have hB := (le_div_iff₀ hp).mp hua
  apply (div_le_iff₀ hsum).2
  linarith

theorem harmonic_error_attains (L U x : ℝ)
    (hL : 0 < L) (hLU : L ≤ U) (hxL : L ≤ x) (hxU : x ≤ U) :
    |(2*L*U/(U+L))/x - 1| ≤ (U-L)/(U+L) := by
  have hx : 0 < x := lt_of_lt_of_le hL hxL
  have hu : 0 < U := lt_of_lt_of_le hx hxU
  have hs : 0 < U+L := by linarith
  rw [abs_le]
  constructor
  · have h : 2*L/(U+L) ≤ (2*L*U/(U+L))/x := by
      apply (le_div_iff₀ hx).2
      have hh := mul_le_mul_of_nonneg_left hxU (show 0 ≤ 2*L/(U+L) by positivity)
      calc
        2*L/(U+L)*x ≤ 2*L/(U+L)*U := hh
        _ = 2*L*U/(U+L) := by ring
    have hi : 2*L/(U+L) = 1-(U-L)/(U+L) := by
      field_simp [ne_of_gt hs]
      ring
    linarith
  · have h : (2*L*U/(U+L))/x ≤ 2*U/(U+L) := by
      apply (div_le_iff₀ hx).2
      have hh := mul_le_mul_of_nonneg_left hxL (show 0 ≤ 2*U/(U+L) by positivity)
      calc
        2*L*U/(U+L) = 2*U/(U+L)*L := by ring
        _ ≤ 2*U/(U+L)*x := hh
    have hi : 2*U/(U+L) = 1+(U-L)/(U+L) := by
      field_simp [ne_of_gt hs]
      ring
    linarith

theorem balanced_centre_lower {ι : Type*} [Fintype ι]
    (z c : ι → ℝ) (r : ℝ)
    (hz : ∑ i, z i = 0)
    (h : ∀ i, |z i-c i| ≤ r) :
    |∑ i, c i| ≤ (Fintype.card ι : ℝ)*r := by
  have he : ∑ i, (c i-z i) = ∑ i, c i := by
    rw [Finset.sum_sub_distrib,hz,sub_zero]
  rw [← he]
  calc
    |∑ i, (c i-z i)| ≤ ∑ i, |c i-z i| := by
      exact Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _ : ι, r := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_sub_comm]
      exact h i
    _ = _ := by simp

theorem balanced_centre_attains {ι : Type*} [Fintype ι] [Nonempty ι]
    (c : ι → ℝ) :
    ∃ z : ι → ℝ, (∑ i, z i = 0) ∧
      ∀ i, |z i-c i| = |∑ j, c j|/(Fintype.card ι : ℝ) := by
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by positivity
  let a := (∑ j, c j)/(Fintype.card ι : ℝ)
  refine ⟨fun i => c i-a, ?_, ?_⟩
  · simp only [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
    dsimp [a]
    field_simp [hn]
    ring
  · intro i
    have he : c i-a-c i = -a := by ring
    rw [he,abs_neg]
    dsimp [a]
    rw [abs_div,abs_of_nonneg (by positivity : 0 ≤ (Fintype.card ι : ℝ))]

#print axioms harmonic_error_lower
#print axioms harmonic_error_attains
#print axioms balanced_centre_lower
#print axioms balanced_centre_attains
end RobustRankOne

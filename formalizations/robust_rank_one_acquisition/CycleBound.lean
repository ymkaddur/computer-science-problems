import Mathlib

/-! Finite cycle-radius inequality: every arc has a realizable lower
endpoint, and all feasible differences sum to zero. This is the
upper-bound algebra in the graph circumference theorem. The graph
shortest-path feasibility and step-potential construction are in prose. -/

namespace RobustRankOne
open Finset

theorem cycle_lower_sum {ι : Type*} [Fintype ι] [DecidableEq ι]
    (a w z : ι → ℝ) (i : ι)
    (hz : ∑ j, z j = 0) (hi : z i = a i)
    (h : ∀ j, z j ≤ a j + w j) :
    -(∑ j, a j) ≤ (∑ j, w j) - w i := by
  have hh : ∀ j : ι, z j ≤ a j + (if j = i then 0 else w j) := by
    intro j
    by_cases hj : j = i
    · subst j
      simp [hi]
    · simpa [hj] using h j
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun j _ => hh j)
  rw [hz, Finset.sum_add_distrib] at hs
  have he : ∑ j, (if j = i then (0 : ℝ) else w j) = (∑ j, w j) - w i := by
    have hsplit : ∀ j : ι, (if j = i then 0 else w j) = w j - (if j = i then w i else 0) := by
      intro j
      by_cases hj : j = i
      · subst j
        simp
      · simp [hj]
    simp_rw [hsplit]
    rw [Finset.sum_sub_distrib]
    simp
  rw [he] at hs
  linarith

theorem uniform_cycle_radius {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (a z : ι → ℝ) (i : ι) (δ : ℝ)
    (hz : ∑ j, z j = 0) (hi : z i = a i)
    (h : ∀ j, z j ≤ a j + 2*δ) :
    -(∑ j, a j)/(Fintype.card ι : ℝ) ≤
      2*δ*(1-1/(Fintype.card ι : ℝ)) := by
  have hn : 0 < (Fintype.card ι : ℝ) := by positivity
  have hb := cycle_lower_sum a (fun _ => 2*δ) z i hz hi h
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hb
  apply (div_le_iff₀ hn).2
  have he : (2*δ*(1-1/(Fintype.card ι : ℝ)))*(Fintype.card ι : ℝ) =
      (Fintype.card ι : ℝ)*(2*δ)-2*δ := by
    field_simp [ne_of_gt hn]
  rw [he]
  exact hb

#print axioms cycle_lower_sum
#print axioms uniform_cycle_radius
end RobustRankOne

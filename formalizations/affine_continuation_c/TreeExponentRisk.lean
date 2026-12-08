import QuarticProbabilityAlgebraic
import Mathlib.Algebra.BigOperators.Fin

namespace ContinuationInformation

noncomputable def dualEightTest (k : Fin 8) : ℝ :=
  (if k.val = 0 then -333 else if k.val = 1 then -237
    else if k.val = 2 then -159 else if k.val = 3 then -104
    else if k.val = 4 then -63 else if k.val = 5 then -8
    else if k.val = 6 then 71 else 167) / 500

noncomputable def treeEightA (a c : ℝ) (k : Fin 8) : ℝ :=
  if k.val = 0 then 0 else if k.val = 1 then a+c/4
  else if k.val = 2 then 6*a+c/2 else if k.val = 3 then 15*a-c/4
  else if k.val = 4 then 20*a-c else if k.val = 5 then 15*a-c/4
  else if k.val = 6 then 6*a+c/2 else a+c/4

noncomputable def treeEightT (a c : ℝ) (k : Fin 8) : ℝ :=
  treeEightA a c k +
    (if k.val = 0 then a+c/4 else if k.val = 1 then 6*a+c/2
    else if k.val = 2 then 15*a-c/4 else if k.val = 3 then 20*a-c
    else if k.val = 4 then 15*a-c/4 else if k.val = 5 then 6*a+c/2
    else if k.val = 6 then a+c/4 else 0)

theorem eight_tree_dual_identity (a c : ℝ) :
    (∑ k : Fin 8, (2:ℝ)^k.val *
      (2*dualEightTest k*(treeEightA a c k-(2/3)*treeEightT a c k)-
      ((dualEightTest k)^2+1/34)*treeEightT a c k)) =
    (9242012*a+271471*c)/51000000 := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.val_zero, Fin.val_succ]
  norm_num [dualEightTest, treeEightA, treeEightT]
  ring

/-- All finite coefficient constraints from a symmetric quadratic tree
    denominator, followed by the exact joint root/exponent risk certificate.
    The Markov tree and rank arguments supplying these constraints remain
    external mathematical hypotheses. -/
theorem eight_tree_probability_lower {m : ℕ}
    (mass : Fin m → Fin 8 → ℝ) (h : Fin m → ℝ) (a c : ℝ)
    (ha : 0 < a) (hc : 0 ≤ c)
    (hn : ∀ i k, 0 ≤ mass i k)
    (ht : ∀ k, (∑ i, mass i k) = treeEightT a c k)
    (hm : ∀ k, (∑ i, h i*mass i k) = treeEightA a c k) :
    (1/34:ℝ)*(∑ k : Fin 8, (2:ℝ)^k.val*(∑ i, mass i k)) <
      ∑ k : Fin 8, (2:ℝ)^k.val*(∑ i, mass i k*(h i-2/3)^2) := by
  have hs : ∀ k : Fin 8,
      2*dualEightTest k*(treeEightA a c k-(2/3)*treeEightT a c k)-
        ((dualEightTest k)^2+1/34)*treeEightT a c k ≤
      (∑ i, mass i k*(h i-2/3)^2) - (1/34)*(∑ i, mass i k) := by
    intro k
    have hh : (∑ i, mass i k*(2*dualEightTest k*(h i-2/3)-
        (dualEightTest k)^2-1/34)) ≤
        ∑ i, mass i k*((h i-2/3)^2-1/34) := by
      apply Finset.sum_le_sum
      intro i hi
      apply mul_le_mul_of_nonneg_left _ (hn i k)
      nlinarith only [sq_nonneg (h i-2/3-dualEightTest k)]
    have hl : (∑ i, mass i k*(2*dualEightTest k*(h i-2/3)-
        (dualEightTest k)^2-1/34)) =
        2*dualEightTest k*((∑ i, h i*mass i k)-(2/3)*(∑ i, mass i k))-
        ((dualEightTest k)^2+1/34)*(∑ i, mass i k) := by
      simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    have hr : (∑ i, mass i k*((h i-2/3)^2-1/34)) =
        (∑ i, mass i k*(h i-2/3)^2)-(1/34)*(∑ i, mass i k) := by
      simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [hl,hr,ht k,hm k] at hh
    simpa only [ht k] using hh
  have hh := Finset.sum_le_sum (s := Finset.univ) (fun k _ =>
    mul_le_mul_of_nonneg_left (hs k) (pow_nonneg (by norm_num : (0:ℝ) ≤ 2) k.val))
  have hr : (∑ k : Fin 8, (2:ℝ)^k.val*
      ((∑ i, mass i k*(h i-2/3)^2)-(1/34)*(∑ i, mass i k))) =
      (∑ k : Fin 8, (2:ℝ)^k.val*(∑ i, mass i k*(h i-2/3)^2))-
      (1/34)*(∑ k : Fin 8, (2:ℝ)^k.val*(∑ i, mass i k)) := by
    simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro k hk
    ring
  -- Use the distributive identity without expanding the inner sums.
  have hd := eight_tree_dual_identity a c
  rw [hr] at hh
  rw [hd] at hh
  have hp : 0 < (9242012*a+271471*c)/51000000 := by linarith
  linarith

end ContinuationInformation
#print axioms ContinuationInformation.eight_tree_dual_identity
#print axioms ContinuationInformation.eight_tree_probability_lower

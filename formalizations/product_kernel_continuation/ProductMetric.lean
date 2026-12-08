import Mathlib

/-! Exact product-kernel incompatibility inequality, with attainment
at an endpoint. This certifies the finite product step of the metric
lemma, not the optimal partition or the algorithmic complexity result. -/

namespace ProductKernelContinuation

def coordinateWeight {A : Type*} [DecidableEq A] (t : ℝ) (x y : A) : ℝ :=
  if x = y then 1 else t

theorem coordinateWeight_pos {A : Type*} [DecidableEq A] (t : ℝ)
    (ht : 0 < t) (x y : A) : 0 < coordinateWeight t x y := by
  unfold coordinateWeight
  split <;> positivity

theorem coordinateWeight_triangle {A : Type*} [DecidableEq A]
    (t : ℝ) (ht : 0 ≤ t) (ht1 : t ≤ 1) (x y z : A) :
    coordinateWeight t x y * coordinateWeight t y z ≤ coordinateWeight t x z := by
  by_cases hxy : x = y
  · subst y
    simp [coordinateWeight]
  · by_cases hyz : y = z
    · subst z
      simp [coordinateWeight]
    · by_cases hxz : x = z
      · simp only [coordinateWeight, if_neg hxy, if_neg hyz, if_pos hxz]
        have h := mul_le_mul_of_nonneg_left ht1 ht
        linarith
      · simp only [coordinateWeight, if_neg hxy, if_neg hyz, if_neg hxz]
        have h := mul_le_mul_of_nonneg_left ht1 ht
        simpa using h

def productWeight {ι A : Type*} [Fintype ι] [DecidableEq A]
    (t : ι → ℝ) (x y : ι → A) : ℝ :=
  ∏ i, coordinateWeight (t i) (x i) (y i)

theorem productWeight_pos {ι A : Type*} [Fintype ι] [DecidableEq A]
    (t : ι → ℝ) (ht : ∀ i, 0 < t i) (x y : ι → A) :
    0 < productWeight t x y := by
  unfold productWeight
  exact Finset.prod_pos (fun i _ => coordinateWeight_pos (t i) (ht i) (x i) (y i))

theorem productWeight_diagonal {ι A : Type*} [Fintype ι] [DecidableEq A]
    (t : ι → ℝ) (x : ι → A) : productWeight t x x = 1 := by
  simp [productWeight, coordinateWeight]

theorem productWeight_triangle {ι A : Type*} [Fintype ι] [DecidableEq A]
    (t : ι → ℝ) (ht : ∀ i, 0 < t i) (ht1 : ∀ i, t i ≤ 1)
    (x y z : ι → A) :
    productWeight t x y * productWeight t y z ≤ productWeight t x z := by
  unfold productWeight
  rw [← Finset.prod_mul_distrib]
  apply Finset.prod_le_prod
  · intro i _
    exact mul_nonneg
      (le_of_lt (coordinateWeight_pos (t i) (ht i) (x i) (y i)))
      (le_of_lt (coordinateWeight_pos (t i) (ht i) (y i) (z i)))
  · intro i _
    exact coordinateWeight_triangle (t i) (le_of_lt (ht i)) (ht1 i) (x i) (y i) (z i)

/-- The ratio bound holds for every query x and is attained at x=y. -/
theorem productWeight_ratio_optimal {ι A : Type*} [Fintype ι] [DecidableEq A]
    (t : ι → ℝ) (ht : ∀ i, 0 < t i) (ht1 : ∀ i, t i ≤ 1)
    (y z : ι → A) :
    (∀ x, productWeight t x y / productWeight t x z ≤
      1 / productWeight t y z) ∧
    productWeight t y y / productWeight t y z = 1 / productWeight t y z := by
  constructor
  · intro x
    apply (div_le_div_iff₀ (productWeight_pos t ht x z) (productWeight_pos t ht y z)).2
    simpa using productWeight_triangle t ht ht1 x y z
  · rw [productWeight_diagonal]

#print axioms coordinateWeight_pos
#print axioms coordinateWeight_triangle
#print axioms productWeight_pos
#print axioms productWeight_diagonal
#print axioms productWeight_triangle
#print axioms productWeight_ratio_optimal
end ProductKernelContinuation

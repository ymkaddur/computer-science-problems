import Mathlib

/- Kernel-checked in Lean 4.33.1. Algebraic components, not the
   full normed-space theorem. No historical project imports. -/

theorem geometricMeanBound (a b c : ℝ) :
    c * (a + b)^2 ≤ (a^2 + c) * (b^2 + c) := by
  nlinarith [sq_nonneg (c - a*b)]

theorem twoProbeBound (u v x y r₀ r₁ e : ℝ)
    (hr : r₀ ≤ r₁)
    (h₀ : |u*x-v*y+(v-u)*r₀| ≤ 2*e*(u+v))
    (h₁ : |u*x-v*y+(v-u)*r₁| ≤ 2*e*(u+v)) :
    (r₁-r₀)*|u-v| ≤ 4*e*(u+v) := by
  have h₀' := abs_le.mp h₀
  have h₁' := abs_le.mp h₁
  calc
    (r₁-r₀)*|u-v| = |(r₁-r₀)*(u-v)| := by
      rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr hr)]
    _ ≤ 4*e*(u+v) := by
      apply abs_le.mpr
      constructor <;> nlinarith [h₀'.1, h₀'.2, h₁'.1, h₁'.2]

#print axioms geometricMeanBound
#print axioms twoProbeBound

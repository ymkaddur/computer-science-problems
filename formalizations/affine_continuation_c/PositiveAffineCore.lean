import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

namespace ContinuationInformation

/-- Two quadratic envelopes, applied to nonnegative coefficients of the
    degree-three intermediate probabilities. -/
theorem cubic_envelope (a b h : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (a+b)*h*(1-h) ≤ (a*h+b*(1-h))/2+(a+b)/16 := by
  have h₁ : 0 ≤ a * (h-1/4)^2 := mul_nonneg ha (sq_nonneg _)
  have h₂ : 0 ≤ b * (h-3/4)^2 := mul_nonneg hb (sq_nonneg _)
  nlinarith [h₁,h₂]

/-- The finite-sum core of the cubic midpoint lower bound, with explicit
    endpoint and midpoint constraints. The inputs are intermediate
    decoder coefficients after removing the endpoint decoder values. -/
theorem cubic_midpoint_bound {n : ℕ} (a b h : Fin n → ℝ)
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i)
    (hleft : (∑ i, a i*h i) ≤ 1)
    (hright : (∑ i, b i*(1-h i)) ≤ 1)
    (hmass : (∑ i, (a i+b i)) ≤ 8) :
    1/16 ≤ 1/4-(∑ i, (a i+b i)*h i*(1-h i))/8 := by
  have hsum : (∑ i, (a i+b i)*h i*(1-h i)) ≤
      ∑ i, ((a i*h i+b i*(1-h i))/2+(a i+b i)/16) :=
    Finset.sum_le_sum (fun i _ => cubic_envelope (a i) (b i) (h i) (ha i) (hb i))
  have heq : (∑ i, ((a i*h i+b i*(1-h i))/2+(a i+b i)/16)) =
      ((∑ i, a i*h i)+(∑ i, b i*(1-h i)))/2+(∑ i, (a i+b i))/16 := by
    simp only [div_eq_mul_inv, add_mul, Finset.sum_add_distrib, Finset.sum_mul]
  rw [heq] at hsum
  linarith

#print axioms cubic_envelope
#print axioms cubic_midpoint_bound
end ContinuationInformation

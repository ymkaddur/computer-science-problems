import Mathlib

/-! The finite-sum cost-rounding comparison used in the approximate
categorical separation oracle. The DP and regret argument remain in
the accompanying manuscript. -/

namespace CategoricalMinimax

open Finset

theorem rounded_cost_bounds {ι : Type*} [Fintype ι]
    (q a : ι → ℝ) (s : Finset ι) (τ : ℝ)
    (hlo : ∀ i, τ * a i ≤ q i)
    (hhi : ∀ i, q i ≤ τ * a i + τ) :
    τ * (∑ i ∈ s, a i) ≤ ∑ i ∈ s, q i ∧
    (∑ i ∈ s, q i) ≤ τ * (∑ i ∈ s, a i) + (s.card : ℝ) * τ := by
  constructor
  · rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => hlo i
  · calc
      (∑ i ∈ s, q i) ≤ ∑ i ∈ s, (τ * a i + τ) :=
        Finset.sum_le_sum fun i _ => hhi i
      _ = τ * (∑ i ∈ s, a i) + (s.card : ℝ) * τ := by
        rw [Finset.sum_add_distrib, Finset.mul_sum]
        simp

theorem rounded_objective_loss (f : ℝ → ℝ)
    (hf : Monotone f) (w₀ w₁ q₀ q₁ ε : ℝ)
    (hw : w₀ ≤ w₁) (hq : q₁ ≤ q₀ + ε) :
    f w₀ - q₀ - ε ≤ f w₁ - q₁ := by
  have hh := hf hw
  linarith

theorem ratio_threshold (U L T r : ℝ) (h : 0 < U + L - T) :
    r ≤ U / (U+L-T) ↔ r*L ≤ (1-r)*U+r*T := by
  rw [le_div_iff₀ h]
  constructor <;> intro hh <;> nlinarith only [hh]

#print axioms rounded_cost_bounds
#print axioms rounded_objective_loss
#print axioms ratio_threshold
end CategoricalMinimax

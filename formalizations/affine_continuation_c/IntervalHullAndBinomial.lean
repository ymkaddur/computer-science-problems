import Mathlib

namespace ContinuationInformation

/-- A nonnegative affine map sending all points of a nonempty set into a
bounded set sends its closed interval hull into the target interval hull. -/
theorem interval_hull_image (X Y : Set ℝ) (hx : X.Nonempty)
    (hly : BddBelow Y) (huy : BddAbove Y) (s b : ℝ) (hs : 0 ≤ s)
    (hm : ∀ x ∈ X, s*x+b ∈ Y) :
    ∀ x ∈ Set.Icc (sInf X) (sSup X), s*x+b ∈ Set.Icc (sInf Y) (sSup Y) := by
  intro x hxi
  rcases eq_or_lt_of_le hs with he | hp
  · obtain ⟨x₀, hx₀⟩ := hx
    have hh := hm x₀ hx₀
    rw [← he] at hh ⊢
    simp only [zero_mul, zero_add] at hh ⊢
    exact ⟨csInf_le hly hh, le_csSup huy hh⟩
  · have hlo : (sInf Y-b)/s ≤ sInf X :=
      le_csInf hx (fun y hy => (div_le_iff₀ hp).mpr (by
        have h := csInf_le hly (hm y hy)
        linarith))
    have hhi : sSup X ≤ (sSup Y-b)/s :=
      csSup_le hx (fun y hy => (le_div_iff₀ hp).mpr (by
        have h := le_csSup huy (hm y hy)
        linarith))
    have h₁ := (div_le_iff₀ hp).mp (le_trans hlo hxi.1)
    have h₂ := (le_div_iff₀ hp).mp (le_trans hxi.2 hhi)
    exact ⟨by linarith, by linarith⟩

theorem interval_hull_width (X : Set ℝ) (hx : X.Nonempty)
    (c e : ℝ) (h : ∀ x ∈ X, c-e ≤ x ∧ x ≤ c+e) :
    sSup X - sInf X ≤ 2*e := by
  have hl := le_csInf hx (fun x hx' => (h x hx').1)
  have hu := csSup_le hx (fun x hx' => (h x hx').2)
  linarith

/-- The probability-generating polynomial of a single transported bit. -/
theorem bernoulli_transport (x z t u : ℝ) :
    (1-x)*(1-t*z+t*z*u)+x*(t*(1-z)+(1-t+t*z)*u) =
    1-((1-t)*x+t*z)+((1-t)*x+t*z)*u := by
  ring

/-- Exact finite generating-function identity for binomial count transport.
This is the algebraic core, not a formalization of arbitrary random processes. -/
theorem binomial_transport_pgf (n : ℕ) (x z t u : ℝ) :
    (∑ k ∈ Finset.range (n+1), (Nat.choose n k : ℝ) *
      (x*(t*(1-z)+(1-t+t*z)*u))^k *
      ((1-x)*(1-t*z+t*z*u))^(n-k)) =
    (1-((1-t)*x+t*z)+((1-t)*x+t*z)*u)^n := by
  classical
  rw [← bernoulli_transport x z t u]
  rw [add_comm ((1-x)*(1-t*z+t*z*u)) (x*(t*(1-z)+(1-t+t*z)*u))]
  rw [add_pow]
  apply Finset.sum_congr rfl
  intro k hk
  ring

#print axioms interval_hull_image
#print axioms interval_hull_width
#print axioms bernoulli_transport
#print axioms binomial_transport_pgf
end ContinuationInformation

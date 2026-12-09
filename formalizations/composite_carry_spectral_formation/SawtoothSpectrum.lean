import Mathlib

/-! Algebraic components of the finite spectral carry construction. -/
namespace CarrySpectrum
open Finset

theorem geometric_telescoping {K : Type*} [CommRing K] (z : K) (n : ℕ) :
    (1-z) * (∑ i ∈ range n, z^i) = 1-z^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih, pow_succ]
    ring

theorem weighted_geometric {K : Type*} [CommRing K] (z : K) (n : ℕ) :
    (1-z) * (∑ i ∈ range n, (i : K)*z^i) =
      (∑ i ∈ range n, z^i) - 1 - ((n : K)-1)*z^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih, sum_range_succ, pow_succ, Nat.cast_succ]
    ring

theorem sawtooth_coefficient {K : Type*} [Field K] (z : K) (n : ℕ)
    (hz : z ≠ 1) (hn : z^n = 1) :
    (∑ i ∈ range n, (i : K)*z^i) = -(n : K)/(1-z) := by
  have hne : 1-z ≠ 0 := sub_ne_zero.mpr (Ne.symm hz)
  have hg := geometric_telescoping z n
  rw [hn, sub_self] at hg
  have hs : (∑ i ∈ range n, z^i) = 0 :=
    (mul_eq_zero.mp hg).resolve_left hne
  have hw := weighted_geometric z n
  rw [hs, hn] at hw
  apply (eq_div_iff hne).mpr
  rw [mul_comm]
  linear_combination hw

theorem period_forces_coefficient_zero {H K : Type*}
    [AddCommGroup H] [Fintype H] [Field K]
    (f χ : H → K) (d : H)
    (hp : ∀ x, f (x+d) = f x)
    (hc : ∀ x, χ (x+d) = χ x * χ d)
    (hn : χ d ≠ 1) :
    (∑ x : H, f x * χ x) = 0 := by
  have he := Equiv.sum_comp (Equiv.addRight d) (fun x => f x * χ x)
  change (∑ x : H, f (x+d) * χ (x+d)) = _ at he
  simp only [hp, hc, ← mul_assoc, ← Finset.sum_mul] at he
  have hz : (∑ x : H, f x * χ x) * (χ d-1) = 0 := by
    rw [mul_sub, mul_one, he, sub_self]
  exact (mul_eq_zero.mp hz).resolve_right (sub_ne_zero.mpr hn)

#print axioms geometric_telescoping
#print axioms weighted_geometric
#print axioms sawtooth_coefficient
#print axioms period_forces_coefficient_zero
end CarrySpectrum

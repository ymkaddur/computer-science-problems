import Mathlib

namespace WidthDecoder
open Finset

theorem width_payoff_additive {ι : Type*} (s : Finset ι) (u d q : ι → ℚ) (L : ℚ) :
    (∑ i ∈ s,u i)/(L+∑ i ∈ s,d i) - ∑ i ∈ s,q i =
      ∑ i ∈ s,(u i/(L+∑ j ∈ s,d j)-q i) := by
  rw [sum_sub_distrib, sum_div]

theorem fractional_violation_iff (G w q r : ℚ) (h : 0 < 1+(G-1)*w) :
    G*w/(1+(G-1)*w)-q > r ↔
      G*w-(r+q)*(1+(G-1)*w) > 0 := by
  constructor
  · intro hh
    have hh' : r+q < G*w/(1+(G-1)*w) := by linarith
    have hh'' := (lt_div_iff₀ h).mp hh'
    linarith
  · intro hh
    have hh' : (r+q)*(1+(G-1)*w) < G*w := by linarith
    have hh'' := (lt_div_iff₀ h).mpr hh'
    linarith

set_option maxHeartbeats 800000 in
theorem top_sum_upper {ι : Type*} [Fintype ι] [DecidableEq ι]
    (T : Finset ι) (a s : ι → ℚ) (θ : ℚ)
    (hs : ∀ i, 0 ≤ s i) (ha : ∀ i, a i ≤ θ+s i) :
    (∑ i ∈ T,a i) ≤ (T.card : ℚ)*θ + ∑ i : ι,s i := by
  have hsub : (∑ i ∈ T,s i) ≤ ∑ i : ι,s i := by
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ T) (fun i _ _ => hs i)
  calc
    (∑ i ∈ T,a i) ≤ ∑ i ∈ T,(θ+s i) := sum_le_sum (fun i _ => ha i)
    _ = (T.card : ℚ)*θ + ∑ i ∈ T,s i := by simp [sum_add_distrib, nsmul_eq_mul]
    _ ≤ _ := by linarith only [hsub]

theorem top_sum_attainment {ι : Type*} [Fintype ι] [DecidableEq ι]
    (T : Finset ι) (a : ι → ℚ) (θ : ℚ)
    (hi : ∀ i ∈ T, θ ≤ a i) (ho : ∀ i ∉ T, a i ≤ θ) :
    (∑ i ∈ T,a i) = (T.card : ℚ)*θ + ∑ i : ι,max 0 (a i-θ) := by
  have hzero : (∑ i : ι,max 0 (a i-θ)) = ∑ i ∈ T,max 0 (a i-θ) := by
    symm
    apply sum_subset (subset_univ T)
    intro i _ hn
    exact max_eq_left (sub_nonpos.mpr (ho i hn))
  rw [hzero]
  have hc : (T.card : ℚ)*θ = ∑ _i ∈ T,θ := by simp [nsmul_eq_mul]
  rw [hc, ← sum_add_distrib]
  apply sum_congr rfl
  intro i hm
  rw [max_eq_right (sub_nonneg.mpr (hi i hm))]
  ring

theorem path_potential_sound (h c : ℕ → ℚ) (n : ℕ)
    (hs : ∀ i < n,h (i+1) ≤ h i+c i) :
    h n ≤ h 0 + ∑ i ∈ range n,c i := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ]
    have hn := ih (fun i hi => hs i (Nat.lt_succ_of_lt hi))
    have hh := hs n (Nat.lt_succ_self n)
    linarith

#print axioms width_payoff_additive
#print axioms fractional_violation_iff
#print axioms top_sum_upper
#print axioms top_sum_attainment
#print axioms path_potential_sound
end WidthDecoder

import Mathlib

/-! Working component declarations for the product-kernel note.
These scalar statements do not formalize the full tensor transform
or its resource counts, nor the entire minimax and continuation results. -/

namespace ProductKernelContinuation

theorem butterfly_inverse_left (u v t : ℝ) :
    (u+t*v)-t*(t*u+v) = (1-t^2)*u := by ring

theorem butterfly_inverse_right (u v t : ℝ) :
    (t*u+v)-t*(u+t*v) = (1-t^2)*v := by ring

theorem two_probe_difference (D P b : ℝ) :
    (P+b)/(D+b)-P/(D+b) = b/(D+b) := by
  rw [← sub_div]
  congr 1
  ring

theorem probe_denominator_injective (D E b : ℝ)
    (hD : 0 ≤ D) (hE : 0 ≤ E) (hb : 0 < b)
    (h : b/(D+b) = b/(E+b)) : D = E := by
  have hd : 0 < D+b := by linarith
  have he : 0 < E+b := by linarith
  have hc := (div_eq_div_iff (ne_of_gt hd) (ne_of_gt he)).mp h
  have hz : b*(D-E) = 0 := by linarith
  rcases mul_eq_zero.mp hz with hzero | hzero
  · exact (ne_of_gt hb hzero).elim
  · linarith

theorem ratio_lower (a P Q T U : ℝ)
    (ha : 0 ≤ a) (hP : 0 ≤ P) (hQ : 0 ≤ Q)
    (hT : a*P ≤ T) (hU : U ≤ Q)
    (hden : 0 < a*P+Q) (hden' : 0 < T+U) :
    a*P/(a*P+Q) ≤ T/(T+U) := by
  apply (div_le_div_iff₀ hden hden').2
  have h1 := mul_le_mul_of_nonneg_left hU (mul_nonneg ha hP)
  have h2 := mul_le_mul_of_nonneg_right hT hQ
  linarith

theorem ratio_upper (a P Q T U : ℝ)
    (ha : 0 ≤ a) (hP : 0 ≤ P) (hQ : 0 ≤ Q)
    (hT : T ≤ P) (hU : a*Q ≤ U)
    (hden : 0 < T+U) (hden' : 0 < P+a*Q) :
    T/(T+U) ≤ P/(P+a*Q) := by
  apply (div_le_div_iff₀ hden hden').2
  have h1 := mul_le_mul_of_nonneg_right hT (mul_nonneg ha hQ)
  have h2 := mul_le_mul_of_nonneg_left hU hP
  linarith

theorem endpoint_width_core (a p : ℝ)
    (ha : 0 ≤ a) (ha1 : a ≤ 1) :
    (1+a)*(1-a^2)*p*(1-p) ≤
      (1-a)*(p+a*(1-p))*(a*p+1-p) := by
  have hn : 0 ≤ (1-a)*a*(2*p-1)^2 :=
    mul_nonneg (mul_nonneg (sub_nonneg.mpr ha1) ha) (sq_nonneg _)
  have hid :
      (1-a)*(p+a*(1-p))*(a*p+1-p) -
        (1+a)*(1-a^2)*p*(1-p) =
          (1-a)*a*(2*p-1)^2 := by ring
  linarith

theorem plugin_error_core (s p : ℝ) (hs : s ≤ 1) :
    (1+s)*(1-s^2)*p*(1-p) ≤
      (1-s)*(s^2*p+1-p) := by
  have hn : 0 ≤ (1-s)*(1-(1+s)*p)^2 :=
    mul_nonneg (sub_nonneg.mpr hs) (sq_nonneg _)
  have hid :
      (1-s)*(s^2*p+1-p) -
      (1+s)*(1-s^2)*p*(1-p) =
        (1-s)*(1-(1+s)*p)^2 := by ring
  linarith

theorem midpoint_minimax_upper (l u x : ℝ) (hl : l ≤ x) (hu : x ≤ u) :
    |x-(l+u)/2| ≤ (u-l)/2 := by
  rw [abs_le]
  constructor <;> linarith

theorem midpoint_minimax_lower (l u z : ℝ) :
    (u-l)/2 ≤ max |z-l| |z-u| := by
  have h1 : z-l ≤ max |z-l| |z-u| :=
    (le_abs_self _).trans (le_max_left _ _)
  have h2 : u-z ≤ max |z-l| |z-u| := by
    calc
      u-z = -(z-u) := by ring
      _ ≤ |z-u| := neg_le_abs _
      _ ≤ max |z-l| |z-u| := le_max_right _ _
  linarith

#print axioms butterfly_inverse_left
#print axioms butterfly_inverse_right
#print axioms two_probe_difference
#print axioms probe_denominator_injective
#print axioms ratio_lower
#print axioms ratio_upper
#print axioms endpoint_width_core
#print axioms plugin_error_core
#print axioms midpoint_minimax_upper
#print axioms midpoint_minimax_lower
end ProductKernelContinuation

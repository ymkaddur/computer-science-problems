import Mathlib

/-! Working formalization of the exact collision lower bound and
the normalized-reader interval upper bound. These declarations
do not assert the full distance-to-subspace duality theorem. -/

namespace RelativeRankSketches

theorem swapped_mass_lower (P Q z eps : ℝ)
    (hden : 0 < P+Q)
    (h1 : |z-P/(P+Q)| ≤ eps)
    (h2 : |z-Q/(P+Q)| ≤ eps) :
    |P-Q|/(P+Q) ≤ 2*eps := by
  have ha : |P/(P+Q)-Q/(P+Q)| ≤ 2*eps := by
    calc
      |P/(P+Q)-Q/(P+Q)| =
          |(P/(P+Q)-z)+(z-Q/(P+Q))| := by ring_nf
      _ ≤ |P/(P+Q)-z|+|z-Q/(P+Q)| := abs_add_le _ _
      _ ≤ 2*eps := by
        rw [abs_sub_comm (P/(P+Q)) z]
        linarith
  rwa [← sub_div, abs_div, abs_of_pos hden] at ha

theorem joint_fiber_identity (a b c d P Q : ℝ) :
    (a+P)*(c+d+P+Q)-(c+P)*(a+b+P+Q) =
      a*d-b*c+(d-b)*P+(a-c)*Q := by ring

/-- After an exact relative sandwich, this bound is enough
    to obtain the sharp uniform width of the decoder interval. -/
theorem sandwich_width (a p : ℝ) (ha : 0 < a) (ha1 : a ≤ 1)
    (hp : 0 ≤ p) (hp1 : p ≤ 1) :
    p/(p+a*(1-p)) - a*p/(a*p+1-p) ≤ (1-a)/(1+a) := by
  have hd1 : 0 < p+a*(1-p) := by
    by_cases h : p = 0
    · simp [h, ha]
    · have hpos : 0 < p := lt_of_le_of_ne hp (Ne.symm h)
      nlinarith [mul_nonneg (le_of_lt ha) (sub_nonneg.mpr hp1)]
  have hd2 : 0 < a*p+1-p := by
    by_cases h : p = 1
    · simp [h, ha]
    · have hpos : 0 < 1-p := sub_pos.mpr (lt_of_le_of_ne hp1 h)
      nlinarith [mul_nonneg (le_of_lt ha) hp]
  have hd3 : 0 < 1+a := by linarith
  have hnon : 0 ≤ (1-a)*a*(2*p-1)^2 :=
    mul_nonneg (mul_nonneg (sub_nonneg.mpr ha1) (le_of_lt ha)) (sq_nonneg _)
  have heq :
      (1-a)*(p+a*(1-p))*(a*p+1-p) -
        (1+a)*(p*(a*p+1-p)-a*p*(p+a*(1-p))) =
      (1-a)*a*(2*p-1)^2 := by ring
  rw [div_sub_div _ _ (ne_of_gt hd1) (ne_of_gt hd2)]
  apply (div_le_div_iff₀ (mul_pos hd1 hd2) hd3).2
  nlinarith

theorem relative_width_identity (d : ℝ) (hd : 0 ≤ d) (hd1 : d < 1) :
    (1-(1-d)/(1+d))/(1+(1-d)/(1+d)) = d := by
  have h : 1+d ≠ 0 := by linarith
  have hn : 1+(1-d)/(1+d) ≠ 0 := by
    have hp : 0 < (1-d)/(1+d) := div_pos (by linarith) (by linarith)
    linarith
  field_simp [h, hn]
  ring

#print axioms swapped_mass_lower
#print axioms joint_fiber_identity
#print axioms sandwich_width
#print axioms relative_width_identity
end RelativeRankSketches

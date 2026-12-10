import Init

/-!
# Exact finite-horizon selection over the kernel rational field

The rational floor is used to select an integer strictly above the revised
finite-reader threshold. This proves the Archimedean selection for `Rat`;
it is deliberately not described as an `Real` instantiation.
-/

namespace Scientific.Inference.FinitePacketRatHorizon

def horizonBound (T0 T1 D0 D1 δ : Rat) : Rat :=
  2 * (T0 + T1 + D0 + D1) / (1 - 2 * δ)

theorem exists_integer_horizon
    (T0 T1 D0 D1 δ : Rat)
    (hT0 : 0 ≤ T0) (hT1 : 0 ≤ T1)
    (hD0 : 0 ≤ D0) (hD1 : 0 ≤ D1)
    (_hδ : 0 ≤ δ) (hδlt : 2 * δ < 1) :
    ∃ H : Int, 0 < H ∧ horizonBound T0 T1 D0 D1 δ < (H : Rat) := by
  have hden : 0 < 1 - 2 * δ :=
    (Rat.lt_iff_sub_pos (2 * δ) 1).mp hδlt
  have hsum : 0 ≤ T0 + T1 + D0 + D1 := by
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg hT0 hT1) hD0) hD1
  have hnum : 0 ≤ 2 * (T0 + T1 + D0 + D1) :=
    Rat.mul_nonneg (Rat.le_of_lt (by decide : (0 : Rat) < 2)) hsum
  have hbound : 0 ≤ horizonBound T0 T1 D0 D1 δ := by
    unfold horizonBound
    change 0 ≤ 2 * (T0 + T1 + D0 + D1) * (1 - 2 * δ)⁻¹
    exact Rat.mul_nonneg hnum (Rat.le_of_lt (Rat.inv_pos.mpr hden))
  let H : Int := (horizonBound T0 T1 D0 D1 δ).floor + 1
  refine ⟨H, ?_, ?_⟩
  · have hfloor : 0 ≤ (horizonBound T0 T1 D0 D1 δ).floor :=
      (Rat.le_floor_iff).2 hbound
    dsimp [H]
    omega
  · dsimp [H]
    exact Rat.lt_floor_add_one (horizonBound T0 T1 D0 D1 δ)

theorem exists_integer_horizon_expanded
    (T0 T1 D0 D1 δ : Rat)
    (hT0 : 0 ≤ T0) (hT1 : 0 ≤ T1)
    (hD0 : 0 ≤ D0) (hD1 : 0 ≤ D1)
    (_hδ : 0 ≤ δ) (hδlt : 2 * δ < 1) :
    ∃ H : Int, 0 < H ∧
      2 * (T0 + T1 + D0 + D1) / (1 - 2 * δ) < (H : Rat) := by
  simpa [horizonBound] using
    exists_integer_horizon T0 T1 D0 D1 δ hT0 hT1 hD0 hD1 _hδ hδlt

end Scientific.Inference.FinitePacketRatHorizon

#print axioms Scientific.Inference.FinitePacketRatHorizon.exists_integer_horizon
#print axioms Scientific.Inference.FinitePacketRatHorizon.exists_integer_horizon_expanded

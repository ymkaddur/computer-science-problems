import Init
import Scientific.Inference.FinitePacketRatHorizon
import Scientific.Inference.FinitePacketRatReader

/-!
# Rational finite-horizon selection composed with the reader contradiction

The exact integer threshold is converted into the reader's large-horizon
inequality using a half-gap margin. The remaining mean-decision bounds are
explicit premises; this theorem does not prove the entropy or affine-packet
parts that supply them.
-/

namespace Scientific.Inference.FinitePacketRatFiniteReader

open Scientific.Inference.FinitePacketRatHorizon
open Scientific.Inference.FinitePacketRatReader

theorem selected_horizon_reader_contradiction
    (T0 T1 D0 D1 δ ζ a b : Rat)
    (hT0 : 0 ≤ T0) (hT1 : 0 ≤ T1)
    (hD0 : 0 ≤ D0) (hD1 : 0 ≤ D1)
    (hδ : 0 ≤ δ) (hδlt : 2 * δ < 1)
    (hmargin : 1 - 2 * δ - 2 * ζ = (1 - 2 * δ) / 2)
    (hlower : ∀ H : Rat, 0 < H →
      1 - 2 * δ - 2 * ζ - (T0 + T1) / H ≤ a - b)
    (hupper : ∀ H : Rat, 0 < H → a - b ≤ (D0 + D1) / H) :
    False := by
  obtain ⟨H, hHint, hBound⟩ :=
    exists_integer_horizon T0 T1 D0 D1 δ hT0 hT1 hD0 hD1 hδ hδlt
  let Hrat : Rat := (H : Rat)
  have hH : 0 < Hrat := (Rat.intCast_pos).2 hHint
  let gap : Rat := 1 - 2 * δ
  let total : Rat := T0 + T1 + D0 + D1
  have hgap : 0 < gap := (Rat.lt_iff_sub_pos (2 * δ) 1).mp hδlt
  have hgapNe : gap ≠ 0 := by
    intro hz
    rw [hz] at hgap
    exact (Rat.lt_irrefl (a := (0 : Rat))) hgap
  have hmul : 2 * total < Hrat * gap := by
    calc
      2 * total = (2 * total / gap) * gap :=
        (Rat.div_mul_cancel hgapNe).symm
      _ < Hrat * gap := Rat.mul_lt_mul_of_pos_right hBound hgap
  have htwoPos : 0 < (2 : Rat) := by decide
  have htwoNe : (2 : Rat) ≠ 0 := by decide
  have hinvTwoPos : 0 < (2 : Rat)⁻¹ := Rat.inv_pos.mpr htwoPos
  have hmulHalf := Rat.mul_lt_mul_of_pos_right hmul hinvTwoPos
  have hleft : (2 * total) * (2 : Rat)⁻¹ = total := by
    calc
      (2 * total) * (2 : Rat)⁻¹ =
          (2 * (2 : Rat)⁻¹) * total := by
            calc
              (2 * total) * (2 : Rat)⁻¹ = 2 * (total * (2 : Rat)⁻¹) :=
                Rat.mul_assoc _ _ _
              _ = 2 * ((2 : Rat)⁻¹ * total) :=
                congrArg (fun t => (2 : Rat) * t) (Rat.mul_comm total (2 : Rat)⁻¹)
              _ = (2 * (2 : Rat)⁻¹) * total := (Rat.mul_assoc _ _ _).symm
      _ = 1 * total := by
        exact congrArg (fun t => t * total) (Rat.mul_inv_cancel 2 htwoNe)
      _ = total := Rat.one_mul _
  have hright : (Hrat * gap) * (2 : Rat)⁻¹ = Hrat * (gap / 2) := by
    change (Hrat * gap) * (2 : Rat)⁻¹ = Hrat * (gap * (2 : Rat)⁻¹)
    exact Rat.mul_assoc _ _ _
  have hhalf : total < Hrat * (gap / 2) := by
    calc
      total = (2 * total) * (2 : Rat)⁻¹ := hleft.symm
      _ < (Hrat * gap) * (2 : Rat)⁻¹ := hmulHalf
      _ = Hrat * (gap / 2) := hright
  have hlarge : (T0 + T1) + (D0 + D1) < Hrat * (1 - 2 * δ - 2 * ζ) := by
    calc
      (T0 + T1) + (D0 + D1) = total := by
        simp [total, Rat.add_assoc]
      _ < Hrat * (gap / 2) := hhalf
      _ = Hrat * (1 - 2 * δ - 2 * ζ) := by
        exact congrArg (fun t => Hrat * t) hmargin.symm
  exact finite_horizon_reader_contradiction a b δ ζ (T0 + T1) (D0 + D1)
    Hrat hH (hlower Hrat hH) (hupper Hrat hH) hlarge

end Scientific.Inference.FinitePacketRatFiniteReader

#print axioms Scientific.Inference.FinitePacketRatFiniteReader.selected_horizon_reader_contradiction

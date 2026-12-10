import Init

/-!
# Rational finite-horizon reader contradiction

The final scalar comparison in the finite-packet reader argument is formalized
over the kernel-provided rational ordered field. This is the algebraic
contradiction conditional on an already selected positive horizon; it does
not prove the real Archimedean selection or the entropy-separated pair.
-/

namespace Scientific.Inference.FinitePacketRatReader

/-- Incompatible lower and upper bounds for the mean decision gap contradict
the finite-horizon budget inequality. -/
theorem finite_horizon_reader_contradiction
    (a b δ ζ prefixMass residual H : Rat)
    (hH : 0 < H)
    (hlower : 1 - 2 * δ - 2 * ζ - prefixMass / H ≤ a - b)
    (hupper : a - b ≤ residual / H)
    (hlarge : prefixMass + residual < H * (1 - 2 * δ - 2 * ζ)) :
    False := by
  let gap : Rat := 1 - 2 * δ - 2 * ζ
  have hgap : gap ≤ (prefixMass + residual) / H := by
    have h := (Rat.add_le_add_right (c := prefixMass / H)).2
      (Rat.le_trans hlower hupper)
    have h' : gap ≤ residual / H + prefixMass / H := by
      simpa [gap, Rat.sub_add_cancel] using h
    calc
      gap ≤ residual / H + prefixMass / H := h'
      _ = (prefixMass + residual) / H := by
        change residual * H⁻¹ + prefixMass * H⁻¹ =
          (prefixMass + residual) * H⁻¹
        calc
          residual * H⁻¹ + prefixMass * H⁻¹ =
              (residual + prefixMass) * H⁻¹ := (Rat.add_mul _ _ _).symm
          _ = (prefixMass + residual) * H⁻¹ := by
            exact congrArg (fun x => x * H⁻¹) (Rat.add_comm _ _)
  have hsmall : (prefixMass + residual) / H < gap := by
    apply (Rat.div_lt_iff hH).2
    simpa [gap, Rat.mul_comm] using hlarge
  exact (Rat.not_le.mpr hsmall) hgap

end Scientific.Inference.FinitePacketRatReader

#print axioms Scientific.Inference.FinitePacketRatReader.finite_horizon_reader_contradiction

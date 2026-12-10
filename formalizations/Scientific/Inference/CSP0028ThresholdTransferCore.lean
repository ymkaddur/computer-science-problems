import Init

/-!
# Exact threshold transfer for the CSP-0028 upper construction

The attributed entropy estimator is run at accuracy `ε / 3`.  This module
checks the scalar separation created by the fixed threshold `level - ε / 2`.
It contains no probability-space or machine-state claim.

Working candidate: bounded attempts under the original limits reached only
normalization of concrete core `Rat` literals and produced no successful
receipt.  The scalar proof is complete in the accompanying written note; this
source is not represented as kernel verified.
-/

namespace Scientific.Inference.CSP0028ThresholdTransferCore

def nullLower (level ε : Rat) : Rat := level - ε * ((1 : Rat) / 3)

def decisionThreshold (level ε : Rat) : Rat :=
  level - ε * ((1 : Rat) / 2)

def alternativeUpper (level ε : Rat) : Rat :=
  level - ε * ((2 : Rat) / 3)

theorem nullLower_above_threshold
    (level ε : Rat) (hε : 0 < ε) :
    decisionThreshold level ε < nullLower level ε := by
  have hconst : (1 : Rat) / 3 < (1 : Rat) / 2 := by
    rw [Rat.lt_iff]
    decide
  have hmul : ε * ((1 : Rat) / 3) < ε * ((1 : Rat) / 2) :=
    Rat.mul_lt_mul_of_pos_left hconst hε
  have hneg : -(ε * ((1 : Rat) / 2)) < -(ε * ((1 : Rat) / 3)) :=
    Rat.neg_lt_neg hmul
  have hadd :
      level + -(ε * ((1 : Rat) / 2)) <
        level + -(ε * ((1 : Rat) / 3)) :=
    (Rat.add_lt_add_left).2 hneg
  simpa [decisionThreshold, nullLower, Rat.sub_eq_add_neg] using hadd

theorem alternativeUpper_below_threshold
    (level ε : Rat) (hε : 0 < ε) :
    alternativeUpper level ε < decisionThreshold level ε := by
  have hconst : (1 : Rat) / 2 < (2 : Rat) / 3 := by
    rw [Rat.lt_iff]
    decide
  have hmul : ε * ((1 : Rat) / 2) < ε * ((2 : Rat) / 3) :=
    Rat.mul_lt_mul_of_pos_left hconst hε
  have hneg : -(ε * ((2 : Rat) / 3)) < -(ε * ((1 : Rat) / 2)) :=
    Rat.neg_lt_neg hmul
  have hadd :
      level + -(ε * ((2 : Rat) / 3)) <
        level + -(ε * ((1 : Rat) / 2)) :=
    (Rat.add_lt_add_left).2 hneg
  simpa [alternativeUpper, decisionThreshold, Rat.sub_eq_add_neg] using hadd

/-- On the successful-estimation event, the null estimate is strictly above
the fixed threshold and every alternative estimate is strictly below it. -/
theorem successful_estimates_are_separated
    (level ε nullEstimate alternativeEstimate : Rat)
    (hε : 0 < ε)
    (hnull : nullLower level ε ≤ nullEstimate)
    (halt : alternativeEstimate ≤ alternativeUpper level ε) :
    decisionThreshold level ε < nullEstimate ∧
      alternativeEstimate < decisionThreshold level ε := by
  constructor
  · have hstrict := nullLower_above_threshold level ε hε
    have hle : decisionThreshold level ε ≤ nullEstimate :=
      Rat.le_trans (Rat.le_of_lt hstrict) hnull
    apply Rat.lt_of_le_of_ne hle
    intro heq
    have hback := hnull
    rw [← heq] at hback
    exact (Rat.not_le.mpr hstrict) hback
  · have hstrict := alternativeUpper_below_threshold level ε hε
    have hle : alternativeEstimate ≤ decisionThreshold level ε :=
      Rat.le_trans halt (Rat.le_of_lt hstrict)
    apply Rat.lt_of_le_of_ne hle
    intro heq
    have hback := halt
    rw [heq] at hback
    exact (Rat.not_le.mpr hstrict) hback

end Scientific.Inference.CSP0028ThresholdTransferCore

#print axioms Scientific.Inference.CSP0028ThresholdTransferCore.nullLower_above_threshold
#print axioms Scientific.Inference.CSP0028ThresholdTransferCore.alternativeUpper_below_threshold
#print axioms Scientific.Inference.CSP0028ThresholdTransferCore.successful_estimates_are_separated

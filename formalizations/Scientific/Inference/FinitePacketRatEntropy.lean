import Init

/-!
# Rational scalar entropy-separation bridge

This module verifies the final strict-gap algebra used after the positive
mixture and binary-entropy estimates have been established. The entropy
mixture bound and the dyadic binary-entropy bound are explicit premises;
this module does not define real logarithms or claim the full Shannon entropy
inequality over `Real`.
-/

namespace Scientific.Inference.FinitePacketRatEntropy

/-- The dyadic scalar condition and binary-entropy estimate imply a strict
conditional entropy decrease. Here `L` is the lower bound on
`log₂(N/m)`, `k` is the dyadic exponent, and `h₂` is the binary entropy term. -/
theorem strict_inner_entropy_gap
    (epsilon w L lambda k h₂ : Rat)
    (hdyadic : lambda * (L + k + 2) < L - epsilon / w)
    (hbinary : h₂ ≤ (k + 2) * lambda) :
    epsilon / w < (1 - lambda) * L - h₂ := by
  have hsum : lambda * (L + k + 2) + epsilon / w < L :=
    (Rat.lt_sub_right_iff_add_lt).mp hdyadic
  have hbase : epsilon / w < L - lambda * (L + k + 2) := by
    apply (Rat.lt_sub_right_iff_add_lt).mpr
    simpa [Rat.add_comm] using hsum
  have hbinNeg : -((k + 2) * lambda) ≤ -h₂ := Rat.neg_le_neg hbinary
  have hbinNonneg : 0 ≤ lambda * (k + 2) - h₂ := by
    have h := (Rat.add_le_add_left (c := lambda * (k + 2))).mpr hbinNeg
    simpa [Rat.sub_eq_add_neg, Rat.mul_comm, Rat.add_assoc,
      Rat.add_neg_cancel] using h
  let A : Rat := L - lambda * (L + k + 2)
  let B : Rat := lambda * (k + 2) - h₂
  have hAB : A + B = (1 - lambda) * L - h₂ := by
    dsimp [A, B]
    have hexpand : lambda * (L + k + 2) = lambda * L + lambda * (k + 2) := by
      calc
        lambda * (L + k + 2) = lambda * (L + k) + lambda * 2 := Rat.mul_add _ _ _
        _ = (lambda * L + lambda * k) + lambda * 2 := by rw [Rat.mul_add]
        _ = lambda * L + (lambda * k + lambda * 2) := Rat.add_assoc _ _ _
        _ = lambda * L + lambda * (k + 2) := by rw [Rat.mul_add]
    have hcoef : (1 - lambda) * L = L - lambda * L := by
      calc
        (1 - lambda) * L = (1 + -lambda) * L := by rw [Rat.sub_eq_add_neg]
        _ = 1 * L + (-lambda) * L := Rat.add_mul _ _ _
        _ = L + -(lambda * L) := by rw [Rat.one_mul, Rat.neg_mul]
        _ = L - lambda * L := (Rat.sub_eq_add_neg _ _).symm
    calc
      (L - lambda * (L + k + 2)) + (lambda * (k + 2) - h₂) =
          (L - (lambda * L + lambda * (k + 2))) + (lambda * (k + 2) - h₂) := by
            rw [hexpand]
      _ = (L + -(lambda * L + lambda * (k + 2))) + (lambda * (k + 2) + -h₂) := by
            rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
      _ = (L + (-(lambda * L) + -(lambda * (k + 2)))) +
            (lambda * (k + 2) + -h₂) := by rw [Rat.neg_add]
      _ = L + ((-(lambda * L) + -(lambda * (k + 2))) +
            (lambda * (k + 2) + -h₂)) := Rat.add_assoc _ _ _
      _ = L + (-(lambda * L) + (-(lambda * (k + 2)) +
            (lambda * (k + 2) + -h₂))) := by
              exact congrArg (fun t => L + t) (Rat.add_assoc _ _ _)
      _ = L + (-(lambda * L) +
            ((-(lambda * (k + 2)) + lambda * (k + 2)) + -h₂)) := by
              congr 1
              congr 1
              exact (Rat.add_assoc _ _ _).symm
      _ = L + (-(lambda * L) + (0 + -h₂)) := by
            rw [Rat.neg_add_cancel]
      _ = L + (-(lambda * L) + -h₂) := by rw [Rat.zero_add]
      _ = (L + -(lambda * L)) + -h₂ := (Rat.add_assoc _ _ _).symm
      _ = (L - lambda * L) + -h₂ := by
        exact congrArg (fun t => t + -h₂) (Rat.sub_eq_add_neg _ _).symm
      _ = (1 - lambda) * L - h₂ := by
        calc
          (L - lambda * L) + -h₂ = ((1 - lambda) * L) + -h₂ :=
            congrArg (fun t => t + -h₂) hcoef.symm
          _ = (1 - lambda) * L - h₂ := (Rat.sub_eq_add_neg _ _).symm
  have hA_le : A ≤ A + B := by
    have h := (Rat.add_le_add_left (c := A)).mpr hbinNonneg
    simpa [Rat.add_zero] using h
  have hbaseLe : epsilon / w ≤ A := Rat.le_of_lt (by simpa [A] using hbase)
  have hinnerLe : epsilon / w ≤ A + B := Rat.le_trans hbaseLe hA_le
  have hinnerNe : epsilon / w ≠ A + B := by
    intro heq
    have hcontra : A ≤ epsilon / w := by
      rw [← heq] at hA_le
      exact hA_le
    exact (Rat.not_le.mpr hbase) (by simpa [A] using hcontra)
  have hinner : epsilon / w < A + B := Rat.lt_of_le_of_ne hinnerLe hinnerNe
  rw [hAB] at hinner
  exact hinner

/-- Convert the strict per-tail entropy gap into the requested strict total
entropy separation, once the mixture entropy upper bound has been proved. -/
theorem strict_entropy_separation
    (epsilon w L lambda k h₂ Href Halt : Rat)
    (hw : 0 < w)
    (hdyadic : lambda * (L + k + 2) < L - epsilon / w)
    (hbinary : h₂ ≤ (k + 2) * lambda)
    (hmix : w * ((1 - lambda) * L - h₂) ≤ Href - Halt) :
    epsilon < Href - Halt := by
  have hinner := strict_inner_entropy_gap epsilon w L lambda k h₂ hdyadic hbinary
  have hwne : w ≠ 0 := by
    intro hz
    subst w
    exact (Rat.lt_irrefl (a := (0 : Rat))) hw
  have hmul : epsilon < w * ((1 - lambda) * L - h₂) := by
    calc
      epsilon = (epsilon / w) * w := (Rat.div_mul_cancel hwne).symm
      _ < ((1 - lambda) * L - h₂) * w :=
        Rat.mul_lt_mul_of_pos_right hinner hw
      _ = w * ((1 - lambda) * L - h₂) := Rat.mul_comm _ _
  have hle : epsilon ≤ Href - Halt := Rat.le_trans (Rat.le_of_lt hmul) hmix
  have hne : epsilon ≠ Href - Halt := by
    intro heq
    rw [← heq] at hmix
    exact (Rat.not_le.mpr hmul) hmix
  exact Rat.lt_of_le_of_ne hle hne

end Scientific.Inference.FinitePacketRatEntropy

#print axioms Scientific.Inference.FinitePacketRatEntropy.strict_inner_entropy_gap
#print axioms Scientific.Inference.FinitePacketRatEntropy.strict_entropy_separation

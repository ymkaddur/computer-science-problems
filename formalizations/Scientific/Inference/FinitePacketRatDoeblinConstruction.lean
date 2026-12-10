import Init
import Scientific.Inference.FinitePacketRatMachineSemantics

/-!
# Constructing a rational Doeblin split from a finite path minorant

The earlier Poisson/Doeblin core consumes an explicitly supplied splitting.
This module constructs that splitting from an entrywise minorant and then
composes it with the fixed-length path lower bound.  Everything is finite and
uses explicit lists plus Lean's kernel rational field.
-/

namespace Scientific.Inference.FinitePacketRatDoeblinConstruction

open Scientific.Inference.FiniteReachability
open Scientific.Inference.FinitePacketListSumCore
open Scientific.Inference.FinitePacketRatAbsCore
open Scientific.Inference.FinitePacketOccupationRatCore
open Scientific.Inference.FinitePacketRatPoissonDoeblin
open Scientific.Inference.FinitePacketRatPathMinorization

universe u

def residualKernel {S : Type u} (K : S → S → Rat)
    (nu : S → Rat) (alpha : Rat) (i j : S) : Rat :=
  (K i j - alpha * nu j) * (1 - alpha)⁻¹

theorem residualKernel_nonneg {S : Type u}
    (K : S → S → Rat) (nu : S → Rat) (alpha : Rat)
    (hminor : ∀ i j, alpha * nu j ≤ K i j)
    (halpha_lt : alpha < 1) :
    ∀ i j, 0 ≤ residualKernel K nu alpha i j := by
  intro i j
  have hdiff : 0 ≤ K i j - alpha * nu j :=
    (Rat.le_iff_sub_nonneg (alpha * nu j) (K i j)).1 (hminor i j)
  have hden : 0 < 1 - alpha :=
    (Rat.lt_iff_sub_pos alpha 1).mp halpha_lt
  exact Rat.mul_nonneg hdiff (Rat.le_of_lt (Rat.inv_pos.mpr hden))

theorem residualKernel_split {S : Type u}
    (K : S → S → Rat) (nu : S → Rat) (alpha : Rat)
    (halpha_lt : alpha < 1) :
    ∀ i j, K i j = alpha * nu j +
      (1 - alpha) * residualKernel K nu alpha i j := by
  intro i j
  have hden : 0 < 1 - alpha :=
    (Rat.lt_iff_sub_pos alpha 1).mp halpha_lt
  have hne : 1 - alpha ≠ 0 := by
    intro hz
    rw [hz] at hden
    exact (Rat.lt_irrefl : ¬ (0 : Rat) < 0) hden
  have hcancel : (1 - alpha) * (1 - alpha)⁻¹ = 1 :=
    Rat.mul_inv_cancel (1 - alpha) hne
  symm
  calc
    alpha * nu j + (1 - alpha) * residualKernel K nu alpha i j =
        alpha * nu j +
          (1 - alpha) * ((K i j - alpha * nu j) * (1 - alpha)⁻¹) := rfl
    _ = alpha * nu j +
          (K i j - alpha * nu j) * ((1 - alpha) * (1 - alpha)⁻¹) := by
      congr 1
      calc
        (1 - alpha) * ((K i j - alpha * nu j) * (1 - alpha)⁻¹) =
            ((1 - alpha) * (K i j - alpha * nu j)) * (1 - alpha)⁻¹ :=
          (Rat.mul_assoc _ _ _).symm
        _ = ((K i j - alpha * nu j) * (1 - alpha)) * (1 - alpha)⁻¹ := by
          exact congrArg (fun z => z * (1 - alpha)⁻¹)
            (Rat.mul_comm (1 - alpha) (K i j - alpha * nu j))
        _ = (K i j - alpha * nu j) * ((1 - alpha) * (1 - alpha)⁻¹) :=
          Rat.mul_assoc _ _ _
    _ = alpha * nu j + (K i j - alpha * nu j) * 1 := by
      rw [hcancel]
    _ = alpha * nu j + (K i j - alpha * nu j) := by
      rw [Rat.mul_one]
    _ = (K i j - alpha * nu j) + alpha * nu j := Rat.add_comm _ _
    _ = K i j := Rat.sub_add_cancel

theorem residualKernel_row_sum {S : Type u}
    (states : List S) (K : S → S → Rat)
    (nu : S → Rat) (alpha : Rat)
    (hrows : ∀ i, sumList states (K i) = 1)
    (hnu : sumList states nu = 1)
    (halpha_lt : alpha < 1) :
    ∀ i, sumList states (residualKernel K nu alpha i) = 1 := by
  intro i
  have hden : 0 < 1 - alpha :=
    (Rat.lt_iff_sub_pos alpha 1).mp halpha_lt
  have hne : 1 - alpha ≠ 0 := by
    intro hz
    rw [hz] at hden
    exact (Rat.lt_irrefl : ¬ (0 : Rat) < 0) hden
  calc
    sumList states (residualKernel K nu alpha i) =
        sumList states (fun j =>
          (K i j - alpha * nu j) * (1 - alpha)⁻¹) := rfl
    _ = sumList states (fun j => K i j - alpha * nu j) *
          (1 - alpha)⁻¹ :=
      sumList_mul_right states
        (fun j => K i j - alpha * nu j) (1 - alpha)⁻¹
    _ = (sumList states (K i) -
          sumList states (fun j => alpha * nu j)) * (1 - alpha)⁻¹ := by
      rw [sumList_sub]
    _ = (sumList states (K i) - alpha * sumList states nu) *
          (1 - alpha)⁻¹ := by
      rw [sumList_mul_left]
    _ = (1 - alpha * 1) * (1 - alpha)⁻¹ := by
      rw [hrows i, hnu]
    _ = (1 - alpha) * (1 - alpha)⁻¹ := by
      rw [Rat.mul_one]
    _ = 1 := Rat.mul_inv_cancel (1 - alpha) hne

/-- Construct the residual stochastic kernel and exact split from a supplied
entrywise minorant. -/
theorem exists_doeblin_split {S : Type u}
    (states : List S) (K : S → S → Rat)
    (nu : S → Rat) (alpha : Rat)
    (hminor : ∀ i j, alpha * nu j ≤ K i j)
    (hrows : ∀ i, sumList states (K i) = 1)
    (hnu : sumList states nu = 1)
    (halpha_lt : alpha < 1) :
    ∃ R : S → S → Rat,
      (∀ i j, 0 ≤ R i j) ∧
      (∀ i, sumList states (R i) = 1) ∧
      (∀ i j, K i j = alpha * nu j + (1 - alpha) * R i j) := by
  refine ⟨residualKernel K nu alpha, ?_, ?_, ?_⟩
  · exact residualKernel_nonneg K nu alpha hminor halpha_lt
  · exact residualKernel_row_sum states K nu alpha hrows hnu halpha_lt
  · exact residualKernel_split K nu alpha halpha_lt

/-- The complete finite route from bounded paths to a Doeblin split for one
common matrix power.  A convenient specialization takes `nu` uniform and
`alpha = states.length * ratPow gamma (states.length - 1)`. -/
theorem exists_kernelPow_doeblin_split
    {S : Type u} [DecidableEq S]
    (states : List S) (hnd : states.Nodup) (cover : ∀ s, s ∈ states)
    (K : S → S → Rat) (gamma alpha : Rat) (nu : S → Rat)
    (hK : ∀ i j, 0 ≤ K i j)
    (hrows : ∀ i, sumList states (K i) = 1)
    (hgamma : 0 ≤ gamma)
    (reach : ∀ a b, Path (fun i j => gamma ≤ K i j) a b)
    (hloop : ∀ b, gamma ≤ K b b)
    (hnu : sumList states nu = 1)
    (hnuBound : ∀ j,
      alpha * nu j ≤ ratPow gamma (states.length - 1))
    (halpha_lt : alpha < 1) :
    ∃ R : S → S → Rat,
      (∀ i j, 0 ≤ R i j) ∧
      (∀ i, sumList states (R i) = 1) ∧
      (∀ i j,
        kernelPow states K (states.length - 1) i j =
          alpha * nu j + (1 - alpha) * R i j) := by
  have hpath := uniform_kernelPow_minorization states cover K gamma
    hK hgamma reach hloop
  have hminor : ∀ i j,
      alpha * nu j ≤ kernelPow states K (states.length - 1) i j := by
    intro i j
    exact Rat.le_trans (hnuBound j) (hpath i j)
  have hpowRows : ∀ i,
      sumList states (kernelPow states K (states.length - 1) i) = 1 :=
    kernelPow_row_sum states hnd cover K hrows (states.length - 1)
  exact exists_doeblin_split states
    (kernelPow states K (states.length - 1)) nu alpha
    hminor hpowRows hnu halpha_lt

#print axioms Scientific.Inference.FinitePacketRatDoeblinConstruction.exists_doeblin_split
#print axioms Scientific.Inference.FinitePacketRatDoeblinConstruction.exists_kernelPow_doeblin_split

end Scientific.Inference.FinitePacketRatDoeblinConstruction

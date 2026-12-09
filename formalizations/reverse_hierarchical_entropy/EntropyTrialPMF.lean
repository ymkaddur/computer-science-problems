import EntropyTrialMachine
import EntropyTrialCounterInvariant
import Mathlib.Probability.ProbabilityMassFunction.Basic

/-!
# PMF instance of the finite entropy-trial transducer

The operational core is kernel-checked in the `Init`-only
`EntropyTrialMachine.lean`.  This thin file instantiates its abstract
distribution functor with Mathlib's probability mass functions.
-/

namespace ReverseHierarchicalEntropy

noncomputable section

abbrev PMFTrialSpec (Input Parent : Type) (sampleCount : Nat) :=
  TrialSpec PMF Input Parent sampleCount

def pmfTrialTransition {Input Parent : Type} {sampleCount : Nat}
    (spec : PMFTrialSpec Input Parent sampleCount)
    (hpositive : 0 < sampleCount) :
    TrialState Parent sampleCount → Input → PMF (TrialState Parent sampleCount) :=
  trialTransition spec hpositive

theorem pmfTrialTransition_done {Input Parent : Type} {sampleCount : Nat}
    (spec : PMFTrialSpec Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (output : Bool) (input : Input) :
    pmfTrialTransition spec hpositive (doneState output) input =
      PMF.pure (doneState output) :=
  trialTransition_done spec hpositive output input

theorem pmfTrialTransition_preserves_counterInvariant
    {Input Parent : Type} {sampleCount : Nat}
    (spec : PMFTrialSpec Input Parent sampleCount)
    (hpositive : 0 < sampleCount)
    (state : TrialState Parent sampleCount) (input : Input)
    (hstate : trialStateCounterInvariant state) :
    ∀ next ∈ (pmfTrialTransition spec hpositive state input).support,
      trialStateCounterInvariant next := by
  cases state with
  | inl unit =>
      simp [pmfTrialTransition, trialTransition, trialStateCounterInvariant,
        selectState, collectState, doneState, zeroAccepted, zeroOnes]
  | inr rest =>
      cases rest with
      | inl collecting =>
          rcases collecting with ⟨parent, accepted, ones⟩
          by_cases haccept : spec.accepts parent input
          · by_cases hnext : accepted.val + 1 < sampleCount
            · have hnextOnes :
                (bumpOnes ones (spec.childOne parent input)).val ≤
                  accepted.val + 1 := by
                have hstep := bumpOnes_le_of_counterInvariant
                  accepted ones hstate accepted.isLt (spec.childOne parent input)
                cases hchild : spec.childOne parent input <;>
                  simp [hchild] at hstep ⊢ <;> omega
              simp [pmfTrialTransition, trialTransition, haccept, hnext,
                trialStateCounterInvariant, hnextOnes]
            · simp [pmfTrialTransition, trialTransition, haccept, hnext,
                trialStateCounterInvariant, doneState]
          · simpa [pmfTrialTransition, trialTransition, haccept,
              trialStateCounterInvariant] using hstate
      | inr output =>
          simp [pmfTrialTransition, trialTransition, trialStateCounterInvariant,
            doneState]

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.pmfTrialTransition_done
#print axioms ReverseHierarchicalEntropy.pmfTrialTransition_preserves_counterInvariant

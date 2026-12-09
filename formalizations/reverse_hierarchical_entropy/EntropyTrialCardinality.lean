import EntropyTrialMachine
import Mathlib.Data.Fintype.Card

/-!
# Cardinality bridge for the entropy trial transducer

The operational transducer lives in an `Init`-only module so it can be checked
inside the laboratory resource ceiling.  This file supplies the exact
Mathlib/Fintype cardinality equality used by the state theorem.
-/

namespace ReverseHierarchicalEntropy

universe u

theorem card_trialState (Parent : Type u) [Fintype Parent] (sampleCount : ℕ) :
    Fintype.card (TrialState Parent sampleCount) =
      allocatedStateCount (Fintype.card Parent) sampleCount := by
  simp [TrialState, allocatedStateCount, Nat.mul_assoc, Nat.add_assoc]

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.card_trialState

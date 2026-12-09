import Init
import SharedRegisterInvariant

/-!
# Triangular-to-rectangular counter bridge

The concrete hierarchy stores `v` accepted observations and a number of ones
in `Fin (v + 1)`.  The generic one-trial transducer stores those same counters
in `Fin m × Fin (m + 1)`.  This Init-only module gives the exact embedding and
proves that converting a concrete triangular state to the rectangular form
and back preserves the one counter without modular wraparound.
-/

namespace ReverseHierarchicalEntropy

abbrev AcceptedChildCount (m : Nat) :=
  Sigma fun accepted : Fin m => Fin (accepted.val + 1)

def hierarchyRectangularOnes {m : Nat} (count : AcceptedChildCount m) :
    Fin (m + 1) := by
  refine ⟨count.2.val, ?_⟩
  omega

def hierarchyTriangularOnes {m : Nat} (accepted : Fin m)
    (ones : Fin (m + 1)) : Fin (accepted.val + 1) :=
  if h : ones.val ≤ accepted.val then
    ⟨ones.val, Nat.lt_succ_of_le h⟩
  else ⟨0, Nat.succ_pos accepted.val⟩

theorem hierarchyRectangularOnes_le_accepted {m : Nat}
    (count : AcceptedChildCount m) :
    (hierarchyRectangularOnes count).val ≤ count.1.val := by
  simp [hierarchyRectangularOnes]
  omega

theorem hierarchyTriangularOnes_rectangular {m : Nat}
    (count : AcceptedChildCount m) :
    hierarchyTriangularOnes count.1 (hierarchyRectangularOnes count) = count.2 := by
  have hones : (hierarchyRectangularOnes count).val ≤ count.1.val :=
    hierarchyRectangularOnes_le_accepted count
  apply Fin.ext
  unfold hierarchyTriangularOnes
  rw [dif_pos hones]
  rfl

theorem hierarchyRectangularOnes_lt_capacity {m : Nat}
    (count : AcceptedChildCount m) :
    (hierarchyRectangularOnes count).val < m + 1 :=
  (hierarchyRectangularOnes count).isLt

theorem hierarchyRegisterAfterBit_lt_bound
    (layer trials accumulator completed successes : Nat) (bit : Bool)
    (haccumulator : accumulator ≤ layer)
    (hcompleted : completed < trials)
    (hsuccesses : successes ≤ completed) :
    trials * accumulator + successes +
      Scientific.Inference.SharedRegisterInvariant.bitValue bit <
        Scientific.Inference.SharedRegisterInvariant.registerBound layer trials :=
  Scientific.Inference.SharedRegisterInvariant.register_after_bit_lt_bound
    layer trials accumulator completed successes bit
    haccumulator hcompleted hsuccesses

theorem hierarchyNextRegister_eq
    (denominator scale accumulatorIndex : Nat)
    (hdenominator : 0 < denominator) :
    (denominator * scale) * accumulatorIndex / denominator =
      scale * accumulatorIndex :=
  Scientific.Inference.SharedRegisterInvariant.next_register_eq
    denominator scale accumulatorIndex hdenominator

theorem hierarchyNextRegister_lt_bound
    (nextLayer denominator scale accumulatorIndex : Nat)
    (hdenominator : 0 < denominator)
    (haccumulator : accumulatorIndex ≤ nextLayer * denominator) :
    (denominator * scale) * accumulatorIndex / denominator <
      Scientific.Inference.SharedRegisterInvariant.registerBound
        nextLayer (denominator * scale) :=
  Scientific.Inference.SharedRegisterInvariant.next_register_lt_bound
    nextLayer denominator scale accumulatorIndex hdenominator haccumulator

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.hierarchyTriangularOnes_rectangular
#print axioms ReverseHierarchicalEntropy.hierarchyRectangularOnes_le_accepted
#print axioms ReverseHierarchicalEntropy.hierarchyRegisterAfterBit_lt_bound
#print axioms ReverseHierarchicalEntropy.hierarchyNextRegister_eq
#print axioms ReverseHierarchicalEntropy.hierarchyNextRegister_lt_bound

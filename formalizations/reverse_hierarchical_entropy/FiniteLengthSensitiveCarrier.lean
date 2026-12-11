import FiniteDyadicRegister

/-! B7 source candidate, NOT_RUN. The literal slot count for a fixed
positive even length, and preservation of register arithmetic under
changing remaining-count fields. No kernel receipt is asserted. -/
namespace ReverseHierarchicalEntropy.FiniteLengthSensitiveCarrier

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteDyadicRegister
open ReverseHierarchicalEntropy.ConcreteScheduleRisk

def lengthStage {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (r : Fin p.height) (i : Fin (blockTrials p r.val)) (j : Nat) :
    Stage (Fin p.alphabet) W A :=
  { makeStage p (fun _ _ => alwaysFalse A) r i with remaining := 2*j-1 }

theorem lengthStage_slots {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (r : Fin p.height) (i : Fin (blockTrials p r.val)) (j : Nat)
    (hj : 0 < j) :
    localSlots (lengthStage (A := A) p r i j) =
      blockRegs p r.val * (1 + layerParentCount p.height r.val * (4*j)) := by
  have h : (2*j-1+1)*2 = 4*j := by omega
  simp only [lengthStage, localSlots, makeStage, h]

theorem advanceWord_change_remaining {W X : Type} {A : WeightAlgebra W}
    (ss : List (Stage X W A)) (f : Stage X W A → Nat)
    (j : Nat) (bs : List Bool) :
    advanceWord (ss.map (fun s => { s with remaining := f s })) j bs =
      advanceWord ss j bs := by
  induction ss generalizing j bs with
  | nil => rfl
  | cons s ss ih =>
    exact ih
      (s.advance (boundedIndex s.registers s.regPositive j).val
        (bs.headD false)) bs.tail

end ReverseHierarchicalEntropy.FiniteLengthSensitiveCarrier

#print axioms ReverseHierarchicalEntropy.FiniteLengthSensitiveCarrier.lengthStage_slots
#print axioms ReverseHierarchicalEntropy.FiniteLengthSensitiveCarrier.advanceWord_change_remaining

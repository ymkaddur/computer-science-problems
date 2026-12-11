import FiniteSerialMomentBridge
import FiniteDyadicRegister

/-! B7 source candidate, NOT_RUN. Connect the ordinary compiled moment
word evaluator to the integer register evaluator. No kernel receipt is
claimed for either declaration below. -/
namespace ReverseHierarchicalEntropy.FiniteWholeWordOutput

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteSerialMomentBridge
open ReverseHierarchicalEntropy.FiniteDyadicRegister

theorem runWord_eq_advanceWord {W X : Type} {A : WeightAlgebra W}
    {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (j : Nat) (bs : List Bool) :
    runWord ho ss j bs = boundedIndex o ho (advanceWord ss j bs) := by
  induction ss generalizing j bs with
  | nil => rfl
  | cons s ss ih =>
    exact ih
      (s.advance (boundedIndex s.registers s.regPositive j).val
        (bs.headD false)) bs.tail

theorem runWord_val {W X : Type} {A : WeightAlgebra W}
    {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (j : Nat) (bs : List Bool) (h : advanceWord ss j bs < o) :
    (runWord ho ss j bs).val = advanceWord ss j bs := by
  rw [runWord_eq_advanceWord]
  exact boundedIndex_value o _ ho h

end ReverseHierarchicalEntropy.FiniteWholeWordOutput

#print axioms ReverseHierarchicalEntropy.FiniteWholeWordOutput.runWord_eq_advanceWord
#print axioms ReverseHierarchicalEntropy.FiniteWholeWordOutput.runWord_val

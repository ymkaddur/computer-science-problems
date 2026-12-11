import FiniteOrderedMassAdapter
import FiniteActiveBlock

/-!
Literal serial parity block carrier. The trial index is the position in an
explicit finite list of stages (one disjoint state block per trial), not a
free clock. Fixed hazard and output tables are program data. This module
does not assert that a supplied hazard table has the required entropy bias.
-/
namespace ReverseHierarchicalEntropy.FiniteParityBlockCompiler

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.ConcreteScheduleRisk
open ReverseHierarchicalEntropy.ShannonIntegratedBridge

structure Stage (Input W : Type) (A : WeightAlgebra W) where
  registers : Nat
  regPositive : 0 < registers
  parents : Nat
  remaining : Nat
  parentOf : Input → Fin parents
  childOne : Input → Bool
  hazard : Nat → Coin A
  advance : Nat → Bool → Nat

abbrev Phase {X W : Type} {A : WeightAlgebra W} (s : Stage X W A) :=
  Unit ⊕ (Fin s.parents × (Fin (s.remaining + 1) × Bool))

abbrev Local {X W : Type} {A : WeightAlgebra W} (s : Stage X W A) :=
  Fin s.registers × Phase s

def localCode {X W : Type} {A : WeightAlgebra W} (s : Stage X W A) :
    FinCode (Local s) :=
  prodCode (finCode s.registers)
    (sumCode unitCode
      (prodCode (finCode s.parents) (prodCode (finCode (s.remaining + 1)) boolCode)))

def localSlots {X W : Type} {A : WeightAlgebra W} (s : Stage X W A) : Nat :=
  s.registers * (1 + s.parents * ((s.remaining + 1) * 2))

theorem localCode_card {X W : Type} {A : WeightAlgebra W} (s : Stage X W A) :
    codeCard (localCode s) = localSlots s := by
  simp [localCode, localSlots, codeCard_prod, codeCard_sum, codeCard_fin,
    codeCard_unit, codeCard_bool]

def Serial {X W : Type} {A : WeightAlgebra W} : List (Stage X W A) → Nat → Type
  | [], o => Fin o
  | s :: ss, o => Local s ⊕ Serial ss o

def serialCode {X W : Type} {A : WeightAlgebra W} :
    (ss : List (Stage X W A)) → (o : Nat) → FinCode (Serial ss o)
  | [], o => finCode o
  | s :: ss, o => sumCode (localCode s) (serialCode ss o)

def serialSlots {X W : Type} {A : WeightAlgebra W} :
    List (Stage X W A) → Nat → Nat
  | [], o => o
  | s :: ss, o => localSlots s + serialSlots ss o

theorem serialCode_card {X W : Type} {A : WeightAlgebra W}
    (ss : List (Stage X W A)) (o : Nat) :
    codeCard (serialCode ss o) = serialSlots ss o := by
  induction ss with
  | nil => exact codeCard_fin o
  | cons s ss ih =>
    change codeCard (sumCode (localCode s) (serialCode ss o)) =
      localSlots s + serialSlots ss o
    rw [codeCard_sum, localCode_card, ih]

def boundedIndex (n : Nat) (hn : 0 < n) (j : Nat) : Fin n :=
  if h : j < n then ⟨j,h⟩ else ⟨0,hn⟩

theorem boundedIndex_value (n j : Nat) (hn : 0 < n) (hj : j < n) :
    (boundedIndex n hn j).val = j := by simp [boundedIndex, hj]

def rootAt {X W : Type} {A : WeightAlgebra W} (o : Nat) (ho : 0 < o) :
    (ss : List (Stage X W A)) → Nat → Serial ss o
  | [], j => boundedIndex o ho j
  | s :: _, j => Sum.inl (boundedIndex s.registers s.regPositive j, Sum.inl ())

def serialActive {X W : Type} {A : WeightAlgebra W} {o : Nat} :
    (ss : List (Stage X W A)) → Serial ss o → Bool
  | [], _ => false
  | _ :: _, Sum.inl _ => true
  | _ :: ss, Sum.inr tail => serialActive ss tail

/-- The state transition with its one private bit made explicit. The stage
    list, parent map, hazard table and register remapping are fixed data. -/
def serialStep {X W : Type} {A : WeightAlgebra W} (o : Nat) (ho : 0 < o) :
    (ss : List (Stage X W A)) → Serial ss o → X → Bool → Serial ss o
  | [], y, _, _ => y
  | s :: ss, Sum.inr tail, x, coin => Sum.inr (serialStep o ho ss tail x coin)
  | s :: ss, Sum.inl (j, Sum.inl _), x, _ =>
      Sum.inl (j, Sum.inr (s.parentOf x, (Fin.last s.remaining, false)))
  | s :: ss, Sum.inl (j, Sum.inr (parent, (i,b))), x, coin =>
      if s.parentOf x = parent then
        let b' := if s.childOne x then !b else b
        if h : i.val = 0 then
          Sum.inr (rootAt o ho ss (s.advance j.val b'))
        else if coin then
          Sum.inr (rootAt o ho ss (s.advance j.val b'))
        else
          Sum.inl (j, Sum.inr (parent, (⟨i.val - 1, by omega⟩, b')))
      else Sum.inl (j, Sum.inr (parent, (i,b)))

def serialCoin {X W : Type} {A : WeightAlgebra W} {o : Nat} :
    (ss : List (Stage X W A)) → Serial ss o → X → Coin A
  | [], _, _ => alwaysFalse A
  | _ :: ss, Sum.inr tail, x => serialCoin ss tail x
  | _ :: _, Sum.inl (_, Sum.inl _), _ => alwaysFalse A
  | s :: _, Sum.inl (_, Sum.inr (parent, (i,_))), x =>
      if s.parentOf x = parent ∧ i.val ≠ 0 then s.hazard i.val else alwaysFalse A

def serialDecoder {X W : Type} {A : WeightAlgebra W} {o : Nat}
    (value : Fin o → W) :
    (ss : List (Stage X W A)) → Serial ss o → W
  | [], y => value y
  | _ :: _, Sum.inl _ => A.zero
  | _ :: ss, Sum.inr tail => serialDecoder value ss tail

theorem serial_absorbing {X W : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (y : Serial ss o)
    (h : serialActive ss y = false) (x : X) (b : Bool) :
    serialStep o ho ss y x b = y := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    cases y with
    | inl z => simp [serialActive] at h
    | inr z =>
      change serialActive ss z = false at h
      change Sum.inr (serialStep o ho ss z x b) = Sum.inr z
      rw [ih z h]

theorem root_reject {X W : Type} {A : WeightAlgebra W}
    {o : Nat} (ho : 0 < o) (s : Stage X W A) (ss : List (Stage X W A))
    (j : Fin s.registers) (parent : Fin s.parents) (i : Fin (s.remaining + 1))
    (b coin : Bool) (x : X) (h : s.parentOf x ≠ parent) :
    serialStep o ho (s :: ss) (Sum.inl (j, Sum.inr (parent, (i,b)))) x coin =
      Sum.inl (j, Sum.inr (parent, (i,b))) := by simp [serialStep, h] <;> rfl

noncomputable def serialMachine {X W : Type} {A : WeightAlgebra W}
    (o : Nat) (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W) :
    BinaryBOSMachine X W :=
  compileBinaryBOS (serialCode ss o) (rootAt o ho ss 0) (rootAt o ho ss 0)
    (serialStep o ho ss) (fun y x => (serialCoin ss y x).p1) (serialDecoder value ss)

theorem serialMachine_count {X W : Type} {A : WeightAlgebra W}
    (o : Nat) (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W) :
    (serialMachine o ho ss value).stateCount = serialSlots ss o :=
  serialCode_card ss o

/-! Concrete dyadic schedule, with an explicit copy of the stage per trial. -/
structure BlockParams where
  alphabet : Nat
  height : Nat
  baseD : Nat
  baseN : Nat
  fit : alphabet ≤ 2 ^ height
  dPositive : 0 < baseD
  nPositive : 0 < baseN

def blockTrials (p : BlockParams) (r : Nat) : Nat := gridDenominator p.baseN r
def blockD (p : BlockParams) (r : Nat) : Nat := gridDenominator p.baseD r
def blockRegs (p : BlockParams) (r : Nat) : Nat := (r + 1) * blockTrials p r + 1

def blockAdvance (p : BlockParams) (r i j : Nat) (b : Bool) : Nat :=
  let j' := j + bitValue b
  if i + 1 < blockTrials p r then j'
  else if r + 1 < p.height then
    blockTrials p (r + 1) * j' / blockTrials p r
  else p.baseD * j' / blockTrials p r

def makeStage {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A)
    (r : Fin p.height) (i : Fin (blockTrials p r.val)) : Stage (Fin p.alphabet) W A where
  registers := blockRegs p r.val
  regPositive := by unfold blockRegs; omega
  parents := layerParentCount p.height r.val
  remaining := 2 * blockD p r.val - 1
  parentOf := paddedParentIndex p.fit r.val r.isLt
  childOne := fun x => paddedChildOne r.val x.val
  hazard := hazard r.val
  advance := blockAdvance p r.val i.val

def blockStages {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) : List (Stage (Fin p.alphabet) W A) :=
  (finElements p.height).flatMap fun r =>
    (finElements (blockTrials p r.val)).map (makeStage p hazard r)

theorem makeStage_slots {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A)
    (r : Fin p.height) (i : Fin (blockTrials p r.val)) :
    localSlots (makeStage p hazard r i) =
      blockRegs p r.val * (1 + layerParentCount p.height r.val * (4 * blockD p r.val)) := by
  have hd : 0 < blockD p r.val := gridDenominator_pos p.dPositive _
  have h : (2 * blockD p r.val - 1 + 1) * 2 = 4 * blockD p r.val := by omega
  simp only [localSlots, makeStage, h]

theorem serialSlots_sum {X W : Type} {A : WeightAlgebra W}
    (ss : List (Stage X W A)) (o : Nat) :
    serialSlots ss o = (ss.map localSlots).sum + o := by
  induction ss with
  | nil => simp [serialSlots]
  | cons s ss ih => simp [serialSlots, ih, Nat.add_assoc]

theorem layerCopies_sum {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (r : Fin p.height)
    (is : List (Fin (blockTrials p r.val))) :
    ((is.map (makeStage p hazard r)).map localSlots).sum =
      is.length * (blockRegs p r.val *
        (1 + layerParentCount p.height r.val * (4 * blockD p r.val))) := by
  induction is with
  | nil => simp
  | cons i is ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, makeStage_slots, ih]
    rw [Nat.add_mul, Nat.one_mul]
    ac_rfl

theorem layerSchedule_sum {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (rs : List (Fin p.height)) :
    ((rs.flatMap fun r => (finElements (blockTrials p r.val)).map
      (makeStage p hazard r)).map localSlots).sum =
    (rs.map fun r => blockTrials p r.val * (blockRegs p r.val *
      (1 + layerParentCount p.height r.val * (4 * blockD p r.val)))).sum := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp only [List.flatMap_cons, List.map_append, List.sum_append, List.map_cons,
      List.sum_cons, layerCopies_sum, finElements_length, ih]

theorem blockMachine_count {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (value : Fin (p.height * p.baseD + 1) → W) :
    (serialMachine (p.height * p.baseD + 1) (by omega) (blockStages p hazard) value).stateCount =
      ((finElements p.height).map fun r => blockTrials p r.val * (blockRegs p r.val *
      (1 + layerParentCount p.height r.val * (4 * blockD p r.val)))).sum +
      (p.height * p.baseD + 1) := by
  rw [serialMachine_count, serialSlots_sum]
  unfold blockStages
  rw [layerSchedule_sum]

theorem block_register_no_wrap (p : BlockParams) (r i j : Nat) (b : Bool)
    (hi : i < blockTrials p r)
    (hj : registerRepresents r (blockTrials p r) i j) :
    j + bitValue b < blockRegs p r :=
  registerAfterBit_lt_bound _ _ _ _ _ hi hj

theorem block_register_rescale (p : BlockParams) (r i j : Nat) (b : Bool)
    (hi : i < blockTrials p r)
    (hj : registerRepresents r (blockTrials p r) i j) :
    blockTrials p (r + 1) * (j + bitValue b) / blockTrials p r ≤
      (r + 1) * blockTrials p (r + 1) :=
  finalAccumulatorIndex_le _ _ _ _ _ b hi hj

theorem block_output_range (p : BlockParams) (r i j : Nat) (b : Bool)
    (hi : i < blockTrials p r)
    (hj : registerRepresents r (blockTrials p r) i j)
    (hr : r < p.height) :
    p.baseD * (j + bitValue b) / blockTrials p r < p.height * p.baseD + 1 := by
  have h := finalAccumulatorIndex_le r (blockTrials p r) p.baseD i j b hi hj
  have h' := Nat.mul_le_mul_right p.baseD (Nat.succ_le_of_lt hr)
  exact Nat.lt_succ_of_le (Nat.le_trans h h')

end ReverseHierarchicalEntropy.FiniteParityBlockCompiler

#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.serialCode_card
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.serial_absorbing
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.root_reject
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.serialMachine_count
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.makeStage_slots
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.blockMachine_count
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.block_register_no_wrap
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.block_register_rescale
#print axioms ReverseHierarchicalEntropy.FiniteParityBlockCompiler.block_output_range

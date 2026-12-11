import FiniteParityBlockCompiler

/-! Composition of the already checked single-parity harmonic reader along
the literal serial machine. The terminal reader is arbitrary. No supplied
identity for the full horizon and no terminal-risk premise is used. -/
namespace ReverseHierarchicalEntropy.FiniteSerialHarmonic
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler

def stageMark {X W : Type} {A : WeightAlgebra W} (s : Stage X W A)
    (parent : Fin s.parents) (x : X) : Option Bool :=
  if s.parentOf x = parent then some (s.childOne x) else none

def headLift {X W : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o)
    (s : Stage X W A) (ss : List (Stage X W A))
    (j : Fin s.registers) (p : Fin s.parents) :
    State s.remaining → Serial (s :: ss) o
  | Sum.inl (i,b) => Sum.inl (j, Sum.inr (p,(i,b)))
  | Sum.inr b => Sum.inr (rootAt o ho ss (s.advance j.val b))

def rawRow {X W : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (y : Serial ss o) (x : X) :
    FiniteLaw A (Serial ss o) :=
  lawMap (fun b => serialStep o ho ss y x b) (serialCoin ss y x).law

def serialLaw {X W : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (law : FiniteLaw A X) (y : Serial ss o) :
    FiniteLaw A (Serial ss o) :=
  lawBind law (rawRow ho ss y)

theorem headRow_expectation {X W : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o)
    (s : Stage X W A) (ss : List (Stage X W A))
    (j : Fin s.registers) (p : Fin s.parents) (i : Fin (s.remaining+1))
    (b : Bool) (x : X) (f : Serial (s::ss) o → W) :
    expectation A (rawRow ho (s::ss) (headLift ho s ss j p (Sum.inl (i,b))) x) f =
      expectation A (literalRow s.remaining s.hazard (Sum.inl (i,b)) (stageMark s p x))
        (fun z => f (headLift ho s ss j p z)) := by
  rcases i with ⟨k,hk⟩
  unfold rawRow literalRow
  rw [expect_map, expect_map]
  by_cases hm : s.parentOf x = p
  · cases k with
    | zero =>
      simp [headLift, stageMark, hm, serialStep, serialCoin, literalNext, literalCoin]
      apply congrArg (expectation A (alwaysFalse A).law)
      funext coin
      cases coin <;> rfl
    | succ k =>
      simp [headLift, stageMark, hm, serialStep, serialCoin, literalNext, literalCoin]
      apply congrArg (expectation A (s.hazard (k+1)).law)
      funext coin
      cases coin <;> rfl
  · cases k <;> simp [headLift, stageMark, hm, serialStep, serialCoin, literalNext, literalCoin]

theorem headLaw_expectation {X W : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o)
    (s : Stage X W A) (ss : List (Stage X W A)) (law : FiniteLaw A X)
    (j : Fin s.registers) (p : Fin s.parents) (i : Fin (s.remaining+1))
    (b : Bool) (f : Serial (s::ss) o → W) :
    expectation A (serialLaw ho (s::ss) law (headLift ho s ss j p (Sum.inl (i,b)))) f =
      expectation A (actualRow s.remaining s.hazard law (stageMark s p) (Sum.inl (i,b)))
        (fun z => f (headLift ho s ss j p z)) := by
  unfold serialLaw actualRow
  rw [expectation_bind, expectation_bind]
  apply congrArg (expectation A law)
  funext x
  exact headRow_expectation ho s ss j p i b x f

noncomputable def serialHarmonic {X W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o)
    (law : FiniteLaw A X) (f : Fin o → W) :
    (ss : List (Stage X W A)) → Serial ss o → W
  | [], y => f y
  | _s::ss, Sum.inr y => serialHarmonic I ho law f ss y
  | s::ss, Sum.inl (j, Sum.inr (p,(i,b))) =>
    harmonicValue s.remaining (lawChild I law (stageMark s p)) s.hazard
      (fun z => serialHarmonic I ho law f ss (rootAt o ho ss (s.advance j.val z)))
      (Sum.inl (i,b))
  | s::ss, Sum.inl (j, Sum.inl _) =>
    expectation A law (fun x =>
      harmonicValue s.remaining (lawChild I law (stageMark s (s.parentOf x))) s.hazard
        (fun z => serialHarmonic I ho law f ss (rootAt o ho ss (s.advance j.val z)))
        (start s.remaining))

theorem lifted_harmonic {X W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (law : FiniteLaw A X)
    (f : Fin o → W) (s : Stage X W A) (ss : List (Stage X W A))
    (j : Fin s.registers) (p : Fin s.parents) (z : State s.remaining) :
    serialHarmonic I ho law f (s::ss) (headLift ho s ss j p z) =
      harmonicValue s.remaining (lawChild I law (stageMark s p)) s.hazard
        (fun b => serialHarmonic I ho law f ss (rootAt o ho ss (s.advance j.val b))) z := by
  cases z with
  | inr b => rfl
  | inl pair => rcases pair with ⟨i,b⟩; rfl

theorem serial_harmonic {X W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (f : Fin o → W)
    (ss : List (Stage X W A)) (y : Serial ss o) :
    expectation A (serialLaw ho ss law y) (serialHarmonic I ho law f ss) =
      serialHarmonic I ho law f ss y := by
  induction ss with
  | nil =>
    unfold serialLaw
    rw [expectation_bind]
    simp [rawRow, expect_map, serialStep, serialHarmonic, expect_const]
  | cons s ss ih =>
    cases y with
    | inr tail =>
      change expectation A (serialLaw ho (s::ss) law (Sum.inr tail)) _ =
        serialHarmonic I ho law f ss tail
      rw [← ih tail]
      unfold serialLaw
      rw [expectation_bind, expectation_bind]
      apply congrArg (expectation A law)
      funext x
      unfold rawRow
      rw [expect_map, expect_map]
      rfl
    | inl loc =>
      rcases loc with ⟨j,phase⟩
      cases phase with
      | inl u =>
        cases u
        unfold serialLaw
        rw [expectation_bind]
        change expectation A law (fun x => expectation A (rawRow ho (s::ss)
          (Sum.inl (j, Sum.inl ())) x) (serialHarmonic I ho law f (s::ss))) = _
        apply congrArg (expectation A law)
        funext x
        unfold rawRow
        rw [expect_map]
        simp only [serialStep, serialCoin, expect_const, serialHarmonic, start]
      | inr parent =>
        rcases parent with ⟨p,i,b⟩
        change expectation A (serialLaw ho (s::ss) law (headLift ho s ss j p (Sum.inl (i,b)))) _ =
          serialHarmonic I ho law f (s::ss) (headLift ho s ss j p (Sum.inl (i,b)))
        rw [headLaw_expectation]
        simp only [lifted_harmonic]
        rw [actualRow_factorized I s.remaining s.hazard law (stageMark s p) hw]
        exact ordinary_harmonic s.remaining (lawHit law (stageMark s p))
          (lawChild I law (stageMark s p)) s.hazard _ _

theorem serial_horizon_harmonic {X W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (f : Fin o → W)
    (ss : List (Stage X W A)) (j : Nat) (t : Nat) :
    expectation A (horizonLaw A (serialLaw ho ss law) (rootAt o ho ss j) t)
      (serialHarmonic I ho law f ss) =
      serialHarmonic I ho law f ss (rootAt o ho ss j) := by
  apply horizon_harmonic A _ _ (fun _ => True) trivial
  · intro x _ a _
    exact Or.inr trivial
  · intro x _
    exact serial_harmonic I ho law hw f ss x

noncomputable def serialZero {X W : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W) :
    Fin (serialMachine o ho ss value).stateCount → X → W :=
  fun i x => (serialCoin ss (codeDecode (serialCode ss o) (rootAt o ho ss 0) i) x).p0

theorem serialNorm {X W : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (i : Fin (serialMachine o ho ss value).stateCount) (x : X) :
    A.add (serialZero ho ss value i x) ((serialMachine o ho ss value).coinOne i x) = A.one :=
  (serialCoin ss (codeDecode (serialCode ss o) (rootAt o ho ss 0) i) x).norm

theorem compiledSerial_row {X W : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (law : FiniteLaw A X) (i : Fin (serialMachine o ho ss value).stateCount)
    (f : Serial ss o → W) :
    expectation A (bosRowLaw A (serialMachine o ho ss value) law
      (serialZero ho ss value) (serialNorm ho ss value) i)
      (fun j => f (codeDecode (serialCode ss o) (rootAt o ho ss 0) j)) =
      expectation A (serialLaw ho ss law (codeDecode (serialCode ss o) (rootAt o ho ss 0) i)) f := by
  unfold bosRowLaw serialLaw
  rw [expectation_bind, expectation_bind]
  apply congrArg (expectation A law)
  funext x
  unfold rawRow
  rw [expect_map, expect_map]
  simp only [serialMachine, serialZero, compileBinaryBOS, liftBinaryStep,
    codeDecode_encode, Coin.law]

theorem compiledSerial_harmonic {X W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (f value : Fin o → W)
    (ss : List (Stage X W A)) (t : Nat) :
    expectation A (bosOrdinaryLaw A (serialMachine o ho ss value) law
      (serialZero ho ss value) (serialNorm ho ss value) t)
      (fun j => serialHarmonic I ho law f ss
        (codeDecode (serialCode ss o) (rootAt o ho ss 0) j)) =
      serialHarmonic I ho law f ss (rootAt o ho ss 0) := by
  unfold bosOrdinaryLaw
  have h := horizon_harmonic A
    (bosRowLaw A (serialMachine o ho ss value) law (serialZero ho ss value)
      (serialNorm ho ss value)) (serialMachine o ho ss value).initial (fun _ => True) trivial
    (by intro x _ a _; exact Or.inr trivial)
    (fun j => serialHarmonic I ho law f ss
      (codeDecode (serialCode ss o) (rootAt o ho ss 0) j))
    (by
      intro i _
      rw [compiledSerial_row]
      exact serial_harmonic I ho law hw f ss _) t
  simpa only [serialMachine, compileBinaryBOS, codeDecode_encode] using h

end ReverseHierarchicalEntropy.FiniteSerialHarmonic

#print axioms ReverseHierarchicalEntropy.FiniteSerialHarmonic.headLaw_expectation
#print axioms ReverseHierarchicalEntropy.FiniteSerialHarmonic.serial_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteSerialHarmonic.serial_horizon_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteSerialHarmonic.compiledSerial_row
#print axioms ReverseHierarchicalEntropy.FiniteSerialHarmonic.compiledSerial_harmonic

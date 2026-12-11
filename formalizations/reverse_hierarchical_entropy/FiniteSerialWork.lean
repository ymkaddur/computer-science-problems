import FiniteParentCancellation

/-!
Ordinary work of the entire literal serial machine. A zero-mass parent has
no unit-drift solution at its hypothetical collection slots. We instead
prove its dead-slot indicator harmonic and initially zero. The actual
active occupation is then exactly the charged occupation at every prefix.
-/
namespace ReverseHierarchicalEntropy.FiniteSerialWork
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteSerialHarmonic
open ReverseHierarchicalEntropy.FiniteParentCancellation
open ReverseHierarchicalEntropy.LiteralStateBOS

noncomputable def totalWork {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) : List (Stage X W A) → W
  | [] => A.zero
  | s::ss => A.add A.one (A.add (totalWork I law ss)
      (expectation A law (fun x => A.mul (acceptedWork s.hazard s.remaining)
        (parentScale I s law (s.parentOf x)))))

def uniformWork {W X : Type} {A : WeightAlgebra W} : List (Stage X W A) → W
  | [] => A.zero
  | s::ss => A.add A.one (A.add (uniformWork ss)
      (repeatedAdd A (acceptedWork s.hazard s.remaining) s.parents))

noncomputable def serialWork {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) {o : Nat} :
    (ss : List (Stage X W A)) → Serial ss o → W
  | [], _ => A.zero
  | _::ss, Sum.inr tail => serialWork I law ss tail
  | s::ss, Sum.inl (_, Sum.inl _) => totalWork I law (s::ss)
  | s::ss, Sum.inl (_, Sum.inr (p,(i,_))) =>
      A.add (totalWork I law ss) (A.mul (acceptedWork s.hazard i.val) (parentScale I s law p))

noncomputable def charged {W X : Type} {A : WeightAlgebra W}
    (law : FiniteLaw A X) {o : Nat} :
    (ss : List (Stage X W A)) → Serial ss o → W
  | [], _ => A.zero
  | _::ss, Sum.inr tail => charged law ss tail
  | _::_, Sum.inl (_, Sum.inl _) => A.one
  | s::_, Sum.inl (_, Sum.inr (p,_)) => parentLive s law p

noncomputable def dead {W X : Type} {A : WeightAlgebra W}
    (law : FiniteLaw A X) {o : Nat} :
    (ss : List (Stage X W A)) → Serial ss o → W
  | [], _ => A.zero
  | _::ss, Sum.inr tail => dead law ss tail
  | _::_, Sum.inl (_, Sum.inl _) => A.zero
  | s::_, Sum.inl (_, Sum.inr (p,_)) => parentDead s law p

theorem root_work {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (j : Nat) :
    serialWork I law ss (rootAt o ho ss j) = totalWork I law ss := by
  cases ss <;> rfl

theorem root_dead {W X : Type} {A : WeightAlgebra W}
    (law : FiniteLaw A X) {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (j : Nat) :
    dead law ss (rootAt o ho ss j) = A.zero := by
  cases ss <;> rfl

theorem charged_add_dead {W X : Type} {A : WeightAlgebra W}
    (law : FiniteLaw A X) {o : Nat} (ss : List (Stage X W A)) (y : Serial ss o) :
    A.add (charged law ss y) (dead law ss y) = indicator A (serialActive ss) y := by
  induction ss with
  | nil => simp [charged, dead, serialActive, indicator, A.zero_add]
  | cons s ss ih =>
    cases y with
    | inr tail => exact ih tail
    | inl loc =>
      rcases loc with ⟨j,phase⟩
      cases phase with
      | inl u => cases u; simp [charged, dead, serialActive, indicator, A.add_zero]
      | inr p =>
        rcases p with ⟨p,i,b⟩
        exact parentLive_add_dead s law p

theorem lifted_work {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) {o : Nat} (ho : 0 < o)
    (s : Stage X W A) (ss : List (Stage X W A))
    (j : Fin s.registers) (p : Fin s.parents) (z : State s.remaining) :
    serialWork I law (s::ss) (headLift ho s ss j p z) =
      A.add (totalWork I law ss)
        (A.mul (workValue s.remaining s.hazard z) (parentScale I s law p)) := by
  cases z with
  | inl x => rcases x with ⟨i,b⟩; rfl
  | inr b => simp [headLift, serialWork, workValue, root_work, A.zero_mul, A.add_zero]

theorem lifted_dead {W X : Type} {A : WeightAlgebra W}
    (law : FiniteLaw A X) {o : Nat} (ho : 0 < o)
    (s : Stage X W A) (ss : List (Stage X W A))
    (j : Fin s.registers) (p : Fin s.parents) (z : State s.remaining) :
    dead law (s::ss) (headLift ho s ss j p z) =
      A.mul (active A s.remaining z) (parentDead s law p) := by
  cases z with
  | inl x => rcases x with ⟨i,b⟩; simp [headLift, dead, active, A.one_mul]
  | inr b => simp [headLift, dead, active, root_dead, A.zero_mul]

theorem local_scaled_work {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    (s : Stage X W A) (p : Fin s.parents) (z : State s.remaining) :
    A.mul (workValue s.remaining s.hazard z) (parentScale I s law p) =
      A.add (A.mul (active A s.remaining z) (parentLive s law p))
        (expectation A (actualRow s.remaining s.hazard law (stageMark s p) z)
          (fun y => A.mul (workValue s.remaining s.hazard y) (parentScale I s law p))) := by
  classical
  by_cases h : parentMass s law p = A.zero
  · simp [parentScale, parentLive, h, A.mul_zero, expect_const, A.zero_add]
  · simp only [parentScale, parentLive, if_neg h, A.mul_one]
    exact actualRow_unit_work I s.remaining s.hazard law (stageMark s p) hw h z

theorem zero_hit_reader {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    (s : Stage X W A) (p : Fin s.parents) (h : parentMass s law p = A.zero)
    (z : State s.remaining) (f : State s.remaining → W) :
    expectation A (actualRow s.remaining s.hazard law (stageMark s p) z) f = f z := by
  rw [actualRow_factorized I s.remaining s.hazard law (stageMark s p) hw]
  have h1 : (lawHit law (stageMark s p)).p1 = A.zero := h
  have h0 := (lawHit law (stageMark s p)).norm
  rw [h1, A.add_zero] at h0
  simp [ordinaryRow, expect_choose, expectation_pure, mix, h0, h1,
    A.one_mul, A.zero_mul, A.add_zero]

theorem serial_dead_harmonic {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    {o : Nat} (ho : 0 < o) (ss : List (Stage X W A)) (y : Serial ss o) :
    expectation A (serialLaw ho ss law y) (dead law ss) = dead law ss y := by
  induction ss with
  | nil =>
    unfold serialLaw
    rw [expectation_bind]
    simp [rawRow, serialStep, dead, expect_const]
  | cons s ss ih =>
    cases y with
    | inr tail =>
      change expectation A (serialLaw ho (s::ss) law (Sum.inr tail)) _ = dead law ss tail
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
        change expectation A law (fun x => expectation A
          (rawRow ho (s::ss) (Sum.inl (j, Sum.inl ())) x) (dead law (s::ss))) = A.zero
        have h : (fun x => expectation A
          (rawRow ho (s::ss) (Sum.inl (j, Sum.inl ())) x) (dead law (s::ss))) =
          (fun x => parentDead s law (s.parentOf x)) := by
          funext x
          unfold rawRow
          rw [expect_map]
          simp only [serialStep, serialCoin, expect_const, dead]
        rw [h, root_dead_zero]
      | inr p =>
        rcases p with ⟨p,i,b⟩
        change expectation A (serialLaw ho (s::ss) law (headLift ho s ss j p (Sum.inl (i,b)))) _ =
          dead law (s::ss) (headLift ho s ss j p (Sum.inl (i,b)))
        rw [headLaw_expectation]
        simp only [lifted_dead]
        classical
        by_cases h : parentMass s law p = A.zero
        · exact zero_hit_reader I law hw s p h _ _
        · simp [parentDead, h, A.mul_zero, expect_const]

theorem serial_work_drift {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    {o : Nat} (ho : 0 < o) (ss : List (Stage X W A)) (y : Serial ss o) :
    serialWork I law ss y =
      A.add (charged law ss y) (expectation A (serialLaw ho ss law y) (serialWork I law ss)) := by
  induction ss with
  | nil =>
    unfold serialLaw
    rw [expectation_bind]
    simp [rawRow, serialStep, serialWork, charged, expect_const, A.zero_add]
  | cons s ss ih =>
    cases y with
    | inr tail =>
      change serialWork I law ss tail = A.add (charged law ss tail) _
      rw [ih tail]
      apply congrArg (A.add (charged law ss tail))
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
        change totalWork I law (s::ss) =
          A.add A.one (expectation A (serialLaw ho (s::ss) law (Sum.inl (j, Sum.inl ()))) (serialWork I law (s::ss)))
        unfold serialLaw
        rw [expectation_bind]
        apply congrArg (A.add A.one)
        change A.add (totalWork I law ss)
          (expectation A law (fun x => A.mul (acceptedWork s.hazard s.remaining)
            (parentScale I s law (s.parentOf x)))) = _
        rw [← expect_const A law (totalWork I law ss), ← expectation_add]
        apply congrArg (expectation A law)
        funext x
        unfold rawRow
        rw [expect_map]
        simp only [serialStep, serialCoin, expect_const, serialWork, Fin.val_last]
      | inr p =>
        rcases p with ⟨p,i,b⟩
        change serialWork I law (s::ss) (headLift ho s ss j p (Sum.inl (i,b))) =
          A.add (parentLive s law p)
            (expectation A (serialLaw ho (s::ss) law (headLift ho s ss j p (Sum.inl (i,b)))) _)
        rw [headLaw_expectation]
        simp only [lifted_work, expectation_add, expect_const]
        rw [local_scaled_work I law hw s p (Sum.inl (i,b))]
        simp only [active, A.one_mul]
        exact add_left_comm A _ _ _

def HazardOK {W X : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (ss : List (Stage X W A)) : Prop :=
  ∀ s ∈ ss, ∀ i, O.le A.zero (s.hazard i).p0 ∧ O.le A.zero (s.hazard i).p1

theorem acceptedWork_nonnegative {W : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (hazard : Nat → Coin A) (h : ∀ i, O.le A.zero (hazard i).p0) (k : Nat) :
    O.le A.zero (acceptedWork hazard k) := by
  induction k with
  | zero => exact O.zero_le_one
  | succ k ih =>
    have hh := O.add_mono A.zero A.one A.zero
      (A.mul (hazard (k+1)).p0 (acceptedWork hazard k)) O.zero_le_one
      (O.mul_nonnegative _ _ (h _) ih)
    simpa [acceptedWork, A.zero_add] using hh

theorem totalWork_upper {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (ss : List (Stage X W A))
    (hok : HazardOK O ss) :
    O.le (totalWork I law ss) (uniformWork ss) := by
  induction ss with
  | nil => exact O.refl _
  | cons s ss ih =>
    have ht := ih (fun z hz => hok z (by simp [hz]))
    have hc := acceptedWork_nonnegative O s.hazard (fun k => (hok s (by simp) k).1) s.remaining
    exact O.add_mono _ _ _ _ (O.refl _) (O.add_mono _ _ _ _ ht
      (root_inverse_bound I s law _ hc))

theorem totalWork_nonnegative {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    (ss : List (Stage X W A)) (hok : HazardOK O ss) :
    O.le A.zero (totalWork I law ss) := by
  induction ss with
  | nil => exact O.refl _
  | cons s ss ih =>
    have ht := ih (fun z hz => hok z (by simp [hz]))
    have hc := acceptedWork_nonnegative O s.hazard (fun k => (hok s (by simp) k).1) s.remaining
    have he := expectation_nonnegative O law (fun _ => True) (by intro a ha; exact Or.inr trivial)
      hw (fun x => A.mul (acceptedWork s.hazard s.remaining) (parentScale I s law (s.parentOf x)))
      (fun x _ => O.mul_nonnegative _ _ hc (parentScale_nonnegative I s law hw _))
    have hsum := O.add_mono A.zero _ A.zero _ ht he
    rw [A.zero_add] at hsum
    have hh := O.add_mono A.zero A.one A.zero _ O.zero_le_one hsum
    simpa [totalWork, A.zero_add] using hh

theorem serialWork_nonnegative {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    {o : Nat} (ss : List (Stage X W A)) (hok : HazardOK O ss) (y : Serial ss o) :
    O.le A.zero (serialWork I law ss y) := by
  induction ss with
  | nil => exact O.refl _
  | cons s ss ih =>
    have ht : HazardOK O ss := fun z hz => hok z (by simp [hz])
    cases y with
    | inr tail => exact ih ht tail
    | inl loc =>
      rcases loc with ⟨j,phase⟩
      cases phase with
      | inl u => cases u; exact totalWork_nonnegative I law hw (s::ss) hok
      | inr p =>
        rcases p with ⟨p,i,b⟩
        have hc := acceptedWork_nonnegative O s.hazard (fun k => (hok s (by simp) k).1) i.val
        have hh := O.add_mono A.zero (totalWork I law ss) A.zero
          (A.mul (acceptedWork s.hazard i.val) (parentScale I s law p))
          (totalWork_nonnegative I law hw ss ht)
          (O.mul_nonnegative _ _ hc (parentScale_nonnegative I s law hw p))
        simpa [serialWork, A.zero_add] using hh

end ReverseHierarchicalEntropy.FiniteSerialWork

#print axioms ReverseHierarchicalEntropy.FiniteSerialWork.serial_dead_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteSerialWork.serial_work_drift
#print axioms ReverseHierarchicalEntropy.FiniteSerialWork.totalWork_upper
#print axioms ReverseHierarchicalEntropy.FiniteSerialWork.serialWork_nonnegative

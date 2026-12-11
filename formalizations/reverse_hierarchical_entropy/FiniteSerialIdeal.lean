import FiniteCompiledSerialBudget

/-! The terminal comparison experiment is derived from the actual serial
harmonic reader. Stage bits are independent of the current accumulator.
The ideal output uses the same fixed register maps (including totalization).
No ideal-law or ordinary-time risk identity is an assumption. -/
namespace ReverseHierarchicalEntropy.FiniteSerialIdeal
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteActiveBlock
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteSerialHarmonic
open ReverseHierarchicalEntropy.FiniteSerialWork
open ReverseHierarchicalEntropy.FiniteCompiledSerialBudget

theorem terminalLaw_nonnegative {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (bit : Coin A) (hb : Nonnegative O bit.law)
    (hazard : Nat → Coin A) (hh : ∀ i, Nonnegative O (hazard i).law)
    (k : Nat) (b : Bool) : Nonnegative O (terminalLaw bit hazard k b) := by
  induction k generalizing b with
  | zero => exact choose_nonnegative O bit hb _ _ (nonnegative_pure O _) (nonnegative_pure O _)
  | succ k ih =>
    apply choose_nonnegative O bit hb
    · exact choose_nonnegative O _ (hh (k+1)) _ _ (ih b) (nonnegative_pure O _)
    · exact choose_nonnegative O _ (hh (k+1)) _ _ (ih (!b)) (nonnegative_pure O _)

noncomputable def stageBitLaw {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (s : Stage X W A) : FiniteLaw A Bool :=
  lawBind law (fun x => terminalLaw (lawChild I law (stageMark s (s.parentOf x)))
    s.hazard s.remaining false)

theorem stageBitLaw_nonnegative {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    (s : Stage X W A) (hh : ∀ i, Nonnegative O (s.hazard i).law) :
    Nonnegative O (stageBitLaw I law s) := by
  unfold stageBitLaw
  apply nonnegative_bind O _ _ hw
  intro x
  exact terminalLaw_nonnegative O _ (lawChild_nonnegative I law _ hw) _ hh _ _

noncomputable def idealOutput {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) {o : Nat} (ho : 0 < o) :
    List (Stage X W A) → Nat → FiniteLaw A (Fin o)
  | [], j => lawPure (boundedIndex o ho j)
  | s::ss, j => lawBind (stageBitLaw I law s) (fun b =>
      idealOutput I law ho ss (s.advance (boundedIndex s.registers s.regPositive j).val b))

theorem idealOutput_reader {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (j : Nat) (f : Fin o → W) :
    expectation A (idealOutput I law ho ss j) f =
      serialHarmonic I ho law f ss (rootAt o ho ss j) := by
  induction ss generalizing j with
  | nil => exact expectation_pure A _ _
  | cons s ss ih =>
    change expectation A (lawBind (stageBitLaw I law s) (fun b =>
      idealOutput I law ho ss (s.advance (boundedIndex s.registers s.regPositive j).val b))) f = _
    rw [expectation_bind]
    unfold stageBitLaw
    rw [expectation_bind]
    change expectation A law (fun x => expectation A
      (terminalLaw (lawChild I law (stageMark s (s.parentOf x))) s.hazard s.remaining false)
      (fun b => expectation A (idealOutput I law ho ss
        (s.advance (boundedIndex s.registers s.regPositive j).val b)) f)) = _
    simp only [ih]
    rfl

theorem serialHarmonic_unit {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    {o : Nat} (ho : 0 < o) (ss : List (Stage X W A)) (hok : HazardOK O ss)
    (f : Fin o → W) (hf : UnitReader O f) :
    UnitReader O (serialHarmonic I ho law f ss) := by
  induction ss with
  | nil => exact hf
  | cons s ss ih =>
    have ht := ih (fun z hz => hok z (by simp [hz]))
    have hh : ∀ i, Nonnegative O (s.hazard i).law := fun i =>
      coin_nonnegative O _ (hok s (by simp) i).1 (hok s (by simp) i).2
    intro y
    cases y with
    | inr tail => exact ht tail
    | inl loc =>
      rcases loc with ⟨j,phase⟩
      have hcont : UnitReader O (fun b => serialHarmonic I ho law f ss
        (rootAt o ho ss (s.advance j.val b))) := fun b => ht _
      cases phase with
      | inl u =>
        cases u
        apply expect_unit O law hw
        intro x
        exact expect_unit O _ (terminalLaw_nonnegative O _
          (lawChild_nonnegative I law (stageMark s (s.parentOf x)) hw) _ hh _ _) _ hcont
      | inr p =>
        rcases p with ⟨p,i,b⟩
        exact expect_unit O _ (terminalLaw_nonnegative O _
          (lawChild_nonnegative I law (stageMark s p) hw) _ hh i.val b) _ hcont

theorem serialHarmonic_at_output {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (value : Fin o → W) (bad : W → Bool)
    (y : Serial ss o) (hy : serialActive ss y = false) :
    serialHarmonic I ho law (indicator A (fun j => bad (value j))) ss y =
      indicator A bad (serialDecoder value ss y) := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    cases y with
    | inl loc => simp [serialActive] at hy
    | inr tail => exact ih tail hy

theorem compiled_event_bound {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (hok : HazardOK O ss) (value : Fin o → W) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (bad : W → Bool) (t : Nat) :
    O.le (expectation A (codeHorizon ho ss value law t)
        (indicator A (fun i => bad (serialDecoder value ss (decode ho ss i)))))
      (A.add (expectation A (idealOutput I law ho ss 0)
          (indicator A (fun j => bad (value j))))
        (expectation A (codeHorizon ho ss value law t) (indicator A (codeActive ho ss)))) := by
  let f := indicator A (fun j : Fin o => bad (value j))
  have hf : UnitReader O f := indicator_unit O _
  have hunit := serialHarmonic_unit I law hw ho ss hok f hf
  have h := ordinary_event_upper O (codeStep ho ss value law)
    (codeStep_nonnegative O ho ss hok value law hw) (codeStart ho ss)
    (fun _ => True) trivial (by intro i hi a ha; exact Or.inr trivial)
    (codeActive ho ss) (fun i => bad (serialDecoder value ss (decode ho ss i)))
    (fun i => serialHarmonic I ho law f ss (decode ho ss i))
    (by intro i hi; exact (hunit _).1)
    (by intro i hi ha; exact serialHarmonic_at_output I law ho ss value bad _ ha)
    (by intro i hi; rw [codeStep_reader]; exact serial_harmonic I ho law hw f ss _) t
  rw [decode_start, ← idealOutput_reader I law ho ss 0 f] at h
  exact h

end ReverseHierarchicalEntropy.FiniteSerialIdeal

#print axioms ReverseHierarchicalEntropy.FiniteSerialIdeal.stageBitLaw_nonnegative
#print axioms ReverseHierarchicalEntropy.FiniteSerialIdeal.idealOutput_reader
#print axioms ReverseHierarchicalEntropy.FiniteSerialIdeal.serialHarmonic_unit
#print axioms ReverseHierarchicalEntropy.FiniteSerialIdeal.compiled_event_bound

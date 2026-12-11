import FiniteLengthHazards

/-! Perturbation for the actual compiled machine. Inactive rows need only
be input-independent in their reader expectations: zero-weight duplicate
atoms and the canonical encoding of a state do not have to be literally
equal as finite lists. -/
namespace ReverseHierarchicalEntropy.FiniteCompiledPerturbation
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteActiveBlock
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteSerialHarmonic
open ReverseHierarchicalEntropy.FiniteSerialWork
open ReverseHierarchicalEntropy.FiniteCompiledSerialBudget
open ReverseHierarchicalEntropy.LiteralStateBOS

noncomputable def codeKernel {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (i : Code ss o) (x : X) : FiniteLaw A (Code ss o) :=
  lawMap ((serialMachine o ho ss value).next i x)
    (serialCoin ss (decode ho ss i) x).law

theorem codeStep_bind {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (law : FiniteLaw A X) (i : Code ss o) :
    codeStep ho ss value law i = lawBind law (codeKernel ho ss value i) := rfl

theorem codeKernel_nonnegative {W X : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (hok : HazardOK O ss) (value : Fin o → W) (i : Code ss o) (x : X) :
    Nonnegative O (codeKernel ho ss value i x) := by
  unfold codeKernel
  exact lawMap_nonnegative O _ (serialCoin_nonnegative O ss hok (decode ho ss i) x) _

theorem codeKernel_inactive_reader {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (i : Code ss o) (hi : codeActive ho ss i = false) (x : X) (f : Code ss o → W) :
    expectation A (codeKernel ho ss value i x) f =
      f (codeEncode (serialCode ss o) (decode ho ss i)) := by
  change expectation A (lawMap (fun b => codeEncode (serialCode ss o)
    (serialStep o ho ss (decode ho ss i) x b))
    (serialCoin ss (decode ho ss i) x).law) f = _
  rw [expect_map]
  have h : (fun b => f (codeEncode (serialCode ss o)
      (serialStep o ho ss (decode ho ss i) x b))) =
      (fun _ => f (codeEncode (serialCode ss o) (decode ho ss i))) := by
    funext b
    rw [serial_absorbing ho ss _ hi x b]
  rw [h, expect_const]

theorem compiled_coupled_row {W X : Type} {A : WeightAlgebra W} [DecidableEq X]
    (O : WeightOrder A) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (hok : HazardOK O ss) (value : Fin o → W)
    (joint : FiniteLaw A (X × X)) (hj : Nonnegative O joint)
    (i : Code ss o) (f : Code ss o → W) (hf : UnitReader O f) :
    O.le (expectation A (codeStep ho ss value (lawMap Prod.fst joint) i) f)
      (A.add (expectation A (codeStep ho ss value (lawMap Prod.snd joint) i) f)
        (A.mul (mismatch joint) (indicator A (codeActive ho ss) i))) := by
  rw [codeStep_bind, codeStep_bind, expectation_bind, expectation_bind, expect_map, expect_map]
  cases ha : codeActive ho ss i
  · simp only [codeKernel_inactive_reader ho ss value i ha, expect_const]
    simpa [indicator, ha, A.mul_zero, A.add_zero] using
      O.refl (f (codeEncode (serialCode ss o) (decode ho ss i)))
  · have h := expect_le O joint hj
      (fun xy => expectation A (codeKernel ho ss value i xy.1) f)
      (fun xy => A.add (expectation A (codeKernel ho ss value i xy.2) f)
        (indicator A (fun xy : X × X => decide (xy.1 ≠ xy.2)) xy)) (by
        intro xy
        by_cases he : xy.1 = xy.2
        · simpa [indicator, he, A.add_zero] using
            O.refl (expectation A (codeKernel ho ss value i xy.2) f)
        · have hb := (expect_unit O _ (codeKernel_nonnegative O ho ss hok value i xy.1) f hf).2
          have hc := (expect_unit O _ (codeKernel_nonnegative O ho ss hok value i xy.2) f hf).1
          have hd := O.add_mono A.zero (expectation A (codeKernel ho ss value i xy.2) f)
            A.one A.one hc (O.refl _)
          rw [A.zero_add] at hd
          simpa [indicator, he] using O.trans _ _ _ hb hd)
    rw [expectation_add] at h
    simpa [mismatch, indicator, ha, A.mul_one] using h

theorem compiled_coupled_prefix {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    [DecidableEq X] (I : OrderedInverse O) {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (hok : HazardOK O ss) (value : Fin o → W)
    (joint : FiniteLaw A (X × X)) (hj : Nonnegative O joint)
    (t : Nat) (f : Code ss o → W) (hf : UnitReader O f) :
    O.le (expectation A (codeHorizon ho ss value (lawMap Prod.fst joint) t) f)
      (A.add (expectation A (codeHorizon ho ss value (lawMap Prod.snd joint) t) f)
        (A.mul (mismatch joint) (uniformWork ss))) := by
  have hp := lawMap_nonnegative O joint hj Prod.fst
  have hq := lawMap_nonnegative O joint hj Prod.snd
  have h := prefix_bound O I.mul_comm
    (codeStep ho ss value (lawMap Prod.fst joint))
    (codeStep ho ss value (lawMap Prod.snd joint))
    (codeStep_nonnegative O ho ss hok value _ hp)
    (codeStep_nonnegative O ho ss hok value _ hq)
    (codeActive ho ss) (mismatch joint)
    (fun f hf i => compiled_coupled_row O ho ss hok value joint hj i f hf)
    (codeStart ho ss) t f hf
  have ht := compiled_work_upper I ho ss hok value (lawMap Prod.snd joint) hq t
  exact O.trans _ _ _ h
    (O.add_mono _ _ _ _ (O.refl _)
      (O.mul_mono_left _ _ _ (mismatch_nonnegative O joint hj) ht))

theorem compiled_grid_prefix {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    [DecidableEq X] (I : OrderedInverse O) {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (hok : HazardOK O ss) (value : Fin o → W)
    (last : X) (xs : List (GridAtom X W)) (lastMass : W) (norm)
    (h : ∀ a ∈ xs, O.le A.zero a.common ∧ O.le A.zero a.excess)
    (hdiff : ∀ a ∈ xs, a.symbol ≠ last) (hlast : O.le A.zero lastMass)
    (t : Nat) (f : Code ss o → W) (hf : UnitReader O f) :
    O.le (expectation A (codeHorizon ho ss value
        (lawMap Prod.fst (gridJoint A last xs lastMass norm)) t) f)
      (A.add (expectation A (codeHorizon ho ss value
          (lawMap Prod.snd (gridJoint A last xs lastMass norm)) t) f)
        (A.mul (totalExcess A xs) (uniformWork ss))) := by
  have hh := compiled_coupled_prefix I ho ss hok value (gridJoint A last xs lastMass norm)
    (grid_joint_nonnegative O last xs lastMass norm h hlast) t f hf
  rwa [grid_mismatch A last xs lastMass norm hdiff] at hh

end ReverseHierarchicalEntropy.FiniteCompiledPerturbation

#print axioms ReverseHierarchicalEntropy.FiniteCompiledPerturbation.codeKernel_inactive_reader
#print axioms ReverseHierarchicalEntropy.FiniteCompiledPerturbation.compiled_coupled_row
#print axioms ReverseHierarchicalEntropy.FiniteCompiledPerturbation.compiled_coupled_prefix
#print axioms ReverseHierarchicalEntropy.FiniteCompiledPerturbation.compiled_grid_prefix

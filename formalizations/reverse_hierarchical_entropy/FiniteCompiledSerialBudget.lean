import FiniteSerialWork

/-! Transport the constructed work and dead readers to the actual compiled
BOS law. The survival bound is in ordinary input time. No support,
terminal-risk, or drift hypothesis is supplied to the global theorem. -/
namespace ReverseHierarchicalEntropy.FiniteCompiledSerialBudget
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteActiveBlock
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteSerialHarmonic
open ReverseHierarchicalEntropy.FiniteParentCancellation
open ReverseHierarchicalEntropy.FiniteSerialWork
open ReverseHierarchicalEntropy.LiteralStateBOS

theorem lawMap_nonnegative {W X Y : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A X) (hw : Nonnegative O law)
    (f : X → Y) : Nonnegative O (lawMap f law) := by
  intro atom hm
  change atom ∈ law.atoms.map (fun x => (f x.1,x.2)) at hm
  obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
  rw [← he]
  exact hw x hx

theorem serialCoin_nonnegative {W X : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) {o : Nat} (ss : List (Stage X W A))
    (hok : HazardOK O ss) (y : Serial ss o) (x : X) :
    Nonnegative O (serialCoin ss y x).law := by
  have hf : Nonnegative O (alwaysFalse A).law := by
    exact coin_nonnegative O _ O.zero_le_one (O.refl _)
  induction ss with
  | nil => exact hf
  | cons s ss ih =>
    cases y with
    | inr tail => exact ih (fun z hz => hok z (by simp [hz])) tail
    | inl loc =>
      rcases loc with ⟨j,phase⟩
      cases phase with
      | inl u => exact hf
      | inr p =>
        rcases p with ⟨p,i,b⟩
        by_cases h : s.parentOf x = p ∧ i.val ≠ 0
        · simpa only [serialCoin, if_pos h] using
            coin_nonnegative O (s.hazard i.val) (hok s (by simp) _).1 (hok s (by simp) _).2
        · simpa only [serialCoin, if_neg h] using hf

abbrev Code {W X : Type} {A : WeightAlgebra W} (ss : List (Stage X W A))
    (o : Nat) := Fin (codeCard (serialCode ss o))

def decode {W X : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (i : Code ss o) : Serial ss o :=
  codeDecode (serialCode ss o) (rootAt o ho ss 0) i

noncomputable def codeStart {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) : Code ss o :=
  codeEncode (serialCode ss o) (rootAt o ho ss 0)

noncomputable def codeStep {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (law : FiniteLaw A X) : Code ss o → FiniteLaw A (Code ss o) :=
  bosRowLaw A (serialMachine o ho ss value) law
    (serialZero ho ss value) (serialNorm ho ss value)

noncomputable def codeHorizon {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (law : FiniteLaw A X) (t : Nat) : FiniteLaw A (Code ss o) :=
  horizonLaw A (codeStep ho ss value law) (codeStart ho ss) t

theorem codeHorizon_actual {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (law : FiniteLaw A X) (t : Nat) :
    codeHorizon ho ss value law t =
      bosOrdinaryLaw A (serialMachine o ho ss value) law
        (serialZero ho ss value) (serialNorm ho ss value) t := rfl

theorem codeStep_reader {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (law : FiniteLaw A X) (i : Code ss o) (f : Serial ss o → W) :
    expectation A (codeStep ho ss value law i) (fun j => f (decode ho ss j)) =
      expectation A (serialLaw ho ss law (decode ho ss i)) f :=
  compiledSerial_row ho ss value law i f

theorem codeStep_nonnegative {W X : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (hok : HazardOK O ss) (value : Fin o → W) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (i : Code ss o) :
    Nonnegative O (codeStep ho ss value law i) := by
  unfold codeStep bosRowLaw
  apply nonnegative_bind O _ _ hw
  intro x
  apply lawMap_nonnegative O
  exact serialCoin_nonnegative O ss hok (decode ho ss i) x

theorem decode_start {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) :
    decode ho ss (codeStart ho ss) = rootAt o ho ss 0 :=
  codeDecode_encode _ _ _

def codeActive {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (i : Code ss o) : Bool :=
  serialActive ss (decode ho ss i)

theorem code_dead_zero {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (value : Fin o → W) (law : FiniteLaw A X) (hw : Nonnegative O law) (t : Nat) :
    expectation A (codeHorizon ho ss value law t) (fun i => dead law ss (decode ho ss i)) = A.zero := by
  have h := horizon_harmonic A (codeStep ho ss value law) (codeStart ho ss)
    (fun _ => True) trivial (by intro x hx a ha; exact Or.inr trivial)
    (fun i => dead law ss (decode ho ss i))
    (by intro i hi; rw [codeStep_reader]; exact serial_dead_harmonic I law hw ho ss _) t
  change expectation A (codeHorizon ho ss value law t) _ = _ at h
  rw [decode_start, root_dead] at h
  exact h

theorem code_occupation_eq {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (value : Fin o → W) (law : FiniteLaw A X) (hw : Nonnegative O law) (t : Nat) :
    expectation A (codeHorizon ho ss value law t) (indicator A (codeActive ho ss)) =
      expectation A (codeHorizon ho ss value law t) (fun i => charged law ss (decode ho ss i)) := by
  have he : (fun i => A.add (charged law ss (decode ho ss i))
    (dead law ss (decode ho ss i))) = indicator A (codeActive ho ss) := by
    funext i
    exact charged_add_dead law ss _
  have h := congrArg (expectation A (codeHorizon ho ss value law t)) he
  rw [expectation_add, code_dead_zero I ho ss value law hw t, A.add_zero] at h
  exact h.symm

theorem codeCost_eq {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (value : Fin o → W) (law : FiniteLaw A X) (hw : Nonnegative O law) (t : Nat) :
    horizonCost A (codeStep ho ss value law) (codeStart ho ss)
      (indicator A (codeActive ho ss)) t =
    horizonCost A (codeStep ho ss value law) (codeStart ho ss)
      (fun i => charged law ss (decode ho ss i)) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change A.add (horizonCost A _ _ (indicator A (codeActive ho ss)) t)
      (expectation A (codeHorizon ho ss value law t) (indicator A (codeActive ho ss))) =
      A.add (horizonCost A _ _ (fun i => charged law ss (decode ho ss i)) t)
      (expectation A (codeHorizon ho ss value law t) (fun i => charged law ss (decode ho ss i)))
    rw [ih, code_occupation_eq I ho ss value law hw t]

theorem compiled_work_balance {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (value : Fin o → W) (law : FiniteLaw A X) (hw : Nonnegative O law) (t : Nat) :
    A.add (horizonCost A (codeStep ho ss value law) (codeStart ho ss)
      (indicator A (codeActive ho ss)) t)
      (expectation A (codeHorizon ho ss value law t)
        (fun i => serialWork I law ss (decode ho ss i))) = totalWork I law ss := by
  rw [codeCost_eq I ho ss value law hw t]
  have h := horizon_work_balance A (codeStep ho ss value law) (codeStart ho ss)
    (fun _ => True) trivial (by intro x hx a ha; exact Or.inr trivial)
    (fun i => charged law ss (decode ho ss i))
    (fun i => serialWork I law ss (decode ho ss i))
    (by intro i hi; rw [codeStep_reader]; exact serial_work_drift I law hw ho ss _) t
  rw [decode_start, root_work] at h
  exact h

theorem compiled_work_upper {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (hok : HazardOK O ss) (value : Fin o → W) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (t : Nat) :
    O.le (horizonCost A (codeStep ho ss value law) (codeStart ho ss)
      (indicator A (codeActive ho ss)) t) (uniformWork ss) := by
  rw [codeCost_eq I ho ss value law hw t]
  have h := horizon_work_upper O (codeStep ho ss value law) (codeStart ho ss)
    (fun _ => True) trivial (by intro x hx a ha; exact Or.inr trivial)
    (codeStep_nonnegative O ho ss hok value law hw)
    (fun i => charged law ss (decode ho ss i))
    (fun i => serialWork I law ss (decode ho ss i))
    (by intro i hi; exact serialWork_nonnegative I law hw ss hok _)
    (by intro i hi; rw [codeStep_reader]; exact serial_work_drift I law hw ho ss _) t
  rw [decode_start, root_work] at h
  exact O.trans _ _ _ h (totalWork_upper I law ss hok)

theorem code_absorbed_active {W X : Type} {A : WeightAlgebra W} {o : Nat}
    (ho : 0 < o) (ss : List (Stage X W A)) (value : Fin o → W)
    (law : FiniteLaw A X) (i : Code ss o) (hi : codeActive ho ss i = false) :
    expectation A (codeStep ho ss value law i) (indicator A (codeActive ho ss)) =
      indicator A (codeActive ho ss) i := by
  change expectation A (codeStep ho ss value law i)
    (fun j => indicator A (serialActive ss) (decode ho ss j)) = _
  rw [codeStep_reader]
  unfold serialLaw
  rw [expectation_bind]
  have h : (fun x => expectation A (rawRow ho ss (decode ho ss i) x)
    (indicator A (serialActive ss))) = (fun _ => indicator A (codeActive ho ss) i) := by
    funext x
    unfold rawRow
    rw [expect_map]
    have he : (fun b => indicator A (serialActive ss) (serialStep o ho ss (decode ho ss i) x b)) =
        (fun _ => indicator A (codeActive ho ss) i) := by
      funext b
      rw [serial_absorbing ho ss _ hi x b]
      rfl
    rw [he, expect_const]
  rw [h, expect_const]

theorem compiled_absorption_budget {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) {o : Nat} (ho : 0 < o) (ss : List (Stage X W A))
    (hok : HazardOK O ss) (value : Fin o → W) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (t : Nat) :
    O.le (repeatedAdd A (expectation A (codeHorizon ho ss value law t)
      (indicator A (codeActive ho ss))) t) (uniformWork ss) := by
  have h := repeat_le_horizonCost O (codeStep ho ss value law) (codeStart ho ss)
    (indicator A (codeActive ho ss)) t
    (fun i hi => survival_le_earlier O (codeStep ho ss value law)
      (codeStep_nonnegative O ho ss hok value law hw)
      (codeActive ho ss) (code_absorbed_active ho ss value law)
      (codeStart ho ss) t i hi) t (Nat.le_refl t)
  exact O.trans _ _ _ h (compiled_work_upper I ho ss hok value law hw t)

end ReverseHierarchicalEntropy.FiniteCompiledSerialBudget

#print axioms ReverseHierarchicalEntropy.FiniteCompiledSerialBudget.codeStep_nonnegative
#print axioms ReverseHierarchicalEntropy.FiniteCompiledSerialBudget.code_dead_zero
#print axioms ReverseHierarchicalEntropy.FiniteCompiledSerialBudget.compiled_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteCompiledSerialBudget.compiled_work_upper
#print axioms ReverseHierarchicalEntropy.FiniteCompiledSerialBudget.compiled_absorption_budget

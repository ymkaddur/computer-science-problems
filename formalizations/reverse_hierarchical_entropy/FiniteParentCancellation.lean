import FiniteSerialHarmonic

/-! Exact finite grouping of the selecting law, with zero-parent
cancellation. No positivity cutoff, no rational approximation and no
conditional waiting-time theorem are needed. -/
namespace ReverseHierarchicalEntropy.FiniteParentCancellation
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteSerialHarmonic

def sumFin {W : Type} (A : WeightAlgebra W) :
    (n : Nat) → (Fin n → W) → W
  | 0, _ => A.zero
  | n+1, f => A.add (sumFin A n (fun i => f i.castSucc)) (f (Fin.last n))

theorem sumFin_zero {W : Type} (A : WeightAlgebra W) (n : Nat) :
    sumFin A n (fun _ => A.zero) = A.zero := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumFin, ih, A.add_zero]

theorem sumFin_const {W : Type} (A : WeightAlgebra W) (n : Nat) (c : W) :
    sumFin A n (fun _ => c) = repeatedAdd A c n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumFin, repeatedAdd, ih]

theorem sumFin_mono {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (n : Nat) (f g : Fin n → W)
    (h : ∀ i, O.le (f i) (g i)) : O.le (sumFin A n f) (sumFin A n g) := by
  induction n with
  | zero => exact O.refl _
  | succ n ih =>
    exact O.add_mono _ _ _ _
      (ih _ _ (fun i => h i.castSucc)) (h (Fin.last n))

theorem sumFin_pick {W : Type} (A : WeightAlgebra W) (n : Nat)
    (x : Fin n) (f : Fin n → W) :
    sumFin A n (fun i => if i = x then f i else A.zero) = f x := by
  induction n with
  | zero => exact Fin.elim0 x
  | succ n ih =>
    by_cases h : x.val = n
    · have he : x = Fin.last n := Fin.ext h
      subst x
      have hh : (fun i : Fin n =>
        if i.castSucc = Fin.last n then f i.castSucc else A.zero) =
        (fun _ => A.zero) := by
        funext i
        have hn : i.castSucc ≠ Fin.last n := by
          intro he
          have hv := congrArg Fin.val he
          have hi := i.isLt
          simp at hv
          omega
        simp [hn]
      change A.add (sumFin A n _) (if Fin.last n = Fin.last n then f (Fin.last n) else A.zero) = _
      rw [hh, sumFin_zero]
      simp [A.zero_add]
    · have hx : x.val < n := by have hi := x.isLt; omega
      let y : Fin n := ⟨x.val,hx⟩
      have hy : y.castSucc = x := Fin.ext rfl
      have hlast : Fin.last n ≠ x := by
        intro he
        exact h (congrArg Fin.val he.symm)
      have hh : (fun i : Fin n =>
        if i.castSucc = x then f i.castSucc else A.zero) =
        (fun i => if i = y then f i.castSucc else A.zero) := by
        funext i
        have he : i.castSucc = x ↔ i = y := by
          rw [← hy]
          constructor
          · intro hz
            exact Fin.ext (congrArg (fun z : Fin (n+1) => z.val) hz)
          · intro hz
            rw [hz]
        simp only [he]
      change A.add (sumFin A n _) (if Fin.last n = x then f (Fin.last n) else A.zero) = _
      rw [hh, ih y (fun i => f i.castSucc), hy]
      simp [hlast, A.add_zero]

theorem expect_sumFin {W X : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A X) (n : Nat) (f : Fin n → X → W) :
    expectation A law (fun x => sumFin A n (fun i => f i x)) =
      sumFin A n (fun i => expectation A law (f i)) := by
  induction n with
  | zero => exact expect_const A law A.zero
  | succ n ih =>
    change expectation A law (fun x => A.add
      (sumFin A n (fun i => f i.castSucc x)) (f (Fin.last n) x)) = _
    rw [expectation_add, ih (fun i => f i.castSucc)]
    rfl

def parentMass {W X : Type} {A : WeightAlgebra W}
    (s : Stage X W A) (law : FiniteLaw A X) (p : Fin s.parents) : W :=
  (lawHit law (stageMark s p)).p1

theorem parentMass_eq {W X : Type} {A : WeightAlgebra W}
    (s : Stage X W A) (law : FiniteLaw A X) (p : Fin s.parents) :
    expectation A law (fun x => if s.parentOf x = p then A.one else A.zero) =
      parentMass s law p := by
  have h := expectation_marked A law (stageMark s p)
    (fun z => match z with | none => A.zero | some _ => A.one)
  simp only [markEval, A.mul_zero, A.mul_one, A.zero_add] at h
  have he : (fun x => match stageMark s p x with | none => A.zero | some _ => A.one) =
      (fun x => if s.parentOf x = p then A.one else A.zero) := by
    funext x
    by_cases hx : s.parentOf x = p <;> simp [stageMark, hx]
  rw [he] at h
  exact h

theorem parentMass_nonnegative {W X : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (s : Stage X W A) (law : FiniteLaw A X)
    (hw : Nonnegative O law) (p : Fin s.parents) :
    O.le A.zero (parentMass s law p) := by
  exact hit_nonnegative O _ (markWeights_nonnegative A O (stageMark s p) law.atoms hw)

theorem parent_group {W X : Type} {A : WeightAlgebra W}
    (s : Stage X W A) (law : FiniteLaw A X) (f : Fin s.parents → W) :
    expectation A law (fun x => f (s.parentOf x)) =
      sumFin A s.parents (fun p => A.mul (parentMass s law p) (f p)) := by
  let g := fun (p : Fin s.parents) (x : X) =>
    if s.parentOf x = p then f p else A.zero
  have hsum : (fun x => sumFin A s.parents (fun p => g p x)) =
      (fun x => f (s.parentOf x)) := by
    funext x
    have hh : (fun p => g p x) = (fun p => if p = s.parentOf x then f p else A.zero) := by
      funext p
      simp only [g, eq_comm]
    rw [hh, sumFin_pick]
  rw [← hsum, expect_sumFin]
  apply congrArg (sumFin A s.parents)
  funext p
  have hh : g p = (fun x => A.mul (if s.parentOf x = p then A.one else A.zero) (f p)) := by
    funext x
    by_cases hx : s.parentOf x = p <;> simp [g, hx, A.one_mul, A.zero_mul]
  rw [hh, expectation_scale_right, parentMass_eq]

noncomputable def parentScale {W X : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (s : Stage X W A) (law : FiniteLaw A X) (p : Fin s.parents) : W := by
  classical
  exact if parentMass s law p = A.zero then A.zero else I.inv (parentMass s law p)

noncomputable def parentLive {W X : Type} {A : WeightAlgebra W}
    (s : Stage X W A) (law : FiniteLaw A X) (p : Fin s.parents) : W := by
  classical
  exact if parentMass s law p = A.zero then A.zero else A.one

noncomputable def parentDead {W X : Type} {A : WeightAlgebra W}
    (s : Stage X W A) (law : FiniteLaw A X) (p : Fin s.parents) : W := by
  classical
  exact if parentMass s law p = A.zero then A.one else A.zero

theorem parent_cancel {W X : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (s : Stage X W A) (law : FiniteLaw A X) (p : Fin s.parents) (c : W) :
    A.mul (parentMass s law p) (A.mul c (parentScale I s law p)) =
      A.mul (parentLive s law p) c := by
  classical
  by_cases h : parentMass s law p = A.zero
  · simp [parentScale, parentLive, h, A.zero_mul]
  · have hh := I.right_inverse _ h
    simp only [parentScale, parentLive, if_neg h, A.one_mul]
    rw [← A.mul_assoc, I.mul_comm (parentMass s law p) c, A.mul_assoc, hh, A.mul_one]

theorem parentScale_nonnegative {W X : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (s : Stage X W A) (law : FiniteLaw A X) (hw : Nonnegative O law)
    (p : Fin s.parents) : O.le A.zero (parentScale I s law p) := by
  classical
  by_cases h : parentMass s law p = A.zero
  · simp only [parentScale, if_pos h]; exact O.refl _
  · simp only [parentScale, if_neg h]
    exact I.inverse_nonnegative _ (parentMass_nonnegative O s law hw p)

theorem parentLive_add_dead {W X : Type} {A : WeightAlgebra W}
    (s : Stage X W A) (law : FiniteLaw A X) (p : Fin s.parents) :
    A.add (parentLive s law p) (parentDead s law p) = A.one := by
  classical
  by_cases h : parentMass s law p = A.zero <;>
    simp [parentLive, parentDead, h, A.add_zero, A.zero_add]

theorem root_dead_zero {W X : Type} {A : WeightAlgebra W}
    (s : Stage X W A) (law : FiniteLaw A X) :
    expectation A law (fun x => parentDead s law (s.parentOf x)) = A.zero := by
  classical
  rw [parent_group]
  have h : (fun p => A.mul (parentMass s law p) (parentDead s law p)) = (fun _ => A.zero) := by
    funext p
    by_cases hp : parentMass s law p = A.zero <;>
      simp [parentDead, hp, A.zero_mul, A.mul_zero]
  rw [h, sumFin_zero]

theorem root_inverse_cancel {W X : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (s : Stage X W A) (law : FiniteLaw A X) (c : W) :
    expectation A law (fun x => A.mul c (parentScale I s law (s.parentOf x))) =
      sumFin A s.parents (fun p => A.mul (parentLive s law p) c) := by
  rw [parent_group s law (fun p => A.mul c (parentScale I s law p))]
  apply congrArg (sumFin A s.parents)
  funext p
  exact parent_cancel I s law p c

theorem root_inverse_bound {W X : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (s : Stage X W A) (law : FiniteLaw A X) (c : W)
    (hc : O.le A.zero c) :
    O.le (expectation A law (fun x => A.mul c (parentScale I s law (s.parentOf x))))
      (repeatedAdd A c s.parents) := by
  rw [root_inverse_cancel, ← sumFin_const]
  apply sumFin_mono O
  intro p
  classical
  by_cases h : parentMass s law p = A.zero
  · simpa [parentLive, h, A.zero_mul] using hc
  · simpa [parentLive, h, A.one_mul] using O.refl c

end ReverseHierarchicalEntropy.FiniteParentCancellation

#print axioms ReverseHierarchicalEntropy.FiniteParentCancellation.parent_group
#print axioms ReverseHierarchicalEntropy.FiniteParentCancellation.root_dead_zero
#print axioms ReverseHierarchicalEntropy.FiniteParentCancellation.root_inverse_cancel
#print axioms ReverseHierarchicalEntropy.FiniteParentCancellation.root_inverse_bound

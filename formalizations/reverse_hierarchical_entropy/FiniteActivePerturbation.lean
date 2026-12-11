import FiniteEventMonotonicity

/-!
Finite positive-weight proof of absorption-weighted perturbation. Input laws
are represented by the two projections of a normalized coupling. The common
input-conditioned rows are used literally, and mismatch mass is calculated
from the coupling. No signed norm, matrix inverse, topology or measure
library is used. Concrete maximal-coupling construction and real/entropy
instantiation are distinct from this module.
-/

namespace ReverseHierarchicalEntropy.FiniteActivePerturbation

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteEventMonotonicity

def UnitReader {W S : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (f : S → W) : Prop :=
  ∀ s, O.le A.zero (f s) ∧ O.le (f s) A.one

theorem atoms_const {W S : Type} (A : WeightAlgebra W)
    (xs : List (S × W)) (c : W) :
    expectAtoms A (fun _ => c) xs = A.mul (wsum A (xs.map Prod.snd)) c := by
  induction xs with
  | nil => simp [expectAtoms, wsum, A.zero_mul]
  | cons x xs ih =>
    simp only [expectAtoms, List.map_cons, wsum, ih, A.right_distrib]

theorem expect_const {W S : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A S) (c : W) :
    expectation A law (fun _ => c) = c := by
  unfold expectation
  rw [atoms_const, law.normalized, A.one_mul]

theorem expect_le {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A S) (hw : Nonnegative O law)
    (f g : S → W) (h : ∀ s, O.le (f s) (g s)) :
    O.le (expectation A law f) (expectation A law g) := by
  exact expectation_mono_on_support O law (fun _ => True)
    (by intro a ha; exact Or.inr trivial) hw f g (fun s _ => h s)

theorem expect_unit {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A S) (hw : Nonnegative O law)
    (f : S → W) (hf : UnitReader O f) :
    O.le A.zero (expectation A law f) ∧ O.le (expectation A law f) A.one := by
  have h0 := expect_le O law hw (fun _ => A.zero) f (fun s => (hf s).1)
  have h1 := expect_le O law hw f (fun _ => A.one) (fun s => (hf s).2)
  rw [expect_const] at h0 h1
  exact ⟨h0, h1⟩

theorem indicator_unit {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (b : S → Bool) : UnitReader O (indicator A b) := by
  intro s
  cases h : b s
  · simpa [indicator, h] using
      And.intro (O.refl A.zero) O.zero_le_one
  · simpa [indicator, h] using
      And.intro O.zero_le_one (O.refl A.one)

theorem atoms_scaleReader {W S : Type} (A : WeightAlgebra W)
    (comm : ∀ a b, A.mul a b = A.mul b a)
    (xs : List (S × W)) (d : W) (f : S → W) :
    expectAtoms A (fun s => A.mul d (f s)) xs =
      A.mul d (expectAtoms A f xs) := by
  induction xs with
  | nil => simp [expectAtoms, A.mul_zero]
  | cons x xs ih =>
    simp only [expectAtoms, ih, A.left_distrib]
    rw [← A.mul_assoc, comm x.2 d, A.mul_assoc]

theorem expect_scaleReader {W S : Type} (A : WeightAlgebra W)
    (comm : ∀ a b, A.mul a b = A.mul b a)
    (law : FiniteLaw A S) (d : W) (f : S → W) :
    expectation A law (fun s => A.mul d (f s)) =
      A.mul d (expectation A law f) :=
  atoms_scaleReader A comm law.atoms d f

def leftStep {W X S : Type} {A : WeightAlgebra W}
    (joint : FiniteLaw A (X × X)) (K : S → X → FiniteLaw A S)
    (s : S) : FiniteLaw A S :=
  lawBind joint (fun xy => K s xy.1)

def rightStep {W X S : Type} {A : WeightAlgebra W}
    (joint : FiniteLaw A (X × X)) (K : S → X → FiniteLaw A S)
    (s : S) : FiniteLaw A S :=
  lawBind joint (fun xy => K s xy.2)

def mismatch {W X : Type} {A : WeightAlgebra W} [DecidableEq X]
    (joint : FiniteLaw A (X × X)) : W :=
  expectation A joint (indicator A (fun xy => decide (xy.1 ≠ xy.2)))

theorem mismatch_nonnegative {W X : Type} {A : WeightAlgebra W} [DecidableEq X]
    (O : WeightOrder A) (joint : FiniteLaw A (X × X))
    (hw : Nonnegative O joint) : O.le A.zero (mismatch joint) :=
  (expect_unit O joint hw _ (indicator_unit O _)).1

theorem coupled_rows {W X S : Type} {A : WeightAlgebra W} [DecidableEq X]
    (O : WeightOrder A) (joint : FiniteLaw A (X × X))
    (hj : Nonnegative O joint)
    (K : S → X → FiniteLaw A S) (hk : ∀ s x, Nonnegative O (K s x))
    (active : S → Bool)
    (habs : ∀ s, active s = false → ∀ x, K s x = lawPure s)
    (f : S → W) (hf : UnitReader O f) (s : S) :
    O.le (expectation A (leftStep joint K s) f)
      (A.add (expectation A (rightStep joint K s) f)
        (A.mul (mismatch joint) (indicator A active s))) := by
  cases ha : active s
  · have hl : expectation A (leftStep joint K s) f = f s := by
      unfold leftStep
      rw [expectation_bind]
      simp only [habs s ha, expectation_pure, expect_const]
    have hr : expectation A (rightStep joint K s) f = f s := by
      unfold rightStep
      rw [expectation_bind]
      simp only [habs s ha, expectation_pure, expect_const]
    rw [hl, hr]
    simpa [indicator, ha, A.mul_zero, A.add_zero] using O.refl (f s)
  · have h := expect_le O joint hj
      (fun xy => expectation A (K s xy.1) f)
      (fun xy => A.add (expectation A (K s xy.2) f)
        (indicator A (fun xy : X × X => decide (xy.1 ≠ xy.2)) xy)) (by
        intro xy
        by_cases he : xy.1 = xy.2
        · simpa [indicator, he, A.add_zero] using
            O.refl (expectation A (K s xy.2) f)
        · have hb := (expect_unit O (K s xy.1) (hk s xy.1) f hf).2
          have hc := (expect_unit O (K s xy.2) (hk s xy.2) f hf).1
          have hd := O.add_mono A.zero (expectation A (K s xy.2) f)
            A.one A.one hc (O.refl _)
          rw [A.zero_add] at hd
          simpa [indicator, he] using O.trans _ _ _ hb hd)
    rw [expectation_add] at h
    simpa [leftStep, rightStep, expectation_bind, mismatch, indicator, ha, A.mul_one] using h

/-- Finite telescoping in the dual, positive-reader representation. The
    reference occupation is that of Q, even though the test is propagated
    by P in the induction. -/
theorem prefix_bound {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (comm : ∀ a b, A.mul a b = A.mul b a)
    (P Q : S → FiniteLaw A S) (hp : ∀ s, Nonnegative O (P s))
    (hq : ∀ s, Nonnegative O (Q s))
    (active : S → Bool) (d : W)
    (hrow : ∀ (f : S → W), UnitReader O f → ∀ s,
      O.le (expectation A (P s) f)
        (A.add (expectation A (Q s) f) (A.mul d (indicator A active s))))
    (start : S) (t : Nat) (f : S → W) (hf : UnitReader O f) :
    O.le (expectation A (horizonLaw A P start t) f)
      (A.add (expectation A (horizonLaw A Q start t) f)
        (A.mul d (horizonCost A Q start (indicator A active) t))) := by
  induction t generalizing f with
  | zero =>
    simpa [horizonLaw, horizonCost, expectation_pure, A.mul_zero, A.add_zero] using
      O.refl (f start)
  | succ t ih =>
    let qp := horizonLaw A Q start t
    let pf := fun s => expectation A (P s) f
    let qf := fun s => expectation A (Q s) f
    let a := indicator A active
    have hu : UnitReader O pf := fun s => expect_unit O (P s) (hp s) f hf
    have hprev := ih pf hu
    have hlocal := expect_le O qp (horizon_nonnegative O Q start hq t)
      pf (fun s => A.add (qf s) (A.mul d (a s))) (hrow f hf)
    rw [expectation_add, expect_scaleReader A comm] at hlocal
    have h := O.trans _ _ _ hprev
      (O.add_mono _ _ _ _ hlocal (O.refl _))
    change O.le (expectation A (horizonLaw A P start t) pf)
      (A.add (A.add (expectation A qp qf) (A.mul d (expectation A qp a)))
        (A.mul d (horizonCost A Q start a t))) at h
    rw [A.add_assoc, A.add_comm (A.mul d (expectation A qp a))
      (A.mul d (horizonCost A Q start a t)), ← A.left_distrib] at h
    change O.le (expectation A (lawBind (horizonLaw A P start t) P) f)
      (A.add (expectation A (lawBind (horizonLaw A Q start t) Q) f)
        (A.mul d (A.add (horizonCost A Q start a t) (expectation A qp a))))
    rw [expectation_bind, expectation_bind]
    exact h

theorem coupled_prefix_bound {W X S : Type} {A : WeightAlgebra W}
    [DecidableEq X] (O : WeightOrder A) (comm : ∀ a b, A.mul a b = A.mul b a)
    (joint : FiniteLaw A (X × X)) (hj : Nonnegative O joint)
    (K : S → X → FiniteLaw A S) (hk : ∀ s x, Nonnegative O (K s x))
    (active : S → Bool)
    (habs : ∀ s, active s = false → ∀ x, K s x = lawPure s)
    (start : S) (t : Nat) (f : S → W) (hf : UnitReader O f) :
    O.le (expectation A (horizonLaw A (leftStep joint K) start t) f)
      (A.add (expectation A (horizonLaw A (rightStep joint K) start t) f)
        (A.mul (mismatch joint)
          (horizonCost A (rightStep joint K) start (indicator A active) t))) := by
  exact prefix_bound O comm _ _
    (fun s => nonnegative_bind O joint _ hj (fun xy => hk s xy.1))
    (fun s => nonnegative_bind O joint _ hj (fun xy => hk s xy.2))
    active (mismatch joint) (coupled_rows O joint hj K hk active habs)
    start t f hf

/-- With a finite work envelope under Q, transfer an included bad event
    from Q to P using its actual input coupling. -/
theorem coupled_risk_transfer {W X S : Type} {A : WeightAlgebra W}
    [DecidableEq X] (O : WeightOrder A) (comm : ∀ a b, A.mul a b = A.mul b a)
    (joint : FiniteLaw A (X × X)) (hj : Nonnegative O joint)
    (K : S → X → FiniteLaw A S) (hk : ∀ s x, Nonnegative O (K s x))
    (active : S → Bool)
    (habs : ∀ s, active s = false → ∀ x, K s x = lawPure s)
    (start : S) (t : Nat) (small large : S → Bool)
    (incl : ∀ s, small s = true → large s = true)
    (B T : W)
    (hrisk : O.le (expectation A (horizonLaw A (rightStep joint K) start t)
      (indicator A large)) B)
    (hwork : O.le (horizonCost A (rightStep joint K) start (indicator A active) t) T) :
    O.le (expectation A (horizonLaw A (leftStep joint K) start t)
      (indicator A small)) (A.add B (A.mul (mismatch joint) T)) := by
  have h := coupled_prefix_bound O comm joint hj K hk active habs start t
    (indicator A small) (indicator_unit O small)
  have hn := horizon_nonnegative O (rightStep joint K) start
    (fun s => nonnegative_bind O joint _ hj (fun xy => hk s xy.2)) t
  have he := eventMass_mono O _ hn small large incl
  exact O.trans _ _ _ h
    (O.add_mono _ _ _ _ (O.trans _ _ _ he hrisk)
      (O.mul_mono_left _ _ _ (mismatch_nonnegative O joint hj) hwork))

end ReverseHierarchicalEntropy.FiniteActivePerturbation

#print axioms ReverseHierarchicalEntropy.FiniteActivePerturbation.coupled_rows
#print axioms ReverseHierarchicalEntropy.FiniteActivePerturbation.prefix_bound
#print axioms ReverseHierarchicalEntropy.FiniteActivePerturbation.coupled_prefix_bound
#print axioms ReverseHierarchicalEntropy.FiniteActivePerturbation.coupled_risk_transfer

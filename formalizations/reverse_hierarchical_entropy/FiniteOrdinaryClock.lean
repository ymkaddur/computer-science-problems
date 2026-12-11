import ShannonIntegratedBridge

/-!
Finite ordinary-time semantics for the actual binary-coin machine.

Unlike the earlier natural-number risk adapter, the horizon law below is
constructed from the transition and input laws. The weight algebra is
generic: normalization alone does not imply order/nonnegativity. The
local Shannon harmonic and work-potential identities and the real order
inequalities are separate written obligations in the companion note.
-/

namespace ReverseHierarchicalEntropy.FiniteOrdinaryClock

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.ShannonIntegratedBridge

def expectAtoms {W α : Type} (A : WeightAlgebra W)
    (f : α → W) : List (α × W) → W
  | [] => A.zero
  | atom :: rest => A.add (A.mul atom.2 (f atom.1)) (expectAtoms A f rest)

def expectation {W α : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (f : α → W) : W :=
  expectAtoms A f law.atoms

theorem expectAtoms_append {W α : Type} (A : WeightAlgebra W)
    (f : α → W) (xs ys : List (α × W)) :
    expectAtoms A f (xs ++ ys) =
      A.add (expectAtoms A f xs) (expectAtoms A f ys) := by
  induction xs with
  | nil => simp [expectAtoms, A.zero_add]
  | cons x xs ih => simp [expectAtoms, ih, A.add_assoc]

theorem expectAtoms_scale {W α : Type} (A : WeightAlgebra W)
    (f : α → W) (a : W) (xs : List (α × W)) :
    expectAtoms A f (scaleAtoms A a xs) = A.mul a (expectAtoms A f xs) := by
  induction xs with
  | nil => simp [scaleAtoms, expectAtoms, A.mul_zero]
  | cons x xs ih =>
      change A.add (A.mul (A.mul a x.2) (f x.1))
        (expectAtoms A f (scaleAtoms A a xs)) =
        A.mul a (A.add (A.mul x.2 (f x.1)) (expectAtoms A f xs))
      rw [ih, A.mul_assoc, A.left_distrib]

theorem expectAtoms_bind {W α β : Type} (A : WeightAlgebra W)
    (f : β → W) (xs : List (α × W))
    (kernel : α → FiniteLaw A β) :
    expectAtoms A f (bindAtoms A xs kernel) =
      expectAtoms A (fun x => expectation A (kernel x) f) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      have h : bindAtoms A (x :: xs) kernel =
          scaleAtoms A x.2 (kernel x.1).atoms ++ bindAtoms A xs kernel := by
        simp [bindAtoms]
      rw [h, expectAtoms_append, expectAtoms_scale, ih] <;> rfl

theorem expectation_bind {W α β : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (kernel : α → FiniteLaw A β) (f : β → W) :
    expectation A (lawBind law kernel) f =
      expectation A law (fun x => expectation A (kernel x) f) := by
  exact expectAtoms_bind A f law.atoms kernel

theorem expectation_pure {W α : Type} (A : WeightAlgebra W)
    (x : α) (f : α → W) :
    expectation A (lawPure (A := A) x) f = f x := by
  simp [expectation, lawPure, expectAtoms, A.one_mul, A.add_zero]

theorem add_four {W : Type} (A : WeightAlgebra W) (a b c d : W) :
    A.add (A.add a b) (A.add c d) =
      A.add (A.add a c) (A.add b d) := by
  calc
    A.add (A.add a b) (A.add c d) =
        A.add a (A.add b (A.add c d)) := A.add_assoc a b _
    _ = A.add a (A.add (A.add b c) d) :=
          congrArg (A.add a) (A.add_assoc b c d).symm
    _ = A.add a (A.add (A.add c b) d) := by rw [A.add_comm b c]
    _ = A.add a (A.add c (A.add b d)) :=
          congrArg (A.add a) (A.add_assoc c b d)
    _ = A.add (A.add a c) (A.add b d) := (A.add_assoc a c _).symm

theorem expectAtoms_add {W α : Type} (A : WeightAlgebra W)
    (f g : α → W) (xs : List (α × W)) :
    expectAtoms A (fun x => A.add (f x) (g x)) xs =
      A.add (expectAtoms A f xs) (expectAtoms A g xs) := by
  induction xs with
  | nil => simp [expectAtoms, A.zero_add]
  | cons x xs ih =>
      simp only [expectAtoms]
      rw [A.left_distrib, ih, add_four]

theorem expectation_add {W α : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (f g : α → W) :
    expectation A law (fun x => A.add (f x) (g x)) =
      A.add (expectation A law f) (expectation A law g) := by
  exact expectAtoms_add A f g law.atoms

/-! A zero-weight atom need not satisfy the reachable-state invariant. -/

def Supported {W α : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (good : α → Prop) : Prop :=
  ∀ atom ∈ law.atoms, atom.2 = A.zero ∨ good atom.1

theorem expectAtoms_congr_on_mass {W α : Type} (A : WeightAlgebra W)
    (f g : α → W) (xs : List (α × W))
    (h : ∀ atom ∈ xs, atom.2 = A.zero ∨ f atom.1 = g atom.1) :
    expectAtoms A f xs = expectAtoms A g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      have hhead : A.mul x.2 (f x.1) = A.mul x.2 (g x.1) := by
        rcases h x (by simp) with hz | he
        · simp only [hz, A.zero_mul]
        · rw [he]
      have htail : ∀ atom ∈ xs, atom.2 = A.zero ∨ f atom.1 = g atom.1 := by
        intro atom ha
        exact h atom (by simp [ha])
      simp only [expectAtoms]
      rw [hhead, ih htail]

theorem expectation_congr_on_support {W α : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (good : α → Prop)
    (hs : Supported A law good) (f g : α → W)
    (heq : ∀ x, good x → f x = g x) :
    expectation A law f = expectation A law g := by
  apply expectAtoms_congr_on_mass
  intro atom hm
  rcases hs atom hm with hz | hg
  · exact Or.inl hz
  · exact Or.inr (heq atom.1 hg)

theorem supported_pure {W α : Type} (A : WeightAlgebra W)
    (good : α → Prop) (x : α) (hx : good x) :
    Supported A (lawPure (A := A) x) good := by
  intro atom hm
  change atom ∈ [(x, A.one)] at hm
  have heq : atom = (x, A.one) := by simpa using hm
  rw [heq]
  exact Or.inr hx

theorem supported_bind {W α β : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (kernel : α → FiniteLaw A β)
    (good : α → Prop) (good' : β → Prop)
    (hs : Supported A law good)
    (hk : ∀ x, good x → Supported A (kernel x) good') :
    Supported A (lawBind law kernel) good' := by
  intro atom hm
  change atom ∈ bindAtoms A law.atoms kernel at hm
  unfold bindAtoms at hm
  rcases List.mem_flatMap.mp hm with ⟨parent, hp, hc⟩
  unfold scaleAtoms at hc
  rcases List.mem_map.mp hc with ⟨child, hchild, heq⟩
  rw [← heq]
  rcases hs parent hp with hz | hg
  · left
    change A.mul parent.2 child.2 = A.zero
    rw [hz, A.zero_mul]
  · rcases hk parent.1 hg child hchild with hz | hg'
    · left
      change A.mul parent.2 child.2 = A.zero
      rw [hz, A.mul_zero]
    · exact Or.inr hg'

/-! Finite prefixes; no stopped-time or measure-space import. -/

def horizonLaw {W α : Type} (A : WeightAlgebra W)
    (step : α → FiniteLaw A α) (start : α) : Nat → FiniteLaw A α
  | 0 => lawPure start
  | t + 1 => lawBind (horizonLaw A step start t) step

theorem horizon_supported {W α : Type} (A : WeightAlgebra W)
    (step : α → FiniteLaw A α) (start : α)
    (good : α → Prop) (hstart : good start)
    (hstep : ∀ s, good s → Supported A (step s) good)
    (t : Nat) : Supported A (horizonLaw A step start t) good := by
  induction t with
  | zero => exact supported_pure A good start hstart
  | succ t ih => exact supported_bind A _ step good good ih hstep

theorem horizon_harmonic {W α : Type} (A : WeightAlgebra W)
    (step : α → FiniteLaw A α) (start : α)
    (good : α → Prop) (hstart : good start)
    (hstep : ∀ s, good s → Supported A (step s) good)
    (H : α → W)
    (hharm : ∀ s, good s → expectation A (step s) H = H s)
    (t : Nat) :
    expectation A (horizonLaw A step start t) H = H start := by
  induction t with
  | zero => exact expectation_pure A start H
  | succ t ih =>
      change expectation A (lawBind (horizonLaw A step start t) step) H = H start
      rw [expectation_bind]
      calc
        expectation A (horizonLaw A step start t)
            (fun s => expectation A (step s) H) =
          expectation A (horizonLaw A step start t) H :=
            expectation_congr_on_support A _ good
              (horizon_supported A step start good hstart hstep t) _ _ hharm
        _ = H start := ih

theorem horizon_drift_step {W α : Type} (A : WeightAlgebra W)
    (step : α → FiniteLaw A α) (start : α)
    (good : α → Prop) (hstart : good start)
    (hstep : ∀ s, good s → Supported A (step s) good)
    (cost V : α → W)
    (hlocal : ∀ s, good s → V s = A.add (cost s) (expectation A (step s) V))
    (t : Nat) :
    expectation A (horizonLaw A step start t) V =
      A.add (expectation A (horizonLaw A step start t) cost)
        (expectation A (horizonLaw A step start (t + 1)) V) := by
  have heq := expectation_congr_on_support A (horizonLaw A step start t)
    good (horizon_supported A step start good hstart hstep t)
    V (fun s => A.add (cost s) (expectation A (step s) V)) hlocal
  rw [expectation_add, ← expectation_bind] at heq
  exact heq

def horizonCost {W α : Type} (A : WeightAlgebra W)
    (step : α → FiniteLaw A α) (start : α) (cost : α → W) : Nat → W
  | 0 => A.zero
  | t + 1 => A.add (horizonCost A step start cost t)
      (expectation A (horizonLaw A step start t) cost)

theorem horizon_work_balance {W α : Type} (A : WeightAlgebra W)
    (step : α → FiniteLaw A α) (start : α)
    (good : α → Prop) (hstart : good start)
    (hstep : ∀ s, good s → Supported A (step s) good)
    (cost V : α → W)
    (hlocal : ∀ s, good s → V s = A.add (cost s) (expectation A (step s) V))
    (t : Nat) :
    A.add (horizonCost A step start cost t)
      (expectation A (horizonLaw A step start t) V) = V start := by
  induction t with
  | zero =>
      change A.add A.zero (expectation A (lawPure (A := A) start) V) = V start
      rw [A.zero_add, expectation_pure]
  | succ t ih =>
      change A.add
        (A.add (horizonCost A step start cost t)
          (expectation A (horizonLaw A step start t) cost))
        (expectation A (horizonLaw A step start (t + 1)) V) = V start
      rw [A.add_assoc, ← horizon_drift_step A step start good hstart hstep cost V hlocal t, ih]

/-! Minimal ordered layer: the following laws are supplied by nonnegative
real weights. No probability-library or real-type import is required here. -/

structure WeightOrder {W : Type} (A : WeightAlgebra W) where
  le : W → W → Prop
  refl : ∀ a, le a a
  trans : ∀ a b c, le a b → le b c → le a c
  add_mono : ∀ a b c d, le a b → le c d → le (A.add a c) (A.add b d)
  mul_mono_left : ∀ a b c, le A.zero a → le b c → le (A.mul a b) (A.mul a c)
  zero_le_one : le A.zero A.one
  mul_nonnegative : ∀ a b, le A.zero a → le A.zero b → le A.zero (A.mul a b)

def Nonnegative {W α : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (law : FiniteLaw A α) : Prop :=
  ∀ atom ∈ law.atoms, O.le A.zero atom.2

theorem nonnegative_pure {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (x : α) : Nonnegative O (lawPure (A := A) x) := by
  intro atom hm
  change atom ∈ [(x, A.one)] at hm
  have heq : atom = (x, A.one) := by simpa using hm
  rw [heq]
  exact O.zero_le_one

theorem nonnegative_bind {W α β : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A α)
    (kernel : α → FiniteLaw A β)
    (hlaw : Nonnegative O law) (hk : ∀ s, Nonnegative O (kernel s)) :
    Nonnegative O (lawBind law kernel) := by
  intro atom hm
  change atom ∈ bindAtoms A law.atoms kernel at hm
  unfold bindAtoms at hm
  rcases List.mem_flatMap.mp hm with ⟨parent, hp, hc⟩
  unfold scaleAtoms at hc
  rcases List.mem_map.mp hc with ⟨child, hchild, heq⟩
  rw [← heq]
  exact O.mul_nonnegative parent.2 child.2 (hlaw parent hp)
    (hk parent.1 child hchild)

theorem horizon_nonnegative {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (step : α → FiniteLaw A α) (start : α)
    (hrow : ∀ s, Nonnegative O (step s)) (t : Nat) :
    Nonnegative O (horizonLaw A step start t) := by
  induction t with
  | zero => exact nonnegative_pure O start
  | succ t ih => exact nonnegative_bind O _ step ih hrow

theorem expectAtoms_mono_on_mass {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (f g : α → W) (xs : List (α × W))
    (hw : ∀ atom ∈ xs, O.le A.zero atom.2)
    (hf : ∀ atom ∈ xs, atom.2 = A.zero ∨ O.le (f atom.1) (g atom.1)) :
    O.le (expectAtoms A f xs) (expectAtoms A g xs) := by
  induction xs with
  | nil => exact O.refl _
  | cons x xs ih =>
      have hhead : O.le (A.mul x.2 (f x.1)) (A.mul x.2 (g x.1)) := by
        rcases hf x (by simp) with hz | he
        · simp only [hz, A.zero_mul]
          exact O.refl _
        · exact O.mul_mono_left x.2 _ _ (hw x (by simp)) he
      have htail := ih
        (fun atom hm => hw atom (by simp [hm]))
        (fun atom hm => hf atom (by simp [hm]))
      exact O.add_mono _ _ _ _ hhead htail

theorem expectation_mono_on_support {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A α) (good : α → Prop)
    (hs : Supported A law good) (hw : Nonnegative O law)
    (f g : α → W) (h : ∀ s, good s → O.le (f s) (g s)) :
    O.le (expectation A law f) (expectation A law g) := by
  apply expectAtoms_mono_on_mass O f g law.atoms hw
  intro atom hm
  rcases hs atom hm with hz | hg
  · exact Or.inl hz
  · exact Or.inr (h atom.1 hg)

theorem expectAtoms_zero {W α : Type} (A : WeightAlgebra W)
    (xs : List (α × W)) : expectAtoms A (fun _ => A.zero) xs = A.zero := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [expectAtoms, A.mul_zero, ih, A.zero_add]

theorem expectation_nonnegative {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A α) (good : α → Prop)
    (hs : Supported A law good) (hw : Nonnegative O law)
    (V : α → W) (hV : ∀ s, good s → O.le A.zero (V s)) :
    O.le A.zero (expectation A law V) := by
  have h := expectation_mono_on_support O law good hs hw
    (fun _ => A.zero) V hV
  change O.le (expectAtoms A (fun _ => A.zero) law.atoms) (expectation A law V) at h
  rw [expectAtoms_zero] at h
  exact h

theorem horizon_survival_monotone {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (step : α → FiniteLaw A α) (start : α)
    (good : α → Prop) (hstart : good start)
    (hs : ∀ s, good s → Supported A (step s) good)
    (hw : ∀ s, Nonnegative O (step s)) (active : α → W)
    (hactive : ∀ s, good s → O.le (expectation A (step s) active) (active s))
    (t : Nat) :
    O.le (expectation A (horizonLaw A step start (t + 1)) active)
      (expectation A (horizonLaw A step start t) active) := by
  change O.le (expectation A (lawBind (horizonLaw A step start t) step) active) _
  rw [expectation_bind]
  exact expectation_mono_on_support O _ good
    (horizon_supported A step start good hstart hs t)
    (horizon_nonnegative O step start hw t) _ _ hactive

def repeatedAdd {W : Type} (A : WeightAlgebra W) (x : W) : Nat → W
  | 0 => A.zero
  | t + 1 => A.add (repeatedAdd A x t) x

theorem repeat_le_horizonCost {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (step : α → FiniteLaw A α) (start : α) (cost : α → W)
    (endTime : Nat)
    (hdecrease : ∀ i, i ≤ endTime →
      O.le (expectation A (horizonLaw A step start endTime) cost)
        (expectation A (horizonLaw A step start i) cost))
    (t : Nat) (ht : t ≤ endTime) :
    O.le (repeatedAdd A (expectation A (horizonLaw A step start endTime) cost) t)
      (horizonCost A step start cost t) := by
  induction t with
  | zero => exact O.refl _
  | succ t ih =>
      exact O.add_mono _ _ _ _
        (ih (Nat.le_trans (Nat.le_succ t) ht))
        (hdecrease t (Nat.le_trans (Nat.le_succ t) ht))

theorem horizon_work_upper {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (step : α → FiniteLaw A α) (start : α)
    (good : α → Prop) (hstart : good start)
    (hs : ∀ s, good s → Supported A (step s) good)
    (hw : ∀ s, Nonnegative O (step s)) (cost V : α → W)
    (hV : ∀ s, good s → O.le A.zero (V s))
    (hlocal : ∀ s, good s → V s = A.add (cost s) (expectation A (step s) V))
    (t : Nat) : O.le (horizonCost A step start cost t) (V start) := by
  have hv := expectation_nonnegative O (horizonLaw A step start t) good
    (horizon_supported A step start good hstart hs t)
    (horizon_nonnegative O step start hw t) V hV
  have h := O.add_mono (horizonCost A step start cost t) _ A.zero _
    (O.refl _) hv
  rw [A.add_zero, horizon_work_balance A step start good hstart hs cost V hlocal t] at h
  exact h

theorem horizon_harmonic_interval {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (step : α → FiniteLaw A α) (start : α)
    (good : α → Prop) (hstart : good start)
    (hs : ∀ s, good s → Supported A (step s) good)
    (hw : ∀ s, Nonnegative O (step s))
    (H lower active : α → W)
    (hharm : ∀ s, good s → expectation A (step s) H = H s)
    (hlower : ∀ s, good s → O.le (lower s) (H s))
    (hupper : ∀ s, good s → O.le (H s) (A.add (lower s) (active s)))
    (t : Nat) :
    O.le (expectation A (horizonLaw A step start t) lower) (H start) ∧
    O.le (H start) (A.add (expectation A (horizonLaw A step start t) lower)
      (expectation A (horizonLaw A step start t) active)) := by
  have hs' := horizon_supported A step start good hstart hs t
  have hw' := horizon_nonnegative O step start hw t
  have hlow := expectation_mono_on_support O _ good hs' hw' lower H hlower
  have hupp := expectation_mono_on_support O _ good hs' hw'
    H (fun s => A.add (lower s) (active s)) hupper
  rw [horizon_harmonic A step start good hstart hs H hharm t] at hlow
  rw [horizon_harmonic A step start good hstart hs H hharm t, expectation_add] at hupp
  exact ⟨hlow, hupp⟩

/-! Actual ordinary-time law of the compiled binary-coin machine. -/

def bosRowLaw {W Input : Type} (A : WeightAlgebra W)
    (M : BinaryBOSMachine Input W) (inputLaw : FiniteLaw A Input)
    (coinZero : Fin M.stateCount → Input → W)
    (hnorm : ∀ s x, A.add (coinZero s x) (M.coinOne s x) = A.one)
    (s : Fin M.stateCount) : FiniteLaw A (Fin M.stateCount) :=
  lawBind inputLaw fun x =>
    lawMap (M.next s x) (binaryLaw (coinZero s x) (M.coinOne s x) (hnorm s x))

def bosOrdinaryLaw {W Input : Type} (A : WeightAlgebra W)
    (M : BinaryBOSMachine Input W) (inputLaw : FiniteLaw A Input)
    (coinZero : Fin M.stateCount → Input → W)
    (hnorm : ∀ s x, A.add (coinZero s x) (M.coinOne s x) = A.one)
    (t : Nat) : FiniteLaw A (Fin M.stateCount) :=
  horizonLaw A (bosRowLaw A M inputLaw coinZero hnorm) M.initial t

def indicator {W α : Type} (A : WeightAlgebra W) (event : α → Bool)
    (x : α) : W := if event x then A.one else A.zero

def bosDecoderEventMass {W Input : Type} (A : WeightAlgebra W)
    (M : BinaryBOSMachine Input W) (inputLaw : FiniteLaw A Input)
    (coinZero : Fin M.stateCount → Input → W)
    (hnorm : ∀ s x, A.add (coinZero s x) (M.coinOne s x) = A.one)
    (bad : W → Bool) (t : Nat) : W :=
  expectation A (bosOrdinaryLaw A M inputLaw coinZero hnorm t)
    (indicator A (fun s => bad (M.decoder s)))

noncomputable def shannonOrdinaryLaw {W : Type} (A : WeightAlgebra W)
    (params : ShannonParams) (program : ShannonProgram params W)
    (inputLaw : FiniteLaw A (Fin params.alphabetSize))
    (coinZero : Fin (directShannonBOS params program).stateCount →
      Fin params.alphabetSize → W)
    (hnorm : ∀ s x, A.add (coinZero s x)
      ((directShannonBOS params program).coinOne s x) = A.one)
    (t : Nat) : FiniteLaw A (Fin (directShannonBOS params program).stateCount) :=
  bosOrdinaryLaw A (directShannonBOS params program) inputLaw coinZero hnorm t

theorem shannonOrdinaryLaw_normalized {W : Type} (A : WeightAlgebra W)
    (params : ShannonParams) (program : ShannonProgram params W)
    (inputLaw : FiniteLaw A (Fin params.alphabetSize))
    (coinZero : Fin (directShannonBOS params program).stateCount →
      Fin params.alphabetSize → W)
    (hnorm : ∀ s x, A.add (coinZero s x)
      ((directShannonBOS params program).coinOne s x) = A.one)
    (t : Nat) :
    wsum A ((shannonOrdinaryLaw A params program inputLaw coinZero hnorm t).atoms.map
      Prod.snd) = A.one :=
  (shannonOrdinaryLaw A params program inputLaw coinZero hnorm t).normalized

end ReverseHierarchicalEntropy.FiniteOrdinaryClock

#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.expectation_bind
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.supported_bind
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.horizon_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.horizon_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.expectation_mono_on_support
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.horizon_work_upper
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.horizon_harmonic_interval
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.repeat_le_horizonCost
#print axioms ReverseHierarchicalEntropy.FiniteOrdinaryClock.shannonOrdinaryLaw_normalized

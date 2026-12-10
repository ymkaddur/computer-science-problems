import FiniteOrdinaryClock

/-!
Finite hazard/parity factory using the checked finite prefix clock.
All probabilities below are normalized data, not conclusions about risk.
The actual active carrier is a finite stage index and one parity bit.
No real or probability-library import is used in this module.
-/

namespace ReverseHierarchicalEntropy.FiniteParityFactory

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.LiteralStateBOS

structure Coin {W : Type} (A : WeightAlgebra W) where
  p0 : W
  p1 : W
  norm : A.add p0 p1 = A.one

def Coin.law {W : Type} {A : WeightAlgebra W} (c : Coin A) : FiniteLaw A Bool :=
  binaryLaw c.p0 c.p1 c.norm

def mix {W : Type} {A : WeightAlgebra W} (c : Coin A) (x y : W) : W :=
  A.add (A.mul c.p0 x) (A.mul c.p1 y)

theorem mix_same {W : Type} {A : WeightAlgebra W} (c : Coin A) (x : W) :
    mix c x x = x := by
  unfold mix
  rw [← A.right_distrib, c.norm, A.one_mul]

def choose {W α : Type} {A : WeightAlgebra W} (c : Coin A)
    (left right : FiniteLaw A α) : FiniteLaw A α :=
  lawBind c.law fun b => if b then right else left

theorem expect_choose {W α : Type} {A : WeightAlgebra W} (c : Coin A)
    (left right : FiniteLaw A α) (f : α → W) :
    expectation A (choose c left right) f =
      mix c (expectation A left f) (expectation A right f) := by
  unfold choose
  rw [expectation_bind]
  simp [Coin.law, binaryLaw, expectation, expectAtoms, mix, A.add_zero]

theorem coin_nonnegative {W : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (c : Coin A) (h0 : O.le A.zero c.p0) (h1 : O.le A.zero c.p1) :
    Nonnegative O c.law := by
  intro atom hm
  change atom ∈ [(false, c.p0), (true, c.p1)] at hm
  have h : atom = (false, c.p0) ∨ atom = (true, c.p1) := by simpa using hm
  rcases h with h | h
  · rw [h]; exact h0
  · rw [h]; exact h1

theorem choose_nonnegative {W α : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (c : Coin A) (hc : Nonnegative O c.law)
    (left right : FiniteLaw A α)
    (hl : Nonnegative O left) (hr : Nonnegative O right) :
    Nonnegative O (choose c left right) := by
  unfold choose
  apply nonnegative_bind O _ _ hc
  intro b
  cases b
  · exact hl
  · exact hr

/-- At stage k there are k optional stopping decisions followed by one mandatory
accepted observation. The index decreases exactly on a continued accepted step. -/
def terminalLaw {W : Type} {A : WeightAlgebra W}
    (bit : Coin A) (hazard : Nat → Coin A) : Nat → Bool → FiniteLaw A Bool
  | 0, b => choose bit (lawPure b) (lawPure (!b))
  | k + 1, b => choose bit
      (choose (hazard (k + 1)) (terminalLaw bit hazard k b) (lawPure b))
      (choose (hazard (k + 1)) (terminalLaw bit hazard k (!b)) (lawPure (!b)))

/-- The state type, not a list of all histories. -/
abbrev State (n : Nat) := (Fin (n + 1) × Bool) ⊕ Bool

def start (n : Nat) : State n := Sum.inl (Fin.last n, false)

def stateCode (n : Nat) : FinCode (State n) :=
  sumCode (prodCode (finCode (n + 1)) boolCode) boolCode

theorem stateCard (n : Nat) : codeCard (stateCode n) = (n + 1) * 2 + 2 := by
  simp [stateCode, codeCard_sum, codeCard_prod, codeCard_fin, codeCard_bool]

/-- The literal input-conditioned row for an accepted child label. The only
private coin is the stopping decision; the final stage is mandatory. -/
def afterAccepted {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) : State n → Bool → FiniteLaw A (State n)
  | Sum.inr b, _ => lawPure (Sum.inr b)
  | Sum.inl (⟨0, _⟩, b), x =>
      lawPure (Sum.inr (if x then !b else b))
  | Sum.inl (⟨k + 1, h⟩, b), x =>
      let i : Fin (n + 1) := ⟨k, Nat.lt_trans (Nat.lt_succ_self k) h⟩
      let b' := if x then !b else b
      choose (hazard (k + 1)) (lawPure (Sum.inl (i, b'))) (lawPure (Sum.inr b'))

def acceptedRow {W : Type} {A : WeightAlgebra W} (n : Nat)
    (bit : Coin A) (hazard : Nat → Coin A) (s : State n) : FiniteLaw A (State n) :=
  choose bit (afterAccepted n hazard s false) (afterAccepted n hazard s true)

/-- One ordinary step: reject consumes an input and leaves the state unchanged.
The hit and child coin are the grouped weights of the original input law. -/
def ordinaryRow {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hit bit : Coin A) (hazard : Nat → Coin A) (s : State n) :
    FiniteLaw A (State n) :=
  choose hit (lawPure s) (acceptedRow n bit hazard s)

/-- Explicit extension of any terminal reader, not supplied harmonic data. -/
def harmonicValue {W : Type} {A : WeightAlgebra W} (n : Nat)
    (bit : Coin A) (hazard : Nat → Coin A) (f : Bool → W) : State n → W
  | Sum.inl (i, b) => expectation A (terminalLaw bit hazard i.val b) f
  | Sum.inr b => f b

theorem accepted_harmonic {W : Type} {A : WeightAlgebra W} (n : Nat)
    (bit : Coin A) (hazard : Nat → Coin A) (f : Bool → W) (s : State n) :
    expectation A (acceptedRow n bit hazard s) (harmonicValue n bit hazard f) =
      harmonicValue n bit hazard f s := by
  cases s with
  | inr b => simp [acceptedRow, afterAccepted, expect_choose, expectation_pure, mix_same]
  | inl p =>
      rcases p with ⟨⟨k, hk⟩, b⟩
      cases k <;> simp [acceptedRow, afterAccepted, harmonicValue, terminalLaw,
        expect_choose, expectation_pure]

theorem ordinary_harmonic {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hit bit : Coin A) (hazard : Nat → Coin A) (f : Bool → W) (s : State n) :
    expectation A (ordinaryRow n hit bit hazard s) (harmonicValue n bit hazard f) =
      harmonicValue n bit hazard f s := by
  unfold ordinaryRow
  rw [expect_choose, expectation_pure, accepted_harmonic, mix_same]

theorem parity_horizon_harmonic {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hit bit : Coin A) (hazard : Nat → Coin A) (f : Bool → W) (s : State n) (t : Nat) :
    expectation A (horizonLaw A (ordinaryRow n hit bit hazard) s t)
      (harmonicValue n bit hazard f) = harmonicValue n bit hazard f s := by
  apply horizon_harmonic A _ _ (fun _ => True) trivial
  · intro x _ atom _
    exact Or.inr trivial
  · intro x _
    exact ordinary_harmonic n hit bit hazard f x

def acceptedWork {W : Type} {A : WeightAlgebra W} (hazard : Nat → Coin A) : Nat → W
  | 0 => A.one
  | k + 1 => A.add A.one (A.mul (hazard (k + 1)).p0 (acceptedWork hazard k))

def workValue {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) : State n → W
  | Sum.inl (i, _) => acceptedWork hazard i.val
  | Sum.inr _ => A.zero

def active {W : Type} (A : WeightAlgebra W) (n : Nat) : State n → W
  | Sum.inl _ => A.one
  | Sum.inr _ => A.zero

theorem accepted_work_balance {W : Type} {A : WeightAlgebra W} (n : Nat)
    (bit : Coin A) (hazard : Nat → Coin A) (s : State n) :
    workValue n hazard s = A.add (active A n s)
      (expectation A (acceptedRow n bit hazard s) (workValue n hazard)) := by
  cases s with
  | inr b =>
      simp [workValue, active, acceptedRow, afterAccepted, expect_choose,
        expectation_pure, mix_same, A.zero_add]
  | inl p =>
      rcases p with ⟨⟨k, hk⟩, b⟩
      cases k with
      | zero =>
          simp only [workValue, active, acceptedRow, afterAccepted, acceptedWork, expect_choose,
            expectation_pure, mix_same, A.add_zero]
      | succ k =>
          simp only [workValue, active, acceptedRow, afterAccepted, acceptedWork, expect_choose,
            expectation_pure, mix_same]
          simp only [mix, A.mul_zero, A.add_zero]

/-- Delay identity: one accepted unit of work is paid with the hit weight.
It is an algebraic consequence of normalized branching, not a stopping-time axiom. -/
theorem delay_balance {W : Type} {A : WeightAlgebra W} (hit : Coin A)
    (x cost y : W) (h : x = A.add cost y) :
    x = A.add (A.mul hit.p1 cost) (mix hit x y) := by
  calc
    x = mix hit x x := (mix_same hit x).symm
    _ = A.add (A.mul hit.p0 x) (A.mul hit.p1 (A.add cost y)) := by
      rw [← h]
      rfl
    _ = A.add (A.mul hit.p1 cost) (mix hit x y) := by
      simp only [mix, A.left_distrib]
      rw [← A.add_assoc, A.add_comm (A.mul hit.p0 x) (A.mul hit.p1 cost), A.add_assoc]

theorem ordinary_hit_work_balance {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hit bit : Coin A) (hazard : Nat → Coin A) (s : State n) :
    workValue n hazard s =
      A.add (A.mul hit.p1 (active A n s))
        (expectation A (ordinaryRow n hit bit hazard s) (workValue n hazard)) := by
  unfold ordinaryRow
  rw [expect_choose, expectation_pure]
  exact delay_balance hit _ _ _ (accepted_work_balance n bit hazard s)

theorem expectAtoms_scale_right {W α : Type} (A : WeightAlgebra W)
    (xs : List (α × W)) (f : α → W) (v : W) :
    expectAtoms A (fun x => A.mul (f x) v) xs = A.mul (expectAtoms A f xs) v := by
  induction xs with
  | nil => simp [expectAtoms, A.zero_mul]
  | cons atom xs ih =>
      simp only [expectAtoms, ih, A.right_distrib, A.mul_assoc]

theorem expectation_scale_right {W α : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (f : α → W) (v : W) :
    expectation A law (fun x => A.mul (f x) v) = A.mul (expectation A law f) v :=
  expectAtoms_scale_right A law.atoms f v

/-- On a positive parent, one inverse of the actual hit probability scales the
accepted work to ordinary time. No inverse at zero is required. -/
theorem ordinary_unit_work_balance {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hit bit : Coin A) (hazard : Nat → Coin A) (inv : W)
    (hinv : A.mul hit.p1 inv = A.one) (s : State n) :
    A.mul (workValue n hazard s) inv =
      A.add (active A n s)
        (expectation A (ordinaryRow n hit bit hazard s)
          (fun x => A.mul (workValue n hazard x) inv)) := by
  rw [expectation_scale_right]
  have h := congrArg (fun x => A.mul x inv)
    (ordinary_hit_work_balance n hit bit hazard s)
  rw [A.right_distrib] at h
  have hc : A.mul (A.mul hit.p1 (active A n s)) inv = active A n s := by
    cases s <;> simp [active, A.mul_one, A.mul_zero, A.zero_mul, hinv]
  rw [hc] at h
  exact h

theorem parity_horizon_work_balance {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hit bit : Coin A) (hazard : Nat → Coin A) (inv : W)
    (hinv : A.mul hit.p1 inv = A.one) (s : State n) (t : Nat) :
    A.add (horizonCost A (ordinaryRow n hit bit hazard) s (active A n) t)
      (expectation A (horizonLaw A (ordinaryRow n hit bit hazard) s t)
        (fun x => A.mul (workValue n hazard x) inv)) =
      A.mul (workValue n hazard s) inv := by
  apply horizon_work_balance A _ _ (fun _ => True) trivial
  · intro x _ atom _
    exact Or.inr trivial
  · intro x _
    exact ordinary_unit_work_balance n hit bit hazard inv hinv x

/-- Allocation of the actual phase of the fixed-length hierarchy:
one selection slot and a parent, accepted counter, and parity bit. -/
def parityPhaseCode (parents m : Nat) :
    FinCode (Unit ⊕ (Fin parents × (Fin (2 * m) × Bool))) :=
  sumCode unitCode (prodCode (finCode parents) (prodCode (finCode (2 * m)) boolCode))

theorem parityPhaseCard (parents m : Nat) :
    codeCard (parityPhaseCode parents m) = 1 + parents * (4 * m) := by
  simp only [parityPhaseCode, codeCard_sum, codeCard_prod, codeCard_unit, codeCard_fin,
    codeCard_bool]
  have h : (2 * m) * 2 = 4 * m := by omega
  rw [h]

def parityLayerCode (spec : LayerSpec) :
    FinCode (Fin spec.trials × (Fin spec.registers ×
      (Unit ⊕ (Fin spec.parents × (Fin (2 * spec.accepted) × Bool))))) :=
  prodCode (finCode spec.trials)
    (prodCode (finCode spec.registers) (parityPhaseCode spec.parents spec.accepted))

theorem parityLayerCard (spec : LayerSpec) :
    codeCard (parityLayerCode spec) =
      spec.trials * (spec.registers * (1 + spec.parents * (4 * spec.accepted))) := by
  simp [parityLayerCode, codeCard_prod, codeCard_fin, parityPhaseCard]

end ReverseHierarchicalEntropy.FiniteParityFactory

#print axioms ReverseHierarchicalEntropy.FiniteParityFactory.accepted_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteParityFactory.parity_horizon_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteParityFactory.accepted_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteParityFactory.ordinary_unit_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteParityFactory.parity_horizon_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteParityFactory.parityLayerCard


import FiniteParityFactory

/-! The raw finite input law is partitioned into rejection, zero child, one child.
This module proves the factorization of the literal input-conditioned machine
and connects its actual coded ordinary-time law to the parity potentials.
The division producing the conditional child coin is isolated in the real
adapter. No supplied terminal-risk function occurs here. -/

namespace ReverseHierarchicalEntropy.FiniteMarkedParityBridge

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.FiniteParityFactory

structure Marks (W : Type) where
  reject : W
  zero : W
  one : W

def markWeights {W Input : Type} (A : WeightAlgebra W)
    (mark : Input → Option Bool) : List (Input × W) → Marks W
  | [] => ⟨A.zero, A.zero, A.zero⟩
  | atom :: rest =>
      let m := markWeights A mark rest
      match mark atom.1 with
      | none => ⟨A.add atom.2 m.reject, m.zero, m.one⟩
      | some false => ⟨m.reject, A.add atom.2 m.zero, m.one⟩
      | some true => ⟨m.reject, m.zero, A.add atom.2 m.one⟩

def markEval {W : Type} (A : WeightAlgebra W) (m : Marks W)
    (f : Option Bool → W) : W :=
  A.add (A.mul m.reject (f none))
    (A.add (A.mul m.zero (f (some false))) (A.mul m.one (f (some true))))

theorem add_left_comm {W : Type} (A : WeightAlgebra W) (x y z : W) :
    A.add x (A.add y z) = A.add y (A.add x z) := by
  rw [← A.add_assoc, A.add_comm x y, A.add_assoc]

theorem expectAtoms_marked {W Input : Type} (A : WeightAlgebra W)
    (mark : Input → Option Bool) (f : Option Bool → W)
    (xs : List (Input × W)) :
    expectAtoms A (fun x => f (mark x)) xs = markEval A (markWeights A mark xs) f := by
  induction xs with
  | nil => simp [expectAtoms, markWeights, markEval, A.zero_mul, A.zero_add]
  | cons atom xs ih =>
      cases h : mark atom.1 with
      | none =>
          simp only [expectAtoms, ih, markWeights, h, markEval, A.right_distrib,
            A.add_assoc]
      | some b =>
          cases b <;>
            simp only [expectAtoms, ih, markWeights, h, markEval, A.right_distrib,
              A.add_assoc, add_left_comm]

theorem expectation_marked {W Input : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A Input) (mark : Input → Option Bool) (f : Option Bool → W) :
    expectation A law (fun x => f (mark x)) = markEval A (markWeights A mark law.atoms) f :=
  expectAtoms_marked A mark f law.atoms

theorem expectAtoms_one {W α : Type} (A : WeightAlgebra W) (xs : List (α × W)) :
    expectAtoms A (fun _ => A.one) xs = wsum A (xs.map Prod.snd) := by
  induction xs with
  | nil => rfl
  | cons atom xs ih => simp [expectAtoms, wsum, A.mul_one, ih]

theorem expectation_one {W α : Type} (A : WeightAlgebra W) (law : FiniteLaw A α) :
    expectation A law (fun _ => A.one) = A.one := by
  exact (expectAtoms_one A law.atoms).trans law.normalized

theorem markWeights_normalized {W Input : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A Input) (mark : Input → Option Bool) :
    let m := markWeights A mark law.atoms
    A.add m.reject (A.add m.zero m.one) = A.one := by
  have h := expectation_marked A law mark (fun _ => A.one)
  rw [expectation_one] at h
  simpa only [markEval, A.mul_one] using h.symm

def Marks.Nonneg {W : Type} {A : WeightAlgebra W}
    (m : Marks W) (O : WeightOrder A) : Prop :=
  O.le A.zero m.reject ∧ O.le A.zero m.zero ∧ O.le A.zero m.one

theorem markWeights_nonnegative {W Input : Type} (A : WeightAlgebra W)
    (O : WeightOrder A) (mark : Input → Option Bool) (xs : List (Input × W))
    (hw : ∀ atom ∈ xs, O.le A.zero atom.2) : (markWeights A mark xs).Nonneg O := by
  induction xs with
  | nil => exact ⟨O.refl _, O.refl _, O.refl _⟩
  | cons atom xs ih =>
      have hhead := hw atom (by simp)
      have htail : ∀ x ∈ xs, O.le A.zero x.2 := by
        intro x hx
        exact hw x (by simp [hx])
      rcases ih htail with ⟨hr, hz, ho⟩
      have addPos : ∀ x, O.le A.zero x → O.le A.zero (A.add atom.2 x) := by
        intro x hx
        simpa only [A.zero_add] using O.add_mono _ _ _ _ hhead hx
      cases h : mark atom.1 with
      | none =>
          simpa only [markWeights, h, Marks.Nonneg] using
            (show O.le A.zero (A.add atom.2 (markWeights A mark xs).reject) ∧
              O.le A.zero (markWeights A mark xs).zero ∧
              O.le A.zero (markWeights A mark xs).one from ⟨addPos _ hr, hz, ho⟩)
      | some b =>
          cases b with
          | false =>
              simpa only [markWeights, h, Marks.Nonneg] using
                (show O.le A.zero (markWeights A mark xs).reject ∧
                  O.le A.zero (A.add atom.2 (markWeights A mark xs).zero) ∧
                  O.le A.zero (markWeights A mark xs).one from ⟨hr, addPos _ hz, ho⟩)
          | true =>
              simpa only [markWeights, h, Marks.Nonneg] using
                (show O.le A.zero (markWeights A mark xs).reject ∧
                  O.le A.zero (markWeights A mark xs).zero ∧
                  O.le A.zero (A.add atom.2 (markWeights A mark xs).one) from ⟨hr, hz, addPos _ ho⟩)

/-- The only factorization assumptions are the three exact mass equations.
They are discharged by division and a zero-mass fallback in the real adapter. -/
theorem markEval_factor {W : Type} {A : WeightAlgebra W}
    (m : Marks W) (hit child : Coin A) (f : Option Bool → W)
    (hr : hit.p0 = m.reject)
    (h0 : A.mul hit.p1 child.p0 = m.zero)
    (h1 : A.mul hit.p1 child.p1 = m.one) :
    markEval A m f = mix hit (f none) (mix child (f (some false)) (f (some true))) := by
  simp only [markEval, mix, A.left_distrib, ← A.mul_assoc, hr, h0, h1]

def alwaysFalse {W : Type} (A : WeightAlgebra W) : Coin A :=
  ⟨A.one, A.zero, A.add_zero A.one⟩

theorem expect_coin_bind {W α : Type} {A : WeightAlgebra W}
    (c : Coin A) (k : Bool → FiniteLaw A α) (f : α → W) :
    expectation A (lawBind c.law k) f =
      mix c (expectation A (k false) f) (expectation A (k true) f) := by
  rw [expectation_bind]
  simp [Coin.law, binaryLaw, expectation, expectAtoms, mix, A.add_zero]

theorem expect_map {W α β : Type} (A : WeightAlgebra W)
    (law : FiniteLaw A α) (g : α → β) (f : β → W) :
    expectation A (lawMap g law) f = expectation A law (fun x => f (g x)) := by
  change expectAtoms A f (law.atoms.map fun x => (g x.1, x.2)) =
    expectAtoms A (fun x => f (g x)) law.atoms
  generalize law.atoms = xs
  induction xs with
  | nil => rfl
  | cons atom xs ih => simp only [List.map_cons, expectAtoms, ih]

/-- Fixed literal private coin. No input probability is used to form it. -/
def literalCoin {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) : State n → Option Bool → Coin A
  | Sum.inl (⟨k + 1, _⟩, _), some _ => hazard (k + 1)
  | _, _ => alwaysFalse A

def literalNext (n : Nat) : State n → Option Bool → Bool → State n
  | s, none, _ => s
  | Sum.inr b, some _, _ => Sum.inr b
  | Sum.inl (⟨0, _⟩, b), some x, _ => Sum.inr (if x then !b else b)
  | Sum.inl (⟨k + 1, h⟩, b), some x, stop =>
      let b' := if x then !b else b
      if stop then Sum.inr b'
      else Sum.inl (⟨k, Nat.lt_trans (Nat.lt_succ_self k) h⟩, b')

def afterMark {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) (s : State n) : Option Bool → FiniteLaw A (State n)
  | none => lawPure s
  | some b => afterAccepted n hazard s b

def literalRow {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) (s : State n) (x : Option Bool) : FiniteLaw A (State n) :=
  lawMap (literalNext n s x) (literalCoin n hazard s x).law

theorem literalRow_expectation {W : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) (s : State n) (x : Option Bool) (f : State n → W) :
    expectation A (literalRow n hazard s x) f =
      expectation A (afterMark n hazard s x) f := by
  unfold literalRow
  rw [expect_map]
  have hcoin : ∀ (c : Coin A) (g : Bool → W),
      expectation A c.law g = mix c (g false) (g true) := by
    intro c g
    simp [Coin.law, binaryLaw, expectation, expectAtoms, mix, A.add_zero]
  rw [hcoin]
  cases s with
  | inr b =>
      cases x <;> simp [literalCoin, literalNext, afterMark, afterAccepted,
        alwaysFalse, expectation_pure, mix, A.one_mul, A.zero_mul, A.add_zero]
  | inl p =>
      rcases p with ⟨⟨k, hk⟩, b⟩
      cases k with
      | zero =>
          cases x <;>
            simp [literalCoin, literalNext, afterMark, afterAccepted,
              alwaysFalse, expectation_pure, mix, A.one_mul, A.zero_mul, A.add_zero]
      | succ k =>
          cases x with
          | none =>
              simp [literalCoin, literalNext, afterMark, alwaysFalse,
                expectation_pure, mix, A.one_mul, A.zero_mul, A.add_zero]
          | some x =>
              simp [literalCoin, literalNext, afterMark, afterAccepted,
                expect_choose, expectation_pure]

def actualRow {W Input : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) (law : FiniteLaw A Input)
    (mark : Input → Option Bool) (s : State n) : FiniteLaw A (State n) :=
  lawBind law fun x => literalRow n hazard s (mark x)

theorem actualRow_expectation {W Input : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) (law : FiniteLaw A Input) (mark : Input → Option Bool)
    (hit child : Coin A)
    (hr : hit.p0 = (markWeights A mark law.atoms).reject)
    (h0 : A.mul hit.p1 child.p0 = (markWeights A mark law.atoms).zero)
    (h1 : A.mul hit.p1 child.p1 = (markWeights A mark law.atoms).one)
    (s : State n) (f : State n → W) :
    expectation A (actualRow n hazard law mark s) f =
      expectation A (ordinaryRow n hit child hazard s) f := by
  unfold actualRow
  rw [expectation_bind]
  simp only [literalRow_expectation]
  rw [expectation_marked A law mark (fun z => expectation A (afterMark n hazard s z) f)]
  rw [markEval_factor _ hit child _ hr h0 h1]
  simp only [ordinaryRow, acceptedRow, expect_choose, expectation_pure, afterMark]

/-- Coded machine uses the accredited list compiler. Its coin table and
deterministic branch functions are independent of the actual input law. -/
noncomputable def compiledParity {W Input : Type} {A : WeightAlgebra W}
    (n : Nat) (hazard : Nat → Coin A) (mark : Input → Option Bool)
    (decoder : State n → W) : BinaryBOSMachine Input W :=
  compileBinaryBOS (stateCode n) (start n) (start n)
    (fun s x b => literalNext n s (mark x) b)
    (fun s x => (literalCoin n hazard s (mark x)).p1) decoder

theorem compiledParity_card {W Input : Type} {A : WeightAlgebra W}
    (n : Nat) (hazard : Nat → Coin A) (mark : Input → Option Bool)
    (decoder : State n → W) :
    (compiledParity n hazard mark decoder).stateCount = (n + 1) * 2 + 2 :=
  stateCard n

noncomputable def compiledZero {W Input : Type} {A : WeightAlgebra W}
    (n : Nat) (hazard : Nat → Coin A) (mark : Input → Option Bool)
    (decoder : State n → W) :
    Fin (compiledParity n hazard mark decoder).stateCount → Input → W :=
  fun i x => (literalCoin n hazard (codeDecode (stateCode n) (start n) i) (mark x)).p0

theorem compiledNorm {W Input : Type} {A : WeightAlgebra W}
    (n : Nat) (hazard : Nat → Coin A) (mark : Input → Option Bool)
    (decoder : State n → W)
    (i : Fin (compiledParity n hazard mark decoder).stateCount) (x : Input) :
    A.add (compiledZero n hazard mark decoder i x)
      ((compiledParity n hazard mark decoder).coinOne i x) = A.one :=
  (literalCoin n hazard (codeDecode (stateCode n) (start n) i) (mark x)).norm

/-- At every allocated code slot the actual compiled BOS row has the same
decoded expectations as its literal raw-input semantic row. -/
theorem compiledRow_expectation {W Input : Type} {A : WeightAlgebra W} (n : Nat)
    (hazard : Nat → Coin A) (mark : Input → Option Bool) (decoder : State n → W)
    (law : FiniteLaw A Input)
    (i : Fin (compiledParity n hazard mark decoder).stateCount) (f : State n → W) :
    expectation A (bosRowLaw A (compiledParity n hazard mark decoder) law
      (compiledZero n hazard mark decoder) (compiledNorm n hazard mark decoder) i)
      (fun j => f (codeDecode (stateCode n) (start n) j)) =
    expectation A (actualRow n hazard law mark
      (codeDecode (stateCode n) (start n) i)) f := by
  unfold bosRowLaw actualRow
  rw [expectation_bind, expectation_bind]
  apply congrArg (expectation A law)
  funext x
  unfold literalRow
  rw [expect_map, expect_map]
  simp only [compiledParity, compiledZero, compileBinaryBOS, liftBinaryStep,
    codeDecode_encode, Coin.law]

theorem compiledParity_horizon_harmonic {W Input : Type} {A : WeightAlgebra W}
    (n : Nat) (hazard : Nat → Coin A) (mark : Input → Option Bool)
    (decoder : State n → W) (law : FiniteLaw A Input)
    (hit child : Coin A)
    (hr : hit.p0 = (markWeights A mark law.atoms).reject)
    (h0 : A.mul hit.p1 child.p0 = (markWeights A mark law.atoms).zero)
    (h1 : A.mul hit.p1 child.p1 = (markWeights A mark law.atoms).one)
    (f : Bool → W) (t : Nat) :
    expectation A (bosOrdinaryLaw A (compiledParity n hazard mark decoder) law
      (compiledZero n hazard mark decoder) (compiledNorm n hazard mark decoder) t)
      (fun i => harmonicValue n child hazard f (codeDecode (stateCode n) (start n) i)) =
    harmonicValue n child hazard f (start n) := by
  unfold bosOrdinaryLaw
  have h := horizon_harmonic A
    (bosRowLaw A (compiledParity n hazard mark decoder) law
      (compiledZero n hazard mark decoder) (compiledNorm n hazard mark decoder))
    (compiledParity n hazard mark decoder).initial (fun _ => True) trivial
    (by intro x _ atom _; exact Or.inr trivial)
    (fun i => harmonicValue n child hazard f (codeDecode (stateCode n) (start n) i))
    (by
      intro i _
      rw [compiledRow_expectation, actualRow_expectation n hazard law mark hit child hr h0 h1]
      exact ordinary_harmonic n hit child hazard f _)
    t
  simpa only [compiledParity, compileBinaryBOS, codeDecode_encode] using h

end ReverseHierarchicalEntropy.FiniteMarkedParityBridge

#print axioms ReverseHierarchicalEntropy.FiniteMarkedParityBridge.expectAtoms_marked
#print axioms ReverseHierarchicalEntropy.FiniteMarkedParityBridge.markWeights_normalized
#print axioms ReverseHierarchicalEntropy.FiniteMarkedParityBridge.markWeights_nonnegative
#print axioms ReverseHierarchicalEntropy.FiniteMarkedParityBridge.actualRow_expectation
#print axioms ReverseHierarchicalEntropy.FiniteMarkedParityBridge.compiledParity_card
#print axioms ReverseHierarchicalEntropy.FiniteMarkedParityBridge.compiledRow_expectation
#print axioms ReverseHierarchicalEntropy.FiniteMarkedParityBridge.compiledParity_horizon_harmonic


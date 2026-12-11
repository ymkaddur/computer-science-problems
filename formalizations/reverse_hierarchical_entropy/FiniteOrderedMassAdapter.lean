import FiniteMarkedParityBridge

/-!
UNVERIFIED CANDIDATE. Construct the actual conditional child coin using only
elementary ordered inverse laws. No terminal risk, stopping law, harmonicity,
or entropy assertion is an extra field of the interface. A checked concrete
real instantiation is still required. This source has not been elaborated.
-/

namespace ReverseHierarchicalEntropy.FiniteOrderedMassAdapter

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.LiteralStateBOS

structure OrderedInverse {W : Type} {A : WeightAlgebra W} (O : WeightOrder A) where
  inv : W → W
  mul_comm : ∀ a b, A.mul a b = A.mul b a
  antisymm : ∀ a b, O.le a b → O.le b a → a = b
  inverse_nonnegative : ∀ a, O.le A.zero a → O.le A.zero (inv a)
  right_inverse : ∀ a, a ≠ A.zero → A.mul a (inv a) = A.one

def hitMass {W : Type} (A : WeightAlgebra W) (m : Marks W) : W :=
  A.add m.zero m.one

def hitCoin {W : Type} {A : WeightAlgebra W} (m : Marks W)
    (hnorm : A.add m.reject (hitMass A m) = A.one) : Coin A :=
  ⟨m.reject, hitMass A m, hnorm⟩

noncomputable def childCoin {W : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (m : Marks W) : Coin A := by
  classical
  exact if h : hitMass A m = A.zero then alwaysFalse A else
    ⟨A.mul m.zero (I.inv (hitMass A m)), A.mul m.one (I.inv (hitMass A m)),
      by
        rw [← A.right_distrib]
        exact I.right_inverse _ h⟩

theorem zero_children {W : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (m : Marks W)
    (hm : m.Nonneg O) (h : hitMass A m = A.zero) :
    m.zero = A.zero ∧ m.one = A.zero := by
  rcases hm with ⟨_, hz, ho⟩
  have hz' : O.le m.zero (hitMass A m) := by
    have hh := O.add_mono m.zero m.zero A.zero m.one (O.refl _) ho
    simpa only [A.add_zero, hitMass] using hh
  have ho' : O.le m.one (hitMass A m) := by
    have hh := O.add_mono A.zero m.zero m.one m.one hz (O.refl _)
    simpa only [A.zero_add, hitMass] using hh
  rw [h] at hz' ho'
  exact ⟨I.antisymm _ _ hz' hz, I.antisymm _ _ ho' ho⟩

theorem hit_nonnegative {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (m : Marks W) (hm : m.Nonneg O) :
    O.le A.zero (hitMass A m) := by
  have hh := O.add_mono A.zero m.zero A.zero m.one hm.2.1 hm.2.2
  simpa only [A.zero_add, hitMass] using hh

theorem child_nonnegative {W : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (m : Marks W)
    (hm : m.Nonneg O) : Nonnegative O (childCoin I m).law := by
  classical
  by_cases h : hitMass A m = A.zero
  · unfold childCoin
    rw [dif_pos h]
    exact coin_nonnegative O _ O.zero_le_one (O.refl _)
  · unfold childCoin
    rw [dif_neg h]
    apply coin_nonnegative O
    · exact O.mul_nonnegative _ _ hm.2.1 (I.inverse_nonnegative _ (hit_nonnegative O m hm))
    · exact O.mul_nonnegative _ _ hm.2.2 (I.inverse_nonnegative _ (hit_nonnegative O m hm))

theorem child_factor {W : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (m : Marks W) (hm : m.Nonneg O) :
    A.mul (hitMass A m) (childCoin I m).p0 = m.zero ∧
    A.mul (hitMass A m) (childCoin I m).p1 = m.one := by
  classical
  by_cases h : hitMass A m = A.zero
  · obtain ⟨hz, ho⟩ := zero_children I m hm h
    simp only [h, A.zero_mul, hz, ho, and_self]
  · have cancel (x : W) : A.mul (hitMass A m) (A.mul x (I.inv (hitMass A m))) = x := by
      rw [← A.mul_assoc, I.mul_comm (hitMass A m) x, A.mul_assoc, I.right_inverse _ h, A.mul_one]
    unfold childCoin
    rw [dif_neg h]
    exact ⟨cancel _, cancel _⟩

def lawHit {W Input : Type} {A : WeightAlgebra W}
    (law : FiniteLaw A Input) (mark : Input → Option Bool) : Coin A :=
  hitCoin (markWeights A mark law.atoms) (markWeights_normalized A law mark)

noncomputable def lawChild {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (law : FiniteLaw A Input)
    (mark : Input → Option Bool) : Coin A :=
  childCoin I (markWeights A mark law.atoms)

theorem lawHit_nonnegative {W Input : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A Input) (mark : Input → Option Bool)
    (hw : Nonnegative O law) : Nonnegative O (lawHit law mark).law := by
  have hm := markWeights_nonnegative A O mark law.atoms hw
  exact coin_nonnegative O _ hm.1 (hit_nonnegative O _ hm)

theorem lawChild_nonnegative {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (law : FiniteLaw A Input)
    (mark : Input → Option Bool) (hw : Nonnegative O law) :
    Nonnegative O (lawChild I law mark).law :=
  child_nonnegative I _ (markWeights_nonnegative A O mark law.atoms hw)

theorem actualRow_factorized {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (n : Nat)
    (hazard : Nat → Coin A) (law : FiniteLaw A Input) (mark : Input → Option Bool)
    (hw : Nonnegative O law) (s : State n) (f : State n → W) :
    expectation A (actualRow n hazard law mark s) f =
      expectation A (ordinaryRow n (lawHit law mark) (lawChild I law mark) hazard s) f := by
  have hm := markWeights_nonnegative A O mark law.atoms hw
  obtain ⟨h0, h1⟩ := child_factor I _ hm
  exact actualRow_expectation n hazard law mark (lawHit law mark) (lawChild I law mark)
    rfl h0 h1 s f

theorem actualRow_unit_work {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (n : Nat)
    (hazard : Nat → Coin A) (law : FiniteLaw A Input) (mark : Input → Option Bool)
    (hw : Nonnegative O law) (hp : (lawHit law mark).p1 ≠ A.zero) (s : State n) :
    A.mul (workValue n hazard s) (I.inv (lawHit law mark).p1) =
      A.add (active A n s)
        (expectation A (actualRow n hazard law mark s)
          (fun x => A.mul (workValue n hazard x) (I.inv (lawHit law mark).p1))) := by
  rw [actualRow_factorized I n hazard law mark hw]
  exact ordinary_unit_work_balance n (lawHit law mark) (lawChild I law mark) hazard _
    (I.right_inverse _ hp) s

theorem actualCompiled_harmonic {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O) (n : Nat)
    (hazard : Nat → Coin A) (mark : Input → Option Bool) (decoder : State n → W)
    (law : FiniteLaw A Input) (hw : Nonnegative O law) (f : Bool → W) (t : Nat) :
    expectation A (bosOrdinaryLaw A (compiledParity n hazard mark decoder) law
      (compiledZero n hazard mark decoder) (compiledNorm n hazard mark decoder) t)
      (fun i => harmonicValue n (lawChild I law mark) hazard f
        (codeDecode (stateCode n) (start n) i)) =
    harmonicValue n (lawChild I law mark) hazard f (start n) := by
  obtain ⟨h0, h1⟩ := child_factor I _ (markWeights_nonnegative A O mark law.atoms hw)
  exact compiledParity_horizon_harmonic n hazard mark decoder law
    (lawHit law mark) (lawChild I law mark) rfl h0 h1 f t

end ReverseHierarchicalEntropy.FiniteOrderedMassAdapter

#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.zero_children
#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.child_nonnegative
#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.child_factor
#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.lawHit_nonnegative
#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.lawChild_nonnegative
#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.actualRow_factorized
#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.actualRow_unit_work
#print axioms ReverseHierarchicalEntropy.FiniteOrderedMassAdapter.actualCompiled_harmonic

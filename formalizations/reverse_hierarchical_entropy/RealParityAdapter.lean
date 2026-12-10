import Mathlib.Data.Real.Basic
import FiniteMarkedParityBridge

/-! The finite weight laws instantiated with ordinary real arithmetic.
The conditional child coin is constructed, including the zero-parent case;
the actual machine still only uses its fixed, law-independent hazards. -/
namespace ReverseHierarchicalEntropy.RealParityAdapter

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.LiteralStateBOS

noncomputable def realWeight : WeightAlgebra ℝ where
  zero := 0
  one := 1
  add := (· + ·)
  mul := (· * ·)
  zero_add := zero_add
  add_zero := add_zero
  add_assoc := add_assoc
  add_comm := add_comm
  one_mul := one_mul
  mul_one := mul_one
  mul_assoc := mul_assoc
  zero_mul := zero_mul
  mul_zero := mul_zero
  left_distrib := mul_add
  right_distrib := add_mul

noncomputable def realOrder : WeightOrder realWeight where
  le := (· ≤ ·)
  refl := le_refl
  trans := fun _ _ _ h₁ h₂ => le_trans h₁ h₂
  add_mono := fun _ _ _ _ h₁ h₂ => add_le_add h₁ h₂
  mul_mono_left := fun _ _ _ ha hbc => mul_le_mul_of_nonneg_left hbc ha
  zero_le_one := zero_le_one
  mul_nonnegative := fun _ _ ha hb => mul_nonneg ha hb

noncomputable def mass {Input : Type} (law : FiniteLaw realWeight Input)
    (mark : Input → Option Bool) : Marks ℝ :=
  markWeights realWeight mark law.atoms

theorem mass_norm {Input : Type} (law : FiniteLaw realWeight Input)
    (mark : Input → Option Bool) :
    (mass law mark).reject + ((mass law mark).zero + (mass law mark).one) = 1 :=
  markWeights_normalized realWeight law mark

theorem mass_nonneg {Input : Type} (law : FiniteLaw realWeight Input)
    (mark : Input → Option Bool) (hw : Nonnegative realOrder law) :
    0 ≤ (mass law mark).reject ∧ 0 ≤ (mass law mark).zero ∧ 0 ≤ (mass law mark).one :=
  markWeights_nonnegative realWeight realOrder mark law.atoms hw

noncomputable def hitCoin {Input : Type} (law : FiniteLaw realWeight Input)
    (mark : Input → Option Bool) : Coin realWeight :=
  ⟨(mass law mark).reject, (mass law mark).zero + (mass law mark).one,
    mass_norm law mark⟩

noncomputable def childCoin (m : Marks ℝ) : Coin realWeight :=
  if h : m.zero + m.one = 0 then alwaysFalse realWeight
  else ⟨m.zero / (m.zero + m.one), m.one / (m.zero + m.one), by
    change m.zero / (m.zero + m.one) + m.one / (m.zero + m.one) = 1
    rw [← add_div, div_self h]⟩

theorem child_nonnegative (m : Marks ℝ) (hz : 0 ≤ m.zero) (ho : 0 ≤ m.one) :
    0 ≤ (childCoin m).p0 ∧ 0 ≤ (childCoin m).p1 := by
  by_cases h : m.zero + m.one = 0
  · simp [childCoin, h, alwaysFalse, realWeight]
  · have hs : 0 ≤ m.zero + m.one := add_nonneg hz ho
    simpa [childCoin, h] using
      (show 0 ≤ m.zero / (m.zero + m.one) ∧
        0 ≤ m.one / (m.zero + m.one) from ⟨div_nonneg hz hs, div_nonneg ho hs⟩)

theorem child_factor (m : Marks ℝ) (hz : 0 ≤ m.zero) (ho : 0 ≤ m.one) :
    (m.zero + m.one) * (childCoin m).p0 = m.zero ∧
    (m.zero + m.one) * (childCoin m).p1 = m.one := by
  by_cases h : m.zero + m.one = 0
  · have hz' : m.zero ≤ m.zero + m.one := le_add_of_nonneg_right ho
    have ho' : m.one ≤ m.zero + m.one := le_add_of_nonneg_left hz
    rw [h] at hz' ho'
    have hz0 : m.zero = 0 := le_antisymm hz' hz
    have ho0 : m.one = 0 := le_antisymm ho' ho
    simp [hz0, ho0]
  · have cancel (x : ℝ) : (m.zero + m.one) * (x / (m.zero + m.one)) = x := by
      rw [div_eq_mul_inv, ← mul_assoc, mul_comm (m.zero + m.one) x,
        mul_assoc, mul_inv_cancel₀ h, mul_one]
    simpa [childCoin, h] using And.intro (cancel m.zero) (cancel m.one)

theorem real_actualRow {Input : Type} (n : Nat) (hazard : Nat → Coin realWeight)
    (law : FiniteLaw realWeight Input) (mark : Input → Option Bool)
    (hw : Nonnegative realOrder law) (s : State n) (f : State n → ℝ) :
    expectation realWeight (actualRow n hazard law mark s) f =
    expectation realWeight (ordinaryRow n (hitCoin law mark)
      (childCoin (mass law mark)) hazard s) f := by
  obtain ⟨_, hz, ho⟩ := mass_nonneg law mark hw
  obtain ⟨h0, h1⟩ := child_factor (mass law mark) hz ho
  exact actualRow_expectation n hazard law mark (hitCoin law mark)
    (childCoin (mass law mark)) rfl h0 h1 s f

theorem real_compiled_harmonic {Input : Type} (n : Nat)
    (hazard : Nat → Coin realWeight) (mark : Input → Option Bool)
    (decoder : State n → ℝ) (law : FiniteLaw realWeight Input)
    (hw : Nonnegative realOrder law) (f : Bool → ℝ) (t : Nat) :
    expectation realWeight (bosOrdinaryLaw realWeight (compiledParity n hazard mark decoder) law
      (compiledZero n hazard mark decoder) (compiledNorm n hazard mark decoder) t)
      (fun i => harmonicValue n (childCoin (mass law mark)) hazard f
        (codeDecode (stateCode n) (start n) i)) =
    harmonicValue n (childCoin (mass law mark)) hazard f (start n) := by
  obtain ⟨_, hz, ho⟩ := mass_nonneg law mark hw
  obtain ⟨h0, h1⟩ := child_factor (mass law mark) hz ho
  exact compiledParity_horizon_harmonic n hazard mark decoder law
    (hitCoin law mark) (childCoin (mass law mark)) rfl h0 h1 f t

theorem real_actual_unit_work {Input : Type} (n : Nat)
    (hazard : Nat → Coin realWeight) (law : FiniteLaw realWeight Input)
    (mark : Input → Option Bool) (hw : Nonnegative realOrder law)
    (hp : 0 < (hitCoin law mark).p1) (s : State n) :
    workValue n hazard s * (hitCoin law mark).p1⁻¹ =
      active realWeight n s + expectation realWeight (actualRow n hazard law mark s)
      (fun x => workValue n hazard x * (hitCoin law mark).p1⁻¹) := by
  rw [real_actualRow n hazard law mark hw]
  exact ordinary_unit_work_balance n (hitCoin law mark) (childCoin (mass law mark))
    hazard (hitCoin law mark).p1⁻¹ (mul_inv_cancel₀ (ne_of_gt hp)) s

end ReverseHierarchicalEntropy.RealParityAdapter

#print axioms ReverseHierarchicalEntropy.RealParityAdapter.realWeight
#print axioms ReverseHierarchicalEntropy.RealParityAdapter.realOrder
#print axioms ReverseHierarchicalEntropy.RealParityAdapter.child_factor
#print axioms ReverseHierarchicalEntropy.RealParityAdapter.child_nonnegative
#print axioms ReverseHierarchicalEntropy.RealParityAdapter.real_actualRow
#print axioms ReverseHierarchicalEntropy.RealParityAdapter.real_compiled_harmonic
#print axioms ReverseHierarchicalEntropy.RealParityAdapter.real_actual_unit_work

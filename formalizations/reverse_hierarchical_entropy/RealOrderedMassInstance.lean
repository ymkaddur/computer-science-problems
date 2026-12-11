import Mathlib.Data.Real.Basic
import FiniteOrderedMassAdapter

/-! UNVERIFIED candidate. Isolated concrete real instance; the conditional
mass proof is factored into the separate Init-only ordered-weight module. -/
namespace ReverseHierarchicalEntropy.RealOrderedMassInstance

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter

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

noncomputable def realInverse : OrderedInverse realOrder where
  inv := (·⁻¹)
  mul_comm := mul_comm
  antisymm := fun _ _ hab hba => le_antisymm hab hba
  inverse_nonnegative := fun _ h => inv_nonneg.mpr h
  right_inverse := fun _ h => mul_inv_cancel₀ h

theorem real_actualRow {Input : Type} (n : Nat) (hazard : Nat → Coin realWeight)
    (law : FiniteLaw realWeight Input) (mark : Input → Option Bool)
    (hw : Nonnegative realOrder law) (s : State n) (f : State n → ℝ) :
    expectation realWeight (actualRow n hazard law mark s) f =
      expectation realWeight (ordinaryRow n (lawHit law mark) (lawChild realInverse law mark) hazard s) f :=
  actualRow_factorized realInverse n hazard law mark hw s f

end ReverseHierarchicalEntropy.RealOrderedMassInstance

#print axioms ReverseHierarchicalEntropy.RealOrderedMassInstance.realWeight
#print axioms ReverseHierarchicalEntropy.RealOrderedMassInstance.realOrder
#print axioms ReverseHierarchicalEntropy.RealOrderedMassInstance.realInverse
#print axioms ReverseHierarchicalEntropy.RealOrderedMassInstance.real_actualRow

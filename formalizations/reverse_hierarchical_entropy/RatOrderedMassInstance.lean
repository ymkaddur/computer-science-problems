import FiniteOrderedMassAdapter

/-! UNVERIFIED candidate. Rational arithmetic instance using Lean core Rat.
API names inspected in src/Init/Data/Rat/Lemmas.lean at Lean commit
819816b2e0a3bf405af45ae5c7af2491d8f5bee6. Not an elaboration receipt. -/
namespace ReverseHierarchicalEntropy.RatOrderedMassInstance

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter

def ratWeight : WeightAlgebra Rat where
  zero := 0
  one := 1
  add := (· + ·)
  mul := (· * ·)
  zero_add := Rat.zero_add
  add_zero := Rat.add_zero
  add_assoc := Rat.add_assoc
  add_comm := Rat.add_comm
  one_mul := Rat.one_mul
  mul_one := Rat.mul_one
  mul_assoc := Rat.mul_assoc
  zero_mul := Rat.zero_mul
  mul_zero := Rat.mul_zero
  left_distrib := Rat.mul_add
  right_distrib := Rat.add_mul

def ratOrder : WeightOrder ratWeight where
  le := (· ≤ ·)
  refl := fun _ => Rat.le_refl
  trans := fun _ _ _ hab hbc => Rat.le_trans hab hbc
  add_mono := fun a b c d hab hcd =>
    Rat.le_trans ((Rat.add_le_add_right (c := c)).2 hab)
      ((Rat.add_le_add_left (c := b)).2 hcd)
  mul_mono_left := fun _ _ _ ha hbc => Rat.mul_le_mul_of_nonneg_left hbc ha
  zero_le_one := by decide
  mul_nonnegative := fun _ _ ha hb => Rat.mul_nonneg ha hb

def ratInverse : OrderedInverse ratOrder where
  inv := (·⁻¹)
  mul_comm := Rat.mul_comm
  antisymm := fun _ _ hab hba => Rat.le_antisymm hab hba
  inverse_nonnegative := by
    intro a ha
    change (0 : Rat) ≤ a at ha
    change (0 : Rat) ≤ a⁻¹
    by_cases h : a = 0
    · rw [h, Rat.inv_zero]
      exact Rat.le_refl
    · exact Rat.le_of_lt (Rat.inv_pos.mpr (Rat.lt_of_le_of_ne ha (Ne.symm h)))
  right_inverse := Rat.mul_inv_cancel

theorem rat_actualRow {Input : Type} (n : Nat) (hazard : Nat → Coin ratWeight)
    (law : FiniteLaw ratWeight Input) (mark : Input → Option Bool)
    (hw : Nonnegative ratOrder law) (s : State n) (f : State n → Rat) :
    expectation ratWeight (actualRow n hazard law mark s) f =
      expectation ratWeight (ordinaryRow n (lawHit law mark) (lawChild ratInverse law mark) hazard s) f :=
  actualRow_factorized ratInverse n hazard law mark hw s f

end ReverseHierarchicalEntropy.RatOrderedMassInstance

#print axioms ReverseHierarchicalEntropy.RatOrderedMassInstance.ratWeight
#print axioms ReverseHierarchicalEntropy.RatOrderedMassInstance.ratOrder
#print axioms ReverseHierarchicalEntropy.RatOrderedMassInstance.ratInverse
#print axioms ReverseHierarchicalEntropy.RatOrderedMassInstance.rat_actualRow

import Init

/-!
# Defect-threshold squareclass quotients

The good-BONG compression uses the first norm squareclass only modulo the
subgroup of squareclasses whose relative quadratic defect is at least a fixed
threshold.  This file isolates the algebra needed for that quotient.

An exponent-two commutative group is presented without importing a group
library.  A threshold predicate is required to contain the identity and to be
closed under multiplication.  Domination of relative quadratic defect supplies
exactly these two facts in the dyadic application.
-/

namespace Scientific.Algebra.DefectCoset

universe u

/-- Minimal squareclass and threshold-defect interface. -/
structure DefectSquareclass (S : Type u) where
  one : S
  mul : S → S → S
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  mul_comm : ∀ a b, mul a b = mul b a
  mul_self : ∀ a, mul a a = one
  good : Nat → S → Prop
  good_one : ∀ threshold, good threshold one
  good_mul : ∀ threshold a b,
    good threshold a → good threshold b → good threshold (mul a b)

/-- Relative defect with an actual infinite value for the squareclass of one. -/
inductive DefectValue where
  | finite (value : Nat)
  | infinity

/-- Threshold comparison for the extended defect. -/
def DefectValue.atLeast (threshold : Nat) : DefectValue → Prop
  | .finite value => threshold ≤ value
  | .infinity => True

/-- An extended relative defect with the domination inequality produces the
threshold subgroups used in the BONG signature. -/
def DefectSquareclass.ofExtendedDefect {S : Type u}
    (one : S) (mul : S → S → S)
    (mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (one_mul : ∀ a, mul one a = a)
    (mul_one : ∀ a, mul a one = a)
    (mul_comm : ∀ a b, mul a b = mul b a)
    (mul_self : ∀ a, mul a a = one)
    (defect : S → DefectValue)
    (defect_one : defect one = .infinity)
    (defect_mul : ∀ threshold a b,
      DefectValue.atLeast threshold (defect a) →
      DefectValue.atLeast threshold (defect b) →
      DefectValue.atLeast threshold (defect (mul a b))) :
    DefectSquareclass S where
  one := one
  mul := mul
  mul_assoc := mul_assoc
  one_mul := one_mul
  mul_one := mul_one
  mul_comm := mul_comm
  mul_self := mul_self
  good := fun threshold a => DefectValue.atLeast threshold (defect a)
  good_one := by
    intro threshold
    rw [defect_one]
    trivial
  good_mul := defect_mul

/-- Product of a finite list of squareclasses. -/
def listProduct {S : Type u} (system : DefectSquareclass S) : List S → S
  | [] => system.one
  | a :: tail => system.mul a (listProduct system tail)

/-- Dependency-free pointwise predicate on a list. -/
def All {S : Type u} (predicate : S → Prop) : List S → Prop
  | [] => True
  | a :: tail => predicate a ∧ All predicate tail

/-- Repeated domination: a product of threshold-good squareclasses is still
threshold-good.  This is the finite algebra used for the prefix-defect part of
the complete unimodular BONG signature. -/
theorem good_listProduct {S : Type u} (system : DefectSquareclass S)
    (threshold : Nat) : ∀ values : List S,
      All (system.good threshold) values →
        system.good threshold (listProduct system values)
  | [], _ => system.good_one threshold
  | _ :: _, ⟨headGood, tailGood⟩ =>
      system.good_mul threshold _ _ headGood
        (good_listProduct system threshold _ tailGood)

/-- Equality of squareclasses modulo the defect-threshold subgroup. -/
def sameAt {S : Type u} (system : DefectSquareclass S)
    (threshold : Nat) (a b : S) : Prop :=
  system.good threshold (system.mul a b)

theorem sameAt_refl {S : Type u} (system : DefectSquareclass S)
    (threshold : Nat) (a : S) : sameAt system threshold a a := by
  rw [sameAt, system.mul_self]
  exact system.good_one threshold

theorem sameAt_symm {S : Type u} (system : DefectSquareclass S)
    (threshold : Nat) {a b : S} :
    sameAt system threshold a b → sameAt system threshold b a := by
  intro h
  rw [sameAt, system.mul_comm]
  exact h

theorem sameAt_trans {S : Type u} (system : DefectSquareclass S)
    (threshold : Nat) {a b c : S} :
    sameAt system threshold a b →
      sameAt system threshold b c →
        sameAt system threshold a c := by
  intro hab hbc
  have hproduct := system.good_mul threshold
    (system.mul a b) (system.mul b c) hab hbc
  have hcollapse :
      system.mul (system.mul a b) (system.mul b c) = system.mul a c := by
    rw [system.mul_assoc, ← system.mul_assoc b b c, system.mul_self,
      system.one_mul]
  rw [sameAt, ← hcollapse]
  exact hproduct

/-- The threshold relation is a genuine setoid, so the compressed first-norm
state can be represented by an ordinary quotient. -/
def defectSetoid {S : Type u} (system : DefectSquareclass S)
    (threshold : Nat) : Setoid S where
  r := sameAt system threshold
  iseqv := {
    refl := sameAt_refl system threshold
    symm := sameAt_symm system threshold
    trans := sameAt_trans system threshold
  }

/-- Type of defect-threshold squareclass cosets. -/
abbrev DefectCoset {S : Type u} (system : DefectSquareclass S)
    (threshold : Nat) := Quotient (defectSetoid system threshold)

end Scientific.Algebra.DefectCoset

#print axioms Scientific.Algebra.DefectCoset.sameAt_refl
#print axioms Scientific.Algebra.DefectCoset.sameAt_symm
#print axioms Scientific.Algebra.DefectCoset.sameAt_trans
#print axioms Scientific.Algebra.DefectCoset.good_listProduct

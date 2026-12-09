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

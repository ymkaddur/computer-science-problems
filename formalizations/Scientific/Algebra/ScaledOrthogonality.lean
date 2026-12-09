import Init

/-!
# Scalar normalization and unit obstructions

If a signed transform has Gram scalar `order`, a scalar normalization can be
orthogonal only when that order is a unit.  This is the coefficient-domain
obstruction that excludes normalized nontrivial Hadamard rotations over dyadic
chain rings.
-/

namespace Scientific.Algebra.ScaledOrthogonality

universe u

structure CommutativeMultiplication (R : Type u) where
  one : R
  mul : R → R → R
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  mul_comm : ∀ a b, mul a b = mul b a
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a

def IsUnit {R : Type u} (system : CommutativeMultiplication R) (value : R) : Prop :=
  ∃ inverse, system.mul inverse value = system.one ∧
    system.mul value inverse = system.one

/-- The scalar equation forced by normalized orthogonality supplies an explicit
inverse for the transform order. -/
theorem normalized_transform_forces_unit {R : Type u}
    (system : CommutativeMultiplication R) (scale order : R)
    (hnormalized : system.mul (system.mul scale scale) order = system.one) :
    IsUnit system order := by
  refine ⟨system.mul scale scale, hnormalized, ?_⟩
  rw [system.mul_comm]
  exact hnormalized

/-- A nonunit Gram scalar rules out every scalar orthogonal normalization. -/
theorem no_normalization_of_nonunit {R : Type u}
    (system : CommutativeMultiplication R) (order : R)
    (hnonunit : ¬ IsUnit system order) :
    ¬ ∃ scale, system.mul (system.mul scale scale) order = system.one := by
  intro normalization
  cases normalization with
  | intro scale hscale =>
      exact hnonunit
        (normalized_transform_forces_unit system scale order hscale)

end Scientific.Algebra.ScaledOrthogonality

#print axioms Scientific.Algebra.ScaledOrthogonality.normalized_transform_forces_unit
#print axioms Scientific.Algebra.ScaledOrthogonality.no_normalization_of_nonunit

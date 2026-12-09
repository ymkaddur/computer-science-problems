import Mathlib.Data.Matrix.Mul

/-!
# Exact Gram lifting

A rectangular Gram factor can be corrected by a right-inverse construction.
The identity is valid over an arbitrary commutative ring, so it applies
directly to finite quotients as well as to integral local-field calculations.
No division by two is hidden in the statement: the original error is assumed
to be a multiple of the explicitly supplied scalar t + t.
-/

open Matrix
open scoped Matrix

namespace GramLifting

variable {R : Type*} [CommRing R]
variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I]

/-- The constructive Gram correction and its exact quadratic residual.
The equation L T Xᵀ = 1 is the split-surjectivity certificate. -/
theorem gram_correction
    (X L : Matrix I J R) (T : Matrix J J R) (E : Matrix I I R)
    (t : R) (hT : Tᵀ = T) (hE : Eᵀ = E)
    (hL : (L * T) * Xᵀ = 1) :
    ((X + t • (E * L)) * T) * (X + t • (E * L))ᵀ =
      (X * T) * Xᵀ + (t + t) • E +
        (t * t) • (((E * L) * T) * (E * L)ᵀ) := by
  have hc : ((E * L) * T) * Xᵀ = E := calc
    ((E * L) * T) * Xᵀ = E * ((L * T) * Xᵀ) := by
      simp only [Matrix.mul_assoc]
    _ = E := by rw [hL, Matrix.mul_one]
  have hct : (X * T) * (E * L)ᵀ = E := calc
    (X * T) * (E * L)ᵀ = (((E * L) * T) * Xᵀ)ᵀ := by
      simp only [Matrix.transpose_mul, Matrix.transpose_transpose, hT, Matrix.mul_assoc]
    _ = E := by rw [hc, hE]
  simp only [Matrix.transpose_add, Matrix.transpose_smul, Matrix.add_mul,
    Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, smul_smul, hc, hct, add_smul] <;> ac_rfl

/-- Exact factor formation at a square-zero correction level.
This is the finite-quotient lifting step, not a rank or numerical approximation. -/
theorem gram_lift_square_zero
    (A E : Matrix I I R) (X L : Matrix I J R) (T : Matrix J J R)
    (t : R) (hT : Tᵀ = T) (hE : Eᵀ = E)
    (hL : (L * T) * Xᵀ = 1) (ht : t * t = 0)
    (hA : A = (X * T) * Xᵀ + (t + t) • E) :
    ∃ Y : Matrix I J R, Y = X + t • (E * L) ∧ (Y * T) * Yᵀ = A := by
  refine ⟨X + t • (E * L), rfl, ?_⟩
  rw [gram_correction X L T E t hT hE hL, ht, zero_smul, add_zero, ← hA]

end GramLifting

#print axioms GramLifting.gram_correction
#print axioms GramLifting.gram_lift_square_zero

import Mathlib.Data.Matrix.Mul

/-!
# Matrix split certificate for Gram correction

This is the smallest concrete bridge from a rectangular matrix right-splitting
certificate to the two cross identities consumed by the checked abstract
bilinear Gram correction theorem.
-/

open Matrix
open scoped Matrix

namespace Scientific.Algebra.MatrixSplitCross

variable {R : Type*} [CommRing R]
variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I]

/-- A left splitting of `T Xᵀ` makes left multiplication by a symmetric error
an exact correction direction. -/
theorem left_cross
    (X L : Matrix I J R) (T : Matrix J J R) (E : Matrix I I R)
    (hL : (L * T) * Xᵀ = 1) :
    ((E * L) * T) * Xᵀ = E := by
  calc
    ((E * L) * T) * Xᵀ = E * ((L * T) * Xᵀ) := by
      simp only [Matrix.mul_assoc]
    _ = E := by rw [hL, Matrix.mul_one]

/-- Symmetry of the ambient form and error supplies the transposed cross term. -/
theorem right_cross
    (X L : Matrix I J R) (T : Matrix J J R) (E : Matrix I I R)
    (hT : Tᵀ = T) (hE : Eᵀ = E)
    (hL : (L * T) * Xᵀ = 1) :
    (X * T) * (E * L)ᵀ = E := by
  have hleft := left_cross X L T E hL
  calc
    (X * T) * (E * L)ᵀ = (((E * L) * T) * Xᵀ)ᵀ := by
      simp only [Matrix.transpose_mul, Matrix.transpose_transpose, hT,
        Matrix.mul_assoc]
    _ = E := by rw [hleft, hE]

/-- The complete pair of cross identities used by the abstract correction. -/
theorem split_cross_terms
    (X L : Matrix I J R) (T : Matrix J J R) (E : Matrix I I R)
    (hT : Tᵀ = T) (hE : Eᵀ = E)
    (hL : (L * T) * Xᵀ = 1) :
    ((E * L) * T) * Xᵀ = E ∧ (X * T) * (E * L)ᵀ = E :=
  ⟨left_cross X L T E hL, right_cross X L T E hT hE hL⟩

end Scientific.Algebra.MatrixSplitCross

#print axioms Scientific.Algebra.MatrixSplitCross.left_cross
#print axioms Scientific.Algebra.MatrixSplitCross.right_cross
#print axioms Scientific.Algebra.MatrixSplitCross.split_cross_terms

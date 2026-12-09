import Mathlib.Data.Matrix.Mul

/-!
# Exact Gram correction and congruence transport

This module isolates the algebraic kernel used by finite Gram lifting.
It works over an arbitrary commutative ring and therefore applies both
to integral local calculations and to finite quotients.

The main expansion keeps the complete quadratic residual.  A supplied
split-surjectivity certificate then identifies both linear cross terms,
without dividing by two.  Exact lifting follows whenever the quadratic
residual vanishes, including a square-zero correction layer.

These declarations do not construct the split certificate, select a
compatible integral lattice lift, or prove the global minimum-column
criterion for CSP-0019.
-/

open Matrix
open scoped Matrix

namespace Scientific.Algebra.MatrixGramLifting

variable {R : Type*} [CommRing R]
variable {I J K : Type*} [Fintype I] [Fintype J] [Fintype K]

/-- The Gram matrix of a rectangular row matrix relative to an ambient form. -/
def gram (X : Matrix I J R) (T : Matrix J J R) : Matrix I I R :=
  (X * T) * Xᵀ

/-- Exact second-order expansion of a Gram matrix after an arbitrary correction. -/
theorem gram_add_smul
    (X F : Matrix I J R) (T : Matrix J J R) (t : R) :
    gram (X + t • F) T =
      gram X T +
        t • (((F * T) * Xᵀ) + ((X * T) * Fᵀ)) +
        (t * t) • gram F T := by
  simp only [gram, Matrix.transpose_add, Matrix.transpose_smul, Matrix.add_mul,
    Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, smul_smul, smul_add]
  ac_rfl

/-- Transposing a Gram matrix transposes only the ambient form. -/
theorem gram_transpose (X : Matrix I J R) (T : Matrix J J R) :
    (gram X T)ᵀ = gram X Tᵀ := by
  simp [gram, Matrix.transpose_mul, Matrix.mul_assoc]

/-- A symmetric ambient form produces a symmetric Gram matrix. -/
theorem gram_symmetric (X : Matrix I J R) (T : Matrix J J R)
    (hT : Tᵀ = T) :
    (gram X T)ᵀ = gram X T := by
  rw [gram_transpose, hT]

/-- Left multiplication of a factor is congruence of its Gram matrix. -/
theorem gram_congruence
    (P : Matrix K I R) (X : Matrix I J R) (T : Matrix J J R) :
    gram (P * X) T = (P * gram X T) * Pᵀ := by
  simp [gram, Matrix.transpose_mul, Matrix.mul_assoc]

/-- A factorization transports exactly through an arbitrary row congruence. -/
theorem factor_congruence
    (A : Matrix I I R) (P : Matrix K I R)
    (X : Matrix I J R) (T : Matrix J J R)
    (hA : A = gram X T) :
    (P * A) * Pᵀ = gram (P * X) T := by
  rw [hA, gram_congruence]

/-- If both cross terms equal the requested symmetric error, the correction
changes the Gram matrix by the linear error plus its exact quadratic residual. -/
theorem gram_correction_of_cross
    (X F : Matrix I J R) (T : Matrix J J R) (E : Matrix I I R)
    (t : R)
    (hleft : (F * T) * Xᵀ = E)
    (hright : (X * T) * Fᵀ = E) :
    gram (X + t • F) T =
      gram X T + (t + t) • E + (t * t) • gram F T := by
  simpa [hleft, hright, smul_add, add_smul] using
    (gram_add_smul X F T t)

/-- A split-surjectivity certificate produces the two required cross identities.
The equation `(L * T) * Xᵀ = 1` is the explicit certificate. -/
theorem split_cross_terms [DecidableEq I]
    (X L : Matrix I J R) (T : Matrix J J R) (E : Matrix I I R)
    (hT : Tᵀ = T) (hE : Eᵀ = E)
    (hL : (L * T) * Xᵀ = 1) :
    ((E * L) * T) * Xᵀ = E ∧
      (X * T) * (E * L)ᵀ = E := by
  have hleft : ((E * L) * T) * Xᵀ = E := calc
    ((E * L) * T) * Xᵀ = E * ((L * T) * Xᵀ) := by
      simp only [Matrix.mul_assoc]
    _ = E := by rw [hL, Matrix.mul_one]
  have hright : (X * T) * (E * L)ᵀ = E := calc
    (X * T) * (E * L)ᵀ = (((E * L) * T) * Xᵀ)ᵀ := by
      simp only [Matrix.transpose_mul, Matrix.transpose_transpose, hT,
        Matrix.mul_assoc]
    _ = E := by rw [hleft, hE]
  exact ⟨hleft, hright⟩

/-- The split-surjective Gram correction with its exact quadratic residual. -/
theorem gram_correction [DecidableEq I]
    (X L : Matrix I J R) (T : Matrix J J R) (E : Matrix I I R)
    (t : R) (hT : Tᵀ = T) (hE : Eᵀ = E)
    (hL : (L * T) * Xᵀ = 1) :
    gram (X + t • (E * L)) T =
      gram X T + (t + t) • E + (t * t) • gram (E * L) T := by
  obtain ⟨hleft, hright⟩ := split_cross_terms X L T E hT hE hL
  exact gram_correction_of_cross X (E * L) T E t hleft hright

/-- Exact factor formation whenever the full quadratic residual vanishes. -/
theorem gram_lift_of_quadratic_vanishes
    (A E : Matrix I I R) (X F : Matrix I J R) (T : Matrix J J R)
    (t : R)
    (hleft : (F * T) * Xᵀ = E)
    (hright : (X * T) * Fᵀ = E)
    (hquad : (t * t) • gram F T = 0)
    (hA : A = gram X T + (t + t) • E) :
    ∃ Y : Matrix I J R, Y = X + t • F ∧ gram Y T = A := by
  refine ⟨X + t • F, rfl, ?_⟩
  calc
    gram (X + t • F) T =
        gram X T + (t + t) • E + (t * t) • gram F T :=
      gram_correction_of_cross X F T E t hleft hright
    _ = A := by rw [hquad, add_zero, ← hA]

/-- Exact split-surjective lifting at a square-zero correction layer. -/
theorem gram_lift_square_zero [DecidableEq I]
    (A E : Matrix I I R) (X L : Matrix I J R) (T : Matrix J J R)
    (t : R) (hT : Tᵀ = T) (hE : Eᵀ = E)
    (hL : (L * T) * Xᵀ = 1) (ht : t * t = 0)
    (hA : A = gram X T + (t + t) • E) :
    ∃ Y : Matrix I J R,
      Y = X + t • (E * L) ∧ gram Y T = A := by
  obtain ⟨hleft, hright⟩ := split_cross_terms X L T E hT hE hL
  exact gram_lift_of_quadratic_vanishes A E X (E * L) T t
    hleft hright (by simp [ht]) hA

end Scientific.Algebra.MatrixGramLifting

#print axioms Scientific.Algebra.MatrixGramLifting.gram_add_smul
#print axioms Scientific.Algebra.MatrixGramLifting.gram_congruence
#print axioms Scientific.Algebra.MatrixGramLifting.gram_correction
#print axioms Scientific.Algebra.MatrixGramLifting.gram_lift_square_zero

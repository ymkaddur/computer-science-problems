import Mathlib.Data.Matrix.Mul

/-!
# Concrete graph-transfer matrix identities

This candidate records the rectangular block identities used by finite good-BONG
formation and distant-scale orbit shears.  It imports only the ordinary matrix
algebra layer; no p-adic type is used.  It was not compiled because the shared
compute lease was absent and the existing matrix import has previously exceeded
the bounded check in this workspace.
-/

open Matrix
open scoped Matrix

namespace Scientific.Algebra.GraphTransferMatrices

variable {R : Type*} [CommRing R]
variable {I J : Type*} [Fintype I] [Fintype J]
variable [DecidableEq I] [DecidableEq J]

def donorUpdate (A : Matrix I I R) (B : Matrix J J R)
    (S : Matrix J I R) : Matrix I I R :=
  A + Sᵀ * B * S

def recipientUpdate (A : Matrix I I R) (B : Matrix J J R)
    (T : Matrix I J R) : Matrix J J R :=
  B + Tᵀ * A * T

/-- The chosen graph maps kill the cross Gram block. -/
theorem cross_zero
    (A : Matrix I I R) (B BInv : Matrix J J R)
    (T : Matrix I J R) (S : Matrix J I R)
    (hA : Aᵀ = A) (hBInv : BInvᵀ = BInv)
    (hInv : BInv * B = 1)
    (hS : S = -(BInv * Tᵀ * A)) :
    A * T + Sᵀ * B = 0 := by
  rw [hS]
  simp only [Matrix.transpose_neg, Matrix.transpose_mul,
    Matrix.transpose_transpose, hA, hBInv, Matrix.neg_mul,
    Matrix.mul_assoc]
  rw [hInv, Matrix.mul_one]
  exact add_neg_cancel _

/-- The recipient Schur factor is exactly `B⁻¹ B'`. -/
theorem one_sub_ST_eq
    (A : Matrix I I R) (B BInv : Matrix J J R)
    (T : Matrix I J R) (S : Matrix J I R)
    (hInv : BInv * B = 1)
    (hS : S = -(BInv * Tᵀ * A)) :
    1 - S * T = BInv * recipientUpdate A B T := by
  rw [hS]
  simp only [recipientUpdate, Matrix.neg_mul, sub_neg_eq_add,
    Matrix.mul_add, Matrix.mul_assoc, hInv]

/-- Block inverse equations for `P=[I T; S I]`, expressed without constructing
the `Sum`-indexed block matrix. -/
structure GraphInverseCertificate
    (T : Matrix I J R) (S : Matrix J I R) where
  q11 : Matrix I I R
  q12 : Matrix I J R
  q21 : Matrix J I R
  q22 : Matrix J J R
  left11 : q11 + T * q21 = 1
  left12 : q12 + T * q22 = 0
  left21 : S * q11 + q21 = 0
  left22 : S * q12 + q22 = 1
  right11 : q11 + q12 * S = 1
  right12 : q11 * T + q12 = 0
  right21 : q21 + q22 * S = 0
  right22 : q21 * T + q22 = 1

/-- A two-sided inverse certificate for an ordinary square matrix. -/
structure InverseCertificate (matrix : Matrix J J R) where
  inverse : Matrix J J R
  left : inverse * matrix = 1
  right : matrix * inverse = 1

/-- If both `B` and the updated recipient `B'` are invertible, then
`I-ST=B⁻¹B'` has the explicit inverse `B'⁻¹B`. -/
def schurInverseCertificate
    (B BInv BPrime BPrimeInv : Matrix J J R)
    (hBLeft : BInv * B = 1) (hBRight : B * BInv = 1)
    (hPrimeLeft : BPrimeInv * BPrime = 1)
    (hPrimeRight : BPrime * BPrimeInv = 1) :
    InverseCertificate (BInv * BPrime) where
  inverse := BPrimeInv * B
  left := by
    simp only [Matrix.mul_assoc, hBRight, Matrix.mul_one,
      hPrimeLeft]
  right := by
    simp only [Matrix.mul_assoc, hPrimeRight, Matrix.mul_one,
      hBLeft]

/-- The explicit inverse blocks for `P=[I T; S I]`, with
`R=I-ST`. -/
def graphInverseCertificate
    (T : Matrix I J R) (S : Matrix J I R) (RInv : Matrix J J R)
    (hleft : RInv * (1 - S * T) = 1)
    (hright : (1 - S * T) * RInv = 1) :
    GraphInverseCertificate T S := by
  have expandRight : RInv = 1 + S * T * RInv := by
    calc
      RInv = 1 * RInv := by simp
      _ = ((1 - S * T) + S * T) * RInv := by simp
      _ = (1 - S * T) * RInv + (S * T) * RInv := by
        rw [Matrix.add_mul]
      _ = 1 + S * T * RInv := by rw [hright, Matrix.mul_assoc]
  have expandLeft : RInv = 1 + RInv * S * T := by
    calc
      RInv = RInv * 1 := by simp
      _ = RInv * ((1 - S * T) + S * T) := by simp
      _ = RInv * (1 - S * T) + RInv * (S * T) := by
        rw [Matrix.mul_add]
      _ = 1 + RInv * S * T := by rw [hleft, Matrix.mul_assoc]
  have expandRightS : RInv * S = S + S * T * RInv * S := by
    have equality := congrArg (fun matrix => matrix * S) expandRight
    simpa [Matrix.add_mul, Matrix.mul_assoc] using equality
  have expandLeftT : T * RInv = T + T * RInv * S * T := by
    have equality := congrArg (fun matrix => T * matrix) expandLeft
    simpa [Matrix.mul_add, Matrix.mul_assoc] using equality
  refine
    { q11 := 1 + T * RInv * S
      q12 := -(T * RInv)
      q21 := -(RInv * S)
      q22 := RInv
      left11 := ?_
      left12 := ?_
      left21 := ?_
      left22 := ?_
      right11 := ?_
      right12 := ?_
      right21 := ?_
      right22 := ?_ }
  · simp [Matrix.mul_assoc]
  · simp
  · rw [Matrix.mul_add, Matrix.mul_one, Matrix.mul_assoc,
      expandRightS]
    simp [Matrix.mul_assoc, add_assoc, add_comm, add_left_comm]
  · rw [Matrix.mul_neg, Matrix.mul_assoc, expandRight]
    simp [Matrix.mul_assoc, add_assoc, add_comm, add_left_comm]
  · simp [Matrix.mul_assoc]
  · rw [Matrix.add_mul, Matrix.one_mul, Matrix.mul_assoc,
      expandLeftT]
    simp [Matrix.mul_assoc, add_assoc, add_comm, add_left_comm]
  · simp
  · rw [Matrix.neg_mul, Matrix.mul_assoc, expandLeft]
    simp [Matrix.mul_assoc, add_assoc, add_comm, add_left_comm]

end Scientific.Algebra.GraphTransferMatrices


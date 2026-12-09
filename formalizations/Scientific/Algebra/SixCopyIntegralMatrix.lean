import Init

/-!
# The integral six-copy reflection matrix

Let `J` be the six-by-six all-one matrix.  The integer matrix `3I-J` has
diagonal entries two and off-diagonal entries minus one.  This file verifies
concretely, by kernel reduction,

`(3I-J)ᵀ(3I-J)=9I`.

Consequently, over any coefficient ring in which three is a unit, scaling this
integer matrix by `1/3` gives the integral orthogonal reflection
`I-(1/3)J` used by the CSP-0019 orbit cover.  The transfer of this integer
identity through a ring homomorphism is standard; the nontrivial finite matrix
calculation itself is checked here without importing Mathlib's matrix stack.
-/

namespace Scientific.Algebra.SixCopyIntegralMatrix

/-- Dot product of two finite integer rows. -/
def dot : List Int → List Int → Int
  | [], _ => 0
  | _, [] => 0
  | x :: xs, y :: ys => x * y + dot xs ys

/-- Rows of the integral matrix `3I-J`. -/
def reflectionRows : List (List Int) :=
  [ [2, -1, -1, -1, -1, -1],
    [-1, 2, -1, -1, -1, -1],
    [-1, -1, 2, -1, -1, -1],
    [-1, -1, -1, 2, -1, -1],
    [-1, -1, -1, -1, 2, -1],
    [-1, -1, -1, -1, -1, 2] ]

/-- Row Gram matrix of `3I-J`. -/
def reflectionGram : List (List Int) :=
  reflectionRows.map
    (fun left => reflectionRows.map (fun right => dot left right))

/-- Six-by-six identity matrix scaled by nine. -/
def nineIdentity : List (List Int) :=
  [ [9, 0, 0, 0, 0, 0],
    [0, 9, 0, 0, 0, 0],
    [0, 0, 9, 0, 0, 0],
    [0, 0, 0, 9, 0, 0],
    [0, 0, 0, 0, 9, 0],
    [0, 0, 0, 0, 0, 9] ]

/-- Concrete integral matrix identity behind the six-copy isometry. -/
theorem reflectionGram_eq_nineIdentity : reflectionGram = nineIdentity := by
  decide

end Scientific.Algebra.SixCopyIntegralMatrix

#print axioms Scientific.Algebra.SixCopyIntegralMatrix.reflectionGram_eq_nineIdentity

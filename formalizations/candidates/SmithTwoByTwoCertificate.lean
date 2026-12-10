import Scientific.Algebra.BinaryGraphGramTransfer

/-!
# Candidate: certified 2-by-2 Smith pivot elimination over a supplied DVR

This candidate implements the elementary reduction step rather than
accepting Smith exponents as input. Given a top-left entry of minimum
valuation, it extracts actual divisibility quotients for the other entries,
constructs unimodular row and column operations, clears the pivot row/column,
and proves the second diagonal entry is divisible by the first. It is not yet
counted as kernel-verified; finite pivot selection and higher-rank recursion
remain separate algorithmic steps.
-/

namespace Scientific.Algebra.SmithTwoByTwoCertificate

open Scientific.Algebra.ExtendedBinaryNormWitness
open Scientific.Algebra.EffectiveDyadicDVR

structure Matrix2 (R : Type) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R

def Matrix2.mul {R : Type} (V : ValuedCommRing R)
    (A B : Matrix2 R) : Matrix2 R :=
  ⟨V.add (V.mul A.a11 B.a11) (V.mul A.a12 B.a21),
   V.add (V.mul A.a11 B.a12) (V.mul A.a12 B.a22),
   V.add (V.mul A.a21 B.a11) (V.mul A.a22 B.a21),
   V.add (V.mul A.a21 B.a12) (V.mul A.a22 B.a22)⟩

def Matrix2.identity {R : Type} (V : ValuedCommRing R) : Matrix2 R :=
  ⟨V.one, V.zero, V.zero, V.one⟩

def Matrix2.diagonal {R : Type} (V : ValuedCommRing R)
    (a d : R) : Matrix2 R := ⟨a, V.zero, V.zero, d⟩

/-- Lower row operation `row₂ ↦ row₂-v row₁`. -/
def rowClear {R : Type} (V : ValuedCommRing R) (v : R) : Matrix2 R :=
  ⟨V.one, V.zero, V.neg v, V.one⟩

/-- Right column operation `col₂ ↦ col₂-q col₁`. -/
def colClear {R : Type} (V : ValuedCommRing R) (q : R) : Matrix2 R :=
  ⟨V.one, V.neg q, V.zero, V.one⟩

theorem rowClear_inverse_left {R : Type} (V : ValuedCommRing R) (v : R) :
    Matrix2.mul V (rowClear V v) (rowClear V (V.neg v)) =
      Matrix2.identity V := by
  apply Matrix2.ext <;>
    simp [Matrix2.mul, rowClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, V.add_left_neg]

theorem rowClear_inverse_right {R : Type} (V : ValuedCommRing R) (v : R) :
    Matrix2.mul V (rowClear V (V.neg v)) (rowClear V v) =
      Matrix2.identity V := by
  apply Matrix2.ext <;>
    simp [Matrix2.mul, rowClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, V.add_left_neg]

theorem colClear_inverse_left {R : Type} (V : ValuedCommRing R) (q : R) :
    Matrix2.mul V (colClear V q) (colClear V (V.neg q)) =
      Matrix2.identity V := by
  apply Matrix2.ext <;>
    simp [Matrix2.mul, colClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, V.add_left_neg]

theorem colClear_inverse_right {R : Type} (V : ValuedCommRing R) (q : R) :
    Matrix2.mul V (colClear V (V.neg q)) (colClear V q) =
      Matrix2.identity V := by
  apply Matrix2.ext <;>
    simp [Matrix2.mul, colClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, V.add_left_neg]

/-- Actual row/column elimination once the pivot divides the three remaining
entries. No determinant or diagonal exponent is supplied: both elementary
matrices are constructed and their inverses are explicit. -/
theorem smith2_eliminate {R : Type} (V : ValuedCommRing R)
    (M : Matrix2 R) (q v : R)
    (hq : M.a12 = V.mul M.a11 q)
    (hv : M.a21 = V.mul M.a11 v) :
    Matrix2.mul V (rowClear V v)
      (Matrix2.mul V M (colClear V q)) =
      Matrix2.diagonal V M.a11
        (sub V M.a22 (V.mul M.a21 q)) := by
  cases M with
  | mk a b c d =>
    simp only [Matrix2.mul, rowClear, colClear, Matrix2.diagonal,
      Matrix2.identity]
    simp [hq, hv, sub, V.one_mul, V.mul_one, V.zero_mul,
      V.mul_zero, V.add_zero, V.zero_add, V.add_comm,
      V.mul_assoc, V.mul_comm, mul_neg_left, mul_neg_right,
      add_neg_right, neg_add]

/-- Divisibility of the Schur-complement diagonal entry follows from
divisibility of the original four entries. -/
theorem smith2_second_diagonal_divides {D : SuppliedBackend}
    (M : Matrix2 D.O) (q v s : D.O)
    (hv : M.a21 = D.ring.mul M.a11 v)
    (hd : D.ring.mul M.a11 s = M.a22) :
    Divides D.ring M.a11
      (sub D.ring M.a22 (D.ring.mul M.a21 q)) := by
  refine ⟨sub D.ring s (D.ring.mul v q), ?_⟩
  calc
    D.ring.mul M.a11 (sub D.ring s (D.ring.mul v q)) =
        sub D.ring (D.ring.mul M.a11 s)
          (D.ring.mul M.a11 (D.ring.mul v q)) :=
            mul_sub_left D.ring M.a11 s (D.ring.mul v q)
    _ = sub D.ring M.a22
        (D.ring.mul (D.ring.mul M.a11 v) q) := by rw [hd]
    _ = sub D.ring M.a22 (D.ring.mul M.a21 q) := by rw [hv]

/-- A minimal top-left pivot yields all three integral quotients. -/
theorem smith2_quotients_of_minimal_pivot {D : SuppliedBackend}
    (M : Matrix2 D.O)
    (hab : leE (D.ring.value M.a11) (D.ring.value M.a12))
    (hac : leE (D.ring.value M.a11) (D.ring.value M.a21))
    (had : leE (D.ring.value M.a11) (D.ring.value M.a22)) :
    ∃ q v s,
      D.ring.mul M.a11 q = M.a12 ∧
      D.ring.mul M.a11 v = M.a21 ∧
      D.ring.mul M.a11 s = M.a22 := by
  have hq : Divides D.ring M.a11 M.a12 :=
    (D.dvd_iff_value M.a11 M.a12).2 hab
  have hv : Divides D.ring M.a11 M.a21 :=
    (D.dvd_iff_value M.a11 M.a21).2 hac
  have hs : Divides D.ring M.a11 M.a22 :=
    (D.dvd_iff_value M.a11 M.a22).2 had
  obtain ⟨q, hq⟩ := hq
  obtain ⟨v, hv⟩ := hv
  obtain ⟨s, hs⟩ := hs
  exact ⟨q, v, s, hq, hv, hs⟩

/-- Certified 2-by-2 Smith pivot step: the matrix is transformed to a diagonal
matrix by explicit invertible operations and the first diagonal entry divides
the second. The caller only supplies the valuation-minimal pivot position;
the quotient witnesses and all transformation certificates are constructed
inside the theorem. -/
theorem smith2_reduce_minimal_top_left {D : SuppliedBackend}
    (M : Matrix2 D.O)
    (hab : leE (D.ring.value M.a11) (D.ring.value M.a12))
    (hac : leE (D.ring.value M.a11) (D.ring.value M.a21))
    (had : leE (D.ring.value M.a11) (D.ring.value M.a22)) :
    ∃ q v s,
      Matrix2.mul D.ring (rowClear D.ring v)
        (Matrix2.mul D.ring M (colClear D.ring q)) =
        Matrix2.diagonal D.ring M.a11
          (sub D.ring M.a22 (D.ring.mul M.a21 q)) ∧
      Divides D.ring M.a11
        (sub D.ring M.a22 (D.ring.mul M.a21 q)) ∧
      Matrix2.mul D.ring (rowClear D.ring v)
        (rowClear D.ring (D.ring.neg v)) = Matrix2.identity D.ring ∧
      Matrix2.mul D.ring (colClear D.ring q)
        (colClear D.ring (D.ring.neg q)) = Matrix2.identity D.ring := by
  obtain ⟨q, v, s, hq, hv, hs⟩ :=
    smith2_quotients_of_minimal_pivot D M hab hac had
  refine ⟨q, v, s, smith2_eliminate D.ring M q v hq hv, ?_, ?_, ?_⟩
  · exact smith2_second_diagonal_divides D M q v s hv hs
  · exact rowClear_inverse_left D.ring v
  · exact colClear_inverse_left D.ring q

end Scientific.Algebra.SmithTwoByTwoCertificate

#print axioms Scientific.Algebra.SmithTwoByTwoCertificate.smith2_eliminate
#print axioms Scientific.Algebra.SmithTwoByTwoCertificate.smith2_reduce_minimal_top_left

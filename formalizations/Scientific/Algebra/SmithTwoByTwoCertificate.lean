import Scientific.Algebra.BinaryGraphGramTransfer

/-!
# Certified effective 2-by-2 Smith reduction over a supplied DVR

This module implements the complete dimension-two pivot algorithm rather than
accepting Smith exponents as input. It compares all four entry valuations,
selects a minimum deterministically, moves it to the leading position by a
reversible row/column permutation, extracts actual divisibility quotients,
constructs unimodular row and column operations, clears the pivot row/column,
and proves the second diagonal entry is divisible by the first. Arbitrary-rank
recursion and finite-precision quotient extraction remain separate steps.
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
  simp [Matrix2.mul, rowClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, V.add_left_neg]

theorem rowClear_inverse_right {R : Type} (V : ValuedCommRing R) (v : R) :
    Matrix2.mul V (rowClear V (V.neg v)) (rowClear V v) =
      Matrix2.identity V := by
  simp [Matrix2.mul, rowClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, add_neg_right]

theorem colClear_inverse_left {R : Type} (V : ValuedCommRing R) (q : R) :
    Matrix2.mul V (colClear V q) (colClear V (V.neg q)) =
      Matrix2.identity V := by
  simp [Matrix2.mul, colClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, add_neg_right]

theorem colClear_inverse_right {R : Type} (V : ValuedCommRing R) (q : R) :
    Matrix2.mul V (colClear V (V.neg q)) (colClear V q) =
      Matrix2.identity V := by
  simp [Matrix2.mul, colClear, Matrix2.identity, neg_neg,
      V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, V.add_left_neg]

/-- Actual row/column elimination once the pivot divides the three remaining
entries. No determinant or diagonal exponent is supplied: both elementary
matrices are constructed and their inverses are explicit. -/
theorem smith2_eliminate {R : Type} (V : ValuedCommRing R)
    (M : Matrix2 R) (q v : R)
    (hq : V.mul M.a11 q = M.a12)
    (hv : V.mul M.a11 v = M.a21) :
    Matrix2.mul V (rowClear V v)
      (Matrix2.mul V M (colClear V q)) =
      Matrix2.diagonal V M.a11
        (sub V M.a22 (V.mul M.a21 q)) := by
  cases M with
  | mk a b c d =>
    simp [Matrix2.mul, rowClear, colClear, Matrix2.diagonal,
      sub, hq, hv, V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
      V.add_zero, V.zero_add, V.add_comm, V.mul_comm,
      mul_neg_right, add_neg_right]

/-- Divisibility of the Schur-complement diagonal entry follows from
divisibility of the original four entries. -/
theorem smith2_second_diagonal_divides {D : SuppliedBackend}
    (M : Matrix2 D.O) (q v s : D.O)
    (hv : D.ring.mul M.a11 v = M.a21)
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
        (D.ring.mul (D.ring.mul M.a11 v) q) := by
          rw [hd, ← D.ring.mul_assoc]
    _ = sub D.ring M.a22 (D.ring.mul M.a21 q) := by rw [hv]

/-- A minimal top-left pivot yields all three integral quotients. -/
theorem smith2_quotients_of_minimal_pivot {D : SuppliedBackend}
    (M : Matrix2 D.O)
    (hab : leE (D.ring.value M.a11) (D.ring.value M.a12))
    (hac : leE (D.ring.value M.a11) (D.ring.value M.a21))
    (had : leE (D.ring.value M.a11) (D.ring.value M.a22)) :
    ∃ (q v s : D.O),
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

inductive PivotPosition where
  | a11 | a12 | a21 | a22
  deriving DecidableEq, Repr

def decLeE (x y : EVal) : Decidable (leE x y) := by
  cases x with
  | none =>
    cases y with
    | none => exact isTrue (by simp [leE])
    | some b => exact isFalse (by simp [leE])
  | some a =>
    cases y with
    | none => exact isTrue (by simp [leE])
    | some b =>
      exact if h : a ≤ b then isTrue (by simpa [leE] using h)
        else isFalse (by simpa [leE] using h)

theorem leE_refl (x : EVal) : leE x x := by
  cases x <;> simp [leE]

def entryAt {R : Type} (M : Matrix2 R) : PivotPosition → R
  | .a11 => M.a11
  | .a12 => M.a12
  | .a21 => M.a21
  | .a22 => M.a22

/-- Choose the lower-valued of two actual matrix entries. Ties are resolved
deterministically in favour of the left entry. -/
def choosePair {D : SuppliedBackend} (M : Matrix2 D.O)
    (p q : PivotPosition) : PivotPosition :=
  letI := decLeE (D.ring.value (entryAt M p))
    (D.ring.value (entryAt M q))
  if leE (D.ring.value (entryAt M p)) (D.ring.value (entryAt M q))
  then p else q

theorem choosePair_minimal {D : SuppliedBackend} (M : Matrix2 D.O)
    (p q : PivotPosition) :
    leE (D.ring.value (entryAt M (choosePair M p q)))
      (D.ring.value (entryAt M p)) ∧
    leE (D.ring.value (entryAt M (choosePair M p q)))
      (D.ring.value (entryAt M q)) := by
  letI := decLeE (D.ring.value (entryAt M p))
    (D.ring.value (entryAt M q))
  by_cases h : leE (D.ring.value (entryAt M p))
      (D.ring.value (entryAt M q))
  · simp [choosePair, h, leE_refl]
  · have h' := (leE_total (D.ring.value (entryAt M p))
      (D.ring.value (entryAt M q))).resolve_left h
    simp [choosePair, h, h', leE_refl]

/-- A deterministic four-entry minimum search. This is executable comparison
logic over the finite valuation representation, not an assumed pivot index. -/
def choosePivot {D : SuppliedBackend} (M : Matrix2 D.O) : PivotPosition :=
  choosePair M (choosePair M (choosePair M .a11 .a12) .a21) .a22

theorem choosePivot_minimal {D : SuppliedBackend} (M : Matrix2 D.O) :
    leE (D.ring.value (entryAt M (choosePivot M))) (D.ring.value M.a11) ∧
    leE (D.ring.value (entryAt M (choosePivot M))) (D.ring.value M.a12) ∧
    leE (D.ring.value (entryAt M (choosePivot M))) (D.ring.value M.a21) ∧
    leE (D.ring.value (entryAt M (choosePivot M))) (D.ring.value M.a22) := by
  let p₁ := choosePair M .a11 .a12
  let p₂ := choosePair M p₁ .a21
  have h₁ := choosePair_minimal M .a11 .a12
  have h₂ := choosePair_minimal M p₁ .a21
  have h₃ := choosePair_minimal M p₂ .a22
  refine ⟨leE_trans h₃.1 (leE_trans h₂.1 h₁.1),
    leE_trans h₃.1 (leE_trans h₂.1 h₁.2),
    leE_trans h₃.1 h₂.2, h₃.2⟩

/-- Move the selected entry to the top-left by the corresponding row and/or
column swap. Each case is a literal permutation of the four matrix entries. -/
def movePivot {R : Type} (p : PivotPosition) (M : Matrix2 R) : Matrix2 R :=
  match p with
  | .a11 => M
  | .a12 => ⟨M.a12, M.a11, M.a22, M.a21⟩
  | .a21 => ⟨M.a21, M.a22, M.a11, M.a12⟩
  | .a22 => ⟨M.a22, M.a21, M.a12, M.a11⟩

theorem movePivot_involutive {R : Type} (p : PivotPosition)
    (M : Matrix2 R) : movePivot p (movePivot p M) = M := by
  cases p <;> cases M <;> rfl

theorem movePivot_top_left {R : Type} (p : PivotPosition)
    (M : Matrix2 R) : (movePivot p M).a11 = entryAt M p := by
  cases p <;> rfl

theorem movePivot_minimal {D : SuppliedBackend} (M : Matrix2 D.O) :
    leE (D.ring.value (movePivot (choosePivot M) M).a11)
      (D.ring.value (movePivot (choosePivot M) M).a12) ∧
    leE (D.ring.value (movePivot (choosePivot M) M).a11)
      (D.ring.value (movePivot (choosePivot M) M).a21) ∧
    leE (D.ring.value (movePivot (choosePivot M) M).a11)
      (D.ring.value (movePivot (choosePivot M) M).a22) := by
  obtain ⟨h11, h12, h21, h22⟩ := choosePivot_minimal M
  cases p : choosePivot M
  · simpa [movePivot, entryAt, p] using And.intro h12 (And.intro h21 h22)
  · simpa [movePivot, entryAt, p] using And.intro h11 (And.intro h22 h21)
  · simpa [movePivot, entryAt, p] using And.intro h22 (And.intro h11 h12)
  · simpa [movePivot, entryAt, p] using And.intro h21 (And.intro h12 h11)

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
    ∃ (q v : D.O),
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
    smith2_quotients_of_minimal_pivot (D := D) M hab hac had
  refine ⟨q, v, smith2_eliminate D.ring M q v hq hv, ?_, ?_, ?_⟩
  · exact smith2_second_diagonal_divides (D := D) M q v s hv hs
  · exact rowClear_inverse_left D.ring v
  · exact colClear_inverse_left D.ring q

/-- Complete effective 2-by-2 Smith reduction: select a minimum entry by
valuation comparisons, move it to the leading position by a reversible row/
column permutation, extract integral quotient witnesses, and clear the pivot
row and column. The output diagonal entries satisfy the Smith divisibility
condition. The algorithm is explicit for dimension two; higher-rank recursion
and finite-precision quotient extraction are separate steps. -/
theorem smith2_reduce_effective {D : SuppliedBackend} (M : Matrix2 D.O) :
    ∃ p q v,
      movePivot p (movePivot p M) = M ∧
      Matrix2.mul D.ring (rowClear D.ring v)
        (Matrix2.mul D.ring (movePivot p M) (colClear D.ring q)) =
        Matrix2.diagonal D.ring (movePivot p M).a11
          (sub D.ring (movePivot p M).a22
            (D.ring.mul (movePivot p M).a21 q)) ∧
      Divides D.ring (movePivot p M).a11
        (sub D.ring (movePivot p M).a22
          (D.ring.mul (movePivot p M).a21 q)) ∧
      Matrix2.mul D.ring (rowClear D.ring v)
        (rowClear D.ring (D.ring.neg v)) = Matrix2.identity D.ring ∧
      Matrix2.mul D.ring (colClear D.ring q)
        (colClear D.ring (D.ring.neg q)) = Matrix2.identity D.ring := by
  let p := choosePivot M
  have hp := movePivot_minimal (D := D) M
  obtain ⟨q, v, hdiag, hdiv, hrow, hcol⟩ :=
    smith2_reduce_minimal_top_left (D := D) (movePivot p M) hp.1 hp.2.1 hp.2.2
  exact ⟨p, q, v, movePivot_involutive p M, hdiag, hdiv, hrow, hcol⟩

end Scientific.Algebra.SmithTwoByTwoCertificate

#print axioms Scientific.Algebra.SmithTwoByTwoCertificate.smith2_eliminate
#print axioms Scientific.Algebra.SmithTwoByTwoCertificate.smith2_reduce_minimal_top_left
#print axioms Scientific.Algebra.SmithTwoByTwoCertificate.smith2_reduce_effective

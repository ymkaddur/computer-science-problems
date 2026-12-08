import Mathlib

/-! Exact virtual boundary stress factorization, over an arbitrary field.
The rank-nullity gluing argument in the manuscript is separate. -/

namespace BoundaryStresses

open Matrix

theorem interface_unique {F p k q : Type*} [Field F]
    [Fintype p] [Fintype k] [Fintype q] [DecidableEq p] [DecidableEq q]
    (X : Matrix k p F) (Y : Matrix q k F)
    (L : Matrix p k F) (U : Matrix k q F)
    (hL : L * X = 1) (hU : Y * U = 1)
    (R : Matrix p k F) (C : Matrix k q F) (hc : X * R = C * Y) :
    ∃! Z : Matrix p q F, R = Z * Y ∧ C = X * Z := by
  have hR : R = (L * C) * Y := by
    calc
      R = (L * X) * R := by rw [hL, Matrix.one_mul]
      _ = L * (X * R) := Matrix.mul_assoc _ _ _
      _ = L * (C * Y) := by rw [hc]
      _ = (L * C) * Y := (Matrix.mul_assoc _ _ _).symm
  have hC : C = X * (L * C) := by
    calc
      C = C * (Y * U) := by rw [hU, Matrix.mul_one]
      _ = (C * Y) * U := (Matrix.mul_assoc _ _ _).symm
      _ = (X * R) * U := by rw [hc]
      _ = X * (R * U) := Matrix.mul_assoc _ _ _
      _ = X * (L * C) := by rw [hR, Matrix.mul_assoc (L * C), hU, Matrix.mul_one]
  refine ⟨L * C, ⟨hR, hC⟩, ?_⟩
  intro Z hZ
  calc
    Z = (L * X) * Z := by rw [hL, Matrix.one_mul]
    _ = L * (X * Z) := Matrix.mul_assoc _ _ _
    _ = L * C := by rw [← hZ.2]

#print axioms interface_unique

end BoundaryStresses

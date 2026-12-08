import Mathlib

/-! Component of the partition-coloring reduction. This declaration
    verifies the exact forbidden-pair relation of a single edge row,
    not the NP-hardness reduction or the full minimax theorem. -/

namespace ProductKernelContinuation

def edgeRow {V : Type*} [DecidableEq V] (u v x : V) : ℕ :=
  if x = u then 1 else if x = v then 4 else 2

theorem edgeRow_incompatible_iff {V : Type*} [DecidableEq V]
    (u v y z : V) (huv : u ≠ v) :
    (2 * edgeRow u v y < edgeRow u v z ∨
     2 * edgeRow u v z < edgeRow u v y) ↔
    (y = u ∧ z = v) ∨ (y = v ∧ z = u) := by
  by_cases hyu : y = u <;> by_cases hyv : y = v <;>
    by_cases hzu : z = u <;> by_cases hzv : z = v <;>
    simp_all [edgeRow]

#print axioms edgeRow_incompatible_iff
end ProductKernelContinuation

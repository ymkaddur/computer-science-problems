import Mathlib

/-! Kernel-checked numerical consequences of the decision-tree
capacity argument. The decision-tree argument itself
is not yet formalized. -/

def poolCapacity (q b : ℕ) : ℕ :=
  ∑ j ∈ Finset.range q, min b (2^j)

theorem poolCapacity_succ (q b : ℕ) :
    poolCapacity (q+1) b = poolCapacity q b + min b (2^q) := by
  simp [poolCapacity, Finset.sum_range_succ]

theorem poolCapacity_membership (q : ℕ) : poolCapacity q 1 = q := by
  induction q with
  | zero => simp [poolCapacity]
  | succ q ih =>
    have hp : 0 < (2 : ℕ)^q := pow_pos (by decide) _
    have h1 : 1 ≤ (2 : ℕ)^q := by omega
    rw [poolCapacity_succ, ih, min_eq_left h1]

theorem detection_balance (a : ℝ) (_ha : 0 ≤ a) (ha1 : a ≤ 1) :
    1 - (1 / (2-a)) * (1-a) = 1 / (2-a) := by
  have hn : 2-a ≠ 0 := by linarith
  field_simp [hn]; ring

#print axioms poolCapacity_succ
#print axioms poolCapacity_membership
#print axioms detection_balance

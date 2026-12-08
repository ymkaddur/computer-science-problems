import Mathlib

/-! Kernel-checked scalar core of the strict-separation obstruction.
The matrix-to-energy reduction is in the paper; the full graph-rank
theorem is not formalized. See ../README.md for verification scope. -/

theorem opposite_sign_energy
    (p q c : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (h1 : p+c = 0) (h2 : c-q = 0) :
    p = 0 ∧ q = 0 := by
  constructor <;> linarith

theorem affine_rank_budget
    (r e m : ℕ) (he : e ≤ r) (hm : m ≤ r-e) :
    e+m ≤ r := by omega

#print axioms opposite_sign_energy
#print axioms affine_rank_budget

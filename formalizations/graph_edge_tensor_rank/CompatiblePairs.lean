import Mathlib.Data.Matrix.Basis
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

open scoped BigOperators

namespace GraphCompatibility

variable {K N : Type*} [Field K] [Fintype N] [DecidableEq N]

def edgeMatrix (i j : N) : Matrix N N K :=
  Matrix.single i j 1 - Matrix.single j i 1

/-- Compatibility forces the two oriented edge columns to preserve the edge plane. -/
theorem compatible_edge_column (X Y : Matrix N N K) (i j v : N)
    (hij : i ≠ j) (hvi : v ≠ i) (hvj : v ≠ j)
    (h : X * edgeMatrix i j = edgeMatrix i j * Y.transpose) :
    X v i = 0 ∧ X v j = 0 := by
  have h₁ := congrFun (congrFun h v) j
  have h₂ := congrFun (congrFun h v) i
  simp [edgeMatrix, Matrix.mul_sub, Matrix.sub_mul,
    Matrix.mul_single_apply_of_ne, Matrix.single_mul_apply_of_ne,
    hij, Ne.symm hij, hvi, hvj] at h₁ h₂
  exact ⟨h₁,h₂⟩

/-- The diagonal scalars swap between compatible slots along an edge. -/
theorem compatible_edge_diagonal (X Y : Matrix N N K) (i j : N)
    (hij : i ≠ j)
    (h : X * edgeMatrix i j = edgeMatrix i j * Y.transpose) :
    X i i = Y j j ∧ X j j = Y i i := by
  have h₁ := congrFun (congrFun h i) j
  have h₂ := congrFun (congrFun h j) i
  simp [edgeMatrix, Matrix.mul_sub, Matrix.sub_mul,
    Matrix.mul_single_apply_of_ne, Matrix.single_mul_apply_of_ne,
    hij, Ne.symm hij] at h₁ h₂
  exact ⟨h₁,h₂⟩

/-- Off-diagonal leaf coordinates of the two compatible endomorphisms are opposite. -/
theorem compatible_edge_offdiag (X Y : Matrix N N K) (i j : N)
    (hij : i ≠ j)
    (h : X * edgeMatrix i j = edgeMatrix i j * Y.transpose) :
    X j i = -(Y j i) ∧ X i j = -(Y i j) := by
  have h₁ := congrFun (congrFun h j) j
  have h₂ := congrFun (congrFun h i) i
  simp [edgeMatrix, Matrix.mul_sub, Matrix.sub_mul,
    Matrix.mul_single_apply_of_ne, Matrix.single_mul_apply_of_ne,
    hij, Ne.symm hij] at h₁ h₂
  exact ⟨h₁, neg_eq_iff_eq_neg.mp h₂⟩

/-- Two distinct neighbours force every off-diagonal entry of the vertex column to vanish. -/
theorem compatible_two_neighbors (X Y : Matrix N N K) (i j l v : N)
    (hij : i ≠ j) (hil : i ≠ l) (hjl : j ≠ l) (hvi : v ≠ i)
    (h₁ : X * edgeMatrix i j = edgeMatrix i j * Y.transpose)
    (h₂ : X * edgeMatrix i l = edgeMatrix i l * Y.transpose) :
    X v i = 0 := by
  by_cases hvj : v = j
  · subst v
    exact (compatible_edge_column X Y i l j hil hvi hjl h₂).1
  · exact (compatible_edge_column X Y i j v hij hvi hvj h₁).1

omit [Fintype N] [DecidableEq N] in
/-- A nonzero scalar gap determines each commuting leaf coordinate. -/
theorem commuting_leaf_unique (a₀ b₀ a b x y : K)
    (hgap : a₀ - b₀ ≠ 0)
    (h : (a₀-b₀)*x = (a-b)*y) :
    x = ((a-b)*y)/(a₀-b₀) := by
  apply (eq_div_iff hgap).2
  rw [mul_comm x]
  exact h

end GraphCompatibility

namespace ExteriorConditioning

/-- The two-column leverage bound, expressed without a square root. -/
theorem pair_leverage_bound (p q s : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (_hs : 0 ≤ s) (h : s^2 ≤ p*q) :
    2*s ≤ p+q := by
  by_contra! hbad
  have h₁ : 0 ≤ (p-q)^2 := sq_nonneg _
  have h₂ : 0 ≤ p+q := add_nonneg hp hq
  have h₃ : 0 < (2*s-(p+q))*(2*s+(p+q)) := by
    apply mul_pos (sub_pos.mpr hbad)
    linarith
  nlinarith

/-- Exact equality forces both leverages to coincide with the gain. -/
theorem pair_leverage_equality (p q s : ℝ)
    (h : s^2 ≤ p*q) (hEq : p+q = 2*s) :
    p=s ∧ q=s := by
  have h₁ : (p-q)^2 ≤ 0 := by nlinarith [congrArg (fun x : ℝ => x^2) hEq]
  have h₂ : p=q := by nlinarith [sq_nonneg (p-q)]
  constructor <;> linarith

variable {I : Type*} [Fintype I]

/-- Summing the pair budget for a matching gives the global minimum-gain bound. -/
theorem matching_gain_budget (p q : I → ℝ) (s k : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i) (hs : 0 ≤ s)
    (h : ∀ i, s^2 ≤ p i*q i)
    (htrace : ∑ i, (p i + q i) = k) :
    2*(Fintype.card I : ℝ)*s ≤ k := by
  calc
    _ = ∑ _ : I, 2*s := by simp; ring
    _ ≤ ∑ i, (p i+q i) := Finset.sum_le_sum fun i _ =>
      pair_leverage_bound _ _ _ (hp i) (hq i) hs (h i)
    _ = k := htrace

end ExteriorConditioning

#print axioms GraphCompatibility.compatible_edge_column
#print axioms GraphCompatibility.compatible_edge_diagonal
#print axioms GraphCompatibility.compatible_edge_offdiag
#print axioms GraphCompatibility.compatible_two_neighbors
#print axioms GraphCompatibility.commuting_leaf_unique
#print axioms ExteriorConditioning.pair_leverage_bound
#print axioms ExteriorConditioning.pair_leverage_equality
#print axioms ExteriorConditioning.matching_gain_budget


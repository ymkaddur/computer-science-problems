import Mathlib

/-! Pointwise cubic SDP gap certificate. The scalar contraction
identities encode the trace expansion; the PSD trace lemma below
takes an explicit factorization of the moment defect. The entire
lifted feasibility and projection theorem is not formalized. -/

namespace CubicSDPGap
open Matrix
open scoped Matrix

theorem factored_trace_nonneg {ι : Type*} [Fintype ι]
    (A B : Matrix ι ι ℝ) (hA : A.PosSemidef) :
    0 ≤ (A * (B * Bᴴ)).trace := by
  have h := (hA.conjTranspose_mul_mul_same B).trace_nonneg
  rw [Matrix.trace_mul_comm (Bᴴ * A) B, ← Matrix.mul_assoc,
    Matrix.trace_mul_comm (B * Bᴴ) A] at h
  exact h

/-- All scalar names refer to contractions of the matrices in the paper:
qY = tr(QY), aY = tr(AY), ay = yᵀAy, qy = yᵀQy,
yg = yᵀg, and ell is the affine and constant contribution. -/
theorem pointwise_gap_identity
    (qY aY ay qy yg z ell : ℝ)
    (htrace : aY - yg = qY - qy) :
    (qY/3 + ell + z/6) - (ay/6 + qy/3 + ell) =
      (aY-ay)/3 + (z-2*yg+ay)/6 := by
  linarith

theorem pointwise_gap_nonneg
    (qY aY ay qy yg z ell : ℝ)
    (htrace : aY - yg = qY - qy)
    (hpsd : 0 ≤ aY-ay)
    (hslack : 0 ≤ z-2*yg+ay) :
    ay/6+qy/3+ell ≤ qY/3+ell+z/6 := by
  have h := pointwise_gap_identity qY aY ay qy yg z ell htrace
  linarith

theorem zero_gap_components (v r : ℝ)
    (hv : 0 ≤ v) (hr : 0 ≤ r) (hz : v/3+r/6=0) :
    v=0 ∧ r=0 := by
  constructor <;> linarith

theorem quantitative_slack_bound (v r delta : ℝ)
    (hv : 0 ≤ v) (hr : 0 ≤ r) (h : delta=v/3+r/6) :
    v≤3*delta ∧ r≤6*delta := by
  constructor <;> linarith

#print axioms factored_trace_nonneg
#print axioms pointwise_gap_identity
#print axioms pointwise_gap_nonneg
#print axioms zero_gap_components
#print axioms quantitative_slack_bound
end CubicSDPGap

import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace ContinuationInformation

def qshape (u v c x : ℝ) : ℝ :=
  ((1-x)*u+x*v)^2+c*x*(1-x)

private def qa (h : ℝ) : ℝ := 50000*h^2-26600*h+4293
private def qb (h : ℝ) : ℝ := 40000*h^2-40000*h+10017
private def qc (h : ℝ) : ℝ := 50000*h^2-73400*h+27693

theorem quartic_matrix_positive (h u v : ℝ) :
    0 ≤ qa h*u^2+2*qb h*u*v+qc h*v^2 := by
  have ha : 0 < qa h := by
    unfold qa
    nlinarith [sq_nonneg (h-133/500)]
  have hd : 0 ≤ qa h*qc h-(qb h)^2 := by
    have he : qa h*qc h-(qb h)^2 =
        900000000*(h*(1-h)-1391/10000)^2+1131831 := by
      unfold qa qb qc
      ring
    rw [he]
    nlinarith [sq_nonneg (h*(1-h)-1391/10000)]
  have hpos : 0 ≤ (qa h*u+qb h*v)^2+
      (qa h*qc h-(qb h)^2)*v^2 :=
    add_nonneg (sq_nonneg _) (mul_nonneg hd (sq_nonneg _))
  have he : (qa h*u+qb h*v)^2+(qa h*qc h-(qb h)^2)*v^2 =
      qa h*(qa h*u^2+2*qb h*u*v+qc h*v^2) := by ring
  rw [he] at hpos
  exact nonneg_of_mul_nonneg_right hpos ha

/-- Rational dual certificate for every quadratic in the indicated cone. -/
theorem quartic_envelope (h u v c : ℝ) (hc : 0 ≤ c) :
    h*(1-h)*(qshape u v c (1/3)+qshape u v c (2/3))/2 ≤
      (3/125)*(h*qshape u v c 0+(1-h)*qshape u v c 1)+
      (53/200)*(h*qshape u v c (3/10)+(1-h)*qshape u v c (7/10)) := by
  have hm := quartic_matrix_positive h u v
  have he : (3/125)*(h*qshape u v c 0+(1-h)*qshape u v c 1)+
      (53/200)*(h*qshape u v c (3/10)+(1-h)*qshape u v c (7/10)) -
      h*(1-h)*(qshape u v c (1/3)+qshape u v c (2/3))/2 =
      (qa h*u^2+2*qb h*u*v+qc h*v^2)/180000+
        c*((53/200)*(21/100)-(2/9)*h*(1-h)) := by
    unfold qshape qa qb qc
    ring
  have ht : 0 ≤ (53/200 : ℝ)*(21/100)-(2/9)*h*(1-h) := by
    nlinarith [sq_nonneg (h-1/2)]
  have hsum := add_nonneg (div_nonneg hm (by norm_num : (0 : ℝ) ≤ 180000))
    (mul_nonneg hc ht)
  rw [← he] at hsum
  linarith

/-- Summation of the exact rational certificate. No grid or numerical tolerance. -/
theorem quartic_risk_certificate {n : ℕ} (h u v c : Fin n → ℝ)
    (hc : ∀ i, 0 ≤ c i)
    (h0 : (∑ i, h i*qshape (u i) (v i) (c i) 0) ≤ 1)
    (h1 : (∑ i, (1-h i)*qshape (u i) (v i) (c i) 1) ≤ 1)
    (h3 : (∑ i, h i*qshape (u i) (v i) (c i) (3/10)) ≤ 10/7)
    (h7 : (∑ i, (1-h i)*qshape (u i) (v i) (c i) (7/10)) ≤ 10/7) :
    341/7875 ≤ (2/9 : ℝ)*(1-∑ i, h i*(1-h i)*
      (qshape (u i) (v i) (c i) (1/3)+qshape (u i) (v i) (c i) (2/3))/2) := by
  have hsum := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => quartic_envelope (h i) (u i) (v i) (c i) (hc i))
  have he :
      (∑ i, ((3/125 : ℝ)*(h i*qshape (u i) (v i) (c i) 0+
        (1-h i)*qshape (u i) (v i) (c i) 1)+
        (53/200)*(h i*qshape (u i) (v i) (c i) (3/10)+
        (1-h i)*qshape (u i) (v i) (c i) (7/10)))) =
      (3/125)*((∑ i, h i*qshape (u i) (v i) (c i) 0)+
        (∑ i, (1-h i)*qshape (u i) (v i) (c i) 1))+
      (53/200)*((∑ i, h i*qshape (u i) (v i) (c i) (3/10))+
        (∑ i, (1-h i)*qshape (u i) (v i) (c i) (7/10))) := by
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [he] at hsum
  have hl : (∑ i, h i*(1-h i)*
      (qshape (u i) (v i) (c i) (1/3)+qshape (u i) (v i) (c i) (2/3))/2) =
      (∑ i, h i*(1-h i)*
      (qshape (u i) (v i) (c i) (1/3)+qshape (u i) (v i) (c i) (2/3)))/2 := by
    simp only [div_eq_mul_inv, Finset.sum_mul]
  rw [hl] at hsum
  rw [hl]
  linarith

theorem quartic_seven_strict : (1/24 : ℝ) < 341/7875 := by norm_num

end ContinuationInformation
#print axioms ContinuationInformation.quartic_matrix_positive
#print axioms ContinuationInformation.quartic_envelope
#print axioms ContinuationInformation.quartic_risk_certificate
#print axioms ContinuationInformation.quartic_seven_strict

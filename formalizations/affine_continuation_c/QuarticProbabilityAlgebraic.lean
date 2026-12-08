import QuarticRiskCore
import Mathlib.Tactic.FieldSimp

namespace ContinuationInformation

/-- An elementary endpoint argument avoiding topological imports. -/
theorem affine_lower_endpoint (A B : ℝ) (hB : 0 ≤ B)
    (h : ∀ x : ℝ, 0 < x → x < 1 → (1-x)*(A-B*x) ≤ 1) : A ≤ 1 := by
  by_contra hn
  have ha : 1 < A := lt_of_not_ge hn
  have hd : 0 < 2*(A+B) := by linarith
  let x : ℝ := (A-1)/(2*(A+B))
  have hx : 0 < x := div_pos (by linarith) hd
  have hx1 : x < 1 := (div_lt_iff₀ hd).mpr (by linarith)
  have he : x*(2*(A+B))=A-1 := by
    dsimp [x]
    exact div_mul_cancel₀ _ (ne_of_gt hd)
  have hh := h x hx hx1
  have hb : 0 ≤ B*x^2 := mul_nonneg hB (sq_nonneg _)
  nlinarith only [hh,he,hb,ha]

/-- Every factorized quadratic has a linear lower envelope at zero. -/
theorem qshape_lower (u v c x : ℝ) (hc : 0 ≤ c)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    u^2 - 2 * |u*(v-u)| * x ≤ qshape u v c x := by
  have h₁ : 0 ≤ (x*(v-u))^2 := sq_nonneg _
  have h₂ : 0 ≤ c*x*(1-x) := mul_nonneg (mul_nonneg hc hx) (sub_nonneg.mpr hx1)
  have h₃ : 0 ≤ (|u*(v-u)|+u*(v-u))*x :=
    mul_nonneg (by linarith [neg_abs_le (u*(v-u))]) hx
  unfold qshape
  nlinarith only [h₁,h₂,h₃]

/-- The probability normalization inequality forces the endpoint bound. -/
theorem qshape_sum_endpoint {n : ℕ} (a u v c : Fin n → ℝ)
    (ha : ∀ i, 0 ≤ a i) (hc : ∀ i, 0 ≤ c i)
    (h : ∀ x : ℝ, 0 < x → x < 1 →
      (1-x)*(∑ i, a i*qshape (u i) (v i) (c i) x) ≤ 1) :
    (∑ i, a i*qshape (u i) (v i) (c i) 0) ≤ 1 := by
  let A := ∑ i, a i*(u i)^2
  let B := ∑ i, a i*(2*|u i*(v i-u i)|)
  have hB : 0 ≤ B := by
    apply Finset.sum_nonneg
    intro i hi
    exact mul_nonneg (ha i) (mul_nonneg (by norm_num) (abs_nonneg _))
  have hh : ∀ x : ℝ, 0 < x → x < 1 → (1-x)*(A-B*x) ≤ 1 := by
    intro x hx hx1
    have hs : (∑ i, a i*((u i)^2-2 * |u i*(v i-u i)| * x)) ≤
        ∑ i, a i*qshape (u i) (v i) (c i) x :=
      Finset.sum_le_sum (fun i _ =>
        mul_le_mul_of_nonneg_left (qshape_lower (u i) (v i) (c i) x
          (hc i) hx.le hx1.le) (ha i))
    have he : (∑ i, a i*((u i)^2-2 * |u i*(v i-u i)| * x))=A-B*x := by
      dsimp [A,B]
      simp only [Finset.sum_mul, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he] at hs
    exact le_trans (mul_le_mul_of_nonneg_left hs (sub_nonneg.mpr hx1.le)) (h x hx hx1)
  have hA := affine_lower_endpoint A B hB hh
  have he : (∑ i, a i*qshape (u i) (v i) (c i) 0)=A := by
    dsimp [A]
    apply Finset.sum_congr rfl
    intro i hi
    simp [qshape]
  rwa [he]

/-- The probability-level theorem after the intermediate-coordinate
    quadratics have been identified. No endpoint or mass inequalities
    are assumed: they follow from nonnegativity and unbiasedness. -/
theorem factorized_quartic_probability_bound {n : ℕ}
    (p : Fin n → ℝ → ℝ) (h u v c : Fin n → ℝ)
    (hh : ∀ i, 0 ≤ h i ∧ h i ≤ 1)
    (hc : ∀ i, 0 ≤ c i)
    (hp : ∀ i x, 0 ≤ x → x ≤ 1 → 0 ≤ p i x)
    (hnorm : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, p i x)=1)
    (hmean : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, h i*p i x)=x)
    (hfac : ∀ i, (0 < h i ∧ h i < 1 →
       ∀ x : ℝ, p i x=x*(1-x)*qshape (u i) (v i) (c i) x) ∧
       (¬ (0 < h i ∧ h i < 1) → ∀ x : ℝ, qshape (u i) (v i) (c i) x=0)) :
    341/7875 ≤ ((∑ i, p i (1/3)*(h i-1/3)^2)+
      (∑ i, p i (2/3)*(h i-2/3)^2))/2 := by
  let q := fun i x => qshape (u i) (v i) (c i) x
  have hweighted : ∀ x, 0 ≤ x → x ≤ 1 →
      (∑ i, (1-h i)*p i x)=1-x := by
    intro x hx hx1
    simp only [sub_mul, one_mul, Finset.sum_sub_distrib, hnorm x hx hx1, hmean x hx hx1]
  have hsingle : ∀ i x, 0 ≤ x → x ≤ 1 →
      x*(1-x)*q i x ≤ p i x := by
    intro i x hx hx1
    by_cases hi : 0 < h i ∧ h i < 1
    · exact le_of_eq ((hfac i).1 hi x).symm
    · have hz : q i x=0 := (hfac i).2 hi x
      simp only [hz,mul_zero]
      exact hp i x hx hx1
  have hm0 : ∀ x : ℝ, 0<x → x<1 →
      (1-x)*(∑ i, h i*q i x) ≤ 1 := by
    intro x hx hx1
    have hs : (∑ i, h i*(x*(1-x)*q i x)) ≤ ∑ i,h i*p i x :=
      Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hsingle i x hx.le hx1.le) (hh i).1)
    have he : (∑ i, h i*(x*(1-x)*q i x)) =
        x*((1-x)*(∑ i,h i*q i x)) := by
      simp only [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he,hmean x hx.le hx1.le] at hs
    exact (mul_le_mul_iff_right₀ hx).mp (by simpa only [mul_one] using hs)
  have hm1 : ∀ x : ℝ, 0<x → x<1 →
      x*(∑ i,(1-h i)*q i x) ≤ 1 := by
    intro x hx hx1
    have hs : (∑ i, (1-h i)*(x*(1-x)*q i x)) ≤ ∑ i,(1-h i)*p i x :=
      Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hsingle i x hx.le hx1.le) (sub_nonneg.mpr (hh i).2))
    have he : (∑ i, (1-h i)*(x*(1-x)*q i x)) =
        (1-x)*(x*(∑ i,(1-h i)*q i x)) := by
      simp only [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he,hweighted x hx.le hx1.le] at hs
    exact (mul_le_mul_iff_right₀ (sub_pos.mpr hx1)).mp (by simpa only [mul_one] using hs)
  have h0 : (∑ i, h i*q i 0) ≤ 1 := by
    apply qshape_sum_endpoint h u v c (fun i => (hh i).1) hc hm0
  have hreflect (i : Fin n) (x : ℝ) :
      qshape (v i) (u i) (c i) x = q i (1-x) := by
    dsimp [q,qshape]
    ring
  have hrev : ∀ x : ℝ, 0 < x → x < 1 →
      (1-x)*(∑ i,(1-h i)*qshape (v i) (u i) (c i) x) ≤ 1 := by
    intro x hx hx1
    simp only [hreflect]
    exact hm1 (1-x) (by linarith) (by linarith)
  have h1 : (∑ i, (1-h i)*q i 1) ≤ 1 := by
    have hr := qshape_sum_endpoint (fun i => 1-h i) v u c
      (fun i => sub_nonneg.mpr (hh i).2) hc hrev
    simpa only [hreflect,sub_zero] using hr
  have h3 := hm0 (3/10) (by norm_num) (by norm_num)
  have h7 := hm1 (7/10) (by norm_num) (by norm_num)
  have h3' : (∑ i, h i*q i (3/10)) ≤ 10/7 := by linarith
  have h7' : (∑ i, (1-h i)*q i (7/10)) ≤ 10/7 := by linarith
  have cert := quartic_risk_certificate h u v c hc h0 h1 h3' h7'
  have hrisk : ∀ x, 0 ≤ x → x ≤ 1 →
      (∑ i, p i x*(h i-x)^2) =
      x*(1-x)*(1-∑ i,h i*(1-h i)*q i x) := by
    intro x hx hx1
    have hterm : ∀ i, h i*(1-h i)*p i x =
        x*(1-x)*(h i*(1-h i)*q i x) := by
      intro i
      by_cases hi : 0 < h i ∧ h i < 1
      · rw [(hfac i).1 hi x]
        change h i*(1-h i)*(x*(1-x)*q i x)=_
        ring
      · have he : h i=0 ∨ h i=1 := by
          by_contra hne
          push Not at hne
          exact hi ⟨lt_of_le_of_ne (hh i).1 (Ne.symm hne.1),
            lt_of_le_of_ne (hh i).2 hne.2⟩
        rcases he with he | he <;> simp [he]
    have hsum : (∑ i, h i*(1-h i)*p i x) =
        x*(1-x)*(∑ i, h i*(1-h i)*q i x) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun i _ => hterm i)
    have he : (∑ i, p i x*(h i-x)^2) =
        (∑ i, h i*p i x)- (∑ i, h i*(1-h i)*p i x) -
        2*x*(∑ i,h i*p i x)+x^2*(∑ i,p i x) := by
      simp only [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he,hsum,hmean x hx hx1,hnorm x hx hx1]
    ring
  rw [hrisk (1/3) (by norm_num) (by norm_num),hrisk (2/3) (by norm_num) (by norm_num)]
  have he : (∑ i,h i*(1-h i)*(q i (1/3)+q i (2/3))) =
      (∑ i,h i*(1-h i)*q i (1/3))+(∑ i,h i*(1-h i)*q i (2/3)) := by
    simp only [mul_add,Finset.sum_add_distrib]
  change 341/7875 ≤ (2/9 : ℝ)*(1-∑ i,h i*(1-h i)*
      (q i (1/3)+q i (2/3))/2) at cert
  have hdiv : (∑ i,h i*(1-h i)*(q i (1/3)+q i (2/3))/2) =
      (∑ i,h i*(1-h i)*(q i (1/3)+q i (2/3)))/2 := by
    simp only [div_eq_mul_inv, Finset.sum_mul]
  rw [hdiv,he] at cert
  linarith


end ContinuationInformation
#print axioms ContinuationInformation.affine_lower_endpoint
#print axioms ContinuationInformation.qshape_lower
#print axioms ContinuationInformation.qshape_sum_endpoint
#print axioms ContinuationInformation.factorized_quartic_probability_bound

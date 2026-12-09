import QuarticRiskCore

namespace ContinuationInformation

/-- Exact one-step adaptive bias for a finite zero-mean signed response.
    A Boolean selector is a deterministic state-dependent choice of
    identity rather than reset. The bound is attained by selecting
    the nonnegative responses. -/
theorem adaptive_subset_bias_exact {n : ℕ} (a : Fin n → ℝ)
    (ha : (∑ i,a i)=0) :
    (∀ s : Fin n → Bool, |∑ i, if s i then a i else 0| ≤
      (∑ i, |a i|)/2) ∧
    (∃ s : Fin n → Bool,
      (∑ i, if s i then a i else 0)=(∑ i, |a i|)/2) := by
  classical
  constructor
  · intro s
    have hu : (∑ i, 2*(if s i then a i else 0)) ≤
        (∑ i, (a i+|a i|)) := by
      apply Finset.sum_le_sum
      intro i hi
      cases h : s i <;> simp only [Bool.false_eq_true, if_false, if_true, mul_zero] <;>
        linarith [le_abs_self (a i),neg_abs_le (a i)]
    have hl : (∑ i, -2*(if s i then a i else 0)) ≤
        (∑ i, (-a i+|a i|)) := by
      apply Finset.sum_le_sum
      intro i hi
      cases h : s i <;> simp only [Bool.false_eq_true, if_false, if_true, mul_zero] <;>
        linarith [le_abs_self (a i),neg_abs_le (a i)]
    rw [← Finset.mul_sum,Finset.sum_add_distrib,ha,zero_add] at hu
    rw [← Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_neg_distrib,ha,neg_zero,zero_add] at hl
    exact abs_le.mpr ⟨by linarith only [hl],by linarith only [hu]⟩
  · let s : Fin n → Bool := fun i => decide (0 ≤ a i)
    refine ⟨s,?_⟩
    have he : (∑ i, 2*(if s i then a i else 0)) =
        (∑ i, (a i+|a i|)) := by
      apply Finset.sum_congr rfl
      intro i hi
      by_cases h : 0 ≤ a i
      · simp [s,h,abs_of_nonneg h]
        ring
      · have hn : a i ≤ 0 := le_of_lt (lt_of_not_ge h)
        simp [s,h,abs_of_nonpos hn]
    rw [← Finset.mul_sum,Finset.sum_add_distrib,ha,zero_add] at he
    linarith only [he]

/-- The probability-level specialization: the expected response
    under an identity/reset selector can deviate by exactly half
    the absolute-error moment of a bounded unbiased decoder. -/
theorem adaptive_probability_bias_exact {n : ℕ} (p h : Fin n → ℝ)
    (x : ℝ) (hp : ∀ i, 0 ≤ p i)
    (hn : (∑ i,p i)=1) (hm : (∑ i,p i*h i)=x) :
    (∀ s : Fin n → Bool, |∑ i, if s i then p i*(h i-x) else 0| ≤
      (∑ i,p i*|h i-x|)/2) ∧
    (∃ s : Fin n → Bool,
      (∑ i, if s i then p i*(h i-x) else 0)=(∑ i,p i*|h i-x|)/2) := by
  have ha : (∑ i,p i*(h i-x))=0 := by
    simp only [mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul,hn,hm,one_mul,sub_self]
  simpa only [abs_mul,abs_of_nonneg (hp _)] using
    (adaptive_subset_bias_exact (fun i => p i*(h i-x)) ha)

end ContinuationInformation

#print axioms ContinuationInformation.adaptive_subset_bias_exact
#print axioms ContinuationInformation.adaptive_probability_bias_exact

import QuarticRiskCore

namespace ContinuationInformation

/-- Exit probabilities sum to one after normalization by the exit rate. -/
theorem phase_exit_balance {j : ℕ} (w r s : Fin j → ℝ)
    (hpos : ∀ i, r i+s i ≠ 0) (hw : ∑ i,w i = 1) :
    (∑ i,w i/(r i+s i)*s i) = 1-(∑ i,w i/(r i+s i)*r i) := by
  have he : (∑ i,w i/(r i+s i)*r i)+(∑ i,w i/(r i+s i)*s i)=1 := by
    rw [← Finset.sum_add_distrib, ← hw]
    apply Finset.sum_congr rfl
    intro i hi
    rw [← mul_add, div_mul_cancel₀ _ (hpos i)]
  linarith

/-- Balance of an individual auxiliary phase. -/
theorem phase_local_balance (a w r s : ℝ) (hd : r+s ≠ 0) :
    a*w+(1-(r+s))*(a*(w/(r+s)))=a*(w/(r+s)) := by
  have he : (w/(r+s))*(r+s)=w := div_mul_cancel₀ _ hd
  calc
    a*w+(1-(r+s))*(a*(w/(r+s))) =
        a*w+a*(w/(r+s))-a*((w/(r+s))*(r+s)) := by ring
    _ = a*(w/(r+s)) := by rw [he]; ring

/-- Starting-state balance of the variable-duration composition.
    Here a is the unnormalized stationary mass of each outer start state. -/
theorem phase_start_balance {m j : ℕ} (a : Fin m → ℝ)
    (w r s : Fin j → ℝ) (P M : Fin m → Fin m → ℝ)
    (hpos : ∀ i, r i+s i ≠ 0) (hw : ∑ i,w i = 1)
    (θ : ℝ) (hθ : θ = ∑ i,w i/(r i+s i)*r i)
    (ha : ∀ l, (∑ k,a k*(θ*P k l+(1-θ)*M k l))=a l) :
    ∀ l, (∑ k, ∑ i,a k*(w i/(r i+s i))*(r i*P k l+s i*M k l))=a l := by
  intro l
  have hminus := phase_exit_balance w r s hpos hw
  rw [← hθ] at hminus
  rw [← ha l]
  apply Finset.sum_congr rfl
  intro k hk
  have he : (∑ i,a k*(w i/(r i+s i))*(r i*P k l+s i*M k l)) =
      a k*((∑ i,w i/(r i+s i)*r i)*P k l+
        (∑ i,w i/(r i+s i)*s i)*M k l) := by
    simp only [Finset.mul_sum, Finset.sum_mul, mul_add, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [he,← hθ,hminus]

/-- Every outer marginal is unchanged by the common phase duration factor. -/
theorem phase_outer_marginal {j : ℕ} (a : ℝ)
    (w d : Fin j → ℝ) (c : ℝ)
    (hc : c*(1+∑ i,w i/d i)=1) :
    c*a+(∑ i,c*a*(w i/d i))=a := by
  rw [← Finset.mul_sum]
  calc
    c*a+c*a*(∑ i,w i/d i) = a*(c*(1+∑ i,w i/d i)) := by ring
    _ = a := by rw [hc,mul_one]

end ContinuationInformation

#print axioms ContinuationInformation.phase_exit_balance
#print axioms ContinuationInformation.phase_local_balance
#print axioms ContinuationInformation.phase_start_balance
#print axioms ContinuationInformation.phase_outer_marginal

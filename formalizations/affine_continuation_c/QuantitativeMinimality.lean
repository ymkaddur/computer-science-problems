import StochasticReduction

namespace ContinuationInformation

/-- Exact defect identity for arbitrary signed profile vectors. -/
theorem profile_energy_defect {n : ℕ} (a l : Fin n → ℝ)
    (K : Fin n → Fin n → ℝ) (hK : IsRowStochastic K) :
    (∑ i, ∑ j, a i*K i j*(l i-l j)^2) =
      (∑ j, (lawPush a K j-a j)*(l j)^2) -
      2*(∑ j, (lawPush (fun i => a i*l i) K j-a j*l j)*l j) := by
  have h1 : (∑ i, ∑ j, a i*K i j*(l i)^2) =
      ∑ i, a i*(l i)^2 := by
    apply Finset.sum_congr rfl
    intro i hi
    calc
      (∑ j, a i*K i j*(l i)^2) =
          (a i*(l i)^2)*(∑ j, K i j) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ = _ := by rw [hK.2 i,mul_one]
  have h2 : (∑ i, ∑ j, a i*K i j*(l j)^2) =
      ∑ j, lawPush a K j*(l j)^2 := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j hj
    rw [← Finset.sum_mul]
    rfl
  have h3 : (∑ i, ∑ j, a i*K i j*l i*l j) =
      ∑ j, lawPush (fun i => a i*l i) K j*l j := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j hj
    unfold lawPush
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  have he : (∑ i, ∑ j, a i*K i j*(l i-l j)^2) =
      (∑ i, ∑ j, a i*K i j*(l i)^2)+
      (∑ i, ∑ j, a i*K i j*(l j)^2)-
      2*(∑ i, ∑ j, a i*K i j*l i*l j) := by
    simp only [Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [he,h1,h2,h3]
  simp only [sub_mul,Finset.sum_sub_distrib]
  have h4 : (∑ j, a j*l j*l j) = ∑ j, a j*(l j)^2 := by
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [h4]
  ring

/-- A stochastic factorization through m labels has trace at most m. -/
theorem stochastic_factor_trace_bound {n m : ℕ}
    (M : Fin n → Fin m → ℝ) (S : Fin m → Fin n → ℝ)
    (hM : IsRowStochastic M) (hS : IsRowStochastic S) :
    (∑ i, kernelCompose M S i i) ≤ (m : ℝ) := by
  calc
    (∑ i, kernelCompose M S i i) = ∑ j, kernelCompose S M j j := by
      unfold kernelCompose
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j hj
      apply Finset.sum_congr rfl
      intro i hi
      ring
    _ ≤ ∑ _j : Fin m, (1 : ℝ) := by
      apply Finset.sum_le_sum
      intro j hj
      have h := stochastic_compose S M hS hM
      have hle := Finset.single_le_sum (fun k _ => h.1 j k) (Finset.mem_univ j)
      rwa [h.2 j] at hle
    _ = _ := by simp

/-- Finite witness separation forces a quantitative reconstruction defect.
    The input parameter Delta is a lower bound for the squared profile
    separation. The right side uses the exact signed reconstruction
    residuals, not an assumed bound on the profile energy. -/
theorem quantitative_profile_reduction {n m v : ℕ}
    (a : Fin n → ℝ) (l : Fin v → Fin n → ℝ)
    (M : Fin n → Fin m → ℝ) (S : Fin m → Fin n → ℝ)
    (α Δ : ℝ) (hα : 0 ≤ α) (hΔ : 0 ≤ Δ)
    (ha : ∀ i, α ≤ a i)
    (hM : IsRowStochastic M) (hS : IsRowStochastic S)
    (hsep : ∀ i j, i ≠ j → Δ ≤ ∑ t, (l t i-l t j)^2) :
    α*Δ*((n : ℝ)-(m : ℝ)) ≤
      ∑ t, ((∑ j, (lawPush a (kernelCompose M S) j-a j)*(l t j)^2) -
        2*(∑ j, (lawPush (fun i => a i*l t i) (kernelCompose M S) j-a j*l t j)*l t j)) := by
  classical
  let K := kernelCompose M S
  have hK := stochastic_compose M S hM hS
  have ht := stochastic_factor_trace_bound M S hM hS
  have hrow (i : Fin n) : (∑ j, if i=j then 0 else K i j) = 1-K i i := by
    have he : (∑ j, if i=j then 0 else K i j) =
        ∑ j, (K i j - (if i=j then K i i else 0)) := by
      apply Finset.sum_congr rfl
      intro j hj
      by_cases h : i=j
      · subst j
        simp
      · simp [h]
    rw [he,Finset.sum_sub_distrib,hK.2 i]
    simp
  have hoff : (∑ i, ∑ j, if i=j then 0 else K i j) =
      (n : ℝ)-∑ i, K i i := by
    simp only [hrow,Finset.sum_sub_distrib]
    simp
  have hlocal (i j : Fin n) :
      α*Δ*(if i=j then 0 else K i j) ≤
        ∑ t, a i*K i j*(l t i-l t j)^2 := by
    by_cases h : i=j
    · subst j
      simp
    · simp only [h,if_false]
      rw [← Finset.mul_sum]
      calc
        α*Δ*K i j = (α*K i j)*Δ := by ring
        _ ≤ (a i*K i j)*Δ :=
          mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_right (ha i) (hK.1 i j)) hΔ
        _ ≤ _ := mul_le_mul_of_nonneg_left (hsep i j h)
          (mul_nonneg (le_trans hα (ha i)) (hK.1 i j))
  calc
    α*Δ*((n : ℝ)-(m : ℝ)) ≤ α*Δ*((n : ℝ)-∑ i, K i i) :=
      mul_le_mul_of_nonneg_left (sub_le_sub_left ht _) (mul_nonneg hα hΔ)
    _ = ∑ i, ∑ j, α*Δ*(if i=j then 0 else K i j) := by
      rw [← hoff]
      simp only [Finset.mul_sum]
    _ ≤ ∑ i, ∑ j, ∑ t, a i*K i j*(l t i-l t j)^2 :=
      Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => hlocal i j))
    _ = ∑ t, ∑ i, ∑ j, a i*K i j*(l t i-l t j)^2 := by
      calc
        (∑ i, ∑ j, ∑ t, a i*K i j*(l t i-l t j)^2) =
            ∑ i, ∑ t, ∑ j, a i*K i j*(l t i-l t j)^2 := by
          apply Finset.sum_congr rfl
          intro i hi
          rw [Finset.sum_comm]
        _ = _ := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro t ht'
      exact profile_energy_defect a (l t) K hK

/-- A direct total-variation form with a uniform absolute profile bound.
    No normalization of the signed witness vectors is needed. -/
theorem quantitative_profile_reduction_l1 {n m v : ℕ}
    (a : Fin n → ℝ) (l : Fin v → Fin n → ℝ)
    (M : Fin n → Fin m → ℝ) (S : Fin m → Fin n → ℝ)
    (α Δ B δ : ℝ) (hα : 0 ≤ α) (hΔ : 0 ≤ Δ)
    (hB : 0 ≤ B)
    (ha : ∀ i, α ≤ a i)
    (hM : IsRowStochastic M) (hS : IsRowStochastic S)
    (hsep : ∀ i j, i ≠ j → Δ ≤ ∑ t, (l t i-l t j)^2)
    (hl : ∀ t j, |l t j| ≤ B)
    (hA : (∑ j, |lawPush a (kernelCompose M S) j-a j|) ≤ 2*δ)
    (hP : ∀ t, (∑ j, |lawPush (fun i => a i*l t i)
      (kernelCompose M S) j-a j*l t j|) ≤ 2*δ) :
    α*Δ*((n : ℝ)-(m : ℝ)) ≤ (v : ℝ)*(2*δ*B^2+4*δ*B) := by
  let K := kernelCompose M S
  have hsquare (t : Fin v) (j : Fin n) : (l t j)^2 ≤ B^2 := by
    have hab := abs_le.mp (hl t j)
    nlinarith [mul_nonneg (sub_nonneg.mpr hab.2) (by linarith : 0 ≤ B+l t j)]
  have href (t : Fin v) :
      (∑ j, (lawPush a K j-a j)*(l t j)^2) ≤ 2*δ*B^2 := by
    calc
      (∑ j, (lawPush a K j-a j)*(l t j)^2) ≤
          ∑ j, |lawPush a K j-a j| * B^2 := by
        apply Finset.sum_le_sum
        intro j hj
        exact le_trans
          (mul_le_mul_of_nonneg_right (le_abs_self _) (sq_nonneg _))
          (mul_le_mul_of_nonneg_left (hsquare t j) (abs_nonneg _))
      _ = (∑ j, |lawPush a K j-a j|)*B^2 := by rw [Finset.sum_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right hA (sq_nonneg _)
  have hwit (t : Fin v) :
      -(∑ j, (lawPush (fun i => a i*l t i) K j-a j*l t j)*l t j) ≤ 2*δ*B := by
    rw [← Finset.sum_neg_distrib]
    calc
      (∑ j, -((lawPush (fun i => a i*l t i) K j-a j*l t j)*l t j)) ≤
          ∑ j, |lawPush (fun i => a i*l t i) K j-a j*l t j| * B := by
        apply Finset.sum_le_sum
        intro j hj
        apply le_trans (neg_le_abs _)
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hl t j) (abs_nonneg _)
      _ = (∑ j, |lawPush (fun i => a i*l t i) K j-a j*l t j|)*B := by
        rw [Finset.sum_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right (hP t) hB
  apply le_trans (quantitative_profile_reduction a l M S α Δ hα hΔ ha hM hS hsep)
  calc
    (∑ t, ((∑ j, (lawPush a K j-a j)*(l t j)^2) -
        2*(∑ j, (lawPush (fun i => a i*l t i) K j-a j*l t j)*l t j))) ≤
        ∑ _t : Fin v, (2*δ*B^2+4*δ*B) := by
      apply Finset.sum_le_sum
      intro t ht
      linarith [href t, hwit t]
    _ = _ := by simp

end ContinuationInformation

#print axioms ContinuationInformation.quantitative_profile_reduction
#print axioms ContinuationInformation.quantitative_profile_reduction_l1

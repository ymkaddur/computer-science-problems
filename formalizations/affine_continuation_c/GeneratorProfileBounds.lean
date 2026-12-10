import StochasticReduction

namespace ContinuationInformation

/-- The energy identity for a row generator, rather than a stochastic
    matrix. The diagonal terms vanish in the squared differences. -/
theorem generator_profile_energy {n : ℕ} (a l : Fin n → ℝ)
    (G : Fin n → Fin n → ℝ)
    (hrow : ∀ i, (∑ j, G i j)=0)
    (ha : ∀ j, lawPush a G j=0) :
    (∑ i, ∑ j, a i*G i j*(l i-l j)^2) =
      -2*(∑ j, lawPush (fun i => a i*l i) G j*l j) := by
  have h1 : (∑ i, ∑ j, a i*G i j*(l i)^2)=0 := by
    apply Finset.sum_eq_zero
    intro i hi
    calc
      (∑ j, a i*G i j*(l i)^2) =
          (a i*(l i)^2)*(∑ j, G i j) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ = 0 := by rw [hrow i,mul_zero]
  have h2 : (∑ i, ∑ j, a i*G i j*(l j)^2)=0 := by
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro j hj
    rw [← Finset.sum_mul]
    change lawPush a G j*(l j)^2=0
    rw [ha j,zero_mul]
  have h3 : (∑ i, ∑ j, a i*G i j*l i*l j) =
      ∑ j, lawPush (fun i => a i*l i) G j*l j := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j hj
    unfold lawPush
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  have he : (∑ i, ∑ j, a i*G i j*(l i-l j)^2) =
      (∑ i, ∑ j, a i*G i j*(l i)^2)+
      (∑ i, ∑ j, a i*G i j*(l j)^2)-
      2*(∑ i, ∑ j, a i*G i j*l i*l j) := by
    simp only [Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [he,h1,h2,h3]
  ring

/-- Finite witness separation bounds the total off-diagonal rate
    of any compatible generator fixing the reference law. The right
    side is expressed solely in its prescribed observable action. -/
theorem generator_separation_rate_bound {n v : ℕ}
    (a : Fin n → ℝ) (l : Fin v → Fin n → ℝ)
    (G : Fin n → Fin n → ℝ) (α Δ : ℝ)
    (hα : 0 ≤ α) (hΔ : 0 ≤ Δ) (ha : ∀ i, α ≤ a i)
    (hrow : ∀ i, (∑ j,G i j)=0)
    (hoff : ∀ i j, i ≠ j → 0 ≤ G i j)
    (hstat : ∀ j, lawPush a G j=0)
    (hsep : ∀ i j, i ≠ j → Δ ≤ ∑ t,(l t i-l t j)^2) :
    α*Δ*(∑ i, ∑ j, if i=j then 0 else G i j) ≤
      ∑ t, (-2*(∑ j, lawPush (fun i => a i*l t i) G j*l t j)) := by
  classical
  have hlocal (i j : Fin n) :
      α*Δ*(if i=j then 0 else G i j) ≤
        ∑ t, a i*G i j*(l t i-l t j)^2 := by
    by_cases h : i=j
    · subst j
      simp
    · simp only [h,if_false]
      rw [← Finset.mul_sum]
      calc
        α*Δ*G i j = (α*G i j)*Δ := by ring
        _ ≤ (a i*G i j)*Δ :=
          mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_right (ha i) (hoff i j h)) hΔ
        _ ≤ _ := mul_le_mul_of_nonneg_left (hsep i j h)
          (mul_nonneg (le_trans hα (ha i)) (hoff i j h))
  calc
    α*Δ*(∑ i, ∑ j, if i=j then 0 else G i j) =
        ∑ i, ∑ j, α*Δ*(if i=j then 0 else G i j) := by
      simp only [Finset.mul_sum]
    _ ≤ ∑ i, ∑ j, ∑ t, a i*G i j*(l t i-l t j)^2 :=
      Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => hlocal i j))
    _ = ∑ t, ∑ i, ∑ j, a i*G i j*(l t i-l t j)^2 := by
      calc
        (∑ i, ∑ j, ∑ t, a i*G i j*(l t i-l t j)^2) =
            ∑ i, ∑ t, ∑ j, a i*G i j*(l t i-l t j)^2 := by
          apply Finset.sum_congr rfl
          intro i hi
          rw [Finset.sum_comm]
        _ = _ := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro t ht
      exact generator_profile_energy a (l t) G hrow hstat

/-- No nonzero invisible Markov generator remains when every pair
    of labels has separated likelihood profiles. -/
theorem separated_invisible_generator_zero {n v : ℕ}
    (a : Fin n → ℝ) (l : Fin v → Fin n → ℝ)
    (G : Fin n → Fin n → ℝ) (α Δ : ℝ)
    (hα : 0 < α) (hΔ : 0 < Δ) (ha : ∀ i, α ≤ a i)
    (hrow : ∀ i, (∑ j,G i j)=0)
    (hoff : ∀ i j, i ≠ j → 0 ≤ G i j)
    (hstat : ∀ j, lawPush a G j=0)
    (hsep : ∀ i j, i ≠ j → Δ ≤ ∑ t,(l t i-l t j)^2)
    (hinv : ∀ t j, lawPush (fun i => a i*l t i) G j=0) :
    ∀ i j, G i j=0 := by
  classical
  have hb := generator_separation_rate_bound a l G α Δ hα.le hΔ.le
    ha hrow hoff hstat hsep
  simp only [hinv,zero_mul,Finset.sum_const_zero,mul_zero] at hb
  have hn : ∀ i j, 0 ≤ (if i=j then 0 else G i j) := by
    intro i j
    by_cases he : i=j
    · simp [he]
    · simpa only [he,if_false] using hoff i j he
  have hs : (∑ i, ∑ j, if i=j then 0 else G i j) ≤ 0 := by
    apply (mul_le_mul_iff_right₀ (mul_pos hα hΔ)).mp
    simpa only [mul_zero] using hb
  have hz : ∀ i j, i ≠ j → G i j=0 := by
    intro i j he
    have hl : (if i=j then 0 else G i j) ≤
        ∑ i', ∑ j', if i'=j' then 0 else G i' j' := by
      exact le_trans
        (Finset.single_le_sum (fun k _ => hn i k) (Finset.mem_univ j))
        (Finset.single_le_sum
          (fun k _ => Finset.sum_nonneg (fun l _ => hn k l)) (Finset.mem_univ i))
    simp only [he,if_false] at hl
    exact le_antisymm (le_trans hl hs) (hoff i j he)
  intro i j
  by_cases he : i=j
  · subst j
    have hsum : (∑ k, G i k)=G i i := by
      apply Finset.sum_eq_single i
      · intro k hk hkne
        exact hz i k (Ne.symm hkne)
      · intro hi
        exact (hi (Finset.mem_univ i)).elim
    rw [hrow i] at hsum
    exact hsum.symm
  · exact hz i j he

end ContinuationInformation

#print axioms ContinuationInformation.generator_profile_energy
#print axioms ContinuationInformation.generator_separation_rate_bound
#print axioms ContinuationInformation.separated_invisible_generator_zero

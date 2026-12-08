import StochasticReduction

namespace ContinuationInformation

/-- A fixed distribution and a fixed signed vector have zero squared
    likelihood-profile energy across every edge of the Markov kernel.
    Strict positivity is required only of the reference distribution. -/
theorem invariant_profile_edge {n : ℕ} (a p : Fin n → ℝ)
    (K : Fin n → Fin n → ℝ) (hK : IsRowStochastic K)
    (ha : ∀ i, 0 < a i)
    (haf : lawPush a K = a) (hpf : lawPush p K = p)
    (i j : Fin n) (hij : 0 < K i j) :
    p i/a i = p j/a j := by
  let L : Fin n → ℝ := fun i => p i/a i
  have haL (i : Fin n) : a i*L i = p i := by
    dsimp [L]
    rw [mul_comm,div_mul_cancel₀ _ (ne_of_gt (ha i))]
  have henergy : (∑ i, ∑ j, a i*K i j*(L i-L j)^2)=0 := by
    have h1 : (∑ i, ∑ j, a i*K i j*(L i)^2) =
        ∑ i, a i*(L i)^2 := by
      apply Finset.sum_congr rfl
      intro i hi
      calc
        (∑ j, a i*K i j*(L i)^2) =
            (a i*(L i)^2)*(∑ j, K i j) := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro j hj
          ring
        _ = _ := by rw [hK.2 i,mul_one]
    have h2 : (∑ i, ∑ j, a i*K i j*(L j)^2) =
        ∑ j, a j*(L j)^2 := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j hj
      rw [← Finset.sum_mul]
      change lawPush a K j*(L j)^2=_
      rw [haf]
    have h3 : (∑ i, ∑ j, a i*K i j*L i*L j) =
        ∑ j, a j*(L j)^2 := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j hj
      have he : (∑ i, a i*K i j*L i*L j) =
          (∑ i,p i*K i j)*L j := by
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro i hi
        calc
          a i*K i j*L i*L j = (a i*L i)*K i j*L j := by ring
          _ = _ := by rw [haL i]
      rw [he]
      change lawPush p K j*L j=_
      rw [hpf,← haL j]
      ring
    have he : (∑ i, ∑ j, a i*K i j*(L i-L j)^2) =
        (∑ i, ∑ j, a i*K i j*(L i)^2)+
        (∑ i, ∑ j, a i*K i j*(L j)^2)-
        2*(∑ i, ∑ j, a i*K i j*L i*L j) := by
      simp only [Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      apply Finset.sum_congr rfl
      intro j hj
      ring
    rw [he,h1,h2,h3]
    ring
  have hn : ∀ i j, 0 ≤ a i*K i j*(L i-L j)^2 :=
    fun i j => mul_nonneg (mul_nonneg (ha i).le (hK.1 i j)) (sq_nonneg _)
  have ht : a i*K i j*(L i-L j)^2 ≤
      ∑ i, ∑ j, a i*K i j*(L i-L j)^2 :=
    le_trans
      (Finset.single_le_sum (fun k _ => hn i k) (Finset.mem_univ j))
      (Finset.single_le_sum
        (fun k _ => Finset.sum_nonneg (fun l _ => hn k l)) (Finset.mem_univ i))
  rw [henergy] at ht
  by_contra hne
  have hd : L i-L j≠0 := sub_ne_zero.mpr hne
  exact (not_lt_of_ge ht) (mul_pos (mul_pos (ha i) hij) (sq_pos_of_ne_zero hd))

/-- If every pair of active labels has a different likelihood profile,
    no statistically equivalent experiment has fewer labels.
    There is no assumption of independence, continuity, polynomiality,
    irreducibility, or positivity of the other experiment. -/
theorem irredundant_state_count {X : Type*} {n m : ℕ}
    (p : X → Fin n → ℝ) (q : X → Fin m → ℝ) (x0 : X)
    (M : Fin n → Fin m → ℝ) (S : Fin m → Fin n → ℝ)
    (hM : IsRowStochastic M) (hS : IsRowStochastic S)
    (hm : ∀ x, q x = lawPush (p x) M)
    (hs : ∀ x, p x = lawPush (q x) S)
    (hp : ∀ i, 0 < p x0 i)
    (hsep : ∀ i j, i ≠ j → ∃ x, p x i/p x0 i ≠ p x j/p x0 j) :
    n ≤ m := by
  classical
  let K := kernelCompose M S
  have hK : IsRowStochastic K := stochastic_compose _ _ hM hS
  have hfix : ∀ x, lawPush (p x) K = p x := by
    intro x
    dsimp [K]
    rw [← lawPush_compose,← hm x,← hs x]
  have hdiag : ∀ i j, 0 < K i j → i=j := by
    intro i j h
    by_contra hn
    obtain ⟨x,hx⟩ := hsep i j hn
    exact hx (invariant_profile_edge (p x0) (p x) K hK hp
      (hfix x0) (hfix x) i j h)
  have hex : ∀ i, ∃ j, 0 < M i j := by
    intro i
    by_contra hn
    push Not at hn
    have hzero : (∑ j,M i j)=0 := by
      apply Finset.sum_eq_zero
      intro j hj
      exact le_antisymm (hn j) (hM.1 i j)
    rw [hM.2 i] at hzero
    norm_num at hzero
  choose f hf using hex
  have hpos : ∀ j, ∃ k, 0 < S j k := by
    intro j
    by_contra hn
    push Not at hn
    have hzero : (∑ k,S j k)=0 := by
      apply Finset.sum_eq_zero
      intro k hk
      exact le_antisymm (hn k) (hS.1 j k)
    rw [hS.2 j] at hzero
    norm_num at hzero
  have hinj : Function.Injective f := by
    intro i i' he
    obtain ⟨k,hk⟩ := hpos (f i)
    have hget (u : Fin n) (hu : 0 < M u (f i)) : 0 < K u k := by
      apply lt_of_lt_of_le (mul_pos hu hk)
      dsimp [K,kernelCompose]
      exact Finset.single_le_sum
        (fun j _ => mul_nonneg (hM.1 u j) (hS.1 j k)) (Finset.mem_univ (f i))
    have h1 := hdiag i k (hget i (hf i))
    have h2 := hdiag i' k (hget i' (by rw [he]; exact hf i'))
    exact h1.trans h2.symm
  simpa using Fintype.card_le_of_injective f hinj

end ContinuationInformation
#print axioms ContinuationInformation.invariant_profile_edge
#print axioms ContinuationInformation.irredundant_state_count

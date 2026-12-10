import StochasticReduction

namespace ContinuationInformation

noncomputable def lawDistance {n : ℕ} (p q : Fin n → ℝ) : ℝ :=
  (∑ i, |p i-q i|)/2

theorem lawDistance_nonneg {n : ℕ} (p q : Fin n → ℝ) :
    0 ≤ lawDistance p q := by
  unfold lawDistance
  exact div_nonneg (Finset.sum_nonneg (fun i _ => abs_nonneg _)) (by norm_num)

theorem lawDistance_triangle {n : ℕ} (p q r : Fin n → ℝ) :
    lawDistance p r ≤ lawDistance p q + lawDistance q r := by
  have ht : ∀ i, |p i-r i| ≤ |p i-q i|+|q i-r i| := by
    intro i
    have he : p i-r i = (p i-q i)+(q i-r i) := by ring
    rw [he]
    exact abs_add_le _ _
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun i _ => ht i)
  rw [Finset.sum_add_distrib] at hs
  unfold lawDistance
  linarith

theorem lawDistance_push {n m : ℕ} (p q : Fin n → ℝ)
    (K : Fin n → Fin m → ℝ) (hK : IsRowStochastic K) :
    lawDistance (lawPush p K) (lawPush q K) ≤ lawDistance p q := by
  have hs : ∀ j, |lawPush p K j-lawPush q K j| ≤ ∑ i, |p i-q i| * K i j := by
    intro j
    have he : lawPush p K j-lawPush q K j = ∑ i,(p i-q i)*K i j := by
      unfold lawPush
      simp only [sub_mul,Finset.sum_sub_distrib]
    rw [he]
    calc
      |∑ i,(p i-q i)*K i j| ≤ ∑ i, |(p i-q i)*K i j| :=
        Finset.abs_sum_le_sum_abs _ _
      _ = ∑ i, |p i-q i| * K i j := by
        apply Finset.sum_congr rfl
        intro i hi
        rw [abs_mul,abs_of_nonneg (hK.1 i j)]
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun j _ => hs j)
  rw [Finset.sum_comm] at hsum
  simp only [← Finset.mul_sum,hK.2,mul_one] at hsum
  unfold lawDistance
  linarith

/-- A fixed approximate reconstruction gives an induced transition
    with one-step defect no larger than the reconstruction error.
    This holds for arbitrary parameter spaces and input maps. -/
theorem approximate_stochastic_reduction {X U : Type*} {n m : ℕ}
    (p : X → Fin n → ℝ) (F : U → X → X)
    (K : U → Fin n → Fin n → ℝ)
    (S : Fin m → Fin n → ℝ) (M : Fin n → Fin m → ℝ)
    (hS : IsRowStochastic S) (hM : IsRowStochastic M)
    (hK : ∀ u, IsRowStochastic (K u))
    (hpush : ∀ x u, p (F u x) = lawPush (p x) (K u))
    (δ : ℝ) (hrec : ∀ x, lawDistance (p x) (lawPush (lawPush (p x) M) S) ≤ δ) :
    ∀ x u, IsRowStochastic (kernelCompose (kernelCompose S (K u)) M) ∧
      lawDistance (lawPush (p (F u x)) M)
        (lawPush (lawPush (p x) M) (kernelCompose (kernelCompose S (K u)) M)) ≤ δ := by
  intro x u
  constructor
  · exact stochastic_compose _ _ (stochastic_compose _ _ hS (hK u)) hM
  · have he :
        lawPush (lawPush (p x) M) (kernelCompose (kernelCompose S (K u)) M) =
        lawPush (lawPush (lawPush (lawPush (p x) M) S) (K u)) M := by
      rw [← lawPush_compose (lawPush (p x) M) (kernelCompose S (K u)) M]
      rw [← lawPush_compose (lawPush (p x) M) S (K u)]
    rw [hpush,he]
    exact le_trans (lawDistance_push _ _ M hM)
      (le_trans (lawDistance_push _ _ (K u) (hK u)) (hrec x))

/-- Uniform finite-horizon defect bound for approximate recursions with
    contractive transitions. The estimate includes initial error. -/
theorem continuation_defect_geometric (e : ℕ → ℝ) (κ δ : ℝ)
    (hκ : 0 ≤ κ) (hstep : ∀ k, e (k+1) ≤ κ*e k+δ) :
    ∀ k, e k ≤ κ^k*e 0+δ*(∑ i ∈ Finset.range k, κ^i) := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
      have h : e (k+1) ≤ κ*(κ^k*e 0+δ*(∑ i ∈ Finset.range k, κ^i))+δ := by
        have hm := mul_le_mul_of_nonneg_left ih hκ
        linarith only [hm,hstep k]
      rw [pow_succ]
      have he : (∑ i ∈ Finset.range (k+1), κ^i) =
          κ*(∑ i ∈ Finset.range k, κ^i)+1 := by
        rw [Finset.sum_range_succ']
        simp only [pow_zero,pow_succ,← Finset.sum_mul]
        ring
      rw [he]
      nlinarith only [h]

end ContinuationInformation
#print axioms ContinuationInformation.approximate_stochastic_reduction
#print axioms ContinuationInformation.continuation_defect_geometric

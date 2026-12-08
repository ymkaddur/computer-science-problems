import QuarticRiskCore

namespace ContinuationInformation

def IsRowStochastic {n m : ℕ} (K : Fin n → Fin m → ℝ) : Prop :=
  (∀ i j, 0 ≤ K i j) ∧ (∀ i, (∑ j, K i j) = 1)

def lawPush {n m : ℕ} (p : Fin n → ℝ) (K : Fin n → Fin m → ℝ) : Fin m → ℝ :=
  fun j => ∑ i, p i*K i j

def kernelCompose {n m l : ℕ} (K : Fin n → Fin m → ℝ)
    (L : Fin m → Fin l → ℝ) : Fin n → Fin l → ℝ :=
  fun i k => ∑ j, K i j*L j k

theorem lawPush_compose {n m l : ℕ} (p : Fin n → ℝ)
    (K : Fin n → Fin m → ℝ) (L : Fin m → Fin l → ℝ) :
    lawPush (lawPush p K) L = lawPush p (kernelCompose K L) := by
  funext k
  unfold lawPush kernelCompose
  simp only [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  ring

theorem stochastic_compose {n m l : ℕ} (K : Fin n → Fin m → ℝ)
    (L : Fin m → Fin l → ℝ) (hK : IsRowStochastic K) (hL : IsRowStochastic L) :
    IsRowStochastic (kernelCompose K L) := by
  constructor
  · intro i k
    unfold kernelCompose
    exact Finset.sum_nonneg (fun j _ => mul_nonneg (hK.1 i j) (hL.1 j k))
  · intro i
    unfold kernelCompose
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, hL.2, mul_one, hK.2]

/-- Every two-way stochastic reduction transports all specified continuations.
    No strong lumpability assumption or inverse on all state distributions
    is imposed. The two law identities hold on the entire parameter family. -/
theorem stochastic_reduction {X U : Type*} {n m : ℕ}
    (p : X → Fin n → ℝ) (q : X → Fin m → ℝ)
    (F : U → X → X) (K : U → Fin n → Fin n → ℝ)
    (S : Fin m → Fin n → ℝ) (M : Fin n → Fin m → ℝ)
    (hS : IsRowStochastic S) (hM : IsRowStochastic M)
    (hK : ∀ u, IsRowStochastic (K u))
    (hpush : ∀ x u, p (F u x) = lawPush (p x) (K u))
    (hs : ∀ x, p x = lawPush (q x) S)
    (hm : ∀ x, q x = lawPush (p x) M) :
    ∀ x u, IsRowStochastic (kernelCompose (kernelCompose S (K u)) M) ∧
      q (F u x) = lawPush (q x) (kernelCompose (kernelCompose S (K u)) M) := by
  intro x u
  constructor
  · exact stochastic_compose _ _ (stochastic_compose _ _ hS (hK u)) hM
  · calc
      q (F u x) = lawPush (p (F u x)) M := hm _
      _ = lawPush (lawPush (p x) (K u)) M := by rw [hpush]
      _ = lawPush (lawPush (lawPush (q x) S) (K u)) M := by rw [← hs]
      _ = lawPush (q x) (kernelCompose (kernelCompose S (K u)) M) := by
        rw [lawPush_compose (q x) S (K u), lawPush_compose]

def decodeMean {m n : ℕ} (S : Fin m → Fin n → ℝ) (h : Fin n → ℝ) : Fin m → ℝ :=
  fun j => ∑ i, S j i*h i

theorem decode_mean_bounded {m n : ℕ} (S : Fin m → Fin n → ℝ)
    (h : Fin n → ℝ) (hS : IsRowStochastic S) (hh : ∀ i, 0 ≤ h i ∧ h i ≤ 1) :
    ∀ j, 0 ≤ decodeMean S h j ∧ decodeMean S h j ≤ 1 := by
  intro j
  constructor
  · exact Finset.sum_nonneg (fun i _ => mul_nonneg (hS.1 j i) (hh i).1)
  · unfold decodeMean
    calc
      (∑ i, S j i*h i) ≤ ∑ i, S j i*1 :=
        Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hh i).2 (hS.1 j i))
      _ = 1 := by simp only [mul_one,hS.2]

theorem decode_mean_push {m n : ℕ} (q : Fin m → ℝ)
    (S : Fin m → Fin n → ℝ) (h : Fin n → ℝ) :
    (∑ j, q j*decodeMean S h j) = ∑ i, lawPush q S i*h i := by
  unfold decodeMean lawPush
  simp only [Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  ring

/-- Finite conditional-variance decomposition, with no division by
    probabilities and no positivity requirement on individual weights. -/
theorem decode_square_jensen {m n : ℕ} (S : Fin m → Fin n → ℝ)
    (h : Fin n → ℝ) (hS : IsRowStochastic S) (j : Fin m) (x : ℝ) :
    (decodeMean S h j-x)^2 ≤ ∑ i, S j i*(h i-x)^2 := by
  let a := decodeMean S h j
  have ha : (∑ i, S j i*h i)=a := rfl
  have he : (∑ i, S j i*(h i-x)^2) =
      (∑ i, S j i*(h i-a)^2)+(a-x)^2 := by
    have hex : (∑ i, S j i*(h i-x)^2) =
        (∑ i, S j i*(h i-a)^2)+
          2*(a-x)*(∑ i, S j i*h i)+(x^2-a^2)*(∑ i, S j i) := by
      simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [hex,ha,hS.2]
    ring
  have hn : 0 ≤ ∑ i, S j i*(h i-a)^2 :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (hS.1 j i) (sq_nonneg _))
  change (a-x)^2 ≤ _
  rw [he]
  linarith

/-- Statistical reductions cannot increase squared risk of the conditional
    mean decoder, simultaneously for every target value. -/
theorem reduced_squared_risk {m n : ℕ} (q : Fin m → ℝ)
    (S : Fin m → Fin n → ℝ) (h : Fin n → ℝ)
    (hq : ∀ j, 0 ≤ q j) (hS : IsRowStochastic S) (x : ℝ) :
    (∑ j, q j*(decodeMean S h j-x)^2) ≤
      ∑ i, lawPush q S i*(h i-x)^2 := by
  calc
    (∑ j, q j*(decodeMean S h j-x)^2) ≤
        ∑ j, q j*(∑ i, S j i*(h i-x)^2) :=
      Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left
        (decode_square_jensen S h hS j x) (hq j))
    _ = ∑ i, lawPush q S i*(h i-x)^2 := by
      unfold lawPush
      simp only [Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i hi
      apply Finset.sum_congr rfl
      intro j hj
      ring

end ContinuationInformation

#print axioms ContinuationInformation.stochastic_reduction
#print axioms ContinuationInformation.decode_mean_bounded
#print axioms ContinuationInformation.decode_mean_push
#print axioms ContinuationInformation.reduced_squared_risk

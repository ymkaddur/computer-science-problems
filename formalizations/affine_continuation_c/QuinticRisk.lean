import QuarticRiskCore

namespace ContinuationInformation

noncomputable def qa5 (h : ℝ) : ℝ :=
  61600500000*h^2-52510024002*h+11498665821
noncomputable def qb5 (h : ℝ) : ℝ :=
  61600500000*h^2-70690975998*h+20589141819
noncomputable def qc5 (h : ℝ) : ℝ :=
  95998500000*h^2-146590267202*h+57512300141

/-- Exact positivity of the rational dual matrix, for every real h. -/
theorem quintic_matrix_positive (h u v : ℝ) :
    0 ≤ qa5 h*u^2+2*qb5 h*u*v+qc5 h*v^2 := by
  have ha : 0 < qa5 h := by
    have he : 246402000000*qa5 h =
        (123201000000*h-52510024002)^2+75991634935425903996 := by
      unfold qa5
      ring
    nlinarith only [he,sq_nonneg (123201000000*h-52510024002)]
  let A : ℝ := 68579679671264470400/1911
  let B : ℝ := -27028566747504000
  let C : ℝ := 20377062719361849
  have hA : 0 < A := by norm_num [A]
  have hD : 0 ≤ 4*A*C-B^2 := by norm_num [A,B,C]
  have hr : 0 ≤ A*h^2+B*h+C := by
    have he : (2*A*h+B)^2+(4*A*C-B^2) = 4*A*(A*h^2+B*h+C) := by ring
    have hs := add_nonneg (sq_nonneg (2*A*h+B)) hD
    rw [he] at hs
    exact nonneg_of_mul_nonneg_right hs (by linarith : 0 < 4*A)
  have he : qa5 h*qc5 h-(qb5 h)^2 =
      2118933999000000000000*(h^2-(1591203217/1257676875)*h+
        334707/1000000)^2+(A*h^2+B*h+C) := by
    dsimp [qa5,qb5,qc5,A,B,C]
    ring
  have hd : 0 ≤ qa5 h*qc5 h-(qb5 h)^2 := by
    rw [he]
    exact add_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) hr
  have hs := add_nonneg (sq_nonneg (qa5 h*u+qb5 h*v))
    (mul_nonneg hd (sq_nonneg v))
  have hmul : (qa5 h*u+qb5 h*v)^2+(qa5 h*qc5 h-(qb5 h)^2)*v^2 =
      qa5 h*(qa5 h*u^2+2*qb5 h*u*v+qc5 h*v^2) := by ring
  rw [hmul] at hs
  exact nonneg_of_mul_nonneg_right hs ha

def qray5 (u v x : ℝ) : ℝ := x*((1-x)*u+x*v)^2

def qshape5 (u v w z x : ℝ) : ℝ :=
  qray5 u v x+(1-x)*((1-x)*w+x*z)^2

def pair5 (h : ℝ) (q : ℝ → ℝ) (x : ℝ) : ℝ :=
  (1-x)*(h*q x+(1-h)*q (1-x))

noncomputable def lhs5 (h : ℝ) (q : ℝ → ℝ) : ℝ :=
  (351/1600)*h*(1-h)*(q (13/40)+q (27/40))/2

noncomputable def rhs5 (h : ℝ) (q : ℝ → ℝ) : ℝ :=
  (4605/1000000)*pair5 h q (1/20)+
  (9125/1000000)*pair5 h q (3/40)+
  (70728/1000000)*pair5 h q (3/8)+
  (9586/1000000)*pair5 h q (2/5)

theorem quintic_ray_dual (h u v : ℝ) :
    lhs5 h (qray5 u v) ≤ rhs5 h (qray5 u v) := by
  have he : 2560000000000*(rhs5 h (qray5 u v)-lhs5 h (qray5 u v)) =
      qa5 h*u^2+2*qb5 h*u*v+qc5 h*v^2 := by
    unfold rhs5 lhs5 pair5 qray5 qa5 qb5 qc5
    ring
  have hs := quintic_matrix_positive h u v
  rw [← he] at hs
  have hd : 0 ≤ rhs5 h (qray5 u v)-lhs5 h (qray5 u v) :=
    nonneg_of_mul_nonneg_right hs (by norm_num)
  linarith

theorem quintic_shape_dual (h u v w z : ℝ) :
    lhs5 h (qshape5 u v w z) ≤ rhs5 h (qshape5 u v w z) := by
  have h1 := quintic_ray_dual h u v
  have h2 := quintic_ray_dual (1-h) z w
  have he : rhs5 h (qshape5 u v w z)-lhs5 h (qshape5 u v w z) =
      (rhs5 h (qray5 u v)-lhs5 h (qray5 u v))+
      (rhs5 (1-h) (qray5 z w)-lhs5 (1-h) (qray5 z w)) := by
    unfold rhs5 lhs5 pair5 qshape5 qray5
    ring
  linarith only [h1,h2,he]

/-- Probability-level risk theorem for every intermediate-coordinate
    Markov--Lukacs factorization of degree at most five. Normalization
    and unbiasedness imply the mass constraints, rather than assuming them.
    Existence of this factorization for general nonnegative cubics is
    established in the accompanying paper, not in this Lean file. -/
theorem quintic_factored_probability_bound {n : ℕ}
    (p : Fin n → ℝ → ℝ) (h u v w z : Fin n → ℝ)
    (hh : ∀ i, 0 ≤ h i ∧ h i ≤ 1)
    (hp : ∀ i x, 0 ≤ x → x ≤ 1 → 0 ≤ p i x)
    (hnorm : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, p i x)=1)
    (hmean : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, h i*p i x)=x)
    (hfac : ∀ i, (0 < h i ∧ h i < 1 →
       ∀ x : ℝ, p i x=x*(1-x)*qshape5 (u i) (v i) (w i) (z i) x) ∧
       (¬ (0 < h i ∧ h i < 1) → ∀ x : ℝ, qshape5 (u i) (v i) (w i) (z i) x=0)) :
    31287/1000000 ≤ ((∑ i, p i (13/40)*(h i-13/40)^2)+
      (∑ i, p i (27/40)*(h i-27/40)^2))/2 := by
  let q := fun i x => qshape5 (u i) (v i) (w i) (z i) x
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
  have hpair : ∀ x : ℝ, 0<x → x<1 → (∑ i, pair5 (h i) (q i) x) ≤ 2 := by
    intro x hx hx1
    have h0 := hm0 x hx hx1
    have h1 := hm1 (1-x) (by linarith) (by linarith)
    have he : (∑ i, pair5 (h i) (q i) x) =
        (1-x)*(∑ i,h i*q i x)+(1-x)*(∑ i,(1-h i)*q i (1-x)) := by
      simp only [pair5, mul_add, Finset.sum_add_distrib, ← Finset.mul_sum]
    rw [he]
    linarith
  have hsum : (∑ i, lhs5 (h i) (q i)) ≤ ∑ i, rhs5 (h i) (q i) :=
    Finset.sum_le_sum (fun i _ => quintic_shape_dual (h i) (u i) (v i) (w i) (z i))
  have htotal : (∑ i, rhs5 (h i) (q i)) ≤ (188088/1000000 : ℝ) := by
    simp only [rhs5, Finset.sum_add_distrib, ← Finset.mul_sum]
    linarith only [hpair (1/20) (by norm_num) (by norm_num),
      hpair (3/40) (by norm_num) (by norm_num),
      hpair (3/8) (by norm_num) (by norm_num),
      hpair (2/5) (by norm_num) (by norm_num)]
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
    have hsum' : (∑ i, h i*(1-h i)*p i x) =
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
    rw [he,hsum',hmean x hx hx1,hnorm x hx hx1]
    ring
  have hleft : (∑ i, lhs5 (h i) (q i)) =
      (351/1600:ℝ)*((∑ i,h i*(1-h i)*q i (13/40))+
      (∑ i,h i*(1-h i)*q i (27/40)))/2 := by
    simp only [lhs5, div_eq_mul_inv, ← Finset.sum_mul, Finset.mul_sum,
      mul_add, Finset.sum_add_distrib]
    simp only [mul_assoc]
  have hc := le_trans hsum htotal
  rw [hleft] at hc
  rw [hrisk (13/40) (by norm_num) (by norm_num),
      hrisk (27/40) (by norm_num) (by norm_num)]
  linarith only [hc]

end ContinuationInformation
#print axioms ContinuationInformation.quintic_matrix_positive
#print axioms ContinuationInformation.quintic_ray_dual
#print axioms ContinuationInformation.quintic_shape_dual
#print axioms ContinuationInformation.quintic_factored_probability_bound

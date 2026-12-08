import QuarticProbabilityAlgebraic
namespace ContinuationInformation

/-- A quadratic nonnegative in the open unit interval has nonnegative
    constant coefficient. This proof uses only a rational choice of test point. -/
theorem quadratic_endpoint (A B C : ℝ)
    (h : ∀ x : ℝ, 0 < x → x < 1 → 0 ≤ A+B*x+C*x^2) : 0 ≤ A := by
  by_contra hn
  have ha : A < 0 := lt_of_not_ge hn
  let D := |B|+|C|
  have hd : 0 ≤ D := add_nonneg (abs_nonneg _) (abs_nonneg _)
  have he : 0 < 2*(D-A) := by linarith
  let x := -A/(2*(D-A))
  have hx : 0 < x := div_pos (by linarith) he
  have hx1 : x < 1 := (div_lt_iff₀ he).mpr (by linarith)
  have hx2 : x^2 ≤ x := by nlinarith [mul_nonneg hx.le (sub_nonneg.mpr hx1.le)]
  have hid : x*(2*(D-A)) = -A := by
    dsimp [x]
    exact div_mul_cancel₀ _ (ne_of_gt he)
  have hb : B*x ≤ |B| * x := mul_le_mul_of_nonneg_right (le_abs_self _) hx.le
  have hc : C*x^2 ≤ |C| * x :=
    le_trans (mul_le_mul_of_nonneg_right (le_abs_self _) (sq_nonneg _))
      (mul_le_mul_of_nonneg_left hx2 (abs_nonneg _))
  have hax : A*x ≤ 0 := mul_nonpos_of_nonpos_of_nonneg ha.le hx.le
  have h0 := h x hx hx1
  dsimp [D] at hid
  nlinarith only [ha,hid,hb,hc,hax,h0]


def bquad (a b c x : ℝ) : ℝ := a*(1-x)^2+b*x^2+c*x*(1-x)

/-- The dual quartic functional is a positive two-node quadrature. -/
theorem quartic_quadrature (h a b c : ℝ)
    (hq : ∀ x : ℝ, 0 < x → x < 1 → 0 ≤ bquad a b c x) :
    h*(1-h)*(bquad a b c (1/3)+bquad a b c (2/3))/2 ≤
      (3/125)*(h*bquad a b c 0+(1-h)*bquad a b c 1)+
      (53/200)*(h*bquad a b c (3/10)+(1-h)*bquad a b c (7/10)) := by
  let A := 50000*h^2-26600*h+4293
  let B := 40000*h^2-40000*h+10017
  let C := 50000*h^2-73400*h+27693
  have hc : 0 < C := by dsimp [C]; nlinarith [sq_nonneg (h-367/500)]
  have hb : 0 < B := by dsimp [B]; nlinarith [sq_nonneg (h-1/2)]
  have hdet : 0 ≤ A*C-B^2 := by
    have he : A*C-B^2 =
        900000000*(h*(1-h)-1391/10000)^2+1131831 := by
      dsimp [A,B,C]
      ring
    rw [he]
    nlinarith only [sq_nonneg (h*(1-h)-1391/10000)]
  have ha0 : 0 ≤ a := by
    apply quadratic_endpoint a (c-2*a) (a+b-c)
    intro x hx hx1
    have hh := hq x hx hx1
    unfold bquad at hh
    nlinarith only [hh]
  have hs : 0 < B+C := add_pos hb hc
  let t := C/(B+C)
  have ht : 0 < t := div_pos hc hs
  have ht1 : t < 1 := (div_lt_iff₀ hs).mpr (by linarith)
  have hval := hq t ht ht1
  have hid : C*(A*a+C*b+B*c) =
      (A*C-B^2)*a+(B+C)^2*bquad a b c t := by
    dsimp [t,bquad]
    field_simp [ne_of_gt hs]
    ring
  have hnon : 0 ≤ C*(A*a+C*b+B*c) := by
    rw [hid]
    exact add_nonneg (mul_nonneg hdet ha0) (mul_nonneg (sq_nonneg _) hval)
  have hsum : 0 ≤ A*a+C*b+B*c := nonneg_of_mul_nonneg_right hnon hc
  have he : (3/125)*(h*bquad a b c 0+(1-h)*bquad a b c 1)+
      (53/200)*(h*bquad a b c (3/10)+(1-h)*bquad a b c (7/10)) -
      h*(1-h)*(bquad a b c (1/3)+bquad a b c (2/3))/2 =
      (A*a+C*b+B*c)/180000 := by
    dsimp [A,B,C,bquad]
    ring
  have hh := div_nonneg hsum (by norm_num : (0 : ℝ) ≤ 180000)
  rw [← he] at hh
  linarith

/-- Linear lower bound at zero; no square-root factorization is required. -/
theorem bquad_lower (a b c x : ℝ) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    a - (|c-2*a|+|a+b-c|)*x ≤ bquad a b c x := by
  have hx2 : x^2 ≤ x := by nlinarith [mul_nonneg hx (sub_nonneg.mpr hx1)]
  have h₁ : -|c-2*a| * x ≤ (c-2*a)*x :=
    mul_le_mul_of_nonneg_right (neg_abs_le _) hx
  have h₂ : -|a+b-c| * x ≤ (a+b-c)*x^2 :=
    le_trans (mul_le_mul_of_nonpos_left hx2 (neg_nonpos.mpr (abs_nonneg _)))
      (mul_le_mul_of_nonneg_right (neg_abs_le _) (sq_nonneg _))
  unfold bquad
  nlinarith only [h₁,h₂]

theorem bquad_sum_endpoint {n : ℕ} (w a b c : Fin n → ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (h : ∀ x : ℝ, 0 < x → x < 1 →
      (1-x)*(∑ i, w i*bquad (a i) (b i) (c i) x) ≤ 1) :
    (∑ i, w i*bquad (a i) (b i) (c i) 0) ≤ 1 := by
  let A := ∑ i, w i*a i
  let B := ∑ i, w i*(|c i-2*a i|+|a i+b i-c i|)
  have hB : 0 ≤ B := by
    apply Finset.sum_nonneg
    intro i hi
    exact mul_nonneg (hw i) (add_nonneg (abs_nonneg _) (abs_nonneg _))
  have hh : ∀ x : ℝ, 0 < x → x < 1 → (1-x)*(A-B*x) ≤ 1 := by
    intro x hx hx1
    have hs : (∑ i, w i*(a i-(|c i-2*a i|+|a i+b i-c i|)*x)) ≤
        ∑ i, w i*bquad (a i) (b i) (c i) x :=
      Finset.sum_le_sum (fun i _ =>
        mul_le_mul_of_nonneg_left (bquad_lower (a i) (b i) (c i) x hx.le hx1.le) (hw i))
    have he : (∑ i, w i*(a i-(|c i-2*a i|+|a i+b i-c i|)*x))=A-B*x := by
      dsimp [A,B]
      simp only [Finset.sum_mul, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he] at hs
    exact le_trans (mul_le_mul_of_nonneg_left hs (sub_nonneg.mpr hx1.le)) (h x hx hx1)
  have hA := affine_lower_endpoint A B hB hh
  have he : (∑ i, w i*bquad (a i) (b i) (c i) 0)=A := by
    dsimp [A]
    apply Finset.sum_congr rfl
    intro i hi
    simp [bquad]
  rwa [he]

theorem quartic_quadrature_certificate {n : ℕ} (h a b c : Fin n → ℝ)
    (hq : ∀ i x, 0 < x → x < 1 → 0 ≤ bquad (a i) (b i) (c i) x)
    (h0 : (∑ i, h i*bquad (a i) (b i) (c i) 0) ≤ 1)
    (h1 : (∑ i, (1-h i)*bquad (a i) (b i) (c i) 1) ≤ 1)
    (h3 : (∑ i, h i*bquad (a i) (b i) (c i) (3/10)) ≤ 10/7)
    (h7 : (∑ i, (1-h i)*bquad (a i) (b i) (c i) (7/10)) ≤ 10/7) :
    341/7875 ≤ (2/9 : ℝ)*(1-∑ i, h i*(1-h i)*
      (bquad (a i) (b i) (c i) (1/3)+bquad (a i) (b i) (c i) (2/3))/2) := by
  have hsum := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => quartic_quadrature (h i) (a i) (b i) (c i) (hq i))
  have he :
      (∑ i, ((3/125 : ℝ)*(h i*bquad (a i) (b i) (c i) 0+
        (1-h i)*bquad (a i) (b i) (c i) 1)+
        (53/200)*(h i*bquad (a i) (b i) (c i) (3/10)+
        (1-h i)*bquad (a i) (b i) (c i) (7/10)))) =
      (3/125)*((∑ i, h i*bquad (a i) (b i) (c i) 0)+
        (∑ i, (1-h i)*bquad (a i) (b i) (c i) 1))+
      (53/200)*((∑ i, h i*bquad (a i) (b i) (c i) (3/10))+
        (∑ i, (1-h i)*bquad (a i) (b i) (c i) (7/10))) := by
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [he] at hsum
  have hl : (∑ i, h i*(1-h i)*
      (bquad (a i) (b i) (c i) (1/3)+bquad (a i) (b i) (c i) (2/3))/2) =
      (∑ i, h i*(1-h i)*
      (bquad (a i) (b i) (c i) (1/3)+bquad (a i) (b i) (c i) (2/3)))/2 := by
    simp only [div_eq_mul_inv, Finset.sum_mul]
  rw [hl] at hsum
  rw [hl]
  linarith

theorem quadratic_factored_probability_bound {n : ℕ}
    (p : Fin n → ℝ → ℝ) (h a b c : Fin n → ℝ)
    (hh : ∀ i, 0 ≤ h i ∧ h i ≤ 1)
    (hq : ∀ i x, 0 < x → x < 1 → 0 ≤ bquad (a i) (b i) (c i) x)
    (hp : ∀ i x, 0 ≤ x → x ≤ 1 → 0 ≤ p i x)
    (hnorm : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, p i x)=1)
    (hmean : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, h i*p i x)=x)
    (hfac : ∀ i, (0 < h i ∧ h i < 1 →
       ∀ x : ℝ, p i x=x*(1-x)*bquad (a i) (b i) (c i) x) ∧
       (¬ (0 < h i ∧ h i < 1) → ∀ x : ℝ, bquad (a i) (b i) (c i) x=0)) :
    341/7875 ≤ ((∑ i, p i (1/3)*(h i-1/3)^2)+
      (∑ i, p i (2/3)*(h i-2/3)^2))/2 := by
  let q := fun i x => bquad (a i) (b i) (c i) x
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
    apply bquad_sum_endpoint h a b c (fun i => (hh i).1) hm0
  have hreflect (i : Fin n) (x : ℝ) :
      bquad (b i) (a i) (c i) x = q i (1-x) := by
    dsimp [q,bquad]
    ring
  have hrev : ∀ x : ℝ, 0 < x → x < 1 →
      (1-x)*(∑ i,(1-h i)*bquad (b i) (a i) (c i) x) ≤ 1 := by
    intro x hx hx1
    simp only [hreflect]
    exact hm1 (1-x) (by linarith) (by linarith)
  have h1 : (∑ i, (1-h i)*q i 1) ≤ 1 := by
    have hr := bquad_sum_endpoint (fun i => 1-h i) b a c
      (fun i => sub_nonneg.mpr (hh i).2) hrev
    simpa only [hreflect,sub_zero] using hr
  have h3 := hm0 (3/10) (by norm_num) (by norm_num)
  have h7 := hm1 (7/10) (by norm_num) (by norm_num)
  have h3' : (∑ i, h i*q i (3/10)) ≤ 10/7 := by linarith
  have h7' : (∑ i, (1-h i)*q i (7/10)) ≤ 10/7 := by linarith
  have cert := quartic_quadrature_certificate h a b c hq h0 h1 h3' h7'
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



/-- Static quartic minimax certificate for arbitrary normalized,
    nonnegative polynomial probability curves with bounded unbiased
    decoders. All degree-four coefficients are explicit. -/
theorem quartic_polynomial_probability_bound {n : ℕ}
    (p : Fin n → ℝ → ℝ) (h d0 d1 d2 d3 d4 : Fin n → ℝ)
    (hh : ∀ i, 0 ≤ h i ∧ h i ≤ 1)
    (hp : ∀ i x, 0 ≤ x → x ≤ 1 → 0 ≤ p i x)
    (hnorm : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, p i x)=1)
    (hmean : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, h i*p i x)=x)
    (hpoly : ∀ i x, p i x = d0 i+d1 i*x+d2 i*x^2+d3 i*x^3+d4 i*x^4) :
    341/7875 ≤ ((∑ i, p i (1/3)*(h i-1/3)^2)+
      (∑ i, p i (2/3)*(h i-2/3)^2))/2 := by
  classical
  let a := fun i => if 0 < h i ∧ h i < 1 then d1 i else 0
  let b := fun i => if 0 < h i ∧ h i < 1 then 3*d1 i+2*d2 i+d3 i else 0
  let c := fun i => if 0 < h i ∧ h i < 1 then 3*d1 i+d2 i else 0
  have hf : ∀ i, (0 < h i ∧ h i < 1 →
      ∀ x, p i x=x*(1-x)*bquad (a i) (b i) (c i) x) ∧
      (¬ (0 < h i ∧ h i < 1) → ∀ x, bquad (a i) (b i) (c i) x=0) := by
    intro i
    constructor
    · intro hi x
      have hp0 : h i*p i 0 ≤ ∑ j,h j*p j 0 :=
        Finset.single_le_sum (fun j _ => mul_nonneg (hh j).1 (hp j 0 (by norm_num) (by norm_num))) (Finset.mem_univ i)
      rw [hmean 0 (by norm_num) (by norm_num)] at hp0
      have hz0 : p i 0 = 0 := by
        by_contra hn
        exact (not_lt_of_ge hp0) (mul_pos hi.1 (lt_of_le_of_ne (hp i 0 (by norm_num) (by norm_num)) (Ne.symm hn)))
      have hp1 : (1-h i)*p i 1 ≤ ∑ j,(1-h j)*p j 1 :=
        Finset.single_le_sum (fun j _ => mul_nonneg (sub_nonneg.mpr (hh j).2) (hp j 1 (by norm_num) (by norm_num))) (Finset.mem_univ i)
      have hs : (∑ j,(1-h j)*p j 1)=0 := by
        simp only [sub_mul,one_mul,Finset.sum_sub_distrib,hnorm 1 (by norm_num) (by norm_num),hmean 1 (by norm_num) (by norm_num),sub_self]
      rw [hs] at hp1
      have hz1 : p i 1 = 0 := by
        by_contra hn
        exact (not_lt_of_ge hp1) (mul_pos (sub_pos.mpr hi.2) (lt_of_le_of_ne (hp i 1 (by norm_num) (by norm_num)) (Ne.symm hn)))
      rw [hpoly] at hz0 hz1
      norm_num at hz0 hz1
      rw [hpoly]
      dsimp [a,b,c,bquad]
      rw [if_pos hi,if_pos hi,if_pos hi]
      have hd : d0 i=0 := by linarith only [hz0]
      rw [hd] at hz1 ⊢
      have he : d4 i = -(d1 i+d2 i+d3 i) := by linarith only [hz1]
      rw [he]
      ring
    · intro hi x
      simp [a,b,c,bquad,hi]
  have hq : ∀ i x, 0 < x → x < 1 → 0 ≤ bquad (a i) (b i) (c i) x := by
    intro i x hx hx1
    by_cases hi : 0 < h i ∧ h i < 1
    · have hpos := hp i x hx.le hx1.le
      rw [(hf i).1 hi x] at hpos
      exact nonneg_of_mul_nonneg_right hpos (mul_pos hx (sub_pos.mpr hx1))
    · rw [(hf i).2 hi x]
  exact quadratic_factored_probability_bound p h a b c hh hq hp hnorm hmean hf

end ContinuationInformation
#print axioms ContinuationInformation.quartic_quadrature
#print axioms ContinuationInformation.quartic_polynomial_probability_bound

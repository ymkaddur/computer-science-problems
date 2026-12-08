import TreeExponentRisk
import QuarticPolynomialBound

namespace ContinuationInformation

noncomputable def treeSevenTest (k : Fin 7) : ℝ := (k.val:ℝ)/6-1/2

noncomputable def treeSevenA (a b : ℝ) (k : Fin 7) : ℝ :=
  if k.val = 0 then 0 else if k.val = 1 then a-b/2
  else if k.val = 2 then 5*a-3*b/2 else if k.val = 3 then 10*a-b
  else if k.val = 4 then 10*a+b else if k.val = 5 then 5*a+3*b/2
  else a+b/2

noncomputable def treeSevenT (a b : ℝ) (k : Fin 7) : ℝ :=
  treeSevenA a b k +
    (if k.val = 0 then a-b/2 else if k.val = 1 then 5*a-3*b/2
    else if k.val = 2 then 10*a-b else if k.val = 3 then 10*a+b
    else if k.val = 4 then 5*a+3*b/2 else if k.val = 5 then a+b/2
    else 0)

theorem seven_tree_dual_identity (a b : ℝ) :
    (∑ k : Fin 7,
      (2*treeSevenTest k*(treeSevenA a b k-(1/2)*treeSevenT a b k)-
      ((treeSevenTest k)^2+1/24)*treeSevenT a b k)) = 0 := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]
  norm_num [treeSevenTest, treeSevenA, treeSevenT]
  ring

/-- Finite tree-coefficient branch of the seven-state risk bound.
    The input coefficients correspond to Q(x)=a+b(x-1/2). -/
theorem seven_tree_probability_lower {m : ℕ}
    (mass : Fin m → Fin 7 → ℝ) (h : Fin m → ℝ) (a b : ℝ)
    (hn : ∀ i k, 0 ≤ mass i k)
    (ht : ∀ k, (∑ i, mass i k) = treeSevenT a b k)
    (hm : ∀ k, (∑ i, h i*mass i k) = treeSevenA a b k) :
    (1/24:ℝ)*(∑ k : Fin 7, (∑ i, mass i k)) ≤
      ∑ k : Fin 7, (∑ i, mass i k*(h i-1/2)^2) := by
  have hs : ∀ k : Fin 7,
      2*treeSevenTest k*(treeSevenA a b k-(1/2)*treeSevenT a b k)-
        ((treeSevenTest k)^2+1/24)*treeSevenT a b k ≤
      (∑ i, mass i k*(h i-1/2)^2) - (1/24)*(∑ i, mass i k) := by
    intro k
    have hh : (∑ i, mass i k*(2*treeSevenTest k*(h i-1/2)-
        (treeSevenTest k)^2-1/24)) ≤
        ∑ i, mass i k*((h i-1/2)^2-1/24) := by
      apply Finset.sum_le_sum
      intro i hi
      apply mul_le_mul_of_nonneg_left _ (hn i k)
      nlinarith only [sq_nonneg (h i-1/2-treeSevenTest k)]
    have hl : (∑ i, mass i k*(2*treeSevenTest k*(h i-1/2)-
        (treeSevenTest k)^2-1/24)) =
        2*treeSevenTest k*((∑ i, h i*mass i k)-(1/2)*(∑ i, mass i k))-
        ((treeSevenTest k)^2+1/24)*(∑ i, mass i k) := by
      simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    have hr : (∑ i, mass i k*((h i-1/2)^2-1/24)) =
        (∑ i, mass i k*(h i-1/2)^2)-(1/24)*(∑ i, mass i k) := by
      simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [hl,hr,ht k,hm k] at hh
    simpa only [ht k] using hh
  have hh := Finset.sum_le_sum (s := Finset.univ) (fun k _ => hs k)
  rw [seven_tree_dual_identity] at hh
  simp only [Finset.sum_sub_distrib, ← Finset.mul_sum] at hh
  linarith

/-- Assemble the two finite-algebraic branches of the seven-state
    lower bound. The disjunction must still be derived from dynamical
    polynomial rigidity, generator existence and the tree theorem.
    This explicitly does not claim that analytic bridge is formalized. -/
theorem seven_state_algebraic_lower (p : Fin 7 → ℝ → ℝ)
    (h : Fin 7 → ℝ)
    (hh : ∀ i, 0 ≤ h i ∧ h i ≤ 1)
    (hp : ∀ i x, 0 ≤ x → x ≤ 1 → 0 ≤ p i x)
    (hnorm : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, p i x)=1)
    (hmean : ∀ x, 0 ≤ x → x ≤ 1 → (∑ i, h i*p i x)=x)
    (branches :
      (∃ d0 d1 d2 d3 d4 : Fin 7 → ℝ,
        ∀ i x, p i x=d0 i+d1 i*x+d2 i*x^2+d3 i*x^3+d4 i*x^4) ∨
      (∃ (mass : Fin 7 → Fin 7 → ℝ) (a b Z : ℝ),
        0 < Z ∧ (∀ i k, 0 ≤ mass i k) ∧
        (∀ k, (∑ i, mass i k)=treeSevenT a b k) ∧
        (∀ k, (∑ i, h i*mass i k)=treeSevenA a b k) ∧
        (∑ k : Fin 7, ∑ i, mass i k)=Z ∧
        (∑ k : Fin 7, ∑ i, mass i k*(h i-1/2)^2)=
          Z*(∑ i, p i (1/2)*(h i-1/2)^2))) :
    ∃ x : ℝ, 0 ≤ x ∧ x ≤ 1 ∧
      1/24 ≤ ∑ i, p i x*(h i-x)^2 := by
  rcases branches with hlow | htree
  · rcases hlow with ⟨d0,d1,d2,d3,d4,hpoly⟩
    have hq := quartic_polynomial_probability_bound p h d0 d1 d2 d3 d4
      hh hp hnorm hmean hpoly
    by_cases hthird : (1/24:ℝ) ≤ ∑ i, p i (1/3)*(h i-1/3)^2
    · exact ⟨1/3, by norm_num, by norm_num, hthird⟩
    · refine ⟨2/3, by norm_num, by norm_num, ?_⟩
      have ht := lt_of_not_ge hthird
      linarith only [hq, ht, quartic_seven_strict]
  · rcases htree with ⟨mass,a,b,Z,hZ,hn,ht,hm,hz,hr⟩
    have hbound := seven_tree_probability_lower mass h a b hn ht hm
    rw [hz,hr] at hbound
    refine ⟨1/2, by norm_num, by norm_num, ?_⟩
    exact (mul_le_mul_iff_right₀ hZ).mp (by simpa only [mul_comm] using hbound)

end ContinuationInformation
#print axioms ContinuationInformation.seven_tree_dual_identity
#print axioms ContinuationInformation.seven_tree_probability_lower
#print axioms ContinuationInformation.seven_state_algebraic_lower

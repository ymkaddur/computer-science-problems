import QuarticRiskCore

namespace ContinuationInformation

/-- A conditional variance decomposition without division by any
    row mass. The supplied conditional means need only satisfy
    the exact moment identities. -/
theorem conditional_score_decomposition {r s : ℕ}
    (a : Fin r → ℝ) (w : Fin r → Fin s → ℝ)
    (u : Fin s → ℝ) (v : Fin r → ℝ)
    (hmass : ∀ i, (∑ k, w i k) = a i)
    (hmean : ∀ i, (∑ k, w i k*u k) = a i*v i) :
    (∑ i, ∑ k, w i k*(u k)^2) =
      (∑ i, ∑ k, w i k*(u k-v i)^2)+(∑ i, a i*(v i)^2) := by
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have he : (∑ k, w i k*(u k-v i)^2) =
      (∑ k, w i k*(u k)^2)-
        2*v i*(∑ k,w i k*u k)+(v i)^2*(∑ k,w i k) := by
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro k hk
    ring
  rw [he,hmass i,hmean i]
  ring

theorem conditional_score_covariance {r s : ℕ}
    (a : Fin r → ℝ) (w : Fin r → Fin s → ℝ)
    (u : Fin s → ℝ) (v e : Fin r → ℝ)
    (hmean : ∀ i, (∑ k, w i k*u k) = a i*v i) :
    (∑ i, ∑ k, w i k*e i*u k) = ∑ i,a i*e i*v i := by
  apply Finset.sum_congr rfl
  intro i hi
  have he : (∑ k,w i k*e i*u k) = e i*(∑ k,w i k*u k) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k hk
    ring
  rw [he,hmean i]
  ring

/-- The strict midpoint risk implication using one completed square.
    B is the tree degree; e is the decoder minus its mean and v the
    conditional exponent mean minus its unconditional mean. -/
theorem midpoint_score_risk_strict {r : ℕ}
    (a e v : Fin r → ℝ) (B : ℝ) (hB : 0 < B)
    (ha : ∀ i, 0 ≤ a i)
    (hc : (∑ i,a i*e i*v i) = 1/4)
    (hv : (∑ i,a i*(v i)^2) < B/4) :
    1/(4*B) < ∑ i,a i*(e i)^2 := by
  have hn : 0 ≤ ∑ i, a i*(B*e i-v i)^2 :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (ha i) (sq_nonneg _))
  have he : (∑ i,a i*(B*e i-v i)^2) =
      B^2*(∑ i,a i*(e i)^2)-2*B*(∑ i,a i*e i*v i)+
        (∑ i,a i*(v i)^2) := by
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [he,hc] at hn
  have hprod : B*(1/4) < B*(B*(∑ i,a i*(e i)^2)) := by
    nlinarith only [hn,hv]
  have hmid := (mul_lt_mul_iff_right₀ hB).mp hprod
  apply (div_lt_iff₀ (by linarith : 0 < 4*B)).2
  nlinarith only [hmid]

/-- Complete finite joint-moment bridge: a strict bound on the
    conditional variance loss subtracts the excess total exponent
    variance and proves a strict binomial midpoint lower bound.
    The analytic tree representation and exact interval certificate
    furnishing the hypotheses are separate from this kernel theorem. -/
theorem conditional_tree_midpoint_risk {r s : ℕ}
    (a e v : Fin r → ℝ) (w : Fin r → Fin s → ℝ)
    (u : Fin s → ℝ) (B c : ℝ) (hB : 0 < B)
    (ha : ∀ i, 0 ≤ a i)
    (hmass : ∀ i, (∑ k,w i k)=a i)
    (hmean : ∀ i, (∑ k,w i k*u k)=a i*v i)
    (hc : (∑ i, ∑ k,w i k*e i*u k)=1/4)
    (htotal : (∑ i, ∑ k,w i k*(u k)^2) ≤ B/4+c)
    (hloss : c < ∑ i, ∑ k,w i k*(u k-v i)^2) :
    1/(4*B) < ∑ i,a i*(e i)^2 := by
  have hd := conditional_score_decomposition a w u v hmass hmean
  have hs := conditional_score_covariance a w u v e hmean
  have hcov : (∑ i,a i*e i*v i)=1/4 := by rw [← hs,hc]
  apply midpoint_score_risk_strict a e v B hB ha hcov
  linarith only [hd,htotal,hloss]

end ContinuationInformation

#print axioms ContinuationInformation.conditional_score_decomposition
#print axioms ContinuationInformation.conditional_tree_midpoint_risk

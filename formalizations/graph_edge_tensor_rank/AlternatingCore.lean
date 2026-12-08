import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace AlternatingContraction

variable {K V I : Type*} [Field K] [AddCommGroup V] [Module K V]
  [Fintype I] [DecidableEq I]

/-- A diagonal bilinear form with all weights nonzero is nondegenerate. -/
theorem weighted_nondegenerate (c u : I → K) (hc : ∀ i, c i ≠ 0)
    (h : ∀ v : I → K, ∑ i, c i * u i * v i = 0) : u = 0 := by
  ext i
  have hh : c i * u i = 0 := by
    simpa [Pi.single_apply, mul_ite, Finset.sum_ite_eq'] using h (Pi.single i (1 : K))
  exact (mul_eq_zero.mp hh).resolve_left (hc i)

/-- The rank obstruction: a surjective evaluation family cannot have the same
    nondegenerate weighted pairing as a family with a nontrivial relation
    using all the same nonzero weights. -/
theorem weighted_pairing_obstruction [Nonempty I]
    (a b : V →ₗ[K] (I → K)) (c : I → K)
    (hc : ∀ i, c i ≠ 0) (hb : Function.Surjective b)
    (hrel : ∀ x : V, ∑ i, c i * a x i = 0)
    (hform : ∀ x y : V,
      ∑ i, c i * a x i * a y i = ∑ i, c i * b x i * b y i) : False := by
  obtain ⟨s, hs⟩ := b.exists_rightInverse_of_surjective (LinearMap.range_eq_top.2 hb)
  have hbs : ∀ z : I → K, b (s z) = z := LinearMap.ext_iff.1 hs
  have hinj : Function.Injective (a.comp s) := by
    intro u v huv
    have hau : a (s u) = a (s v) := huv
    have hzero : ∀ z : I → K, ∑ i, c i * (u - v) i * z i = 0 := by
      intro z
      have h₁ := hform (s u) (s z)
      have h₂ := hform (s v) (s z)
      rw [hbs, hbs] at h₁
      rw [hbs, hbs] at h₂
      rw [hau] at h₁
      have heq : ∑ i, c i * u i * z i = ∑ i, c i * v i * z i := h₁.symm.trans h₂
      calc
        (∑ i, c i * (u - v) i * z i) =
            (∑ i, c i * u i * z i) - (∑ i, c i * v i * z i) := by
              rw [← Finset.sum_sub_distrib]
              apply Finset.sum_congr rfl
              intro i hi
              simp only [Pi.sub_apply]
              ring
        _ = 0 := sub_eq_zero.mpr heq
    exact sub_eq_zero.mp (weighted_nondegenerate c (u-v) hc hzero)
  have hsurj := LinearMap.surjective_of_injective hinj
  let i : I := Classical.choice (inferInstance : Nonempty I)
  obtain ⟨u, hu⟩ := hsurj (Pi.single i (1 : K))
  have hr := hrel (s u)
  change a (s u) = Pi.single i (1 : K) at hu
  rw [hu] at hr
  have hz : c i = 0 := by
    simpa [Pi.single_apply, mul_ite, Finset.sum_ite_eq'] using hr
  exact hc i hz

/-- Normalized factors: a full-support relation between products is incompatible
    with surjectivity of the family of differences. The general independence
    lemma follows by applying this theorem on the support of a relation. -/
theorem normalized_product_obstruction [Nonempty I]
    (p q : V →ₗ[K] (I → K)) (c : I → K) (x₀ : V)
    (hc : ∀ i, c i ≠ 0) (hnp : ∀ i, p x₀ i = 1)
    (hnq : ∀ i, q x₀ i = 1) (hb : Function.Surjective (p - q))
    (h : ∀ x : V, ∑ i, c i * (p x i * q x i) = 0) : False := by
  have hpol : ∀ x y : V,
      ∑ i, c i * (p x i * q y i + q x i * p y i) = 0 := by
    intro x y
    have he : (∑ i, c i * (p (x+y) i * q (x+y) i)) =
        (∑ i, c i * (p x i * q x i)) +
        (∑ i, c i * (p y i * q y i)) +
        (∑ i, c i * (p x i * q y i + q x i * p y i)) := by
      rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i hi
      simp only [map_add, Pi.add_apply]
      ring
    rw [h, h, h, zero_add, zero_add] at he
    exact he.symm
  have hrel : ∀ x : V, ∑ i, c i * (p+q) x i = 0 := by
    intro x
    have hh := hpol x x₀
    simpa [LinearMap.add_apply, Pi.add_apply, hnp, hnq] using hh
  have hform : ∀ x y : V,
      ∑ i, c i * (p+q) x i * (p+q) y i =
      ∑ i, c i * (p-q) x i * (p-q) y i := by
    intro x y
    have he : (∑ i, c i * (p+q) x i * (p+q) y i) -
        (∑ i, c i * (p-q) x i * (p-q) y i) =
        2 * ∑ i, c i * (p x i * q y i + q x i * p y i) := by
      rw [← Finset.sum_sub_distrib, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      simp only [LinearMap.add_apply, LinearMap.sub_apply, Pi.add_apply, Pi.sub_apply]
      ring
    rw [hpol, mul_zero] at he
    exact sub_eq_zero.mp he
  exact weighted_pairing_obstruction (p+q) (p-q) c hc hb hrel hform

#print axioms weighted_nondegenerate
#print axioms weighted_pairing_obstruction
#print axioms normalized_product_obstruction

end AlternatingContraction


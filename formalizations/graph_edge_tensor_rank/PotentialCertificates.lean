import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

open Module
open scoped BigOperators

namespace PotentialCertificates

section Amplification

variable {K H I J T : Type*} [Field K] [AddCommGroup H] [Module K H]
  [Fintype I] [Fintype J] [Fintype T]

/-- Matrix coefficients act on the amplifier index, with the same coefficient
    on all coordinates of a fixed input subspace. -/
def amplifiedMap (S : I → Submodule K H) (c : I → J → T → T → K) :
    ((i : I) → T → S i) →ₗ[K] (J → T → H) :=
  LinearMap.pi fun j => LinearMap.pi fun t =>
    ∑ i, ∑ s, c i j t s •
      ((S i).subtype.comp
        ((LinearMap.proj s : (T → S i) →ₗ[K] S i).comp
          (LinearMap.proj i : ((i : I) → T → S i) →ₗ[K] (T → S i))))

omit [Fintype J] in
theorem amplifiedMap_apply (S : I → Submodule K H) (c : I → J → T → T → K)
    (x : (i : I) → T → S i) (j : J) (t : T) :
    amplifiedMap S c x j t = ∑ i, ∑ s, c i j t s • (x i s : H) := by
  simp [amplifiedMap, LinearMap.sum_apply, LinearMap.smul_apply]

def restrictInput (S : I → Submodule K H) (U : Submodule K H) :
    ((i : I) → T → ↥(S i ⊓ U)) →ₗ[K] ((i : I) → T → S i) :=
  LinearMap.pi fun i => LinearMap.pi fun t =>
    (Submodule.inclusion (inf_le_left : S i ⊓ U ≤ S i)).comp
      ((LinearMap.proj t : (T → ↥(S i ⊓ U)) →ₗ[K] ↥(S i ⊓ U)).comp
        (LinearMap.proj i : ((i : I) → T → ↥(S i ⊓ U)) →ₗ[K] (T → ↥(S i ⊓ U))))

omit [Fintype I] [Fintype T] in
theorem restrictInput_injective (S : I → Submodule K H) (U : Submodule K H) :
    Function.Injective (restrictInput (T := T) S U) := by
  intro x y h
  funext i t
  apply Subtype.ext
  exact congrArg (fun z : (i : I) → T → S i => (z i t : H)) h

def restrictedAmplification (S : I → Submodule K H) (U : Submodule K H)
    (c : I → J → T → T → K) :
    ((i : I) → T → ↥(S i ⊓ U)) →ₗ[K] (J → T → U) :=
  LinearMap.pi fun j => LinearMap.pi fun t =>
    ∑ i, ∑ s, c i j t s •
      ((Submodule.inclusion (inf_le_right : S i ⊓ U ≤ U)).comp
        ((LinearMap.proj s : (T → ↥(S i ⊓ U)) →ₗ[K] ↥(S i ⊓ U)).comp
          (LinearMap.proj i : ((i : I) → T → ↥(S i ⊓ U)) →ₗ[K] (T → ↥(S i ⊓ U)))))

omit [Fintype J] in
theorem restrictedAmplification_apply (S : I → Submodule K H) (U : Submodule K H)
    (c : I → J → T → T → K) (x : (i : I) → T → ↥(S i ⊓ U)) (j : J) (t : T) :
    (restrictedAmplification S U c x j t : H) =
      amplifiedMap S c (restrictInput S U x) j t := by
  simp [restrictedAmplification, amplifiedMap, restrictInput,
    LinearMap.sum_apply, LinearMap.smul_apply]

omit [Fintype J] in
theorem restrictedAmplification_injective (S : I → Submodule K H)
    (U : Submodule K H) (c : I → J → T → T → K)
    (h : Function.Injective (amplifiedMap S c)) :
    Function.Injective (restrictedAmplification S U c) := by
  intro x y hxy
  apply restrictInput_injective S U
  apply h
  funext j t
  rw [← restrictedAmplification_apply, ← restrictedAmplification_apply, hxy]

/-- An injective finite amplification certifies all potential inequalities.
    This proves the dimension-certificate step without assuming a
    commutative/noncommutative rank theorem. -/
theorem potential_bound_of_injective_amplification [FiniteDimensional K H] [Nonempty T]
    (S : I → Submodule K H) (U : Submodule K H) (c : I → J → T → T → K)
    (h : Function.Injective (amplifiedMap S c)) :
    (∑ i, finrank K ↥(S i ⊓ U)) ≤ Fintype.card J * finrank K U := by
  classical
  have hd := LinearMap.finrank_le_finrank_of_injective
    (restrictedAmplification_injective S U c h)
  simp only [Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul] at hd
  rw [← Finset.mul_sum] at hd
  have hd' : Fintype.card T * (∑ i, finrank K ↥(S i ⊓ U)) ≤
      Fintype.card T * (Fintype.card J * finrank K U) := by
    simpa [Nat.mul_left_comm (Fintype.card J) (Fintype.card T)] using hd
  exact Nat.le_of_mul_le_mul_left hd' Fintype.card_pos

end Amplification

section Residual

variable {K : Type*} [Field K]

/-- The residual scalar skew pencil always has this kernel vector. -/
theorem scalar_residual_witness (t1 t2 t3 : K) :
    t3*t2-t2*t3=0 ∧ -t3*(-t1)-t1*t3=0 ∧ t2*(-t1)+t1*t2=0 := by
  constructor
  · ring
  · constructor <;> ring

/-- At a nonzero third parameter, every solution is a scalar multiple
    of the displayed kernel vector. -/
theorem scalar_residual_kernel (t1 t2 t3 x1 x2 x3 : K) (ht : t3 ≠ 0)
    (h1 : t3*x2-t2*x3=0) (h2 : -t3*x1-t1*x3=0) :
    ∃ z : K, x1=z*(-t1) ∧ x2=z*t2 ∧ x3=z*t3 := by
  refine ⟨x3/t3, ?_, ?_, ?_⟩
  · apply (mul_left_cancel₀ ht)
    have hh : t3 * x1 = -t1*x3 := by linear_combination -h2
    rw [hh]
    field_simp
  · apply (mul_left_cancel₀ ht)
    have hh : t3 * x2 = t2*x3 := sub_eq_zero.mp h1
    rw [hh]
    field_simp
  · exact (div_mul_cancel₀ x3 ht).symm

/-- Amplifying by dimension two replaces the scalar cancellation by
    a nonzero commutator. This is the exact coordinate kernel test. -/
theorem amplified_residual_zero (h2 : (2 : K) ≠ 0)
    (a1 a2 b1 b2 c1 c2 : K)
    (h11 : b1-c2=0) (h12 : b2-c1=0)
    (h21 : -a1-c1=0) (h22 : -a2+c2=0)
    (h31 : a2+b1=0) (h32 : a1-b2=0) :
    a1=0 ∧ a2=0 ∧ b1=0 ∧ b2=0 ∧ c1=0 ∧ c2=0 := by
  have hc1 : (2 : K)*c1=0 := by linear_combination -h21-h12-h32
  have hc2 : (2 : K)*c2=0 := by linear_combination h31-h11+h22
  have hz1 := (mul_eq_zero.mp hc1).resolve_left h2
  have hz2 := (mul_eq_zero.mp hc2).resolve_left h2
  refine ⟨?_, ?_, ?_, ?_, hz1, hz2⟩
  · linear_combination -h21-hz1
  · linear_combination -h22+hz2
  · linear_combination h11+hz2
  · linear_combination h12+hz1

end Residual

end PotentialCertificates

#print axioms PotentialCertificates.amplifiedMap_apply
#print axioms PotentialCertificates.restrictInput_injective
#print axioms PotentialCertificates.restrictedAmplification_apply
#print axioms PotentialCertificates.restrictedAmplification_injective
#print axioms PotentialCertificates.potential_bound_of_injective_amplification
#print axioms PotentialCertificates.scalar_residual_witness
#print axioms PotentialCertificates.scalar_residual_kernel
#print axioms PotentialCertificates.amplified_residual_zero

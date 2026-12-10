import AlternatingCore
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

open scoped BigOperators
open Module

namespace AlternatingContraction

variable {K V I : Type*} [Field K] [AddCommGroup V] [Module K V]
  [Fintype I]

/-- Evaluation by an indexed family of linear forms. -/
def evalFamily (p : I → V →ₗ[K] K) : V →ₗ[K] (I → K) :=
  LinearMap.pi p

/-- An independent finite family of linear forms defines a surjective
    evaluation map. No finite-dimensionality of the domain is required. -/
theorem evaluation_surjective (p : I → V →ₗ[K] K)
    (hp : LinearIndependent K p) : Function.Surjective (evalFamily p) := by
  classical
  by_contra hn
  have ht : (evalFamily p).range < ⊤ := by
    rw [lt_top_iff_ne_top]
    exact fun h => hn (LinearMap.range_eq_top.1 h)
  obtain ⟨f, hf, hker⟩ := (evalFamily p).range.exists_le_ker_of_lt_top ht
  let c : I → K := fun i => f (Pi.single i 1)
  have he (z : I → K) : f z = ∑ i, c i * z i := by
    rw [LinearMap.pi_apply_eq_sum_univ]
    apply Finset.sum_congr rfl
    intro i hi
    have hs : (fun j : I => if i = j then (1 : K) else 0) = Pi.single i 1 := by
      funext j
      simp [Pi.single_apply, eq_comm]
    rw [hs]
    simp [c, mul_comm]
  have hrel : ∑ i, c i • p i = 0 := by
    ext x
    have hh : f (evalFamily p x) = 0 := hker ⟨x, rfl⟩
    rw [he] at hh
    simpa [evalFamily, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul] using hh
  have hz : ∀ i, c i = 0 := (Fintype.linearIndependent_iff.mp hp) c hrel
  apply hf
  apply LinearMap.ext
  intro z
  rw [he]
  simp [hz]

/-- The normalized product independence lemma, with arbitrary coefficient
    relations (including zeros) rather than the full-support hypothesis
    of normalized_product_obstruction. -/
theorem normalized_products_independent (p q : I → V →ₗ[K] K) (x₀ : V)
    (hp : ∀ i, p i x₀ = 1) (hq : ∀ i, q i x₀ = 1)
    (hb : LinearIndependent K (fun i => p i - q i)) :
    LinearIndependent K (fun i => (fun x : V => p i x * q i x)) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hc i
  by_contra hci
  let J := {j : I // c j ≠ 0}
  let _ : Nonempty J := ⟨⟨i, hci⟩⟩
  let p' : V →ₗ[K] (J → K) := evalFamily (fun j : J => p j.1)
  let q' : V →ₗ[K] (J → K) := evalFamily (fun j : J => q j.1)
  have hs : Function.Surjective (p' - q') := by
    have hi : LinearIndependent K (fun j : J => p j.1 - q j.1) :=
      hb.comp Subtype.val Subtype.val_injective
    convert evaluation_surjective _ hi using 1
    ext x j
    rfl
  have hr : ∀ x : V, ∑ j : J, c j.1 * (p' x j * q' x j) = 0 := by
    intro x
    have hx := congrFun hc x
    have hsum : ∑ j : I, c j * (p j x * q j x) = 0 := by
      simpa [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using hx
    change (∑ j : J, c j.1 * (p j.1 x * q j.1 x)) = 0
    have hs := Fintype.sum_subtype_add_sum_subtype (fun j : I => c j ≠ 0)
      (fun j => c j * (p j x * q j x))
    have hz : (∑ j : {i : I // ¬ c i ≠ 0}, c j.1 * (p j.1 x * q j.1 x)) = 0 := by
      apply Finset.sum_eq_zero
      intro j hj
      simp [not_not.mp j.property]
    rw [hz, add_zero] at hs
    exact hs.trans hsum
  exact normalized_product_obstruction p' q' (fun j => c j.1) x₀
    (fun j => j.property) (fun j => hp j.1) (fun j => hq j.1) hs hr

/-- The normalized difference span cannot exceed the product span. -/
theorem normalized_span_bound (p q : I → V →ₗ[K] K) (x₀ : V)
    (hp : ∀ i, p i x₀ = 1) (hq : ∀ i, q i x₀ = 1) :
    finrank K (Submodule.span K (Set.range fun i => p i - q i)) ≤
      finrank K (Submodule.span K (Set.range fun i => (fun x : V => p i x * q i x))) := by
  classical
  obtain ⟨J, j, hj, hspan, hind⟩ := exists_linearIndependent' K (fun i => p i - q i)
  let _ : Finite J := Finite.of_injective j hj
  let _ : Fintype J := Fintype.ofFinite J
  have hprod := normalized_products_independent
    (fun k : J => p (j k)) (fun k : J => q (j k)) x₀
    (fun k => hp (j k)) (fun k => hq (j k)) hind
  rw [← hspan, finrank_span_eq_card hind, ← finrank_span_eq_card hprod]
  let _ : Module.Finite K (Submodule.span K (Set.range fun i => (fun x : V => p i x * q i x))) :=
    Module.Finite.span_of_finite K (Set.finite_range _)
  apply Submodule.finrank_mono
  apply Submodule.span_le.2
  rintro _ ⟨k, rfl⟩
  exact Submodule.subset_span ⟨j k, rfl⟩

#print axioms evaluation_surjective
#print axioms normalized_products_independent
#print axioms normalized_span_bound

section Bilinear

abbrev Bilinear (K V : Type*) [Field K] [AddCommGroup V] [Module K V] :=
  V →ₗ[K] V →ₗ[K] K

/-- Decomposable bilinear form. -/
def tensorPair (p q : V →ₗ[K] K) : Bilinear K V :=
  p.smulRight q

def diagMap : Bilinear K V →ₗ[K] (V → K) where
  toFun := fun f x => f x x
  map_add' := by intro f g; funext x; rfl
  map_smul' := by intro a f; funext x; rfl

def contraction (x : V) : Bilinear K V →ₗ[K] (V →ₗ[K] K) where
  toFun := fun f => f x
  map_add' := by intro f g; rfl
  map_smul' := by intro a f; rfl

def differenceContraction (x : V) : Bilinear K V →ₗ[K] (V →ₗ[K] K) where
  toFun := fun f => f.flip x - f x
  map_add' := by
    intro f g
    ext y
    simp [LinearMap.flip_apply, sub_eq_add_neg, add_comm, add_left_comm, add_assoc]
  map_smul' := by
    intro a f
    ext y
    simp [LinearMap.flip_apply, mul_sub]

set_option maxHeartbeats 1000000 in
set_option linter.style.haveILetI false in
/-- At a common normalization point, the entire contraction rank lower bound:
    every alternating space contained in the decomposable dictionary span
    needs at least its dimension plus its contraction dimension generators.
    The existence of a generic normalization point and the graph-specific
    computation of contraction dimension are separate statements. -/
theorem normalized_contraction_rank_bound (p q : I → V →ₗ[K] K) (x₀ : V)
    (hp : ∀ i, p i x₀ = 1) (hq : ∀ i, q i x₀ = 1) (h2 : (2 : K) ≠ 0)
    (U : Submodule K (Bilinear K V))
    (hU : ∀ f ∈ U, ∀ x y, f x y = -f y x)
    (hsub : U ≤ Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    finrank K U + finrank K (U.map (contraction x₀)) ≤ Fintype.card I := by
  classical
  let S : Submodule K (Bilinear K V) :=
    Submodule.span K (Set.range fun i => tensorPair (p i) (q i))
  letI : AddCommGroup ↥S :=
    @Submodule.addCommGroup K (Bilinear K V) _ _ _ S
  letI hS : Module.Finite K ↥S := Module.Finite.span_of_finite K (Set.finite_range _)
  let D : S →ₗ[K] (V → K) := diagMap.comp S.subtype
  have hrange : D.range = Submodule.span K
      (Set.range fun i => (fun x : V => p i x * q i x)) := by
    change (diagMap.comp S.subtype).range = _
    rw [LinearMap.range_comp, Submodule.range_subtype]
    dsimp [S]
    rw [Submodule.map_span, ← Set.range_comp]
    rfl
  have hdiff : S.map (differenceContraction x₀) =
      Submodule.span K (Set.range fun i => p i - q i) := by
    dsimp [S]
    rw [Submodule.map_span, ← Set.range_comp]
    have he : (differenceContraction x₀ ∘ fun i => tensorPair (p i) (q i)) =
        (fun i => p i - q i) := by
      funext i
      apply LinearMap.ext
      intro y
      change p i y * q i x₀ - p i x₀ * q i y = p i y - q i y
      rw [hp i, hq i, mul_one, one_mul]
    rw [he]
  have hker : ∀ f : U, Submodule.inclusion hsub f ∈ D.ker := by
    intro f
    change diagMap (f : Bilinear K V) = 0
    funext y
    change (f : Bilinear K V) y y = 0
    have hh := hU f f.property y y
    have hz : (2 : K) * (f : Bilinear K V) y y = 0 := by
      calc
        _ = (f : Bilinear K V) y y + (f : Bilinear K V) y y := two_mul _
        _ = (f : Bilinear K V) y y + -(f : Bilinear K V) y y :=
          congrArg (fun z => (f : Bilinear K V) y y + z) hh
        _ = 0 := add_neg_cancel _
    exact (mul_eq_zero.mp hz).resolve_left h2
  let inc : U →ₗ[K] D.ker :=
    (Submodule.inclusion hsub).codRestrict D.ker hker
  have hi : Function.Injective inc := by
    intro a b hab
    apply Subtype.ext
    exact congrArg (fun z : D.ker => ((z : S) : Bilinear K V)) hab
  letI hK : Module.Finite K ↥D.ker :=
    @FiniteDimensional.finiteDimensional_submodule K ↥S _ _ _ hS D.ker
  have hdU : finrank K U ≤ finrank K D.ker :=
    LinearMap.finrank_le_finrank_of_injective hi
  have hle : U.map (contraction x₀) ≤ S.map (differenceContraction x₀) := by
    rintro g ⟨f, hf, rfl⟩
    refine ⟨(- (2 : K))⁻¹ • f, S.smul_mem _ (hsub hf), ?_⟩
    rw [map_smul]
    have hform : differenceContraction x₀ f = (-(2 : K)) • contraction x₀ f := by
      ext y
      change f y x₀ - f x₀ y = -(2 : K) * f x₀ y
      rw [hU f hf y x₀]
      ring
    rw [hform, smul_smul, inv_mul_cancel₀ (neg_ne_zero.mpr h2), one_smul]
  have hdimc : finrank K (U.map (contraction x₀)) ≤ finrank K D.range := by
    letI : Module.Finite K ↥(S.map (differenceContraction x₀)) :=
      Module.Finite.map _ _
    calc
      _ ≤ finrank K (S.map (differenceContraction x₀)) := Submodule.finrank_mono hle
      _ ≤ finrank K D.range := by
        rw [hdiff, hrange]
        exact normalized_span_bound p q x₀ hp hq
  have hsum : finrank K D.range + finrank K D.ker = finrank K S :=
    D.finrank_range_add_finrank_ker
  have hcard : finrank K S ≤ Fintype.card I := finrank_range_le_card _
  omega

#print axioms normalized_contraction_rank_bound

end Bilinear


end AlternatingContraction


import ContractionRank
import Mathlib.Algebra.Module.Submodule.Union
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional

open scoped BigOperators
open Module

namespace AlternatingContraction

variable {K V I J : Type*} [Field K] [AddCommGroup V] [Module K V]
  [Fintype I]

/-- Common nonzero evaluation point for two finite families of nonzero linear forms. -/
theorem common_evaluation_point [Infinite K] (p q : I → V →ₗ[K] K)
    (hp : ∀ i, p i ≠ 0) (hq : ∀ i, q i ≠ 0) :
    ∃ z, (∀ i, p i z ≠ 0) ∧ (∀ i, q i z ≠ 0) := by
  classical
  have h : ∀ i : I ⊕ I, ∃ z : V, Sum.elim p q i z ≠ 0 := by
    intro i
    cases i with
    | inl i =>
      by_contra! hz
      exact hp i (LinearMap.ext hz)
    | inr i =>
      by_contra! hz
      exact hq i (LinearMap.ext hz)
  obtain ⟨z, hz⟩ := Module.Dual.exists_forall_ne_zero_of_forall_exists (Sum.elim p q) h
  exact ⟨z, fun i => hz (Sum.inl i), fun i => hz (Sum.inr i)⟩

/-- The normalized rank bound applies at any point where no factor vanishes. -/
theorem contraction_rank_bound_at (p q : I → V →ₗ[K] K) (z : V)
    (hp : ∀ i, p i z ≠ 0) (hq : ∀ i, q i z ≠ 0) (h2 : (2 : K) ≠ 0)
    (U : Submodule K (Bilinear K V))
    (hU : ∀ f ∈ U, ∀ x y, f x y = -f y x)
    (hsub : U ≤ Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    finrank K U + finrank K (U.map (contraction z)) ≤ Fintype.card I := by
  classical
  let p' : I → V →ₗ[K] K := fun i => (p i z)⁻¹ • p i
  let q' : I → V →ₗ[K] K := fun i => (q i z)⁻¹ • q i
  have hp' : ∀ i, p' i z = 1 := fun i => inv_mul_cancel₀ (hp i)
  have hq' : ∀ i, q' i z = 1 := fun i => inv_mul_cancel₀ (hq i)
  have hspan : Submodule.span K (Set.range fun i => tensorPair (p i) (q i)) ≤
      Submodule.span K (Set.range fun i => tensorPair (p' i) (q' i)) := by
    apply Submodule.span_le.2
    rintro _ ⟨i, rfl⟩
    have he : tensorPair (p i) (q i) =
        (p i z * q i z) • tensorPair (p' i) (q' i) := by
      apply LinearMap.ext
      intro x
      apply LinearMap.ext
      intro y
      change p i x * q i y = (p i z * q i z) *
        (((p i z)⁻¹ * p i x) * ((q i z)⁻¹ * q i y))
      calc
        _ = (p i z * (p i z)⁻¹) * (q i z * (q i z)⁻¹) * (p i x * q i y) := by
          rw [mul_inv_cancel₀ (hp i), mul_inv_cancel₀ (hq i)]
          ring
        _ = _ := by ring
    change tensorPair (p i) (q i) ∈ _
    rw [he]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  exact normalized_contraction_rank_bound p' q' z hp' hq' h2 U hU (hsub.trans hspan)

open Polynomial

/-- A nonzero univariate polynomial over an infinite field has a nonzero value. -/
theorem exists_nonzero_eval [Infinite K] (P : K[X]) (hP : P ≠ 0) :
    ∃ t : K, P.eval t ≠ 0 := by
  by_contra! h
  exact hP (Polynomial.zero_of_eval_zero _ h)

/-- Along an affine line, an independent contraction family at t=0 remains
independent away from the zero set of one nonzero determinant polynomial.
All dictionary factors can simultaneously be kept nonzero if they are
nonzero at the direction z. -/
theorem generic_contraction_family [Infinite K] [Fintype J] [DecidableEq J]
    (p q : I → V →ₗ[K] K) (f : J → Bilinear K V) (y z : V)
    (hp : ∀ i, p i z ≠ 0) (hq : ∀ i, q i z ≠ 0)
    (hf : LinearIndependent K (fun j => contraction y (f j))) :
    ∃ x : V, (∀ i, p i x ≠ 0) ∧ (∀ i, q i x ≠ 0) ∧
      LinearIndependent K (fun j => contraction x (f j)) := by
  classical
  have hs := evaluation_surjective (fun j => contraction y (f j)) hf
  choose v hv using fun j : J => hs (Pi.single j (1 : K))
  let M : Matrix J J K[X] := fun i j =>
    C (f i y (v j)) + X * C (f i z (v j))
  have hM0 : M.map (evalRingHom (0 : K)) = (1 : Matrix J J K) := by
    apply Matrix.ext
    intro i j
    have h := congrFun (hv j) i
    change f i y (v j) = (Pi.single j (1 : K) : J → K) i at h
    change (C (f i y (v j)) + X * C (f i z (v j))).eval 0 = _
    rw [eval_add, eval_C, eval_mul, eval_X, eval_C, zero_mul, add_zero, h]
    simp [Matrix.one_apply, Pi.single_apply]
  have hdet : M.det ≠ 0 := by
    intro he
    have hh := (evalRingHom (0 : K)).map_det M
    change (evalRingHom (0 : K)) M.det = (M.map (evalRingHom (0 : K))).det at hh
    rw [hM0, he] at hh
    simp at hh
  let P (i : I) : K[X] := C (p i y) + X * C (p i z)
  let Q (i : I) : K[X] := C (q i y) + X * C (q i z)
  have hP : ∀ i, P i ≠ 0 := by
    intro i he
    have hh := congrArg (fun u : K[X] => u.coeff 1) he
    exact hp i (by simpa [P] using hh)
  have hQ : ∀ i, Q i ≠ 0 := by
    intro i he
    have hh := congrArg (fun u : K[X] => u.coeff 1) he
    exact hq i (by simpa [Q] using hh)
  have hprod : M.det * (∏ i, P i) * (∏ i, Q i) ≠ 0 :=
    mul_ne_zero (mul_ne_zero hdet (Finset.prod_ne_zero_iff.mpr fun i _ => hP i))
      (Finset.prod_ne_zero_iff.mpr fun i _ => hQ i)
  obtain ⟨t, ht⟩ := exists_nonzero_eval _ hprod
  have ht' : M.det.eval t * (∏ i, (P i).eval t) * (∏ i, (Q i).eval t) ≠ 0 := by
    simpa only [eval_mul, eval_prod] using ht
  have hd : M.det.eval t ≠ 0 := fun h => ht' (by rw [h, zero_mul, zero_mul])
  have hpt : ∀ i, (P i).eval t ≠ 0 := by
    intro i hi
    have he : (∏ i, (P i).eval t) = 0 := Finset.prod_eq_zero (Finset.mem_univ i) hi
    exact ht' (by rw [he, mul_zero, zero_mul])
  have hqt : ∀ i, (Q i).eval t ≠ 0 := by
    intro i hi
    have he : (∏ i, (Q i).eval t) = 0 := Finset.prod_eq_zero (Finset.mem_univ i) hi
    exact ht' (by rw [he, mul_zero])
  let x := y + t • z
  refine ⟨x, ?_, ?_, ?_⟩
  · intro i
    have hh := hpt i
    change (C (p i y) + X * C (p i z)).eval t ≠ 0 at hh
    rw [eval_add, eval_C, eval_mul, eval_X, eval_C] at hh
    change p i (y + t • z) ≠ 0
    rw [map_add, map_smul]
    exact hh
  · intro i
    have hh := hqt i
    change (C (q i y) + X * C (q i z)).eval t ≠ 0 at hh
    rw [eval_add, eval_C, eval_mul, eval_X, eval_C] at hh
    change q i (y + t • z) ≠ 0
    rw [map_add, map_smul]
    exact hh
  · let A : Matrix J J K := M.map (evalRingHom t)
    have hA : A.det ≠ 0 := by
      rw [show A.det = M.det.eval t from ((evalRingHom t).map_det M).symm]
      exact hd
    have hi := Matrix.linearIndependent_rows_of_det_ne_zero hA
    apply LinearIndependent.of_comp (evalFamily (fun j => Module.Dual.eval K V (v j)))
    have he : (evalFamily (fun j => Module.Dual.eval K V (v j)) ∘
        fun j => contraction x (f j)) = fun j => A j := by
      funext j k
      change f j x (v k) = A j k
      change f j (y + t • z) (v k) =
        (C (f j y (v k)) + X * C (f j z (v k))).eval t
      rw [map_add, map_smul]
      change f j y (v k) + t * f j z (v k) =
        (C (f j y (v k)) + X * C (f j z (v k))).eval t
      rw [eval_add, eval_C, eval_mul, eval_X, eval_C]
    rw [he]
    exact hi

set_option maxHeartbeats 1000000 in
set_option linter.style.haveILetI false in
/-- The contraction inequality holds at every point, not just at a chosen
generic point, for finite-dimensional V over an infinite field. -/
theorem contraction_rank_bound [Infinite K] [FiniteDimensional K V]
    (p q : I → V →ₗ[K] K) (hp : ∀ i, p i ≠ 0) (hq : ∀ i, q i ≠ 0)
    (h2 : (2 : K) ≠ 0)
    (U : Submodule K (Bilinear K V))
    (hU : ∀ f ∈ U, ∀ x y, f x y = -f y x)
    (hsub : U ≤ Submodule.span K (Set.range fun i => tensorPair (p i) (q i)))
    (y : V) :
    finrank K U + finrank K (U.map (contraction y)) ≤ Fintype.card I := by
  classical
  let W : Submodule K (V →ₗ[K] K) := U.map (contraction y)
  letI : AddCommGroup ↥W := @Submodule.addCommGroup K (V →ₗ[K] K) _ _ _ W
  letI : Module.Free K ↥W := Module.Free.of_divisionRing K ↥W
  letI : Module.Finite K ↥W := @FiniteDimensional.finiteDimensional_submodule
    K (V →ₗ[K] K) _ _ _ inferInstance W
  let b := Module.finBasis K W
  have hb : ∀ j, (b j : V →ₗ[K] K) ∈ U.map (contraction y) := fun j => (b j).property
  choose f hf hfy using hb
  have hind : LinearIndependent K (fun j => contraction y (f j)) := by
    have he : (fun j => contraction y (f j)) =
        (fun j => (b j : V →ₗ[K] K)) := funext hfy
    rw [he]
    exact b.linearIndependent.map' W.subtype W.ker_subtype
  obtain ⟨z, hpz, hqz⟩ := common_evaluation_point p q hp hq
  obtain ⟨x, hpx, hqx, hix⟩ := generic_contraction_family p q f y z hpz hqz hind
  have hspan : Submodule.span K (Set.range fun j => contraction x (f j)) ≤
      U.map (contraction x) := by
    apply Submodule.span_le.2
    rintro _ ⟨j, rfl⟩
    exact ⟨f j, hf j, rfl⟩
  have hdim := Submodule.finrank_mono hspan
  rw [finrank_span_eq_card hix, Fintype.card_fin] at hdim
  have hbound := contraction_rank_bound_at p q x hpx hqx h2 U hU hsub
  change finrank K W ≤ finrank K (U.map (contraction x)) at hdim
  change finrank K U + finrank K W ≤ Fintype.card I
  omega

#print axioms common_evaluation_point
#print axioms contraction_rank_bound_at
#print axioms exists_nonzero_eval
#print axioms generic_contraction_family
#print axioms contraction_rank_bound

end AlternatingContraction


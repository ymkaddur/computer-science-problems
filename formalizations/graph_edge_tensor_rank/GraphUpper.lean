import GraphIncidence

open Module
open scoped BigOperators

namespace AlternatingContraction.Graph

variable {K N E : Type*} [Field K]

/-- Diagonal multiplication of a linear functional. -/
def diagonalize (f : (N → K) →ₗ[K] K) : Bilinear K (N → K) where
  toFun := fun x => {
    toFun := fun y => f (fun i => x i * y i)
    map_add' := by
      intro y z
      rw [← map_add]
      congr 1
      funext i
      exact mul_add _ _ _
    map_smul' := by
      intro c y
      change f (fun i => x i * (c * y i)) = c * f (fun i => x i * y i)
      rw [← smul_eq_mul, ← map_smul]
      congr 1
      funext i
      change x i * (c * y i) = c * (x i * y i)
      ring }
  map_add' := by
    intro x y
    apply LinearMap.ext
    intro z
    change f (fun i => (x i + y i) * z i) =
      f (fun i => x i * z i) + f (fun i => y i * z i)
    rw [← map_add]
    congr 1
    funext i
    exact add_mul _ _ _
  map_smul' := by
    intro c x
    apply LinearMap.ext
    intro y
    change f (fun i => (c * x i) * y i) = c * f (fun i => x i * y i)
    rw [← smul_eq_mul, ← map_smul]
    congr 1
    funext i
    exact mul_assoc _ _ _

def diagonalMap : ((N → K) →ₗ[K] K) →ₗ[K] Bilinear K (N → K) where
  toFun := diagonalize
  map_add' := by
    intro f g
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    rfl
  map_smul' := by
    intro c f
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    rfl

def plusFactor (u v : N) : (N → K) →ₗ[K] K := coord u + coord v
def minusFactor (u v : N) : (N → K) →ₗ[K] K := coord u - coord v

theorem pair_sum (u v : N) :
    tensorPair (plusFactor (K := K) u v) (minusFactor u v) +
      tensorPair (minusFactor u v) (plusFactor u v) =
      -(2 : K) • diagonalMap (incidence u v) := by
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  change (x u + x v) * (y u - y v) + (x u - x v) * (y u + y v) =
    -(2 : K) * (x v * y v - x u * y u)
  ring

theorem wedge_from_pair (u v : N) :
    wedge (K := K) u v =
      (-1 : K) • tensorPair (plusFactor u v) (minusFactor u v) +
        (-1 : K) • diagonalMap (incidence u v) := by
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  change x u * y v - x v * y u =
    (-1) * ((x u + x v) * (y u - y v)) + (-1) * (x v * y v - x u * y u)
  ring

/-- A spanning subfamily of the edge incidences supplies the additional
dictionary terms. No assumption of graph connectedness is needed. -/
theorem graph_dictionary_upper_of_basis {J : Type*}
    (l r : E → N) (j : J → E)
    (hspan : Submodule.span K (Set.range fun i => incidence (K := K) (l (j i)) (r (j i))) =
      incidenceSpace (K := K) l r)
    (h2 : (2 : K) ≠ 0) :
    ∃ p q : E ⊕ J → (N → K) →ₗ[K] K,
      edgeSpace (K := K) l r ≤ Submodule.span K (Set.range fun i => tensorPair (p i) (q i)) := by
  let p : E ⊕ J → (N → K) →ₗ[K] K := Sum.elim
    (fun e => plusFactor (l e) (r e))
    (fun i => minusFactor (l (j i)) (r (j i)))
  let q : E ⊕ J → (N → K) →ₗ[K] K := Sum.elim
    (fun e => minusFactor (l e) (r e))
    (fun i => plusFactor (l (j i)) (r (j i)))
  refine ⟨p,q,?_⟩
  let S := Submodule.span K (Set.range fun i => tensorPair (p i) (q i))
  have hplus (e : E) : tensorPair (plusFactor (K := K) (l e) (r e))
      (minusFactor (l e) (r e)) ∈ S :=
    Submodule.subset_span ⟨Sum.inl e,rfl⟩
  have hminus (i : J) : tensorPair (minusFactor (K := K) (l (j i)) (r (j i)))
      (plusFactor (l (j i)) (r (j i))) ∈ S :=
    Submodule.subset_span ⟨Sum.inr i,rfl⟩
  have hdiag : incidenceSpace (K := K) l r ≤ S.comap diagonalMap := by
    rw [← hspan]
    apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    change diagonalMap (incidence (l (j i)) (r (j i))) ∈ S
    have hh := S.add_mem (hplus (j i)) (hminus i)
    rw [pair_sum] at hh
    have hscaled := S.smul_mem (-(2 : K))⁻¹ hh
    rw [smul_smul, inv_mul_cancel₀ (neg_ne_zero.mpr h2), one_smul] at hscaled
    exact hscaled
  apply Submodule.span_le.2
  rintro _ ⟨e,rfl⟩
  change wedge (K := K) (l e) (r e) ∈ S
  rw [wedge_from_pair]
  have hd : diagonalMap (incidence (K := K) (l e) (r e)) ∈ S := by
    change incidence (K := K) (l e) (r e) ∈ S.comap diagonalMap
    exact hdiag (Submodule.subset_span ⟨e,rfl⟩)
  exact S.add_mem (S.smul_mem (-1 : K) (hplus e)) (S.smul_mem (-1 : K) hd)

/-- The matching upper bound over any field in which two is nonzero. -/
theorem graph_component_upper_bound [Fintype N] [Fintype E]
    (l r : E → N) (h2 : (2 : K) ≠ 0) :
    ∃ p q : Fin (Fintype.card E + (Fintype.card N - Nat.card (Components l r))) →
        (N → K) →ₗ[K] K,
      edgeSpace (K := K) l r ≤ Submodule.span K (Set.range fun i => tensorPair (p i) (q i)) := by
  classical
  obtain ⟨J,j,hj,hspan,hi⟩ := exists_linearIndependent' K (fun e => incidence (K := K) (l e) (r e))
  let _ : Finite J := Finite.of_injective j hj
  let _ : Fintype J := Fintype.ofFinite J
  have hspan' : Submodule.span K (Set.range fun i => incidence (K := K) (l (j i)) (r (j i))) =
      incidenceSpace (K := K) l r := hspan
  have hcard : Fintype.card J = Fintype.card N - Nat.card (Components l r) := by
    rw [← finrank_span_eq_card hi, hspan]
    exact incidence_dimension (K := K) l r
  obtain ⟨p,q,hpq⟩ := graph_dictionary_upper_of_basis l r j hspan' h2
  let equiv : Fin (Fintype.card E + (Fintype.card N - Nat.card (Components l r))) ≃ E ⊕ J :=
    (Fintype.equivFinOfCardEq (by rw [Fintype.card_sum,hcard])).symm
  refine ⟨p ∘ equiv, q ∘ equiv, ?_⟩
  have he : Set.range (fun i => tensorPair ((p ∘ equiv) i) ((q ∘ equiv) i)) =
      Set.range (fun i => tensorPair (p i) (q i)) := by
    ext x
    constructor
    · rintro ⟨i,rfl⟩
      exact ⟨equiv i,rfl⟩
    · rintro ⟨i,rfl⟩
      exact ⟨equiv.symm i, by simp⟩
  rw [he]
  exact hpq

#print axioms pair_sum
#print axioms wedge_from_pair
#print axioms graph_dictionary_upper_of_basis
#print axioms graph_component_upper_bound

end AlternatingContraction.Graph


import BipartiteSquares
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

open Module
open scoped BigOperators

namespace AlternatingContraction.Graph

variable {K L N : Type*} [Field K] [Field L] [Fintype N] [DecidableEq N]

def unitCoord (i : N) : N → K := fun j => if i = j then 1 else 0

def extendForm (φ : K →+* L) (p : (N → K) →ₗ[K] K) : (N → L) →ₗ[L] L :=
  ∑ i, φ (p (unitCoord i)) • coord i

theorem extendForm_unit (φ : K →+* L) (p : (N → K) →ₗ[K] K) (j : N) :
    extendForm φ p (unitCoord (K := L) j) = φ (p (unitCoord j)) := by
  classical
  simp [extendForm, unitCoord, coord, LinearMap.sum_apply, LinearMap.smul_apply,
    smul_eq_mul, mul_ite]

/-- Bilinear forms are determined by their coordinate entries. -/
theorem coordinate_bilinear_ext {f g : Bilinear K (N → K)}
    (h : ∀ i j, f (unitCoord i) (unitCoord j) = g (unitCoord i) (unitCoord j)) :
    f = g := by
  classical
  have he (i : N) : f (unitCoord i) = g (unitCoord i) := by
    apply LinearMap.ext
    intro x
    rw [LinearMap.pi_apply_eq_sum_univ (f (unitCoord i)) x,
      LinearMap.pi_apply_eq_sum_univ (g (unitCoord i)) x]
    apply Finset.sum_congr rfl
    intro j hj
    exact congrArg (fun z : K => x j • z) (h i j)
  apply LinearMap.ext
  intro x
  rw [LinearMap.pi_apply_eq_sum_univ f x, LinearMap.pi_apply_eq_sum_univ g x]
  apply Finset.sum_congr rfl
  intro i hi
  exact congrArg (fun z : (N → K) →ₗ[K] K => x i • z) (he i)

def edgeWithSign (ε : K) (u v : N) : Bilinear K (N → K) :=
  tensorPair (coord u) (coord v) + ε • tensorPair (coord v) (coord u)

omit [Fintype N] in
theorem edgeWithSign_unit (ε : K) (u v i j : N) :
    edgeWithSign ε u v (unitCoord i) (unitCoord j) =
    (if i = u then 1 else 0) * (if j = v then 1 else 0) +
      ε * ((if i = v then 1 else 0) * (if j = u then 1 else 0)) := rfl

omit [Fintype N] in
theorem extend_edge_entries (φ : K →+* L) (ε : K) (u v i j : N) :
    φ (edgeWithSign ε u v (unitCoord i) (unitCoord j)) =
      edgeWithSign (φ ε) u v (unitCoord (K := L) i) (unitCoord j) := by
  rw [edgeWithSign_unit, edgeWithSign_unit, map_add, map_mul, map_mul, map_mul]
  split_ifs <;> simp

theorem extend_dictionary_edge {I : Type*} [Fintype I] (φ : K →+* L)
    (p q : I → (N → K) →ₗ[K] K) (ε : K) (u v : N)
    (h : edgeWithSign ε u v ∈
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    edgeWithSign (φ ε) u v ∈ Submodule.span L
      (Set.range fun i => tensorPair (extendForm φ (p i)) (extendForm φ (q i))) := by
  classical
  obtain ⟨c,hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp h
  apply (Submodule.mem_span_range_iff_exists_fun L).mpr
  refine ⟨fun i => φ (c i),?_⟩
  apply coordinate_bilinear_ext
  intro j k
  have hh := congrArg (fun f : Bilinear K (N → K) =>
    f (unitCoord j) (unitCoord k)) hc
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul] at hh
  have hscalar : (∑ i, c i * (p i (unitCoord j) * q i (unitCoord k))) =
      edgeWithSign ε u v (unitCoord j) (unitCoord k) := hh
  have hm := congrArg φ hscalar
  rw [map_sum, extend_edge_entries] at hm
  simp only [map_mul] at hm
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
  change (∑ i, φ (c i) * (extendForm φ (p i) (unitCoord j) *
      extendForm φ (q i) (unitCoord k))) = _
  simp only [extendForm_unit]
  exact hm

omit [Fintype N] [DecidableEq N] in
theorem signed_edge_neg (u v : N) :
    edgeWithSign (-1 : K) u v = wedge u v := by
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  change x u * y v + (-1) * (x v * y u) = x u * y v - x v * y u
  ring

omit [Fintype N] [DecidableEq N] in
theorem signed_edge_pos (u v : N) :
    edgeWithSign (1 : K) u v = symmetricEdge u v := by
  unfold edgeWithSign symmetricEdge
  rw [one_smul]

variable {E I : Type*} [Fintype E] [Fintype I] [LinearOrder N]

/-- Scalar extension closes the finite-field lower-bound gap for alternating dictionaries. -/
theorem graph_lower_bound_any_field (l r : E → N)
    (hor : ∀ e, l e < r e) (hinj : Function.Injective (fun e => (l e,r e)))
    (p q : I → (N → K) →ₗ[K] K) (h2 : (2 : K) ≠ 0)
    (hspan : edgeSpace (K := K) l r ≤
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    Fintype.card E + (Fintype.card N - Nat.card (Components l r)) ≤ Fintype.card I := by
  let φ : K →+* AlgebraicClosure K := algebraMap K (AlgebraicClosure K)
  have h2' : (2 : AlgebraicClosure K) ≠ 0 := by
    intro h
    apply h2
    apply φ.injective
    rw [map_ofNat, map_zero]
    exact h
  apply graph_component_lower_bound_all l r hor hinj
    (fun i => extendForm φ (p i)) (fun i => extendForm φ (q i)) h2'
  apply Submodule.span_le.2
  rintro _ ⟨e,rfl⟩
  have hh : edgeWithSign (-1 : K) (l e) (r e) ∈
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i)) := by
    rw [signed_edge_neg]
    exact hspan (Submodule.subset_span ⟨e,rfl⟩)
  have hx := extend_dictionary_edge φ p q (-1 : K) (l e) (r e) hh
  rw [map_neg, map_one, signed_edge_neg] at hx
  exact hx

/-- Symmetric graph dictionaries have the same finite-field lower bound. -/
theorem symmetric_graph_lower_any_field (l r : E → N)
    (hor : ∀ e, l e < r e) (hinj : Function.Injective (fun e => (l e,r e)))
    (color : N → Bool) (hc : ∀ e, color (l e) ≠ color (r e))
    (p q : I → (N → K) →ₗ[K] K) (h2 : (2 : K) ≠ 0)
    (hspan : symmetricEdgeSpace (K := K) l r ≤
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    Fintype.card E + (Fintype.card N - Nat.card (Components l r)) ≤ Fintype.card I := by
  let φ : K →+* AlgebraicClosure K := algebraMap K (AlgebraicClosure K)
  have h2' : (2 : AlgebraicClosure K) ≠ 0 := by
    intro h
    apply h2
    apply φ.injective
    rw [map_ofNat, map_zero]
    exact h
  obtain ⟨s,hs,hb⟩ := bipartition_signs (K := AlgebraicClosure K) color l r hc
  apply symmetric_graph_lower_bound l r hor hinj s hs hb
    (fun i => extendForm φ (p i)) (fun i => extendForm φ (q i)) h2'
  apply Submodule.span_le.2
  rintro _ ⟨e,rfl⟩
  have hh : edgeWithSign (1 : K) (l e) (r e) ∈
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i)) := by
    rw [signed_edge_pos]
    exact hspan (Submodule.subset_span ⟨e,rfl⟩)
  have hx := extend_dictionary_edge φ p q (1 : K) (l e) (r e) hh
  rw [map_one, signed_edge_pos] at hx
  exact hx

#print axioms extendForm_unit
#print axioms coordinate_bilinear_ext
#print axioms edgeWithSign_unit
#print axioms extend_edge_entries
#print axioms extend_dictionary_edge
#print axioms signed_edge_neg
#print axioms signed_edge_pos
#print axioms graph_lower_bound_any_field
#print axioms symmetric_graph_lower_any_field

end AlternatingContraction.Graph

import GraphUpper

open Module
open scoped BigOperators

namespace AlternatingContraction.Graph

variable {K N E : Type*} [Field K]

/-- A symmetric graph-edge bilinear form. -/
def symmetricEdge (u v : N) : Bilinear K (N → K) :=
  tensorPair (coord u) (coord v) + tensorPair (coord v) (coord u)

def symmetricEdgeSpace (l r : E → N) : Submodule K (Bilinear K (N → K)) :=
  Submodule.span K (Set.range fun e => symmetricEdge (l e) (r e))

def signVector (s : N → K) : (N → K) →ₗ[K] (N → K) :=
  LinearMap.pi fun i => s i • coord i

def twistSecond (s : N → K) : Bilinear K (N → K) →ₗ[K] Bilinear K (N → K) where
  toFun := fun f => {
    toFun := fun x => (f x).comp (signVector s)
    map_add' := by intro x y; apply LinearMap.ext; intro z; simp
    map_smul' := by intro c x; apply LinearMap.ext; intro z; simp }
  map_add' := by intro f g; apply LinearMap.ext; intro x; apply LinearMap.ext; intro y; rfl
  map_smul' := by intro c f; apply LinearMap.ext; intro x; apply LinearMap.ext; intro y; rfl

theorem twist_pair (s : N → K) (p q : (N → K) →ₗ[K] K) :
    twistSecond s (tensorPair p q) = tensorPair p (q.comp (signVector s)) := by
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  rfl

theorem twist_symmetric_edge (s : N → K) (u v : N) (hs : s u = -s v) :
    twistSecond s (symmetricEdge (K := K) u v) = s v • wedge u v := by
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  change x u * (s v * y v) + x v * (s u * y u) =
    s v * (x u * y v - x v * y u)
  rw [hs]
  ring

theorem twist_mem_dictionary {I : Type*} (s : N → K)
    (p q : I → (N → K) →ₗ[K] K) {f : Bilinear K (N → K)}
    (hf : f ∈ Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    twistSecond s f ∈ Submodule.span K
      (Set.range fun i => tensorPair (p i) ((q i).comp (signVector s))) := by
  let S := Submodule.span K (Set.range fun i => tensorPair (p i) ((q i).comp (signVector s)))
  have hh : Submodule.span K (Set.range fun i => tensorPair (p i) (q i)) ≤
      S.comap (twistSecond s) := by
    apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    change twistSecond s (tensorPair (p i) (q i)) ∈ S
    rw [twist_pair]
    exact Submodule.subset_span ⟨i,rfl⟩
  exact hh hf

/-- Zero factors do not affect a dictionary span. -/
theorem dictionary_nonzero_span {I : Type*} (p q : I → (N → K) →ₗ[K] K) :
    Submodule.span K (Set.range fun i => tensorPair (p i) (q i)) =
    Submodule.span K (Set.range fun i : {i // p i ≠ 0 ∧ q i ≠ 0} =>
      tensorPair (p i.1) (q i.1)) := by
  classical
  apply le_antisymm
  · apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    by_cases h : p i ≠ 0 ∧ q i ≠ 0
    · exact Submodule.subset_span ⟨⟨i,h⟩,rfl⟩
    · have hzero : tensorPair (p i) (q i) = 0 := by
        apply LinearMap.ext
        intro x
        apply LinearMap.ext
        intro y
        change p i x * q i y = 0
        by_cases hp : p i = 0
        · rw [hp]
          simp
        · have hq : q i = 0 := by by_contra hq; exact h ⟨hp,hq⟩
          rw [hq]
          simp
      change tensorPair (p i) (q i) ∈ _
      rw [hzero]
      exact Submodule.zero_mem _
  · apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    exact Submodule.subset_span ⟨i.1,rfl⟩

theorem graph_component_lower_bound_all [Infinite K] [Fintype N] [LinearOrder N]
    [Fintype E] {I : Type*} [Fintype I]
    (l r : E → N) (hor : ∀ e, l e < r e)
    (hinj : Function.Injective (fun e => (l e,r e)))
    (p q : I → (N → K) →ₗ[K] K) (h2 : (2 : K) ≠ 0)
    (hspan : edgeSpace (K := K) l r ≤
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    Fintype.card E + (Fintype.card N - Nat.card (Components l r)) ≤ Fintype.card I := by
  classical
  let J := {i : I // p i ≠ 0 ∧ q i ≠ 0}
  have hh : edgeSpace (K := K) l r ≤
      Submodule.span K (Set.range fun i : J => tensorPair (p i.1) (q i.1)) := by
    rw [← dictionary_nonzero_span p q]
    exact hspan
  have hb := graph_component_lower_bound l r hor hinj
    (fun i : J => p i.1) (fun i : J => q i.1)
    (fun i => i.2.1) (fun i => i.2.2) h2 hh
  exact hb.trans (Fintype.card_le_of_injective Subtype.val Subtype.val_injective)

/-- Ordinary dictionary lower bound for bipartite symmetric edge spaces. -/
theorem symmetric_graph_lower_bound [Infinite K] [Fintype N] [LinearOrder N]
    [Fintype E] {I : Type*} [Fintype I]
    (l r : E → N) (hor : ∀ e, l e < r e)
    (hinj : Function.Injective (fun e => (l e,r e)))
    (s : N → K) (hs : ∀ v, s v * s v = 1)
    (hb : ∀ e, s (l e) = -s (r e))
    (p q : I → (N → K) →ₗ[K] K) (h2 : (2 : K) ≠ 0)
    (hspan : symmetricEdgeSpace (K := K) l r ≤
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    Fintype.card E + (Fintype.card N - Nat.card (Components l r)) ≤ Fintype.card I := by
  apply graph_component_lower_bound_all l r hor hinj p
    (fun i => (q i).comp (signVector s)) h2
  apply Submodule.span_le.2
  rintro _ ⟨e,rfl⟩
  have hh := twist_mem_dictionary s p q (hspan (Submodule.subset_span ⟨e,rfl⟩))
  change twistSecond s (symmetricEdge (l e) (r e)) ∈ _ at hh
  rw [twist_symmetric_edge s (l e) (r e) (hb e)] at hh
  have hm := Submodule.smul_mem _ (s (r e)) hh
  rw [smul_smul, hs, one_smul] at hm
  exact hm

def signedDiagonal (s : N → K) :
    ((N → K) →ₗ[K] K) →ₗ[K] Bilinear K (N → K) :=
  (twistSecond s).comp diagonalMap

theorem square_pair_sum (s : N → K) (u v : N) (hs : s u = -s v)
    (hv : s v * s v = 1) :
    tensorPair (plusFactor (K := K) u v) (plusFactor u v) +
      tensorPair (minusFactor u v) (minusFactor u v) =
      (2 * s v) • signedDiagonal s (incidence u v) := by
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  change (x u+x v)*(y u+y v)+(x u-x v)*(y u-y v) =
    (2*s v)*(x v*(s v*y v)-x u*(s u*y u))
  rw [hs]
  calc
    _ = 2*(x u*y u+x v*y v) := by ring
    _ = 2*(s v*s v)*(x u*y u+x v*y v) := by rw [hv, mul_one]
    _ = _ := by ring

theorem symmetric_edge_from_square (s : N → K) (u v : N)
    (hs : s u = -s v) (hv : s v * s v = 1) :
    symmetricEdge (K := K) u v =
      tensorPair (plusFactor u v) (plusFactor u v) +
        (-s v) • signedDiagonal s (incidence u v) := by
  apply LinearMap.ext
  intro x
  apply LinearMap.ext
  intro y
  change x u*y v+x v*y u =
    (x u+x v)*(y u+y v)+(-s v)*(x v*(s v*y v)-x u*(s u*y u))
  rw [hs]
  calc
    _ = (x u+x v)*(y u+y v) - (s v*s v)*(x u*y u+x v*y v) := by rw [hv,one_mul]; ring
    _ = _ := by ring

/-- Square-only construction using any independent spanning edge-incidence family. -/
theorem square_dictionary_upper_of_basis {J : Type*}
    (l r : E → N) (j : J → E)
    (s : N → K) (hs : ∀ v, s v * s v = 1)
    (hb : ∀ e, s (l e) = -s (r e))
    (hspan : Submodule.span K (Set.range fun i => incidence (K := K) (l (j i)) (r (j i))) =
      incidenceSpace (K := K) l r)
    (h2 : (2 : K) ≠ 0) :
    ∃ p : E ⊕ J → (N → K) →ₗ[K] K,
      symmetricEdgeSpace (K := K) l r ≤
        Submodule.span K (Set.range fun i => tensorPair (p i) (p i)) := by
  let p : E ⊕ J → (N → K) →ₗ[K] K := Sum.elim
    (fun e => plusFactor (l e) (r e))
    (fun i => minusFactor (l (j i)) (r (j i)))
  refine ⟨p,?_⟩
  let S := Submodule.span K (Set.range fun i => tensorPair (p i) (p i))
  have hplus (e : E) : tensorPair (plusFactor (K := K) (l e) (r e))
      (plusFactor (l e) (r e)) ∈ S := Submodule.subset_span ⟨Sum.inl e,rfl⟩
  have hminus (i : J) : tensorPair (minusFactor (K := K) (l (j i)) (r (j i)))
      (minusFactor (l (j i)) (r (j i))) ∈ S := Submodule.subset_span ⟨Sum.inr i,rfl⟩
  have hdiag : incidenceSpace (K := K) l r ≤ S.comap (signedDiagonal s) := by
    rw [← hspan]
    apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    change signedDiagonal s (incidence (l (j i)) (r (j i))) ∈ S
    have hh := S.add_mem (hplus (j i)) (hminus i)
    rw [square_pair_sum s _ _ (hb (j i)) (hs (r (j i)))] at hh
    have hne : s (r (j i)) ≠ 0 := by intro h; have hz := hs (r (j i)); rw [h,zero_mul] at hz; exact zero_ne_one hz
    have hc : 2 * s (r (j i)) ≠ 0 := mul_ne_zero h2 hne
    have hm := S.smul_mem (2*s (r (j i)))⁻¹ hh
    rw [smul_smul, inv_mul_cancel₀ hc, one_smul] at hm
    exact hm
  apply Submodule.span_le.2
  rintro _ ⟨e,rfl⟩
  change symmetricEdge (K := K) (l e) (r e) ∈ S
  rw [symmetric_edge_from_square s _ _ (hb e) (hs (r e))]
  exact S.add_mem (hplus e) (S.smul_mem _ (hdiag (Submodule.subset_span ⟨e,rfl⟩)))

theorem symmetric_graph_upper_bound [Fintype N] [Fintype E]
    (l r : E → N) (s : N → K) (hs : ∀ v, s v * s v = 1)
    (hb : ∀ e, s (l e) = -s (r e)) (h2 : (2 : K) ≠ 0) :
    ∃ p : Fin (Fintype.card E + (Fintype.card N - Nat.card (Components l r))) →
        (N → K) →ₗ[K] K,
      symmetricEdgeSpace (K := K) l r ≤
        Submodule.span K (Set.range fun i => tensorPair (p i) (p i)) := by
  classical
  obtain ⟨J,j,hj,hspan,hi⟩ := exists_linearIndependent' K (fun e => incidence (K := K) (l e) (r e))
  let _ : Finite J := Finite.of_injective j hj
  let _ : Fintype J := Fintype.ofFinite J
  have hspan' : Submodule.span K (Set.range fun i => incidence (K := K) (l (j i)) (r (j i))) =
      incidenceSpace (K := K) l r := hspan
  have hcard : Fintype.card J = Fintype.card N - Nat.card (Components l r) := by
    rw [← finrank_span_eq_card hi, hspan]
    exact incidence_dimension (K := K) l r
  obtain ⟨p,hp⟩ := square_dictionary_upper_of_basis l r j s hs hb hspan' h2
  let equiv : Fin (Fintype.card E + (Fintype.card N - Nat.card (Components l r))) ≃ E ⊕ J :=
    (Fintype.equivFinOfCardEq (by rw [Fintype.card_sum,hcard])).symm
  refine ⟨p ∘ equiv,?_⟩
  have he : Set.range (fun i => tensorPair ((p ∘ equiv) i) ((p ∘ equiv) i)) =
      Set.range (fun i => tensorPair (p i) (p i)) := by
    ext x
    constructor
    · rintro ⟨i,rfl⟩
      exact ⟨equiv i,rfl⟩
    · rintro ⟨i,rfl⟩
      exact ⟨equiv.symm i,by simp⟩
  rw [he]
  exact hp

/-- A Boolean bipartition always supplies valid signs. -/
theorem bipartition_signs (color : N → Bool) (l r : E → N)
    (h : ∀ e, color (l e) ≠ color (r e)) :
    ∃ s : N → K, (∀ v, s v*s v=1) ∧ ∀ e, s (l e) = -s (r e) := by
  refine ⟨fun v => if color v then 1 else -1,?_,?_⟩
  · intro v
    cases hv : color v <;> simp [hv]
  · intro e
    have he := h e
    cases hl : color (l e) <;> cases hr : color (r e) <;> simp_all

#print axioms twist_pair
#print axioms twist_symmetric_edge
#print axioms dictionary_nonzero_span
#print axioms graph_component_lower_bound_all
#print axioms symmetric_graph_lower_bound
#print axioms square_pair_sum
#print axioms symmetric_edge_from_square
#print axioms square_dictionary_upper_of_basis
#print axioms symmetric_graph_upper_bound
#print axioms bipartition_signs

end AlternatingContraction.Graph

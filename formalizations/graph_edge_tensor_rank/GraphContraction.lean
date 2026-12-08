import GenericContraction

open Module
open scoped BigOperators

namespace AlternatingContraction.Graph

variable {K N E I : Type*} [Field K] [Fintype N] [LinearOrder N]
  [Fintype E] [Fintype I]

def coord (i : N) : (N → K) →ₗ[K] K := LinearMap.proj i

def wedge (i j : N) : Bilinear K (N → K) :=
  tensorPair (coord i) (coord j) - tensorPair (coord j) (coord i)

omit [Fintype N] [LinearOrder N] in
theorem wedge_apply (i j : N) (x y : N → K) :
    wedge (K := K) i j x y = x i * y j - x j * y i := rfl

def incidence (i j : N) : (N → K) →ₗ[K] K :=
  coord j - coord i

def edgeSpace (l r : E → N) : Submodule K (Bilinear K (N → K)) :=
  Submodule.span K (Set.range fun e => wedge (l e) (r e))

def incidenceSpace (l r : E → N) : Submodule K ((N → K) →ₗ[K] K) :=
  Submodule.span K (Set.range fun e => incidence (l e) (r e))

omit [Fintype N] [Fintype E] in
/-- The oriented edges of a simple graph are independent as skew bilinear forms. -/
theorem edge_independent (l r : E → N) (hor : ∀ e, l e < r e)
    (hinj : Function.Injective (fun e => (l e, r e))) :
    LinearIndependent K (fun e => wedge (K := K) (l e) (r e)) := by
  classical
  have he (i j : E) :
      wedge (K := K) (l j) (r j) (Pi.single (l i) (1 : K))
        (Pi.single (r i) (1 : K)) = if j = i then 1 else 0 := by
    by_cases hji : j = i
    · subst j
      have hn : l i ≠ r i := ne_of_lt (hor i)
      have hn' : r i ≠ l i := hn.symm
      simp [wedge_apply, hn, hn']
    · have hnot : ¬ (l j = l i ∧ r j = r i) := by
        rintro ⟨hl, hr⟩
        exact hji (hinj (Prod.ext hl hr))
      have hswap : ¬ (l j = r i ∧ r j = l i) := by
        rintro ⟨hl, hr⟩
        have h := hor j
        rw [hl, hr] at h
        exact (lt_asymm (hor i) h)
      have h0 : (Pi.single (l i) (1 : K) : N → K) (l j) *
          (Pi.single (r i) (1 : K) : N → K) (r j) = 0 := by
        by_cases hl : l j = l i
        · have hr : r j ≠ r i := fun h => hnot ⟨hl, h⟩
          simp [hl, hr]
        · simp [hl]
      have h1 : (Pi.single (l i) (1 : K) : N → K) (r j) *
          (Pi.single (r i) (1 : K) : N → K) (l j) = 0 := by
        by_cases hl : l j = r i
        · have hr : r j ≠ l i := fun h => hswap ⟨hl, h⟩
          simp [hl, hr]
        · simp [hl]
      rw [wedge_apply, h0, h1, sub_zero, if_neg hji]
  let ev : Bilinear K (N → K) →ₗ[K] (E → K) := LinearMap.pi fun i => {
    toFun := fun f => f (Pi.single (l i) (1 : K)) (Pi.single (r i) (1 : K))
    map_add' := by intro f g; rfl
    map_smul' := by intro a f; rfl }
  apply LinearIndependent.of_comp ev
  have h : (ev ∘ fun e => wedge (K := K) (l e) (r e)) =
      fun e => (Pi.single e (1 : K) : E → K) := by
    funext j i
    change wedge (K := K) (l j) (r j) (Pi.single (l i) (1 : K))
      (Pi.single (r i) (1 : K)) = _
    rw [he i j]
    simp [Pi.single_apply, eq_comm]
  rw [h]
  exact Pi.linearIndependent_single_one E K

omit [Fintype N] in
theorem edge_space_dimension (l r : E → N) (hor : ∀ e, l e < r e)
    (hinj : Function.Injective (fun e => (l e, r e))) :
    finrank K (edgeSpace (K := K) l r) = Fintype.card E :=
  finrank_span_eq_card (edge_independent l r hor hinj)

omit [Fintype N] [LinearOrder N] [Fintype E] in
/-- The graph contraction at the constant-one vector is its incidence span. -/
theorem contraction_is_incidence (l r : E → N) :
    (edgeSpace (K := K) l r).map (contraction (fun _ : N => (1 : K))) =
      incidenceSpace (K := K) l r := by
  unfold edgeSpace incidenceSpace
  rw [Submodule.map_span, ← Set.range_comp]
  have h : (contraction (fun _ : N => (1 : K)) ∘
      fun e => wedge (K := K) (l e) (r e)) = fun e => incidence (K := K) (l e) (r e) := by
    funext e
    apply LinearMap.ext
    intro x
    change (wedge (K := K) (l e) (r e)) (fun _ => 1) x = _
    rw [wedge_apply]
    change 1 * x (r e) - 1 * x (l e) = x (r e) - x (l e)
    simp
  rw [h]

omit [Fintype N] [LinearOrder N] [Fintype E] in
theorem edge_space_skew (l r : E → N) :
    ∀ f ∈ edgeSpace (K := K) l r, ∀ x y, f x y = -f y x := by
  intro f hf
  let A : Submodule K (Bilinear K (N → K)) :=
    LinearMap.ker (LinearMap.id + {
      toFun := fun g => g.flip
      map_add' := by intro a b; rfl
      map_smul' := by intro a b; rfl } : Bilinear K (N → K) →ₗ[K] Bilinear K (N → K))
  have hs : edgeSpace (K := K) l r ≤ A := by
    apply Submodule.span_le.2
    rintro _ ⟨e, rfl⟩
    change wedge (K := K) (l e) (r e) + (wedge (K := K) (l e) (r e)).flip = 0
    apply LinearMap.ext
    intro x
    apply LinearMap.ext
    intro y
    change wedge (K := K) (l e) (r e) x y + wedge (K := K) (l e) (r e) y x = 0
    rw [wedge_apply, wedge_apply]
    ring
  have ha := hs hf
  change f + f.flip = 0 at ha
  intro x y
  have hh := congrArg (fun g : Bilinear K (N → K) => g x y) ha
  change f x y + f y x = 0 at hh
  exact eq_neg_of_add_eq_zero_left hh

/-- Certified graph lower bound in terms of its oriented incidence span.
The ordinary finite-graph identity dim incidenceSpace = |V|-components
and the matching explicit upper construction are separate combinatorial steps. -/
theorem graph_dictionary_lower_bound [Infinite K]
    (l r : E → N) (hor : ∀ e, l e < r e)
    (hinj : Function.Injective (fun e => (l e, r e)))
    (p q : I → (N → K) →ₗ[K] K) (hp : ∀ i, p i ≠ 0) (hq : ∀ i, q i ≠ 0)
    (h2 : (2 : K) ≠ 0)
    (hspan : edgeSpace (K := K) l r ≤
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    Fintype.card E + finrank K (incidenceSpace (K := K) l r) ≤ Fintype.card I := by
  have h := contraction_rank_bound p q hp hq h2 (edgeSpace l r)
    (edge_space_skew l r) hspan (fun _ => 1)
  rwa [edge_space_dimension l r hor hinj, contraction_is_incidence l r] at h

#print axioms edge_independent
#print axioms edge_space_dimension
#print axioms contraction_is_incidence
#print axioms edge_space_skew
#print axioms graph_dictionary_lower_bound

end AlternatingContraction.Graph


import GraphContraction
import Mathlib.Logic.Relation
import Mathlib.Logic.Equiv.Set

open Module
open scoped BigOperators

namespace AlternatingContraction.Graph

variable {K N E : Type*} [Field K]

/-- Components of an undirected graph given by an oriented edge list.
The equivalence closure is precisely the relation of being joined by a walk. -/
def edgeRelation (l r : E → N) (u v : N) : Prop :=
  ∃ e, l e = u ∧ r e = v

def componentSetoid (l r : E → N) : Setoid N :=
  Relation.EqvGen.setoid (edgeRelation l r)

abbrev Components (l r : E → N) := Quotient (componentSetoid l r)

def component (l r : E → N) (v : N) : Components l r := Quotient.mk _ v

noncomputable def root (l r : E → N) (v : N) : N :=
  Quotient.out (component l r v)

theorem root_component (l r : E → N) (v : N) :
    component l r (root l r v) = component l r v :=
  Quotient.out_eq _

theorem root_root (l r : E → N) (v : N) :
    root l r (root l r v) = root l r v := by
  exact congrArg Quotient.out (root_component l r v)

theorem same_component_incidence (l r : E → N) {u v : N}
    (h : Relation.EqvGen (edgeRelation l r) u v) :
    incidence (K := K) u v ∈ incidenceSpace (K := K) l r := by
  induction h with
  | rel u v h =>
    obtain ⟨e, rfl, rfl⟩ := h
    exact Submodule.subset_span ⟨e, rfl⟩
  | refl u =>
    change coord u - coord u ∈ _
    rw [sub_self]
    exact Submodule.zero_mem _
  | symm u v _ ih =>
    change coord u - coord v ∈ _
    change coord v - coord u ∈ _ at ih
    rw [← neg_sub]
    exact Submodule.neg_mem _ ih
  | trans u v w _ _ ih₁ ih₂ =>
    have he : incidence (K := K) u w =
        incidence u v + incidence v w := by
      unfold incidence
      abel
    rw [he]
    exact Submodule.add_mem _ ih₁ ih₂

theorem root_incidence_mem (l r : E → N) (v : N) :
    incidence (K := K) (root l r v) v ∈ incidenceSpace (K := K) l r := by
  apply same_component_incidence l r
  exact Quotient.exact (root_component l r v)

abbrev Nonroot (l r : E → N) := {v : N // root l r v ≠ v}

theorem incidence_basis_span (l r : E → N) :
    Submodule.span K (Set.range (fun v : Nonroot l r =>
      incidence (K := K) (root l r v.1) v.1)) = incidenceSpace (K := K) l r := by
  classical
  let W := Submodule.span K (Set.range (fun v : Nonroot l r =>
      incidence (K := K) (root l r v.1) v.1))
  have hall (v : N) : incidence (K := K) (root l r v) v ∈ W := by
    by_cases h : root l r v = v
    · change coord v - coord (root l r v) ∈ _
      rw [h, sub_self]
      exact Submodule.zero_mem _
    · exact Submodule.subset_span ⟨⟨v,h⟩, rfl⟩
  apply le_antisymm
  · apply Submodule.span_le.2
    rintro _ ⟨v,rfl⟩
    exact root_incidence_mem l r v.1
  · apply Submodule.span_le.2
    rintro _ ⟨e,rfl⟩
    have hc : component l r (l e) = component l r (r e) :=
      Quotient.sound (Relation.EqvGen.rel _ _ ⟨e,rfl,rfl⟩)
    have hr : root l r (l e) = root l r (r e) := congrArg Quotient.out hc
    have h : incidence (K := K) (l e) (r e) =
        incidence (root l r (r e)) (r e) -
        incidence (root l r (l e)) (l e) := by
      unfold incidence
      rw [hr]
      abel
    change incidence (K := K) (l e) (r e) ∈ W
    rw [h]
    exact Submodule.sub_mem W (hall _) (hall _)

theorem incidence_basis_independent (l r : E → N) :
    LinearIndependent K (fun v : Nonroot l r =>
      incidence (K := K) (root l r v.1) v.1) := by
  classical
  let ev : ((N → K) →ₗ[K] K) →ₗ[K] (Nonroot l r → K) :=
    LinearMap.pi fun u => Module.Dual.eval K (N → K) (Pi.single u.1 (1 : K))
  apply LinearIndependent.of_comp ev
  have he : (ev ∘ fun v : Nonroot l r =>
      incidence (K := K) (root l r v.1) v.1) =
      fun v : Nonroot l r => (Pi.single v (1 : K) : Nonroot l r → K) := by
    funext v u
    have hne : root l r v.1 ≠ u.1 := by
      intro h
      have hh := root_root l r v.1
      rw [h] at hh
      exact u.property hh
    change (Pi.single u.1 (1 : K) : N → K) v.1 -
      (Pi.single u.1 (1 : K) : N → K) (root l r v.1) = _
    simp [hne, Pi.single_apply, Subtype.ext_iff, eq_comm]
  rw [he]
  exact Pi.linearIndependent_single_one _ K

noncomputable def rootEquiv (l r : E → N) :
    Components l r ≃ {v : N // root l r v = v} where
  toFun c := ⟨Quotient.out c, by
    unfold root component
    rw [Quotient.out_eq]⟩
  invFun v := component l r v.1
  left_inv c := Quotient.out_eq _
  right_inv v := Subtype.ext v.property

/-- The incidence rank identity, valid in every field and including isolates. -/
theorem incidence_dimension [Fintype N] (l r : E → N) :
    finrank K (incidenceSpace (K := K) l r) =
      Fintype.card N - Nat.card (Components l r) := by
  classical
  let _ : Fintype (Components l r) := Fintype.ofFinite _
  rw [← incidence_basis_span l r, finrank_span_eq_card (incidence_basis_independent l r)]
  have he : Fintype.card {v : N // root l r v = v} = Fintype.card (Components l r) :=
    Fintype.card_congr (rootEquiv l r).symm
  rw [Fintype.card_subtype_compl, he, Nat.card_eq_fintype_card]

/-- The component-count lower bound for simple graphs over infinite fields. -/
theorem graph_component_lower_bound [Infinite K] [Fintype N] [LinearOrder N]
    [Fintype E] {I : Type*} [Fintype I]
    (l r : E → N) (hor : ∀ e, l e < r e)
    (hinj : Function.Injective (fun e => (l e, r e)))
    (p q : I → (N → K) →ₗ[K] K) (hp : ∀ i, p i ≠ 0) (hq : ∀ i, q i ≠ 0)
    (h2 : (2 : K) ≠ 0)
    (hspan : edgeSpace (K := K) l r ≤
      Submodule.span K (Set.range fun i => tensorPair (p i) (q i))) :
    Fintype.card E + (Fintype.card N - Nat.card (Components l r)) ≤ Fintype.card I := by
  have h := graph_dictionary_lower_bound l r hor hinj p q hp hq h2 hspan
  rwa [incidence_dimension] at h

#print axioms same_component_incidence
#print axioms incidence_basis_span
#print axioms incidence_basis_independent
#print axioms incidence_dimension
#print axioms graph_component_lower_bound

end AlternatingContraction.Graph


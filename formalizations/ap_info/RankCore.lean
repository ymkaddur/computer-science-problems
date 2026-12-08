import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Entrywise incidence factorization for the disjointness matrix. -/
namespace APPrefixRank

open Finset
open scoped BigOperators

theorem signed_powerset {α K : Type*} [DecidableEq α] [Ring K] (s : Finset α) :
    (∑ t ∈ s.powerset, (-1 : K)^t.card) = if s = ∅ then 1 else 0 := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [Finset.sum_powerset_insert ha]
    have h : (∑ t ∈ s.powerset, (-1 : K)^(insert a t).card) =
        -(∑ t ∈ s.powerset, (-1 : K)^t.card) := by
      rw [← Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro t ht
      have hat : a ∉ t := fun h => ha ((Finset.mem_powerset.mp ht) h)
      rw [Finset.card_insert_of_notMem hat, pow_succ]
      simp
    rw [h, add_neg_cancel]
    simp

theorem disjoint_factor_entry {α K : Type*} [DecidableEq α] [Ring K]
    (G : Finset (Finset α))
    (hG : ∀ A ∈ G, ∀ S ⊆ A, S ∈ G)
    {A B : Finset α} (ha : A ∈ G) :
    (∑ S ∈ G, (if S ⊆ A ∧ S ⊆ B then (-1 : K)^S.card else 0)) =
      if A ∩ B = ∅ then 1 else 0 := by
  rw [← Finset.sum_filter]
  have h : G.filter (fun S => S ⊆ A ∧ S ⊆ B) = (A ∩ B).powerset := by
    ext S
    simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_inter_iff]
    constructor
    · exact fun ⟨_, hA, hB⟩ => ⟨hA,hB⟩
    · exact fun ⟨hA,hB⟩ => ⟨hG A ha S hA,hA,hB⟩
  rw [h, signed_powerset]

#print axioms signed_powerset
#print axioms disjoint_factor_entry

end APPrefixRank

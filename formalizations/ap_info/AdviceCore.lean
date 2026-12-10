import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card

namespace AdviceAcquisition
open Finset
open scoped BigOperators

/-- A target is identified either by a queried index on the all-default
transcript, or by the unique terminal guess for that advice class. -/
theorem advice_cover_bound {I A : Type*} [Fintype I] [Fintype A]
    [DecidableEq I] [DecidableEq A]
    (advice : I → A) (queries : A → Finset I) (fallback : A → I)
    (q : ℕ) (hq : ∀ a, (queries a).card ≤ q)
    (hcover : ∀ i, i ∈ queries (advice i) ∨ i = fallback (advice i)) :
    Fintype.card I ≤ Fintype.card A * (q+1) := by
  let sets : A → Finset I := fun a => insert (fallback a) (queries a)
  have hc : (Finset.univ : Finset I) ⊆ (Finset.univ : Finset A).biUnion sets := by
    intro i hi
    apply Finset.mem_biUnion.mpr
    refine ⟨advice i,Finset.mem_univ _,?_⟩
    change i ∈ insert (fallback (advice i)) (queries (advice i))
    rw [Finset.mem_insert]
    exact (hcover i).symm
  have hb : ∀ a : A, (sets a).card ≤ q+1 := by
    intro a
    exact (Finset.card_insert_le _ _).trans (Nat.add_le_add_right (hq a) 1)
  calc
    Fintype.card I = (Finset.univ : Finset I).card := (Finset.card_univ).symm
    _ ≤ ((Finset.univ : Finset A).biUnion sets).card := Finset.card_le_card hc
    _ ≤ ∑ a ∈ (Finset.univ : Finset A), (sets a).card := Finset.card_biUnion_le
    _ ≤ ∑ _a ∈ (Finset.univ : Finset A), (q+1) := Finset.sum_le_sum (fun a _ => hb a)
    _ = Fintype.card A * (q+1) := by simp

#print axioms advice_cover_bound
end AdviceAcquisition

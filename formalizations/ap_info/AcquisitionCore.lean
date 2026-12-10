import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.Field.Basic

/-! Exact transcript obstruction for adaptive coordinate acquisition.
The tree model permits arbitrary branching on an exact coordinate value. -/
namespace CoordinateAcquisition

inductive Tree (I V O : Type*) where
  | answer : O → Tree I V O
  | query : I → (V → Tree I V O) → Tree I V O

namespace Tree
variable {I V O : Type*}

def eval (x : I → V) : Tree I V O → O
  | answer o => o
  | query i next => eval x (next (x i))

def inspected [DecidableEq I] (x : I → V) : Tree I V O → Finset I
  | answer _ => ∅
  | query i next => insert i (inspected x (next (x i)))

theorem eval_eq_of_agree [DecidableEq I] (t : Tree I V O)
    (x y : I → V) (h : ∀ i∈t.inspected x, x i=y i) :
    t.eval x=t.eval y := by
  induction t with
  | answer o => rfl
  | query i next ih =>
    have he := h i (by simp [inspected])
    have hh : ∀ j∈(next (x i)).inspected x, x j=y j := by
      intro j hj
      exact h j (by simp [inspected,hj])
    have hi := ih (x i) hh
    simp only [eval]
    rw [← he]
    exact hi

/-- Every independently sensitive coordinate belongs to the actual query
transcript, without any restriction on local computation or branching. -/
theorem sensitive_subset [DecidableEq I] (t : Tree I V O)
    (P : (I → V) → Prop) (F : (I → V) → O)
    (correct : ∀ y, P y → t.eval y=F y)
    (x : I → V) (hx : P x) (S : Finset I)
    (hs : ∀ i∈S, ∃ y, P y ∧
        (∀ j, j≠i → x j=y j) ∧ F x≠F y) :
    S ⊆ t.inspected x := by
  intro i hi
  by_contra hn
  obtain ⟨y,hy,hagree,hne⟩ := hs i hi
  have he : t.eval x=t.eval y := eval_eq_of_agree t x y (fun j hj => hagree j (fun h => hn (h ▸ hj)))
  exact hne ((correct x hx).symm.trans (he.trans (correct y hy)))

theorem sensitive_card [DecidableEq I] (t : Tree I V O)
    (P : (I → V) → Prop) (F : (I → V) → O)
    (correct : ∀ y, P y → t.eval y=F y)
    (x : I → V) (hx : P x) (S : Finset I)
    (hs : ∀ i∈S, ∃ y, P y ∧
        (∀ j, j≠i → x j=y j) ∧ F x≠F y) :
    S.card≤(t.inspected x).card :=
  Finset.card_le_card (sensitive_subset t P F correct x hx S hs)

end Tree

section Minima
variable {H K : Type*} [LinearOrder K]

def MinHead (totals : H→K) (h : H) : Prop := ∀ j, totals h≤totals j

theorem excluded_head {l u r : H→K} {h h0 : H}
    (hl : ∀ j,l j≤r j) (hu : ∀ j,r j≤u j)
    (hbad : u h0<l h) : ¬ MinHead r h := by
  intro hh
  exact (not_lt_of_ge (hh h0)) ((hu h0).trans_lt (hbad.trans_le (hl h)))

theorem lower_one_changes_minima {r r' : H→K} {h j : H}
    (hne : j≠h) (_hj : MinHead r j) (hh : MinHead r h)
    (he : ∀ i,i≠h → r' i=r i) (hl : r' h<r h) :
    ¬ MinHead r' j := by
  intro hj'
  have ht := hj' h
  rw [he j hne] at ht
  exact (not_lt_of_ge (hh j)) (hl.trans_le' ht)

theorem raise_one_changes_minima {r r' : H→K} {h j : H}
    (hne : j≠h) (hj : MinHead r j)
    (he : ∀ i,i≠h → r' i=r i) (hl : r h<r' h) :
    ¬ MinHead r' h := by
  intro hh
  have ht := hh j
  rw [he j hne] at ht
  exact (not_lt_of_ge (ht.trans (hj h))) hl

end Minima

#print axioms Tree.eval_eq_of_agree
#print axioms Tree.sensitive_subset
#print axioms Tree.sensitive_card
#print axioms excluded_head
#print axioms lower_one_changes_minima
#print axioms raise_one_changes_minima

end CoordinateAcquisition

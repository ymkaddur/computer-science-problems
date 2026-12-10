import Init

/-!
# Finite search kernels for CSP-0019

This candidate contains the executable finite-selection steps used twice by the
constructor:

* choose the first represented successor from a finite orbit list; and
* test the four possible widths in increasing order.

It deliberately uses only `Init`.  The file was written while the inherited
shared compute lease was absent, so it is an explicit uncompiled candidate and
must not be counted as checked.
-/

namespace Scientific.Algebra.FiniteSearchKernels

universe u

/-- Scan a finite list and return its first entry satisfying a decidable
predicate.  The definition itself does not consume an existential proof. -/
def firstPassing {α : Type u} (predicate : α → Prop)
    [DecidablePred predicate] : List α → Option α
  | [] => none
  | value :: values =>
      if predicate value then some value else firstPassing predicate values

theorem firstPassing_sound {α : Type u} (predicate : α → Prop)
    [DecidablePred predicate] {values : List α} {value : α}
    (result : firstPassing predicate values = some value) :
    value ∈ values ∧ predicate value := by
  induction values with
  | nil =>
      simp [firstPassing] at result
  | cons head tail inductionHypothesis =>
      by_cases current : predicate head
      · simp [firstPassing, current] at result
        subst value
        exact ⟨by simp, current⟩
      · have tailResult : firstPassing predicate tail = some value := by
          simpa [firstPassing, current] using result
        obtain ⟨membership, passing⟩ := inductionHypothesis tailResult
        exact ⟨by simp [membership], passing⟩

theorem firstPassing_none {α : Type u} (predicate : α → Prop)
    [DecidablePred predicate] {values : List α}
    (result : firstPassing predicate values = none) :
    ∀ value, value ∈ values → ¬ predicate value := by
  induction values with
  | nil =>
      intro value membership
      cases membership
  | cons head tail inductionHypothesis =>
      by_cases current : predicate head
      · simp [firstPassing, current] at result
      · have tailResult : firstPassing predicate tail = none := by
          simpa [firstPassing, current] using result
        intro value membership
        simp only [List.mem_cons] at membership
        rcases membership with equality | tailMembership
        · subst value
          exact current
        · exact inductionHypothesis tailResult value tailMembership

/-- Constructively select a passing entry once a proof says that the finite
scan cannot return `none`.  The existential proof is used only to eliminate the
impossible `none` branch; the selected data come from `firstPassing`. -/
def choosePassing {α : Type u} (predicate : α → Prop)
    [DecidablePred predicate] (values : List α)
    (existsPassing : ∃ value, value ∈ values ∧ predicate value) :
    { value // value ∈ values ∧ predicate value } := by
  let selected := firstPassing predicate values
  cases selectedResult : selected with
  | none =>
      exact False.elim (by
        rcases existsPassing with ⟨value, membership, passing⟩
        have noneResult : firstPassing predicate values = none := by
          simpa [selected] using selectedResult
        exact (firstPassing_none predicate noneResult value membership) passing)
  | some value =>
      have someResult : firstPassing predicate values = some value := by
        simpa [selected] using selectedResult
      exact ⟨value, firstPassing_sound predicate someResult⟩

/-- The four-width selector used after the external `r` through `r+3` range
theorem has guaranteed that one of the four predicates is true. -/
def firstAccepted4 (accepted : Nat → Bool) (rank : Nat) : Option Nat :=
  if accepted rank = true then some rank
  else if accepted (rank + 1) = true then some (rank + 1)
  else if accepted (rank + 2) = true then some (rank + 2)
  else if accepted (rank + 3) = true then some (rank + 3)
  else none

/-- A successful four-width search records exactly which earlier predicates
failed.  This is the finite Boolean kernel behind the minimum-width proof. -/
theorem firstAccepted4_cases (accepted : Nat → Bool) (rank width : Nat)
    (result : firstAccepted4 accepted rank = some width) :
    (width = rank ∧ accepted rank = true) ∨
    (width = rank + 1 ∧ accepted rank = false ∧
      accepted (rank + 1) = true) ∨
    (width = rank + 2 ∧ accepted rank = false ∧
      accepted (rank + 1) = false ∧ accepted (rank + 2) = true) ∨
    (width = rank + 3 ∧ accepted rank = false ∧
      accepted (rank + 1) = false ∧ accepted (rank + 2) = false ∧
      accepted (rank + 3) = true) := by
  cases h0 : accepted rank <;>
  cases h1 : accepted (rank + 1) <;>
  cases h2 : accepted (rank + 2) <;>
  cases h3 : accepted (rank + 3) <;>
  simp [firstAccepted4, h0, h1, h2, h3] at result ⊢

end Scientific.Algebra.FiniteSearchKernels

#print axioms Scientific.Algebra.FiniteSearchKernels.firstAccepted4_cases

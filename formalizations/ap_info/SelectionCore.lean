import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.Linarith

/-! Exact robust max-over-heads ordering without forming pairwise scores.
A finite head maximum is represented by its elementary existential predicate. -/
namespace RobustSelection

def InBox {H : Type*} (l u c : H→ℚ) : Prop :=
  ∀ h, l h≤c h ∧ c h≤u h

def Dominates {H : Type*} (a b c : H→ℚ) : Prop :=
  ∀ h, ∃ g, b h-c h≤a g-c g

def StrictDominates {H : Type*} (a b c : H→ℚ) : Prop :=
  ∀ h, ∃ g, b h-c h<a g-c g

def corner {H : Type*} [DecidableEq H] (l u : H→ℚ) (h g : H) : ℚ :=
  if g=h then l g else u g

theorem corner_in_box {H : Type*} [DecidableEq H] {l u : H→ℚ}
    (hlu : ∀ g, l g≤u g) (h : H) : InBox l u (corner l u h) := by
  intro g
  by_cases hg:g=h
  · simp only [corner,hg,↓reduceIte]
    exact ⟨le_rfl,hlu h⟩
  · simp only [corner,hg,↓reduceIte]
    exact ⟨hlu g,le_rfl⟩

theorem corner_suffices {H : Type*} [DecidableEq H] {a b l u : H→ℚ}
    (hcorner : ∀ h, ∃ g, b h-corner l u h h≤a g-corner l u h g) :
    ∀ c, InBox l u c → Dominates a b c := by
  intro c hc h
  obtain ⟨g,hg⟩ := hcorner h
  refine ⟨g,?_⟩
  by_cases he:g=h
  · subst g
    simp only [corner] at hg
    linarith
  · simp only [corner,he,↓reduceIte] at hg
    have hl := (hc h).1
    have hu := (hc g).2
    linarith

theorem robust_box_iff {H : Type*} [DecidableEq H] {a b l u : H→ℚ}
    (hlu : ∀ g,l g≤u g) :
    (∀ c, InBox l u c → Dominates a b c) ↔
      (∀ h, ∃ g, b h-corner l u h h≤a g-corner l u h g) := by
  constructor
  · intro h h'
    exact h (corner l u h') (corner_in_box hlu h') h'
  · exact corner_suffices

theorem robust_strict_box_iff {H : Type*} [DecidableEq H] {a b l u : H→ℚ}
    (hlu : ∀ g,l g≤u g) :
    (∀ c, InBox l u c → StrictDominates a b c) ↔
      (∀ h, ∃ g, b h-corner l u h h<a g-corner l u h g) := by
  constructor
  · intro h h'
    exact h (corner l u h') (corner_in_box hlu h') h'
  · intro h c hc h'
    obtain ⟨g,hg⟩ := h h'
    refine ⟨g,?_⟩
    by_cases he:g=h'
    · subst g
      simp only [corner] at hg
      linarith
    · simp only [corner,he,↓reduceIte] at hg
      have hl := (hc h').1
      have hu := (hc g).2
      linarith

/-- Given an attained per-head outside maximum, testing it is equivalent
    to testing all outside columns, at every admissible offset. -/
theorem outside_envelope_iff {H B : Type*} (a : H→ℚ) (b : B→H→ℚ)
    (v : H→ℚ) (hv : ∀ h, ∀ j, b j h≤v h)
    (hatt : ∀ h, ∃ j, b j h=v h) (c : H→ℚ) :
    (∀ j, Dominates a (b j) c) ↔ Dominates a v c := by
  constructor
  · intro h i
    obtain ⟨j,hj⟩ := hatt i
    obtain ⟨g,hg⟩ := h j i
    exact ⟨g,by rw [← hj]; exact hg⟩
  · intro h j i
    obtain ⟨g,hg⟩ := h i
    exact ⟨g,by linarith only [hv i j,hg]⟩

#print axioms corner_in_box
#print axioms robust_box_iff
#print axioms robust_strict_box_iff
#print axioms outside_envelope_iff
end RobustSelection

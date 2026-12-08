import Mathlib.Data.List.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Logic.Equiv.Basic

namespace ContinuationInformation

variable {X A Y : Type*}

def wordObservation (F : A → X → X) (R : X → Y) (x : X) (w : List A) : Y :=
  R (w.foldl (fun u a => F a u) x)

def agreesThrough (F : A → X → X) (R : X → Y) (H : ℕ) (x y : X) : Prop :=
  ∀ w : List A, w.length ≤ H → wordObservation F R x w = wordObservation F R y w

/-- A one-step plateau of finite-horizon observation equivalences is permanent.
No regularity, algebraic or finiteness assumption on the input alphabet. -/
theorem observation_plateau (F : A → X → X) (R : X → Y) (H : ℕ)
    (step : ∀ x y, agreesThrough F R H x y → agreesThrough F R (H+1) x y)
    (x y : X) (h : agreesThrough F R H x y) :
    ∀ w : List A, wordObservation F R x w = wordObservation F R y w := by
  intro w
  induction w generalizing x y with
  | nil =>
      exact h [] (Nat.zero_le H)
  | cons a w ih =>
      have hs : agreesThrough F R H (F a x) (F a y) := by
        intro v hv
        have he := step x y h (a :: v) (Nat.succ_le_succ hv)
        exact he
      exact ih (F a x) (F a y) hs

/-- The reversible containment argument underlying maximal invariant covers. -/
theorem reversible_maximal_transport (g : X ≃ X) (C D E : Set X)
    (h1 : g '' C ⊆ D) (h2 : g.symm '' D ⊆ E)
    (maximal : C ⊆ E → E ⊆ C) :
    g '' C = D := by
  have hc : C ⊆ E := by
    intro x hx
    have hdx : g x ∈ D := h1 ⟨x, hx, rfl⟩
    exact h2 ⟨g x, hdx, g.symm_apply_apply x⟩
  apply Set.Subset.antisymm h1
  intro y hy
  have hsy : g.symm y ∈ E := h2 ⟨y, hy, rfl⟩
  exact ⟨g.symm y, maximal hc hsy, g.apply_symm_apply y⟩

end ContinuationInformation

#print axioms ContinuationInformation.observation_plateau
#print axioms ContinuationInformation.reversible_maximal_transport

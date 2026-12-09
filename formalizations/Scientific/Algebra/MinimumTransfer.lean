import Init

/-!
# Minimum-width decision-to-constructor transfer

The finite-chain argument first minimizes among represented compatible lifts and
then constructs a factor from the selected lift.  This file isolates the exact
logic needed to transfer feasibility and minimality between those two types of
witnesses.
-/

namespace Scientific.Algebra.MinimumTransfer

universe u

/-- Bidirectional witness transfer at every width. -/
structure WidthTransfer where
  Lift : Nat → Type u
  Factor : Nat → Type u
  factorToLift : {width : Nat} → Factor width → Lift width
  liftToFactor : {width : Nat} → Lift width → Factor width

/-- A least feasible lift and a constructor give a least-width factor. -/
theorem minimumFactor (system : WidthTransfer)
    (width : Nat) (selected : system.Lift width)
    (minimalLift : ∀ other, system.Lift other → width ≤ other) :
    ∃ _factor : system.Factor width,
      ∀ other, system.Factor other → width ≤ other := by
  refine ⟨system.liftToFactor selected, ?_⟩
  intro other factor
  exact minimalLift other (system.factorToLift factor)

/-- Feasibility at a fixed width is equivalent on the two witness sides. -/
theorem feasible_iff (system : WidthTransfer) (width : Nat) :
    Nonempty (system.Lift width) ↔ Nonempty (system.Factor width) := by
  constructor
  · intro h
    cases h with
    | intro lift => exact ⟨system.liftToFactor lift⟩
  · intro h
    cases h with
    | intro factor => exact ⟨system.factorToLift factor⟩

end Scientific.Algebra.MinimumTransfer

#print axioms Scientific.Algebra.MinimumTransfer.minimumFactor
#print axioms Scientific.Algebra.MinimumTransfer.feasible_iff

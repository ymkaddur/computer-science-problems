import Scientific.Algebra.FiniteSaturation
import Scientific.Algebra.MinimumTransfer

/-!
# Least-width construction through finite saturation

This module composes the two checked logical kernels used at the end of the
CSP-0019 algorithm.  A compatible lift initializes a represented saturation
state.  Finite saturation constructs a witness for that initial state, and the
witness is converted into a factor at the same width.  The bidirectional
factor/lift map then transfers least width.
-/

namespace Scientific.Algebra.MinimumSaturationConstructor

open Scientific.Algebra.FiniteSaturation
open Scientific.Algebra.MinimumTransfer

universe u

/-- Width-indexed saturation data and the two concrete witness maps. -/
structure SaturatedWidthSystem where
  Lift : Nat → Type u
  Factor : Nat → Type u
  saturation : Nat → SaturationSystem
  terminalDecidable : (width : Nat) →
    DecidablePred (saturation width).terminal
  initial : {width : Nat} → Lift width → (saturation width).State
  initialRepresented : {width : Nat} → (lift : Lift width) →
    (saturation width).represented (initial lift)
  witnessToFactor : {width : Nat} → (lift : Lift width) →
    (saturation width).Witness (initial lift) → Factor width
  factorToLift : {width : Nat} → Factor width → Lift width

/-- Run finite saturation for one represented compatible lift. -/
def constructedFactor (system : SaturatedWidthSystem)
    {width : Nat} (lift : system.Lift width) : system.Factor width := by
  letI : DecidablePred (system.saturation width).terminal :=
    system.terminalDecidable width
  exact system.witnessToFactor lift
    (construct (system.saturation width)
      (system.initial lift) (system.initialRepresented lift))

/-- The saturation constructor and finite-factor lift form a width transfer. -/
def widthTransfer (system : SaturatedWidthSystem) : WidthTransfer where
  Lift := system.Lift
  Factor := system.Factor
  factorToLift := system.factorToLift
  liftToFactor := fun {_width} lift => constructedFactor system lift

/-- A least represented compatible lift produces a least-width factor after
the complete finite saturation trace and witness pullback. -/
theorem minimumConstructedFactor (system : SaturatedWidthSystem)
    (width : Nat) (selected : system.Lift width)
    (minimalLift : ∀ other, system.Lift other → width ≤ other) :
    ∃ _factor : system.Factor width,
      ∀ other, system.Factor other → width ≤ other :=
  minimumFactor (widthTransfer system) width selected minimalLift

end Scientific.Algebra.MinimumSaturationConstructor

#print axioms Scientific.Algebra.MinimumSaturationConstructor.minimumConstructedFactor

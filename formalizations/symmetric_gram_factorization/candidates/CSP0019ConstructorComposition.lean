import symmetric_gram_factorization.candidates.FiniteOrbitSaturation
import symmetric_gram_factorization.candidates.PrimitiveTerminalSearch
import Scientific.Algebra.MinimumTransfer

/-!
# Logical composition of the concrete CSP-0019 constructor

This candidate connects a least accepted compatible lift, listed saturation,
terminal enumeration, pullback and direct factor verification.  The concrete
orbit, Beli, Smith and terminal arithmetic instantiate the fields below.

It is uncompiled source and must not be reported as a kernel receipt.
-/

namespace Scientific.Algebra.CSP0019ConstructorComposition

open Scientific.Algebra.MinimumTransfer
open Scientific.Algebra.FiniteOrbitSaturation

universe u

/-- Width-indexed concrete constructor data. -/
structure ConstructorData where
  Lift : Nat → Type u
  Factor : Nat → Type u
  validFactor : {width : Nat} → Factor width → Prop
  saturationData : (width : Nat) → ListedSaturationData
  initial : {width : Nat} → Lift width → (saturationData width).State
  initialRepresented : {width : Nat} → (lift : Lift width) →
    (saturationData width).represented (initial lift)
  witnessToFactor : {width : Nat} → (lift : Lift width) →
    (saturationData width).Witness (initial lift) → Factor width
  witnessToFactor_valid : {width : Nat} → (lift : Lift width) →
    (witness : (saturationData width).Witness (initial lift)) →
    validFactor (witnessToFactor lift witness)
  factorToLift : {width : Nat} → Factor width → Lift width

/-- Run the finite orbit saturation and pull its terminal witness back to the
selected compatible lift. -/
def constructFactor (data : ConstructorData)
    {width : Nat} (lift : data.Lift width) : data.Factor width :=
  data.witnessToFactor lift
    (constructFromOrbitList (data.saturationData width)
      (data.initial lift) (data.initialRepresented lift))

theorem constructFactor_valid (data : ConstructorData)
    {width : Nat} (lift : data.Lift width) :
    data.validFactor (constructFactor data lift) :=
  data.witnessToFactor_valid lift _

/-- A least accepted lift yields a directly verified least-width factor. -/
theorem minimumVerifiedFactor (data : ConstructorData)
    (width : Nat) (selected : data.Lift width)
    (minimalLift : ∀ other, data.Lift other → width ≤ other) :
    ∃ factor : data.Factor width,
      data.validFactor factor ∧
      ∀ other, data.Factor other → width ≤ other := by
  refine ⟨constructFactor data selected, constructFactor_valid data selected, ?_⟩
  intro other factor
  exact minimalLift other (data.factorToLift factor)

end Scientific.Algebra.CSP0019ConstructorComposition

#print axioms Scientific.Algebra.CSP0019ConstructorComposition.constructFactor_valid
#print axioms Scientific.Algebra.CSP0019ConstructorComposition.minimumVerifiedFactor

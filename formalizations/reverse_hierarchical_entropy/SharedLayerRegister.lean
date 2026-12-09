import Init

/-!
# Shared accumulator/success register for a reverse-hierarchy layer

At the start of a layer, let `base = N * a` be the integer representation of
the previously rounded accumulator and let `s` be the number of successful
completed trials in the current layer.  The machine stores only

`register = base + s`.

It never stores `a` and `s` separately.  This removes one factor equal to the
accumulator-grid cardinality from the layer state count.
-/

namespace ReverseHierarchicalEntropy

/-- Number of successful bits in a finite completed-trial word. -/
def successCount : List Bool → Nat
  | [] => 0
  | bit :: bits => (if bit then 1 else 0) + successCount bits

/-- Update the shared integer register through a completed-trial word. -/
def registerAfter : Nat → List Bool → Nat
  | base, [] => base
  | base, bit :: bits => registerAfter (if bit then base + 1 else base) bits

theorem registerAfter_eq (base : Nat) :
    ∀ bits, registerAfter base bits = base + successCount bits := by
  intro bits
  induction bits generalizing base with
  | nil => rfl
  | cons bit bits ih =>
      cases bit
      · simpa [registerAfter, successCount] using ih base
      · simpa [registerAfter, successCount, Nat.add_assoc,
          Nat.add_comm 1 base] using ih (base + 1)

/-- Literal upper allocation formula using one shared register.  The factor
`registerValues` is normally `(layer+1)*trialCount+1`; `localStates` is one
selection state plus all parent/accepted-count/child-count collection states.
-/
def sharedLayerStateCount
    (trialCount registerValues localStates : Nat) : Nat :=
  trialCount * registerValues * localStates

theorem sharedLayerStateCount_formula
    (trialCount registerValues localStates : Nat) :
    sharedLayerStateCount trialCount registerValues localStates =
      trialCount * registerValues * localStates := rfl

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.registerAfter_eq
#print axioms ReverseHierarchicalEntropy.sharedLayerStateCount_formula

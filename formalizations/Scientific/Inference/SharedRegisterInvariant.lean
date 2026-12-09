import Init.Omega
import Init.Data.Nat.Dvd

/-!
# Shared-register bounds for a finite hierarchical layer

This Init-only module isolates the arithmetic invariant consumed by a concrete
finite-state hierarchy implementation.  A layer with `trials` planned trials
stores

`register = trials * accumulator + successes`.

If the incoming accumulator is at most the layer index and the success count is
at most `trials`, then the register is strictly below
`(layer + 1) * trials + 1`.  The same bound remains true after the final bit of
any still-active trial.  A second theorem handles exact initialization of the
next layer when its trial count is a multiple of the previous grid
denominator.

The statements do not depend on probability, entropy, or Mathlib.
-/

namespace Scientific.Inference.SharedRegisterInvariant

def registerBound (layer trials : Nat) : Nat :=
  (layer + 1) * trials + 1

def bitValue (bit : Bool) : Nat :=
  if bit then 1 else 0

theorem bitValue_le_one (bit : Bool) : bitValue bit ≤ 1 := by
  cases bit <;> simp [bitValue]

/-- The literal register allocation contains every mathematically valid value,
including the value after the final success of the layer. -/
theorem register_lt_bound
    (layer trials accumulator successes : Nat)
    (haccumulator : accumulator ≤ layer)
    (hsuccesses : successes ≤ trials) :
    trials * accumulator + successes < registerBound layer trials := by
  have hmul : trials * accumulator ≤ trials * layer :=
    Nat.mul_le_mul_left trials haccumulator
  calc
    trials * accumulator + successes ≤ trials * layer + trials :=
      Nat.add_le_add hmul hsuccesses
    _ = trials * (layer + 1) := by
      simp [Nat.mul_add]
    _ = (layer + 1) * trials := Nat.mul_comm _ _
    _ < registerBound layer trials := by
      exact Nat.lt_succ_self _

/-- Before the last trial, adding its output bit still cannot wrap the finite
register. -/
theorem register_after_bit_lt_bound
    (layer trials accumulator completed successes : Nat) (bit : Bool)
    (haccumulator : accumulator ≤ layer)
    (hcompleted : completed < trials)
    (hsuccesses : successes ≤ completed) :
    trials * accumulator + successes + bitValue bit <
      registerBound layer trials := by
  have hbit := bitValue_le_one bit
  have hsuccesses' : successes + bitValue bit ≤ trials := by
    omega
  simpa [Nat.add_assoc] using
    register_lt_bound layer trials accumulator (successes + bitValue bit)
      haccumulator hsuccesses'

/-- Exact change of grid: if `nextTrials = denominator * scale`, the next
register represents the same accumulator index without truncation. -/
theorem next_register_eq
    (denominator scale accumulatorIndex : Nat)
    (hdenominator : 0 < denominator) :
    (denominator * scale) * accumulatorIndex / denominator =
      scale * accumulatorIndex := by
  calc
    (denominator * scale) * accumulatorIndex / denominator =
        denominator * (scale * accumulatorIndex) / denominator := by
      congr 1
      simp [Nat.mul_assoc]
    _ = scale * accumulatorIndex := by
      exact Nat.mul_div_right _ hdenominator

/-- The exact next-layer conversion also lies inside its literal finite
register allocation. -/
theorem next_register_lt_bound
    (nextLayer denominator scale accumulatorIndex : Nat)
    (hdenominator : 0 < denominator)
    (haccumulator : accumulatorIndex ≤ nextLayer * denominator) :
    (denominator * scale) * accumulatorIndex / denominator <
      registerBound nextLayer (denominator * scale) := by
  rw [next_register_eq denominator scale accumulatorIndex hdenominator]
  have hmul : scale * accumulatorIndex ≤
      scale * (nextLayer * denominator) :=
    Nat.mul_le_mul_left scale haccumulator
  have hmul' : scale * accumulatorIndex ≤
      nextLayer * (denominator * scale) := by
    calc
      scale * accumulatorIndex ≤ scale * (nextLayer * denominator) := hmul
      _ = nextLayer * (denominator * scale) := by
        simp [Nat.mul_comm, Nat.mul_left_comm]
  calc
    scale * accumulatorIndex ≤ nextLayer * (denominator * scale) := hmul'
    _ ≤ (nextLayer + 1) * (denominator * scale) :=
      Nat.mul_le_mul_right _ (Nat.le_succ nextLayer)
    _ < registerBound nextLayer (denominator * scale) := by
      unfold registerBound
      exact Nat.lt_succ_self _

end Scientific.Inference.SharedRegisterInvariant

#print axioms Scientific.Inference.SharedRegisterInvariant.register_lt_bound
#print axioms Scientific.Inference.SharedRegisterInvariant.register_after_bit_lt_bound
#print axioms Scientific.Inference.SharedRegisterInvariant.next_register_eq
#print axioms Scientific.Inference.SharedRegisterInvariant.next_register_lt_bound

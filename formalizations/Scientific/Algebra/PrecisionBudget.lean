import Init

/-!
# Fixed precision budgets for dyadic inclusion traces

The constructive Gram algorithm stores the initial Gram and the current
inclusion matrix at one precision.  If every elementary divisor of the
inclusion is at most `exponent`, modular Smith recovery divides an entry by at
most two such powers.  The budget below records exactly the two lost blocks of
digits, independently of the number of saturation rounds.
-/

namespace Scientific.Algebra.PrecisionBudget

/-- Precision at which the recovered current Gram must be known. -/
def working (output exponent stabilization : Nat) : Nat :=
  max output (exponent + stabilization)

/-- Precision at which the original Gram and inclusion trace are stored. -/
def input (output exponent stabilization : Nat) : Nat :=
  working output exponent stabilization + exponent + exponent

theorem output_le_working (output exponent stabilization : Nat) :
    output ≤ working output exponent stabilization :=
  Nat.le_max_left _ _

theorem stabilization_le_working (output exponent stabilization : Nat) :
    exponent + stabilization ≤ working output exponent stabilization :=
  Nat.le_max_right _ _

/-- Division by two inclusion elementary divisors, each bounded by `exponent`,
still leaves the complete working precision. -/
theorem survives_two_divisions (output exponent stabilization i j : Nat)
    (hi : i ≤ exponent) (hj : j ≤ exponent) :
    working output exponent stabilization + i + j ≤
      input output exponent stabilization := by
  exact Nat.add_le_add
    (Nat.add_le_add (Nat.le_refl _) hi) hj

/-- Approximating an inclusion matrix at input precision leaves at least the
working precision after one inverse-denominator loss. -/
theorem inclusion_error_margin (output exponent stabilization : Nat) :
    working output exponent stabilization + exponent ≤
      input output exponent stabilization := by
  exact Nat.le_add_right _ _

end Scientific.Algebra.PrecisionBudget

#print axioms Scientific.Algebra.PrecisionBudget.output_le_working
#print axioms Scientific.Algebra.PrecisionBudget.stabilization_le_working
#print axioms Scientific.Algebra.PrecisionBudget.survives_two_divisions
#print axioms Scientific.Algebra.PrecisionBudget.inclusion_error_margin

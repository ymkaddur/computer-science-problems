import Init.Omega

/-!
# Exact finite dyadic risk allocation

The reverse hierarchy assigns layer `r` the failure budget
`δ / 2^(r+2)`.  This Init-only lemma proves the exact finite numerator and
strict half-budget bound without real-analysis imports:

`sum_{r < R} 2^(R-r-1) = 2^R - 1`.

The probability interpretation is obtained by dividing by `2^(R+1)` and
multiplying by `δ`; the result is strictly below `δ/2`.  This is only the
finite allocation arithmetic, not a proof of any layer's probability bound.
-/

namespace Scientific.Inference.GeometricRiskBudget

/-- Numerator of the finite geometric sum `1 + 2 + ... + 2^(R-1)`. -/
def geometricNumerator : Nat → Nat
  | 0 => 0
  | n + 1 => 2 ^ n + geometricNumerator n

theorem geometricNumerator_add_one (n : Nat) :
    geometricNumerator n + 1 = 2 ^ n := by
  induction n with
  | zero => simp [geometricNumerator]
  | succ n ih =>
      calc
        geometricNumerator (n + 1) + 1 =
            2 ^ n + (geometricNumerator n + 1) := by
              simp [geometricNumerator, Nat.add_assoc]
        _ = 2 ^ n + 2 ^ n := by rw [ih]
        _ = 2 ^ (n + 1) := by
              rw [Nat.pow_succ, Nat.mul_comm]
              omega

/-- The finite allocated dyadic numerator is strictly below its denominator. -/
theorem geometricNumerator_lt_pow (n : Nat) :
    geometricNumerator n < 2 ^ n := by
  have h := geometricNumerator_add_one n
  omega

/-- For every finite number of layers, the allocated budgets
`δ/4, δ/8, ..., δ/2^(R+1)` sum to less than `δ/2`.  The exact rational
numerator is `geometricNumerator R`; no limiting argument is involved. -/
theorem finite_failure_budget_numerator (R : Nat) :
    geometricNumerator R + 1 = 2 ^ R :=
  geometricNumerator_add_one R

end Scientific.Inference.GeometricRiskBudget

#print axioms Scientific.Inference.GeometricRiskBudget.geometricNumerator_add_one
#print axioms Scientific.Inference.GeometricRiskBudget.geometricNumerator_lt_pow
#print axioms Scientific.Inference.GeometricRiskBudget.finite_failure_budget_numerator

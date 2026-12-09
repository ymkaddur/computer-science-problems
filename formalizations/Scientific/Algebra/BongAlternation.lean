import Init

/-!
# Alternating unimodular BONG arithmetic

For an improper unimodular component with norm exponent `u`, the good-BONG
valuation pattern alternates `u,-u`, and its invariants alternate between
`alpha` and `alpha+2u`.  The only numerical fact needed to suppress Beli's
additional prefix-representation condition is that adjacent invariants sum to
at most `2e` whenever `alpha+u≤e`.
-/

namespace Scientific.Algebra.BongAlternation

def low (alpha : Nat) : Nat := alpha

def high (alpha u : Nat) : Nat := alpha + u + u

theorem adjacent_sum_le (alpha u e : Nat) (hbound : alpha + u ≤ e) :
    low alpha + high alpha u ≤ e + e := by
  have hsum := Nat.add_le_add hbound hbound
  simpa [low, high, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hsum

theorem reverse_adjacent_sum_le (alpha u e : Nat)
    (hbound : alpha + u ≤ e) :
    high alpha u + low alpha ≤ e + e := by
  rw [Nat.add_comm]
  exact adjacent_sum_le alpha u e hbound

end Scientific.Algebra.BongAlternation

#print axioms Scientific.Algebra.BongAlternation.adjacent_sum_le
#print axioms Scientific.Algebra.BongAlternation.reverse_adjacent_sum_le

import Init

/-!
# Binary quadratic norm generators

For a binary Gram block with diagonal entries `a,c` and doubled cross term
`m`, the norm of the sum of the two basis vectors is `a+m+c`.  This lemma
formalises the valuation-theoretic reason that the norm ideal of a binary
block is witnessed by one of its two basis vectors or their sum: if the cross
term has strictly smaller valuation than both diagonal terms, it survives
without cancellation in `a+m+c`; otherwise a diagonal term witnesses the
minimum.

The interface is deliberately limited to the exact valuation law needed by
the argument.  A concrete DVR valuation and the identification of `m` with
`2b` remain separate instantiation obligations.
-/

namespace Scientific.Algebra.BinaryNormWitness

structure ValuedAdditive (R : Type) where
  add : R → R → R
  value : R → Nat
  add_value_of_ne : ∀ x y, value x ≠ value y →
    value (add x y) = min (value x) (value y)

def binaryNorm {R : Type} (V : ValuedAdditive R)
    (a m c : R) : R := V.add (V.add a m) c

theorem cross_term_survives {R : Type} (V : ValuedAdditive R)
    (a m c : R) (hma : V.value m < V.value a)
    (hmc : V.value m < V.value c) :
    V.value (binaryNorm V a m c) = V.value m := by
  have hfirst : V.value (V.add a m) = V.value m := by
    rw [V.add_value_of_ne a m (by omega)]
    exact Nat.min_eq_right (Nat.le_of_lt hma)
  rw [binaryNorm, V.add_value_of_ne (V.add a m) c (by rw [hfirst]; omega)]
  rw [hfirst]
  exact Nat.min_eq_left (Nat.le_of_lt hmc)

theorem binary_norm_realizes_minimum_when_cross_is_strict {R : Type}
    (V : ValuedAdditive R) (a m c : R)
    (hma : V.value m < V.value a) (hmc : V.value m < V.value c) :
    V.value (binaryNorm V a m c) =
      min (V.value a) (min (V.value m) (V.value c)) := by
  rw [cross_term_survives V a m c hma hmc]
  have hinner : min (V.value m) (V.value c) = V.value m :=
    Nat.min_eq_left (Nat.le_of_lt hmc)
  have houter : min (V.value a) (V.value m) = V.value m :=
    Nat.min_eq_right (Nat.le_of_lt hma)
  calc
    V.value m = min (V.value a) (V.value m) := houter.symm
    _ = min (V.value a) (min (V.value m) (V.value c)) :=
      congrArg (min (V.value a)) hinner.symm

end Scientific.Algebra.BinaryNormWitness

#print axioms Scientific.Algebra.BinaryNormWitness.cross_term_survives
#print axioms Scientific.Algebra.BinaryNormWitness.binary_norm_realizes_minimum_when_cross_is_strict

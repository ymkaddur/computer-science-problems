import Init

/-!
# Binary quadratic norm generators

For a binary Gram block with diagonal entries `a,c` and doubled cross term
`m`, the norm of the sum of the two basis vectors is `a+m+c`.  This lemma
formalises the valuation-theoretic reason that the norm ideal of a binary
block is witnessed by one of its two basis vectors or their sum: if the cross
term has strictly smaller valuation than both diagonal terms, it survives
without cancellation in `a+m+c`. The full three-generator minimum theorem
also has two diagonal-dominant cases, which are stated separately below.

The interface is deliberately limited to the exact finite-value law needed by
the argument. Since the codomain is `Nat`, this is not a valuation on the full
DVR (where zero has infinite valuation): a faithful DVR instance needs an
extended value type or an explicitly bounded truncation. A concrete DVR
valuation and the identification of `m` with `2b` remain separate obligations.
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

theorem first_diagonal_realizes_minimum {R : Type}
    (V : ValuedAdditive R) (a m c : R)
    (ham : V.value a ≤ V.value m) (hac : V.value a ≤ V.value c) :
    V.value a = min (V.value a) (min (V.value m) (V.value c)) := by
  have hinner : V.value a ≤ min (V.value m) (V.value c) := by omega
  exact (Nat.min_eq_left hinner).symm

theorem second_diagonal_realizes_minimum {R : Type}
    (V : ValuedAdditive R) (a m c : R)
    (hcm : V.value c ≤ V.value m) (hca : V.value c ≤ V.value a) :
    V.value c = min (V.value a) (min (V.value m) (V.value c)) := by
  have hinner : min (V.value m) (V.value c) = V.value c :=
    Nat.min_eq_right hcm
  have houter : min (V.value a) (V.value c) = V.value c :=
    Nat.min_eq_right hca
  calc
    V.value c = min (V.value a) (V.value c) := houter.symm
    _ = min (V.value a) (min (V.value m) (V.value c)) :=
      congrArg (min (V.value a)) hinner.symm

/-- Every binary coefficient minimum is witnessed by a basis vector or the
sum of the basis vectors. This is the complete finite-valued generator step;
the actual DVR valuation and `m=2b` remain separate instantiation tasks. -/
theorem binary_minimum_has_norm_witness {R : Type}
    (V : ValuedAdditive R) (a m c : R) :
    V.value a = min (V.value a) (min (V.value m) (V.value c)) ∨
    V.value c = min (V.value a) (min (V.value m) (V.value c)) ∨
    V.value (binaryNorm V a m c) =
      min (V.value a) (min (V.value m) (V.value c)) := by
  by_cases hma : V.value m < V.value a
  · by_cases hmc : V.value m < V.value c
    · exact Or.inr (Or.inr
        (binary_norm_realizes_minimum_when_cross_is_strict V a m c hma hmc))
    · exact Or.inr (Or.inl
        (second_diagonal_realizes_minimum V a m c (Nat.not_lt.mp hmc)
          (Nat.le_trans (Nat.not_lt.mp hmc) (Nat.le_of_lt hma))))
  · have ham : V.value a ≤ V.value m := Nat.not_lt.mp hma
    by_cases hac : V.value a ≤ V.value c
    · exact Or.inl (first_diagonal_realizes_minimum V a m c ham hac)
    · have hca : V.value c ≤ V.value a := Nat.le_of_lt (Nat.not_le.mp hac)
      exact Or.inr (Or.inl
        (second_diagonal_realizes_minimum V a m c
          (Nat.le_trans hca ham) hca))

end Scientific.Algebra.BinaryNormWitness

#print axioms Scientific.Algebra.BinaryNormWitness.cross_term_survives
#print axioms Scientific.Algebra.BinaryNormWitness.binary_norm_realizes_minimum_when_cross_is_strict
#print axioms Scientific.Algebra.BinaryNormWitness.binary_minimum_has_norm_witness

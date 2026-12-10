import Scientific.Algebra.ExtendedBinaryNormWitness

/-!
# Supplied effective dyadic DVR interface

This module does not pretend that an abstract valued ring is a concrete
finite-extension integer ring.  It records the additional data that a
*supplied effective presentation* of such a ring must carry: a normalized
uniformizer, the ramification value of 2, the DVR unit criterion, and a
fraction-field multiplicative valuation extending the integral valuation.
Theorems below derive the doubled-cross valuation from these data rather than
postulating it separately.

The Mathlib `PadicInt` backend probe is kept separately as a blocked candidate;
this interface is suitable for a later concrete adapter without changing the
binary norm development.
-/

namespace Scientific.Algebra.EffectiveDyadicDVR

open Scientific.Algebra.ExtendedBinaryNormWitness

def addTopInt : Option Int → Option Int → Option Int
  | some a, some b => some (a + b)
  | _, _ => none

/-- Multiplicative fragment of the fraction field, with an integer-valued
extended valuation.  The embedding is injective and preserves multiplication. -/
structure FractionFieldModel (O : Type) (V : ValuedCommRing O) where
  F : Type
  zero : F
  one : F
  add : F → F → F
  mul : F → F → F
  neg : F → F
  inv : F → F
  of : O → F
  zero_of : of V.zero = zero
  one_of : of V.one = one
  add_of : ∀ a b, of (V.add a b) = add (of a) (of b)
  mul_of : ∀ a b, of (V.mul a b) = mul (of a) (of b)
  neg_of : ∀ a, of (V.neg a) = neg (of a)
  of_injective : Function.Injective of
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  add_zero : ∀ a, add a zero = a
  zero_add : ∀ a, add zero a = a
  add_left_neg : ∀ a, add (neg a) a = zero
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  mul_comm : ∀ a b, mul a b = mul b a
  mul_one : ∀ a, mul a one = a
  one_mul : ∀ a, mul one a = a
  mul_zero : ∀ a, mul a zero = zero
  zero_mul : ∀ a, mul zero a = zero
  left_distrib : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  right_distrib : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  zero_ne_one : zero ≠ one
  inv_mul_cancel : ∀ a, a ≠ zero → mul a (inv a) = one
  value : F → Option Int
  value_zero : value zero = none
  value_one : value one = some 0
  value_mul : ∀ a b, value (mul a b) = addTopInt (value a) (value b)
  value_of : ∀ a, value (of a) =
    match V.value a with
    | none => none
    | some n => some (Int.ofNat n)

/-- Exact data contract for an effective presentation of the integer ring of
a finite extension of Q_2.  Arithmetic and finite-precision representative
algorithms are supplied by the presentation; this structure captures the
algebraic/valuation facts consumed by the proof. -/
def Divides {O : Type} (V : ValuedCommRing O) (a b : O) : Prop :=
  ∃ q, V.mul a q = b

structure SuppliedBackend where
  O : Type
  ring : ValuedCommRing O
  pi : O
  two : O
  ramification : Nat
  two_eq_one_add_one : two = ring.add ring.one ring.one
  pi_value : ring.value pi = some 1
  two_value : ring.value two = some ramification
  unit_of_value_zero : ∀ a, ring.value a = some 0 → UnitInverse ring a
  mul_cancel_right : ∀ a b c, b ≠ ring.zero →
    ring.mul a b = ring.mul c b → a = c
  dvd_iff_value : ∀ a b, Divides ring a b ↔
    leE (ring.value a) (ring.value b)
  fraction : FractionFieldModel O ring

/-- The fraction-field valuation of the embedded rational integer 2 is e. -/
theorem value_two (D : SuppliedBackend) :
    D.fraction.value (D.fraction.of D.two) =
      some (Int.ofNat D.ramification) := by
  rw [D.fraction.value_of, D.two_value]

/-- The defining dyadic identity, derived from multiplicativity and the
normalization v(2)=e: `v(2b)=e+v(b)` for every fraction-field element. -/
theorem value_two_mul (D : SuppliedBackend) (b : D.fraction.F) :
    D.fraction.value (D.fraction.mul (D.fraction.of D.two) b) =
      addTopInt (some (Int.ofNat D.ramification)) (D.fraction.value b) := by
  rw [D.fraction.value_mul, value_two]

/-- The same identity for an integral coefficient, expressed in the extended
nonnegative valuation used by the binary norm module. -/
theorem value_doubled_cross (D : SuppliedBackend) (b : D.O) :
    D.ring.value (D.ring.mul D.two b) =
      addE (some D.ramification) (D.ring.value b) := by
  rw [D.ring.value_mul, D.two_value]

/-- The supplied uniformizer generates every principal valuation level: its
n-th power has valuation n. -/
theorem uniformizer_power_value (D : SuppliedBackend) (n : Nat) :
    D.ring.value (ringPower D.ring D.pi n) = some n :=
  value_ringPower D.ring D.pi D.pi_value n

/-- The valuation of the actual doubled off-diagonal coefficient in a
scale-t binary block.  This is the precise `v(2b)=e+v(b)` identity used by
the good-BONG norm-minimum step, with the scale contribution explicit. -/
theorem scaled_doubled_cross_value (D : SuppliedBackend)
    (b : D.O) (t : Nat) :
    D.ring.value (doubledCross D.ring
      (D.ring.mul (ringPower D.ring D.pi t) b)) =
      addE (some D.ramification)
        (addE (some t) (D.ring.value b)) := by
  unfold doubledCross
  rw [← D.two_eq_one_add_one, value_doubled_cross]
  rw [D.ring.value_mul, uniformizer_power_value]

/-- The checked improper-binary core instantiated with the valuation ring,
uniformizer and ramification index from the supplied effective dyadic backend.
Only the normalized determinant unit and the actual coefficient-minimum
certificate remain as mathematical inputs. -/
theorem supplied_binary_improper_transfer (D : SuppliedBackend)
    (a b c correction : D.O) (t u n : Nat)
    (hunit : UnitInverse D.ring (binaryDeterminant D.ring a b c))
    (ha : D.ring.value (D.ring.mul (ringPower D.ring D.pi t) a) = some u)
    (hmin : minE
      (D.ring.value (D.ring.mul (ringPower D.ring D.pi t) a))
      (minE (D.ring.value (doubledCross D.ring
          (D.ring.mul (ringPower D.ring D.pi t) b)))
        (D.ring.value (D.ring.mul (ringPower D.ring D.pi t) c))) = some n)
    (htn : t < n) :
    D.ring.value (binaryDeterminant D.ring
      (D.ring.mul (ringPower D.ring D.pi t) a)
      (D.ring.mul (ringPower D.ring D.pi t) b)
      (D.ring.mul (ringPower D.ring D.pi t) c)) = some (2 * t) ∧
    binaryProjectionValue D.ring
      (D.ring.mul (ringPower D.ring D.pi t) a)
      (D.ring.mul (ringPower D.ring D.pi t) b)
      (D.ring.mul (ringPower D.ring D.pi t) c) =
        some (Int.ofNat (2 * t) - Int.ofNat u) ∧
    D.ring.value (binaryDeterminant D.ring
      (D.ring.add a correction) b c) = some 0 := by
  exact binaryImproperTransferCore D.ring D.pi a b c correction t u n
    D.pi_value hunit ha hmin htn

/-- A normalized element with valuation zero is a unit in the supplied DVR. -/
def normalized_unit (D : SuppliedBackend) (a : D.O)
    (ha : D.ring.value a = some 0) : UnitInverse D.ring a :=
  D.unit_of_value_zero a ha

/-- If multiplication by `k` preserves the finite valuation of a nonzero
element, then `k` has valuation zero and is a unit in the supplied DVR. This
is the Schur-complement criterion used to prove graph matrices invertible. -/
def unit_of_preserved_product_value (D : SuppliedBackend)
    (k b : D.O) (n : Nat)
    (hb : D.ring.value b = some n)
    (hkb : D.ring.value (D.ring.mul k b) = some n) :
    UnitInverse D.ring k := by
  have hkv : D.ring.value k = some 0 := by
    rw [D.ring.value_mul, hb] at hkb
    cases hk : D.ring.value k with
    | none => simp [hk, addE] at hkb
    | some m =>
        have hmn : m + n = n := by
          simpa [hk, addE] using hkb
        have hm : m = 0 := by omega
        simp [hm]
  exact D.unit_of_value_zero k hkv

end Scientific.Algebra.EffectiveDyadicDVR

#print axioms Scientific.Algebra.EffectiveDyadicDVR.value_two_mul
#print axioms Scientific.Algebra.EffectiveDyadicDVR.value_doubled_cross
#print axioms Scientific.Algebra.EffectiveDyadicDVR.scaled_doubled_cross_value
#print axioms Scientific.Algebra.EffectiveDyadicDVR.supplied_binary_improper_transfer
#print axioms Scientific.Algebra.EffectiveDyadicDVR.uniformizer_power_value

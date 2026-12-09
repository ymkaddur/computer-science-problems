import Init

/-!
`none` represents infinite valuation; `some n` represents finite value `n`.
The interface models a commutative ring with zero exactly at infinite value,
one at value zero, multiplicative valuation, the nonarchimedean inequality,
and equality for addition of summands with distinct values. It remains an
abstract valued-ring interface; no concrete dyadic DVR instance is assumed.
-/
namespace Scientific.Algebra.ExtendedBinaryNormWitness

abbrev EVal := Option Nat

def ltE : EVal → EVal → Prop
  | none, _ => False
  | some _, none => True
  | some a, some b => a < b

def leE : EVal → EVal → Prop
  | none, none => True
  | none, some _ => False
  | some _, none => True
  | some a, some b => a ≤ b

def minE : EVal → EVal → EVal
  | none, y => y
  | x, none => x
  | some a, some b => some (Nat.min a b)

/-- Addition in the extended value monoid, with infinity absorbing. -/
def addE : EVal → EVal → EVal
  | none, _ => none
  | _, none => none
  | some a, some b => some (a + b)

theorem not_ltE_self (x : EVal) : ¬ ltE x x := by
  cases x <;> simp [ltE]

theorem leE_total (x y : EVal) : leE x y ∨ leE y x := by
  cases x with
  | none => cases y <;> simp [leE]
  | some a => cases y with
    | none => simp [leE]
    | some b => simp [leE]; omega

theorem leE_trans {x y z : EVal} (hxy : leE x y) (hyz : leE y z) :
    leE x z := by
  cases x <;> cases y <;> cases z <;>
    simp [leE] at hxy hyz ⊢ <;> omega

theorem ltE_to_leE {x y : EVal} (h : ltE x y) : leE x y := by
  cases x <;> cases y <;> simp [ltE, leE] at h ⊢ <;> omega

theorem not_ltE_iff_leE_reverse (x y : EVal) :
    ¬ ltE x y ↔ leE y x := by
  cases x <;> cases y <;> simp [ltE, leE] <;> omega

theorem not_leE_iff_ltE_reverse (x y : EVal) :
    ¬ leE x y ↔ ltE y x := by
  cases x <;> cases y <;> simp [ltE, leE] <;> omega

theorem minE_eq_left {x y : EVal} (h : leE x y) : minE x y = x := by
  cases x with
  | none => cases y <;> simp [leE, minE] at h ⊢
  | some a => cases y with
    | none => simp [minE]
    | some b => simp [leE, minE] at h ⊢; exact Nat.min_eq_left h

theorem minE_eq_right {x y : EVal} (h : leE y x) : minE x y = y := by
  cases x with
  | none => cases y <;> simp [leE, minE] at h ⊢
  | some a => cases y with
    | none => simp [leE] at h
    | some b => simp [leE, minE] at h ⊢; exact Nat.min_eq_right h

theorem minE_le_left (x y : EVal) : leE (minE x y) x := by
  cases x with
  | none => cases y <;> simp [minE, leE]
  | some a => cases y with
    | none => simp [minE, leE]
    | some b => simp [minE, leE]; exact Nat.min_le_left a b

theorem minE_le_right (x y : EVal) : leE (minE x y) y := by
  cases x with
  | none => cases y <;> simp [minE, leE]
  | some a => cases y with
    | none => simp [minE, leE]
    | some b => simp [minE, leE]; exact Nat.min_le_right a b

theorem leE_addE_left (x y : EVal) : leE x (addE x y) := by
  cases x <;> cases y <;> simp [addE, leE] <;> omega

theorem leE_addE_right (x y : EVal) : leE y (addE x y) := by
  cases x <;> cases y <;> simp [addE, leE] <;> omega

theorem leE_min {a x y : EVal} (hx : leE a x) (hy : leE a y) :
    leE a (minE x y) := by
  cases a with
  | none => cases x <;> cases y <;> simp [leE, minE] at hx hy ⊢
  | some a => cases x with
    | none => cases y with
      | none => simp [leE, minE] at hx hy ⊢
      | some y => simp [leE, minE] at hx hy ⊢; exact hy
    | some x => cases y with
      | none => simp [leE, minE] at hx hy ⊢; exact hx
      | some y =>
        simp [leE, minE] at hx hy ⊢
        exact (Nat.le_min).2 ⟨hx, hy⟩

structure ValuedCommRing (R : Type) where
  zero : R
  one : R
  add : R → R → R
  mul : R → R → R
  neg : R → R
  value : R → EVal
  add_zero : ∀ x, add x zero = x
  zero_add : ∀ x, add zero x = x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_comm : ∀ x y, add x y = add y x
  add_left_neg : ∀ x, add (neg x) x = zero
  mul_zero : ∀ x, mul x zero = zero
  zero_mul : ∀ x, mul zero x = zero
  mul_one : ∀ x, mul x one = x
  one_mul : ∀ x, mul one x = x
  mul_assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z)
  mul_comm : ∀ x y, mul x y = mul y x
  left_distrib : ∀ x y z, mul x (add y z) = add (mul x y) (mul x z)
  right_distrib : ∀ x y z, mul (add x y) z = add (mul x z) (mul y z)
  value_eq_infinity_iff : ∀ x, value x = none ↔ x = zero
  value_one : value one = some 0
  value_neg : ∀ x, value (neg x) = value x
  value_mul : ∀ x y, value (mul x y) = addE (value x) (value y)
  value_add_ge_min : ∀ x y,
    leE (minE (value x) (value y)) (value (add x y))
  add_value_of_ne : ∀ x y, value x ≠ value y →
    value (add x y) = minE (value x) (value y)

def binaryNorm {R : Type} (V : ValuedCommRing R) (a m c : R) : R :=
  V.add (V.add a m) c

/-- The doubled cross coefficient `2b`, with `2 = 1+1`. -/
def doubledCross {R : Type} (V : ValuedCommRing R) (b : R) : R :=
  V.mul (V.add V.one V.one) b

def sub {R : Type} (V : ValuedCommRing R) (x y : R) : R :=
  V.add x (V.neg y)

/-- The symmetric binary quadratic polynomial associated with diagonal
coefficients `a,c` and off-diagonal coefficient `b`. -/
def binaryQuadraticForm {R : Type} (V : ValuedCommRing R)
    (a b c x y : R) : R :=
  V.add (V.add (V.mul (V.mul a x) x)
      (V.mul (V.mul (doubledCross V b) x) y))
    (V.mul (V.mul c y) y)

theorem add_left_comm {R : Type} (V : ValuedCommRing R) (x y z : R) :
    V.add x (V.add y z) = V.add y (V.add x z) := by
  rw [← V.add_assoc, V.add_comm x y, V.add_assoc]

theorem binaryForm_first_basis {R : Type} (V : ValuedCommRing R)
    (a b c : R) :
    binaryQuadraticForm V a b c V.one V.zero = a := by
  simp [binaryQuadraticForm, doubledCross, V.mul_one, V.mul_zero, V.add_zero]

theorem binaryForm_second_basis {R : Type} (V : ValuedCommRing R)
    (a b c : R) :
    binaryQuadraticForm V a b c V.zero V.one = c := by
  simp [binaryQuadraticForm, doubledCross, V.mul_one, V.mul_zero,
    V.add_zero, V.zero_add]

theorem binaryForm_sum_basis {R : Type} (V : ValuedCommRing R)
    (a b c : R) :
    binaryQuadraticForm V a b c V.one V.one =
      V.add (V.add a (doubledCross V b)) c := by
  simp [binaryQuadraticForm, doubledCross, V.mul_one]

theorem binaryForm_recover_cross {R : Type} (V : ValuedCommRing R)
    (a b c : R) :
    sub V (sub V (binaryQuadraticForm V a b c V.one V.one)
      (binaryQuadraticForm V a b c V.one V.zero))
      (binaryQuadraticForm V a b c V.zero V.one) = doubledCross V b := by
  have hna : V.add a (V.neg a) = V.zero := by
    rw [V.add_comm]
    exact V.add_left_neg a
  have hnc : V.add c (V.neg c) = V.zero := by
    rw [V.add_comm]
    exact V.add_left_neg c
  rw [sub, sub, binaryForm_sum_basis, binaryForm_first_basis,
    binaryForm_second_basis]
  calc
    V.add (V.add (V.add (V.add a (doubledCross V b)) c) (V.neg a))
        (V.neg c) =
      V.add (V.add a (V.neg a))
        (V.add (doubledCross V b) (V.add c (V.neg c))) := by
      simp [V.add_assoc, V.add_comm, add_left_comm V]
    _ = V.add V.zero (V.add (doubledCross V b) V.zero) := by rw [hna, hnc]
    _ = doubledCross V b := by rw [V.zero_add, V.add_zero]

theorem value_doubledCross {R : Type} (V : ValuedCommRing R) (b : R) :
    V.value (doubledCross V b) =
      addE (V.value (V.add V.one V.one)) (V.value b) :=
  V.value_mul (V.add V.one V.one) b

theorem value_mul_ge_left {R : Type} (V : ValuedCommRing R) (x y : R) :
    leE (V.value x) (V.value (V.mul x y)) := by
  rw [V.value_mul]
  exact leE_addE_left _ _

theorem value_mul_ge_right {R : Type} (V : ValuedCommRing R) (x y : R) :
    leE (V.value y) (V.value (V.mul x y)) := by
  rw [V.value_mul]
  exact leE_addE_right _ _

theorem binary_minimum_has_norm_witness {R : Type}
    (V : ValuedCommRing R) (a m c : R) :
    V.value a = minE (V.value a) (minE (V.value m) (V.value c)) ∨
    V.value c = minE (V.value a) (minE (V.value m) (V.value c)) ∨
    V.value (binaryNorm V a m c) =
      minE (V.value a) (minE (V.value m) (V.value c)) := by
  by_cases hma : ltE (V.value m) (V.value a)
  · by_cases hmc : ltE (V.value m) (V.value c)
    · have hma' : leE (V.value m) (V.value a) := by
        cases hm : V.value m <;> cases ha : V.value a <;>
          simp [ltE, leE] at hma ⊢ <;> simp_all <;> omega
      have hmc' : leE (V.value m) (V.value c) := by
        cases hm : V.value m <;> cases hc : V.value c <;>
          simp [ltE, leE] at hmc ⊢ <;> simp_all <;> omega
      have hfirst : V.value (V.add a m) = V.value m := by
        rw [V.add_value_of_ne a m (by
          intro heq
          have hsame : ltE (V.value m) (V.value m) := by simpa [heq] using hma
          exact not_ltE_self _ hsame)]
        exact minE_eq_right hma'
      have hsecond : V.value (V.add (V.add a m) c) = V.value m := by
        rw [V.add_value_of_ne (V.add a m) c (by
          intro heq
          rw [hfirst] at heq
          have hsame : ltE (V.value c) (V.value c) := by simpa [heq] using hmc
          exact not_ltE_self _ hsame)]
        rw [hfirst]
        exact minE_eq_left hmc'
      right; right
      rw [binaryNorm, hsecond]
      calc
        V.value m = minE (V.value a) (V.value m) := (minE_eq_right hma').symm
        _ = minE (V.value a) (minE (V.value m) (V.value c)) :=
          congrArg (minE (V.value a)) (minE_eq_left hmc').symm
    · have hcm : leE (V.value c) (V.value m) :=
        (not_ltE_iff_leE_reverse _ _).mp hmc
      have hca : leE (V.value c) (V.value a) :=
        leE_trans hcm (ltE_to_leE hma)
      right; left
      calc
        V.value c = minE (V.value a) (V.value c) := (minE_eq_right hca).symm
        _ = minE (V.value a) (minE (V.value m) (V.value c)) :=
          congrArg (minE (V.value a)) (minE_eq_right hcm).symm
  · have ham : leE (V.value a) (V.value m) :=
      (not_ltE_iff_leE_reverse _ _).mp hma
    by_cases hac : leE (V.value a) (V.value c)
    · left
      exact (minE_eq_left (leE_min ham hac)).symm
    · have hca : ltE (V.value c) (V.value a) :=
        (not_leE_iff_ltE_reverse _ _).mp hac
      have hcm : leE (V.value c) (V.value m) := leE_trans
        (ltE_to_leE hca) ham
      right; left
      calc
        V.value c = minE (V.value a) (V.value c) :=
          (minE_eq_right (ltE_to_leE hca)).symm
        _ = minE (V.value a) (minE (V.value m) (V.value c)) :=
          congrArg (minE (V.value a)) (minE_eq_right hcm).symm

/-- The extended-valued norm of a symmetric binary quadratic form is
generated at minimum by one of `e₁`, `e₂`, or `e₁+e₂`. Its cross coefficient
is the actual doubled coefficient `2b`, not an independent placeholder. -/
theorem binaryQuadraticForm_minimum_has_norm_witness {R : Type}
    (V : ValuedCommRing R) (a b c : R) :
    V.value a = minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)) ∨
    V.value c = minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)) ∨
    V.value (binaryQuadraticForm V a b c V.one V.one) =
      minE (V.value a) (minE (V.value (doubledCross V b)) (V.value c)) := by
  simpa [binaryNorm, binaryForm_sum_basis] using
    (binary_minimum_has_norm_witness V a (doubledCross V b) c)

/-- Every value of the binary quadratic form has valuation at least the
minimum of its three coefficient valuations. -/
theorem binaryQuadraticForm_value_ge_min {R : Type}
    (V : ValuedCommRing R) (a b c x y : R) :
    leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)))
      (V.value (binaryQuadraticForm V a b c x y)) := by
  let t₁ := V.mul (V.mul a x) x
  let t₂ := V.mul (V.mul (doubledCross V b) x) y
  let t₃ := V.mul (V.mul c y) y
  have h₁ : leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c))) (V.value t₁) := by
    exact leE_trans (minE_le_left _ _)
      (leE_trans (value_mul_ge_left V a x) (value_mul_ge_left V (V.mul a x) x))
  have h₂ : leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c))) (V.value t₂) := by
    exact leE_trans (leE_trans (minE_le_right _ _) (minE_le_left _ _))
      (leE_trans (value_mul_ge_left V (doubledCross V b) x)
        (value_mul_ge_left V (V.mul (doubledCross V b) x) y))
  have h₃ : leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c))) (V.value t₃) := by
    exact leE_trans (leE_trans (minE_le_right _ _) (minE_le_right _ _))
      (leE_trans (value_mul_ge_left V c y) (value_mul_ge_left V (V.mul c y) y))
  have h₁₂ : leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)))
      (minE (V.value t₁) (V.value t₂)) := leE_min h₁ h₂
  have h₁₂' : leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)))
      (V.value (V.add t₁ t₂)) :=
    leE_trans h₁₂ (V.value_add_ge_min t₁ t₂)
  have h₁₂₃ : leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)))
      (minE (V.value (V.add t₁ t₂)) (V.value t₃)) := leE_min h₁₂' h₃
  have hsum : leE (minE (V.value (V.add t₁ t₂)) (V.value t₃))
      (V.value (V.add (V.add t₁ t₂) t₃)) := V.value_add_ge_min (V.add t₁ t₂) t₃
  exact leE_trans h₁₂₃ (by simpa [binaryQuadraticForm, t₁, t₂, t₃] using hsum)

/-- The minimum valuation among all represented binary norms is exactly the
minimum of the three Gram coefficients, and it is attained on one of the
three vectors `e₁`, `e₂`, `e₁+e₂`. This is the norm-ideal valuation statement
before instantiating the DVR ideal notation. -/
theorem binaryQuadraticForm_minimum_attained {R : Type}
    (V : ValuedCommRing R) (a b c : R) :
    (∀ x y, leE (minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)))
      (V.value (binaryQuadraticForm V a b c x y))) ∧
    (∃ x y, V.value (binaryQuadraticForm V a b c x y) =
      minE (V.value a) (minE (V.value (doubledCross V b)) (V.value c))) := by
  constructor
  · intro x y
    exact binaryQuadraticForm_value_ge_min V a b c x y
  · rcases binaryQuadraticForm_minimum_has_norm_witness V a b c with ha | hc | hs
    · exact ⟨V.one, V.zero, by simpa [binaryForm_first_basis] using ha⟩
    · exact ⟨V.zero, V.one, by simpa [binaryForm_second_basis] using hc⟩
    · exact ⟨V.one, V.one, by simpa [binaryForm_sum_basis] using hs⟩

end Scientific.Algebra.ExtendedBinaryNormWitness

#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binary_minimum_has_norm_witness
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryForm_first_basis
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryForm_second_basis
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryForm_sum_basis
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.value_doubledCross
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryForm_recover_cross
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryQuadraticForm_minimum_has_norm_witness
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryQuadraticForm_value_ge_min
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryQuadraticForm_minimum_attained

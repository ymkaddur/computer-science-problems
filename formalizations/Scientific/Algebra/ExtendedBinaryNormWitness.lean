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

theorem ltE_min_left {a x y : EVal} (h : ltE a (minE x y)) :
    ltE a x := by
  cases a with
  | none => cases x <;> cases y <;> simp [ltE] at h ⊢
  | some a =>
      cases x with
      | none => simp [ltE]
      | some x =>
          cases y with
          | none => simpa [ltE, minE] using h
          | some y =>
              simp [ltE, minE] at h ⊢
              exact Nat.lt_of_lt_of_le h (Nat.min_le_left x y)

theorem ltE_min_right {a x y : EVal} (h : ltE a (minE x y)) :
    ltE a y := by
  cases a with
  | none => cases x <;> cases y <;> simp [ltE] at h ⊢
  | some a =>
      cases y with
      | none => simp [ltE]
      | some y =>
          cases x with
          | none => simpa [ltE, minE] using h
          | some x =>
              simp [ltE, minE] at h ⊢
              exact Nat.lt_of_lt_of_le h (Nat.min_le_right x y)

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

theorem add_right_cancel {R : Type} (V : ValuedCommRing R)
    {x y z : R} (h : V.add x z = V.add y z) : x = y := by
  have hz : V.add z (V.neg z) = V.zero := by
    rw [V.add_comm]
    exact V.add_left_neg z
  calc
    x = V.add x V.zero := (V.add_zero x).symm
    _ = V.add x (V.add z (V.neg z)) := by rw [hz]
    _ = V.add (V.add x z) (V.neg z) := (V.add_assoc x z (V.neg z)).symm
    _ = V.add (V.add y z) (V.neg z) := by rw [h]
    _ = V.add y (V.add z (V.neg z)) := V.add_assoc y z (V.neg z)
    _ = V.add y V.zero := by rw [hz]
    _ = y := V.add_zero y

theorem mul_neg_right {R : Type} (V : ValuedCommRing R) (x y : R) :
    V.mul x (V.neg y) = V.neg (V.mul x y) := by
  have hzero : V.add (V.mul x (V.neg y)) (V.mul x y) = V.zero := by
    calc
      V.add (V.mul x (V.neg y)) (V.mul x y) =
          V.mul x (V.add (V.neg y) y) := (V.left_distrib x _ _).symm
      _ = V.mul x V.zero := by rw [V.add_left_neg]
      _ = V.zero := V.mul_zero x
  exact add_right_cancel V (hzero.trans (V.add_left_neg (V.mul x y)).symm)

theorem mul_neg_left {R : Type} (V : ValuedCommRing R) (x y : R) :
    V.mul (V.neg x) y = V.neg (V.mul x y) := by
  calc
    V.mul (V.neg x) y = V.mul y (V.neg x) := V.mul_comm _ _
    _ = V.neg (V.mul y x) := mul_neg_right V y x
    _ = V.neg (V.mul x y) := by rw [V.mul_comm y x]

theorem value_add_of_strict {R : Type} (V : ValuedCommRing R)
    {x y : R} {m n : Nat}
    (hx : V.value x = some m) (hy : V.value y = some n) (hmn : m < n) :
    V.value (V.add x y) = some m := by
  have hne : V.value x ≠ V.value y := by
    rw [hx, hy]
    intro h
    injection h with hmn'
    omega
  rw [V.add_value_of_ne x y hne, hx, hy]
  exact minE_eq_left (by simp [leE]; omega)

theorem normTransfer_donor_value {R : Type} (V : ValuedCommRing R)
    {donor correction : R} {n k : Nat}
    (hdonor : V.value donor = some n)
    (hcorrection : V.value correction = some k)
    (hgap : n < k) :
    V.value (V.add donor correction) = some n :=
  value_add_of_strict V hdonor hcorrection hgap

theorem normTransfer_recipient_value {R : Type} (V : ValuedCommRing R)
    {recipient correction : R} {n k : Nat}
    (hcorrection : V.value correction = some n)
    (hrecipient : V.value recipient = some k)
    (hgap : n < k) :
    V.value (V.add recipient correction) = some n := by
  rw [V.add_comm]
  exact value_add_of_strict V hcorrection hrecipient hgap

theorem add_neg_right {R : Type} (V : ValuedCommRing R) (x : R) :
    V.add x (V.neg x) = V.zero := by
  rw [V.add_comm]
  exact V.add_left_neg x

theorem neg_neg {R : Type} (V : ValuedCommRing R) (x : R) :
    V.neg (V.neg x) = x := by
  exact add_right_cancel V
    ((V.add_left_neg (V.neg x)).trans (add_neg_right V x).symm)

theorem neg_add {R : Type} (V : ValuedCommRing R) (x y : R) :
    V.neg (V.add x y) = V.add (V.neg x) (V.neg y) := by
  have hy : V.add (V.neg y) (V.add x y) = x := by
    calc
      V.add (V.neg y) (V.add x y) = V.add (V.add (V.neg y) x) y :=
        (V.add_assoc _ _ _).symm
      _ = V.add (V.add x (V.neg y)) y := by rw [V.add_comm (V.neg y) x]
      _ = V.add x (V.add (V.neg y) y) := V.add_assoc x (V.neg y) y
      _ = V.add x V.zero := by rw [V.add_left_neg]
      _ = x := V.add_zero x
  have hsum : V.add (V.add (V.neg x) (V.neg y)) (V.add x y) = V.zero := by
    calc
      V.add (V.add (V.neg x) (V.neg y)) (V.add x y) =
          V.add (V.neg x) (V.add (V.neg y) (V.add x y)) := V.add_assoc _ _ _
      _ = V.add (V.neg x) x := by rw [hy]
      _ = V.zero := V.add_left_neg x
  exact (add_right_cancel V
    (hsum.trans (V.add_left_neg (V.add x y)).symm)).symm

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

def binaryBilinearForm {R : Type} (V : ValuedCommRing R)
    (a b c x₁ y₁ x₂ y₂ : R) : R :=
  V.add (V.add (V.mul (V.mul a x₁) x₂)
      (V.mul (V.mul b x₁) y₂))
    (V.add (V.mul (V.mul b y₁) x₂)
      (V.mul (V.mul c y₁) y₂))

structure UnitInverse {R : Type} (V : ValuedCommRing R) (a : R) where
  inverse : R
  mul_right_inv : V.mul a inverse = V.one
  mul_left_inv : V.mul inverse a = V.one

def binaryOrthogonalProjection {R : Type} (V : ValuedCommRing R)
    (a b : R) (ha : UnitInverse V a) : R × R :=
  (V.neg (V.mul ha.inverse b), V.one)

theorem binaryOrthogonalProjection_is_orthogonal {R : Type}
    (V : ValuedCommRing R) (a b c : R) (ha : UnitInverse V a) :
    binaryBilinearForm V a b c V.one V.zero
      (binaryOrthogonalProjection V a b ha).1
      (binaryOrthogonalProjection V a b ha).2 = V.zero := by
  have hmul : V.mul a (V.mul ha.inverse b) = b := by
    calc
      V.mul a (V.mul ha.inverse b) = V.mul (V.mul a ha.inverse) b :=
        (V.mul_assoc a ha.inverse b).symm
      _ = V.mul V.one b := by rw [ha.mul_right_inv]
      _ = b := V.one_mul b
  have hneg : V.mul a (V.neg (V.mul ha.inverse b)) = V.neg b := by
    rw [mul_neg_right, hmul]
  simp [binaryBilinearForm, binaryOrthogonalProjection,
    V.mul_one, V.mul_zero, V.zero_mul,
    V.add_zero, V.add_left_neg, hneg]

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

/-- A lower bound on the valuation of `2b` transfers to the valuation of `b`
after subtracting the ramification index. This is the precise dyadic loss in
the polarization estimate used to construct the graph row integrally. -/
theorem value_cross_ge_sub_ramification {R : Type}
    (V : ValuedCommRing R) (b : R) (e n : Nat)
    (htwo : V.value (V.add V.one V.one) = some e)
    (hcross : leE (some n) (V.value (doubledCross V b)))
    (hen : e ≤ n) :
    leE (some (n - e)) (V.value b) := by
  rw [value_doubledCross, htwo] at hcross
  cases hb : V.value b with
  | none => simp [leE]
  | some m =>
      have hnm : n ≤ e + m := by simpa [addE, hb, leE] using hcross
      have hsub : n - e ≤ m := by omega
      simpa [leE, hb] using hsub

/-- Addition preserves any common lower valuation bound. -/
theorem value_add_ge_of_lower_bounds {R : Type}
    (V : ValuedCommRing R) (x y : R) (n : Nat)
    (hx : leE (some n) (V.value x))
    (hy : leE (some n) (V.value y)) :
    leE (some n) (V.value (V.add x y)) := by
  exact leE_trans (leE_min hx hy) (V.value_add_ge_min x y)

/-- Multiplication by any integral coordinate cannot lower a valuation bound. -/
theorem value_mul_ge_of_lower_bound {R : Type}
    (V : ValuedCommRing R) (x y : R) (n : Nat)
    (hx : leE (some n) (V.value x)) :
    leE (some n) (V.value (V.mul x y)) := by
  rw [V.value_mul]
  exact leE_trans hx (leE_addE_left _ _)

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

/-- The minimum of the three binary norm coefficients is a lower bound for
each coefficient. -/
theorem binaryCoefficient_values_ge_min {R : Type}
    (V : ValuedCommRing R) (a b c : R) (n : Nat)
    (hmin : minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)) = some n) :
    leE (some n) (V.value a) ∧
    leE (some n) (V.value (doubledCross V b)) ∧
    leE (some n) (V.value c) := by
  have ha := minE_le_left (V.value a)
    (minE (V.value (doubledCross V b)) (V.value c))
  have hm := leE_trans
    (minE_le_right (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)))
    (minE_le_left (V.value (doubledCross V b)) (V.value c))
  have hc := leE_trans
    (minE_le_right (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)))
    (minE_le_right (V.value (doubledCross V b)) (V.value c))
  simpa [hmin] using And.intro ha (And.intro hm hc)

/-- A selected binary norm-minimizing vector has every bilinear pairing in
the ideal of valuation at least `n-e`. This derives the divisibility needed
for the graph row from the actual three-way minimum witness: no cross-pairing
divisibility is assumed. -/
theorem binaryMinimumWitness_pairing_ge {R : Type}
    (V : ValuedCommRing R) (a b c two : R) (e n : Nat)
    (htwo : V.value two = some e)
    (htwo_eq : two = V.add V.one V.one)
    (hmin : minE (V.value a)
      (minE (V.value (doubledCross V b)) (V.value c)) = some n)
    (hen : e ≤ n) :
    ∃ x y, V.value (binaryQuadraticForm V a b c x y) = some n ∧
      ∀ u v, leE (some (n-e))
        (V.value (binaryBilinearForm V a b c x y u v)) := by
  obtain ⟨ha, hm, hc⟩ := binaryCoefficient_values_ge_min V a b c n hmin
  have hb : leE (some (n-e)) (V.value b) := by
    apply value_cross_ge_sub_ramification V b e n
    · simpa [htwo_eq] using htwo
    · exact hm
    · exact hen
  have ha' : leE (some (n-e)) (V.value a) := by
    exact leE_trans (by
      have hsub : n - e ≤ n := Nat.sub_le n e
      simp [leE, hsub]) ha
  have hc' : leE (some (n-e)) (V.value c) := by
    exact leE_trans (by
      have hsub : n - e ≤ n := Nat.sub_le n e
      simp [leE, hsub]) hc
  have hfirst (u v : R) :
      leE (some (n-e))
        (V.value (binaryBilinearForm V a b c V.one V.zero u v)) := by
    have h₁ := value_mul_ge_of_lower_bound V a u (n-e) ha'
    have h₂ := value_mul_ge_of_lower_bound V b v (n-e) hb
    simpa [binaryBilinearForm, V.one_mul, V.mul_one, V.zero_mul,
      V.mul_zero, V.add_zero, V.zero_add] using
      value_add_ge_of_lower_bounds V (V.mul a u) (V.mul b v)
        (n-e) h₁ h₂
  have hsecond (u v : R) :
      leE (some (n-e))
        (V.value (binaryBilinearForm V a b c V.zero V.one u v)) := by
    have h₁ := value_mul_ge_of_lower_bound V b u (n-e) hb
    have h₂ := value_mul_ge_of_lower_bound V c v (n-e) hc'
    simpa [binaryBilinearForm, V.one_mul, V.mul_one, V.zero_mul,
      V.mul_zero, V.add_zero, V.zero_add] using
      value_add_ge_of_lower_bounds V (V.mul b u) (V.mul c v)
        (n-e) h₁ h₂
  have hsum (u v : R) :
      leE (some (n-e))
        (V.value (binaryBilinearForm V a b c V.one V.one u v)) := by
    have h₁ := value_mul_ge_of_lower_bound V a u (n-e) ha'
    have h₂ := value_mul_ge_of_lower_bound V b v (n-e) hb
    have h₃ := value_mul_ge_of_lower_bound V b u (n-e) hb
    have h₄ := value_mul_ge_of_lower_bound V c v (n-e) hc'
    have hleft := value_add_ge_of_lower_bounds V
      (V.mul a u) (V.mul b v) (n-e) h₁ h₂
    have hright := value_add_ge_of_lower_bounds V
      (V.mul b u) (V.mul c v) (n-e) h₃ h₄
    have hall := value_add_ge_of_lower_bounds V
      (V.add (V.mul a u) (V.mul b v))
      (V.add (V.mul b u) (V.mul c v)) (n-e) hleft hright
    simpa [binaryBilinearForm, V.one_mul, V.mul_one, V.zero_mul,
      V.mul_zero, V.add_zero, V.zero_add] using hall
  rcases binaryQuadraticForm_minimum_has_norm_witness V a b c with
    hfirstNorm | hsecondNorm | hsumNorm
  · refine ⟨V.one, V.zero, ?_, hfirst⟩
    simpa [binaryForm_first_basis] using hfirstNorm.trans hmin
  · refine ⟨V.zero, V.one, ?_, hsecond⟩
    simpa [binaryForm_second_basis] using hsecondNorm.trans hmin
  · refine ⟨V.one, V.one, ?_, hsum⟩
    simpa [binaryForm_sum_basis] using hsumNorm.trans hmin

/-! The norm ideal of a binary lattice is generated by its two diagonal
coefficients and its doubled cross coefficient. This is an algebraic identity;
the DVR valuation then reads the value of that ideal as the minimum above. -/
inductive IdealSpan {R : Type} (V : ValuedCommRing R)
    (S : R → Prop) : R → Prop
  | zero : IdealSpan V S V.zero
  | gen : ∀ x, S x → IdealSpan V S x
  | add : ∀ x y, IdealSpan V S x → IdealSpan V S y →
      IdealSpan V S (V.add x y)
  | neg : ∀ x, IdealSpan V S x → IdealSpan V S (V.neg x)
  | mul : ∀ r x, IdealSpan V S x → IdealSpan V S (V.mul r x)

theorem idealSpan_mono {R : Type} (V : ValuedCommRing R)
    {S T : R → Prop} (hST : ∀ x, S x → IdealSpan V T x) {x : R}
    (hx : IdealSpan V S x) : IdealSpan V T x := by
  induction hx with
  | zero => exact IdealSpan.zero
  | gen x hx => exact hST x hx
  | add x y hx hy ihx ihy => exact IdealSpan.add x y ihx ihy
  | neg x hx ih => exact IdealSpan.neg x ih
  | mul r x hx ih => exact IdealSpan.mul r x ih

def binaryNormValues {R : Type} (V : ValuedCommRing R)
    (a b c : R) : R → Prop :=
  fun z => ∃ x y, binaryQuadraticForm V a b c x y = z

def binaryCoefficientSet {R : Type} (V : ValuedCommRing R)
    (a b c : R) : R → Prop :=
  fun z => z = a ∨ z = doubledCross V b ∨ z = c

theorem binaryForm_mem_coefficientIdeal {R : Type}
    (V : ValuedCommRing R) (a b c x y : R) :
    IdealSpan V (binaryCoefficientSet V a b c)
      (binaryQuadraticForm V a b c x y) := by
  have ha : IdealSpan V (binaryCoefficientSet V a b c) a :=
    IdealSpan.gen a (Or.inl rfl)
  have hm : IdealSpan V (binaryCoefficientSet V a b c) (doubledCross V b) :=
    IdealSpan.gen _ (Or.inr (Or.inl rfl))
  have hc : IdealSpan V (binaryCoefficientSet V a b c) c :=
    IdealSpan.gen c (Or.inr (Or.inr rfl))
  have hax : IdealSpan V (binaryCoefficientSet V a b c)
      (V.mul (V.mul a x) x) := by
    have h := IdealSpan.mul (V.mul x x) a ha
    have heq : V.mul (V.mul a x) x = V.mul (V.mul x x) a := by
      calc
        V.mul (V.mul a x) x = V.mul a (V.mul x x) := V.mul_assoc a x x
        _ = V.mul (V.mul x x) a := V.mul_comm a (V.mul x x)
    simpa [heq] using h
  have hmx : IdealSpan V (binaryCoefficientSet V a b c)
      (V.mul (V.mul (doubledCross V b) x) y) := by
    have h := IdealSpan.mul (V.mul x y) (doubledCross V b) hm
    have heq : V.mul (V.mul (doubledCross V b) x) y =
        V.mul (V.mul x y) (doubledCross V b) := by
      calc
        V.mul (V.mul (doubledCross V b) x) y =
            V.mul (doubledCross V b) (V.mul x y) := V.mul_assoc _ _ _
        _ = V.mul (V.mul x y) (doubledCross V b) := V.mul_comm _ _
    simpa [heq] using h
  have hcy : IdealSpan V (binaryCoefficientSet V a b c)
      (V.mul (V.mul c y) y) := by
    have h := IdealSpan.mul (V.mul y y) c hc
    have heq : V.mul (V.mul c y) y = V.mul (V.mul y y) c := by
      calc
        V.mul (V.mul c y) y = V.mul c (V.mul y y) := V.mul_assoc c y y
        _ = V.mul (V.mul y y) c := V.mul_comm c (V.mul y y)
    simpa [heq] using h
  exact IdealSpan.add _ _ (IdealSpan.add _ _ hax hmx) hcy

theorem binaryNormIdeal_eq_coefficientIdeal {R : Type}
    (V : ValuedCommRing R) (a b c : R) :
    ∀ z, IdealSpan V (binaryNormValues V a b c) z ↔
      IdealSpan V (binaryCoefficientSet V a b c) z := by
  intro z
  constructor
  · intro hz
    apply idealSpan_mono V
      (fun q hq => by
        rcases hq with ⟨x, y, rfl⟩
        exact binaryForm_mem_coefficientIdeal V a b c x y) hz
  · intro hz
    apply idealSpan_mono V ?_ hz
    intro q hq
    rcases hq with ha | hm | hc
    · subst q
      exact IdealSpan.gen a ⟨V.one, V.zero, binaryForm_first_basis V a b c⟩
    · subst q
      rw [← binaryForm_recover_cross V a b c]
      exact IdealSpan.add _ _
        (IdealSpan.add _ _
          (IdealSpan.gen _ ⟨V.one, V.one, rfl⟩)
          (IdealSpan.neg _
            (IdealSpan.gen _ ⟨V.one, V.zero, rfl⟩)))
        (IdealSpan.neg _
          (IdealSpan.gen _ ⟨V.zero, V.one, rfl⟩))
    · subst q
      exact IdealSpan.gen c ⟨V.zero, V.one, binaryForm_second_basis V a b c⟩

/-! The same norm-minimizing vector gives the next orthogonal BONG entry.
The following determinant identity is the algebraic core of that projection:
if `a` is a unit, then the projected norm multiplied by `a` is the binary
Gram determinant. -/
theorem binaryProjection_scale_eq_determinant {R : Type}
    (V : ValuedCommRing R) (a b c : R) (ha : UnitInverse V a) :
    V.mul a (binaryQuadraticForm V a b c
      (binaryOrthogonalProjection V a b ha).1
      (binaryOrthogonalProjection V a b ha).2) =
      sub V (V.mul a c) (V.mul b b) := by
  let x := (binaryOrthogonalProjection V a b ha).1
  have hax : V.mul a x = V.neg b := by
    dsimp [x, binaryOrthogonalProjection]
    calc
      V.mul a (V.neg (V.mul ha.inverse b)) =
          V.neg (V.mul a (V.mul ha.inverse b)) := mul_neg_right V a _
      _ = V.neg (V.mul (V.mul a ha.inverse) b) := by rw [V.mul_assoc]
      _ = V.neg (V.mul V.one b) := by rw [ha.mul_right_inv]
      _ = V.neg b := by rw [V.one_mul]
  have hfirst : V.mul (V.mul a x) x = V.neg (V.mul b x) := by
    rw [hax, mul_neg_left]
  have hcross : V.mul (doubledCross V b) x =
      V.add (V.mul b x) (V.mul b x) := by
    calc
      V.mul (doubledCross V b) x =
          V.mul (V.mul (V.add V.one V.one) b) x := rfl
      _ = V.mul (V.add (V.mul V.one b) (V.mul V.one b)) x := by
            rw [V.right_distrib]
      _ = V.add (V.mul (V.mul V.one b) x) (V.mul (V.mul V.one b) x) :=
            V.right_distrib _ _ _
      _ = V.add (V.mul b x) (V.mul b x) := by rw [V.one_mul]
  have hnorm : binaryQuadraticForm V a b c x V.one =
      V.add (V.mul b x) c := by
    unfold binaryQuadraticForm
    simp only [V.mul_one, hfirst, hcross]
    calc
      V.add (V.add (V.neg (V.mul b x))
          (V.add (V.mul b x) (V.mul b x))) c =
        V.add (V.neg (V.mul b x))
          (V.add (V.add (V.mul b x) (V.mul b x)) c) := V.add_assoc _ _ _
      _ = V.add (V.add (V.neg (V.mul b x))
          (V.add (V.mul b x) (V.mul b x))) c := (V.add_assoc _ _ _).symm
      _ = V.add (V.add (V.add (V.neg (V.mul b x)) (V.mul b x))
          (V.mul b x)) c := by
            exact congrArg (fun z => V.add z c)
              (V.add_assoc (V.neg (V.mul b x)) (V.mul b x) (V.mul b x)).symm
      _ = V.add (V.add V.zero (V.mul b x)) c := by rw [V.add_left_neg]
      _ = V.add (V.mul b x) c := by rw [V.zero_add]
  calc
    V.mul a (binaryQuadraticForm V a b c x V.one) =
        V.mul a (V.add (V.mul b x) c) := by rw [hnorm]
    _ = V.add (V.mul a (V.mul b x)) (V.mul a c) := V.left_distrib a _ _
    _ = V.add (V.mul (V.mul a b) x) (V.mul a c) := by rw [V.mul_assoc]
    _ = V.add (V.mul b (V.mul a x)) (V.mul a c) := by
          rw [V.mul_comm a b, V.mul_assoc]
    _ = V.add (V.mul b (V.neg b)) (V.mul a c) := by rw [hax]
    _ = sub V (V.mul a c) (V.mul b b) := by
          rw [mul_neg_right, sub, V.add_comm]

/-! Clearing the projection denominator keeps the norm calculation inside the
integer ring. This identity is the key for improper binary blocks, where the
first norm need not be a unit: the integral vector `(-b,a)` is `a` times the
fraction-field projection, and its norm is `a(ac-b²)`. -/
theorem binaryScaledProjection_norm_eq_determinant {R : Type}
    (V : ValuedCommRing R) (a b c : R) :
    binaryQuadraticForm V a b c (V.neg b) a =
      V.mul a (sub V (V.mul a c) (V.mul b b)) := by
  have htwo : doubledCross V b = V.add b b := by
    dsimp [doubledCross]
    calc
      V.mul (V.add V.one V.one) b =
          V.add (V.mul V.one b) (V.mul V.one b) := V.right_distrib _ _ _
      _ = V.add b b := by rw [V.one_mul]
  have hbb : V.mul (V.neg b) (V.neg b) = V.mul b b := by
    calc
      V.mul (V.neg b) (V.neg b) = V.neg (V.mul b (V.neg b)) :=
        mul_neg_left V b (V.neg b)
      _ = V.neg (V.neg (V.mul b b)) := by rw [mul_neg_right]
      _ = V.mul b b := neg_neg V _
  have hfirst : V.mul (V.mul a (V.neg b)) (V.neg b) =
      V.mul a (V.mul b b) := by
    calc
      V.mul (V.mul a (V.neg b)) (V.neg b) =
          V.mul a (V.mul (V.neg b) (V.neg b)) := V.mul_assoc _ _ _
      _ = V.mul a (V.mul b b) := by rw [hbb]
  have hcross : V.mul (V.mul (doubledCross V b) (V.neg b)) a =
      V.neg (V.add (V.mul a (V.mul b b)) (V.mul a (V.mul b b))) := by
    rw [htwo]
    calc
      V.mul (V.mul (V.add b b) (V.neg b)) a =
          V.mul (V.add (V.mul b (V.neg b)) (V.mul b (V.neg b))) a := by
            rw [V.right_distrib]
      _ = V.mul (V.add (V.neg (V.mul b b)) (V.neg (V.mul b b))) a := by
            rw [mul_neg_right]
      _ = V.add (V.mul (V.neg (V.mul b b)) a)
          (V.mul (V.neg (V.mul b b)) a) := V.right_distrib _ _ _
      _ = V.add (V.neg (V.mul (V.mul b b) a))
          (V.neg (V.mul (V.mul b b) a)) := by rw [mul_neg_left]
      _ = V.add (V.neg (V.mul a (V.mul b b)))
          (V.neg (V.mul a (V.mul b b))) := by rw [V.mul_comm (V.mul b b) a]
      _ = V.neg (V.add (V.mul a (V.mul b b)) (V.mul a (V.mul b b))) :=
            (neg_add V _ _).symm
  have hthird : V.mul (V.mul c a) a = V.mul a (V.mul a c) := by
    calc
      V.mul (V.mul c a) a = V.mul c (V.mul a a) := V.mul_assoc _ _ _
      _ = V.mul (V.mul a a) c := V.mul_comm c (V.mul a a)
      _ = V.mul a (V.mul a c) := V.mul_assoc a a c
  let t := V.mul a (V.mul b b)
  have hcancel : V.add t (V.neg (V.add t t)) = V.neg t := by
    calc
      V.add t (V.neg (V.add t t)) = V.add t (V.add (V.neg t) (V.neg t)) := by
        rw [neg_add]
      _ = V.add (V.add t (V.neg t)) (V.neg t) := (V.add_assoc _ _ _).symm
      _ = V.add V.zero (V.neg t) := by rw [add_neg_right]
      _ = V.neg t := V.zero_add _
  calc
    binaryQuadraticForm V a b c (V.neg b) a =
        V.add (V.add t (V.neg (V.add t t))) (V.mul a (V.mul a c)) := by
          unfold binaryQuadraticForm
          dsimp [t]
          rw [hfirst, hcross, hthird]
    _ = V.add (V.neg t) (V.mul a (V.mul a c)) := by rw [hcancel]
    _ = V.add (V.mul a (V.mul a c)) (V.neg t) := V.add_comm _ _
    _ = V.mul a (V.add (V.mul a c) (V.neg (V.mul b b))) := by
          dsimp [t]
          rw [← mul_neg_right V a (V.mul b b)]
          exact (V.left_distrib a (V.mul a c) (V.neg (V.mul b b))).symm
    _ = V.mul a (sub V (V.mul a c) (V.mul b b)) := rfl

/-! The projected vector in the fraction field is represented integrally after
multiplication by `a`. Its norm is therefore the quotient
`Q(-b,a)/a²`. The next value is the corresponding integer difference of the
faithful integral valuations. -/
def binaryProjectionValue {R : Type} (V : ValuedCommRing R)
    (a b c : R) : Option Int :=
  match V.value (binaryQuadraticForm V a b c (V.neg b) a), V.value a with
  | some n, some m => some (Int.ofNat n - (Int.ofNat m + Int.ofNat m))
  | _, _ => none

/-! The normalized determinant of a binary Gram block and its exact
uniformizer scaling. These statements are independent of a pivot and hence
also apply to improper blocks. -/

def binaryDeterminant {R : Type} (V : ValuedCommRing R)
    (a b c : R) : R :=
  sub V (V.mul a c) (V.mul b b)

/-- Multiplication by a scalar preserves subtraction in the coefficient ring. -/
theorem mul_sub_left {R : Type} (V : ValuedCommRing R)
    (p x y : R) :
    V.mul p (sub V x y) = sub V (V.mul p x) (V.mul p y) := by
  unfold sub
  calc
    V.mul p (V.add x (V.neg y)) =
        V.add (V.mul p x) (V.mul p (V.neg y)) :=
      V.left_distrib p x (V.neg y)
    _ = V.add (V.mul p x) (V.neg (V.mul p y)) := by
      rw [mul_neg_right]

/-- Scaling both arguments of a product by p extracts the factor p squared. -/
theorem mul_pair_scale {R : Type} (V : ValuedCommRing R)
    (p x y : R) :
    V.mul (V.mul p x) (V.mul p y) =
      V.mul p (V.mul p (V.mul x y)) := by
  calc
    V.mul (V.mul p x) (V.mul p y) =
        V.mul p (V.mul x (V.mul p y)) :=
          V.mul_assoc p x (V.mul p y)
    _ = V.mul p (V.mul (V.mul x p) y) := by
          exact congrArg (V.mul p) (V.mul_assoc x p y).symm
    _ = V.mul p (V.mul (V.mul p x) y) := by
          rw [V.mul_comm x p]
    _ = V.mul p (V.mul p (V.mul x y)) := by
          rw [V.mul_assoc]

/-- The determinant of a uniformly scaled binary Gram block is multiplied
by the square of the scale. -/
theorem binaryDeterminant_scale {R : Type} (V : ValuedCommRing R)
    (p a b c : R) :
    binaryDeterminant V (V.mul p a) (V.mul p b) (V.mul p c) =
      V.mul p (V.mul p (binaryDeterminant V a b c)) := by
  unfold binaryDeterminant
  rw [mul_pair_scale V p a c, mul_pair_scale V p b b]
  rw [← mul_sub_left V p (V.mul p (V.mul a c))
    (V.mul p (V.mul b b))]
  rw [← mul_sub_left V p (V.mul a c) (V.mul b b)]

/-- Updating the first diagonal coefficient by a rank-one coordinate
correction changes the determinant by the correction times the other
diagonal coefficient. -/
theorem binaryDeterminant_update_first {R : Type}
    (V : ValuedCommRing R) (a b c correction : R) :
    binaryDeterminant V (V.add a correction) b c =
      V.add (binaryDeterminant V a b c) (V.mul correction c) := by
  unfold binaryDeterminant sub
  rw [V.right_distrib]
  calc
    V.add (V.add (V.mul a c) (V.mul correction c))
        (V.neg (V.mul b b)) =
      V.add (V.mul a c)
        (V.add (V.mul correction c) (V.neg (V.mul b b))) :=
          V.add_assoc _ _ _
    _ = V.add (V.mul a c)
        (V.add (V.neg (V.mul b b)) (V.mul correction c)) := by
          rw [V.add_comm (V.mul correction c) (V.neg (V.mul b b))]
    _ = V.add (V.add (V.mul a c) (V.neg (V.mul b b)))
        (V.mul correction c) := (V.add_assoc _ _ _).symm

/-- Symmetric rank-one update in the second coordinate. -/
theorem binaryDeterminant_update_second {R : Type}
    (V : ValuedCommRing R) (a b c correction : R) :
    binaryDeterminant V a b (V.add c correction) =
      V.add (binaryDeterminant V a b c) (V.mul a correction) := by
  unfold binaryDeterminant sub
  rw [V.left_distrib]
  calc
    V.add (V.add (V.mul a c) (V.mul a correction))
        (V.neg (V.mul b b)) =
      V.add (V.mul a c)
        (V.add (V.mul a correction) (V.neg (V.mul b b))) :=
          V.add_assoc _ _ _
    _ = V.add (V.mul a c)
        (V.add (V.neg (V.mul b b)) (V.mul a correction)) := by
          rw [V.add_comm (V.mul a correction) (V.neg (V.mul b b))]
    _ = V.add (V.add (V.mul a c) (V.neg (V.mul b b)))
        (V.mul a correction) := (V.add_assoc _ _ _).symm

/-- A unit in a valued ring has valuation zero. -/
theorem value_eq_zero_of_unit {R : Type} (V : ValuedCommRing R)
    (a : R) (ha : UnitInverse V a) :
    V.value a = some 0 := by
  have hproduct : V.value (V.mul a ha.inverse) = some 0 := by
    rw [ha.mul_right_inv, V.value_one]
  rw [V.value_mul] at hproduct
  cases hvalue : V.value a <;> cases hinverse : V.value ha.inverse <;>
    simp [hvalue, hinverse, addE] at hproduct ⊢ <;> omega

/-- A positive-valuation perturbation cannot change the valuation of a unit.
This is the valuation-theoretic endpoint needed for equal-scale determinant
updates; the matrix calculation must separately certify positivity. -/
theorem value_add_eq_zero_of_unit_and_positive {R : Type}
    (V : ValuedCommRing R) (a b : R)
    (ha : UnitInverse V a)
    (hb : ∃ n : Nat, 0 < n ∧ V.value b = some n) :
    V.value (V.add a b) = some 0 := by
  obtain ⟨n, hn, hvalue⟩ := hb
  have hunit : V.value a = some 0 := value_eq_zero_of_unit V a ha
  have hne : V.value a ≠ V.value b := by
    rw [hunit, hvalue]
    intro h
    cases h
    omega
  rw [V.add_value_of_ne a b hne, hunit, hvalue]
  simp [minE]

/-- Adding any element of positive or infinite valuation to a unit preserves
value zero. The infinite case includes a zero correction. -/
theorem value_add_eq_zero_of_unit_and_nonunit {R : Type}
    (V : ValuedCommRing R) (a b : R)
    (ha : V.value a = some 0)
    (hb : leE (some 1) (V.value b)) :
    V.value (V.add a b) = some 0 := by
  cases hvalue : V.value b with
  | none =>
      have hzero : b = V.zero := (V.value_eq_infinity_iff b).mp hvalue
      rw [hzero, V.add_zero, ha]
  | some n =>
      have hn : 1 ≤ n := by simpa [leE, hvalue] using hb
      have hne : V.value a ≠ V.value b := by
        rw [ha, hvalue]
        intro heq
        cases heq
        omega
      rw [V.add_value_of_ne a b hne, ha, hvalue]
      simp [minE]

/-- The first-coordinate rank-one update preserves determinant value zero
when the normalized block is unimodular and the opposite diagonal entry is
in the maximal ideal (positive valuation). -/
theorem binaryDeterminant_update_first_preserves_unit {R : Type}
    (V : ValuedCommRing R) (a b c correction : R)
    (hunit : UnitInverse V (binaryDeterminant V a b c))
    (hc : leE (some 1) (V.value c)) :
    V.value (binaryDeterminant V (V.add a correction) b c) = some 0 := by
  have hdet : V.value (binaryDeterminant V a b c) = some 0 :=
    value_eq_zero_of_unit V _ hunit
  have hcorrection :
      leE (some 1) (V.value (V.mul correction c)) := by
    rw [V.value_mul]
    exact leE_trans hc (leE_addE_right _ _)
  rw [binaryDeterminant_update_first]
  exact value_add_eq_zero_of_unit_and_nonunit V _ _ hdet hcorrection

/-- The second-coordinate version of the equal-scale determinant update. -/
theorem binaryDeterminant_update_second_preserves_unit {R : Type}
    (V : ValuedCommRing R) (a b c correction : R)
    (hunit : UnitInverse V (binaryDeterminant V a b c))
    (ha : leE (some 1) (V.value a)) :
    V.value (binaryDeterminant V a b (V.add c correction)) = some 0 := by
  have hdet : V.value (binaryDeterminant V a b c) = some 0 :=
    value_eq_zero_of_unit V _ hunit
  have hcorrection :
      leE (some 1) (V.value (V.mul a correction)) := by
    rw [V.value_mul]
    exact leE_trans ha (leE_addE_left _ _)
  rw [binaryDeterminant_update_second]
  exact value_add_eq_zero_of_unit_and_nonunit V _ _ hdet hcorrection

/-- If the minimum coefficient value of a scaled binary block is strictly
above its common scale, then both normalized diagonal coefficients lie in
the maximal ideal. The coefficient minimum is the represented-norm minimum
by binaryQuadraticForm_minimum_attained. -/
theorem binaryDiagonal_values_positive_of_norm_min_gt_scale {R : Type}
    (V : ValuedCommRing R) (p a b c : R) (t n : Nat)
    (hp : V.value p = some t)
    (hmin : minE (V.value (V.mul p a))
      (minE (V.value (doubledCross V (V.mul p b)))
        (V.value (V.mul p c))) = some n)
    (htn : t < n) :
    leE (some 1) (V.value a) ∧ leE (some 1) (V.value c) := by
  have hminlt : ltE (some t)
      (minE (V.value (V.mul p a))
        (minE (V.value (doubledCross V (V.mul p b)))
          (V.value (V.mul p c)))) := by
    have htn' : ltE (some t) (some n) := by simpa [ltE] using htn
    rw [← hmin] at htn'
    exact htn'
  have hfirst : ltE (some t) (V.value (V.mul p a)) :=
    ltE_min_left hminlt
  have hlast : ltE (some t) (V.value (V.mul p c)) :=
    ltE_min_right (ltE_min_right hminlt)
  have hfactor (x : R) (hx : ltE (some t) (V.value (V.mul p x))) :
      leE (some 1) (V.value x) := by
    rw [V.value_mul, hp] at hx
    cases hvalue : V.value x with
    | none => simp [leE]
    | some m =>
        have htm : t < t + m := by
          simp only [ltE, addE, hvalue] at hx
          exact hx
        have hm : 1 ≤ m := by omega
        exact (by simpa [leE] using hm)
  exact ⟨hfactor a hfirst, hfactor c hlast⟩

/-- Equal-scale first-coordinate recipient update: the strict norm-minimum
gap forces the opposite diagonal entry into the maximal ideal, so the
rank-one update leaves the normalized determinant a unit. -/
theorem binaryDeterminant_equal_scale_update_first {R : Type}
    (V : ValuedCommRing R) (p a b c correction : R) (t n : Nat)
    (hp : V.value p = some t)
    (hmin : minE (V.value (V.mul p a))
      (minE (V.value (doubledCross V (V.mul p b)))
        (V.value (V.mul p c))) = some n)
    (htn : t < n)
    (hunit : UnitInverse V (binaryDeterminant V a b c)) :
    V.value (binaryDeterminant V (V.add a correction) b c) = some 0 := by
  have hdiag := binaryDiagonal_values_positive_of_norm_min_gt_scale
    V p a b c t n hp hmin htn
  exact binaryDeterminant_update_first_preserves_unit
    V a b c correction hunit hdiag.2

/-- Equal-scale second-coordinate recipient update. -/
theorem binaryDeterminant_equal_scale_update_second {R : Type}
    (V : ValuedCommRing R) (p a b c correction : R) (t n : Nat)
    (hp : V.value p = some t)
    (hmin : minE (V.value (V.mul p a))
      (minE (V.value (doubledCross V (V.mul p b)))
        (V.value (V.mul p c))) = some n)
    (htn : t < n)
    (hunit : UnitInverse V (binaryDeterminant V a b c)) :
    V.value (binaryDeterminant V a b (V.add c correction)) = some 0 := by
  have hdiag := binaryDiagonal_values_positive_of_norm_min_gt_scale
    V p a b c t n hp hmin htn
  exact binaryDeterminant_update_second_preserves_unit
    V a b c correction hunit hdiag.1

/-- The n-th uniformizer power has valuation n when the uniformizer has
valuation one. -/
def ringPower {R : Type} (V : ValuedCommRing R) (pi : R) : Nat → R
  | 0 => V.one
  | n + 1 => V.mul (ringPower V pi n) pi

theorem value_ringPower {R : Type} (V : ValuedCommRing R)
    (pi : R) (hpi : V.value pi = some 1) (n : Nat) :
    V.value (ringPower V pi n) = some n := by
  induction n with
  | zero =>
      simp [ringPower, V.value_one]
  | succ n ih =>
      rw [ringPower, V.value_mul, ih, hpi]
      rfl

/-- Effective determinant valuation for a scale-t binary block, provided
its normalized determinant is a unit. The theorem covers equal diagonal
scales and does not choose or invert a Gram pivot. -/
theorem binaryDeterminant_value_eq_twice_scale {R : Type}
    (V : ValuedCommRing R) (pi a b c : R) (t : Nat)
    (hpi : V.value pi = some 1)
    (hunit : UnitInverse V (binaryDeterminant V a b c)) :
    V.value (binaryDeterminant V
      (V.mul (ringPower V pi t) a)
      (V.mul (ringPower V pi t) b)
      (V.mul (ringPower V pi t) c)) = some (2 * t) := by
  have hscale : V.value (ringPower V pi t) = some t :=
    value_ringPower V pi hpi t
  have hdet : V.value (binaryDeterminant V a b c) = some 0 :=
    value_eq_zero_of_unit V _ hunit
  rw [binaryDeterminant_scale V (ringPower V pi t) a b c,
    V.value_mul, V.value_mul, hscale, hdet]
  simp [addE]
  omega

theorem binaryProjectionValue_eq_determinant_difference {R : Type}
    (V : ValuedCommRing R) (a b c : R) (u d : Nat)
    (ha : V.value a = some u)
    (hd : V.value (sub V (V.mul a c) (V.mul b b)) = some d) :
    binaryProjectionValue V a b c =
      some (Int.ofNat d - Int.ofNat u) := by
  have hscaledValue :
      V.value (binaryQuadraticForm V a b c (V.neg b) a) = some (u + d) := by
    rw [binaryScaledProjection_norm_eq_determinant, V.value_mul, ha, hd, addE]
  simp [binaryProjectionValue, hscaledValue, ha]
  omega

/-- The nonunit orthogonal-projection exponent is now obtained directly from
the normalized determinant unit certificate of a scale-t binary block. -/
theorem scaled_binaryProjectionValue_eq_twice_scale_sub {R : Type}
    (V : ValuedCommRing R) (pi a b c : R) (t u : Nat)
    (hpi : V.value pi = some 1)
    (hunit : UnitInverse V (binaryDeterminant V a b c))
    (ha : V.value (V.mul (ringPower V pi t) a) = some u) :
    binaryProjectionValue V
      (V.mul (ringPower V pi t) a)
      (V.mul (ringPower V pi t) b)
      (V.mul (ringPower V pi t) c) =
        some (Int.ofNat (2 * t) - Int.ofNat u) := by
  have hdet := binaryDeterminant_value_eq_twice_scale V pi a b c t hpi hunit
  exact binaryProjectionValue_eq_determinant_difference V
    (V.mul (ringPower V pi t) a)
    (V.mul (ringPower V pi t) b)
    (V.mul (ringPower V pi t) c) u (2 * t) ha (by
      simpa [binaryDeterminant] using hdet)

/-- Connected improper-binary transfer core. From a normalized determinant
unit, a scale-t uniformizer, the first norm value u, and a strict norm-minimum
gap, it returns the exact determinant valuation, the nonunit projected norm
value 2t-u, and preservation of the recipient determinant under an
equal-scale coordinate update. This theorem deliberately makes no pivot
unit assumption. -/
theorem binaryImproperTransferCore {R : Type}
    (V : ValuedCommRing R) (pi a b c correction : R)
    (t u n : Nat)
    (hpi : V.value pi = some 1)
    (hunit : UnitInverse V (binaryDeterminant V a b c))
    (ha : V.value (V.mul (ringPower V pi t) a) = some u)
    (hmin : minE (V.value (V.mul (ringPower V pi t) a))
      (minE (V.value (doubledCross V (V.mul (ringPower V pi t) b)))
        (V.value (V.mul (ringPower V pi t) c))) = some n)
    (htn : t < n) :
    V.value (binaryDeterminant V
      (V.mul (ringPower V pi t) a)
      (V.mul (ringPower V pi t) b)
      (V.mul (ringPower V pi t) c)) = some (2 * t) ∧
    binaryProjectionValue V
      (V.mul (ringPower V pi t) a)
      (V.mul (ringPower V pi t) b)
      (V.mul (ringPower V pi t) c) =
        some (Int.ofNat (2 * t) - Int.ofNat u) ∧
    V.value (binaryDeterminant V (V.add a correction) b c) = some 0 := by
  exact ⟨
    binaryDeterminant_value_eq_twice_scale V pi a b c t hpi hunit,
    scaled_binaryProjectionValue_eq_twice_scale_sub V pi a b c t u hpi hunit ha,
    binaryDeterminant_equal_scale_update_first V
      (ringPower V pi t) a b c correction t n
      (value_ringPower V pi hpi t) hmin htn hunit⟩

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
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryForm_mem_coefficientIdeal
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryNormIdeal_eq_coefficientIdeal
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryOrthogonalProjection_is_orthogonal
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryProjection_scale_eq_determinant
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryScaledProjection_norm_eq_determinant
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryProjectionValue_eq_determinant_difference
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.mul_sub_left
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.mul_pair_scale
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_scale
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_update_first
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_update_second
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.value_eq_zero_of_unit
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.value_add_eq_zero_of_unit_and_positive
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.value_add_eq_zero_of_unit_and_nonunit
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_update_first_preserves_unit
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_update_second_preserves_unit
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDiagonal_values_positive_of_norm_min_gt_scale
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_equal_scale_update_first
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_equal_scale_update_second
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.value_ringPower
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryDeterminant_value_eq_twice_scale
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.scaled_binaryProjectionValue_eq_twice_scale_sub
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.binaryImproperTransferCore
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.normTransfer_donor_value
#print axioms Scientific.Algebra.ExtendedBinaryNormWitness.normTransfer_recipient_value

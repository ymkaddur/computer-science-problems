import Init

/-!
# Positive product certificates

Exact finite algebraic interface for products of approximated nonnegative
factors. Natural numerators permit rational certificates by clearing the
positive denominator of each factor. No probability, real-power, or
stopping-time assertion is made by this module.
-/

namespace PositiveProductCertificate

structure Factor where
  exactValue : Nat
  approximation : Nat
  error : Nat
  deriving Repr

def valid (f : Factor) : Prop :=
  f.approximation ≤ f.exactValue ∧
  f.exactValue ≤ f.approximation + f.error

def exactProduct : List Factor → Nat
  | [] => 1
  | f :: fs => f.exactValue * exactProduct fs

def approxProduct : List Factor → Nat
  | [] => 1
  | f :: fs => f.approximation * approxProduct fs

/-- Sum of single-factor errors multiplied by exact remaining factors.
    The recurrence computes the certificate without listing paths or
    expanding a product into exponentially many error monomials. -/
def errorBudget : List Factor → Nat
  | [] => 0
  | f :: fs =>
      f.error * exactProduct fs + f.exactValue * errorBudget fs

def validList : List Factor → Prop
  | [] => True
  | f :: fs => valid f ∧ validList fs

/-- Both sides of the same product contract are preserved, including
    zero factors and empty products. -/
theorem product_bounds (fs : List Factor) (h : validList fs) :
    approxProduct fs ≤ exactProduct fs ∧
    exactProduct fs ≤ approxProduct fs + errorBudget fs := by
  induction fs with
  | nil => simp [exactProduct, approxProduct, errorBudget]
  | cons f fs ih =>
    have hf : valid f ∧ validList fs := h
    have hl := (ih hf.2).1
    have hu := (ih hf.2).2
    have ha := hf.1.1
    have he := hf.1.2
    constructor
    · exact Nat.mul_le_mul ha hl
    · change f.exactValue * exactProduct fs ≤
        f.approximation * approxProduct fs +
          (f.error * exactProduct fs + f.exactValue * errorBudget fs)
      calc
        _ ≤ (f.approximation + f.error) * exactProduct fs :=
          Nat.mul_le_mul_right _ he
        _ = f.approximation * exactProduct fs + f.error * exactProduct fs :=
          Nat.add_mul _ _ _
        _ ≤ f.approximation * (approxProduct fs + errorBudget fs) +
            f.error * exactProduct fs :=
          Nat.add_le_add_right (Nat.mul_le_mul_left _ hu) _
        _ = f.approximation * approxProduct fs +
            (f.error * exactProduct fs + f.approximation * errorBudget fs) := by
          rw [Nat.mul_add, Nat.add_assoc,
            Nat.add_comm (f.approximation * errorBudget fs)
              (f.error * exactProduct fs)]
        _ ≤ _ := Nat.add_le_add_left
          (Nat.add_le_add_left (Nat.mul_le_mul_right _ ha) _) _

end PositiveProductCertificate

#print axioms PositiveProductCertificate.product_bounds

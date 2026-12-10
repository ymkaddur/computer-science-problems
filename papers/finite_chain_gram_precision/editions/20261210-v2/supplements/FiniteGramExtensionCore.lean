import Init

/-!
Candidate only: not executed or kernel checked.
A scalar socle-preservation identity for the finite saturation normalization,
and concrete modular regressions. The matrix assembly, Smith theorem,
classification dependencies, and complete constructor are outside this module.
-/

namespace FiniteGramExtensionCore

structure Ops (R : Type) where
  zero : R
  add : R → R → R
  mul : R → R → R
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  mul_comm : ∀ a b, mul a b = mul b a
  mul_add : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  zero_mul : ∀ a, mul zero a = zero
  mul_zero : ∀ a, mul a zero = zero
  add_zero : ∀ a, add a zero = a

theorem scalarSocleNormalization {R : Type} (S : Ops R)
    (p a z c b v : R)
    (hpair : S.mul p b = S.mul c v)
    (hann : S.mul p (S.mul z c) = S.zero) :
    S.mul p (S.mul p
      (S.add a (S.add (S.add (S.mul z b) (S.mul z b))
        (S.mul (S.mul z c) z)))) =
      S.mul p (S.mul p a) := by
  have hlin : S.mul p (S.mul p (S.mul z b)) = S.zero := by
    calc
      S.mul p (S.mul p (S.mul z b)) =
          S.mul p (S.mul z (S.mul p b)) := by
            rw [← S.mul_assoc p z b, S.mul_comm p z, S.mul_assoc z p b]
      _ = S.mul p (S.mul z (S.mul c v)) := by rw [hpair]
      _ = S.mul (S.mul p (S.mul z c)) v := by
            rw [← S.mul_assoc z c v, ← S.mul_assoc p (S.mul z c) v]
      _ = S.zero := by rw [hann, S.zero_mul]
  have hquad : S.mul p (S.mul p (S.mul (S.mul z c) z)) = S.zero := by
    calc
      S.mul p (S.mul p (S.mul (S.mul z c) z)) =
          S.mul p (S.mul (S.mul p (S.mul z c)) z) := by
            rw [← S.mul_assoc p (S.mul z c) z]
      _ = S.zero := by rw [hann, S.zero_mul, S.mul_zero]
  simp only [S.mul_add, hlin, hquad, S.add_zero]

-- Exact finite numerical regressions, intentionally unexecuted.
example : ((3 : Int)^2 + (-2)^2) % 8 = 5 := by decide
example : ((3 : Int)*1 + (-2)*(-1)) % 8 = 5 := by decide
example : ((2 : Int)^2*5) % 8 = 4 := by decide
example : ((2 : Int)*5) % 8 = 2 := by decide
example : ((5 : Int)^2 + (-3)^2) % 8 = 2 := by decide
example : ((5 : Int)*1 + (-3)*(-1)) % 8 = 0 := by decide
example : ((1 : Int) - 3*5) % 8 = 2 := by decide

end FiniteGramExtensionCore

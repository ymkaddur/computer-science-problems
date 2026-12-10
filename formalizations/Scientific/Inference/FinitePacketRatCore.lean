import Init
import Scientific.Inference.FinitePacketListSumCore

/-!
# Rational instance for finite-packet list sums

This module supplies the finite-list additive-commutative-monoid interface
for Lean's core rational type. It deliberately imports no Mathlib modules.
The diagnostic Rat API probe remains separate from this reusable instance.
-/

namespace Scientific.Inference.FinitePacketRatCore

open Scientific.Inference.FinitePacketListSumCore

universe u v

instance : Scientific.Inference.FinitePacketListSumCore.ListAddCommMonoid Rat where
  add_assoc := Rat.add_assoc
  zero_add := Rat.zero_add
  add_zero := Rat.add_zero
  add_comm := Rat.add_comm

theorem rat_sumList_add {α : Type u} (xs : List α) (f g : α → Rat) :
    sumList xs (fun a => f a + g a) = sumList xs f + sumList xs g := by
  exact sumList_add xs f g

theorem rat_finite_double_sum_commute {α : Type u} {β : Type v}
    (xs : List α) (ys : List β) (f : α → β → Rat) :
    sumList xs (fun a => sumList ys (fun b => f a b)) =
      sumList ys (fun b => sumList xs (fun a => f a b)) := by
  exact finite_double_sum_commute xs ys f

#print axioms rat_sumList_add
#print axioms rat_finite_double_sum_commute

end Scientific.Inference.FinitePacketRatCore

import Init

/-!
# Finite-packet list-sum core

Finite sums are represented by explicit lists rather than `Finset`/`Fintype`.
This keeps the algebraic interchange lemma inside Lean's `Init` import graph,
separate from the Mathlib ordered-field and stationary-kernel modules.
-/

namespace Scientific.Inference.FinitePacketListSumCore

universe u v w

class ListAddCommMonoid (M : Type v) extends Zero M, Add M where
  add_assoc : ∀ a b c : M, (a + b) + c = a + (b + c)
  zero_add : ∀ a : M, 0 + a = a
  add_zero : ∀ a : M, a + 0 = a
  add_comm : ∀ a b : M, a + b = b + a

def sumList {α : Type u} {M : Type v} [ListAddCommMonoid M]
    (xs : List α) (f : α → M) : M :=
  match xs with
  | [] => 0
  | a :: rest => f a + sumList rest f

theorem sumList_zero {α : Type u} {M : Type v} [ListAddCommMonoid M]
    (xs : List α) : sumList xs (fun _ => (0 : M)) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
      change (0 : M) + sumList xs (fun _ => (0 : M)) = 0
      rw [ih, ListAddCommMonoid.add_zero]

theorem sumList_add {α : Type u} {M : Type v} [ListAddCommMonoid M]
    (xs : List α) (f g : α → M) :
    sumList xs (fun a => f a + g a) = sumList xs f + sumList xs g := by
  induction xs with
  | nil =>
      change (0 : M) = 0 + 0
      rw [ListAddCommMonoid.zero_add]
  | cons a xs ih =>
      change (f a + g a) + sumList xs (fun a => f a + g a) =
        (f a + sumList xs f) + (g a + sumList xs g)
      rw [ih]
      calc
        (f a + g a) + (sumList xs f + sumList xs g) =
            f a + (g a + (sumList xs f + sumList xs g)) :=
              ListAddCommMonoid.add_assoc _ _ _
        _ = f a + ((g a + sumList xs f) + sumList xs g) := by
              exact congrArg (fun z => f a + z)
                (ListAddCommMonoid.add_assoc (g a) (sumList xs f) (sumList xs g)).symm
        _ = f a + ((sumList xs f + g a) + sumList xs g) := by
              exact congrArg (fun z => f a + (z + sumList xs g))
                (ListAddCommMonoid.add_comm (g a) (sumList xs f))
        _ = (f a + sumList xs f) + (g a + sumList xs g) := by
              calc
                f a + ((sumList xs f + g a) + sumList xs g) =
                    (f a + (sumList xs f + g a)) + sumList xs g :=
                      (ListAddCommMonoid.add_assoc _ _ _).symm
                _ = ((f a + sumList xs f) + g a) + sumList xs g := by
                      exact congrArg (fun z => z + sumList xs g)
                        (ListAddCommMonoid.add_assoc (f a) (sumList xs f) (g a)).symm
                _ = (f a + sumList xs f) + (g a + sumList xs g) :=
                      ListAddCommMonoid.add_assoc _ _ _

theorem finite_double_sum_commute {α : Type u} {β : Type v} {M : Type w} [ListAddCommMonoid M]
    (xs : List α) (ys : List β) (f : α → β → M) :
    sumList xs (fun a => sumList ys (fun b => f a b)) =
      sumList ys (fun b => sumList xs (fun a => f a b)) := by
  induction xs with
  | nil =>
      change 0 = sumList ys (fun _ => (0 : M))
      exact (sumList_zero ys).symm
  | cons a xs ih =>
      change sumList ys (fun b => f a b) +
          sumList xs (fun a => sumList ys (fun b => f a b)) =
        sumList ys (fun b => f a b + sumList xs (fun a => f a b))
      rw [ih]
      exact (sumList_add ys (fun b => f a b) (fun b => sumList xs (fun a => f a b))).symm

#print axioms Scientific.Inference.FinitePacketListSumCore.sumList_add
#print axioms Scientific.Inference.FinitePacketListSumCore.finite_double_sum_commute

end Scientific.Inference.FinitePacketListSumCore

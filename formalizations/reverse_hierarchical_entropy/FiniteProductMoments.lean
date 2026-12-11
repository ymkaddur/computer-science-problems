import FiniteSerialIdeal

/-! Exact second moment of a finite product of centered scalar laws.
The product is constructed, not an independence assumption about the
ordinary waiting times of the serial machine. -/
namespace ReverseHierarchicalEntropy.FiniteProductMoments
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteSerialIdeal

def sumLaw {W : Type} (A : WeightAlgebra W) : List (FiniteLaw A W) → FiniteLaw A W
  | [] => lawPure A.zero
  | l::ls => lawBind l (fun x => lawMap (A.add x) (sumLaw A ls))

def meanSum {W : Type} (A : WeightAlgebra W) : List (FiniteLaw A W) → W
  | [] => A.zero
  | l::ls => A.add (expectation A l id) (meanSum A ls)

def square {W : Type} (A : WeightAlgebra W) (x : W) : W := A.mul x x

def momentSum {W : Type} (A : WeightAlgebra W) : List (FiniteLaw A W) → W
  | [] => A.zero
  | l::ls => A.add (expectation A l (square A)) (momentSum A ls)

theorem sumLaw_nonnegative {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (ls : List (FiniteLaw A W))
    (h : ∀ l ∈ ls, Nonnegative O l) : Nonnegative O (sumLaw A ls) := by
  induction ls with
  | nil => exact nonnegative_pure O _
  | cons l ls ih =>
    change Nonnegative O (lawBind l (fun x => lawMap (A.add x) (sumLaw A ls)))
    apply nonnegative_bind O _ _ (h l (by simp))
    intro x
    exact ReverseHierarchicalEntropy.FiniteCompiledSerialBudget.lawMap_nonnegative O
      _ (ih (fun z hz => h z (by simp [hz]))) _

theorem sumLaw_mean {W : Type} (A : WeightAlgebra W) (ls : List (FiniteLaw A W)) :
    expectation A (sumLaw A ls) id = meanSum A ls := by
  induction ls with
  | nil => exact expectation_pure A _ _
  | cons l ls ih =>
    change expectation A (lawBind l (fun x => lawMap (A.add x) (sumLaw A ls))) id =
      A.add (expectation A l id) (meanSum A ls)
    rw [expectation_bind]
    have h : (fun x => expectation A (lawMap (A.add x) (sumLaw A ls)) id) =
        (fun x => A.add x (meanSum A ls)) := by
      funext x
      rw [expect_map]
      change expectation A (sumLaw A ls) (fun y => A.add x y) = _
      rw [expectation_add, expect_const]
      exact congrArg (A.add x) ih
    rw [h, expectation_add, expect_const]
    rfl

theorem centered_mean_zero {W : Type} (A : WeightAlgebra W)
    (ls : List (FiniteLaw A W)) (h : ∀ l ∈ ls, expectation A l id = A.zero) :
    expectation A (sumLaw A ls) id = A.zero := by
  rw [sumLaw_mean]
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    change A.add (expectation A l id) (meanSum A ls) = A.zero
    rw [h l (by simp), ih (fun z hz => h z (by simp [hz])), A.zero_add]

theorem square_add {W : Type} (A : WeightAlgebra W) (x y : W) :
    square A (A.add x y) =
      A.add (A.add (square A x) (square A y)) (A.add (A.mul x y) (A.mul y x)) := by
  unfold square
  rw [A.left_distrib, A.right_distrib, A.right_distrib]
  calc
    A.add (A.add (A.mul x x) (A.mul y x)) (A.add (A.mul x y) (A.mul y y)) =
        A.add (A.add (A.mul x x) (A.mul y y)) (A.add (A.mul x y) (A.mul y x)) := by
      rw [A.add_comm (A.mul x y) (A.mul y y), add_four, A.add_comm (A.mul y x) (A.mul x y)]

theorem square_shift_reader {W : Type} (A : WeightAlgebra W)
    (comm : ∀ x y, A.mul x y = A.mul y x) (l : FiniteLaw A W)
    (hm : expectation A l id = A.zero) (x : W) :
    expectation A l (fun y => square A (A.add x y)) =
      A.add (square A x) (expectation A l (square A)) := by
  have he : (fun y => square A (A.add x y)) =
      (fun y => A.add (A.add (square A x) (square A y)) (A.add (A.mul x y) (A.mul y x))) := by
    funext y
    exact square_add A x y
  rw [he, expectation_add, expectation_add, expectation_add, expect_const]
  have hl := expect_scaleReader A comm l x id
  have hr := expectation_scale_right A l id x
  change expectation A l (fun y => A.mul x y) = A.mul x (expectation A l id) at hl
  change expectation A l (fun y => A.mul y x) = A.mul (expectation A l id) x at hr
  rw [hl, hr, hm, A.mul_zero, A.zero_mul, A.zero_add, A.add_zero]

theorem centered_second_moment {W : Type} (A : WeightAlgebra W)
    (comm : ∀ x y, A.mul x y = A.mul y x) (ls : List (FiniteLaw A W))
    (h : ∀ l ∈ ls, expectation A l id = A.zero) :
    expectation A (sumLaw A ls) (square A) = momentSum A ls := by
  induction ls with
  | nil => simp [sumLaw, expectation_pure, momentSum, square, A.zero_mul]
  | cons l ls ih =>
    have ht : ∀ z ∈ ls, expectation A z id = A.zero := fun z hz => h z (by simp [hz])
    change expectation A (lawBind l (fun x => lawMap (A.add x) (sumLaw A ls))) (square A) =
      A.add (expectation A l (square A)) (momentSum A ls)
    rw [expectation_bind]
    have he : (fun x => expectation A (lawMap (A.add x) (sumLaw A ls)) (square A)) =
        (fun x => A.add (square A x) (momentSum A ls)) := by
      funext x
      rw [expect_map, square_shift_reader A comm _ (centered_mean_zero A ls ht), ih ht]
    rw [he, expectation_add, expect_const]

theorem second_moment_event {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (comm : ∀ x y, A.mul x y = A.mul y x)
    (ls : List (FiniteLaw A W)) (hw : ∀ l ∈ ls, Nonnegative O l)
    (h : ∀ l ∈ ls, expectation A l id = A.zero) (bad : W → Bool) (r : W)
    (hpoint : ∀ x, O.le (A.mul r (indicator A bad x)) (square A x)) :
    O.le (A.mul r (expectation A (sumLaw A ls) (indicator A bad))) (momentSum A ls) := by
  have hh := expect_le O (sumLaw A ls) (sumLaw_nonnegative O ls hw)
    (fun x => A.mul r (indicator A bad x)) (square A) hpoint
  rw [expect_scaleReader A comm, centered_second_moment A comm ls h] at hh
  exact hh

end ReverseHierarchicalEntropy.FiniteProductMoments

#print axioms ReverseHierarchicalEntropy.FiniteProductMoments.sumLaw_mean
#print axioms ReverseHierarchicalEntropy.FiniteProductMoments.centered_second_moment
#print axioms ReverseHierarchicalEntropy.FiniteProductMoments.second_moment_event

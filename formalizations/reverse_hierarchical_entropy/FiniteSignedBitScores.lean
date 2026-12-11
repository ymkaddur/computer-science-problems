import FiniteActivePerturbation
import FiniteMarkedParityBridge

/-! Signed score arithmetic, deliberately independent of the normalization
algorithm of a concrete rational representation. -/
namespace ReverseHierarchicalEntropy.FiniteSignedBitScores
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteActivePerturbation
set_option maxHeartbeats 20000

def sq {W : Type} (A : WeightAlgebra W) (x : W) : W := A.mul x x

structure SignedOps {W : Type} {A : WeightAlgebra W} (O : WeightOrder A) where
  neg : W → W
  add_neg : ∀ x, A.add x (neg x) = A.zero
  neg_add : ∀ x y, neg (A.add x y) = A.add (neg x) (neg y)
  neg_neg : ∀ x, neg (neg x) = x
  neg_mul : ∀ x y, A.mul (neg x) y = neg (A.mul x y)
  nonneg_total : ∀ x, O.le A.zero x ∨ O.le A.zero (neg x)

def bitScore {W : Type} (A : WeightAlgebra W) (c : W) (b : Bool) : W :=
  if b then A.add c c else A.zero

def bitMean {W : Type} {A : WeightAlgebra W} (law : FiniteLaw A Bool) (c : W) : W :=
  expectation A law (bitScore A c)

def bitCentered {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (law : FiniteLaw A Bool) (c : W) (b : Bool) : W :=
  A.add (bitScore A c b) (N.neg (bitMean law c))

theorem bit_centered {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (law : FiniteLaw A Bool) (c : W) :
    expectation A (lawMap (bitCentered N law c) law) id = A.zero := by
  rw [expect_map]
  change expectation A law (fun b => A.add (bitScore A c b) (N.neg (bitMean law c))) = _
  rw [expectation_add, expect_const]
  exact N.add_neg _

theorem square_neg {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (comm : ∀ x y, A.mul x y = A.mul y x) (x : W) :
    A.mul (N.neg x) (N.neg x) = A.mul x x := by
  rw [N.neg_mul, comm x (N.neg x), N.neg_mul, N.neg_neg]

theorem square_nonnegative {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (comm : ∀ x y, A.mul x y = A.mul y x) (x : W) :
    O.le A.zero (A.mul x x) := by
  rcases N.nonneg_total x with hx | hx
  · exact O.mul_nonnegative _ _ hx hx
  · have h := O.mul_nonnegative _ _ hx hx
    rw [square_neg N comm x] at h
    exact h

theorem centered_shift {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (m c x : W) :
    A.add (A.add m (N.neg c)) (A.add x (N.neg m)) = A.add x (N.neg c) := by
  rw [A.add_comm x (N.neg m), add_four, N.add_neg, A.zero_add, A.add_comm (N.neg c) x]

theorem bit_mid_square {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (comm : ∀ x y, A.mul x y = A.mul y x) (c : W) (b : Bool) :
    sq A (A.add (bitScore A c b) (N.neg c)) = A.mul c c := by
  cases b with
  | false =>
    change sq A (A.add A.zero (N.neg c)) = _
    rw [A.zero_add]
    exact square_neg N comm c
  | true =>
    change sq A (A.add (A.add c c) (N.neg c)) = _
    rw [A.add_assoc, N.add_neg, A.add_zero]
    rfl

/-! The local square/shift identity is written against the small finite-law
interface; this avoids importing the entire serial compiler merely to
check its scalar algebra. -/
theorem square_shift {W : Type} (A : WeightAlgebra W)
    (comm : ∀ x y, A.mul x y = A.mul y x) (law : FiniteLaw A W)
    (hm : expectation A law id = A.zero) (x : W) :
    expectation A law (fun y => sq A (A.add x y)) =
      A.add (sq A x) (expectation A law (sq A)) := by
  have he (y : W) : sq A (A.add x y) =
      A.add (A.add (sq A x) (sq A y))
        (A.add (A.mul x y) (A.mul y x)) := by
    unfold sq
    rw [A.left_distrib, A.right_distrib, A.right_distrib]
    calc
      A.add (A.add (A.mul x x) (A.mul y x)) (A.add (A.mul x y) (A.mul y y)) =
        A.add (A.add (A.mul x x) (A.mul y y)) (A.add (A.mul y x) (A.mul x y)) := by
          rw [A.add_comm (A.mul x y) (A.mul y y), add_four]
      _ = _ := by rw [A.add_comm (A.mul y x) (A.mul x y)]
  have he' : (fun y => sq A (A.add x y)) =
      (fun y => A.add (A.add (sq A x) (sq A y))
        (A.add (A.mul x y) (A.mul y x))) := funext he
  rw [he', expectation_add, expectation_add, expectation_add, expect_const]
  have hl := expect_scaleReader A comm law x id
  have hr := expectation_scale_right A law id x
  change expectation A law (fun y => A.mul x y) = A.mul x (expectation A law id) at hl
  change expectation A law (fun y => A.mul y x) = A.mul (expectation A law id) x at hr
  rw [hl, hr, hm, A.mul_zero, A.zero_mul, A.zero_add, A.add_zero]

theorem bit_variance {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (comm : ∀ x y, A.mul x y = A.mul y x)
    (law : FiniteLaw A Bool) (c : W) :
    O.le (expectation A (lawMap (bitCentered N law c) law) (sq A)) (A.mul c c) := by
  let m := bitMean law c
  let l := lawMap (bitCentered N law c) law
  let x := A.add m (N.neg c)
  have he := square_shift A comm l (bit_centered N law c) x
  have hshift : expectation A l (fun y => sq A (A.add x y)) = A.mul c c := by
    unfold l
    rw [expect_map]
    have hf : (fun b => sq A (A.add x (bitCentered N law c b))) =
        (fun _ => A.mul c c) := by
      funext b
      change sq A (A.add (A.add m (N.neg c))
        (A.add (bitScore A c b) (N.neg m))) = _
      rw [centered_shift N]
      exact bit_mid_square N comm c b
    rw [hf, expect_const]
  rw [hshift] at he
  have hh := O.add_mono A.zero (sq A x)
    (expectation A l (sq A)) (expectation A l (sq A))
    (square_nonnegative N comm x) (O.refl _)
  rw [A.zero_add, ← he] at hh
  exact hh

theorem square_ge_gap {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (comm : ∀ x y, A.mul x y = A.mul y x)
    (h z : W) (hh : O.le A.zero h) (hz : O.le h z ∨ O.le h (N.neg z)) :
    O.le (sq A h) (sq A z) := by
  have hmono (v : W) (hv : O.le h v) : O.le (A.mul h h) (A.mul v v) := by
    have h1 := O.mul_mono_left h h v hh hv
    have h2 := O.mul_mono_left v h v (O.trans _ _ _ hh hv) hv
    rw [comm v h] at h2
    exact O.trans _ _ _ h1 h2
  rcases hz with hp | hn
  · exact hmono z hp
  · have he := hmono (N.neg z) hn
    rw [square_neg N comm z] at he
    exact he

def countWeight {W : Type} (A : WeightAlgebra W) (n : Nat) : W :=
  repeatedAdd A A.one n

theorem countWeight_add {W : Type} (A : WeightAlgebra W) (a b : Nat) :
    countWeight A (a+b) = A.add (countWeight A a) (countWeight A b) := by
  induction b with
  | zero => exact (A.add_zero _).symm
  | succ b ih =>
    change A.add (countWeight A (a+b)) A.one =
      A.add (countWeight A a) (A.add (countWeight A b) A.one)
    rw [ih, A.add_assoc]

theorem countWeight_nonnegative {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (n : Nat) : O.le A.zero (countWeight A n) := by
  induction n with
  | zero => exact O.refl _
  | succ n ih =>
    have h := O.add_mono _ _ _ _ ih O.zero_le_one
    rw [A.zero_add] at h
    exact h

theorem countWeight_mono {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) {a b : Nat} (h : a ≤ b) :
    O.le (countWeight A a) (countWeight A b) := by
  have h' : a+(b-a) = b := by omega
  have hh := O.add_mono (countWeight A a) (countWeight A a) A.zero
    (countWeight A (b-a)) (O.refl _) (countWeight_nonnegative O _)
  rw [A.add_zero, ← countWeight_add, h'] at hh
  exact hh

theorem repeatedAdd_mul {W : Type} (A : WeightAlgebra W) (x : W) (t : Nat) :
    repeatedAdd A x t = A.mul (countWeight A t) x := by
  induction t with
  | zero => exact (A.zero_mul x).symm
  | succ t ih =>
    change A.add (repeatedAdd A x t) x = A.mul (A.add (countWeight A t) A.one) x
    rw [ih, A.right_distrib, A.one_mul]

end ReverseHierarchicalEntropy.FiniteSignedBitScores

#print axioms ReverseHierarchicalEntropy.FiniteSignedBitScores.bit_centered
#print axioms ReverseHierarchicalEntropy.FiniteSignedBitScores.bit_variance
#print axioms ReverseHierarchicalEntropy.FiniteSignedBitScores.square_ge_gap
#print axioms ReverseHierarchicalEntropy.FiniteSignedBitScores.countWeight_mono

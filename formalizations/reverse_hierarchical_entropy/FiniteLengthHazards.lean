import FiniteProductMoments
import RatOrderedMassInstance

/-! A normalized hazard table constructed from nonnegative length weights.
The last accepted observation is mandatory. The weights, inverses and
finite recurrences are analysis/program formation, not extra FSM registers. -/
namespace ReverseHierarchicalEntropy.FiniteLengthHazards
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteSerialWork
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler

def mass {W : Type} (A : WeightAlgebra W) (w : Nat → W) : Nat → W
  | 0 => w 0
  | k+1 => A.add (mass A w k) (w (k+1))

theorem mass_nonnegative {W : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (w : Nat → W) (hw : ∀ i, O.le A.zero (w i)) (k : Nat) :
    O.le A.zero (mass A w k) := by
  induction k with
  | zero => exact hw 0
  | succ k ih =>
    have h := O.add_mono A.zero _ A.zero _ ih (hw (k+1))
    simpa [mass, A.zero_add] using h

theorem mass_ge_first {W : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (w : Nat → W) (hw : ∀ i, O.le A.zero (w i)) (k : Nat) :
    O.le (w 0) (mass A w k) := by
  induction k with
  | zero => exact O.refl _
  | succ k ih =>
    have h := O.add_mono _ _ A.zero _ ih (hw (k+1))
    simpa [mass, A.add_zero] using h

theorem mass_ne_zero {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (w : Nat → W) (hw : ∀ i, O.le A.zero (w i))
    (h0 : w 0 ≠ A.zero) (k : Nat) : mass A w k ≠ A.zero := by
  intro h
  have hh := mass_ge_first O w hw k
  rw [h] at hh
  exact h0 (I.antisymm _ _ hh (hw 0))

noncomputable def lengthHazard {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (w : Nat → W) (hw : ∀ i, O.le A.zero (w i))
    (h0 : w 0 ≠ A.zero) : Nat → Coin A
  | 0 => alwaysFalse A
  | k+1 => ⟨A.mul (mass A w k) (I.inv (mass A w (k+1))),
      A.mul (w (k+1)) (I.inv (mass A w (k+1))), by
        rw [← A.right_distrib]
        exact I.right_inverse _ (mass_ne_zero I w hw h0 (k+1))⟩

theorem lengthHazard_nonnegative {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (w : Nat → W) (hw : ∀ i, O.le A.zero (w i))
    (h0 : w 0 ≠ A.zero) (k : Nat) :
    O.le A.zero (lengthHazard I w hw h0 k).p0 ∧
    O.le A.zero (lengthHazard I w hw h0 k).p1 := by
  cases k with
  | zero => exact ⟨O.zero_le_one, O.refl _⟩
  | succ k =>
    have h := I.inverse_nonnegative _ (mass_nonnegative O w hw (k+1))
    exact ⟨O.mul_nonnegative _ _ (mass_nonnegative O w hw k) h,
      O.mul_nonnegative _ _ (hw (k+1)) h⟩

theorem mass_times_ratio {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (m x : W) (hm : m ≠ A.zero) :
    A.mul m (A.mul x (I.inv m)) = x := by
  rw [← A.mul_assoc, I.mul_comm m x, A.mul_assoc, I.right_inverse _ hm, A.mul_one]

theorem hazard_mass_continue {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (w : Nat → W) (hw : ∀ i, O.le A.zero (w i))
    (h0 : w 0 ≠ A.zero) (k : Nat) :
    A.mul (mass A w (k+1)) (lengthHazard I w hw h0 (k+1)).p0 = mass A w k :=
  mass_times_ratio I _ _ (mass_ne_zero I w hw h0 (k+1))

theorem hazard_mass_stop {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (w : Nat → W) (hw : ∀ i, O.le A.zero (w i))
    (h0 : w 0 ≠ A.zero) (k : Nat) :
    A.mul (mass A w (k+1)) (lengthHazard I w hw h0 (k+1)).p1 = w (k+1) :=
  mass_times_ratio I _ _ (mass_ne_zero I w hw h0 (k+1))

def weightedWork {W : Type} (A : WeightAlgebra W) (w : Nat → W) : Nat → W
  | 0 => w 0
  | k+1 => A.add (mass A w (k+1)) (weightedWork A w k)

theorem weighted_work_exact {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (w : Nat → W) (hw : ∀ i, O.le A.zero (w i))
    (h0 : w 0 ≠ A.zero) (k : Nat) :
    A.mul (mass A w k) (acceptedWork (lengthHazard I w hw h0) k) =
      weightedWork A w k := by
  induction k with
  | zero => simp [mass, acceptedWork, weightedWork, A.mul_one]
  | succ k ih =>
    change A.mul (mass A w (k+1)) (A.add A.one
      (A.mul (lengthHazard I w hw h0 (k+1)).p0
        (acceptedWork (lengthHazard I w hw h0) k))) = _
    rw [A.left_distrib, A.mul_one, ← A.mul_assoc, hazard_mass_continue I w hw h0 k, ih]
    rfl

theorem mix_scale_left {W : Type} {A : WeightAlgebra W}
    (comm : ∀ x y, A.mul x y = A.mul y x) (c : Coin A) (m x y : W) :
    A.mul m (mix c x y) = mix c (A.mul m x) (A.mul m y) := by
  unfold mix
  rw [A.left_distrib]
  have h (u v : W) : A.mul m (A.mul u v) = A.mul u (A.mul m v) := by
    rw [← A.mul_assoc, comm m u, A.mul_assoc]
  rw [h, h]

def weightedReader {W : Type} {A : WeightAlgebra W}
    (w : Nat → W) (bit : Coin A) (f : Bool → W) : Nat → Bool → W
  | 0,b => A.mul (w 0) (mix bit (f b) (f (!b)))
  | k+1,b => mix bit
      (A.add (weightedReader w bit f k b) (A.mul (w (k+1)) (f b)))
      (A.add (weightedReader w bit f k (!b)) (A.mul (w (k+1)) (f (!b))))

theorem weighted_reader_exact {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (w : Nat → W) (hw : ∀ i, O.le A.zero (w i))
    (h0 : w 0 ≠ A.zero) (bit : Coin A) (f : Bool → W) (k : Nat) (b : Bool) :
    A.mul (mass A w k)
      (expectation A (terminalLaw bit (lengthHazard I w hw h0) k b) f) =
      weightedReader w bit f k b := by
  induction k generalizing b with
  | zero => simp [terminalLaw, expect_choose, expectation_pure, mass, weightedReader]
  | succ k ih =>
    simp only [terminalLaw, expect_choose, expectation_pure]
    rw [mix_scale_left I.mul_comm]
    have h (z : Bool) :
        A.mul (mass A w (k+1))
          (mix (lengthHazard I w hw h0 (k+1))
            (expectation A (terminalLaw bit (lengthHazard I w hw h0) k z) f) (f z)) =
        A.add (weightedReader w bit f k z) (A.mul (w (k+1)) (f z)) := by
      unfold mix
      rw [A.left_distrib, ← A.mul_assoc, hazard_mass_continue I w hw h0 k,
        ← A.mul_assoc, hazard_mass_stop I w hw h0 k, ih z]
    rw [h b, h (!b)]
    rfl

/-! Actual Shannon program weights, using only natural repeated addition
and an ordered inverse. For an even maximum 2d, weight at remaining index
2l is a_(d-l) and odd indices get zero. -/
def natWeight {W : Type} (A : WeightAlgebra W) (n : Nat) : W :=
  repeatedAdd A A.one n

theorem natWeight_nonnegative {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (n : Nat) : O.le A.zero (natWeight A n) := by
  induction n with
  | zero => exact O.refl _
  | succ n ih =>
    have h := O.add_mono A.zero _ A.zero _ ih O.zero_le_one
    simpa [natWeight, repeatedAdd, A.zero_add] using h

theorem natWeight_ne_zero {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (h01 : A.one ≠ A.zero) (n : Nat) (hn : 0 < n) :
    natWeight A n ≠ A.zero := by
  cases n with
  | zero => omega
  | succ n =>
    intro he
    have h := O.add_mono A.zero (natWeight A n) A.one A.one
      (natWeight_nonnegative O n) (O.refl _)
    change O.le (A.add A.zero A.one) (natWeight A (n+1)) at h
    rw [A.zero_add, he] at h
    exact h01 (I.antisymm _ _ h O.zero_le_one)

def parityWeight {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (d k : Nat) : W :=
  if k % 2 = 0 ∧ k/2 < d then
    I.inv (natWeight A ((2*(d-k/2)-1)*(2*(d-k/2))))
  else A.zero

theorem parityWeight_nonnegative {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (d k : Nat) : O.le A.zero (parityWeight I d k) := by
  unfold parityWeight
  split
  · exact I.inverse_nonnegative _ (natWeight_nonnegative O _)
  · exact O.refl _

theorem parityWeight_first_nonzero {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (h01 : A.one ≠ A.zero) (d : Nat) (hd : 0 < d) :
    parityWeight I d 0 ≠ A.zero := by
  have hp : 0 < (2*d-1)*(2*d) := Nat.mul_pos (by omega) (by omega)
  have hn := natWeight_ne_zero I h01 _ hp
  have hi := I.right_inverse _ hn
  unfold parityWeight
  simp only [Nat.zero_mod, Nat.zero_div, hd, and_self, if_true, Nat.sub_zero]
  intro hz
  rw [hz, A.mul_zero] at hi
  exact h01 hi.symm

noncomputable def parityHazard {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (h01 : A.one ≠ A.zero) (d : Nat) (hd : 0 < d) : Nat → Coin A :=
  lengthHazard I (parityWeight I d) (parityWeight_nonnegative I d)
    (parityWeight_first_nonzero I h01 d hd)

open ReverseHierarchicalEntropy.RatOrderedMassInstance

noncomputable def rationalBlockHazard (p : BlockParams) (r : Nat) : Nat → Coin ratWeight :=
  parityHazard ratInverse (by decide) (blockD p r)
    (by
      unfold blockD ReverseHierarchicalEntropy.ConcreteScheduleRisk.gridDenominator
      exact Nat.mul_pos p.dPositive (Nat.two_pow_pos _))

theorem rationalBlockHazard_ok (p : BlockParams) :
    HazardOK ratOrder (blockStages p (rationalBlockHazard p)) := by
  intro s hs k
  unfold blockStages at hs
  obtain ⟨r, hr, hm⟩ := List.mem_flatMap.mp hs
  obtain ⟨i, hi, he⟩ := List.mem_map.mp hm
  rw [← he]
  have hd : 0 < blockD p r.val := by
    unfold blockD ReverseHierarchicalEntropy.ConcreteScheduleRisk.gridDenominator
    exact Nat.mul_pos p.dPositive (Nat.two_pow_pos _)
  exact lengthHazard_nonnegative ratInverse (parityWeight ratInverse (blockD p r.val))
    (parityWeight_nonnegative ratInverse (blockD p r.val))
    (parityWeight_first_nonzero ratInverse (by decide) (blockD p r.val) hd) k

end ReverseHierarchicalEntropy.FiniteLengthHazards

#print axioms ReverseHierarchicalEntropy.FiniteLengthHazards.weighted_work_exact
#print axioms ReverseHierarchicalEntropy.FiniteLengthHazards.weighted_reader_exact
#print axioms ReverseHierarchicalEntropy.FiniteLengthHazards.parityWeight_first_nonzero
#print axioms ReverseHierarchicalEntropy.FiniteLengthHazards.rationalBlockHazard_ok

import FiniteParityFactory

/-! Three active collection slots, plus two absorbing outputs.
All local potentials are constructed from the input bit law and fixed coins;
the sole inverse premise is an inverse of the explicitly calculated exit mass.
There is no assumed harmonic or work equation. -/
namespace ReverseHierarchicalEntropy.FiniteDisagreementRace

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory (Coin mix mix_same choose expect_choose delay_balance)
open ReverseHierarchicalEntropy.LiteralStateBOS

def agree {W : Type} {A : WeightAlgebra W} (bit : Coin A) : W :=
  A.add (A.mul bit.p0 bit.p0) (A.mul bit.p1 bit.p1)

def disagree {W : Type} {A : WeightAlgebra W} (bit : Coin A) : W :=
  A.add (A.mul bit.p0 bit.p1) (A.mul bit.p1 bit.p0)

theorem pairMix_group {W : Type} {A : WeightAlgebra W} (bit : Coin A) (x y : W) :
    mix bit (mix bit x y) (mix bit y x) =
    A.add (A.mul (agree bit) x) (A.mul (disagree bit) y) := by
  simp only [mix, agree, disagree, A.left_distrib, A.right_distrib, ← A.mul_assoc]
  rw [A.add_comm (A.mul (A.mul bit.p1 bit.p0) y) (A.mul (A.mul bit.p1 bit.p1) x)]
  exact add_four A _ _ _ _

theorem pairMass_norm {W : Type} {A : WeightAlgebra W} (bit : Coin A) :
    A.add (agree bit) (disagree bit) = A.one := by
  have h := pairMix_group bit A.one A.one
  simpa only [mix_same, A.mul_one] using h.symm

def continueMass {W : Type} {A : WeightAlgebra W} (bit beta : Coin A) : W :=
  A.mul (agree bit) beta.p0

def exitMass {W : Type} {A : WeightAlgebra W} (bit beta : Coin A) : W :=
  A.add (A.mul (agree bit) beta.p1) (disagree bit)

theorem exit_continue_norm {W : Type} {A : WeightAlgebra W} (bit beta : Coin A) :
    A.add (exitMass bit beta) (continueMass bit beta) = A.one := by
  unfold exitMass continueMass
  rw [A.add_assoc, A.add_comm (disagree bit) (A.mul (agree bit) beta.p0),
    ← A.add_assoc, ← A.left_distrib, A.add_comm beta.p1 beta.p0,
    beta.norm, A.mul_one, pairMass_norm]

def exitPay {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (f : Bool → W) : W :=
  A.add (A.mul (A.mul (agree bit) beta.p1) (f false))
    (A.mul (disagree bit) (mix gamma (f false) (f true)))

theorem solveBalance {W : Type} {A : WeightAlgebra W} (bit beta : Coin A)
    (inv pay : W) (hinv : A.mul (exitMass bit beta) inv = A.one) :
    A.mul inv pay = A.add (A.mul (continueMass bit beta) (A.mul inv pay)) pay := by
  have h : A.mul (exitMass bit beta) (A.mul inv pay) = pay := by
    rw [← A.mul_assoc, hinv, A.one_mul]
  calc
    A.mul inv pay = A.mul A.one (A.mul inv pay) := (A.one_mul _).symm
    _ = A.mul (A.add (exitMass bit beta) (continueMass bit beta))
        (A.mul inv pay) := by rw [exit_continue_norm]
    _ = A.add pay (A.mul (continueMass bit beta) (A.mul inv pay)) := by
      rw [A.right_distrib, h]
    _ = _ := A.add_comm _ _

abbrev RaceState := (Unit ⊕ Bool) ⊕ Bool

def pairStart : RaceState := Sum.inl (Sum.inl ())
def held (b : Bool) : RaceState := Sum.inl (Sum.inr b)
def done (b : Bool) : RaceState := Sum.inr b

def raceCode : FinCode RaceState := sumCode (sumCode unitCode boolCode) boolCode

theorem raceCard : codeCard raceCode = 5 := by
  simp [raceCode, codeCard_sum, codeCard_unit, codeCard_bool]

def afterBit {W : Type} {A : WeightAlgebra W} (beta gamma : Coin A) :
    RaceState → Bool → FiniteLaw A RaceState
  | Sum.inl (Sum.inl _), b => lawPure (held b)
  | Sum.inl (Sum.inr b), x =>
    if x = b then choose beta (lawPure pairStart) (lawPure (done false))
    else choose gamma (lawPure (done false)) (lawPure (done true))
  | Sum.inr b, _ => lawPure (done b)

def acceptedRow {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (s : RaceState) : FiniteLaw A RaceState :=
  choose bit (afterBit beta gamma s false) (afterBit beta gamma s true)

def ordinaryRow {W : Type} {A : WeightAlgebra W} (hit bit beta gamma : Coin A)
    (s : RaceState) : FiniteLaw A RaceState :=
  choose hit (lawPure s) (acceptedRow bit beta gamma s)

def pairValue {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (inv : W) (f : Bool → W) : W := A.mul inv (exitPay bit beta gamma f)

def harmonicValue {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (inv : W) (f : Bool → W) : RaceState → W
  | Sum.inl (Sum.inl _) => pairValue bit beta gamma inv f
  | Sum.inl (Sum.inr b) =>
    let same := mix beta (pairValue bit beta gamma inv f) (f false)
    let diff := mix gamma (f false) (f true)
    if b then mix bit diff same else mix bit same diff
  | Sum.inr b => f b

theorem pairValue_balance {W : Type} {A : WeightAlgebra W}
    (bit beta gamma : Coin A) (inv : W) (f : Bool → W)
    (hinv : A.mul (exitMass bit beta) inv = A.one) :
    A.add (A.mul (agree bit) (mix beta (pairValue bit beta gamma inv f) (f false)))
      (A.mul (disagree bit) (mix gamma (f false) (f true))) =
      pairValue bit beta gamma inv f := by
  calc
    _ = A.add (A.mul (continueMass bit beta) (pairValue bit beta gamma inv f))
        (exitPay bit beta gamma f) := by
          simp only [continueMass, exitPay, mix, A.left_distrib, A.mul_assoc, A.add_assoc]
    _ = _ := (solveBalance bit beta inv (exitPay bit beta gamma f) hinv).symm

theorem accepted_harmonic {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (inv : W) (f : Bool → W) (hinv : A.mul (exitMass bit beta) inv = A.one)
    (s : RaceState) :
    expectation A (acceptedRow bit beta gamma s) (harmonicValue bit beta gamma inv f) =
      harmonicValue bit beta gamma inv f s := by
  rcases s with (⟨⟩ | b) | b
  · simp [acceptedRow, afterBit, expect_choose, expectation_pure, held, harmonicValue]
    rw [pairMix_group]
    exact pairValue_balance bit beta gamma inv f hinv
  · cases b <;> simp [acceptedRow, afterBit, expect_choose, expectation_pure,
      harmonicValue, pairStart, done]
  · simp [acceptedRow, afterBit, expect_choose, expectation_pure, harmonicValue, done, mix_same]

theorem ordinary_harmonic {W : Type} {A : WeightAlgebra W} (hit bit beta gamma : Coin A)
    (inv : W) (f : Bool → W) (hinv : A.mul (exitMass bit beta) inv = A.one)
    (s : RaceState) :
    expectation A (ordinaryRow hit bit beta gamma s) (harmonicValue bit beta gamma inv f) =
      harmonicValue bit beta gamma inv f s := by
  unfold ordinaryRow
  rw [expect_choose, expectation_pure, accepted_harmonic bit beta gamma inv f hinv, mix_same]

theorem race_horizon_harmonic {W : Type} {A : WeightAlgebra W} (hit bit beta gamma : Coin A)
    (inv : W) (f : Bool → W) (hinv : A.mul (exitMass bit beta) inv = A.one)
    (t : Nat) :
    expectation A (horizonLaw A (ordinaryRow hit bit beta gamma) pairStart t)
      (harmonicValue bit beta gamma inv f) = pairValue bit beta gamma inv f := by
  apply horizon_harmonic A _ _ (fun _ => True) trivial
  · intro _ _ _ _
    exact Or.inr trivial
  · intro s _
    exact ordinary_harmonic hit bit beta gamma inv f hinv s

theorem mix_add_left {W : Type} {A : WeightAlgebra W} (c : Coin A) (k x y : W) :
    mix c (A.add k x) (A.add k y) = A.add k (mix c x y) := by
  unfold mix
  simp only [A.left_distrib]
  rw [add_four, ← A.right_distrib, c.norm, A.one_mul]

def pairWork {W : Type} {A : WeightAlgebra W} (inv : W) : W :=
  A.mul inv (A.add A.one A.one)

def workValue {W : Type} {A : WeightAlgebra W} (bit beta : Coin A) (inv : W) :
    RaceState → W
  | Sum.inl (Sum.inl _) => pairWork (A := A) inv
  | Sum.inl (Sum.inr b) =>
    let same := A.mul beta.p0 (pairWork (A := A) inv)
    A.add A.one (if b then mix bit A.zero same else mix bit same A.zero)
  | Sum.inr _ => A.zero

def active {W : Type} (A : WeightAlgebra W) : RaceState → W
  | Sum.inl _ => A.one
  | Sum.inr _ => A.zero

theorem accepted_work_balance {W : Type} {A : WeightAlgebra W}
    (bit beta gamma : Coin A) (inv : W)
    (hinv : A.mul (exitMass bit beta) inv = A.one) (s : RaceState) :
    workValue bit beta inv s = A.add (active A s)
      (expectation A (acceptedRow bit beta gamma s) (workValue bit beta inv)) := by
  rcases s with (⟨⟩ | b) | b
  · simp [acceptedRow, afterBit, expect_choose, expectation_pure, held, workValue,
      active, mix_add_left]
    rw [pairMix_group, A.mul_zero, A.add_zero]
    have h := solveBalance bit beta inv (A.add A.one A.one) hinv
    rw [A.add_comm (A.mul (continueMass bit beta) (A.mul inv (A.add A.one A.one))),
      A.add_assoc] at h
    simpa only [pairWork, continueMass, A.mul_assoc] using h
  · cases b <;> simp [acceptedRow, afterBit, expect_choose, expectation_pure,
      workValue, active, pairStart, done, mix, A.mul_zero, A.add_zero]
  · simp [acceptedRow, afterBit, expect_choose, expectation_pure, workValue, active,
      done, mix_same, A.zero_add]

theorem ordinary_unit_work_balance {W : Type} {A : WeightAlgebra W}
    (hit bit beta gamma : Coin A) (inv hitInv : W)
    (hinv : A.mul (exitMass bit beta) inv = A.one)
    (hHit : A.mul hit.p1 hitInv = A.one) (s : RaceState) :
    A.mul (workValue bit beta inv s) hitInv =
      A.add (active A s) (expectation A (ordinaryRow hit bit beta gamma s)
        (fun x => A.mul (workValue bit beta inv x) hitInv)) := by
  rw [ReverseHierarchicalEntropy.FiniteParityFactory.expectation_scale_right]
  have h := delay_balance hit _ _ _ (accepted_work_balance bit beta gamma inv hinv s)
  have he : expectation A (ordinaryRow hit bit beta gamma s) (workValue bit beta inv) =
      mix hit (workValue bit beta inv s)
        (expectation A (acceptedRow bit beta gamma s) (workValue bit beta inv)) := by
    unfold ordinaryRow
    rw [expect_choose, expectation_pure]
  rw [← he] at h
  have hh := congrArg (fun x => A.mul x hitInv) h
  rw [A.right_distrib] at hh
  have hc : A.mul (A.mul hit.p1 (active A s)) hitInv = active A s := by
    cases s <;> simp [active, A.mul_one, A.mul_zero, A.zero_mul, hHit]
  rw [hc] at hh
  exact hh

theorem race_horizon_work_balance {W : Type} {A : WeightAlgebra W}
    (hit bit beta gamma : Coin A) (inv hitInv : W)
    (hinv : A.mul (exitMass bit beta) inv = A.one)
    (hHit : A.mul hit.p1 hitInv = A.one) (t : Nat) :
    A.add (horizonCost A (ordinaryRow hit bit beta gamma) pairStart (active A) t)
      (expectation A (horizonLaw A (ordinaryRow hit bit beta gamma) pairStart t)
        (fun x => A.mul (workValue bit beta inv x) hitInv)) =
      A.mul (pairWork (A := A) inv) hitInv := by
  apply horizon_work_balance A _ _ (fun _ => True) trivial
  · intro _ _ _ _
    exact Or.inr trivial
  · intro s _
    exact ordinary_unit_work_balance hit bit beta gamma inv hitInv hinv hHit s

end ReverseHierarchicalEntropy.FiniteDisagreementRace

#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.pairMass_norm
#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.exit_continue_norm
#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.raceCard
#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.accepted_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.race_horizon_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.accepted_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.ordinary_unit_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteDisagreementRace.race_horizon_work_balance

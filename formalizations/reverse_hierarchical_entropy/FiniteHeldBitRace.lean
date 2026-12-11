import RatOrderedMassInstance

/-!
Two held-bit collection slots, plus two outputs. The original parent-selection
symbol can initialize the held bit. Agreement continuation retains that bit;
it is not a new independent pair. Derive the actual raw-input row and its
local/horizon identities from the normalized weights, not a stopped law.
-/
namespace ReverseHierarchicalEntropy.FiniteHeldBitRace

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.FiniteParityFactory (Coin mix mix_same choose expect_choose delay_balance expectation_scale_right)
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge (alwaysFalse markWeights markWeights_nonnegative expectation_marked markEval_factor expect_map)
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter

abbrev HeldState := Bool ⊕ Bool
def held (b : Bool) : HeldState := Sum.inl b
def done (b : Bool) : HeldState := Sum.inr b
def heldCode : FinCode HeldState := sumCode boolCode boolCode
theorem heldCard : codeCard heldCode = 4 := by
  simp [heldCode, codeCard_sum, codeCard_bool]

def orient {W : Type} {A : WeightAlgebra W} (bit : Coin A) (b : Bool) : Coin A :=
  if b then ⟨bit.p1, bit.p0, (A.add_comm _ _).trans bit.norm⟩ else bit

def continueMass {W : Type} {A : WeightAlgebra W} (o beta : Coin A) : W :=
  A.mul o.p0 beta.p0

def exitMass {W : Type} {A : WeightAlgebra W} (o beta : Coin A) : W :=
  A.add (A.mul o.p0 beta.p1) o.p1

theorem exit_continue_norm {W : Type} {A : WeightAlgebra W} (o beta : Coin A) :
    A.add (exitMass o beta) (continueMass o beta) = A.one := by
  unfold exitMass continueMass
  rw [A.add_assoc, A.add_comm o.p1 (A.mul o.p0 beta.p0),
    ← A.add_assoc, ← A.left_distrib, A.add_comm beta.p1 beta.p0,
    beta.norm, A.mul_one, o.norm]

def exitPay {W : Type} {A : WeightAlgebra W} (o beta gamma : Coin A)
    (f : Bool → W) : W :=
  A.add (A.mul (A.mul o.p0 beta.p1) (f false))
    (A.mul o.p1 (mix gamma (f false) (f true)))

theorem solveBalance {W : Type} {A : WeightAlgebra W} (o beta : Coin A)
    (inv pay : W) (hinv : A.mul (exitMass o beta) inv = A.one) :
    A.mul inv pay = A.add (A.mul (continueMass o beta) (A.mul inv pay)) pay := by
  have h : A.mul (exitMass o beta) (A.mul inv pay) = pay := by
    rw [← A.mul_assoc, hinv, A.one_mul]
  calc
    A.mul inv pay = A.mul A.one (A.mul inv pay) := (A.one_mul _).symm
    _ = A.mul (A.add (exitMass o beta) (continueMass o beta))
        (A.mul inv pay) := by rw [exit_continue_norm]
    _ = A.add pay (A.mul (continueMass o beta) (A.mul inv pay)) := by
      rw [A.right_distrib, h]
    _ = _ := A.add_comm _ _

def afterBit {W : Type} {A : WeightAlgebra W} (beta gamma : Coin A) :
    HeldState → Bool → FiniteLaw A HeldState
  | Sum.inl b, x =>
    if x = b then choose beta (lawPure (held b)) (lawPure (done false))
    else choose gamma (lawPure (done false)) (lawPure (done true))
  | Sum.inr b, _ => lawPure (done b)

def acceptedRow {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (s : HeldState) : FiniteLaw A HeldState :=
  choose bit (afterBit beta gamma s false) (afterBit beta gamma s true)

def ordinaryRow {W : Type} {A : WeightAlgebra W} (hit bit beta gamma : Coin A)
    (s : HeldState) : FiniteLaw A HeldState :=
  choose hit (lawPure s) (acceptedRow bit beta gamma s)

def heldValue {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (inv : Bool → W) (f : Bool → W) (b : Bool) : W :=
  A.mul (inv b) (exitPay (orient bit b) beta gamma f)

def harmonicValue {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (inv : Bool → W) (f : Bool → W) : HeldState → W
  | Sum.inl b => heldValue bit beta gamma inv f b
  | Sum.inr b => f b

theorem orientedAccepted {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (b : Bool) (f : HeldState → W) :
    expectation A (acceptedRow bit beta gamma (held b)) f =
      mix (orient bit b) (mix beta (f (held b)) (f (done false)))
        (mix gamma (f (done false)) (f (done true))) := by
  cases b <;> simp [acceptedRow, afterBit, held, done, orient, expect_choose,
    expectation_pure, mix, A.add_comm]

theorem heldBalance {W : Type} {A : WeightAlgebra W} (o beta gamma : Coin A)
    (inv : W) (f : Bool → W) (hinv : A.mul (exitMass o beta) inv = A.one) :
    mix o (mix beta (A.mul inv (exitPay o beta gamma f)) (f false))
      (mix gamma (f false) (f true)) = A.mul inv (exitPay o beta gamma f) := by
  calc
    _ = A.add (A.mul (continueMass o beta) (A.mul inv (exitPay o beta gamma f)))
        (exitPay o beta gamma f) := by
          simp only [continueMass, exitPay, mix, A.left_distrib, A.mul_assoc, A.add_assoc]
    _ = _ := (solveBalance o beta inv (exitPay o beta gamma f) hinv).symm

theorem accepted_harmonic {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (inv : Bool → W) (f : Bool → W)
    (hinv : ∀ b, A.mul (exitMass (orient bit b) beta) (inv b) = A.one)
    (s : HeldState) :
    expectation A (acceptedRow bit beta gamma s) (harmonicValue bit beta gamma inv f) =
      harmonicValue bit beta gamma inv f s := by
  cases s with
  | inl b =>
    change expectation A (acceptedRow bit beta gamma (held b)) _ = _
    rw [orientedAccepted]
    exact heldBalance (orient bit b) beta gamma (inv b) f (hinv b)
  | inr b => simp [acceptedRow, afterBit, done, harmonicValue, expect_choose,
      expectation_pure, mix_same]

theorem ordinary_harmonic {W : Type} {A : WeightAlgebra W} (hit bit beta gamma : Coin A)
    (inv : Bool → W) (f : Bool → W)
    (hinv : ∀ b, A.mul (exitMass (orient bit b) beta) (inv b) = A.one)
    (s : HeldState) :
    expectation A (ordinaryRow hit bit beta gamma s) (harmonicValue bit beta gamma inv f) =
      harmonicValue bit beta gamma inv f s := by
  unfold ordinaryRow
  rw [expect_choose, expectation_pure, accepted_harmonic bit beta gamma inv f hinv, mix_same]

def workValue {W : Type} {A : WeightAlgebra W} (inv : Bool → W) : HeldState → W
  | Sum.inl b => inv b
  | Sum.inr _ => A.zero

def active {W : Type} (A : WeightAlgebra W) : HeldState → W
  | Sum.inl _ => A.one
  | Sum.inr _ => A.zero

theorem accepted_work_balance {W : Type} {A : WeightAlgebra W} (bit beta gamma : Coin A)
    (inv : Bool → W)
    (hinv : ∀ b, A.mul (exitMass (orient bit b) beta) (inv b) = A.one)
    (s : HeldState) :
    workValue (A := A) inv s = A.add (active A s)
      (expectation A (acceptedRow bit beta gamma s) (workValue inv)) := by
  cases s with
  | inl b =>
    change inv b = A.add A.one (expectation A (acceptedRow bit beta gamma (held b)) (workValue inv))
    rw [orientedAccepted]
    simp only [workValue, held, done, mix, A.mul_zero, A.add_zero, A.mul_assoc]
    have h := solveBalance (orient bit b) beta (inv b) A.one (hinv b)
    simpa only [A.mul_one, continueMass, A.mul_assoc, A.add_comm] using h
  | inr b => simp [acceptedRow, afterBit, done, workValue, active, expect_choose,
      expectation_pure, mix_same, A.zero_add]

theorem ordinary_unit_work_balance {W : Type} {A : WeightAlgebra W}
    (hit bit beta gamma : Coin A) (inv : Bool → W) (hitInv : W)
    (hinv : ∀ b, A.mul (exitMass (orient bit b) beta) (inv b) = A.one)
    (hHit : A.mul hit.p1 hitInv = A.one) (s : HeldState) :
    A.mul (workValue (A := A) inv s) hitInv =
      A.add (active A s) (expectation A (ordinaryRow hit bit beta gamma s)
        (fun x => A.mul (workValue inv x) hitInv)) := by
  rw [expectation_scale_right]
  have h := delay_balance hit _ _ _ (accepted_work_balance bit beta gamma inv hinv s)
  have he : expectation A (ordinaryRow hit bit beta gamma s) (workValue inv) =
      mix hit (workValue inv s) (expectation A (acceptedRow bit beta gamma s) (workValue inv)) := by
    unfold ordinaryRow
    rw [expect_choose, expectation_pure]
  rw [← he] at h
  have hh := congrArg (fun x => A.mul x hitInv) h
  rw [A.right_distrib] at hh
  have hc : A.mul (A.mul hit.p1 (active A s)) hitInv = active A s := by
    cases s <;> simp [active, A.mul_one, A.mul_zero, A.zero_mul, hHit]
  rw [hc] at hh
  exact hh

def afterMark {W : Type} {A : WeightAlgebra W} (beta gamma : Coin A)
    (s : HeldState) : Option Bool → FiniteLaw A HeldState
  | none => lawPure s
  | some x => afterBit beta gamma s x

def actualRow {W Input : Type} {A : WeightAlgebra W} (beta gamma : Coin A)
    (law : FiniteLaw A Input) (mark : Input → Option Bool) (s : HeldState) :
    FiniteLaw A HeldState :=
  lawBind law fun x => afterMark beta gamma s (mark x)

theorem actualRow_factorized {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (beta gamma : Coin A) (law : FiniteLaw A Input) (mark : Input → Option Bool)
    (hw : Nonnegative O law) (s : HeldState) (f : HeldState → W) :
    expectation A (actualRow beta gamma law mark s) f =
      expectation A (ordinaryRow (lawHit law mark) (lawChild I law mark) beta gamma s) f := by
  have hm := markWeights_nonnegative A O mark law.atoms hw
  obtain ⟨h0, h1⟩ := child_factor I _ hm
  unfold actualRow
  rw [expectation_bind]
  rw [expectation_marked A law mark (fun z => expectation A (afterMark beta gamma s z) f)]
  rw [markEval_factor _ (lawHit law mark) (lawChild I law mark) _ rfl h0 h1]
  simp only [ordinaryRow, acceptedRow, expect_choose, expectation_pure, afterMark]

theorem actual_horizon_harmonic {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (beta gamma : Coin A) (law : FiniteLaw A Input) (mark : Input → Option Bool)
    (hw : Nonnegative O law) (inv : Bool → W) (f : Bool → W)
    (hinv : ∀ b, A.mul (exitMass (orient (lawChild I law mark) b) beta) (inv b) = A.one)
    (b : Bool) (t : Nat) :
    expectation A (horizonLaw A (actualRow beta gamma law mark) (held b) t)
      (harmonicValue (lawChild I law mark) beta gamma inv f) =
        heldValue (lawChild I law mark) beta gamma inv f b := by
  apply horizon_harmonic A _ _ (fun _ => True) trivial
  · intro _ _ _ _
    exact Or.inr trivial
  · intro s _
    rw [actualRow_factorized I beta gamma law mark hw]
    exact ordinary_harmonic (lawHit law mark) (lawChild I law mark) beta gamma inv f hinv s

theorem actual_horizon_work {W Input : Type} {A : WeightAlgebra W}
    {O : WeightOrder A} (I : OrderedInverse O)
    (beta gamma : Coin A) (law : FiniteLaw A Input) (mark : Input → Option Bool)
    (hw : Nonnegative O law) (inv : Bool → W)
    (hinv : ∀ b, A.mul (exitMass (orient (lawChild I law mark) b) beta) (inv b) = A.one)
    (hp : (lawHit law mark).p1 ≠ A.zero) (b : Bool) (t : Nat) :
    A.add (horizonCost A (actualRow beta gamma law mark) (held b) (active A) t)
      (expectation A (horizonLaw A (actualRow beta gamma law mark) (held b) t)
        (fun x => A.mul (workValue inv x) (I.inv (lawHit law mark).p1))) =
      A.mul (inv b) (I.inv (lawHit law mark).p1) := by
  apply horizon_work_balance A _ _ (fun _ => True) trivial
  · intro _ _ _ _
    exact Or.inr trivial
  · intro s _
    rw [actualRow_factorized I beta gamma law mark hw]
    exact ordinary_unit_work_balance (lawHit law mark) (lawChild I law mark)
      beta gamma inv _ hinv (I.right_inverse _ hp) s

end ReverseHierarchicalEntropy.FiniteHeldBitRace

#print axioms ReverseHierarchicalEntropy.FiniteHeldBitRace.heldCard
#print axioms ReverseHierarchicalEntropy.FiniteHeldBitRace.exit_continue_norm
#print axioms ReverseHierarchicalEntropy.FiniteHeldBitRace.accepted_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteHeldBitRace.ordinary_unit_work_balance
#print axioms ReverseHierarchicalEntropy.FiniteHeldBitRace.actualRow_factorized
#print axioms ReverseHierarchicalEntropy.FiniteHeldBitRace.actual_horizon_harmonic
#print axioms ReverseHierarchicalEntropy.FiniteHeldBitRace.actual_horizon_work

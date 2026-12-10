import Init

/-!
# Finite evaluator for Beli's identity-target specialization

The full representation theorem is an external theorem of Beli.  This candidate
formalizes the finite data and endpoint-safe predicate obtained after the target
is specialized to the identity lattice.  It contains no representation axiom.
Its role is to make the executable transcript precise and to isolate the exact
external theorem that will eventually connect `passes` with integral
representation.

`FiniteBeliTranscriptBuilder.lean` constructs every field of `Input` from a
finite good-BONG norm list and the finite quadratic tables.

The file was not compiled because the shared compute lease was owned by another
researcher.
-/

namespace Scientific.Algebra.BeliIdentityTargetEvaluator

/-- Finite value or infinity.  All finite Beli thresholds are stored doubled,
so half-integral comparisons use ordinary integers. -/
inductive Bound where
  | finite : Int → Bound
  | infinity : Bound
deriving DecidableEq

def Bound.min : Bound → Bound → Bound
  | .infinity, right => right
  | left, .infinity => left
  | .finite left, .finite right => .finite (Int.min left right)

def Bound.ge : Bound → Bound → Bool
  | .infinity, _ => true
  | .finite _, .infinity => false
  | .finite left, .finite right => decide (right ≤ left)

def Bound.add : Bound → Bound → Bound
  | .infinity, _ => .infinity
  | _, .infinity => .infinity
  | .finite left, .finite right => .finite (left + right)

def Bound.shift (offset : Int) : Bound → Bound
  | .infinity => .infinity
  | .finite value => .finite (offset + value)

/-- All arithmetic tables needed by the specialized criterion.  The bracket
function returns twice Beli's bracketed defect `D(i,j;epsilon)`. -/
structure Input where
  sourceRank targetRank : Nat
  ramification : Nat
  sourceValue : Nat → Int
  bracket : Nat → Nat → Bool → Bound
  rationalFull : Bool
  rationalPrefix : Nat → Bool

/-- Twice the threshold `T_i`; the final term is omitted at the two endpoint
cases exactly as in Beli's theorem. -/
def threshold (input : Input) (i : Nat) : Bound :=
  let first := Bound.finite
    (2 * (input.ramification : Int) - input.sourceValue i)
  let second := Bound.shift (-2 * input.sourceValue i)
    (input.bracket (i + 1) (i - 1) false)
  if i = 1 ∨ i + 1 = input.targetRank then
    Bound.min first second
  else
    let thirdOffset :=
      -2 * input.sourceValue (i - 1) - 2 * input.sourceValue i
    let third := Bound.shift thirdOffset
      (input.bracket (i + 2) (i - 2) true)
    Bound.min first (Bound.min second third)

def conditionIAt (input : Input) (i : Nat) : Bool :=
  decide (0 ≤ input.sourceValue i) ||
    (decide (1 < i) && decide (i < input.targetRank) &&
      decide (0 ≤ input.sourceValue (i - 1) + input.sourceValue i))

def conditionIIAt (input : Input) (i : Nat) : Bool :=
  Bound.ge (input.bracket i i true) (threshold input i)

/-- Doubled trigger for Beli's equivalent condition (iii'). -/
def conditionIIIAt (input : Input) (i : Nat) : Bool :=
  let previous := input.sourceValue (i - 1)
  let defectSum := Bound.add
    (input.bracket i (i - 2) false)
    (input.bracket (i + 1) (i - 1) false)
  let rhs := 4 * (input.ramification : Int) + 2 * previous
  let trigger := decide (previous < 0) &&
    match defectSum with
    | .infinity => true
    | .finite value => decide (rhs < value)
  (!trigger) || input.rationalPrefix i

def allRange (start count : Nat) (predicate : Nat → Bool) : Bool :=
  (List.range count).all (fun offset => predicate (start + offset))

/-- Exact finite predicate after substituting the identity target. -/
def passes (input : Input) : Bool :=
  input.rationalFull &&
  allRange 1 input.sourceRank (conditionIAt input) &&
  allRange 1 (Nat.min (input.targetRank - 1) input.sourceRank)
    (conditionIIAt input) &&
  allRange 2 (Nat.min (input.targetRank - 1) (input.sourceRank + 1) - 1)
    (conditionIIIAt input)

/-- Condition (iv) cannot occur for the identity target: its two inequalities
would force one integer to be both negative and nonnegative. -/
theorem conditionIV_impossible (offset sourcePrevious : Int)
    (offset_nonnegative : 0 ≤ offset)
    (upper : sourcePrevious + offset < 0)
    (lower : offset ≤ sourcePrevious + offset) : False := by
  have nonnegative : 0 ≤ sourcePrevious + offset :=
    le_trans offset_nonnegative lower
  exact (not_lt_of_ge nonnegative) upper

end Scientific.Algebra.BeliIdentityTargetEvaluator

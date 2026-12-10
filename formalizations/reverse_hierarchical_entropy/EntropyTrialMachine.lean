import Init

/-!
# Finite-state transducer for one reverse-hierarchical entropy trial

The transition system is parametric in a functor with `pure`.  This keeps the
finite-state proof independent of the heavy probability stack; instantiating
the functor with `PMF` gives the BOS transition kernel.

The machine allocates one selection state, a Cartesian block of collection
states, and two absorbing output states.  Invalid Cartesian counter
combinations are harmless unreachable states.  Charging them makes the state
count literal and avoids hiding representation costs.
-/

namespace ReverseHierarchicalEntropy

/-- Program data for one layer/pair trial.  `parentOf` is used only on the
selecting observation.  While collecting, `accepts` decides membership in the
retained parent and `childOne` records the accepted child.  `terminalCoin k`
implements the fixed program probability `h#(k/m)`. -/
structure TrialSpec (Dist : Type → Type) [Pure Dist] [Functor Dist]
    (Input Parent : Type) (sampleCount : Nat) where
  parentOf : Input → Option Parent
  accepts : Parent → Input → Bool
  childOne : Parent → Input → Bool
  terminalCoin : Fin (sampleCount + 1) → Dist Bool

/-- Allocated trial state:

* one selection state;
* `Parent × Fin m × Fin (m+1)` collection states; and
* two absorbing output states.
-/
abbrev TrialState (Parent : Type) (sampleCount : Nat) :=
  Unit ⊕ ((Parent × Fin sampleCount × Fin (sampleCount + 1)) ⊕ Bool)

def selectState {Parent : Type} {sampleCount : Nat} :
    TrialState Parent sampleCount :=
  Sum.inl ()

def collectState {Parent : Type} {sampleCount : Nat}
    (parent : Parent) (accepted : Fin sampleCount)
    (ones : Fin (sampleCount + 1)) : TrialState Parent sampleCount :=
  Sum.inr (Sum.inl (parent, accepted, ones))

def doneState {Parent : Type} {sampleCount : Nat} (output : Bool) :
    TrialState Parent sampleCount :=
  Sum.inr (Sum.inr output)

def zeroAccepted {sampleCount : Nat} (hpositive : 0 < sampleCount) :
    Fin sampleCount :=
  ⟨0, hpositive⟩

def zeroOnes (sampleCount : Nat) : Fin (sampleCount + 1) :=
  ⟨0, Nat.succ_pos sampleCount⟩

/-- Increase the child-one counter when possible.  The fallback branch occurs
only in invalid allocated Cartesian states and is unreachable from the stated
initial state under the transition invariant. -/
def bumpOnes {sampleCount : Nat} (ones : Fin (sampleCount + 1))
    (childOne : Bool) : Fin (sampleCount + 1) :=
  if childOne then
    if h : ones.val < sampleCount then
      ⟨ones.val + 1, Nat.succ_lt_succ h⟩
    else ones
  else ones

/-- One homogeneous update using exactly one new input.  The only non-pure
transition is the final fixed terminal coin. -/
def trialTransition {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) :
    TrialState Parent sampleCount → Input → Dist (TrialState Parent sampleCount)
  | Sum.inl _, input =>
      match spec.parentOf input with
      | none => pure (doneState false)
      | some parent => pure
          (collectState parent (zeroAccepted hpositive) (zeroOnes sampleCount))
  | Sum.inr (Sum.inl (parent, accepted, ones)), input =>
      if spec.accepts parent input then
        let nextOnes := bumpOnes ones (spec.childOne parent input)
        if hnext : accepted.val + 1 < sampleCount then
          pure (collectState parent ⟨accepted.val + 1, hnext⟩ nextOnes)
        else
          doneState <$> spec.terminalCoin nextOnes
      else
        pure (collectState parent accepted ones)
  | Sum.inr (Sum.inr output), _ => pure (doneState output)

/-- Deterministic realization of one ordinary-sample update after fixing the
private terminal-coin outcome.  `none` is used on every nonterminal update;
`some bit` is supplied only when the last accepted child sample is processed.
The input sample is consumed in every case, including a rejection self-loop. -/
def trialStepWithCoin {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool) :
    TrialState Parent sampleCount → Input → TrialState Parent sampleCount
  | Sum.inl _, input =>
      match spec.parentOf input with
      | none => doneState false
      | some parent =>
          collectState parent (zeroAccepted hpositive) (zeroOnes sampleCount)
  | Sum.inr (Sum.inl (parent, accepted, ones)), input =>
      if spec.accepts parent input then
        let nextOnes := bumpOnes ones (spec.childOne parent input)
        if hnext : accepted.val + 1 < sampleCount then
          collectState parent ⟨accepted.val + 1, hnext⟩ nextOnes
        else
          match terminalOutcome with
          | some output => doneState output
          | none => doneState false
      else
        collectState parent accepted ones
  | Sum.inr (Sum.inr output), _ => doneState output

/-- Exact one-step coupling: every ordinary-sample update is deterministic
except for the terminal coin, and the terminal PMF is mapped through the
actual terminal-state constructor.  This identity exposes the private coin
separately without changing the implemented transition kernel. -/
theorem trialTransition_eq_fixedCoinStep {Dist : Type → Type}
    [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount)
    (state : TrialState Parent sampleCount) (input : Input) :
    trialTransition spec hpositive state input =
      match state with
      | Sum.inr (Sum.inl (parent, accepted, ones)) =>
          if spec.accepts parent input then
            let nextOnes := bumpOnes ones (spec.childOne parent input)
            if accepted.val + 1 < sampleCount then
              pure (trialStepWithCoin spec hpositive none state input)
            else
              (fun output => trialStepWithCoin spec hpositive (some output)
                state input) <$> spec.terminalCoin nextOnes
          else pure (trialStepWithCoin spec hpositive none state input)
      | _ => pure (trialStepWithCoin spec hpositive none state input) := by
  cases state with
  | inl _ =>
      cases hparent : spec.parentOf input <;>
        simp [trialTransition, trialStepWithCoin, hparent,
          collectState, zeroAccepted, zeroOnes]
  | inr rest =>
      cases rest with
      | inl collecting =>
          rcases collecting with ⟨parent, accepted, ones⟩
          by_cases haccept : spec.accepts parent input
          · by_cases hnext : accepted.val + 1 < sampleCount
            · simp [trialTransition, trialStepWithCoin, haccept, hnext,
                bumpOnes]
            · simp [trialTransition, trialStepWithCoin, haccept, hnext,
                bumpOnes]
          · simp [trialTransition, trialStepWithCoin, haccept, collectState]
      | inr output =>
          simp [trialTransition, trialStepWithCoin, doneState]

/-- Run the deterministic realization on a finite ordinary input word.  The
list length, not the number of accepted samples, is its elapsed time. -/
def trialRunWithCoin {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool) :
    TrialState Parent sampleCount → List Input → TrialState Parent sampleCount
  | state, [] => state
  | state, input :: rest =>
      trialRunWithCoin spec hpositive terminalOutcome
        (trialStepWithCoin spec hpositive terminalOutcome state input) rest

theorem trialRunWithCoin_done {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (output : Bool) (inputs : List Input) :
    trialRunWithCoin spec hpositive terminalOutcome (doneState output) inputs =
      doneState output := by
  induction inputs with
  | nil => rfl
  | cons input rest ih =>
      have hstep : trialStepWithCoin spec hpositive terminalOutcome
          (doneState output) input = doneState output := rfl
      change trialRunWithCoin spec hpositive terminalOutcome
        (trialStepWithCoin spec hpositive terminalOutcome (doneState output) input)
        rest = doneState output
      rw [hstep]
      exact ih

theorem trialRunWithCoin_rejections {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (parent : Parent) (accepted : Fin sampleCount)
    (ones : Fin (sampleCount + 1)) (inputs : List Input)
    (hreject : ∀ input ∈ inputs, spec.accepts parent input = false) :
    trialRunWithCoin spec hpositive terminalOutcome
      (collectState parent accepted ones) inputs =
        collectState parent accepted ones := by
  induction inputs with
  | nil => rfl
  | cons input rest ih =>
      have hhead := hreject input (by simp)
      have htail : ∀ x ∈ rest, spec.accepts parent x = false := by
        intro x hx
        exact hreject x (by simp [hx])
      have hstep : trialStepWithCoin spec hpositive terminalOutcome
          (collectState parent accepted ones) input =
            collectState parent accepted ones := by
        simp [trialStepWithCoin, collectState, hhead]
      change trialRunWithCoin spec hpositive terminalOutcome
        (trialStepWithCoin spec hpositive terminalOutcome
          (collectState parent accepted ones) input) rest =
            collectState parent accepted ones
      rw [hstep]
      exact ih htail

/-- One finite first-hit segment: an arbitrary finite rejected gap followed by
one accepted observation.  The accepted observation is retained separately
from the gap because it contributes one ordinary sample and one child bit. -/
structure TrialSegment (Input : Type) where
  rejected : List Input
  accepted : Input

/-- Exact number of ordinary observations in a finite sequence of first-hit
segments.  Every rejected symbol is charged, as is the accepted symbol at the
end of each segment. -/
def trialSegmentsOrdinaryDuration {Input : Type} :
    List (TrialSegment Input) → Nat
  | [] => 0
  | segment :: rest => segment.rejected.length + 1 +
      trialSegmentsOrdinaryDuration rest

theorem trialSegmentsOrdinaryDuration_eq {Input : Type}
    (segments : List (TrialSegment Input)) :
    trialSegmentsOrdinaryDuration segments =
      (segments.map fun segment => segment.rejected.length + 1).sum := by
  induction segments with
  | nil => rfl
  | cons segment rest ih =>
      simp [trialSegmentsOrdinaryDuration, ih, Nat.add_assoc]

/-- Execute a finite sequence of first-hit segments on the actual deterministic
realization of the homogeneous trial transducer.  This is a finite-history
semantics for the same `trialStepWithCoin` used in
`trialTransition_eq_fixedCoinStep`; rejected symbols are not erased from the
ordinary clock. -/
def trialRunSegments {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (state : TrialState Parent sampleCount) :
    List (TrialSegment Input) → TrialState Parent sampleCount
  | [] => state
  | segment :: rest =>
      trialRunSegments spec hpositive terminalOutcome
        (trialStepWithCoin spec hpositive terminalOutcome
          (trialRunWithCoin spec hpositive terminalOutcome state segment.rejected)
          segment.accepted) rest

@[simp] theorem trialStepWithCoin_done {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (output : Bool) (input : Input) :
    trialStepWithCoin spec hpositive terminalOutcome (doneState output) input =
      doneState output := rfl

theorem trialStepWithCoin_reject_self_loop {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type}
    {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (parent : Parent) (accepted : Fin sampleCount)
    (ones : Fin (sampleCount + 1)) (input : Input)
    (hreject : spec.accepts parent input = false) :
    trialStepWithCoin spec hpositive terminalOutcome
      (collectState parent accepted ones) input =
        collectState parent accepted ones := by
  simp [trialStepWithCoin, collectState, hreject]

theorem trialStepWithCoin_accept_before_last {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type}
    {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (parent : Parent) (accepted : Fin sampleCount)
    (ones : Fin (sampleCount + 1)) (input : Input)
    (haccept : spec.accepts parent input = true)
    (hnext : accepted.val + 1 < sampleCount) :
    trialStepWithCoin spec hpositive terminalOutcome
      (collectState parent accepted ones) input =
        collectState parent ⟨accepted.val + 1, hnext⟩
          (bumpOnes ones (spec.childOne parent input)) := by
  simp [trialStepWithCoin, collectState, haccept, hnext]

theorem trialStepWithCoin_accept_last {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type}
    {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (output : Bool)
    (parent : Parent) (accepted : Fin sampleCount)
    (ones : Fin (sampleCount + 1)) (input : Input)
    (haccept : spec.accepts parent input = true)
    (hlast : accepted.val + 1 = sampleCount) :
    trialStepWithCoin spec hpositive (some output)
      (collectState parent accepted ones) input = doneState output := by
  simp [trialStepWithCoin, collectState, doneState, haccept, hlast]

@[simp] theorem trialRunSegments_done {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (output : Bool) (segments : List (TrialSegment Input)) :
    trialRunSegments spec hpositive terminalOutcome (doneState output) segments =
      doneState output := by
  induction segments with
  | nil => rfl
  | cons segment rest ih =>
      simp [trialRunSegments, trialRunWithCoin_done, trialStepWithCoin_done, ih]

/-- Exact finite-history simulation of a complete trial.  Starting from the
selected parent, any finite sequence of rejection gaps followed by exactly
`sampleCount` accepted child observations reaches the actual terminal state.
The child bits affect the stored one counter, but the terminal output itself is
the private coin outcome fixed in this realization. -/
theorem trialRunSegments_complete {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (output : Bool)
    (parent : Parent) (accepted : Fin sampleCount)
    (ones : Fin (sampleCount + 1))
    (hcounter : ones.val ≤ accepted.val)
    (segments : List (TrialSegment Input))
    (hlength : segments.length + accepted.val = sampleCount)
    (hreject : ∀ segment ∈ segments, ∀ input ∈ segment.rejected,
      spec.accepts parent input = false)
    (haccept : ∀ segment ∈ segments,
      spec.accepts parent segment.accepted = true) :
    trialRunSegments spec hpositive (some output)
      (collectState parent accepted ones) segments = doneState output := by
  induction segments generalizing accepted ones with
  | nil =>
      simp at hlength
      omega
  | cons segment rest ih =>
      have hheadReject : ∀ input ∈ segment.rejected,
          spec.accepts parent input = false := by
        intro input hin
        exact hreject segment (by simp) input hin
      have htailReject : ∀ tail ∈ rest, ∀ input ∈ tail.rejected,
          spec.accepts parent input = false := by
        intro tail htail input hin
        exact hreject tail (by simp [htail]) input hin
      have hheadAccept : spec.accepts parent segment.accepted = true :=
        haccept segment (by simp)
      have htailAccept : ∀ tail ∈ rest,
          spec.accepts parent tail.accepted = true := by
        intro tail htail
        exact haccept tail (by simp [htail])
      have hafterReject :
          trialRunWithCoin spec hpositive (some output)
            (collectState parent accepted ones) segment.rejected =
              collectState parent accepted ones :=
        trialRunWithCoin_rejections spec hpositive (some output)
          parent accepted ones segment.rejected hheadReject
      have hlength' : rest.length + (accepted.val + 1) = sampleCount := by
        simp only [List.length_cons] at hlength
        omega
      have honeslt : ones.val < sampleCount := by omega
      have hcounter' :
          (bumpOnes ones (spec.childOne parent segment.accepted)).val ≤
            accepted.val + 1 := by
        cases hchild : spec.childOne parent segment.accepted
        · simp [bumpOnes]
          omega
        · have hbump : (bumpOnes ones true).val = ones.val + 1 := by
            simp [bumpOnes, honeslt]
          rw [hbump]
          omega
      rw [trialRunSegments, hafterReject]
      by_cases hnext : accepted.val + 1 < sampleCount
      · have hstep := trialStepWithCoin_accept_before_last
          spec hpositive (some output) parent accepted ones segment.accepted
          hheadAccept hnext
        rw [hstep]
        apply ih ⟨accepted.val + 1, hnext⟩
          (bumpOnes ones (spec.childOne parent segment.accepted)) hcounter'
        · exact hlength'
        · exact htailReject
        · exact htailAccept
      · have hlast : accepted.val + 1 = sampleCount := by omega
        have hstep := trialStepWithCoin_accept_last
          spec hpositive output parent accepted ones segment.accepted
          hheadAccept hlast
        rw [hstep]
        exact trialRunSegments_done spec hpositive (some output) output rest

/-- Run a complete first-hit trial beginning with the actual selecting
observation.  The first symbol selects its parent; each following segment is a
finite rejection gap followed by one accepted child observation. -/
def trialRunSelectedSegments {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (output : Bool)
    (selected : Input) (segments : List (TrialSegment Input)) :
    TrialState Parent sampleCount :=
  trialRunSegments spec hpositive (some output)
    (trialStepWithCoin spec hpositive (some output) selectState selected)
    segments

/-- Finite stopped-history simulation from the real selection state.  The
result is the terminal output state reached by the homogeneous transition
machine after one selecting observation and exactly `sampleCount` accepted
child observations, with any finite rejected gaps in between. -/
theorem trialRunSelectedSegments_complete {Dist : Type → Type}
    [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (output : Bool)
    (selected : Input) (parent : Parent)
    (hparent : spec.parentOf selected = some parent)
    (segments : List (TrialSegment Input))
    (hlength : segments.length = sampleCount)
    (hreject : ∀ segment ∈ segments, ∀ input ∈ segment.rejected,
      spec.accepts parent input = false)
    (haccept : ∀ segment ∈ segments,
      spec.accepts parent segment.accepted = true) :
    trialRunSelectedSegments spec hpositive output selected segments =
      doneState output := by
  have hselect :
      trialStepWithCoin spec hpositive (some output) selectState selected =
        collectState parent (zeroAccepted hpositive) (zeroOnes sampleCount) := by
    simp [trialStepWithCoin, selectState, hparent, collectState]
  unfold trialRunSelectedSegments
  rw [hselect]
  apply trialRunSegments_complete spec hpositive output parent
    (zeroAccepted hpositive) (zeroOnes sampleCount)
  · simp [zeroAccepted, zeroOnes]
  · simpa [zeroAccepted] using hlength
  · exact hreject
  · exact haccept

theorem trialTransition_done {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Dist Input Parent sampleCount)
    (hpositive : 0 < sampleCount) (output : Bool) (input : Input) :
    trialTransition spec hpositive (doneState output) input =
      pure (doneState output) := rfl

/-- Terminal output carried by a state. -/
def trialOutput? {Parent : Type} {sampleCount : Nat} :
    TrialState Parent sampleCount → Option Bool
  | Sum.inr (Sum.inr output) => some output
  | _ => none

@[simp] theorem trialOutput_done {Parent : Type} {sampleCount : Nat}
    (output : Bool) :
    trialOutput? (doneState (Parent := Parent) (sampleCount := sampleCount) output) =
      some output := rfl

/-- Literal allocation formula.  `EntropyTrialCardinality.lean` identifies it
with `Fintype.card (TrialState Parent sampleCount)` when Mathlib's cardinality
library is available. -/
def allocatedStateCount (parentCount sampleCount : Nat) : Nat :=
  1 + parentCount * sampleCount * (sampleCount + 1) + 2

theorem allocatedStateCount_formula (parentCount sampleCount : Nat) :
    allocatedStateCount parentCount sampleCount =
      1 + parentCount * sampleCount * (sampleCount + 1) + 2 := rfl

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.trialTransition_done
#print axioms ReverseHierarchicalEntropy.trialTransition_eq_fixedCoinStep
#print axioms ReverseHierarchicalEntropy.trialStepWithCoin_reject_self_loop
#print axioms ReverseHierarchicalEntropy.trialStepWithCoin_accept_before_last
#print axioms ReverseHierarchicalEntropy.trialStepWithCoin_accept_last
#print axioms ReverseHierarchicalEntropy.trialRunWithCoin_done
#print axioms ReverseHierarchicalEntropy.trialRunWithCoin_rejections
#print axioms ReverseHierarchicalEntropy.allocatedStateCount_formula
#print axioms ReverseHierarchicalEntropy.trialSegmentsOrdinaryDuration_eq
#print axioms ReverseHierarchicalEntropy.trialRunSegments_done
#print axioms ReverseHierarchicalEntropy.trialRunSegments_complete
#print axioms ReverseHierarchicalEntropy.trialRunSelectedSegments_complete

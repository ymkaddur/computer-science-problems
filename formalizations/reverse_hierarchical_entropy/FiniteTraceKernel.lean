import Init

/-!
# Init-only finite trace kernel for CSP-0008

This file isolates the finite mathematical core of the Shannon reverse-hierarchy
construction.  It has no Mathlib, PMF, measure, topology, Fintype, or external
BOS import.  It provides:

* deterministic realization of every complete trial trace, including rejected
  ordinary inputs and the terminal private bit;
* a normalized finite-law calculus used after the written first-hit geometric
  summation has reduced a trial to parent, accepted-word, and terminal-bit
  atoms;
* finite ranked concatenation and the exact product formula for output words;
* the remaining-trial arithmetic across an actual layer boundary; and
* a scaled ordinary-time risk lemma plus an eventual deterministic-time bound.

The analytic adapter from the written countable rejection-gap sum to a finite
first-hit child law, and the final Real-valued limsup statement, remain separate
interfaces.  No theorem below assumes them as an axiom.
-/

namespace ReverseHierarchicalEntropy.FiniteTraceKernel

/-! ## Deterministic complete-trace realization -/

structure TrialSpec (Input Parent : Type) where
  parentOf : Input → Option Parent
  accepts : Parent → Input → Bool
  childOne : Parent → Input → Bool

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

def bumpOnes {sampleCount : Nat} (ones : Fin (sampleCount + 1))
    (childOne : Bool) : Fin (sampleCount + 1) :=
  if childOne then
    if h : ones.val < sampleCount then
      ⟨ones.val + 1, Nat.succ_lt_succ h⟩
    else ones
  else ones

/-- One ordinary-input transition after fixing the terminal private bit.  A
rejected observation is a genuine self-loop and consumes this transition. -/
def trialStepWithCoin {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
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

def trialRunWithCoin {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool) :
    TrialState Parent sampleCount → List Input → TrialState Parent sampleCount
  | state, [] => state
  | state, input :: rest =>
      trialRunWithCoin spec hpositive terminalOutcome
        (trialStepWithCoin spec hpositive terminalOutcome state input) rest

theorem trialRunWithCoin_done {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (output : Bool) (inputs : List Input) :
    trialRunWithCoin spec hpositive terminalOutcome (doneState output) inputs =
      doneState output := by
  induction inputs with
  | nil => rfl
  | cons input rest ih =>
      change trialRunWithCoin spec hpositive terminalOutcome
        (trialStepWithCoin spec hpositive terminalOutcome (doneState output) input)
        rest = doneState output
      change trialRunWithCoin spec hpositive terminalOutcome
        (doneState output) rest = doneState output
      exact ih

theorem trialRunWithCoin_rejections {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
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

structure TrialSegment (Input : Type) where
  rejected : List Input
  accepted : Input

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

def trialRunSegments {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (state : TrialState Parent sampleCount) :
    List (TrialSegment Input) → TrialState Parent sampleCount
  | [] => state
  | segment :: rest =>
      trialRunSegments spec hpositive terminalOutcome
        (trialStepWithCoin spec hpositive terminalOutcome
          (trialRunWithCoin spec hpositive terminalOutcome state segment.rejected)
          segment.accepted) rest

@[simp] theorem trialStepWithCoin_done {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (output : Bool) (input : Input) :
    trialStepWithCoin spec hpositive terminalOutcome (doneState output) input =
      doneState output := rfl

theorem trialStepWithCoin_accept_before_last {Input Parent : Type}
    {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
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

theorem trialStepWithCoin_accept_last {Input Parent : Type}
    {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
    (hpositive : 0 < sampleCount) (output : Bool)
    (parent : Parent) (accepted : Fin sampleCount)
    (ones : Fin (sampleCount + 1)) (input : Input)
    (haccept : spec.accepts parent input = true)
    (hlast : accepted.val + 1 = sampleCount) :
    trialStepWithCoin spec hpositive (some output)
      (collectState parent accepted ones) input = doneState output := by
  simp [trialStepWithCoin, collectState, doneState, haccept, hlast]

@[simp] theorem trialRunSegments_done {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
    (hpositive : 0 < sampleCount) (terminalOutcome : Option Bool)
    (output : Bool) (segments : List (TrialSegment Input)) :
    trialRunSegments spec hpositive terminalOutcome (doneState output) segments =
      doneState output := by
  induction segments with
  | nil => rfl
  | cons segment rest ih =>
      simp [trialRunSegments, trialRunWithCoin_done, trialStepWithCoin_done, ih]

theorem trialRunSegments_complete {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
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

def trialRunSelectedSegments {Input Parent : Type} {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
    (hpositive : 0 < sampleCount) (output : Bool)
    (selected : Input) (segments : List (TrialSegment Input)) :
    TrialState Parent sampleCount :=
  trialRunSegments spec hpositive (some output)
    (trialStepWithCoin spec hpositive (some output) selectState selected)
    segments

theorem trialRunSelectedSegments_complete {Input Parent : Type}
    {sampleCount : Nat}
    (spec : TrialSpec Input Parent)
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
    simp [trialStepWithCoin, selectState, hparent]
  unfold trialRunSelectedSegments
  rw [hselect]
  apply trialRunSegments_complete spec hpositive output parent
    (zeroAccepted hpositive) (zeroOnes sampleCount)
  · simp [zeroAccepted, zeroOnes]
  · simpa [zeroAccepted] using hlength
  · exact hreject
  · exact haccept

def completeTraceDuration {Input : Type} (segments : List (TrialSegment Input)) : Nat :=
  1 + trialSegmentsOrdinaryDuration segments

theorem completeTraceDuration_eq {Input : Type}
    (segments : List (TrialSegment Input)) :
    completeTraceDuration segments =
      1 + (segments.map fun segment => segment.rejected.length + 1).sum := by
  simp [completeTraceDuration, trialSegmentsOrdinaryDuration_eq]

/-! ## A finite normalized-law calculus -/

structure WeightAlgebra (W : Type) where
  zero : W
  one : W
  add : W → W → W
  mul : W → W → W
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  zero_mul : ∀ a, mul zero a = zero
  mul_zero : ∀ a, mul a zero = zero
  left_distrib : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  right_distrib : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)

def wsum {W : Type} (A : WeightAlgebra W) : List W → W
  | [] => A.zero
  | x :: xs => A.add x (wsum A xs)

theorem wsum_append {W : Type} (A : WeightAlgebra W)
    (xs ys : List W) :
    wsum A (xs ++ ys) = A.add (wsum A xs) (wsum A ys) := by
  induction xs with
  | nil => simp [wsum, A.zero_add]
  | cons x xs ih =>
      simp [wsum, ih, A.add_assoc]

theorem wsum_map_mul_left {W α : Type} (A : WeightAlgebra W)
    (a : W) (xs : List α) (f : α → W) :
    wsum A (xs.map fun x => A.mul a (f x)) =
      A.mul a (wsum A (xs.map f)) := by
  induction xs with
  | nil => simp [wsum, A.mul_zero]
  | cons x xs ih =>
      simp only [List.map_cons, wsum]
      rw [ih, A.left_distrib]

theorem wsum_map_congr {W α : Type} (A : WeightAlgebra W)
    (xs : List α) (f g : α → W)
    (h : ∀ x ∈ xs, f x = g x) :
    wsum A (xs.map f) = wsum A (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map_cons, wsum]
      rw [h x (by simp)]
      apply congrArg (A.add (g x))
      apply ih
      intro y hy
      exact h y (by simp [hy])

structure FiniteLaw {W : Type} (A : WeightAlgebra W) (α : Type) where
  atoms : List (α × W)
  normalized : wsum A (atoms.map Prod.snd) = A.one

def scaleAtoms {W α : Type} (A : WeightAlgebra W) (a : W)
    (atoms : List (α × W)) : List (α × W) :=
  atoms.map fun atom => (atom.1, A.mul a atom.2)

theorem scaleAtoms_weight {W α : Type} (A : WeightAlgebra W)
    (a : W) (atoms : List (α × W)) :
    wsum A ((scaleAtoms A a atoms).map Prod.snd) =
      A.mul a (wsum A (atoms.map Prod.snd)) := by
  induction atoms with
  | nil => simp [scaleAtoms, wsum, A.mul_zero]
  | cons atom atoms ih =>
      change A.add (A.mul a atom.2)
          (wsum A ((scaleAtoms A a atoms).map Prod.snd)) =
        A.mul a (A.add atom.2 (wsum A (atoms.map Prod.snd)))
      rw [ih, A.left_distrib]

def bindAtoms {W α β : Type} (A : WeightAlgebra W)
    (atoms : List (α × W)) (kernel : α → FiniteLaw A β) :
    List (β × W) :=
  atoms.flatMap fun atom => scaleAtoms A atom.2 (kernel atom.1).atoms

theorem bindAtoms_weight {W α β : Type} (A : WeightAlgebra W)
    (atoms : List (α × W)) (kernel : α → FiniteLaw A β) :
    wsum A ((bindAtoms A atoms kernel).map Prod.snd) =
      wsum A (atoms.map Prod.snd) := by
  induction atoms with
  | nil => rfl
  | cons atom atoms ih =>
      simp only [bindAtoms, List.flatMap_cons, List.map_append,
        List.map_cons, wsum]
      rw [wsum_append, scaleAtoms_weight, (kernel atom.1).normalized,
        A.mul_one]
      have ih' :
          wsum A
              ((atoms.flatMap fun atom =>
                scaleAtoms A atom.2 (kernel atom.1).atoms).map Prod.snd) =
            wsum A (atoms.map Prod.snd) := by
        simpa [bindAtoms] using ih
      rw [ih']

def lawBind {W α β : Type} {A : WeightAlgebra W}
    (law : FiniteLaw A α) (kernel : α → FiniteLaw A β) : FiniteLaw A β where
  atoms := bindAtoms A law.atoms kernel
  normalized := by
    rw [bindAtoms_weight, law.normalized]

def lawPure {W α : Type} {A : WeightAlgebra W} (x : α) : FiniteLaw A α where
  atoms := [(x, A.one)]
  normalized := by simp [wsum, A.add_zero]

def lawMap {W α β : Type} {A : WeightAlgebra W}
    (f : α → β) (law : FiniteLaw A α) : FiniteLaw A β where
  atoms := law.atoms.map fun atom => (f atom.1, atom.2)
  normalized := by
    simpa [List.map_map, Function.comp_def] using law.normalized

def binaryLaw {W : Type} {A : WeightAlgebra W}
    (falseWeight trueWeight : W)
    (hnormalized : A.add falseWeight trueWeight = A.one) :
    FiniteLaw A Bool where
  atoms := [(false, falseWeight), (true, trueWeight)]
  normalized := by
    simp [wsum, A.add_zero, hnormalized]

def iidWordLaw {W : Type} {A : WeightAlgebra W} :
    Nat → FiniteLaw A Bool → FiniteLaw A (List Bool)
  | 0, _ => lawPure []
  | n + 1, bitLaw =>
      lawBind bitLaw fun bit =>
        lawMap (fun tail => bit :: tail) (iidWordLaw n bitLaw)

def countTrue : List Bool → Nat
  | [] => 0
  | false :: tail => countTrue tail
  | true :: tail => countTrue tail + 1

/-- The finite complete-trial law after the written geometric first-hit
calculation has reduced every rejection segment to a normalized child-bit law.
It still contains the selected parent, all accepted child bits, and the terminal
coin. -/
def completeTrialLaw {W Parent : Type} {A : WeightAlgebra W}
    (sampleCount : Nat)
    (parentLaw : FiniteLaw A Parent)
    (childLaw : Parent → FiniteLaw A Bool)
    (terminalLaw : Parent → Nat → FiniteLaw A Bool) :
    FiniteLaw A (Parent × List Bool × Bool) :=
  lawBind parentLaw fun parent =>
    lawBind (iidWordLaw sampleCount (childLaw parent)) fun word =>
      lawMap (fun output => (parent, word, output))
        (terminalLaw parent (countTrue word))

theorem completeTrialLaw_normalized {W Parent : Type}
    {A : WeightAlgebra W}
    (sampleCount : Nat)
    (parentLaw : FiniteLaw A Parent)
    (childLaw : Parent → FiniteLaw A Bool)
    (terminalLaw : Parent → Nat → FiniteLaw A Bool) :
    wsum A ((completeTrialLaw sampleCount parentLaw childLaw terminalLaw).atoms.map
      Prod.snd) = A.one :=
  (completeTrialLaw sampleCount parentLaw childLaw terminalLaw).normalized

/-! ## Finite ranked concatenation -/

def pathMass {W State : Type} (A : WeightAlgebra W)
    (weight : State → Bool → W) (next : State → Bool → State) :
    State → List Bool → W
  | _, [] => A.one
  | state, bit :: rest =>
      A.mul (weight state bit) (pathMass A weight next (next state bit) rest)

def scheduledWordMass {W : Type} (A : WeightAlgebra W)
    (schedule : Nat → Bool → W) : Nat → List Bool → W
  | _, [] => A.one
  | remaining, bit :: rest =>
      A.mul (schedule remaining bit)
        (scheduledWordMass A schedule (remaining - 1) rest)

theorem pathMass_eq_scheduled {W State : Type} (A : WeightAlgebra W)
    (rank : State → Nat) (weight : State → Bool → W)
    (next : State → Bool → State) (schedule : Nat → Bool → W)
    (hweight : ∀ state bit, weight state bit = schedule (rank state) bit)
    (hrank : ∀ state bit, rank (next state bit) = rank state - 1)
    (state : State) (bits : List Bool) :
    pathMass A weight next state bits =
      scheduledWordMass A schedule (rank state) bits := by
  induction bits generalizing state with
  | nil => rfl
  | cons bit rest ih =>
      simp only [pathMass, scheduledWordMass]
      rw [hweight, ih, hrank]

def remainingTrials (currentTrials completed futureTrials : Nat) : Nat :=
  (currentTrials - completed) + futureTrials

theorem remainingTrials_same_layer
    (currentTrials completed futureTrials : Nat)
    (hcompleted : completed < currentTrials) :
    remainingTrials currentTrials (completed + 1) futureTrials + 1 =
      remainingTrials currentTrials completed futureTrials := by
  unfold remainingTrials
  omega

theorem remainingTrials_layer_boundary
    (currentTrials futureTrials : Nat)
    (hpositive : 0 < currentTrials) :
    remainingTrials currentTrials (currentTrials - 1) futureTrials =
      futureTrials + 1 := by
  unfold remainingTrials
  omega

/-! ## Scaled ordinary-time risk and the stronger eventual criterion -/

theorem ordinaryRisk_scaled
    (time bad terminalBad unfinished terminalBudget timeBudget : Nat)
    (hbad : bad ≤ terminalBad + unfinished)
    (hterminal : terminalBad ≤ terminalBudget)
    (hmarkov : time * unfinished ≤ timeBudget) :
    time * bad ≤ time * terminalBudget + timeBudget := by
  calc
    time * bad ≤ time * (terminalBad + unfinished) :=
      Nat.mul_le_mul_left time hbad
    _ = time * terminalBad + time * unfinished := by
      rw [Nat.mul_add]
    _ ≤ time * terminalBudget + timeBudget :=
      Nat.add_le_add (Nat.mul_le_mul_left time hterminal) hmarkov

theorem tailBudget_of_threshold
    (time unfinished tailBudget timeBudget : Nat)
    (htime : 0 < time)
    (hmarkov : time * unfinished ≤ timeBudget)
    (hthreshold : timeBudget ≤ time * tailBudget) :
    unfinished ≤ tailBudget := by
  have hmul : time * unfinished ≤ time * tailBudget :=
    Nat.le_trans hmarkov hthreshold
  exact Nat.le_of_mul_le_mul_left hmul htime

def EventuallyAtMost (risk : Nat → Nat) (target : Nat) : Prop :=
  ∃ threshold, ∀ time, threshold ≤ time → risk time ≤ target

theorem eventuallyAtMost_of_terminal_and_tail
    (risk unfinished : Nat → Nat)
    (terminalBad terminalBudget tailBudget timeBudget threshold : Nat)
    (hbad : ∀ time, risk time ≤ terminalBad + unfinished time)
    (hterminal : terminalBad ≤ terminalBudget)
    (hpositive : 0 < threshold)
    (hmarkov : ∀ time, time * unfinished time ≤ timeBudget)
    (hthreshold : timeBudget ≤ threshold * tailBudget) :
    EventuallyAtMost risk (terminalBudget + tailBudget) := by
  refine ⟨threshold, ?_⟩
  intro time htime
  have htimepos : 0 < time := Nat.lt_of_lt_of_le hpositive htime
  have hthresholdTime : timeBudget ≤ time * tailBudget := by
    exact Nat.le_trans hthreshold (Nat.mul_le_mul_right tailBudget htime)
  have htail : unfinished time ≤ tailBudget :=
    tailBudget_of_threshold time (unfinished time) tailBudget timeBudget
      htimepos (hmarkov time) hthresholdTime
  exact Nat.le_trans (hbad time) (Nat.add_le_add hterminal htail)

end ReverseHierarchicalEntropy.FiniteTraceKernel

#print axioms ReverseHierarchicalEntropy.FiniteTraceKernel.trialRunSelectedSegments_complete
#print axioms ReverseHierarchicalEntropy.FiniteTraceKernel.completeTrialLaw_normalized
#print axioms ReverseHierarchicalEntropy.FiniteTraceKernel.pathMass_eq_scheduled
#print axioms ReverseHierarchicalEntropy.FiniteTraceKernel.remainingTrials_same_layer
#print axioms ReverseHierarchicalEntropy.FiniteTraceKernel.ordinaryRisk_scaled
#print axioms ReverseHierarchicalEntropy.FiniteTraceKernel.eventuallyAtMost_of_terminal_and_tail

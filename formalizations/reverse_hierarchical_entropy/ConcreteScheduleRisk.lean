import FiniteTraceKernel
import LiteralStateBOS

/-!
# Concrete schedule, register invariant, first-hit prefix, and uniform BOS risk

This module closes the next Init-only interfaces for the Shannon single-tree
reverse hierarchy. It imports only the two previously checked local modules.

The new results provide:

* the actual layer schedule used by the written construction and its literal
  heterogeneous state-cardinality formula;
* a concrete finishTrial operation with the shared-register no-wrap invariant
  across ordinary completions, layer boundaries, and final output;
* a concrete remaining-trial budget for the complete finite layer schedule;
* the finite geometric first-hit identity with an explicit rejection tail; and
* a uniform deterministic-time risk theorem with the quantifier order needed
  before the final Real-valued sup_p limsup_t adapter.

No PMF, measure, topology, Fintype, external BOS module, or probability
inequality is imported. The only remaining first-hit analytic step is that the
explicit rejection tail tends to zero for a positive selected parent.
-/

namespace ReverseHierarchicalEntropy.ConcreteScheduleRisk

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.LiteralStateBOS

/-! ## The concrete finite layer schedule -/

def gridDenominator (base layer : Nat) : Nat :=
  base * 2 ^ (layer / 16)

def layerAcceptedCount (base layer : Nat) : Nat :=
  4 * gridDenominator base layer

def layerTrialCount (base confidence layer : Nat) : Nat :=
  2 * gridDenominator base layer ^ 2 * (confidence + layer + 3)

def layerRegisterBound (base confidence layer : Nat) : Nat :=
  (layer + 1) * layerTrialCount base confidence layer + 1

def layerParentCount (height layer : Nat) : Nat :=
  if layer < height then 2 ^ (height - layer - 1) else 0

def outputGridBound (height base : Nat) : Nat :=
  height * base + 1

def concreteLayerSpec (height base confidence layer : Nat) : LayerSpec where
  trials := layerTrialCount base confidence layer
  registers := layerRegisterBound base confidence layer
  parents := layerParentCount height layer
  accepted := layerAcceptedCount base layer

def scheduleFrom (height base confidence : Nat) : Nat → Nat → List LayerSpec
  | _, 0 => []
  | layer, remaining + 1 =>
      concreteLayerSpec height base confidence layer ::
        scheduleFrom height base confidence (layer + 1) remaining

def concreteSchedule (height base confidence : Nat) : List LayerSpec :=
  scheduleFrom height base confidence 0 height

def scheduledSlotCount (height base confidence : Nat) : Nat → Nat → Nat
  | _, 0 => 0
  | layer, remaining + 1 =>
      layerSlotCount (concreteLayerSpec height base confidence layer) +
        scheduledSlotCount height base confidence (layer + 1) remaining

theorem scheduleFrom_length (height base confidence layer remaining : Nat) :
    (scheduleFrom height base confidence layer remaining).length = remaining := by
  induction remaining generalizing layer with
  | zero => rfl
  | succ remaining ih =>
      simp [scheduleFrom, ih]

theorem concreteSchedule_length (height base confidence : Nat) :
    (concreteSchedule height base confidence).length = height := by
  exact scheduleFrom_length height base confidence 0 height

theorem activeSlotCount_scheduleFrom
    (height base confidence layer remaining : Nat) :
    activeSlotCount (scheduleFrom height base confidence layer remaining) =
      scheduledSlotCount height base confidence layer remaining := by
  induction remaining generalizing layer with
  | zero => rfl
  | succ remaining ih =>
      simp [scheduleFrom, scheduledSlotCount, activeSlotCount, ih]

theorem concreteHierarchyCardinality (height base confidence : Nat) :
    codeCard (hierarchyCode (concreteSchedule height base confidence)
      (outputGridBound height base)) =
      scheduledSlotCount height base confidence 0 height +
        outputGridBound height base := by
  rw [codeCard_hierarchyCode]
  unfold concreteSchedule hierarchySlotCount
  rw [activeSlotCount_scheduleFrom]

theorem concreteLayerSlotCount_closed (height base confidence layer : Nat) :
    layerSlotCount (concreteLayerSpec height base confidence layer) =
      layerTrialCount base confidence layer *
        (layerRegisterBound base confidence layer *
          (1 + layerParentCount height layer *
            (layerAcceptedCount base layer *
              (layerAcceptedCount base layer + 1) / 2))) := by
  exact layerSlotCount_closed (concreteLayerSpec height base confidence layer)

/-! ## Register arithmetic and the concrete finish transition -/

def bitValue (bit : Bool) : Nat := if bit then 1 else 0

theorem bitValue_le_one (bit : Bool) : bitValue bit ≤ 1 := by
  cases bit <;> simp [bitValue]

theorem gridDenominator_pos {base : Nat} (hbase : 0 < base) (layer : Nat) :
    0 < gridDenominator base layer := by
  unfold gridDenominator
  exact Nat.mul_pos hbase (Nat.two_pow_pos _)

theorem layerTrialCount_pos {base : Nat} (hbase : 0 < base)
    (confidence layer : Nat) :
    0 < layerTrialCount base confidence layer := by
  unfold layerTrialCount
  exact Nat.mul_pos
    (Nat.mul_pos (by decide : 0 < 2)
      (Nat.pow_pos (gridDenominator_pos hbase layer)))
    (by omega)

theorem layerRegisterBound_pos (base confidence layer : Nat) :
    0 < layerRegisterBound base confidence layer := by
  unfold layerRegisterBound
  omega

theorem outputGridBound_pos (height base : Nat) :
    0 < outputGridBound height base := by
  unfold outputGridBound
  omega

def registerRepresents (layer trials completed register : Nat) : Prop :=
  ∃ incoming successes,
    register = incoming + successes ∧
      incoming ≤ layer * trials ∧ successes ≤ completed

def validBoundary (base confidence layer completed register : Nat) : Prop :=
  completed < layerTrialCount base confidence layer ∧
    registerRepresents layer (layerTrialCount base confidence layer)
      completed register

theorem initialRegisterRepresents (trials : Nat) :
    registerRepresents 0 trials 0 0 := by
  exact ⟨0, 0, by simp, by simp, by simp⟩

theorem initialBoundary_valid {base : Nat} (hbase : 0 < base)
    (confidence : Nat) :
    validBoundary base confidence 0 0 0 := by
  constructor
  · exact layerTrialCount_pos hbase confidence 0
  · exact initialRegisterRepresents _

theorem registerAfterBit_lt_bound
    (layer trials completed register : Nat) (bit : Bool)
    (hcompleted : completed < trials)
    (hrep : registerRepresents layer trials completed register) :
    register + bitValue bit < (layer + 1) * trials + 1 := by
  rcases hrep with ⟨incoming, successes, hregister, hincoming, hsuccesses⟩
  have hbit := bitValue_le_one bit
  rw [hregister]
  have hsuccess : successes + bitValue bit ≤ trials := by
    omega
  calc
    incoming + successes + bitValue bit
        = incoming + (successes + bitValue bit) := by omega
    _ ≤ layer * trials + trials := Nat.add_le_add hincoming hsuccess
    _ = (layer + 1) * trials := by
      rw [Nat.add_mul]
      simp
    _ < (layer + 1) * trials + 1 := Nat.lt_succ_self _

theorem registerRepresents_after_bit
    (layer trials completed register : Nat) (bit : Bool)
    (hrep : registerRepresents layer trials completed register) :
    registerRepresents layer trials (completed + 1)
      (register + bitValue bit) := by
  rcases hrep with ⟨incoming, successes, hregister, hincoming, hsuccesses⟩
  refine ⟨incoming, successes + bitValue bit, ?_, hincoming, ?_⟩
  · rw [hregister]
    omega
  · have hbit := bitValue_le_one bit
    omega

theorem gridDenominator_dvd_trialCount
    (base confidence layer : Nat) :
    gridDenominator base layer ∣ layerTrialCount base confidence layer := by
  refine ⟨2 * gridDenominator base layer * (confidence + layer + 3), ?_⟩
  unfold layerTrialCount
  simp [Nat.pow_succ, Nat.mul_left_comm, Nat.mul_comm]

theorem gridDenominator_dvd_nextTrialCount
    (base confidence layer : Nat) :
    gridDenominator base layer ∣ layerTrialCount base confidence (layer + 1) := by
  have hexp : layer / 16 ≤ (layer + 1) / 16 :=
    Nat.div_le_div_right (Nat.le_succ layer)
  have hgrid :
      gridDenominator base layer ∣ gridDenominator base (layer + 1) := by
    refine ⟨2 ^ ((layer + 1) / 16 - layer / 16), ?_⟩
    unfold gridDenominator
    calc
      base * 2 ^ ((layer + 1) / 16)
          = base * 2 ^ ((layer / 16) +
              ((layer + 1) / 16 - layer / 16)) := by
                rw [Nat.add_sub_of_le hexp]
      _ = base * (2 ^ (layer / 16) *
            2 ^ ((layer + 1) / 16 - layer / 16)) := by
              rw [Nat.pow_add]
      _ = base * 2 ^ (layer / 16) *
            2 ^ ((layer + 1) / 16 - layer / 16) := by
              simp [Nat.mul_assoc]
  exact Nat.dvd_trans hgrid
    (gridDenominator_dvd_trialCount base confidence (layer + 1))

theorem accumulatorIndex_le
    (denominator trials layer register : Nat)
    (hregister : register ≤ (layer + 1) * trials) :
    denominator * register / trials ≤ (layer + 1) * denominator := by
  apply Nat.div_le_of_le_mul
  have h := Nat.mul_le_mul_left denominator hregister
  calc
    denominator * register ≤ denominator * ((layer + 1) * trials) := h
    _ = trials * ((layer + 1) * denominator) := by
      simp [Nat.mul_left_comm, Nat.mul_comm]

theorem finalAccumulatorIndex_le
    (layer trials denominator completed register : Nat) (bit : Bool)
    (hcompleted : completed < trials)
    (hrep : registerRepresents layer trials completed register) :
    denominator * (register + bitValue bit) / trials ≤
      (layer + 1) * denominator := by
  have hlt := registerAfterBit_lt_bound layer trials completed register bit
    hcompleted hrep
  have hle : register + bitValue bit ≤ (layer + 1) * trials := by
    omega
  exact accumulatorIndex_le denominator trials layer
    (register + bitValue bit) hle

theorem nextRegister_le_layerTrials
    (base confidence layer accumulatorIndex : Nat)
    (hacc : accumulatorIndex ≤
      (layer + 1) * gridDenominator base layer) :
    layerTrialCount base confidence (layer + 1) * accumulatorIndex /
        gridDenominator base layer ≤
      (layer + 1) * layerTrialCount base confidence (layer + 1) := by
  apply Nat.div_le_of_le_mul
  have h := Nat.mul_le_mul_left
    (layerTrialCount base confidence (layer + 1)) hacc
  calc
    layerTrialCount base confidence (layer + 1) * accumulatorIndex
        ≤ layerTrialCount base confidence (layer + 1) *
            ((layer + 1) * gridDenominator base layer) := h
    _ = gridDenominator base layer *
          ((layer + 1) * layerTrialCount base confidence (layer + 1)) := by
            ac_rfl

theorem nextRegister_lt_bound
    (base confidence layer accumulatorIndex : Nat)
    (hacc : accumulatorIndex ≤
      (layer + 1) * gridDenominator base layer) :
    layerTrialCount base confidence (layer + 1) * accumulatorIndex /
        gridDenominator base layer <
      layerRegisterBound base confidence (layer + 1) := by
  have hreachable :=
    nextRegister_le_layerTrials base confidence layer accumulatorIndex hacc
  have hcartesian :
      (layer + 1) * layerTrialCount base confidence (layer + 1) ≤
        (layer + 2) * layerTrialCount base confidence (layer + 1) := by
    exact Nat.mul_le_mul_right
      (layerTrialCount base confidence (layer + 1))
      (Nat.le_succ (layer + 1))
  unfold layerRegisterBound
  exact Nat.lt_succ_of_le (Nat.le_trans hreachable hcartesian)

theorem nextRegister_eq_scale_mul
    {base : Nat} (hbase : 0 < base)
    (confidence layer accumulatorIndex : Nat) :
    layerTrialCount base confidence (layer + 1) * accumulatorIndex /
        gridDenominator base layer =
      (layerTrialCount base confidence (layer + 1) /
        gridDenominator base layer) * accumulatorIndex := by
  let denominator := gridDenominator base layer
  let nextTrials := layerTrialCount base confidence (layer + 1)
  let scale := nextTrials / denominator
  have hdenominator : 0 < denominator := gridDenominator_pos hbase layer
  have hdvd : denominator ∣ nextTrials :=
    gridDenominator_dvd_nextTrialCount base confidence layer
  have hscale : denominator * scale = nextTrials :=
    Nat.mul_div_cancel' hdvd
  calc
    nextTrials * accumulatorIndex / denominator
        = (denominator * scale) * accumulatorIndex / denominator := by
            rw [hscale]
    _ = denominator * (scale * accumulatorIndex) / denominator := by
          simp [Nat.mul_assoc]
    _ = scale * accumulatorIndex := by
          exact Nat.mul_div_cancel_left _ hdenominator

theorem nextRegisterRepresents
    (base confidence layer accumulatorIndex : Nat)
    (hacc : accumulatorIndex ≤
      (layer + 1) * gridDenominator base layer) :
    registerRepresents (layer + 1)
      (layerTrialCount base confidence (layer + 1)) 0
      (layerTrialCount base confidence (layer + 1) * accumulatorIndex /
        gridDenominator base layer) := by
  let nextRegister :=
    layerTrialCount base confidence (layer + 1) * accumulatorIndex /
      gridDenominator base layer
  refine ⟨nextRegister, 0, by simp [nextRegister], ?_, by simp⟩
  exact nextRegister_le_layerTrials base confidence layer accumulatorIndex hacc

theorem outputIndex_lt_bound
    (base denominator accumulatorIndex layerCount : Nat)
    (hacc : accumulatorIndex ≤ layerCount * denominator) :
    base * accumulatorIndex / denominator < layerCount * base + 1 := by
  apply Nat.lt_succ_of_le
  apply Nat.div_le_of_le_mul
  have h := Nat.mul_le_mul_left base hacc
  calc
    base * accumulatorIndex ≤ base * (layerCount * denominator) := h
    _ = denominator * (layerCount * base) := by
      simp [Nat.mul_left_comm, Nat.mul_comm]

inductive FinishResult where
  | boundary (layer completed register : Nat)
  | output (index : Nat)
deriving DecidableEq, Repr

def finishTrial (height base confidence layer completed register : Nat)
    (bit : Bool) : FinishResult :=
  let trials := layerTrialCount base confidence layer
  let denominator := gridDenominator base layer
  let registerValue := register + bitValue bit
  if completed + 1 < trials then
    FinishResult.boundary layer (completed + 1) registerValue
  else
    let accumulatorIndex := denominator * registerValue / trials
    if layer + 1 < height then
      let nextTrials := layerTrialCount base confidence (layer + 1)
      let nextRegister := nextTrials * accumulatorIndex / denominator
      FinishResult.boundary (layer + 1) 0 nextRegister
    else
      let outputIndex := base * accumulatorIndex / denominator
      FinishResult.output outputIndex

def finishValid (height base confidence : Nat) : FinishResult → Prop
  | FinishResult.boundary layer completed register =>
      layer < height ∧ validBoundary base confidence layer completed register
  | FinishResult.output index => index < outputGridBound height base

theorem finishTrial_same_layer
    (height base confidence layer completed register : Nat) (bit : Bool)
    (hsame : completed + 1 < layerTrialCount base confidence layer) :
    finishTrial height base confidence layer completed register bit =
      FinishResult.boundary layer (completed + 1) (register + bitValue bit) := by
  simp [finishTrial, hsame]

theorem finishTrial_next_layer
    (height base confidence layer completed register : Nat) (bit : Bool)
    (hsame : ¬ completed + 1 < layerTrialCount base confidence layer)
    (hnext : layer + 1 < height) :
    finishTrial height base confidence layer completed register bit =
      FinishResult.boundary (layer + 1) 0
        (layerTrialCount base confidence (layer + 1) *
          (gridDenominator base layer * (register + bitValue bit) /
            layerTrialCount base confidence layer) /
          gridDenominator base layer) := by
  simp [finishTrial, hsame, hnext]

theorem finishTrial_output
    (height base confidence layer completed register : Nat) (bit : Bool)
    (hsame : ¬ completed + 1 < layerTrialCount base confidence layer)
    (hnext : ¬ layer + 1 < height) :
    finishTrial height base confidence layer completed register bit =
      FinishResult.output
        (base *
          (gridDenominator base layer * (register + bitValue bit) /
            layerTrialCount base confidence layer) /
          gridDenominator base layer) := by
  simp [finishTrial, hsame, hnext]

theorem finishTrial_preserves_valid
    {height base confidence layer completed register : Nat}
    (hbase : 0 < base) (hlayer : layer < height)
    (hvalid : validBoundary base confidence layer completed register)
    (bit : Bool) :
    finishValid height base confidence
      (finishTrial height base confidence layer completed register bit) := by
  let trials := layerTrialCount base confidence layer
  let denominator := gridDenominator base layer
  let accumulatorIndex :=
    denominator * (register + bitValue bit) / trials
  by_cases hsame : completed + 1 < trials
  · rw [finishTrial_same_layer height base confidence layer completed register bit
      (by simpa [trials] using hsame)]
    constructor
    · exact hlayer
    · constructor
      · simpa [trials] using hsame
      · exact registerRepresents_after_bit layer trials completed register bit
          hvalid.2
  · have hacc : accumulatorIndex ≤ (layer + 1) * denominator := by
      exact finalAccumulatorIndex_le layer trials denominator completed register bit
        (by simpa [trials] using hvalid.1) hvalid.2
    by_cases hnext : layer + 1 < height
    · rw [finishTrial_next_layer height base confidence layer completed register bit
        (by simpa [trials] using hsame) hnext]
      constructor
      · exact hnext
      · constructor
        · exact layerTrialCount_pos hbase confidence (layer + 1)
        · exact nextRegisterRepresents base confidence layer accumulatorIndex
            (by simpa [accumulatorIndex, denominator] using hacc)
    · rw [finishTrial_output height base confidence layer completed register bit
        (by simpa [trials] using hsame) hnext]
      have hfinal : layer + 1 = height := by omega
      have hout := outputIndex_lt_bound base denominator accumulatorIndex
        (layer + 1) hacc
      simpa [finishValid, outputGridBound, accumulatorIndex, denominator,
        trials, hfinal] using hout

/-! ## The complete finite remaining-trial schedule -/

def trialCountsFrom (base confidence : Nat) : Nat → Nat → List Nat
  | _, 0 => []
  | layer, remaining + 1 =>
      layerTrialCount base confidence layer ::
        trialCountsFrom base confidence (layer + 1) remaining

def futureTrialCount (height base confidence layer : Nat) : Nat :=
  (trialCountsFrom base confidence (layer + 1)
    (height - (layer + 1))).sum

def concreteRemainingBudget
    (height base confidence layer completed : Nat) : Nat :=
  remainingTrials (layerTrialCount base confidence layer) completed
    (futureTrialCount height base confidence layer)

theorem futureTrialCount_step
    (height base confidence layer : Nat)
    (hnext : layer + 1 < height) :
    futureTrialCount height base confidence layer =
      layerTrialCount base confidence (layer + 1) +
        futureTrialCount height base confidence (layer + 1) := by
  unfold futureTrialCount
  have hsub :
      height - (layer + 1) = (height - (layer + 2)) + 1 := by
    omega
  rw [hsub]
  simp [trialCountsFrom]

theorem concreteRemainingBudget_same_layer
    (height base confidence layer completed : Nat)
    (hcompleted : completed < layerTrialCount base confidence layer) :
    concreteRemainingBudget height base confidence layer (completed + 1) + 1 =
      concreteRemainingBudget height base confidence layer completed := by
  unfold concreteRemainingBudget
  exact remainingTrials_same_layer _ _ _ hcompleted

theorem concreteRemainingBudget_layer_boundary
    {base : Nat} (hbase : 0 < base)
    (height confidence layer : Nat)
    (hnext : layer + 1 < height) :
    concreteRemainingBudget height base confidence layer
        (layerTrialCount base confidence layer - 1) =
      concreteRemainingBudget height base confidence (layer + 1) 0 + 1 := by
  unfold concreteRemainingBudget
  rw [remainingTrials_layer_boundary
    (layerTrialCount base confidence layer)
    (futureTrialCount height base confidence layer)
    (layerTrialCount_pos hbase confidence layer)]
  rw [futureTrialCount_step height base confidence layer hnext]
  unfold remainingTrials
  have hnextPos := layerTrialCount_pos hbase confidence (layer + 1)
  omega

theorem concreteRemainingBudget_final_layer
    {base : Nat} (hbase : 0 < base)
    (height confidence layer : Nat)
    (hlast : layer + 1 = height) :
    concreteRemainingBudget height base confidence layer
      (layerTrialCount base confidence layer - 1) = 1 := by
  unfold concreteRemainingBudget futureTrialCount
  have hzero : height - (layer + 1) = 0 := by omega
  rw [hzero]
  simp only [trialCountsFrom, List.sum_nil]
  unfold remainingTrials
  have hpositive := layerTrialCount_pos hbase confidence layer
  omega

/-! ## Finite first-hit geometric identity with an explicit tail -/

def wpow {W : Type} (A : WeightAlgebra W) (x : W) : Nat → W
  | 0 => A.one
  | n + 1 => A.mul (wpow A x n) x

def geometricPrefix {W : Type} (A : WeightAlgebra W)
    (reject accept : W) : Nat → W
  | 0 => A.zero
  | n + 1 =>
      A.add (geometricPrefix A reject accept n)
        (A.mul (wpow A reject n) accept)

theorem geometricPrefix_with_tail {W : Type} (A : WeightAlgebra W)
    (reject accept : W)
    (hnormalized : A.add reject accept = A.one)
    (n : Nat) :
    A.add (geometricPrefix A reject accept n) (wpow A reject n) = A.one := by
  induction n with
  | zero => simp [geometricPrefix, wpow, A.zero_add]
  | succ n ih =>
      simp only [geometricPrefix, wpow]
      calc
        A.add
            (A.add (geometricPrefix A reject accept n)
              (A.mul (wpow A reject n) accept))
            (A.mul (wpow A reject n) reject)
            = A.add (geometricPrefix A reject accept n)
                (A.add (A.mul (wpow A reject n) accept)
                  (A.mul (wpow A reject n) reject)) := by
                    rw [A.add_assoc]
        _ = A.add (geometricPrefix A reject accept n)
              (A.mul (wpow A reject n) (A.add accept reject)) := by
                rw [A.left_distrib]
        _ = A.add (geometricPrefix A reject accept n)
              (A.mul (wpow A reject n) A.one) := by
                rw [A.add_comm accept reject, hnormalized]
        _ = A.add (geometricPrefix A reject accept n)
              (wpow A reject n) := by
                rw [A.mul_one]
        _ = A.one := ih

def firstHitPrefix {W : Type} (A : WeightAlgebra W)
    (reject childZero childOne : W) (n : Nat) : W :=
  geometricPrefix A reject (A.add childZero childOne) n

theorem firstHitPrefix_with_rejection_tail {W : Type}
    (A : WeightAlgebra W) (reject childZero childOne : W)
    (hrow : A.add reject (A.add childZero childOne) = A.one)
    (n : Nat) :
    A.add (firstHitPrefix A reject childZero childOne n)
      (wpow A reject n) = A.one := by
  exact geometricPrefix_with_tail A reject (A.add childZero childOne) hrow n

/-! ## Uniform ordinary-time risk and BOS quantifier order -/

def UniformEventuallyAtMost {Law : Type}
    (risk : Law → Nat → Nat) (target : Nat) : Prop :=
  ∃ threshold, ∀ law time, threshold ≤ time → risk law time ≤ target

def PointwiseEventuallyAtMost {Law : Type}
    (risk : Law → Nat → Nat) (target : Nat) : Prop :=
  ∀ law, EventuallyAtMost (risk law) target

theorem uniformEventuallyAtMost_implies_pointwise {Law : Type}
    (risk : Law → Nat → Nat) (target : Nat)
    (huniform : UniformEventuallyAtMost risk target) :
    PointwiseEventuallyAtMost risk target := by
  rcases huniform with ⟨threshold, hthreshold⟩
  intro law
  exact ⟨threshold, fun time htime => hthreshold law time htime⟩

theorem uniformEventuallyAtMost_of_terminal_and_tail {Law : Type}
    (risk unfinished : Law → Nat → Nat)
    (terminalBad : Law → Nat)
    (terminalBudget tailBudget timeBudget threshold : Nat)
    (hbad : ∀ law time,
      risk law time ≤ terminalBad law + unfinished law time)
    (hterminal : ∀ law, terminalBad law ≤ terminalBudget)
    (hpositive : 0 < threshold)
    (hmarkov : ∀ law time, time * unfinished law time ≤ timeBudget)
    (hthreshold : timeBudget ≤ threshold * tailBudget) :
    UniformEventuallyAtMost risk (terminalBudget + tailBudget) := by
  refine ⟨threshold, ?_⟩
  intro law time htime
  have htimepos : 0 < time := Nat.lt_of_lt_of_le hpositive htime
  have hthresholdTime : timeBudget ≤ time * tailBudget := by
    exact Nat.le_trans hthreshold (Nat.mul_le_mul_right tailBudget htime)
  have htail : unfinished law time ≤ tailBudget :=
    tailBudget_of_threshold time (unfinished law time) tailBudget timeBudget
      htimepos (hmarkov law time) hthresholdTime
  exact Nat.le_trans (hbad law time)
    (Nat.add_le_add (hterminal law) htail)

theorem uniformBOS_scaled_threshold {Law : Type}
    (risk unfinished : Law → Nat → Nat)
    (terminalBad : Law → Nat)
    (terminalBudget timeBudget threshold : Nat)
    (hbad : ∀ law time,
      risk law time ≤ terminalBad law + unfinished law time)
    (hterminal : ∀ law, terminalBad law ≤ terminalBudget)
    (hpositive : 0 < threshold)
    (hmarkov : ∀ law time, time * unfinished law time ≤ timeBudget)
    (hthreshold : timeBudget ≤ threshold * terminalBudget) :
    UniformEventuallyAtMost risk (terminalBudget + terminalBudget) := by
  exact uniformEventuallyAtMost_of_terminal_and_tail
    risk unfinished terminalBad terminalBudget terminalBudget timeBudget threshold
    hbad hterminal hpositive hmarkov hthreshold

end ReverseHierarchicalEntropy.ConcreteScheduleRisk

#print axioms ReverseHierarchicalEntropy.ConcreteScheduleRisk.concreteHierarchyCardinality
#print axioms ReverseHierarchicalEntropy.ConcreteScheduleRisk.finishTrial_preserves_valid
#print axioms ReverseHierarchicalEntropy.ConcreteScheduleRisk.concreteRemainingBudget_layer_boundary
#print axioms ReverseHierarchicalEntropy.ConcreteScheduleRisk.geometricPrefix_with_tail
#print axioms ReverseHierarchicalEntropy.ConcreteScheduleRisk.firstHitPrefix_with_rejection_tail
#print axioms ReverseHierarchicalEntropy.ConcreteScheduleRisk.uniformEventuallyAtMost_of_terminal_and_tail

import Init.Omega
import Init.Data.Nat.Dvd
import Scientific.Inference.SharedRegisterInvariant

/-!
# Exact integer-register arithmetic for C's reverse-hierarchy machine

This module isolates the arithmetic obligations created by the concrete
`ReverseHierarchyEstimator` transition.  It reuses D's already kernel-checked
`SharedRegisterInvariant` declarations.  The definitions match C's current
working-tree source: `gridDenominator = base * 2^(layer/16)`,
`layerTrialCount = 2 * gridDenominator^2 * (confidence+layer+3)`, and the
register is a single integer in `Fin ((layer+1)*trialCount+1)`.

The checked theorems establish exact divisibility into the next layer,
non-wrapping accumulator/output conversions, and the layer-state polynomial
bound.  They do not prove the probability law or the whole estimator theorem.
-/

namespace Scientific.Inference.ReverseHierarchyRegisterArithmetic

open Scientific.Inference.SharedRegisterInvariant

def gridDenominator (base layer : Nat) : Nat :=
  base * 2 ^ (layer / 16)

def layerTrialCount (base confidence layer : Nat) : Nat :=
  2 * gridDenominator base layer ^ 2 * (confidence + layer + 3)

def layerRegisterBound (layer trials : Nat) : Nat :=
  (layer + 1) * trials + 1

def layerLocalStateCount (parents accepted : Nat) : Nat :=
  1 + parents * (accepted * (accepted + 1) / 2)

def layerStateCount (layer trials parents accepted : Nat) : Nat :=
  trials * layerRegisterBound layer trials * layerLocalStateCount parents accepted

/-- Reachable-register invariant for the actual `Fin` register in
`ReverseHierarchyEstimator`: the integer is the (possibly non-integral-grid)
incoming accumulator already scaled by the trial count, plus the number of
completed success coins.  The scaled base is bounded by `layer*trials`; it
need not itself be a multiple of `trials`. -/
def registerRepresents (layer trials completed register : Nat) : Prop :=
  ∃ base successes,
    register = base + successes ∧ base ≤ layer * trials ∧ successes ≤ completed

theorem gridDenominator_pos {base : Nat} (hbase : 0 < base) (layer : Nat) :
    0 < gridDenominator base layer := by
  unfold gridDenominator
  exact Nat.mul_pos hbase (Nat.two_pow_pos _)

theorem gridDenominator_dvd_trialCount
    (base confidence layer : Nat) :
    gridDenominator base layer ∣ layerTrialCount base confidence layer := by
  refine ⟨2 * gridDenominator base layer * (confidence + layer + 3), ?_⟩
  unfold layerTrialCount
  simp [Nat.pow_succ, Nat.mul_left_comm, Nat.mul_comm]

/-- The denominator at layer `r` divides the next layer's trial count.
This is the exact condition needed to transfer the integer accumulator
without truncation when C's transition returns to the next selection state. -/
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
          = base * 2 ^ ((layer / 16) + ((layer + 1) / 16 - layer / 16)) := by
              rw [Nat.add_sub_of_le hexp]
      _ = base * (2 ^ (layer / 16) *
            2 ^ ((layer + 1) / 16 - layer / 16)) := by
              rw [Nat.pow_add]
      _ = base * 2 ^ (layer / 16) *
            2 ^ ((layer + 1) / 16 - layer / 16) := by
              simp [Nat.mul_assoc]
  exact Nat.dvd_trans hgrid
    (gridDenominator_dvd_trialCount base confidence (layer + 1))

theorem nextTrialCount_eq_denominator_mul_scale
    (base confidence layer : Nat) :
    gridDenominator base layer *
        (layerTrialCount base confidence (layer + 1) /
          gridDenominator base layer) =
      layerTrialCount base confidence (layer + 1) :=
  Nat.mul_div_cancel' (gridDenominator_dvd_nextTrialCount base confidence layer)

/-- Bound the rounded current-layer accumulator index before constructing the
next layer's `Fin` register. -/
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

/-- The next-layer integer register is exactly representable and fits its
allocated `Fin` bound.  This directly instantiates the checked D invariant. -/
theorem nextLayerRegister_lt_bound
    (nextLayer denominator scale accumulatorIndex : Nat)
    (hdenominator : 0 < denominator)
    (haccumulatorIndex : accumulatorIndex ≤ nextLayer * denominator) :
    (denominator * scale) * accumulatorIndex / denominator <
      layerRegisterBound nextLayer (denominator * scale) := by
  exact Scientific.Inference.SharedRegisterInvariant.next_register_lt_bound
    nextLayer denominator scale accumulatorIndex hdenominator haccumulatorIndex

/-- Concrete schedule corollary: C's next-layer `Fin` register conversion
does not wrap. -/
theorem scheduledNextLayerRegister_lt_bound
    (base confidence layer accumulatorIndex : Nat)
    (hbase : 0 < base)
    (haccumulatorIndex : accumulatorIndex ≤
      (layer + 1) * gridDenominator base layer) :
    layerTrialCount base confidence (layer + 1) * accumulatorIndex /
        gridDenominator base layer <
      layerRegisterBound (layer + 1)
        (layerTrialCount base confidence (layer + 1)) := by
  let denominator := gridDenominator base layer
  let scale := layerTrialCount base confidence (layer + 1) / denominator
  have hdenominator : 0 < denominator := gridDenominator_pos hbase layer
  have hscale : denominator * scale =
      layerTrialCount base confidence (layer + 1) :=
    nextTrialCount_eq_denominator_mul_scale base confidence layer
  rw [← hscale]
  exact nextLayerRegister_lt_bound (layer + 1) denominator scale
    accumulatorIndex hdenominator haccumulatorIndex

/-- The final decoder-grid index also fits its exact allocated `Fin` bound. -/
theorem outputIndex_lt_bound
    (base denominator accumulatorIndex layerCount : Nat)
    (haccumulatorIndex : accumulatorIndex ≤ layerCount * denominator) :
    base * accumulatorIndex / denominator < layerCount * base + 1 := by
  apply Nat.lt_succ_of_le
  apply Nat.div_le_of_le_mul
  have h := Nat.mul_le_mul_left base haccumulatorIndex
  calc
    base * accumulatorIndex ≤ base * (layerCount * denominator) := h
    _ = denominator * (layerCount * base) := by
      simp [Nat.mul_left_comm, Nat.mul_comm]

/-- The generalized `base+s` register bound needed when the layer accumulator
is represented on a rational grid.  Unlike the earlier checked
`SharedRegisterInvariant.register_after_bit_lt_bound`, this does not assume
that `base` is an integer multiple of `trials`. -/
theorem baseRegisterAfterBit_lt_bound
    (layer trials base successes completed : Nat) (bit : Bool)
    (hbase : base ≤ layer * trials)
    (hcompleted : completed < trials)
    (hsuccesses : successes ≤ completed) :
    base + successes +
        Scientific.Inference.SharedRegisterInvariant.bitValue bit <
      layerRegisterBound layer trials := by
  have hbit := Scientific.Inference.SharedRegisterInvariant.bitValue_le_one bit
  have hsuccesses' :
      successes + Scientific.Inference.SharedRegisterInvariant.bitValue bit ≤ trials := by
    omega
  have hsum :
      base + (successes +
        Scientific.Inference.SharedRegisterInvariant.bitValue bit) ≤
          layer * trials + trials :=
    Nat.add_le_add hbase hsuccesses'
  calc
    base + successes + Scientific.Inference.SharedRegisterInvariant.bitValue bit
        = base + (successes +
            Scientific.Inference.SharedRegisterInvariant.bitValue bit) := by
              simp [Nat.add_assoc]
    _ ≤ layer * trials + trials := hsum
    _ = (layer + 1) * trials := by
          rw [Nat.add_mul]
          simp
    _ < layerRegisterBound layer trials := Nat.lt_succ_self _

/-- The concrete one-symbol transition's final coin update cannot wrap its
`Fin ((layer+1)*trials+1)` register, provided the pre-state satisfies the
shared-register decomposition. -/
theorem registerAfterBit_lt_bound
    (layer trials completed register : Nat) (bit : Bool)
    (hcompleted : completed < trials)
    (hrep : registerRepresents layer trials completed register) :
    register + Scientific.Inference.SharedRegisterInvariant.bitValue bit <
      layerRegisterBound layer trials := by
  rcases hrep with ⟨base, successes, hregister, hbase, hsuccesses⟩
  rw [hregister]
  exact baseRegisterAfterBit_lt_bound layer trials base successes completed bit
    hbase hcompleted hsuccesses

/-- After a trial coin, the same integer register again has the exact
`N*a+s` representation, now with the completed-trial counter incremented. -/
theorem registerRepresents_after_bit
    (layer trials completed register : Nat) (bit : Bool)
    (hrep : registerRepresents layer trials completed register) :
    registerRepresents layer trials (completed + 1)
      (register + Scientific.Inference.SharedRegisterInvariant.bitValue bit) := by
  rcases hrep with ⟨base, successes, hregister, hbase, hsuccesses⟩
  refine ⟨base, successes +
    Scientific.Inference.SharedRegisterInvariant.bitValue bit, ?_, hbase, ?_⟩
  · rw [hregister]
    simp [Nat.add_assoc]
  · have hbit := Scientific.Inference.SharedRegisterInvariant.bitValue_le_one bit
    omega

/-- At the final trial, the register invariant bounds the rounded grid index
by `(layer+1)*denominator`; this is the exact input required by the checked
next-layer and output-grid no-wrap lemmas. -/
theorem finalAccumulatorIndex_le
    (layer trials denominator completed register : Nat) (bit : Bool)
    (hcompleted : completed < trials)
    (hrep : registerRepresents layer trials completed register) :
    denominator *
        (register + Scientific.Inference.SharedRegisterInvariant.bitValue bit) /
          trials ≤ (layer + 1) * denominator := by
  have hnoWrap := registerAfterBit_lt_bound layer trials completed register bit
    hcompleted hrep
  have hregisterValue :
      register + Scientific.Inference.SharedRegisterInvariant.bitValue bit ≤
        (layer + 1) * trials := by
    unfold layerRegisterBound at hnoWrap
    omega
  exact accumulatorIndex_le denominator trials layer
    (register + Scientific.Inference.SharedRegisterInvariant.bitValue bit) hregisterValue

/-- The next layer starts in its exact selection state with trial counter zero
and a shared register representing the rounded accumulator as its scaled base
plus zero successes. -/
theorem initialRegisterRepresents (layer trials : Nat) :
    registerRepresents layer trials 0 0 := by
  exact ⟨0, 0, by simp, by omega, by omega⟩

/-- The actual next-layer register produced by `finishHierarchyTrial` is a
valid zero-completed-trial shared register. -/
theorem scheduledNextLayerBase_le_layerTrials
    (base confidence layer accumulatorIndex : Nat)
    (hbase : 0 < base)
    (haccumulatorIndex : accumulatorIndex ≤
      (layer + 1) * gridDenominator base layer) :
    layerTrialCount base confidence (layer + 1) * accumulatorIndex /
        gridDenominator base layer ≤
      (layer + 1) * layerTrialCount base confidence (layer + 1) := by
  let denominator := gridDenominator base layer
  let nextTrials := layerTrialCount base confidence (layer + 1)
  let scale := nextTrials / denominator
  have hdenominator : 0 < denominator := gridDenominator_pos hbase layer
  have hscale : denominator * scale = nextTrials :=
    nextTrialCount_eq_denominator_mul_scale base confidence layer
  have hregisterEq : nextTrials * accumulatorIndex / denominator =
      scale * accumulatorIndex := by
    rw [← hscale]
    exact Scientific.Inference.SharedRegisterInvariant.next_register_eq
      denominator scale accumulatorIndex hdenominator
  have hmul : scale * accumulatorIndex ≤
      scale * ((layer + 1) * denominator) :=
    Nat.mul_le_mul_left scale haccumulatorIndex
  have hmul' : scale * accumulatorIndex ≤
      (layer + 1) * (denominator * scale) := by
    calc
      scale * accumulatorIndex ≤ scale * ((layer + 1) * denominator) := hmul
      _ = (layer + 1) * (scale * denominator) := by
        calc
          scale * ((layer + 1) * denominator) =
              (scale * (layer + 1)) * denominator := by
                exact (Nat.mul_assoc scale (layer + 1) denominator).symm
          _ = ((layer + 1) * scale) * denominator := by
                rw [Nat.mul_comm scale (layer + 1)]
          _ = (layer + 1) * (scale * denominator) :=
                Nat.mul_assoc (layer + 1) scale denominator
      _ = (layer + 1) * (denominator * scale) := by
        rw [Nat.mul_comm scale denominator]
  calc
    nextTrials * accumulatorIndex / denominator = scale * accumulatorIndex :=
      hregisterEq
    _ ≤ (layer + 1) * (denominator * scale) := hmul'
    _ = (layer + 1) * nextTrials := by rw [hscale]

theorem scheduledNextLayerRegisterRepresents
    (base confidence layer accumulatorIndex : Nat)
    (hbase : 0 < base)
    (haccumulatorIndex : accumulatorIndex ≤
      (layer + 1) * gridDenominator base layer) :
    registerRepresents (layer + 1)
      (layerTrialCount base confidence (layer + 1)) 0
      (layerTrialCount base confidence (layer + 1) * accumulatorIndex /
        gridDenominator base layer) := by
  refine ⟨layerTrialCount base confidence (layer + 1) * accumulatorIndex /
      gridDenominator base layer, 0, by simp, ?_, by omega⟩
  exact scheduledNextLayerBase_le_layerTrials base confidence layer
    accumulatorIndex hbase haccumulatorIndex

/-- Concrete final decoder-grid conversion is within the `hierarchyHeight * base`
integer range; adding one makes C's `Fin outputGridBound` construction safe. -/
theorem finalOutputIndex_lt_bound
    (base layer trials denominator completed register : Nat) (bit : Bool)
    (hcompleted : completed < trials)
    (hrep : registerRepresents layer trials completed register) :
    base * (denominator *
        (register + Scientific.Inference.SharedRegisterInvariant.bitValue bit) /
          trials) / denominator < (layer + 1) * base + 1 := by
  have hacc := finalAccumulatorIndex_le layer trials denominator completed
    register bit hcompleted hrep
  exact outputIndex_lt_bound base denominator
    (denominator *
      (register + Scientific.Inference.SharedRegisterInvariant.bitValue bit) / trials)
    (layer + 1) hacc

/-- Exact state-count envelope for the concrete triangular child counter and
shared register.  Here `accepted=4/alpha` and
`trials=2*alpha^(-2)*(confidence+layer+3)`. -/
theorem layerStateCount_le
    (layer denominator parents lengthFactor : Nat)
    (hdenominator : 1 ≤ denominator)
    (hparents : 1 ≤ parents)
    (hlength : 1 ≤ lengthFactor) :
    layerStateCount layer (2 * denominator * denominator * lengthFactor)
        parents (4 * denominator) ≤
      88 * parents * (layer + 1) * denominator ^ 6 * lengthFactor ^ 2 := by
  have htri :
      (4 * denominator) * (4 * denominator + 1) / 2 ≤
        10 * denominator * denominator := by
    apply Nat.div_le_of_le_mul
    have hdSq : denominator ≤ denominator * denominator := by
      simpa using Nat.mul_le_mul_left denominator hdenominator
    have hfour : 4 * denominator ≤ 4 * denominator * denominator := by
      calc
        4 * denominator ≤ 4 * (denominator * denominator) :=
          Nat.mul_le_mul_left 4 hdSq
        _ = 4 * denominator * denominator := by simp [Nat.mul_assoc]
    have hproduct :
        (4 * denominator) * (4 * denominator + 1) =
          16 * denominator * denominator + 4 * denominator := by
      simp [Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm]
    rw [hproduct]
    let sq := denominator * denominator
    have hfourSq : 4 * denominator ≤ 4 * sq := by
      simpa [sq, Nat.mul_assoc] using hfour
    calc
      16 * denominator * denominator + 4 * denominator
          ≤ 16 * sq + 4 * sq := by
                exact Nat.add_le_add
                  (by simp [sq, Nat.mul_assoc]) hfourSq
      _ = 20 * denominator * denominator := by
            have hsum : 16 * sq + 4 * sq = 20 * sq := by omega
            simpa [sq, Nat.mul_assoc] using hsum
      _ ≤ 2 * (10 * denominator * denominator) := by
            have hconst : 20 * (denominator * denominator) =
                2 * (10 * (denominator * denominator)) := by
              calc
                20 * (denominator * denominator) =
                    (2 * 10) * (denominator * denominator) := by rfl
                _ = 2 * (10 * (denominator * denominator)) := by
                      rw [Nat.mul_assoc]
            simpa [Nat.mul_assoc] using Nat.le_of_eq hconst
  have hlocal :
      layerLocalStateCount parents (4 * denominator) ≤
        11 * parents * denominator * denominator := by
    unfold layerLocalStateCount
    have hmul := Nat.mul_le_mul_left parents htri
    have hmul' : parents * (4 * denominator * (4 * denominator + 1) / 2) ≤
        10 * (parents * (denominator * denominator)) := by
      calc
        parents * (4 * denominator * (4 * denominator + 1) / 2)
            ≤ parents * (10 * denominator * denominator) := hmul
        _ = 10 * (parents * (denominator * denominator)) := by
              simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have hparentsPos : 0 < parents := by omega
    have hdenominatorPos : 0 < denominator := by omega
    have hpdPos : 0 < parents * (denominator * denominator) := by
      exact Nat.mul_pos hparentsPos (Nat.mul_pos hdenominatorPos hdenominatorPos)
    have hpd : 1 ≤ parents * (denominator * denominator) := Nat.succ_le_of_lt hpdPos
    calc
      1 + parents * (4 * denominator * (4 * denominator + 1) / 2)
          ≤ 1 + 10 * (parents * (denominator * denominator)) :=
              Nat.add_le_add_left hmul' 1
      _ ≤ 11 * (parents * (denominator * denominator)) := by omega
      _ = 11 * parents * denominator * denominator := by
            simp [Nat.mul_assoc]
  have htrials : 1 ≤ 2 * denominator * denominator * lengthFactor := by
    have hdenominatorPos : 0 < denominator := by omega
    have hlengthPos : 0 < lengthFactor := by omega
    have hpos1 : 0 < 2 * (denominator * denominator) :=
      Nat.mul_pos (by decide : 0 < 2)
        (Nat.mul_pos hdenominatorPos hdenominatorPos)
    have hpos : 0 < 2 * denominator * denominator * lengthFactor := by
      simpa [Nat.mul_assoc] using Nat.mul_pos hpos1 hlengthPos
    omega
  have hregister :
      layerRegisterBound layer (2 * denominator * denominator * lengthFactor) ≤
        2 * (layer + 1) *
          (2 * denominator * denominator * lengthFactor) := by
    unfold layerRegisterBound
    have hlayer : 1 ≤ layer + 1 := by omega
    have hlayerTrials :
        1 ≤ (layer + 1) * (2 * denominator * denominator * lengthFactor) := by
      simpa using Nat.mul_le_mul hlayer htrials
    calc
      (layer + 1) * (2 * denominator * denominator * lengthFactor) + 1
          ≤ (layer + 1) * (2 * denominator * denominator * lengthFactor) +
              (layer + 1) * (2 * denominator * denominator * lengthFactor) :=
                Nat.add_le_add_left hlayerTrials _
      _ = 2 * (layer + 1) *
            (2 * denominator * denominator * lengthFactor) := by
              calc
                (layer + 1) * (2 * denominator * denominator * lengthFactor) +
                    (layer + 1) * (2 * denominator * denominator * lengthFactor)
                    = 2 * ((layer + 1) *
                        (2 * denominator * denominator * lengthFactor)) :=
                          (Nat.two_mul _).symm
                _ = 2 * (layer + 1) *
                      (2 * denominator * denominator * lengthFactor) := by
                        exact (Nat.mul_assoc 2 (layer + 1)
                          (2 * denominator * denominator * lengthFactor)).symm
  let trials := 2 * denominator * denominator * lengthFactor
  let registerUpper := 2 * (layer + 1) * trials
  have hregister' : trials * layerRegisterBound layer trials ≤
      trials * registerUpper := by
    exact Nat.mul_le_mul_left trials hregister
  have hproduct1 := Nat.mul_le_mul_right
    (layerLocalStateCount parents (4 * denominator)) hregister'
  have hproduct2 := Nat.mul_le_mul_left (trials * registerUpper) hlocal
  have hproduct := Nat.le_trans hproduct1 hproduct2
  change trials * layerRegisterBound layer trials *
      layerLocalStateCount parents (4 * denominator) ≤ _
  calc
    trials * layerRegisterBound layer trials *
        layerLocalStateCount parents (4 * denominator)
        ≤ (trials * registerUpper) *
            (11 * parents * denominator * denominator) := by
          simpa [Nat.mul_assoc, registerUpper] using hproduct
    _ = 88 * parents * (layer + 1) * denominator ^ 6 * lengthFactor ^ 2 := by
          dsimp [trials, registerUpper]
          simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

end Scientific.Inference.ReverseHierarchyRegisterArithmetic

#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.gridDenominator_dvd_trialCount
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.gridDenominator_dvd_nextTrialCount
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.accumulatorIndex_le
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.scheduledNextLayerRegister_lt_bound
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.outputIndex_lt_bound
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.registerAfterBit_lt_bound
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.registerRepresents_after_bit
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.finalAccumulatorIndex_le
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.finalOutputIndex_lt_bound
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.initialRegisterRepresents
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.scheduledNextLayerRegisterRepresents
#print axioms Scientific.Inference.ReverseHierarchyRegisterArithmetic.layerStateCount_le

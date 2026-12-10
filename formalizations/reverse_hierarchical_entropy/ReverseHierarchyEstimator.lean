import BOSMachineCompiler
import Scientific.Inference.FiniteEnumCore
import PaddedLayerTrial
import SharedLayerRegister
import PaddedEntropyLaw
import ReverseHierarchyCounterBridge
import Scientific.Inference.ReverseHierarchyRegisterArithmetic

/-!
# The concrete padded reverse-hierarchical entropy estimator

This file defines the actual finite-state transition system used in CSP-0008.
It has no abstract layer-subroutine parameter:

* parents are the consecutive padded binary blocks;
* collection uses rejection sampling within the retained parent;
* the accepted child count is stored in the triangular type
  `Σ v : Fin m, Fin (v+1)`;
* the terminal coin is exactly `h(k/m)`;
* completed-layer accumulation uses the shared integer `N a + s`;
* layer advancement and final output rounding are deterministic; and
* the decoder is clipped to the BOS range.

The risk proof is assembled in `ReverseHierarchyPrincipalTheorem.lean` from the
stopped-word law, plug-in bias, Hoeffding, geometric state/time budgets and the
BOS ordinary-time bridge.
-/

namespace ReverseHierarchicalEntropy

open Papers.arxiv_2406_06312

noncomputable section

def gridDenominator (base : Nat) (layer : Nat) : Nat :=
  base * 2 ^ (layer / 16)

def layerAcceptedCount (base layer : Nat) : Nat :=
  4 * gridDenominator base layer

def layerTrialCount (base confidence layer : Nat) : Nat :=
  2 * gridDenominator base layer ^ 2 * (confidence + layer + 3)

def layerRegisterBound (base confidence layer : Nat) : Nat :=
  (layer + 1) * layerTrialCount base confidence layer + 1

def outputGridBound (n base : Nat) : Nat :=
  hierarchyHeight n * base + 1

theorem gridDenominator_pos {base : Nat} (hbase : 0 < base) (layer : Nat) :
    0 < gridDenominator base layer := by
  unfold gridDenominator
  positivity

theorem layerAcceptedCount_pos {base : Nat} (hbase : 0 < base) (layer : Nat) :
    0 < layerAcceptedCount base layer := by
  unfold layerAcceptedCount
  positivity

theorem layerTrialCount_pos {base : Nat} (hbase : 0 < base)
    (confidence layer : Nat) :
    0 < layerTrialCount base confidence layer := by
  unfold layerTrialCount
  positivity

theorem layerRegisterBound_pos (base confidence layer : Nat) :
    0 < layerRegisterBound base confidence layer := by
  unfold layerRegisterBound
  omega

theorem outputGridBound_pos (n base : Nat) : 0 < outputGridBound n base := by
  unfold outputGridBound
  omega

abbrev LayerPhase (n base : Nat) (layer : Fin (hierarchyHeight n)) :=
  Unit ⊕
    (Fin (layerParentCount n layer.val) ×
      AcceptedChildCount (layerAcceptedCount base layer.val))

abbrev ActiveHierarchyState (n base confidence : Nat) :=
  Sigma fun layer : Fin (hierarchyHeight n) =>
    Fin (layerTrialCount base confidence layer.val) ×
      Fin (layerRegisterBound base confidence layer.val) ×
        LayerPhase n base layer

abbrev ReverseHierarchyState (n base confidence : Nat) :=
  ActiveHierarchyState n base confidence ⊕ Fin (outputGridBound n base)

def hierarchySelectPhase {n base : Nat} {layer : Fin (hierarchyHeight n)} :
    LayerPhase n base layer :=
  Sum.inl ()

def hierarchyInitialState {n base confidence : Nat}
    (hn : 1 < n) (hbase : 0 < base) :
    ReverseHierarchyState n base confidence := by
  let layer : Fin (hierarchyHeight n) :=
    ⟨0, Nat.clog_pos (by decide : 1 < 2) hn⟩
  have htrials := layerTrialCount_pos hbase confidence layer.val
  have hregister := layerRegisterBound_pos base confidence layer.val
  exact Sum.inl ⟨layer,
    ⟨⟨0, htrials⟩, ⟨0, hregister⟩, hierarchySelectPhase⟩⟩

private def bitValue (bit : Bool) : Nat := if bit then 1 else 0

def finishHierarchyTrial {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val))
    (bit : Bool) : ReverseHierarchyState n base confidence := by
  let trials := layerTrialCount base confidence layer.val
  let denominator := gridDenominator base layer.val
  let registerValue := register.val + bitValue bit
  if htrial : trial.val + 1 < trials then
    haveI : NeZero trials := ⟨(layerTrialCount_pos hbase confidence layer.val).ne'⟩
    haveI : NeZero (layerRegisterBound base confidence layer.val) :=
      ⟨(layerRegisterBound_pos base confidence layer.val).ne'⟩
    exact Sum.inl ⟨layer,
      ⟨Fin.ofNat trials (trial.val + 1),
        Fin.ofNat (layerRegisterBound base confidence layer.val) registerValue,
        hierarchySelectPhase⟩⟩
  else
    let accumulatorIndex := denominator * registerValue / trials
    if hnext : layer.val + 1 < hierarchyHeight n then
      let nextLayer : Fin (hierarchyHeight n) := ⟨layer.val + 1, hnext⟩
      let nextTrials := layerTrialCount base confidence nextLayer.val
      let nextRegister := nextTrials * accumulatorIndex / denominator
      haveI : NeZero nextTrials :=
        ⟨(layerTrialCount_pos hbase confidence nextLayer.val).ne'⟩
      haveI : NeZero (layerRegisterBound base confidence nextLayer.val) :=
        ⟨(layerRegisterBound_pos base confidence nextLayer.val).ne'⟩
      exact Sum.inl ⟨nextLayer,
        ⟨Fin.ofNat nextTrials 0,
          Fin.ofNat (layerRegisterBound base confidence nextLayer.val) nextRegister,
          hierarchySelectPhase⟩⟩
    else
      haveI : NeZero (outputGridBound n base) :=
        ⟨(outputGridBound_pos n base).ne'⟩
      let outputIndex := base * accumulatorIndex / denominator
      exact Sum.inr (Fin.ofNat (outputGridBound n base) outputIndex)

/-- The shared register at a reachable layer boundary has the exact
`scaled accumulator + completed successes` representation. -/
def reverseHierarchyRegisterInvariant {n base confidence : Nat} :
    ReverseHierarchyState n base confidence → Prop
  | Sum.inr _ => True
  | Sum.inl ⟨layer, trial, register, _⟩ =>
      Scientific.Inference.ReverseHierarchyRegisterArithmetic.registerRepresents
        layer.val (layerTrialCount base confidence layer.val)
        trial.val register.val

theorem hierarchyInitialState_registerInvariant {n base confidence : Nat}
    (hn : 1 < n) (hbase : 0 < base) :
    reverseHierarchyRegisterInvariant (hierarchyInitialState hn hbase) := by
  simp [hierarchyInitialState, reverseHierarchyRegisterInvariant,
    Scientific.Inference.ReverseHierarchyRegisterArithmetic.initialRegisterRepresents]

/-- A completed terminal coin cannot wrap the concrete `Fin` register.  On
nonfinal trials the old layer representation is extended by the output bit;
on a layer boundary the exact denominator divisibility initializes the next
layer's register without truncation; at the final layer the output index fits
its allocated grid. -/
theorem finishHierarchyTrial_preserves_registerInvariant
    {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val))
    (bit : Bool)
    (hrep : Scientific.Inference.ReverseHierarchyRegisterArithmetic.registerRepresents
      layer.val (layerTrialCount base confidence layer.val) trial.val register.val) :
    reverseHierarchyRegisterInvariant
      (finishHierarchyTrial hbase layer trial register bit) := by
  let trials := layerTrialCount base confidence layer.val
  let denominator := gridDenominator base layer.val
  let registerValue := register.val + bitValue bit
  by_cases htrial : trial.val + 1 < trials
  · have hnoWrap :=
      Scientific.Inference.ReverseHierarchyRegisterArithmetic.registerAfterBit_lt_bound
        layer.val trials trial.val register.val bit trial.isLt hrep
    have hrep' :=
      Scientific.Inference.ReverseHierarchyRegisterArithmetic.registerRepresents_after_bit
        layer.val trials trial.val register.val bit hrep
    have hregisterValue : registerValue < layerRegisterBound base confidence layer.val := by
      simpa [registerValue, layerRegisterBound,
        Scientific.Inference.ReverseHierarchyRegisterArithmetic.layerRegisterBound] using hnoWrap
    have hregisterFin :
        (Fin.ofNat (layerRegisterBound base confidence layer.val) registerValue).val =
          registerValue := by
      simp [Fin.ofNat, Nat.mod_eq_of_lt hregisterValue]
    have htrialFin : (Fin.ofNat trials (trial.val + 1)).val = trial.val + 1 := by
      simp [Fin.ofNat, Nat.mod_eq_of_lt htrial]
    simp [finishHierarchyTrial, htrial, reverseHierarchyRegisterInvariant,
      trials, registerValue, hregisterFin, htrialFin, hrep']
  · have hacc :=
      Scientific.Inference.ReverseHierarchyRegisterArithmetic.finalAccumulatorIndex_le
        layer.val trials denominator trial.val register.val bit trial.isLt hrep
    by_cases hnext : layer.val + 1 < hierarchyHeight n
    · let nextLayer := layer.val + 1
      let nextTrials := layerTrialCount base confidence nextLayer
      let accumulatorIndex := denominator * registerValue / trials
      let nextRegister := nextTrials * accumulatorIndex / denominator
      have hnextBound :=
        Scientific.Inference.ReverseHierarchyRegisterArithmetic.scheduledNextLayerRegister_lt_bound
          base confidence layer.val accumulatorIndex hbase hacc
      have hnextRep :=
        Scientific.Inference.ReverseHierarchyRegisterArithmetic.scheduledNextLayerRegisterRepresents
          base confidence layer.val accumulatorIndex hbase hacc
      have hnextFin :
          (Fin.ofNat (layerRegisterBound base confidence nextLayer) nextRegister).val =
            nextRegister := by
        have hbound : nextRegister < layerRegisterBound base confidence nextLayer := by
          simpa [nextLayer, nextTrials, nextRegister, denominator,
            layerRegisterBound,
            Scientific.Inference.ReverseHierarchyRegisterArithmetic.layerRegisterBound] using
              hnextBound
        simp [Fin.ofNat, Nat.mod_eq_of_lt hbound]
      simp [finishHierarchyTrial, htrial, hnext, reverseHierarchyRegisterInvariant,
        nextLayer, nextTrials, accumulatorIndex, nextRegister, denominator,
        hnextFin, hnextRep]
    · have hfinal : layer.val + 1 = hierarchyHeight n := by omega
      have hout :=
        Scientific.Inference.ReverseHierarchyRegisterArithmetic.finalOutputIndex_lt_bound
          base layer.val trials denominator trial.val register.val bit trial.isLt hrep
      let accumulatorIndex := denominator * registerValue / trials
      let outputIndex := base * accumulatorIndex / denominator
      have houtBound : outputIndex < outputGridBound n base := by
        simpa [outputGridBound, outputIndex, accumulatorIndex, registerValue,
          denominator, hfinal] using hout
      have houtFin : (Fin.ofNat (outputGridBound n base) outputIndex).val =
          outputIndex := by
        simp [Fin.ofNat, Nat.mod_eq_of_lt houtBound]
      simp [finishHierarchyTrial, htrial, hnext, reverseHierarchyRegisterInvariant,
        accumulatorIndex, outputIndex, registerValue, denominator, hfinal, houtFin]

/-- Total map from the generic rectangular trial state to the concrete
hierarchy state.  The fallback branch is used only for invalid rectangular
counter combinations; the generic trial invariant below excludes it on every
path starting from `selectState`. -/
def hierarchyTrialEmbedding {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val)) :
    TrialState (Fin (layerParentCount n layer.val))
        (layerAcceptedCount base layer.val) → ReverseHierarchyState n base confidence
  | Sum.inl _ =>
      Sum.inl ⟨layer, ⟨trial, register, hierarchySelectPhase⟩⟩
  | Sum.inr (Sum.inl (parent, accepted, ones)) =>
      Sum.inl ⟨layer,
        ⟨trial, register,
          Sum.inr (parent, ⟨accepted, hierarchyTriangularOnes accepted ones⟩)⟩⟩
  | Sum.inr (Sum.inr bit) =>
      finishHierarchyTrial hbase layer trial register bit

@[simp] theorem hierarchyTrialEmbedding_done {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val))
    (output : Bool) :
    hierarchyTrialEmbedding hbase layer trial register (doneState output) =
      finishHierarchyTrial hbase layer trial register output := rfl

/-- The finite stopped-history simulation for the actual padded layer spec
maps through the concrete hierarchy embedding to the exact state returned by
`finishHierarchyTrial`.  This connects the deterministic history theorem to
the implementation's real layer/register update, not an abstract restart. -/
theorem hierarchyTrialEmbedding_selectedSegments_complete {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val))
    (output : Bool) (selected : Fin n)
    (segments : List (TrialSegment (Fin n)))
    (hlength : segments.length = layerAcceptedCount base layer.val)
    (hreject : ∀ segment ∈ segments, ∀ input ∈ segment.rejected,
      (paddedLayerTrialSpec layer.isLt
        (layerAcceptedCount_pos hbase layer.val)).accepts
          (hierarchyParent layer.isLt selected) input = false)
    (haccept : ∀ segment ∈ segments,
      (paddedLayerTrialSpec layer.isLt
        (layerAcceptedCount_pos hbase layer.val)).accepts
          (hierarchyParent layer.isLt selected) segment.accepted = true) :
    hierarchyTrialEmbedding hbase layer trial register
      (trialRunSelectedSegments
        (paddedLayerTrialSpec layer.isLt (layerAcceptedCount_pos hbase layer.val))
        (layerAcceptedCount_pos hbase layer.val) output selected segments) =
      finishHierarchyTrial hbase layer trial register output := by
  have hparent : (paddedLayerTrialSpec layer.isLt
      (layerAcceptedCount_pos hbase layer.val)).parentOf selected =
        some (hierarchyParent layer.isLt selected) := rfl
  rw [trialRunSelectedSegments_complete
    (paddedLayerTrialSpec layer.isLt (layerAcceptedCount_pos hbase layer.val))
    (layerAcceptedCount_pos hbase layer.val) output selected
    (hierarchyParent layer.isLt selected) hparent segments hlength hreject haccept]
  rfl

@[simp] theorem hierarchyTrialEmbedding_select {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val)) :
    hierarchyTrialEmbedding hbase layer trial register selectState =
      Sum.inl ⟨layer, ⟨trial, register, hierarchySelectPhase⟩⟩ := rfl

theorem hierarchyTrialEmbedding_collect {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val))
    (parent : Fin (layerParentCount n layer.val))
    (count : AcceptedChildCount (layerAcceptedCount base layer.val)) :
    hierarchyTrialEmbedding hbase layer trial register
      (collectState parent count.1 (hierarchyRectangularOnes count)) =
        Sum.inl ⟨layer,
          ⟨trial, register, Sum.inr (parent, count)⟩⟩ := by
  simp [hierarchyTrialEmbedding, hierarchyTriangularOnes_rectangular]

def reverseHierarchyTransition {n base confidence : Nat}
    (hbase : 0 < base) :
    ReverseHierarchyState n base confidence → Fin n →
      PMF (ReverseHierarchyState n base confidence)
  | Sum.inr output, _ => PMF.pure (Sum.inr output)
  | Sum.inl ⟨layer, trial, register, phase⟩, symbol =>
      let m := layerAcceptedCount base layer.val
      have hm : 0 < m := layerAcceptedCount_pos hbase layer.val
      let spec := paddedLayerTrialSpec layer.isLt hm
      let embedding := hierarchyTrialEmbedding hbase layer trial register
      match phase with
      | Sum.inl _ =>
          PMF.map embedding (pmfTrialTransition spec hm selectState symbol)
      | Sum.inr (parent, count) =>
          PMF.map embedding
            (pmfTrialTransition spec hm
              (collectState parent count.1 (hierarchyRectangularOnes count)) symbol)

theorem reverseHierarchyTransition_select_simulation {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val))
    (symbol : Fin n) :
    reverseHierarchyTransition hbase
        (Sum.inl ⟨layer, ⟨trial, register, hierarchySelectPhase⟩⟩) symbol =
      PMF.map (hierarchyTrialEmbedding hbase layer trial register)
        (pmfTrialTransition (paddedLayerTrialSpec layer.isLt
          (layerAcceptedCount_pos hbase layer.val))
          (layerAcceptedCount_pos hbase layer.val) selectState symbol) := rfl

theorem reverseHierarchyTransition_collect_simulation {n base confidence : Nat}
    (hbase : 0 < base)
    (layer : Fin (hierarchyHeight n))
    (trial : Fin (layerTrialCount base confidence layer.val))
    (register : Fin (layerRegisterBound base confidence layer.val))
    (parent : Fin (layerParentCount n layer.val))
    (count : AcceptedChildCount (layerAcceptedCount base layer.val))
    (symbol : Fin n) :
    reverseHierarchyTransition hbase
        (Sum.inl ⟨layer, ⟨trial, register, Sum.inr (parent, count)⟩⟩) symbol =
      PMF.map (hierarchyTrialEmbedding hbase layer trial register)
        (pmfTrialTransition (paddedLayerTrialSpec layer.isLt
          (layerAcceptedCount_pos hbase layer.val))
          (layerAcceptedCount_pos hbase layer.val)
          (collectState parent count.1 (hierarchyRectangularOnes count)) symbol) := rfl

def reverseHierarchyDecoder {n base confidence : Nat}
    (hn : 1 < n) (hbase : 0 < base) :
    ReverseHierarchyState n base confidence → Real
  | Sum.inl _ => 0
  | Sum.inr output =>
      min ((output.val : Real) / (base : Real)) (Real.logb 2 n)

theorem reverseHierarchyDecoder_mem {n base confidence : Nat}
    (hn : 1 < n) (hbase : 0 < base)
    (state : ReverseHierarchyState n base confidence) :
    reverseHierarchyDecoder hn hbase state ∈
      Set.Icc (0 : Real) (Real.logb 2 n) := by
  have hlog : 0 ≤ Real.logb 2 n :=
    Real.logb_nonneg (by exact_mod_cast (Nat.one_le_iff_ne_zero.mpr (by omega : n ≠ 0)))
  cases state with
  | inl active =>
      simp [reverseHierarchyDecoder]
      exact hlog
  | inr output =>
      constructor
      · exact le_min
          (div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))
          hlog
      · exact min_le_right _ _

def reverseHierarchyEntropyEstimator {n base confidence : Nat}
    (hn : 1 < n) (hbase : 0 < base) :
    EntropyEstimator (Fintype.card (ReverseHierarchyState n base confidence)) n :=
  compileEntropyEstimator (hierarchyInitialState hn hbase)
    (reverseHierarchyTransition hbase) (reverseHierarchyDecoder hn hbase)
    (reverseHierarchyDecoder_mem hn hbase)

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.reverseHierarchyEntropyEstimator
#print axioms ReverseHierarchicalEntropy.hierarchyInitialState_registerInvariant
#print axioms ReverseHierarchicalEntropy.finishHierarchyTrial_preserves_registerInvariant
namespace ReverseHierarchicalEntropy

/-- A Fintype-free injection of the concrete hierarchy state into an explicit
`Fin S` space.  `FiniteEnum` enumerates every state; duplicate enumeration
slots, if any, are permitted and simply become unreachable extra BOS states. -/
noncomputable def hierarchyStateEncode {n base confidence : Nat}
    (state : ReverseHierarchyState n base confidence) :
    Fin (Scientific.Inference.finiteEnumCard
      (ReverseHierarchyState n base confidence)) :=
  Scientific.Inference.finiteEnumEncode state

def hierarchyStateDecode {n base confidence : Nat}
    (fallback : ReverseHierarchyState n base confidence)
    (index : Fin (Scientific.Inference.finiteEnumCard
      (ReverseHierarchyState n base confidence))) :
    ReverseHierarchyState n base confidence :=
  Scientific.Inference.finiteEnumDecode fallback index

theorem hierarchyStateDecode_encode {n base confidence : Nat}
    (fallback state : ReverseHierarchyState n base confidence) :
    hierarchyStateDecode fallback (hierarchyStateEncode state) = state := by
  exact Scientific.Inference.finiteEnumDecode_encode fallback state

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.hierarchyStateDecode_encode
#print axioms ReverseHierarchicalEntropy.reverseHierarchyTransition_select_simulation
#print axioms ReverseHierarchicalEntropy.reverseHierarchyTransition_collect_simulation
#print axioms ReverseHierarchicalEntropy.hierarchyTrialEmbedding_done
#print axioms ReverseHierarchicalEntropy.hierarchyTrialEmbedding_selectedSegments_complete

import ConcreteScheduleRisk

/-!
# Integrated Shannon bridge for CSP-0008

This Init-only module connects the finite trace kernel, the literal finite-state
code, and the concrete schedule to the actual padded Shannon tree.  It defines
the symbol-to-parent and symbol-to-child maps, a complete homogeneous semantic
machine on the exact allocated hierarchy state, and a minimal analytic
certificate whose fields are the classical real-probability lemmas proved in
the accompanying manuscript.

The module deliberately does not manufacture a replacement for the real
numbers, logarithm, probability measures, Hoeffding, or Markov inside `Init`.
Instead it makes every analytic input explicit and proves that these inputs
compose, without circularity, to the uniform deterministic-time BOS contract.
No field of the analytic certificate assumes that final contract.
-/

namespace ReverseHierarchicalEntropy.ShannonIntegratedBridge

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.ConcreteScheduleRisk

/-! ## Padded binary-tree geometry -/

def parentBlockSize (layer : Nat) : Nat := 2 ^ (layer + 1)

def childBlockSize (layer : Nat) : Nat := 2 ^ layer

theorem parentBlockSize_pos (layer : Nat) : 0 < parentBlockSize layer := by
  exact Nat.two_pow_pos _

theorem childBlockSize_pos (layer : Nat) : 0 < childBlockSize layer := by
  exact Nat.two_pow_pos _

theorem parentBlock_mul_parentCount
    (height layer : Nat) (hlayer : layer < height) :
    parentBlockSize layer * layerParentCount height layer = 2 ^ height := by
  have hexponent : layer + 1 + (height - layer - 1) = height := by omega
  simp [parentBlockSize, layerParentCount, hlayer, ← Nat.pow_add, hexponent]

def paddedParentIndexNat (layer : Nat) (symbol : Nat) : Nat :=
  symbol / parentBlockSize layer

theorem paddedParentIndexNat_lt
    {n height layer : Nat} (hn : n ≤ 2 ^ height) (hlayer : layer < height)
    (symbol : Fin n) :
    paddedParentIndexNat layer symbol.val < layerParentCount height layer := by
  have hsymbol : symbol.val < 2 ^ height :=
    Nat.lt_of_lt_of_le symbol.isLt hn
  have hproduct :
      symbol.val < parentBlockSize layer * layerParentCount height layer := by
    simpa [parentBlock_mul_parentCount height layer hlayer] using hsymbol
  exact Nat.div_lt_of_lt_mul hproduct

def paddedParentIndex
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height) (symbol : Fin n) :
    Fin (layerParentCount height layer) :=
  ⟨paddedParentIndexNat layer symbol.val,
    paddedParentIndexNat_lt hn hlayer symbol⟩

def paddedChildIndexNat (layer : Nat) (symbol : Nat) : Nat :=
  (symbol / childBlockSize layer) % 2

theorem paddedChildIndexNat_lt_two (layer symbol : Nat) :
    paddedChildIndexNat layer symbol < 2 := by
  exact Nat.mod_lt _ (by decide)

def paddedChildOne (layer : Nat) (symbol : Nat) : Bool :=
  decide (paddedChildIndexNat layer symbol = 1)

def paddedAccepts
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height)
    (parent : Fin (layerParentCount height layer)) (symbol : Fin n) : Bool :=
  decide (paddedParentIndex hn layer hlayer symbol = parent)

def paddedTrialSpec
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height) :
    TrialSpec (Fin n) (Fin (layerParentCount height layer)) where
  parentOf := fun symbol => some (paddedParentIndex hn layer hlayer symbol)
  accepts := paddedAccepts hn layer hlayer
  childOne := fun _ symbol => paddedChildOne layer symbol.val

@[simp] theorem paddedTrialSpec_parentOf
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height) (symbol : Fin n) :
    (paddedTrialSpec hn layer hlayer).parentOf symbol =
      some (paddedParentIndex hn layer hlayer symbol) := rfl

@[simp] theorem paddedAccepts_selected
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height) (symbol : Fin n) :
    paddedAccepts hn layer hlayer
      (paddedParentIndex hn layer hlayer symbol) symbol = true := by
  simp [paddedAccepts]

theorem paddedParent_unique
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height)
    (parent : Fin (layerParentCount height layer)) (symbol : Fin n)
    (haccept : paddedAccepts hn layer hlayer parent symbol = true) :
    parent = paddedParentIndex hn layer hlayer symbol := by
  simp [paddedAccepts] at haccept
  exact haccept.symm

theorem paddedSelectedSegments_complete
    {n height sampleCount : Nat}
    (hn : n ≤ 2 ^ height) (layer : Nat) (hlayer : layer < height)
    (hpositive : 0 < sampleCount) (output : Bool)
    (selected : Fin n)
    (segments : List (TrialSegment (Fin n)))
    (hlength : segments.length = sampleCount)
    (hreject : ∀ segment ∈ segments, ∀ input ∈ segment.rejected,
      paddedAccepts hn layer hlayer
        (paddedParentIndex hn layer hlayer selected) input = false)
    (haccept : ∀ segment ∈ segments,
      paddedAccepts hn layer hlayer
        (paddedParentIndex hn layer hlayer selected) segment.accepted = true) :
    trialRunSelectedSegments (paddedTrialSpec hn layer hlayer)
        hpositive output selected segments = doneState output := by
  exact trialRunSelectedSegments_complete
    (paddedTrialSpec hn layer hlayer) hpositive output selected
    (paddedParentIndex hn layer hlayer selected)
    (paddedTrialSpec_parentOf hn layer hlayer selected)
    segments hlength hreject haccept

/-! ## Actual parent pushforward and complete finite trial law -/

def paddedParentLaw {W : Type} {A : WeightAlgebra W}
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height)
    (inputLaw : FiniteLaw A (Fin n)) :
    FiniteLaw A (Fin (layerParentCount height layer)) :=
  lawMap (paddedParentIndex hn layer hlayer) inputLaw

def paddedCompleteTrialLaw {W : Type} {A : WeightAlgebra W}
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height)
    (sampleCount : Nat)
    (inputLaw : FiniteLaw A (Fin n))
    (childLaw : Fin (layerParentCount height layer) → FiniteLaw A Bool)
    (terminalLaw : Nat → FiniteLaw A Bool) :
    FiniteLaw A
      (Fin (layerParentCount height layer) × List Bool × Bool) :=
  completeTrialLaw sampleCount
    (paddedParentLaw hn layer hlayer inputLaw)
    childLaw (fun _ ones => terminalLaw ones)

theorem paddedCompleteTrialLaw_normalized {W : Type} {A : WeightAlgebra W}
    {n height : Nat} (hn : n ≤ 2 ^ height)
    (layer : Nat) (hlayer : layer < height)
    (sampleCount : Nat)
    (inputLaw : FiniteLaw A (Fin n))
    (childLaw : Fin (layerParentCount height layer) → FiniteLaw A Bool)
    (terminalLaw : Nat → FiniteLaw A Bool) :
    wsum A
        ((paddedCompleteTrialLaw hn layer hlayer sampleCount inputLaw
          childLaw terminalLaw).atoms.map Prod.snd) = A.one :=
  (paddedCompleteTrialLaw hn layer hlayer sampleCount inputLaw
    childLaw terminalLaw).normalized

/-! ## A direct triangular counter used by the concrete machine -/

abbrev DirectTriCounter (m : Nat) :=
  Sigma fun accepted : Fin m => Fin (accepted.val + 1)

def directTriCode (m : Nat) : FinCode (DirectTriCounter m) :=
  { elements := (finElements m).flatMap fun accepted =>
      (finElements (accepted.val + 1)).map fun ones => ⟨accepted, ones⟩
    complete := by
      intro counter
      rcases counter with ⟨accepted, ones⟩
      apply List.mem_flatMap.mpr
      refine ⟨accepted, finElements_complete m accepted, ?_⟩
      exact List.mem_map.mpr
        ⟨ones, finElements_complete (accepted.val + 1) ones, rfl⟩ }

theorem length_flatMap_eq_sum {α β : Type} (xs : List α)
    (f : α → List β) :
    (xs.flatMap f).length = (xs.map fun x => (f x).length).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem finElements_value_sum (m : Nat) :
    ((finElements m).map fun accepted => accepted.val + 1).sum =
      triangularSize m := by
  induction m with
  | zero => rfl
  | succ m ih =>
      have hcast :
          ((finElements m).map Fin.castSucc).map
              (fun accepted => accepted.val + 1) =
            (finElements m).map (fun accepted => accepted.val + 1) := by
        induction finElements m with
        | nil => rfl
        | cons accepted rest ihrest => simp [ihrest]
      simp only [finElements, List.map_append, List.sum_append,
        List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      rw [hcast, ih]
      rfl

theorem codeCard_directTriCode (m : Nat) :
    codeCard (directTriCode m) = triangularSize m := by
  unfold codeCard directTriCode
  rw [length_flatMap_eq_sum]
  simpa [finElements_length] using finElements_value_sum m

def directTriZero {m : Nat} (hm : 0 < m) : DirectTriCounter m :=
  ⟨⟨0, hm⟩, ⟨0, by omega⟩⟩

def directTriAdvance {m : Nat} (counter : DirectTriCounter m) (bit : Bool)
    (hnext : counter.1.val + 1 < m) : DirectTriCounter m := by
  let nextAccepted : Fin m := ⟨counter.1.val + 1, hnext⟩
  have hones : counter.2.val + bitValue bit < nextAccepted.val + 1 := by
    have hold := counter.2.isLt
    have hbit := bitValue_le_one bit
    dsimp [nextAccepted]
    omega
  exact ⟨nextAccepted, ⟨counter.2.val + bitValue bit, hones⟩⟩

@[simp] theorem directTriAdvance_accepted {m : Nat}
    (counter : DirectTriCounter m) (bit : Bool)
    (hnext : counter.1.val + 1 < m) :
    (directTriAdvance counter bit hnext).1.val = counter.1.val + 1 := rfl

@[simp] theorem directTriAdvance_ones {m : Nat}
    (counter : DirectTriCounter m) (bit : Bool)
    (hnext : counter.1.val + 1 < m) :
    (directTriAdvance counter bit hnext).2.val =
      counter.2.val + bitValue bit := rfl

/-! ## Exact finite code for the direct semantic hierarchy -/

abbrev DirectLayerPhase (spec : LayerSpec) :=
  Unit ⊕ (Fin spec.parents × DirectTriCounter spec.accepted)

abbrev DirectLayerState (spec : LayerSpec) :=
  Fin spec.trials × (Fin spec.registers × DirectLayerPhase spec)

def directPhaseCode (spec : LayerSpec) : FinCode (DirectLayerPhase spec) :=
  sumCode unitCode
    (prodCode (finCode spec.parents) (directTriCode spec.accepted))

def directLayerCode (spec : LayerSpec) : FinCode (DirectLayerState spec) :=
  prodCode (finCode spec.trials)
    (prodCode (finCode spec.registers) (directPhaseCode spec))

theorem codeCard_directPhaseCode (spec : LayerSpec) :
    codeCard (directPhaseCode spec) =
      1 + spec.parents * triangularSize spec.accepted := by
  simp [directPhaseCode, codeCard_sum, codeCard_prod, codeCard_unit,
    codeCard_fin, codeCard_directTriCode]

theorem codeCard_directLayerCode (spec : LayerSpec) :
    codeCard (directLayerCode spec) = layerSlotCount spec := by
  simp [directLayerCode, layerSlotCount, codeCard_prod, codeCard_fin,
    codeCard_directPhaseCode]

def DirectActiveState : List LayerSpec → Type
  | [] => Fin 0
  | spec :: rest => DirectLayerState spec ⊕ DirectActiveState rest

def directActiveCode : (specs : List LayerSpec) → FinCode (DirectActiveState specs)
  | [] => finCode 0
  | spec :: rest => sumCode (directLayerCode spec) (directActiveCode rest)

theorem codeCard_directActiveCode (specs : List LayerSpec) :
    codeCard (directActiveCode specs) = activeSlotCount specs := by
  induction specs with
  | nil => rfl
  | cons spec rest ih =>
      change codeCard (sumCode (directLayerCode spec) (directActiveCode rest)) =
        layerSlotCount spec + activeSlotCount rest
      rw [codeCard_sum, codeCard_directLayerCode, ih]

abbrev DirectHierarchyState (specs : List LayerSpec) (outputSlots : Nat) :=
  DirectActiveState specs ⊕ Fin outputSlots

def directHierarchyCode (specs : List LayerSpec) (outputSlots : Nat) :
    FinCode (DirectHierarchyState specs outputSlots) :=
  sumCode (directActiveCode specs) (finCode outputSlots)

theorem codeCard_directHierarchyCode (specs : List LayerSpec)
    (outputSlots : Nat) :
    codeCard (directHierarchyCode specs outputSlots) =
      hierarchySlotCount specs outputSlots := by
  simp [directHierarchyCode, hierarchySlotCount, codeCard_sum,
    codeCard_directActiveCode, codeCard_fin]

/-! ## Concrete machine parameters and analytic program tables -/

structure ShannonParams where
  alphabetSize : Nat
  height : Nat
  base : Nat
  confidence : Nat
  alphabet_nontrivial : 1 < alphabetSize
  height_positive : 0 < height
  base_positive : 0 < base
  alphabet_fits : alphabetSize ≤ 2 ^ height

abbrev ShannonSemanticState (params : ShannonParams) :=
  DirectHierarchyState
    (concreteSchedule params.height params.base params.confidence)
    (outputGridBound params.height params.base)

structure ShannonProgram (params : ShannonParams) (Value : Type) where
  zero : Value
  entropyCoinOne : (layer : Nat) → Nat → Value
  outputValue : Fin (outputGridBound params.height params.base) → Value

/-! ## Initial states and total transition helpers -/

def directInitialLayerState (spec : LayerSpec)
    (htrials : 0 < spec.trials) (hregisters : 0 < spec.registers) :
    DirectLayerState spec :=
  (⟨0, htrials⟩, (⟨0, hregisters⟩, Sum.inl ()))

def directInitialActive (params : ShannonParams) :
    DirectActiveState
      (concreteSchedule params.height params.base params.confidence) := by
  cases hheight : params.height with
  | zero =>
      have himpossible : False := by
        have hpositive := params.height_positive
        omega
      exact False.elim himpossible
  | succ height =>
      change DirectActiveState
        (concreteLayerSpec (height + 1) params.base params.confidence 0 ::
          scheduleFrom (height + 1) params.base params.confidence 1 height)
      exact Sum.inl (directInitialLayerState
        (concreteLayerSpec (height + 1) params.base params.confidence 0)
        (layerTrialCount_pos params.base_positive params.confidence 0)
        (layerRegisterBound_pos params.base params.confidence 0))

def directInitialState (params : ShannonParams) : ShannonSemanticState params :=
  Sum.inl (directInitialActive params)

def mapTailResult {spec : LayerSpec} {rest : List LayerSpec} {outputSlots : Nat} :
    (DirectActiveState rest ⊕ Fin outputSlots) →
      (DirectActiveState (spec :: rest) ⊕ Fin outputSlots)
  | Sum.inl active => Sum.inl (Sum.inr active)
  | Sum.inr output => Sum.inr output

def directSelectionResult (params : ShannonParams)
    (layer remaining : Nat)
    (hcover : layer + (remaining + 1) = params.height)
    (trial : Fin (layerTrialCount params.base params.confidence layer))
    (register : Fin (layerRegisterBound params.base params.confidence layer))
    (input : Fin params.alphabetSize) :
    DirectActiveState
        (scheduleFrom params.height params.base params.confidence layer
          (remaining + 1)) ⊕
      Fin (outputGridBound params.height params.base) := by
  have hlayer : layer < params.height := by omega
  have haccepted : 0 < layerAcceptedCount params.base layer := by
    unfold layerAcceptedCount
    exact Nat.mul_pos (by decide) (gridDenominator_pos params.base_positive layer)
  exact Sum.inl (Sum.inl
    (trial, (register, Sum.inr
      (paddedParentIndex params.alphabet_fits layer hlayer input,
        directTriZero haccepted))))

def directCollectResult (params : ShannonParams)
    (layer remaining : Nat)
    (trial : Fin (layerTrialCount params.base params.confidence layer))
    (register : Fin (layerRegisterBound params.base params.confidence layer))
    (parent : Fin (layerParentCount params.height layer))
    (counter : DirectTriCounter (layerAcceptedCount params.base layer)) :
    DirectActiveState
        (scheduleFrom params.height params.base params.confidence layer
          (remaining + 1)) ⊕
      Fin (outputGridBound params.height params.base) :=
  Sum.inl (Sum.inl (trial, (register, Sum.inr (parent, counter))))

def directAdvanceResult (params : ShannonParams)
    (layer remaining : Nat)
    (trial : Fin (layerTrialCount params.base params.confidence layer))
    (register : Fin (layerRegisterBound params.base params.confidence layer))
    (parent : Fin (layerParentCount params.height layer))
    (counter : DirectTriCounter (layerAcceptedCount params.base layer))
    (child : Bool)
    (hnext : counter.1.val + 1 < layerAcceptedCount params.base layer) :
    DirectActiveState
        (scheduleFrom params.height params.base params.confidence layer
          (remaining + 1)) ⊕
      Fin (outputGridBound params.height params.base) :=
  directCollectResult params layer remaining trial register parent
    (directTriAdvance counter child hnext)

def directActiveStep (params : ShannonParams) :
    (layer remaining : Nat) →
      layer + remaining = params.height →
      DirectActiveState
        (scheduleFrom params.height params.base params.confidence layer remaining) →
      Fin params.alphabetSize → Bool →
      DirectActiveState
          (scheduleFrom params.height params.base params.confidence layer remaining) ⊕
        Fin (outputGridBound params.height params.base)
  | _, 0, _, state, _, _ => Fin.elim0 state
  | layer, remaining + 1, hcover, state, input, coin => by
      have hlayer : layer < params.height := by omega
      have haccepted : 0 < layerAcceptedCount params.base layer := by
        unfold layerAcceptedCount
        exact Nat.mul_pos (by decide) (gridDenominator_pos params.base_positive layer)
      cases state with
      | inr tail =>
          have htail : layer + 1 + remaining = params.height := by omega
          exact mapTailResult
            (directActiveStep params (layer + 1) remaining htail tail input coin)
      | inl current =>
          rcases current with ⟨trial, register, phase⟩
          cases phase with
          | inl _ =>
              exact directSelectionResult params layer remaining hcover
                trial register input
          | inr collecting =>
              rcases collecting with ⟨parent, counter⟩
              by_cases haccepts :
                  paddedAccepts params.alphabet_fits layer hlayer parent input = true
              · let child := paddedChildOne layer input.val
                by_cases hnext :
                    counter.1.val + 1 < layerAcceptedCount params.base layer
                · exact directAdvanceResult params layer remaining trial register
                    parent counter child hnext
                · let registerValue := register.val + bitValue coin
                  by_cases hsame :
                      trial.val + 1 < layerTrialCount params.base params.confidence layer
                  · let nextTrial :
                        Fin (layerTrialCount params.base params.confidence layer) :=
                      ⟨trial.val + 1, hsame⟩
                    haveI :
                        NeZero (layerRegisterBound params.base params.confidence layer) :=
                      ⟨by
                        have hpositive :=
                          layerRegisterBound_pos params.base params.confidence layer
                        omega⟩
                    let nextRegister :
                        Fin (layerRegisterBound params.base params.confidence layer) :=
                      Fin.ofNat
                        (layerRegisterBound params.base params.confidence layer)
                        registerValue
                    exact Sum.inl (Sum.inl
                      (nextTrial, (nextRegister, Sum.inl ())))
                  · let denominator := gridDenominator params.base layer
                    let trials := layerTrialCount params.base params.confidence layer
                    let accumulatorIndex := denominator * registerValue / trials
                    cases remaining with
                    | zero =>
                        let outputIndex :=
                          params.base * accumulatorIndex / denominator
                        haveI :
                            NeZero (outputGridBound params.height params.base) :=
                          ⟨by
                            have hpositive :=
                              outputGridBound_pos params.height params.base
                            omega⟩
                        exact Sum.inr
                          (Fin.ofNat (outputGridBound params.height params.base)
                            outputIndex)
                    | succ tailRemaining =>
                        let nextLayer := layer + 1
                        let nextTrials :=
                          layerTrialCount params.base params.confidence nextLayer
                        let nextRegisterValue :=
                          nextTrials * accumulatorIndex / denominator
                        have hnextTrials : 0 < nextTrials := by
                          exact layerTrialCount_pos params.base_positive
                            params.confidence nextLayer
                        have hnextRegisters :
                            0 < layerRegisterBound params.base params.confidence nextLayer :=
                          layerRegisterBound_pos params.base params.confidence nextLayer
                        haveI :
                            NeZero
                              (layerRegisterBound params.base params.confidence nextLayer) :=
                          ⟨by omega⟩
                        let nextState : DirectLayerState
                            (concreteLayerSpec params.height params.base
                              params.confidence nextLayer) :=
                          (⟨0, hnextTrials⟩,
                            (Fin.ofNat
                                (layerRegisterBound params.base params.confidence nextLayer)
                                nextRegisterValue,
                              Sum.inl ()))
                        exact Sum.inl (Sum.inr (Sum.inl nextState))
              · exact directCollectResult params layer remaining trial register
                  parent counter

def directHierarchyStep (params : ShannonParams) :
    ShannonSemanticState params → Fin params.alphabetSize → Bool →
      ShannonSemanticState params
  | Sum.inr output, _, _ => Sum.inr output
  | Sum.inl active, input, coin =>
      directActiveStep params 0 params.height (by omega) active input coin

/-! ## Local simulation of the actual transition branches -/

theorem shannonLayerAcceptedCount_pos (params : ShannonParams) (layer : Nat) :
    0 < layerAcceptedCount params.base layer := by
  unfold layerAcceptedCount
  exact Nat.mul_pos (by decide) (gridDenominator_pos params.base_positive layer)

theorem finOfNat_val_of_lt (n value : Nat) [NeZero n] (hvalue : value < n) :
    (Fin.ofNat n value).val = value := by
  simp [Fin.ofNat, Nat.mod_eq_of_lt hvalue]

theorem directActiveStep_select
    (params : ShannonParams) (layer remaining : Nat)
    (hcover : layer + (remaining + 1) = params.height)
    (trial : Fin (layerTrialCount params.base params.confidence layer))
    (register : Fin (layerRegisterBound params.base params.confidence layer))
    (input : Fin params.alphabetSize) (coin : Bool) :
    directActiveStep params layer (remaining + 1) hcover
        (Sum.inl (trial, (register, Sum.inl ()))) input coin =
      directSelectionResult params layer remaining hcover trial register input := by
  rfl

theorem directActiveStep_reject
    (params : ShannonParams) (layer remaining : Nat)
    (hcover : layer + (remaining + 1) = params.height)
    (trial : Fin (layerTrialCount params.base params.confidence layer))
    (register : Fin (layerRegisterBound params.base params.confidence layer))
    (parent : Fin (layerParentCount params.height layer))
    (counter : DirectTriCounter (layerAcceptedCount params.base layer))
    (input : Fin params.alphabetSize) (coin : Bool)
    (hreject : paddedAccepts params.alphabet_fits layer (by omega) parent input = false) :
    directActiveStep params layer (remaining + 1) hcover
        (Sum.inl (trial, (register, Sum.inr (parent, counter)))) input coin =
      directCollectResult params layer remaining trial register parent counter := by
  simp [directActiveStep, hreject, directCollectResult]

theorem directActiveStep_accept_before_last
    (params : ShannonParams) (layer remaining : Nat)
    (hcover : layer + (remaining + 1) = params.height)
    (trial : Fin (layerTrialCount params.base params.confidence layer))
    (register : Fin (layerRegisterBound params.base params.confidence layer))
    (parent : Fin (layerParentCount params.height layer))
    (counter : DirectTriCounter (layerAcceptedCount params.base layer))
    (input : Fin params.alphabetSize) (coin : Bool)
    (haccept : paddedAccepts params.alphabet_fits layer (by omega) parent input = true)
    (hnext : counter.1.val + 1 < layerAcceptedCount params.base layer) :
    directActiveStep params layer (remaining + 1) hcover
        (Sum.inl (trial, (register, Sum.inr (parent, counter)))) input coin =
      directAdvanceResult params layer remaining trial register parent counter
        (paddedChildOne layer input.val) hnext := by
  simp [directActiveStep, haccept, hnext, directAdvanceResult]

def directActiveCoinOne {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value) :
    (layer remaining : Nat) →
      layer + remaining = params.height →
      DirectActiveState
        (scheduleFrom params.height params.base params.confidence layer remaining) →
      Fin params.alphabetSize → Value
  | _, 0, _, state, _ => Fin.elim0 state
  | layer, remaining + 1, hcover, state, input => by
      have hlayer : layer < params.height := by omega
      cases state with
      | inr tail =>
          have htail : layer + 1 + remaining = params.height := by omega
          exact directActiveCoinOne params program (layer + 1) remaining htail tail input
      | inl current =>
          rcases current with ⟨_, _, phase⟩
          cases phase with
          | inl _ => exact program.zero
          | inr collecting =>
              rcases collecting with ⟨parent, counter⟩
              by_cases haccepts :
                  paddedAccepts params.alphabet_fits layer hlayer parent input = true
              · let child := paddedChildOne layer input.val
                by_cases hnext :
                    counter.1.val + 1 < layerAcceptedCount params.base layer
                · exact program.zero
                · exact program.entropyCoinOne layer
                    (counter.2.val + bitValue child)
              · exact program.zero

def directHierarchyCoinOne {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value) :
    ShannonSemanticState params → Fin params.alphabetSize → Value
  | Sum.inr _, _ => program.zero
  | Sum.inl active, input =>
      directActiveCoinOne params program 0 params.height (by omega) active input

def directHierarchyDecoder {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value) :
    ShannonSemanticState params → Value
  | Sum.inl _ => program.zero
  | Sum.inr output => program.outputValue output

noncomputable def directShannonBOS {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value) :
    BinaryBOSMachine (Fin params.alphabetSize) Value :=
  let code := directHierarchyCode
    (concreteSchedule params.height params.base params.confidence)
    (outputGridBound params.height params.base)
  let initial := directInitialState params
  compileBinaryBOS code initial initial
    (directHierarchyStep params)
    (directHierarchyCoinOne params program)
    (directHierarchyDecoder params program)

theorem directShannonBOS_stateCount {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value) :
    (directShannonBOS params program).stateCount =
      scheduledSlotCount params.height params.base params.confidence 0 params.height +
        outputGridBound params.height params.base := by
  unfold directShannonBOS
  change codeCard
      (directHierarchyCode
        (concreteSchedule params.height params.base params.confidence)
        (outputGridBound params.height params.base)) = _
  rw [codeCard_directHierarchyCode]
  unfold hierarchySlotCount concreteSchedule
  rw [activeSlotCount_scheduleFrom]

theorem directShannonBOS_initial {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value) :
    codeDecode
        (directHierarchyCode
          (concreteSchedule params.height params.base params.confidence)
          (outputGridBound params.height params.base))
        (directInitialState params)
        (directShannonBOS params program).initial =
      directInitialState params := by
  unfold directShannonBOS
  exact compileBinaryBOS_initial _ _ _ _ _ _

theorem directShannonBOS_next {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value)
    (state : ShannonSemanticState params)
    (input : Fin params.alphabetSize) (coin : Bool) :
    (directShannonBOS params program).next
        (codeEncode
          (directHierarchyCode
            (concreteSchedule params.height params.base params.confidence)
            (outputGridBound params.height params.base)) state)
        input coin =
      codeEncode
        (directHierarchyCode
          (concreteSchedule params.height params.base params.confidence)
          (outputGridBound params.height params.base))
        (directHierarchyStep params state input coin) := by
  unfold directShannonBOS
  exact compileBinaryBOS_next _ _ _ _ _ _ _ _ _

theorem directShannonBOS_decoder {Value : Type}
    (params : ShannonParams) (program : ShannonProgram params Value)
    (state : ShannonSemanticState params) :
    (directShannonBOS params program).decoder
        (codeEncode
          (directHierarchyCode
            (concreteSchedule params.height params.base params.confidence)
            (outputGridBound params.height params.base)) state) =
      directHierarchyDecoder params program state := by
  unfold directShannonBOS
  exact compileBinaryBOS_decoder _ _ _ _ _ _ _

/-! ## Minimal analytic certificate and end-to-end logical composition -/

structure ShannonAnalyticCertificate (Law : Type) where
  risk : Law → Nat → Nat
  unfinished : Law → Nat → Nat
  terminalBad : Law → Nat
  terminalBudget : Nat
  timeBudget : Nat
  threshold : Nat
  target : Nat
  terminal_plus_tail : ∀ law time,
    risk law time ≤ terminalBad law + unfinished law time
  terminal_bound : ∀ law, terminalBad law ≤ terminalBudget
  threshold_positive : 0 < threshold
  markov_scaled : ∀ law time, time * unfinished law time ≤ timeBudget
  time_threshold : timeBudget ≤ threshold * (target - terminalBudget)
  budget_fits : terminalBudget ≤ target

def UniformOrdinaryTimeContract {Law : Type}
    (risk : Law → Nat → Nat) (target : Nat) : Prop :=
  UniformEventuallyAtMost risk target

theorem analyticCertificate_implies_uniform_ordinary_time {Law : Type}
    (certificate : ShannonAnalyticCertificate Law) :
    UniformOrdinaryTimeContract certificate.risk certificate.target := by
  have htailTarget :
      certificate.terminalBudget +
          (certificate.target - certificate.terminalBudget) =
        certificate.target := by
    exact Nat.add_sub_of_le certificate.budget_fits
  have huniform := uniformEventuallyAtMost_of_terminal_and_tail
    certificate.risk certificate.unfinished certificate.terminalBad
    certificate.terminalBudget
    (certificate.target - certificate.terminalBudget)
    certificate.timeBudget certificate.threshold
    certificate.terminal_plus_tail certificate.terminal_bound
    certificate.threshold_positive certificate.markov_scaled
    certificate.time_threshold
  simpa [UniformOrdinaryTimeContract, htailTarget] using huniform

theorem analyticCertificate_quantifier_order {Law : Type}
    (certificate : ShannonAnalyticCertificate Law) :
    ∃ threshold, ∀ law time, threshold ≤ time →
      certificate.risk law time ≤ certificate.target :=
  analyticCertificate_implies_uniform_ordinary_time certificate

/-! ## The analytic interface attached to the actual compiled machine -/

/--
`DirectShannonAnalyticAdapter` ties every analytic quantity to the exact
compiled machine `directShannonBOS params program`.  Its fields are deliberately
the local probability estimates used by the written proof: terminal-event
inclusion, a law-uniform terminal budget, and a scaled unfinished-mass bound.
The final ordinary-time contract is not a field.
-/
structure DirectShannonAnalyticAdapter
    (params : ShannonParams) (Law Value : Type) where
  program : ShannonProgram params Value
  riskOf :
    BinaryBOSMachine (Fin params.alphabetSize) Value → Law → Nat → Nat
  unfinishedOf :
    BinaryBOSMachine (Fin params.alphabetSize) Value → Law → Nat → Nat
  terminalBadOf :
    BinaryBOSMachine (Fin params.alphabetSize) Value → Law → Nat
  terminalBudget : Nat
  timeBudget : Nat
  threshold : Nat
  target : Nat
  terminal_plus_tail : ∀ law time,
    riskOf (directShannonBOS params program) law time ≤
      terminalBadOf (directShannonBOS params program) law +
        unfinishedOf (directShannonBOS params program) law time
  terminal_bound : ∀ law,
    terminalBadOf (directShannonBOS params program) law ≤ terminalBudget
  threshold_positive : 0 < threshold
  markov_scaled : ∀ law time,
    time * unfinishedOf (directShannonBOS params program) law time ≤ timeBudget
  time_threshold : timeBudget ≤ threshold * (target - terminalBudget)
  budget_fits : terminalBudget ≤ target

noncomputable def DirectShannonAnalyticAdapter.machine
    {params : ShannonParams} {Law Value : Type}
    (adapter : DirectShannonAnalyticAdapter params Law Value) :
    BinaryBOSMachine (Fin params.alphabetSize) Value :=
  directShannonBOS params adapter.program

noncomputable def DirectShannonAnalyticAdapter.toCertificate
    {params : ShannonParams} {Law Value : Type}
    (adapter : DirectShannonAnalyticAdapter params Law Value) :
    ShannonAnalyticCertificate Law where
  risk := adapter.riskOf adapter.machine
  unfinished := adapter.unfinishedOf adapter.machine
  terminalBad := adapter.terminalBadOf adapter.machine
  terminalBudget := adapter.terminalBudget
  timeBudget := adapter.timeBudget
  threshold := adapter.threshold
  target := adapter.target
  terminal_plus_tail := by
    intro law time
    simpa [DirectShannonAnalyticAdapter.machine] using
      adapter.terminal_plus_tail law time
  terminal_bound := by
    intro law
    simpa [DirectShannonAnalyticAdapter.machine] using
      adapter.terminal_bound law
  threshold_positive := adapter.threshold_positive
  markov_scaled := by
    intro law time
    simpa [DirectShannonAnalyticAdapter.machine] using
      adapter.markov_scaled law time
  time_threshold := adapter.time_threshold
  budget_fits := adapter.budget_fits

theorem directAdapter_machine_stateCount
    {params : ShannonParams} {Law Value : Type}
    (adapter : DirectShannonAnalyticAdapter params Law Value) :
    adapter.machine.stateCount =
      scheduledSlotCount params.height params.base params.confidence 0 params.height +
        outputGridBound params.height params.base := by
  simpa [DirectShannonAnalyticAdapter.machine] using
    directShannonBOS_stateCount params adapter.program

theorem directAdapter_implies_uniform_actual_machine
    {params : ShannonParams} {Law Value : Type}
    (adapter : DirectShannonAnalyticAdapter params Law Value) :
    UniformOrdinaryTimeContract
      (adapter.riskOf adapter.machine) adapter.target := by
  exact analyticCertificate_implies_uniform_ordinary_time adapter.toCertificate

theorem directAdapter_quantifier_order
    {params : ShannonParams} {Law Value : Type}
    (adapter : DirectShannonAnalyticAdapter params Law Value) :
    ∃ threshold, ∀ law time, threshold ≤ time →
      adapter.riskOf adapter.machine law time ≤ adapter.target :=
  directAdapter_implies_uniform_actual_machine adapter

end ReverseHierarchicalEntropy.ShannonIntegratedBridge

#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.paddedParentIndexNat_lt
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.paddedAccepts_selected
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.paddedSelectedSegments_complete
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.paddedCompleteTrialLaw_normalized
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.codeCard_directHierarchyCode
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.directActiveStep_select
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.directActiveStep_reject
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.directActiveStep_accept_before_last
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.directShannonBOS_stateCount
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.directShannonBOS_next
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.analyticCertificate_implies_uniform_ordinary_time
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.directAdapter_machine_stateCount
#print axioms ReverseHierarchicalEntropy.ShannonIntegratedBridge.directAdapter_implies_uniform_actual_machine

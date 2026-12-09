import EntropyTrialPMF
import EntropyTrialCardinality
import Mathlib.Data.Fintype.EquivFin
import Papers.arxiv_2406_06312.Defs

/-!
# Compiler into the Berg--Ordentlich--Shayevitz machine interface

This file targets Google DeepMind Formal Papers tag `v4.36.0`, paper directory
`arxiv/2406.06312`.  It connects an arbitrary finite C3 state type to the exact
upstream `FiniteStateMachine` and `EntropyEstimator` structures by the canonical
equivalence with `Fin (Fintype.card State)`.

The local pinned toolchain is Lean 4.33.1, so this versioned bridge is source
complete but requires replay in the upstream 4.36 environment or a compatible
port of the BOS package.
-/

namespace ReverseHierarchicalEntropy

open Papers.arxiv_2406_06312

noncomputable section

/-- Exact finite-index compilation.  No state is quotient-identified and no
transition mass is changed; only the finite state labels are renamed. -/
def compileFiniteStateMachine {State : Type} [Fintype State] {n : Nat}
    (initial : State) (step : State → Fin n → PMF State) :
    FiniteStateMachine (Fintype.card State) (Fin n) :=
  let e := Fintype.equivFin State
  { init := e initial
    transition := fun state input => (step (e.symm state) input).map e }

/-- Compile a fixed decoder together with its exact BOS range proof. -/
def compileEntropyEstimator {State : Type} [Fintype State] {n : Nat}
    (initial : State) (step : State → Fin n → PMF State)
    (decode : State → Real)
    (hdecode : ∀ state, decode state ∈ Set.Icc 0 (Real.logb 2 n)) :
    EntropyEstimator (Fintype.card State) n :=
  let e := Fintype.equivFin State
  { machine := compileFiniteStateMachine initial step
    estimate := fun state => decode (e.symm state)
    estimate_mem := fun state => hdecode (e.symm state) }

/-- The checked one-trial transducer inhabits the exact BOS machine interface. -/
def compileTrialMachine {Parent : Type} [Fintype Parent] {n sampleCount : Nat}
    (spec : PMFTrialSpec (Fin n) Parent sampleCount)
    (hpositive : 0 < sampleCount) :
    FiniteStateMachine (Fintype.card (TrialState Parent sampleCount)) (Fin n) :=
  compileFiniteStateMachine selectState (pmfTrialTransition spec hpositive)

theorem compileTrialMachine_state_count {Parent : Type} [Fintype Parent]
    {n sampleCount : Nat} (spec : PMFTrialSpec (Fin n) Parent sampleCount)
    (hpositive : 0 < sampleCount) :
    Fintype.card (TrialState Parent sampleCount) =
      allocatedStateCount (Fintype.card Parent) sampleCount :=
  card_trialState Parent sampleCount

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.compileTrialMachine_state_count

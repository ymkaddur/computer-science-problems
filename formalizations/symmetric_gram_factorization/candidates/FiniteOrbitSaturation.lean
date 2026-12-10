import Scientific.Algebra.FiniteSaturation
import symmetric_gram_factorization.candidates.FiniteSearchKernels

/-!
# Finite orbit lists instantiate strict saturation

`Scientific.Algebra.FiniteSaturation` assumes a represented successor has
already been selected.  This candidate discharges that interface from the
actual data proved by the dyadic orbit theorem: a finite list of extensions,
a decidable exact representation predicate, and a completeness theorem saying
that every represented nonterminal state has a represented member of the list.

The module contains no local-field implementation.  The concrete construction
of the orbit list, the socle extension theorem and Beli decidability remain the
domain-specific obligations.  It was not compiled because the inherited shared
compute lease was absent.
-/

namespace Scientific.Algebra.FiniteOrbitSaturation

open Scientific.Algebra.FiniteSaturation
open Scientific.Algebra.FiniteSearchKernels

universe u

/-- Domain data needed to build the executable `next` operation by a finite
scan of orbit representatives. -/
structure ListedSaturationData where
  State : Type u
  Witness : State → Type u
  represented : State → Prop
  terminal : State → Prop
  representedDecidable : DecidablePred represented
  terminalDecidable : DecidablePred terminal
  defect : State → Nat
  Step : State → State → Prop
  candidates : State → List State
  candidateStep : ∀ {state candidate},
    candidate ∈ candidates state → Step state candidate
  cover : ∀ state, represented state → ¬ terminal state →
    ∃ candidate, candidate ∈ candidates state ∧ represented candidate
  pullback : {source target : State} →
    Step source target → Witness target → Witness source
  progress : {source target : State} →
    Step source target → defect target < defect source
  terminalWitness : (state : State) →
    terminal state → represented state → Witness state

/-- The finite scan of the orbit list supplies the concrete successor required
by `FiniteSaturation`. -/
def ListedSaturationData.toSaturationSystem
    (data : ListedSaturationData) : SaturationSystem where
  State := data.State
  Witness := data.Witness
  represented := data.represented
  terminal := data.terminal
  defect := data.defect
  Step := data.Step
  pullback := data.pullback
  progress := data.progress
  terminalWitness := data.terminalWitness
  next := by
    intro state hrepresented hnonterminal
    letI : DecidablePred data.represented := data.representedDecidable
    let selected := choosePassing data.represented (data.candidates state)
      (data.cover state hrepresented hnonterminal)
    exact ⟨selected.1, data.candidateStep selected.2.1, selected.2.2⟩

/-- A represented initial state receives a witness by scanning the finite orbit
list at each strict determinant-descent step. -/
def constructFromOrbitList (data : ListedSaturationData)
    (state : data.State) (represented : data.represented state) :
    data.Witness state := by
  let system := data.toSaturationSystem
  letI : DecidablePred system.terminal := data.terminalDecidable
  exact construct system state represented

/-- The abstract trace-length bound now applies to the actual finite-list
selector. -/
theorem orbitTrace_length_le_defect (data : ListedSaturationData)
    (state : data.State) (represented : data.represented state) :
    let system := data.toSaturationSystem
    letI : DecidablePred system.terminal := data.terminalDecidable
    (buildTrace system state represented).length ≤ data.defect state := by
  dsimp
  exact buildTrace_length_le_defect data.toSaturationSystem state represented

end Scientific.Algebra.FiniteOrbitSaturation

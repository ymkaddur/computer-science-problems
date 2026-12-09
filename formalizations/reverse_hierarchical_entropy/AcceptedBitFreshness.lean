import StoppedIID

/-!
# Accepted-bit freshness after adaptive stopping histories

This module specializes `WalkRestart.after_stopping` to the finite accepted-bit
interface needed by the reverse-hierarchical entropy estimator.  The stopping
duration, retained state and next state may all depend on the completed past.
Once the concrete estimator supplies measurable disjoint history pieces and
their one-step masses, every finite accepted bit word has the exact product
law.  This is the finite-cylinder iid Bernoulli statement consumed by the
binomial and Hoeffding layer.
-/

namespace ReverseHierarchicalEntropy

open MeasureTheory ProbabilityTheory Set WalkRestart
open scoped ENNReal
noncomputable section

/-- A stopped protocol for one requested output bit.  A label records enough
finite completed history to determine the stopping time and next protocol
state. -/
structure StoppedBitProtocol (α σ ι : Type*) [MeasurableSpace α] where
  valid : σ → Prop
  time : Bool → σ → ι → ℕ
  next : Bool → σ → ι → σ
  history : (bit : Bool) → (state : σ) → (label : ι) →
    Set (Fin (time bit state label) → α)
  measurable_history : ∀ bit state label, MeasurableSet (history bit state label)
  disjoint_history : ∀ bit state, Pairwise (fun i j => Disjoint
    (WalkRestart.past (time bit state i) ⁻¹' history bit state i)
    (WalkRestart.past (time bit state j) ⁻¹' history bit state j))
  disjoint_output : ∀ state, Disjoint
    (⋃ label, WalkRestart.past (time false state label) ⁻¹'
      history false state label)
    (⋃ label, WalkRestart.past (time true state label) ⁻¹'
      history true state label)
  preserves : ∀ bit state label, valid state → history bit state label ≠ ∅ →
    valid (next bit state label)

namespace StoppedBitProtocol

variable {α σ ι : Type*} [MeasurableSpace α] [Countable ι]

/-- Total one-step mass of all stopped histories producing the requested bit. -/
noncomputable def oneStepMass (protocol : StoppedBitProtocol α σ ι)
    (ν : Measure α) [IsProbabilityMeasure ν] (bit : Bool) (state : σ) : ℝ≥0∞ :=
  ∑' label, WalkRestart.law ν
    (WalkRestart.past (protocol.time bit state label) ⁻¹'
      protocol.history bit state label)

/-- Paths on which one stopped invocation returns the requested output bit. -/
def outputEvent (protocol : StoppedBitProtocol α σ ι)
    (bit : Bool) (state : σ) : Set (ℕ → α) :=
  ⋃ label, WalkRestart.past (protocol.time bit state label) ⁻¹'
    protocol.history bit state label

/-- Paths on which one stopped invocation terminates with either output. -/
def terminationEvent (protocol : StoppedBitProtocol α σ ι) (state : σ) :
    Set (ℕ → α) :=
  outputEvent protocol false state ∪ outputEvent protocol true state

theorem measurable_outputEvent (protocol : StoppedBitProtocol α σ ι)
    (bit : Bool) (state : σ) : MeasurableSet (outputEvent protocol bit state) := by
  rw [outputEvent]
  exact MeasurableSet.iUnion fun label =>
    (protocol.measurable_history bit state label).preimage
      (by unfold WalkRestart.past; fun_prop)

theorem measurable_terminationEvent (protocol : StoppedBitProtocol α σ ι)
    (state : σ) : MeasurableSet (terminationEvent protocol state) :=
  (measurable_outputEvent protocol false state).union
    (measurable_outputEvent protocol true state)

/-- The measure of a stopped one-bit output event is its declared one-step
mass.  Pairwise disjointness is needed because labels may have different
stopping durations. -/
theorem measure_outputEvent (ν : Measure α) [IsProbabilityMeasure ν]
    (protocol : StoppedBitProtocol α σ ι) (bit : Bool) (state : σ) :
    WalkRestart.law ν (outputEvent protocol bit state) =
      protocol.oneStepMass ν bit state := by
  rw [outputEvent, oneStepMass, measure_iUnion]
  · intro i j hij
    exact protocol.disjoint_history bit state hij
  · intro label
    exact (protocol.measurable_history bit state label).preimage
      (by unfold WalkRestart.past; fun_prop)

/-- If the two output masses add to one, one invocation terminates almost
surely.  This is the exact coverage statement absent from finite-cylinder
factorization alone. -/
theorem measure_terminationEvent (ν : Measure α) [IsProbabilityMeasure ν]
    (protocol : StoppedBitProtocol α σ ι) (state : σ)
    (hmass : protocol.oneStepMass ν false state +
      protocol.oneStepMass ν true state = 1) :
    WalkRestart.law ν (terminationEvent protocol state) = 1 := by
  rw [terminationEvent, measure_union (protocol.disjoint_output state)
    (measurable_outputEvent protocol true state),
    measure_outputEvent, measure_outputEvent, hmass]

theorem termination_ae (ν : Measure α) [IsProbabilityMeasure ν]
    (protocol : StoppedBitProtocol α σ ι) (state : σ)
    (hmass : protocol.oneStepMass ν false state +
      protocol.oneStepMass ν true state = 1) :
    ∀ᵐ path ∂WalkRestart.law ν, path ∈ protocol.terminationEvent state := by
  rw [ae_iff]
  change WalkRestart.law ν (protocol.terminationEvent state)ᶜ = 0
  have hmeas := measurable_terminationEvent protocol state
  rw [measure_compl hmeas (measure_ne_top _ _), measure_univ,
    measure_terminationEvent ν protocol state hmass, tsub_self]

/-- Event that the protocol emits a prescribed finite word, restarting the
iid path after every completed stopped history. -/
def acceptedWordEvent (protocol : StoppedBitProtocol α σ ι) :
    List Bool → σ → Set (ℕ → α)
  | [], _ => Set.univ
  | bit :: bits, state => ⋃ label,
      WalkRestart.past (protocol.time bit state label) ⁻¹'
          protocol.history bit state label ∩
        WalkRestart.future (protocol.time bit state label) ⁻¹'
          acceptedWordEvent protocol bits (protocol.next bit state label)

theorem measurable_acceptedWordEvent (protocol : StoppedBitProtocol α σ ι) :
    ∀ bits state, MeasurableSet (acceptedWordEvent protocol bits state) := by
  intro bits
  induction bits with
  | nil =>
      intro state
      exact MeasurableSet.univ
  | cons bit bits ih =>
      intro state
      rw [acceptedWordEvent]
      exact MeasurableSet.iUnion fun label =>
        ((protocol.measurable_history bit state label).preimage
          (by unfold WalkRestart.past; fun_prop)).inter
        ((ih (protocol.next bit state label)).preimage
          (by unfold WalkRestart.future; fun_prop))

/-- Product of requested one-step output masses along a finite bit word. -/
def wordMass (mass : Bool → ℝ≥0∞) : List Bool → ℝ≥0∞
  | [] => 1
  | bit :: bits => mass bit * wordMass mass bits

/-- Exact finite-word factorization.  Adaptive stopping times and retained
states disappear once each valid state has the same requested-bit mass. -/
theorem acceptedWordEvent_measure (ν : Measure α) [IsProbabilityMeasure ν]
    (protocol : StoppedBitProtocol α σ ι) (mass : Bool → ℝ≥0∞)
    (hone : ∀ bit state, protocol.valid state →
      protocol.oneStepMass ν bit state = mass bit)
    (bits : List Bool) (state : σ) (hstate : protocol.valid state) :
    WalkRestart.law ν (acceptedWordEvent protocol bits state) =
      wordMass mass bits := by
  induction bits generalizing state with
  | nil => simp [acceptedWordEvent, wordMass, measure_univ]
  | cons bit bits ih =>
      rw [acceptedWordEvent]
      rw [WalkRestart.after_stopping ν
        (protocol.time bit state)
        (protocol.history bit state)
        (fun label => acceptedWordEvent protocol bits
          (protocol.next bit state label))
        (protocol.measurable_history bit state)
        (fun label => measurable_acceptedWordEvent protocol bits
          (protocol.next bit state label))
        (protocol.disjoint_history bit state)]
      calc
        (∑' label, WalkRestart.law ν
              (WalkRestart.past (protocol.time bit state label) ⁻¹'
                protocol.history bit state label) *
            WalkRestart.law ν
              (acceptedWordEvent protocol bits
                (protocol.next bit state label))) =
            ∑' label, WalkRestart.law ν
              (WalkRestart.past (protocol.time bit state label) ⁻¹'
                protocol.history bit state label) * wordMass mass bits := by
          apply tsum_congr
          intro label
          by_cases hhistory : protocol.history bit state label = ∅
          · simp [hhistory]
          · rw [ih (protocol.next bit state label)
              (protocol.preserves bit state label hstate hhistory)]
        _ = protocol.oneStepMass ν bit state * wordMass mass bits := by
          rw [oneStepMass, ENNReal.tsum_mul_right]
        _ = mass bit * wordMass mass bits := by rw [hone bit state hstate]
        _ = wordMass mass (bit :: bits) := rfl

/-- Bernoulli one-step mass in the convention `true ↦ q`. -/
def bernoulliMass (q : ℝ≥0∞) : Bool → ℝ≥0∞
  | false => 1 - q
  | true => q

theorem bernoulliWordMass_eq (q : ℝ≥0∞) (bits : List Bool) :
    wordMass (bernoulliMass q) bits =
      q ^ bits.count true * (1 - q) ^ bits.count false := by
  induction bits with
  | nil => simp [wordMass]
  | cons bit bits ih =>
      cases bit <;> simp [wordMass, bernoulliMass, ih, pow_succ] <;> ac_rfl

/-- Exact iid Bernoulli finite-cylinder law for adaptively acquired bits. -/
theorem acceptedWordEvent_bernoulli (ν : Measure α) [IsProbabilityMeasure ν]
    (protocol : StoppedBitProtocol α σ ι) (q : ℝ≥0∞)
    (hone : ∀ bit state, protocol.valid state →
      protocol.oneStepMass ν bit state = bernoulliMass q bit)
    (bits : List Bool) (state : σ) (hstate : protocol.valid state) :
    WalkRestart.law ν (acceptedWordEvent protocol bits state) =
      q ^ bits.count true * (1 - q) ^ bits.count false := by
  rw [acceptedWordEvent_measure ν protocol (bernoulliMass q) hone bits state hstate,
    bernoulliWordMass_eq]

end StoppedBitProtocol
end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.StoppedBitProtocol.acceptedWordEvent_measure
#print axioms ReverseHierarchicalEntropy.StoppedBitProtocol.acceptedWordEvent_bernoulli

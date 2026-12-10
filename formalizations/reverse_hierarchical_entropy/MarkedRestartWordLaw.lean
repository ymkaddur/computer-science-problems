import AcceptedBitFreshness
import Mathlib.Algebra.BigOperators.Fin

/-!
# Exact finite marked-word law after adaptive stopping

The upstream `MarkedRestart.Kernel` records an output bit together with each
finite stopped history.  Repeated application of `WalkRestart.after_stopping`
shows that every prescribed finite output vector has exactly the product of
its one-step masses, even when durations and next protocol states depend on
the completed past.
-/

namespace MarkedRestart

open MeasureTheory Set WalkRestart
open scoped ENNReal BigOperators
noncomputable section

variable {α σ ι : Type*} [MeasurableSpace α] [Countable ι]

def wordMass (p : Bool → ℝ≥0∞) {n : ℕ} (bits : Fin n → Bool) : ℝ≥0∞ :=
  ∏ i, p (bits i)

theorem trace_measure (ν : Measure α) [IsProbabilityMeasure ν]
    (K : Kernel α σ ι) (valid : σ → Prop) (p : Bool → ℝ≥0∞)
    (hmass : ∀ b z, valid z → K.mass ν b z = p b)
    (hpreserves : ∀ b z i, valid z → K.label b z i ≠ ∅ →
      valid (K.next b z i)) :
    ∀ n (bits : Fin n → Bool) z, valid z →
      WalkRestart.law ν (K.trace n bits z) = wordMass p bits := by
  intro n
  induction n with
  | zero =>
      intro bits z hz
      simp [Kernel.trace, wordMass, measure_univ]
  | succ n ih =>
      intro bits z hz
      let bit := bits 0
      let tail : Fin n → Bool := fun j => bits j.succ
      have hdisj : Pairwise fun i j : ι => Disjoint
          (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i)
          (WalkRestart.past (K.time bit z j) ⁻¹' K.label bit z j) := by
        intro i j hij
        exact K.disj z (fun h => hij (congrArg Prod.snd h))
      rw [Kernel.trace, WalkRestart.after_stopping ν
        (K.time bit z) (K.label bit z)
        (fun i => K.trace n tail (K.next bit z i))
        (K.meas bit z)
        (fun i => K.measurable_trace n tail (K.next bit z i)) hdisj]
      calc
        (∑' i : ι, WalkRestart.law ν
              (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i) *
            WalkRestart.law ν (K.trace n tail (K.next bit z i))) =
            ∑' i : ι, WalkRestart.law ν
              (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i) *
                wordMass p tail := by
          apply tsum_congr
          intro i
          by_cases hlabel : K.label bit z i = ∅
          · simp [hlabel]
          · rw [ih tail (K.next bit z i) (hpreserves bit z i hz hlabel)]
        _ = K.mass ν bit z * wordMass p tail := by
          rw [Kernel.mass, ENNReal.tsum_mul_right]
        _ = p bit * wordMass p tail := by rw [hmass bit z hz]
        _ = wordMass p bits := by
          simp [wordMass, bit, tail, Fin.prod_univ_succ]

/-- Finite-horizon version of `trace_measure`.  The validity predicate is
indexed by the number of outputs still to be generated.  This is essential for
layer composition: after the last trial the actual hierarchy machine advances
to the next layer, so validity need only be preserved while at least one more
trial remains.  No artificial absorbing layer state is inserted. -/
theorem trace_measure_finite (ν : Measure α) [IsProbabilityMeasure ν]
    (K : Kernel α σ ι) (valid : Nat → σ → Prop) (p : Bool → ℝ≥0∞)
    (hmass : ∀ n b z, valid (n + 1) z → K.mass ν b z = p b)
    (hpreserves : ∀ n b z i, valid (n + 1) z →
      K.label b z i ≠ ∅ → valid n (K.next b z i)) :
    ∀ n (bits : Fin n → Bool) z, valid n z →
      WalkRestart.law ν (K.trace n bits z) = wordMass p bits := by
  intro n
  induction n with
  | zero =>
      intro bits z hz
      simp [Kernel.trace, wordMass, measure_univ]
  | succ n ih =>
      intro bits z hz
      let bit := bits 0
      let tail : Fin n → Bool := fun j => bits j.succ
      have hdisj : Pairwise fun i j : ι => Disjoint
          (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i)
          (WalkRestart.past (K.time bit z j) ⁻¹' K.label bit z j) := by
        intro i j hij
        exact K.disj z (fun h => hij (congrArg Prod.snd h))
      rw [Kernel.trace, WalkRestart.after_stopping ν
        (K.time bit z) (K.label bit z)
        (fun i => K.trace n tail (K.next bit z i))
        (K.meas bit z)
        (fun i => K.measurable_trace n tail (K.next bit z i)) hdisj]
      calc
        (∑' i : ι, WalkRestart.law ν
              (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i) *
            WalkRestart.law ν (K.trace n tail (K.next bit z i))) =
            ∑' i : ι, WalkRestart.law ν
              (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i) *
                wordMass p tail := by
          apply tsum_congr
          intro i
          by_cases hlabel : K.label bit z i = ∅
          · simp [hlabel]
          · rw [ih tail (K.next bit z i)
              (hpreserves n bit z i hz hlabel)]
        _ = K.mass ν bit z * wordMass p tail := by
          rw [Kernel.mass, ENNReal.tsum_mul_right]
        _ = p bit * wordMass p tail := by rw [hmass n bit z hz]
        _ = wordMass p bits := by
          simp [wordMass, bit, tail, Fin.prod_univ_succ]

/-- Non-homogeneous finite-horizon word mass.  `p remaining bit` is the mark
mass when exactly `remaining + 1` outputs remain.  This is the form needed by
the complete hierarchy: the per-trial Bernoulli parameter is constant within a
layer, but changes when `finishHierarchyTrial` advances to the next layer. -/
def wordMassVarying (p : Nat → Bool → ℝ≥0∞) {n : Nat}
    (bits : Fin n → Bool) : ℝ≥0∞ :=
  ∏ i, p (n - 1 - i.val) (bits i)

theorem trace_measure_finite_varying (ν : Measure α) [IsProbabilityMeasure ν]
    (K : Kernel α σ ι) (valid : Nat → σ → Prop)
    (p : Nat → Bool → ℝ≥0∞)
    (hmass : ∀ n b z, valid (n + 1) z → K.mass ν b z = p n b)
    (hpreserves : ∀ n b z i, valid (n + 1) z →
      K.label b z i ≠ ∅ → valid n (K.next b z i)) :
    ∀ n (bits : Fin n → Bool) z, valid n z →
      WalkRestart.law ν (K.trace n bits z) = wordMassVarying p bits := by
  intro n
  induction n with
  | zero =>
      intro bits z hz
      simp [Kernel.trace, wordMassVarying, measure_univ]
  | succ n ih =>
      intro bits z hz
      let bit := bits 0
      let tail : Fin n → Bool := fun j => bits j.succ
      have hdisj : Pairwise fun i j : ι => Disjoint
          (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i)
          (WalkRestart.past (K.time bit z j) ⁻¹' K.label bit z j) := by
        intro i j hij
        exact K.disj z (fun h => hij (congrArg Prod.snd h))
      rw [Kernel.trace, WalkRestart.after_stopping ν
        (K.time bit z) (K.label bit z)
        (fun i => K.trace n tail (K.next bit z i))
        (K.meas bit z)
        (fun i => K.measurable_trace n tail (K.next bit z i)) hdisj]
      calc
        (∑' i : ι, WalkRestart.law ν
              (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i) *
            WalkRestart.law ν (K.trace n tail (K.next bit z i))) =
            ∑' i : ι, WalkRestart.law ν
              (WalkRestart.past (K.time bit z i) ⁻¹' K.label bit z i) *
                wordMassVarying p tail := by
          apply tsum_congr
          intro i
          by_cases hlabel : K.label bit z i = ∅
          · simp [hlabel]
          · rw [ih tail (K.next bit z i)
              (hpreserves n bit z i hz hlabel)]
        _ = K.mass ν bit z * wordMassVarying p tail := by
          rw [Kernel.mass, ENNReal.tsum_mul_right]
        _ = p n bit * wordMassVarying p tail := by rw [hmass n bit z hz]
        _ = wordMassVarying p bits := by
          simp [wordMassVarying, bit, tail, Fin.prod_univ_succ]

theorem trace_disjoint (K : Kernel α σ ι) :
    ∀ n (left right : Fin n → Bool) z, left ≠ right →
      Disjoint (K.trace n left z) (K.trace n right z) := by
  intro n
  induction n with
  | zero =>
      intro left right z hne
      exfalso
      apply hne
      funext i
      exact Fin.elim0 i
  | succ n ih =>
      intro left right z hne
      simp only [Kernel.trace, Set.disjoint_iUnion_left,
        Set.disjoint_iUnion_right]
      intro i j
      by_cases hp : (left 0, i) = (right 0, j)
      · have hbit : left 0 = right 0 := congrArg Prod.fst hp
        have hlabel : i = j := congrArg Prod.snd hp
        subst j
        have htail : (fun k : Fin n => left k.succ) ≠
            (fun k : Fin n => right k.succ) := by
          intro heq
          apply hne
          funext k
          refine Fin.cases hbit (fun t => ?_) k
          exact congrFun heq t
        rw [← hbit]
        apply Set.disjoint_left.2
        intro path hleft hright
        exact Set.disjoint_left.1
          (ih (fun k => left k.succ) (fun k => right k.succ)
            (K.next (left 0) z i) htail) hleft.2 hright.2
      · exact (K.disj z hp).mono inter_subset_left inter_subset_left

def traceUnion (K : Kernel α σ ι) (n : ℕ) (z : σ)
    (words : Finset (Fin n → Bool)) : Set (ℕ → α) :=
  ⋃ bits ∈ words, K.trace n bits z

theorem measurable_traceUnion (K : Kernel α σ ι) (n : ℕ) (z : σ)
    (words : Finset (Fin n → Bool)) :
    MeasurableSet (K.traceUnion n z words) := by
  rw [traceUnion]
  exact MeasurableSet.biUnion words.countable_toSet fun bits _ =>
    K.measurable_trace n bits z

theorem traceUnion_measure (ν : Measure α) [IsProbabilityMeasure ν]
    (K : Kernel α σ ι) (valid : σ → Prop) (p : Bool → ℝ≥0∞)
    (hmass : ∀ b z, valid z → K.mass ν b z = p b)
    (hpreserves : ∀ b z i, valid z → K.label b z i ≠ ∅ →
      valid (K.next b z i))
    (n : ℕ) (z : σ) (hz : valid z)
    (words : Finset (Fin n → Bool)) :
    WalkRestart.law ν (K.traceUnion n z words) =
      ∑ bits ∈ words, wordMass p bits := by
  rw [traceUnion, measure_biUnion_finset]
  · apply Finset.sum_congr rfl
    intro bits hbits
    exact trace_measure ν K valid p hmass hpreserves n bits z hz
  · intro left hleft right hright hne
    exact K.trace_disjoint n left right z hne
  · intro bits hbits
    exact K.measurable_trace n bits z

theorem traceUnion_measure_finite_varying (ν : Measure α)
    [IsProbabilityMeasure ν] (K : Kernel α σ ι)
    (valid : Nat → σ → Prop) (p : Nat → Bool → ℝ≥0∞)
    (hmass : ∀ n b z, valid (n + 1) z → K.mass ν b z = p n b)
    (hpreserves : ∀ n b z i, valid (n + 1) z →
      K.label b z i ≠ ∅ → valid n (K.next b z i))
    (n : ℕ) (z : σ) (hz : valid n z)
    (words : Finset (Fin n → Bool)) :
    WalkRestart.law ν (K.traceUnion n z words) =
      ∑ bits ∈ words, wordMassVarying p bits := by
  rw [traceUnion, measure_biUnion_finset]
  · apply Finset.sum_congr rfl
    intro bits hbits
    exact trace_measure_finite_varying ν K valid p hmass hpreserves n bits z hz
  · intro left hleft right hright hne
    exact K.trace_disjoint n left right z hne
  · intro bits hbits
    exact K.measurable_trace n bits z

end
end MarkedRestart

namespace ReverseHierarchicalEntropy

open MeasureTheory Set WalkRestart
open scoped ENNReal
noncomputable section

namespace StoppedBitProtocol

variable {α σ ι : Type*} [MeasurableSpace α] [Countable ι]

/-- Forget the separate output-event presentation and package all marked
histories into the upstream `MarkedRestart.Kernel`. -/
def toMarkedKernel (protocol : StoppedBitProtocol α σ ι) :
    MarkedRestart.Kernel α σ ι where
  time := protocol.time
  next := protocol.next
  label := protocol.history
  meas := protocol.measurable_history
  disj := by
    intro state left right hne
    rcases left with ⟨bitLeft, labelLeft⟩
    rcases right with ⟨bitRight, labelRight⟩
    cases bitLeft <;> cases bitRight
    · exact protocol.disjoint_history false state (fun heq =>
        hne (Prod.ext rfl heq))
    · exact (protocol.disjoint_output state).mono
        (Set.subset_iUnion (fun label =>
          WalkRestart.past (protocol.time false state label) ⁻¹'
            protocol.history false state label) labelLeft)
        (Set.subset_iUnion (fun label =>
          WalkRestart.past (protocol.time true state label) ⁻¹'
            protocol.history true state label) labelRight)
    · exact (protocol.disjoint_output state).symm.mono
        (Set.subset_iUnion (fun label =>
          WalkRestart.past (protocol.time true state label) ⁻¹'
            protocol.history true state label) labelLeft)
        (Set.subset_iUnion (fun label =>
          WalkRestart.past (protocol.time false state label) ⁻¹'
            protocol.history false state label) labelRight)
    · exact protocol.disjoint_history true state (fun heq =>
        hne (Prod.ext rfl heq))

theorem markedMass_eq (ν : Measure α) [IsProbabilityMeasure ν]
    (protocol : StoppedBitProtocol α σ ι) (bit : Bool) (state : σ) :
    (protocol.toMarkedKernel.mass ν bit state) =
      protocol.oneStepMass ν bit state := rfl

theorem markedTrace_measure (ν : Measure α) [IsProbabilityMeasure ν]
    (protocol : StoppedBitProtocol α σ ι) (mass : Bool → ℝ≥0∞)
    (hone : ∀ bit state, protocol.valid state →
      protocol.oneStepMass ν bit state = mass bit)
    (n : ℕ) (bits : Fin n → Bool) (state : σ)
    (hstate : protocol.valid state) :
    WalkRestart.law ν
        (protocol.toMarkedKernel.trace n bits state) =
      MarkedRestart.wordMass mass bits := by
  apply MarkedRestart.trace_measure ν protocol.toMarkedKernel protocol.valid mass
    (fun bit state hvalid => by
      rw [protocol.markedMass_eq, hone bit state hvalid])
    protocol.preserves n bits state hstate

end StoppedBitProtocol
end
end ReverseHierarchicalEntropy

#print axioms MarkedRestart.trace_measure
#print axioms MarkedRestart.trace_measure_finite
#print axioms MarkedRestart.trace_measure_finite_varying
#print axioms MarkedRestart.traceUnion_measure_finite_varying
#print axioms ReverseHierarchicalEntropy.StoppedBitProtocol.markedTrace_measure

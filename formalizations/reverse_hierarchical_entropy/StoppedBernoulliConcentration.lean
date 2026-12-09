import MarkedRestartWordLaw
import EntropyLayerConcentration
import Mathlib.Probability.Distributions.Bernoulli
import Mathlib.Probability.Independence.InfinitePi

/-!
# Hoeffding concentration for adaptively stopped Bernoulli outputs

Every finite marked trace has the same mass as the corresponding atom in a
finite Bernoulli product space.  Pairwise disjointness therefore transfers the
measure of every finite collection of output words, including the empirical-
mean deviation event.  Hoeffding may then be applied on the standard product
space and transported back to the stopped protocol.
-/

namespace ReverseHierarchicalEntropy

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal BigOperators unitInterval
noncomputable section

def boolValue (bit : Bool) : Real := if bit then 1 else 0

abbrev bernoulliBoolMeasure (q : I) : Measure Bool := Ber(true, false, q)

abbrev bernoulliWordMeasure (n : Nat) (q : I) : Measure (Fin n → Bool) :=
  Measure.infinitePi fun _ : Fin n => bernoulliBoolMeasure q

def bernoulliMass (q : I) (bit : Bool) : ℝ≥0∞ :=
  bernoulliBoolMeasure q {bit}

def wordEmpirical {n : Nat} (bits : Fin n → Bool) : Real :=
  (∑ i, boolValue (bits i)) / (n : Real)

def badWords (n : Nat) (target α : Real) : Finset (Fin n → Bool) := by
  classical
  exact Finset.univ.filter fun bits => α ≤ |wordEmpirical bits - target|

def badWordSet (n : Nat) (target α : Real) : Set (Fin n → Bool) :=
  {bits | α ≤ |wordEmpirical bits - target|}

theorem badWordSet_eq_biUnion (n : Nat) (target α : Real) :
    badWordSet n target α = ⋃ bits ∈ badWords n target α, ({bits} : Set (Fin n → Bool)) := by
  classical
  ext bits
  simp [badWordSet, badWords]

theorem bernoulliWordMeasure_singleton (n : Nat) (q : I)
    (bits : Fin n → Bool) :
    bernoulliWordMeasure n q {bits} =
      MarkedRestart.wordMass (bernoulliMass q) bits := by
  exact Measure.infinitePi_singleton_of_fintype
    (fun _ : Fin n => bernoulliBoolMeasure q) bits

theorem bernoulliWordMeasure_badWordSet (n : Nat) (q : I)
    (target α : Real) :
    bernoulliWordMeasure n q (badWordSet n target α) =
      ∑ bits ∈ badWords n target α,
        MarkedRestart.wordMass (bernoulliMass q) bits := by
  classical
  rw [badWordSet_eq_biUnion, measure_biUnion_finset]
  · apply Finset.sum_congr rfl
    intro bits hbits
    exact bernoulliWordMeasure_singleton n q bits
  · intro left hleft right hright hne
    exact Set.disjoint_singleton.mpr hne
  · intro bits hbits
    exact MeasurableSet.singleton bits

theorem bernoulliWordMeasure_bad_le (n : Nat) (hn : 0 < n)
    (q : I) {target α δ : Real}
    (h_bias : |(q : Real) - target| ≤ α / 2)
    (hα : 0 < α) (hδ : 0 < δ)
    (hn_bound : 2 * Real.log (2 / δ) / α ^ 2 ≤ (n : Real)) :
    (bernoulliWordMeasure n q).real (badWordSet n target α) ≤ δ := by
  let X : Fin n → (Fin n → Bool) → Real :=
    fun i bits => boolValue (bits i)
  have hbool : Measurable boolValue := measurable_of_finite boolValue
  have h_indep : iIndepFun X (bernoulliWordMeasure n q) := by
    exact iIndepFun_infinitePi
      (P := fun _ : Fin n => bernoulliBoolMeasure q)
      (X := fun _ bit => boolValue bit) (fun _ => hbool)
  have h_meas : ∀ i, AEMeasurable (X i) (bernoulliWordMeasure n q) := by
    intro i
    exact (hbool.comp (measurable_pi_apply i)).aemeasurable
  have h_mem : ∀ i, ∀ᵐ bits ∂bernoulliWordMeasure n q,
      X i bits ∈ Set.Icc (0 : Real) 1 := by
    intro i
    filter_upwards with bits
    cases bits i <;> simp [X, boolValue]
  have h_mean : ∀ i, ∫ bits, X i bits ∂bernoulliWordMeasure n q = (q : Real) := by
    intro i
    calc
      (∫ bits, X i bits ∂bernoulliWordMeasure n q) =
          ∫ bit, boolValue bit ∂(bernoulliWordMeasure n q).map (fun bits => bits i) := by
        symm
        exact integral_map (μ := bernoulliWordMeasure n q)
          (measurable_pi_apply i).aemeasurable hbool.aestronglyMeasurable
      _ = ∫ bit, boolValue bit ∂bernoulliBoolMeasure q := by
        rw [Measure.infinitePi_map_eval]
      _ = (q : Real) := by
        rw [ProbabilityTheory.integral_bernoulliMeasure]
        simp [boolValue]
  have h := empiricalMean_close_target_of_twice_log_bound hn h_indep h_meas
    h_mem h_mean h_bias hα hδ hn_bound
  simpa [badWordSet, wordEmpirical, X] using h

theorem stoppedTrace_bad_le {αpath σ ι : Type*}
    [MeasurableSpace αpath] [Countable ι]
    (ν : Measure αpath) [IsProbabilityMeasure ν]
    (K : MarkedRestart.Kernel αpath σ ι) (valid : σ → Prop)
    (q : I)
    (hmass : ∀ bit state, valid state →
      K.mass ν bit state = bernoulliMass q bit)
    (hpreserves : ∀ bit state label, valid state →
      K.label bit state label ≠ ∅ → valid (K.next bit state label))
    (n : Nat) (hn : 0 < n) (state : σ) (hstate : valid state)
    {target α δ : Real}
    (h_bias : |(q : Real) - target| ≤ α / 2)
    (hα : 0 < α) (hδ : 0 < δ)
    (hn_bound : 2 * Real.log (2 / δ) / α ^ 2 ≤ (n : Real)) :
    (WalkRestart.law ν).real
        (K.traceUnion n state (badWords n target α)) ≤ δ := by
  have htrace := K.traceUnion_measure ν valid (bernoulliMass q)
    hmass hpreserves n state hstate (badWords n target α)
  have hproduct := bernoulliWordMeasure_badWordSet n q target α
  change (WalkRestart.law ν
    (K.traceUnion n state (badWords n target α))).toReal ≤ δ
  rw [htrace, ← hproduct]
  exact bernoulliWordMeasure_bad_le n hn q h_bias hα hδ hn_bound

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.bernoulliWordMeasure_bad_le
#print axioms ReverseHierarchicalEntropy.stoppedTrace_bad_le

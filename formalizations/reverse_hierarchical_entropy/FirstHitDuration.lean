import FirstHitProtocol
import Mathlib.MeasureTheory.Integral.Lebesgue.Add

/-!
# Actual expected duration of first-hit rejection sampling

The stopped protocol in `FirstHitProtocol.lean` identifies the accepted child
law.  This module identifies the actual ordinary-observation clock.  The
extended duration is the tail sum of the events that the first `n`
observations all miss the parent.  Tonelli and the exact cylinder masses give
the geometric expectation `1 / ν(parent)`.
-/

namespace ReverseHierarchicalEntropy

open MeasureTheory ProbabilityTheory Set WalkRestart
open scoped ENNReal BigOperators
noncomputable section

namespace FirstHit

variable {α : Type*} [MeasurableSpace α]

/-- No parent hit among the first `n` observations. -/
def noHit (parent : Set α) (n : Nat) : Set (Nat → α) :=
  {path | ∀ i : Fin n, path i.val ∈ parentᶜ}

theorem measurable_noHit {parent : Set α} (hparent : MeasurableSet parent)
    (n : Nat) : MeasurableSet (noHit parent n) := by
  have heq : noHit parent n =
      ⋂ i : Fin n, (fun path : Nat → α => path i.val) ⁻¹' parentᶜ := by
    ext path
    simp [noHit]
  rw [heq]
  exact MeasurableSet.iInter fun i =>
    hparent.compl.preimage (measurable_pi_apply i.val)

theorem noHit_eq_pi (parent : Set α) (n : Nat) :
    noHit parent n =
      Set.pi (Finset.range n) (fun _ : Nat => parentᶜ) := by
  ext path
  simp [noHit, Set.mem_pi]

theorem measure_noHit (ν : Measure α) [IsProbabilityMeasure ν]
    {parent : Set α} (hparent : MeasurableSet parent) (n : Nat) :
    WalkRestart.law ν (noHit parent n) = (ν parentᶜ) ^ n := by
  rw [noHit_eq_pi, Measure.infinitePi_pi]
  · simp
  · intro index hindex
    exact hparent.compl

/-- Number of ordinary observations through the first accepted parent hit,
with value `∞` on paths that never hit.  The `n=0` tail contributes one. -/
def duration (parent : Set α) (path : Nat → α) : ℝ≥0∞ :=
  ∑' n : Nat, (noHit parent n).indicator (fun _ => (1 : ℝ≥0∞)) path

theorem measurable_duration {parent : Set α} (hparent : MeasurableSet parent) :
    Measurable (duration parent) := by
  unfold duration
  exact Measurable.ennreal_tsum fun n =>
    (measurable_const.indicator (measurable_noHit hparent n))

theorem lintegral_duration (ν : Measure α) [IsProbabilityMeasure ν]
    {parent : Set α} (hparent : MeasurableSet parent) :
    ∫⁻ path, duration parent path ∂WalkRestart.law ν =
      FirstHit.expectedDuration ν parent := by
  unfold duration FirstHit.expectedDuration
  rw [lintegral_tsum]
  · apply tsum_congr
    intro n
    rw [lintegral_indicator_one (measurable_noHit hparent n),
      measure_noHit ν hparent n]
  · intro n
    exact (measurable_const.indicator (measurable_noHit hparent n)).aemeasurable

theorem expected_duration_eq_inv (ν : Measure α) [IsProbabilityMeasure ν]
    {parent : Set α} (hparent : MeasurableSet parent) :
    ∫⁻ path, duration parent path ∂WalkRestart.law ν = (ν parent)⁻¹ := by
  rw [lintegral_duration ν hparent, expectedDuration_eq_inv ν hparent]

theorem duration_finite_ae (ν : Measure α) [IsProbabilityMeasure ν]
    {parent : Set α} (hparent : MeasurableSet parent)
    (hpositive : ν parent ≠ 0) :
    ∀ᵐ path ∂WalkRestart.law ν, duration parent path ≠ ∞ := by
  apply ae_lt_top
  rw [expected_duration_eq_inv ν hparent]
  exact ENNReal.inv_ne_top.mpr hpositive

end FirstHit
end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.FirstHit.expected_duration_eq_inv
#print axioms ReverseHierarchicalEntropy.FirstHit.duration_finite_ae

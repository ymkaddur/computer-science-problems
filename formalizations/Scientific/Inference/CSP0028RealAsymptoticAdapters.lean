import Mathlib.Data.Real.Basic
import Mathlib.Order.LiminfLimsup
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Real asymptotic adapters for CSP-0028

This module isolates two genuinely real/topological links that are not part of
the finite rational packet algebra:

* a pointwise `Filter.limsup` upper bound gives one eventual cutoff for the
  fixed real sequence under consideration; and
* the rejection tail of a geometric first-hit experiment tends to zero.

The statements deliberately do not introduce a cutoff uniform over a family of
input laws.  A separate theorem records that a genuinely uniform eventual
bound, such as the one supplied by the attributed C5 schedule module, implies
the corresponding pointwise limsup bounds.
-/

namespace Scientific.Inference.CSP0028RealAsymptoticAdapters

open Filter

/-- A limsup upper bound for one bounded real sequence yields the exact
eventual cutoff used in the CSP-0028 lower contradiction. -/
theorem cutoff_of_limsup_le
    (u : ℕ → ℝ) (δ ζ : ℝ)
    (hu_bdd : IsBoundedUnder LE.le atTop u)
    (hlim : limsup u atTop ≤ δ)
    (hζ : 0 < ζ) :
    ∃ T : ℕ, ∀ t : ℕ, T ≤ t → u t ≤ δ + ζ := by
  have hEventually : ∀ᶠ t : ℕ in atTop, u t < δ + ζ :=
    eventually_lt_add_pos_of_limsup_le hu_bdd hlim hζ
  rw [eventually_atTop] at hEventually
  obtain ⟨T, hT⟩ := hEventually
  exact ⟨T, fun t ht => le_of_lt (hT t ht)⟩

/-- Applying the preceding cutoff theorem to the failure probability gives the
eventual lower bound for the null success probability. -/
theorem success_cutoff_of_failure_limsup_le
    (success : ℕ → ℝ) (δ ζ : ℝ)
    (hfailure_bdd : IsBoundedUnder LE.le atTop (fun t => 1 - success t))
    (hlim : limsup (fun t => 1 - success t) atTop ≤ δ)
    (hζ : 0 < ζ) :
    ∃ T : ℕ, ∀ t : ℕ, T ≤ t → 1 - δ - ζ ≤ success t := by
  obtain ⟨T, hT⟩ := cutoff_of_limsup_le
    (fun t => 1 - success t) δ ζ hfailure_bdd hlim hζ
  refine ⟨T, ?_⟩
  intro t ht
  have h := hT t ht
  have h' : 1 ≤ (δ + ζ) + success t := (sub_le_iff_le_add).1 h
  calc
    1 - δ - ζ = 1 - (δ + ζ) := by rw [sub_sub]
    _ ≤ success t := (sub_le_iff_le_add).2 (by simpa [add_comm] using h')

/-- The two fixed laws in the lower-bound proof receive two independent
cutoffs.  No uniform cutoff over the promise classes is asserted. -/
theorem opposite_fixed_law_cutoffs
    (nullSuccess altSuccess : ℕ → ℝ) (δ ζ : ℝ)
    (hnull_bdd : IsBoundedUnder LE.le atTop (fun t => 1 - nullSuccess t))
    (halt_bdd : IsBoundedUnder LE.le atTop altSuccess)
    (hnull : limsup (fun t => 1 - nullSuccess t) atTop ≤ δ)
    (halt : limsup altSuccess atTop ≤ δ)
    (hζ : 0 < ζ) :
    ∃ T0 T1 : ℕ,
      (∀ t : ℕ, T0 ≤ t → 1 - δ - ζ ≤ nullSuccess t) ∧
      (∀ t : ℕ, T1 ≤ t → altSuccess t ≤ δ + ζ) := by
  obtain ⟨T0, hT0⟩ := success_cutoff_of_failure_limsup_le
    nullSuccess δ ζ hnull_bdd hnull hζ
  obtain ⟨T1, hT1⟩ := cutoff_of_limsup_le
    altSuccess δ ζ halt_bdd halt hζ
  exact ⟨T0, T1, hT0, hT1⟩

/-- An eventual upper bound implies the corresponding limsup bound.  This is
the pointwise topological endpoint used after a uniform deterministic-time risk
theorem for the upper construction. -/
theorem limsup_le_of_eventually_le
    (u : ℕ → ℝ) (δ : ℝ)
    (hu_cobdd : IsCoboundedUnder LE.le atTop u)
    (hu_bdd : IsBoundedUnder LE.le atTop u)
    (hEventually : ∀ᶠ t : ℕ in atTop, u t ≤ δ) :
    limsup u atTop ≤ δ := by
  apply (limsup_le_iff' hu_cobdd hu_bdd).2
  intro y hy
  filter_upwards [hEventually] with t ht
  exact ht.trans (le_of_lt hy)

/-- A single uniform eventual threshold yields pointwise limsup control for
every law.  This theorem only changes quantifier order; it does not construct
the uniform threshold. -/
theorem pointwise_limsup_of_uniform_eventual
    {Law : Type} (risk : Law → ℕ → ℝ) (δ : ℝ)
    (hcobdd : ∀ law, IsCoboundedUnder LE.le atTop (risk law))
    (hbdd : ∀ law, IsBoundedUnder LE.le atTop (risk law))
    (hUniform : ∃ T : ℕ, ∀ law t, T ≤ t → risk law t ≤ δ) :
    ∀ law, limsup (risk law) atTop ≤ δ := by
  obtain ⟨T, hT⟩ := hUniform
  intro law
  apply limsup_le_of_eventually_le (risk law) δ (hcobdd law) (hbdd law)
  rw [eventually_atTop]
  exact ⟨T, fun t ht => hT law t ht⟩

/-- The real rejection tail in the C5 first-hit construction vanishes for every
strictly positive acceptance mass. -/
theorem geometric_rejection_tail
    (reject : ℝ) (hreject_nonneg : 0 ≤ reject) (hreject_lt_one : reject < 1) :
    Tendsto (fun n : ℕ => reject ^ n) atTop (𝓝 0) := by
  exact tendsto_pow_atTop_nhds_zero_of_lt_one hreject_nonneg hreject_lt_one

end Scientific.Inference.CSP0028RealAsymptoticAdapters

#print axioms Scientific.Inference.CSP0028RealAsymptoticAdapters.cutoff_of_limsup_le
#print axioms Scientific.Inference.CSP0028RealAsymptoticAdapters.success_cutoff_of_failure_limsup_le
#print axioms Scientific.Inference.CSP0028RealAsymptoticAdapters.opposite_fixed_law_cutoffs
#print axioms Scientific.Inference.CSP0028RealAsymptoticAdapters.limsup_le_of_eventually_le
#print axioms Scientific.Inference.CSP0028RealAsymptoticAdapters.pointwise_limsup_of_uniform_eventual
#print axioms Scientific.Inference.CSP0028RealAsymptoticAdapters.geometric_rejection_tail

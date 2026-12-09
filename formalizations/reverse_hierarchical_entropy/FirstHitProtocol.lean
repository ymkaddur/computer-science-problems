import AcceptedBitFreshness
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# First-hit sampling as a concrete stopped-bit protocol

This module closes the generic stopped-iid interface for rejection sampling
inside one positive parent event.  A history labelled by `gap` consists of
`gap` rejected observations followed by the first observation in the requested
child.  The histories are measurable and disjoint, their masses form a
geometric series, and their union has probability one when the parent has
positive mass.

The resulting `StoppedBitProtocol` emits exact iid Bernoulli child bits even
though the waiting times are random and may be retained by the surrounding
finite-state transducer.
-/

namespace ReverseHierarchicalEntropy

open MeasureTheory ProbabilityTheory Set WalkRestart
open scoped ENNReal BigOperators
noncomputable section

namespace FirstHit

variable {α : Type*} [MeasurableSpace α]

/-- A finite prefix containing `gap` observations outside `parent`, followed
by one observation in `hit`. -/
def history (parent hit : Set α) (gap : ℕ) : Set (Fin (gap + 1) → α) :=
  {prefix | (∀ i : Fin gap, prefix i.castSucc ∈ parentᶜ) ∧
    prefix (Fin.last gap) ∈ hit}

theorem measurable_history {parent hit : Set α}
    (hparent : MeasurableSet parent) (hhit : MeasurableSet hit) (gap : ℕ) :
    MeasurableSet (history parent hit gap) := by
  let rejected : Set (Fin (gap + 1) → α) :=
    ⋂ i : Fin gap, (fun prefix => prefix i.castSucc) ⁻¹' parentᶜ
  let accepted : Set (Fin (gap + 1) → α) :=
    (fun prefix => prefix (Fin.last gap)) ⁻¹' hit
  have hrejected : MeasurableSet rejected := by
    exact MeasurableSet.iInter fun i =>
      hparent.compl.preimage (measurable_pi_apply i.castSucc)
  have haccepted : MeasurableSet accepted :=
    hhit.preimage (measurable_pi_apply (Fin.last gap))
  have heq : history parent hit gap = rejected ∩ accepted := by
    ext prefix
    simp [history, rejected, accepted]
  rw [heq]
  exact hrejected.inter haccepted

/-- The corresponding event in the infinite iid path. -/
def cylinder (parent hit : Set α) (gap : ℕ) : Set (ℕ → α) :=
  WalkRestart.past (gap + 1) ⁻¹' history parent hit gap

private def coordinateSet (parent hit : Set α) (gap index : ℕ) : Set α :=
  if index < gap then parentᶜ else hit

private theorem cylinder_eq_pi (parent hit : Set α) (gap : ℕ) :
    cylinder parent hit gap =
      Set.pi (Finset.range (gap + 1)) (coordinateSet parent hit gap) := by
  ext path
  simp only [cylinder, history, Set.mem_preimage, Set.mem_setOf_eq,
    WalkRestart.past, Set.mem_pi, Finset.mem_coe, Finset.mem_range]
  constructor
  · rintro ⟨hreject, hhit⟩ index hindex
    by_cases hlt : index < gap
    · simpa [coordinateSet, hlt] using hreject ⟨index, hlt⟩
    · have heq : index = gap := by omega
      subst index
      simpa [coordinateSet] using hhit
  · intro h
    constructor
    · intro index
      have hi := h index.val (by omega)
      simpa [coordinateSet, index.isLt] using hi
    · have hi := h gap (by omega)
      simpa [coordinateSet] using hi

/-- Exact mass of one first-hit history under the iid product law. -/
theorem cylinder_measure (ν : Measure α) [IsProbabilityMeasure ν]
    {parent hit : Set α} (hparent : MeasurableSet parent)
    (hhit : MeasurableSet hit) (gap : ℕ) :
    WalkRestart.law ν (cylinder parent hit gap) =
      (ν parentᶜ) ^ gap * ν hit := by
  rw [cylinder_eq_pi, Measure.infinitePi_pi]
  · rw [Finset.prod_range_succ]
    have hprefix :
        (∏ index ∈ Finset.range gap,
          ν (coordinateSet parent hit gap index)) = (ν parentᶜ) ^ gap := by
      calc
        (∏ index ∈ Finset.range gap,
            ν (coordinateSet parent hit gap index)) =
            ∏ _index ∈ Finset.range gap, ν parentᶜ := by
              apply Finset.prod_congr rfl
              intro index hindex
              simp [coordinateSet, Finset.mem_range.mp hindex]
        _ = (ν parentᶜ) ^ gap := by simp
    rw [hprefix]
    simp [coordinateSet]
  · intro index hindex
    by_cases hlt : index < gap
    · simpa [coordinateSet, hlt] using hparent.compl
    · simpa [coordinateSet, hlt] using hhit

theorem cylinder_disjoint_of_lt {parent hit : Set α} (hhit : hit ⊆ parent)
    {left right : ℕ} (hleft : left < right) :
    Disjoint (cylinder parent hit left) (cylinder parent hit right) := by
  rw [Set.disjoint_left]
  intro path hL hR
  change ((∀ i : Fin left, path i.val ∈ parentᶜ) ∧ path left ∈ hit) at hL
  change ((∀ i : Fin right, path i.val ∈ parentᶜ) ∧ path right ∈ hit) at hR
  have hout : path left ∈ parentᶜ := hR.1 ⟨left, hleft⟩
  have hnot : path left ∉ parent := by simpa using hout
  exact hnot (hhit hL.2)

theorem cylinder_pairwise {parent hit : Set α} (hhit : hit ⊆ parent) :
    Pairwise fun left right =>
      Disjoint (cylinder parent hit left) (cylinder parent hit right) := by
  intro left right hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact cylinder_disjoint_of_lt hhit hlt
  · exact (cylinder_disjoint_of_lt hhit hgt).symm

theorem cylinder_disjoint_cross {parent hit₀ hit₁ : Set α}
    (hhit₀ : hit₀ ⊆ parent) (hhit₁ : hit₁ ⊆ parent)
    (hdisj : Disjoint hit₀ hit₁) (left right : ℕ) :
    Disjoint (cylinder parent hit₀ left) (cylinder parent hit₁ right) := by
  rw [Set.disjoint_left]
  intro path hL hR
  change ((∀ i : Fin left, path i.val ∈ parentᶜ) ∧ path left ∈ hit₀) at hL
  change ((∀ i : Fin right, path i.val ∈ parentᶜ) ∧ path right ∈ hit₁) at hR
  rcases lt_trichotomy left right with hlt | heq | hgt
  · have hout : path left ∈ parentᶜ := hR.1 ⟨left, hlt⟩
    have hnot : path left ∉ parent := by simpa using hout
    exact hnot (hhit₀ hL.2)
  · subst right
    exact (Set.disjoint_left.mp hdisj) hL.2 hR.2
  · have hout : path right ∈ parentᶜ := hL.1 ⟨right, hgt⟩
    have hnot : path right ∉ parent := by simpa using hout
    exact hnot (hhit₁ hR.2)

def childSet (hit₀ hit₁ : Set α) (bit : Bool) : Set α :=
  if bit then hit₁ else hit₀

/-- Concrete reusable stopped protocol for successive accepted child bits. -/
def protocol (parent hit₀ hit₁ : Set α)
    (hparent : MeasurableSet parent) (hhit₀ : MeasurableSet hit₀)
    (hhit₁ : MeasurableSet hit₁) (hsub₀ : hit₀ ⊆ parent)
    (hsub₁ : hit₁ ⊆ parent) (hdisj : Disjoint hit₀ hit₁) :
    StoppedBitProtocol α Unit ℕ where
  valid := fun _ => True
  time := fun _ _ gap => gap + 1
  next := fun _ _ _ => ()
  history := fun bit _ gap => history parent (childSet hit₀ hit₁ bit) gap
  measurable_history := by
    intro bit _ gap
    cases bit
    · simpa [childSet] using measurable_history hparent hhit₀ gap
    · simpa [childSet] using measurable_history hparent hhit₁ gap
  disjoint_history := by
    intro bit _
    cases bit
    · simpa [childSet, cylinder] using cylinder_pairwise hsub₀
    · simpa [childSet, cylinder] using cylinder_pairwise hsub₁
  disjoint_output := by
    intro _
    change Disjoint (⋃ gap, cylinder parent hit₀ gap)
      (⋃ gap, cylinder parent hit₁ gap)
    rw [Set.disjoint_iUnion_left, Set.disjoint_iUnion_right]
    intro left right
    simpa [childSet, cylinder] using
      cylinder_disjoint_cross hsub₀ hsub₁ hdisj left right
  preserves := by simp

/-- The first-hit geometric series normalizes by the positive parent mass. -/
theorem oneStepMass_eq (ν : Measure α) [IsProbabilityMeasure ν]
    {parent hit₀ hit₁ : Set α} (hparent : MeasurableSet parent)
    (hhit₀ : MeasurableSet hit₀) (hhit₁ : MeasurableSet hit₁)
    (hsub₀ : hit₀ ⊆ parent) (hsub₁ : hit₁ ⊆ parent)
    (hdisj : Disjoint hit₀ hit₁) (bit : Bool) :
    (protocol parent hit₀ hit₁ hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj).oneStepMass
        ν bit () =
      (ν parent)⁻¹ * ν (childSet hit₀ hit₁ bit) := by
  have hchild : MeasurableSet (childSet hit₀ hit₁ bit) := by
    cases bit
    · simpa [childSet] using hhit₀
    · simpa [childSet] using hhit₁
  change (∑' gap, WalkRestart.law ν
    (cylinder parent (childSet hit₀ hit₁ bit) gap)) = _
  simp_rw [cylinder_measure ν hparent hchild]
  rw [ENNReal.tsum_mul_right, ENNReal.tsum_geometric]
  have hparent_le : ν parent ≤ 1 := by
    simpa only [measure_univ] using measure_mono (subset_univ parent)
  have hcompl : ν parentᶜ = 1 - ν parent := by
    simpa only [measure_univ] using measure_compl hparent (measure_ne_top ν parent)
  rw [hcompl, ENNReal.sub_sub_cancel ENNReal.one_ne_top hparent_le]

theorem oneStepMass_add (ν : Measure α) [IsProbabilityMeasure ν]
    {parent hit₀ hit₁ : Set α} (hparent : MeasurableSet parent)
    (hhit₀ : MeasurableSet hit₀) (hhit₁ : MeasurableSet hit₁)
    (hsub₀ : hit₀ ⊆ parent) (hsub₁ : hit₁ ⊆ parent)
    (hdisj : Disjoint hit₀ hit₁) (hunion : hit₀ ∪ hit₁ = parent)
    (hpositive : ν parent ≠ 0) :
    let sampler := protocol parent hit₀ hit₁ hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj
    sampler.oneStepMass ν false () + sampler.oneStepMass ν true () = 1 := by
  dsimp only
  rw [oneStepMass_eq ν hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj false,
    oneStepMass_eq ν hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj true]
  simp only [childSet, if_false, if_true]
  rw [← mul_add, ← measure_union hdisj hhit₁, hunion,
    ENNReal.inv_mul_cancel hpositive (measure_ne_top ν parent)]

/-- Exact Bernoulli parameter of the accepted child bit. -/
def successMass (ν : Measure α) [IsProbabilityMeasure ν]
    (parent hit₁ : Set α) : ℝ≥0∞ :=
  (ν parent)⁻¹ * ν hit₁

/-- Tail-sum form of the number of ordinary observations needed for one
accepted parent observation.  The `gap`-th tail has mass
`ν(parentᶜ)^gap`. -/
def expectedDuration (ν : Measure α) [IsProbabilityMeasure ν]
    (parent : Set α) : ℝ≥0∞ :=
  ∑' gap : ℕ, (ν parentᶜ) ^ gap

theorem expectedDuration_eq_inv (ν : Measure α) [IsProbabilityMeasure ν]
    {parent : Set α} (hparent : MeasurableSet parent) :
    expectedDuration ν parent = (ν parent)⁻¹ := by
  unfold expectedDuration
  rw [ENNReal.tsum_geometric]
  have hparent_le : ν parent ≤ 1 := by
    simpa only [measure_univ] using measure_mono (subset_univ parent)
  have hcompl : ν parentᶜ = 1 - ν parent := by
    simpa only [measure_univ] using measure_compl hparent (measure_ne_top ν parent)
  rw [hcompl, ENNReal.sub_sub_cancel ENNReal.one_ne_top hparent_le]

theorem oneStepMass_bernoulli (ν : Measure α) [IsProbabilityMeasure ν]
    {parent hit₀ hit₁ : Set α} (hparent : MeasurableSet parent)
    (hhit₀ : MeasurableSet hit₀) (hhit₁ : MeasurableSet hit₁)
    (hsub₀ : hit₀ ⊆ parent) (hsub₁ : hit₁ ⊆ parent)
    (hdisj : Disjoint hit₀ hit₁) (hunion : hit₀ ∪ hit₁ = parent)
    (hpositive : ν parent ≠ 0) (bit : Bool) :
    let sampler := protocol parent hit₀ hit₁ hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj
    sampler.oneStepMass ν bit () =
      StoppedBitProtocol.bernoulliMass (successMass ν parent hit₁) bit := by
  dsimp only
  cases bit
  · have hadd := oneStepMass_add ν hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj
      hunion hpositive
    have htrue := oneStepMass_eq ν hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj true
    rw [htrue] at hadd
    change _ = 1 - successMass ν parent hit₁
    apply ENNReal.eq_sub_of_add_eq' ENNReal.one_ne_top
    simpa [successMass] using hadd
  · simpa [StoppedBitProtocol.bernoulliMass, successMass, childSet] using
      oneStepMass_eq ν hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj true

theorem successMass_le_one (ν : Measure α) [IsProbabilityMeasure ν]
    {parent hit₁ : Set α} (hsub₁ : hit₁ ⊆ parent) :
    successMass ν parent hit₁ ≤ 1 := by
  unfold successMass
  by_cases hzero : ν parent = 0
  · have hhitzero : ν hit₁ = 0 := by
      apply le_antisymm
      · calc
          ν hit₁ ≤ ν parent := measure_mono hsub₁
          _ = 0 := hzero
      · exact bot_le
    simp [hzero, hhitzero]
  · calc
      (ν parent)⁻¹ * ν hit₁ ≤ (ν parent)⁻¹ * ν parent := by
        gcongr
        exact measure_mono hsub₁
      _ = 1 := ENNReal.inv_mul_cancel hzero (measure_ne_top ν parent)

theorem acceptedWord_measure (ν : Measure α) [IsProbabilityMeasure ν]
    {parent hit₀ hit₁ : Set α} (hparent : MeasurableSet parent)
    (hhit₀ : MeasurableSet hit₀) (hhit₁ : MeasurableSet hit₁)
    (hsub₀ : hit₀ ⊆ parent) (hsub₁ : hit₁ ⊆ parent)
    (hdisj : Disjoint hit₀ hit₁) (hunion : hit₀ ∪ hit₁ = parent)
    (hpositive : ν parent ≠ 0) (bits : List Bool) :
    let sampler := protocol parent hit₀ hit₁ hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj
    WalkRestart.law ν (sampler.acceptedWordEvent bits ()) =
      successMass ν parent hit₁ ^ bits.count true *
        (1 - successMass ν parent hit₁) ^ bits.count false := by
  dsimp only
  exact StoppedBitProtocol.acceptedWordEvent_bernoulli ν _ _
    (fun bit state _ => by
      cases state
      exact oneStepMass_bernoulli ν hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj
        hunion hpositive bit) bits () trivial

theorem terminates_ae (ν : Measure α) [IsProbabilityMeasure ν]
    {parent hit₀ hit₁ : Set α} (hparent : MeasurableSet parent)
    (hhit₀ : MeasurableSet hit₀) (hhit₁ : MeasurableSet hit₁)
    (hsub₀ : hit₀ ⊆ parent) (hsub₁ : hit₁ ⊆ parent)
    (hdisj : Disjoint hit₀ hit₁) (hunion : hit₀ ∪ hit₁ = parent)
    (hpositive : ν parent ≠ 0) :
    let sampler := protocol parent hit₀ hit₁ hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj
    ∀ᵐ path ∂WalkRestart.law ν, path ∈ sampler.terminationEvent () := by
  dsimp only
  exact StoppedBitProtocol.termination_ae ν _ ()
    (oneStepMass_add ν hparent hhit₀ hhit₁ hsub₀ hsub₁ hdisj hunion hpositive)

end FirstHit
end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.FirstHit.cylinder_measure
#print axioms ReverseHierarchicalEntropy.FirstHit.oneStepMass_bernoulli
#print axioms ReverseHierarchicalEntropy.FirstHit.expectedDuration_eq_inv
#print axioms ReverseHierarchicalEntropy.FirstHit.acceptedWord_measure
#print axioms ReverseHierarchicalEntropy.FirstHit.terminates_ae

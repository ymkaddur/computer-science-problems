import FiniteOrdinaryClock

/-! UNVERIFIED candidate. Finite nonnegative event inclusion, for the
fixed-event step in the rational-to-real density argument. No continuity
or rational density theorem is asserted by this module. -/
namespace ReverseHierarchicalEntropy.FiniteEventMonotonicity

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock

theorem indicator_le_of_imp {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (small large : α → Bool)
    (himp : ∀ x, small x = true → large x = true) (x : α) :
    O.le (indicator A small x) (indicator A large x) := by
  cases hs : small x <;> cases hl : large x
  · simpa [indicator, hs, hl] using O.refl A.zero
  · simpa [indicator, hs, hl] using O.zero_le_one
  · have hh := himp x hs
    rw [hl] at hh
    cases hh
  · simpa [indicator, hs, hl] using O.refl A.one

theorem eventMass_mono {W α : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (law : FiniteLaw A α) (hw : Nonnegative O law)
    (small large : α → Bool)
    (himp : ∀ x, small x = true → large x = true) :
    O.le (expectation A law (indicator A small))
      (expectation A law (indicator A large)) := by
  apply expectation_mono_on_support O law (fun _ => True)
    (by intro x hx; exact Or.inr trivial) hw
  intro x _
  exact indicator_le_of_imp O small large himp x

end ReverseHierarchicalEntropy.FiniteEventMonotonicity

#print axioms ReverseHierarchicalEntropy.FiniteEventMonotonicity.indicator_le_of_imp
#print axioms ReverseHierarchicalEntropy.FiniteEventMonotonicity.eventMass_mono

import Init
import Scientific.Inference.FinitePacketRatAbsCore

/-!
# Pointwise asymptotic-contract core for CSP-0028

For bounded real sequences, `limsup u ≤ δ` is equivalent to saying that for
every positive slack `ζ`, all sufficiently late terms are at most `δ + ζ`.
The companion real/topological source records that Mathlib formulation.  This
Mathlib-free module verifies the exact quantifier manipulations consumed by the
lower proof and by the attributed uniform upper-risk theorem.

No uniform cutoff over a family is inferred from a pointwise contract.
-/

namespace Scientific.Inference.CSP0028AsymptoticContractCore

open Scientific.Inference.FinitePacketRatAbsCore

/-- Eventual upper-bound characterization of a pointwise limsup contract. -/
def UpperAsymptoticContract (u : Nat → Rat) (δ : Rat) : Prop :=
  ∀ ζ : Rat, 0 < ζ → ∃ T : Nat, ∀ t : Nat, T ≤ t → u t ≤ δ + ζ

/-- Pointwise contract over a family of laws.  The cutoff may depend on the
law, exactly as in the original CSP-0028 lower hypothesis. -/
def FamilyUpperAsymptoticContract {Law : Type}
    (risk : Law → Nat → Rat) (δ : Rat) : Prop :=
  ∀ law, UpperAsymptoticContract (risk law) δ

/-- A genuinely uniform eventual assertion, used only by the stronger C5 upper
construction. -/
def UniformEventuallyAtMost {Law : Type}
    (risk : Law → Nat → Rat) (δ : Rat) : Prop :=
  ∃ T : Nat, ∀ law t, T ≤ t → risk law t ≤ δ

theorem cutoff_of_upper_contract
    (u : Nat → Rat) (δ ζ : Rat)
    (h : UpperAsymptoticContract u δ) (hζ : 0 < ζ) :
    ∃ T : Nat, ∀ t : Nat, T ≤ t → u t ≤ δ + ζ := by
  exact h ζ hζ

/-- Convert an eventual failure upper bound into the null success lower bound. -/
theorem success_cutoff_of_failure_contract
    (success : Nat → Rat) (δ ζ : Rat)
    (h : UpperAsymptoticContract (fun t => 1 - success t) δ)
    (hζ : 0 < ζ) :
    ∃ T : Nat, ∀ t : Nat, T ≤ t → 1 - δ - ζ ≤ success t := by
  obtain ⟨T, hT⟩ := h ζ hζ
  refine ⟨T, ?_⟩
  intro t ht
  have hfail := hT t ht
  have hneg : -(δ + ζ) ≤ -(1 - success t) := Rat.neg_le_neg hfail
  have hadd : 1 + -(δ + ζ) ≤ 1 + -(1 - success t) :=
    rat_add_le_add_left hneg
  simpa [Rat.sub_eq_add_neg, Rat.neg_add, Rat.add_assoc, Rat.add_comm,
    Rat.add_left_comm, Rat.add_neg_cancel, Rat.add_zero] using hadd

/-- Obtain the two independent cutoffs used by the lower contradiction. -/
theorem opposite_fixed_law_cutoffs
    (nullSuccess altSuccess : Nat → Rat) (δ ζ : Rat)
    (hnull : UpperAsymptoticContract (fun t => 1 - nullSuccess t) δ)
    (halt : UpperAsymptoticContract altSuccess δ)
    (hζ : 0 < ζ) :
    ∃ T0 T1 : Nat,
      (∀ t : Nat, T0 ≤ t → 1 - δ - ζ ≤ nullSuccess t) ∧
      (∀ t : Nat, T1 ≤ t → altSuccess t ≤ δ + ζ) := by
  obtain ⟨T0, hT0⟩ := success_cutoff_of_failure_contract
    nullSuccess δ ζ hnull hζ
  obtain ⟨T1, hT1⟩ := halt ζ hζ
  exact ⟨T0, T1, hT0, hT1⟩

/-- A uniform eventual theorem is stronger than the pointwise asymptotic
contract.  The same threshold works for every law, but the conclusion is kept
in the original pointwise form. -/
theorem family_contract_of_uniform_eventual
    {Law : Type} (risk : Law → Nat → Rat) (δ : Rat)
    (h : UniformEventuallyAtMost risk δ) :
    FamilyUpperAsymptoticContract risk δ := by
  obtain ⟨T, hT⟩ := h
  intro law ζ hζ
  refine ⟨T, ?_⟩
  intro t ht
  exact Rat.le_trans (hT law t ht)
    (rat_le_add_right δ ζ (Rat.le_of_lt hζ))

end Scientific.Inference.CSP0028AsymptoticContractCore

#print axioms Scientific.Inference.CSP0028AsymptoticContractCore.cutoff_of_upper_contract
#print axioms Scientific.Inference.CSP0028AsymptoticContractCore.success_cutoff_of_failure_contract
#print axioms Scientific.Inference.CSP0028AsymptoticContractCore.opposite_fixed_law_cutoffs
#print axioms Scientific.Inference.CSP0028AsymptoticContractCore.family_contract_of_uniform_eventual

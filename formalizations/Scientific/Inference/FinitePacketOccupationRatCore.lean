import Init
import Scientific.Inference.FinitePacketRatAbsCore

/-!
# Finite rational occupation and transient residual core

This module isolates the finite mass-balance argument behind the
occupation certificate. It uses explicit lists and Lean's core Rat;
there is no Fintype, Finset, matrix library, or Mathlib import.

The theorem is conditional on an already formed nonnegative subinvariant
row and a positive support path to a positive leak. Formation of that row
for the actual real-valued machine and the principal CSP-0028 theorem are
separate obligations.
-/

namespace Scientific.Inference.FinitePacketOccupationRatCore

open Scientific.Inference.FinitePacketListSumCore
open Scientific.Inference.FinitePacketRatCore
open Scientific.Inference.FinitePacketRatAbsCore

universe u

def rowStep {S : Type u} (states : List S)
    (Q : S → S → Rat) (d : S → Rat) (j : S) : Rat :=
  sumList states (fun i => d i * Q i j)

theorem sumList_congr {S : Type u} (states : List S)
    (f g : S → Rat) (h : ∀ i, i ∈ states → f i = g i) :
    sumList states f = sumList states g := by
  induction states with
  | nil => rfl
  | cons a states ih =>
      change f a + sumList states f = g a + sumList states g
      rw [h a (by simp)]
      exact congrArg (fun z => g a + z) (ih (fun i hi => h i (by simp [hi])))

theorem sumList_mono {S : Type u} (states : List S)
    (f g : S → Rat) (h : ∀ i, i ∈ states → f i ≤ g i) :
    sumList states f ≤ sumList states g := by
  induction states with
  | nil => exact Rat.le_refl
  | cons a states ih =>
      change f a + sumList states f ≤ g a + sumList states g
      exact Rat.le_trans
        (rat_add_le_add_right (h a (by simp)))
        (rat_add_le_add_left (ih (fun i hi => h i (by simp [hi]))))

theorem sumList_sub {S : Type u} (states : List S)
    (f g : S → Rat) :
    sumList states (fun i => f i - g i) =
      sumList states f - sumList states g := by
  have hneg : sumList states (fun i => -g i) = -sumList states g := by
    induction states with
    | nil => simp [sumList]
    | cons a states ih =>
        change -g a + sumList states (fun i => -g i) =
          -(g a + sumList states g)
        rw [ih]
        exact (Rat.neg_add).symm
  simp only [Rat.sub_eq_add_neg]
  rw [sumList_add, hneg]

theorem rat_sub_neg_flip (a b : Rat) : 0 - (a - b) = b - a := by
  simp [Rat.sub_eq_add_neg, Rat.neg_add, Rat.add_comm]
  exact Rat.add_zero _

theorem rowStep_mass_identity {S : Type u} (states : List S)
    (Q : S → S → Rat) (d : S → Rat) :
    sumList states (fun j => rowStep states Q d j) =
      sumList states (fun i => d i * sumList states (fun j => Q i j)) := by
  calc
    sumList states (fun j => rowStep states Q d j) =
        sumList states (fun j => sumList states (fun i => d i * Q i j)) := rfl
    _ = sumList states (fun i => sumList states (fun j => d i * Q i j)) :=
      rat_finite_double_sum_commute states states (fun j i => d i * Q i j)
    _ = sumList states (fun i => d i * sumList states (fun j => Q i j)) :=
      sumList_congr states _ _ (fun i hi =>
        (sumList_mul_left states (d i) (fun j => Q i j)))

theorem rowSum_le_one {S : Type u} (states : List S)
    (Q : S → S → Rat) (leak : S → Rat)
    (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, sumList states (fun j => Q i j) + leak i = 1) :
    ∀ i, sumList states (fun j => Q i j) ≤ 1 := by
  intro i
  calc
    sumList states (fun j => Q i j) ≤
        sumList states (fun j => Q i j) + leak i :=
      rat_le_add_right _ _ (hl i)
    _ = 1 := hrows i

theorem rowMass_le_total {S : Type u} (states : List S)
    (Q : S → S → Rat) (leak d : S → Rat)
    (hd : ∀ i, i ∈ states → 0 ≤ d i)
    (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, sumList states (fun j => Q i j) + leak i = 1) :
    sumList states (fun i => d i * sumList states (fun j => Q i j)) ≤
      sumList states d := by
  apply sumList_mono
  intro i hi
  calc
    d i * sumList states (fun j => Q i j) ≤
        d i * leak i + d i * sumList states (fun j => Q i j) :=
      rat_le_add_left _ _ (Rat.mul_nonneg (hd i hi) (hl i))
    _ = d i := by
      rw [← Rat.mul_add, Rat.add_comm (leak i)]
      rw [hrows i, Rat.mul_one]

theorem subinvariant_is_invariant {S : Type u} (states : List S)
    (Q : S → S → Rat) (leak d : S → Rat)
    (hd : ∀ i, i ∈ states → 0 ≤ d i)
    (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, sumList states (fun j => Q i j) + leak i = 1)
    (hsub : ∀ j, j ∈ states → d j ≤ rowStep states Q d j) :
    ∀ j, j ∈ states → d j = rowStep states Q d j := by
  have hmass := rowStep_mass_identity states Q d
  have hupper := rowMass_le_total states Q leak d hd hl hrows
  have htotal : sumList states (fun j => rowStep states Q d j) ≤
      sumList states d := by
    rw [hmass]
    exact hupper
  have hdiff_nonneg : ∀ j, j ∈ states →
      0 ≤ rowStep states Q d j - d j := by
    intro j hj
    exact (Rat.le_iff_sub_nonneg (d j) (rowStep states Q d j)).1 (hsub j hj)
  have hdiff_sum : sumList states (fun j => rowStep states Q d j - d j) ≤ 0 := by
    have hnonneg : 0 ≤ sumList states d -
        sumList states (fun j => rowStep states Q d j) :=
      (Rat.le_iff_sub_nonneg
        (sumList states (fun j => rowStep states Q d j)) (sumList states d)).1 htotal
    rw [sumList_sub]
    apply (Rat.le_iff_sub_nonneg
      (sumList states (fun j => rowStep states Q d j) - sumList states d) 0).2
    rw [rat_sub_neg_flip]
    exact hnonneg
  intro j hj
  have hsingle : rowStep states Q d j - d j ≤
      sumList states (fun k => rowStep states Q d k - d k) :=
    sumList_single_le states (fun k => rowStep states Q d k - d k) hj hdiff_nonneg
  have hzero : rowStep states Q d j - d j = 0 :=
    Rat.le_antisymm (Rat.le_trans hsingle hdiff_sum) (hdiff_nonneg j hj)
  have hreverse : 0 ≤ d j - rowStep states Q d j := by
    rw [← rat_sub_neg_flip, hzero]
    have h0 : (0 : Rat) ≤ 0 := Rat.le_refl
    have h00 : 0 ≤ (0 : Rat) + 0 := Rat.add_nonneg h0 h0
    simpa [Rat.sub_eq_add_neg] using h00
  have hle : rowStep states Q d j ≤ d j :=
    (Rat.le_iff_sub_nonneg (rowStep states Q d j) (d j)).2 hreverse
  exact (Rat.le_antisymm hle (hsub j hj)).symm

inductive PositivePath {S : Type u} (Q : S → S → Rat) : S → S → Prop
  | refl (a : S) : PositivePath Q a a
  | tail {a b c : S} : PositivePath Q a b → 0 < Q b c →
      PositivePath Q a c

theorem positive_rowStep {S : Type u} (states : List S)
    (Q : S → S → Rat) (d : S → Rat)
    (hd : ∀ i, i ∈ states → 0 ≤ d i)
    (hQ : ∀ i j, 0 ≤ Q i j)
    {i j : S} (hi : i ∈ states) (hdi : 0 < d i) (hij : 0 < Q i j) :
    0 < rowStep states Q d j := by
  have hterm : 0 < d i * Q i j := Rat.mul_pos hdi hij
  have hle : d i * Q i j ≤ rowStep states Q d j :=
    sumList_single_le states (fun k => d k * Q k j) hi
      (fun k hk => Rat.mul_nonneg (hd k hk) (hQ k j))
  have htermParts := (Rat.lt_iff_le_and_ne).1 hterm
  have hne : 0 ≠ rowStep states Q d j := by
    intro hz
    have hle0 : d i * Q i j ≤ 0 := by simpa [hz] using hle
    have heq : d i * Q i j = 0 := Rat.le_antisymm hle0 htermParts.1
    exact htermParts.2 heq.symm
  exact (Rat.lt_iff_le_and_ne).2 ⟨Rat.le_trans htermParts.1 hle, hne⟩

theorem positive_along_path {S : Type u} (states : List S)
    (Q : S → S → Rat) (d : S → Rat)
    (hd : ∀ i, i ∈ states → 0 ≤ d i)
    (hQ : ∀ i j, 0 ≤ Q i j)
    (hinv : ∀ j, j ∈ states → d j = rowStep states Q d j)
    (hcover : ∀ k, k ∈ states)
    {i j : S} (hp : PositivePath Q i j)
    (hdi : 0 < d i) : 0 < d j := by
  induction hp with
  | refl => exact hdi
  | tail hp hEdge ih =>
      have hprev : 0 < d _ := ih
      rw [hinv _ (hcover _)]
      exact positive_rowStep states Q d hd hQ (hcover _) hprev hEdge

theorem no_nonzero_subinvariant_with_positive_leak {S : Type u}
    (states : List S) (Q : S → S → Rat) (leak d : S → Rat)
    (hcover : ∀ i, i ∈ states)
    (hd : ∀ i, i ∈ states → 0 ≤ d i)
    (hQ : ∀ i j, 0 ≤ Q i j)
    (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, sumList states (fun j => Q i j) + leak i = 1)
    (hsub : ∀ j, j ∈ states → d j ≤ rowStep states Q d j)
    (hpath : ∀ i, i ∈ states → ∃ j, j ∈ states ∧
      PositivePath Q i j ∧ 0 < leak j) :
    ∀ i, i ∈ states → d i = 0 := by
  have hinv := subinvariant_is_invariant states Q leak d hd hl hrows hsub
  have hmass := rowStep_mass_identity states Q d
  have htotal : sumList states d =
      sumList states (fun i => d i * sumList states (fun j => Q i j)) := by
    calc
      sumList states d =
          sumList states (fun j => rowStep states Q d j) := by
            apply sumList_congr
            intro j hj
            exact hinv j hj
      _ = _ := hmass
  have hdecomp : sumList states d =
      sumList states (fun i => d i * sumList states (fun j => Q i j)) +
      sumList states (fun i => d i * leak i) := by
    calc
      sumList states d =
          sumList states (fun i => d i * (sumList states (fun j => Q i j) + leak i)) := by
            apply sumList_congr
            intro i hi
            rw [hrows i, Rat.mul_one]
      _ = sumList states (fun i =>
          d i * sumList states (fun j => Q i j) + d i * leak i) :=
        sumList_congr states _ _ (fun i hi => Rat.mul_add (d i) _ _)
      _ = _ := sumList_add states
        (fun i => d i * sumList states (fun j => Q i j))
        (fun i => d i * leak i)
  have hleak_zero : sumList states (fun i => d i * leak i) = 0 := by
    have hsum :
        sumList states (fun i => d i * sumList states (fun j => Q i j)) +
          sumList states (fun i => d i * leak i) =
        sumList states (fun i => d i * sumList states (fun j => Q i j)) + 0 := by
      calc
        _ = sumList states d := hdecomp.symm
        _ = _ := by rw [htotal, Rat.add_zero]
    exact Rat.add_left_cancel _ hsum
  intro i hi
  by_cases hzero : d i = 0
  · exact hzero
  · have hdi : 0 < d i := (Rat.lt_iff_le_and_ne).2 ⟨hd i hi, Ne.symm hzero⟩
    obtain ⟨j, hj, hp, hleak⟩ := hpath i hi
    have hdj := positive_along_path states Q d hd hQ hinv hcover hp hdi
    have hprod : 0 < d j * leak j := Rat.mul_pos hdj hleak
    have hsingle : d j * leak j ≤ sumList states (fun k => d k * leak k) :=
      sumList_single_le states (fun k => d k * leak k) hj
        (fun k hk => Rat.mul_nonneg (hd k hk) (hl k))
    rw [hleak_zero] at hsingle
    have hprodParts := (Rat.lt_iff_le_and_ne).1 hprod
    have hprodZero : d j * leak j = 0 := Rat.le_antisymm hsingle hprodParts.1
    exact False.elim (hprodParts.2 hprodZero.symm)

#print axioms Scientific.Inference.FinitePacketOccupationRatCore.subinvariant_is_invariant
#print axioms Scientific.Inference.FinitePacketOccupationRatCore.no_nonzero_subinvariant_with_positive_leak

end Scientific.Inference.FinitePacketOccupationRatCore

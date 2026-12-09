-- SPDX-License-Identifier: Apache-2.0

import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.GCongr

/-!
# Stopped iid cylinder factorization

This file is an attributed extraction of the `WalkRestart` product-law core
from the Lean proof by `@evstki` in:

* repository `evstki/open-math-agents`;
* source commit `877a3bd56d78df4b7b5c8e6e9e1d77e56ddcb8b0`;
* merged pull request `lefttosolve2/open-math-agents#124046`;
* merged commit `47a61265356528ed8727b7b95085f04e892678a0`;
* source file
  `proofs/Erdos1164.erdos_1164.variants.dembo_peres_rosen_zeitouni.lean`;
* source blob `f867996c8094d9eeed12f0451e6e3c20b71ae4e0`.

The upstream repository is distributed under Apache License 2.0.  Copyright
remains with the upstream contributors.  The definitions and theorem bodies
below are retained in their upstream namespace and wording.  This derivative
file adds the attribution header and extracts only the stopped-product-law
section; unrelated source material is omitted.  LeftToSolve checked the source
proof in its original project.  This local extraction is not claimed to have
completed kernel elaboration in the laboratory's bounded environment.
-/

namespace WalkRestart
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal
noncomputable section
variable {α : Type*} [MeasurableSpace α] (ν : Measure α) [IsProbabilityMeasure ν]
abbrev law := Measure.infinitePi (fun _ : ℕ => ν)

def past (m : ℕ) (w : ℕ → α) (i : Fin m) := w i
def future (m : ℕ) (w : ℕ → α) (i : ℕ) := w (m+i)

private lemma independent (m : ℕ) : IndepFun (past (α := α) m) (future m) (law ν) := by
  let coordSpace (i : ℕ) := MeasurableSpace.comap (fun w : ℕ → α => w i) inferInstance
  have hle (i : ℕ) : coordSpace i ≤ (inferInstance : MeasurableSpace (ℕ → α)) := (measurable_pi_apply i).comap_le
  have hi : iIndep coordSpace (law ν) :=
    iIndepFun_infinitePi (P := fun _ : ℕ => ν) (X := fun _ x => x) (fun _ => measurable_id)
  have disj : Disjoint (Iio m) (Ici m) := Set.Iio_disjoint_Ici le_rfl
  have h := indep_iSup_of_disjoint hle hi disj
  apply indep_of_indep_of_le h
  · simp only [MeasurableSpace.pi, MeasurableSpace.comap_iSup, MeasurableSpace.comap_comp]
    apply iSup_le
    intro i
    exact le_iSup_of_le i.val (le_iSup_of_le i.isLt le_rfl)
  · simp only [MeasurableSpace.pi, MeasurableSpace.comap_iSup, MeasurableSpace.comap_comp]
    apply iSup_le
    intro i
    exact le_iSup_of_le (m+i) (le_iSup_of_le (Nat.le_add_right m i) le_rfl)

private lemma tail_law (m : ℕ) : (law ν).map (future (α := α) m) = law ν := by
  exact Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : ℕ => ν) (f := fun i => m+i)
    (fun _ _ h => Nat.add_left_cancel h)

/-- An event decided by the prefix is independent of the path restarted
after that prefix, and the restarted path has the original product law. -/
theorem after_prefix (m : ℕ) (A : Set (Fin m → α)) (B : Set (ℕ → α))
    (ha : MeasurableSet A) (hb : MeasurableSet B) :
    law ν (past m ⁻¹' A ∩ future m ⁻¹' B) = law ν (past m ⁻¹' A) * law ν B := by
  rw [(independent ν m).measure_inter_preimage_eq_mul A B ha hb]
  congr 1
  calc
    _ = ((law ν).map (future m)) B := (Measure.map_apply (by unfold future; fun_prop) hb).symm
    _ = _ := congrArg (fun ρ : Measure (ℕ → α) => ρ B) (tail_law ν m)

/-- A countable partition by stopping time and recorded state. On each piece
the restart law is the original one, even if its target depends on the state. -/
theorem after_stopping {ι : Type*} [Countable ι] (time : ι → ℕ)
    (A : (i : ι) → Set (Fin (time i) → α)) (B : ι → Set (ℕ → α))
    (hA : ∀ i, MeasurableSet (A i)) (hB : ∀ i, MeasurableSet (B i))
    (hd : Pairwise (fun i j => Disjoint (past (time i) ⁻¹' A i) (past (time j) ⁻¹' A j))) :
    law ν (⋃ i, past (time i) ⁻¹' A i ∩ future (time i) ⁻¹' B i) =
      ∑' i, law ν (past (time i) ⁻¹' A i) * law ν (B i) := by
  rw [measure_iUnion]
  · exact tsum_congr (fun i => after_prefix ν _ _ _ (hA i) (hB i))
  · exact fun i j h => (hd h).mono inter_subset_left inter_subset_left
  · intro i
    exact ((hA i).preimage (by unfold past; fun_prop)).inter
      ((hB i).preimage (by unfold future; fun_prop))

/-- A probability after a stopping history is bounded by the total history
mass times uniform bounds for the restarted event. -/
theorem after_stopping_bounds {ι : Type*} [Countable ι] (time : ι → ℕ)
    (A : (i : ι) → Set (Fin (time i) → α)) (B : ι → Set (ℕ → α))
    (hA : ∀ i, MeasurableSet (A i)) (hB : ∀ i, MeasurableSet (B i))
    (hd : Pairwise (fun i j => Disjoint (past (time i) ⁻¹' A i) (past (time j) ⁻¹' A j)))
    (p q : ℝ≥0∞) (hv : ∀ i, A i ≠ ∅ → p ≤ law ν (B i) ∧ law ν (B i) ≤ q) :
    let sum := ∑' i, law ν (past (time i) ⁻¹' A i)
    let event := ⋃ i, past (time i) ⁻¹' A i ∩ future (time i) ⁻¹' B i
    sum*p ≤ law ν event ∧ law ν event ≤ sum*q := by
  classical
  dsimp only
  rw [after_stopping ν _ _ _ hA hB hd, ← ENNReal.tsum_mul_right, ← ENNReal.tsum_mul_right]
  have bounds (i : ι) : law ν (past (time i) ⁻¹' A i) * p ≤ law ν (past (time i) ⁻¹' A i) * law ν (B i) ∧
      law ν (past (time i) ⁻¹' A i) * law ν (B i) ≤ law ν (past (time i) ⁻¹' A i) * q := by
    by_cases h : A i = ∅
    · simp [h]
    · exact ⟨by gcongr; exact (hv i h).1, by gcongr; exact (hv i h).2⟩
  exact ⟨ENNReal.tsum_le_tsum fun i => (bounds i).1, ENNReal.tsum_le_tsum fun i => (bounds i).2⟩

/-- Uniform conditional bounds may be multiplied over any number of excursions,
even when their successive starting states and durations depend on the past.
The history label fixes the stopping time and the state for the next excursion. -/
theorem count_bounds {ι σ : Type*} [Countable ι] (valid : σ → Prop)
    (time : σ → ι → ℕ) (next : σ → ι → σ)
    (A : (z : σ) → (i : ι) → Set (Fin (time z i) → α))
    (hA : ∀ z i, MeasurableSet (A z i))
    (disj : ∀ z, Pairwise (fun i j => Disjoint
      (past (time z i) ⁻¹' A z i) (past (time z j) ⁻¹' A z j)))
    (E : ℕ → σ → Set (ℕ → α)) (hE : ∀ k z, MeasurableSet (E k z))
    (base : ∀ z, E 0 z = univ)
    (step : ∀ k z, E (k+1) z = ⋃ i,
      past (time z i) ⁻¹' A z i ∩ future (time z i) ⁻¹' E k (next z i))
    (preserves : ∀ z i, valid z → A z i ≠ ∅ → valid (next z i))
    (p q : ℝ≥0∞)
    (one : ∀ z, valid z →
      p ≤ ∑' i, law ν (past (time z i) ⁻¹' A z i) ∧
      (∑' i, law ν (past (time z i) ⁻¹' A z i)) ≤ q)
    (k : ℕ) (z : σ) (hz : valid z) :
    p^k ≤ law ν (E k z) ∧ law ν (E k z) ≤ q^k := by
  classical
  induction k generalizing z with
  | zero => simp [base, measure_univ]
  | succ k ih =>
    rw [step]
    have h := after_stopping_bounds ν (time z) (A z) (fun i => E k (next z i))
      (hA z) (fun i => hE k (next z i)) (disj z) (p^k) (q^k) (fun i hi => ih _ (preserves _ _ hz hi))
    obtain ⟨hl,hu⟩ := one z hz
    rw [pow_succ', pow_succ']
    exact ⟨le_trans (by gcongr) h.1, le_trans h.2 (by gcongr)⟩

end
end WalkRestart

namespace MarkedRestart
open MeasureTheory Set WalkRestart
open scoped ENNReal
noncomputable section

/-- Each finite history records a mark, its duration, and the next state. -/
structure Kernel (α σ ι : Type*) [MeasurableSpace α] where
  time : Bool → σ → ι → ℕ
  next : Bool → σ → ι → σ
  label : (b : Bool) → (z : σ) → (i : ι) → Set (Fin (time b z i) → α)
  meas : ∀ b z i, MeasurableSet (label b z i)
  disj : ∀ z, Pairwise (fun h j : Bool × ι =>
    Disjoint (past (time h.1 z h.2) ⁻¹' label h.1 z h.2)
      (past (time j.1 z j.2) ⁻¹' label j.1 z j.2))

variable {α σ ι : Type*} [MeasurableSpace α] [Countable ι]
    (K : Kernel α σ ι)
variable (ν : Measure α) [IsProbabilityMeasure ν]

def trace : (n : ℕ) → (Fin n → Bool) → σ → Set (ℕ → α)
  | 0, _, _ => univ
  | n + 1, bits, z => ⋃ i : ι,
      past (K.time (bits 0) z i) ⁻¹' K.label (bits 0) z i ∩
        future (K.time (bits 0) z i) ⁻¹'
          trace n (fun j => bits j.succ) (K.next (bits 0) z i)

lemma measurable_trace (n : ℕ) (bits : Fin n → Bool) (z : σ) :
    MeasurableSet (trace K n bits z) := by
  induction n generalizing z with
  | zero => exact MeasurableSet.univ
  | succ n ih =>
    refine MeasurableSet.iUnion fun i => MeasurableSet.inter ?_ ?_
    · exact (K.meas _ _ _).preimage (by unfold past; fun_prop)
    · exact (ih _ _).preimage (by unfold future; fun_prop)

def mass (b : Bool) (z : σ) :=
  ∑' i : ι, law ν (past (K.time b z i) ⁻¹' K.label b z i)

end
end MarkedRestart

import Init
import Scientific.Inference.FinitePacketRatPathMinorization

/-!
# Rational finite-machine mixture and lazy domination semantics

This module verifies the finite algebra connecting symbol-conditioned kernels
to the averaged kernel used by an iid finite-state machine.  It proves row
stochasticity, support preservation under a strictly positive input law,
entrywise domination on a protected affine segment, and the scalar lazy-edge
lower bounds consumed by path minorization.

The statements use explicit finite lists and Lean's core rational field.  They
are the rational audit of the corresponding real identities; they do not
define Shannon entropy or claim the complete CSP-0028 theorem.
-/

namespace Scientific.Inference.FinitePacketRatMachineSemantics

open Scientific.Inference.FiniteReachability
open Scientific.Inference.FinitePacketListSumCore
open Scientific.Inference.FinitePacketRatAbsCore
open Scientific.Inference.FinitePacketOccupationRatCore
open Scientific.Inference.FinitePacketRatPoissonDoeblin

universe u v

def mixedKernel {A : Type u} {S : Type v} (inputs : List A)
    (p : A → Rat) (K : A → S → S → Rat) (i j : S) : Rat :=
  sumList inputs (fun a => p a * K a i j)

def mixedLeak {A : Type u} {S : Type v} (inputs : List A)
    (p : A → Rat) (leak : A → S → Rat) (i : S) : Rat :=
  sumList inputs (fun a => p a * leak a i)

theorem sumList_pos_of_member {X : Type u} (xs : List X)
    (f : X → Rat) {a : X} (ha : a ∈ xs)
    (hf : ∀ x, x ∈ xs → 0 ≤ f x) (hfa : 0 < f a) :
    0 < sumList xs f := by
  have hle := sumList_single_le xs f ha hf
  have hnonneg := sumList_nonneg xs f hf
  have hne : sumList xs f ≠ 0 := by
    intro hz
    rw [hz] at hle
    exact (Rat.not_le.mpr hfa) hle
  exact Rat.lt_of_le_of_ne hnonneg (Ne.symm hne)

theorem exists_pos_of_sumList_pos {X : Type u} (xs : List X)
    (f : X → Rat) (hf : ∀ x, x ∈ xs → 0 ≤ f x)
    (hsum : 0 < sumList xs f) :
    ∃ a, a ∈ xs ∧ 0 < f a := by
  induction xs with
  | nil =>
      simp [sumList] at hsum
  | cons a xs ih =>
      by_cases ha : 0 < f a
      · exact ⟨a, by simp, ha⟩
      · have hle : f a ≤ 0 := by
          rcases Rat.le_total (a := f a) (b := (0 : Rat)) with h | h
          · exact h
          · by_cases hz : f a = 0
            · simp [hz]
            · exact False.elim
                (ha (Rat.lt_of_le_of_ne h (Ne.symm hz)))
        have hfa : f a = 0 :=
          Rat.le_antisymm hle (hf a (by simp))
        have htail : 0 < sumList xs f := by
          change 0 < f a + sumList xs f at hsum
          rw [hfa, Rat.zero_add] at hsum
          exact hsum
        obtain ⟨b, hb, hfb⟩ := ih
          (fun x hx => hf x (by simp [hx])) htail
        exact ⟨b, by simp [hb], hfb⟩

theorem mixedKernel_nonneg {A : Type u} {S : Type v}
    (inputs : List A) (p : A → Rat) (K : A → S → S → Rat)
    (hp : ∀ a, a ∈ inputs → 0 ≤ p a)
    (hK : ∀ a i j, 0 ≤ K a i j) :
    ∀ i j, 0 ≤ mixedKernel inputs p K i j := by
  intro i j
  exact sumList_nonneg inputs (fun a => p a * K a i j)
    (fun a ha => Rat.mul_nonneg (hp a ha) (hK a i j))

theorem mixedLeak_nonneg {A : Type u} {S : Type v}
    (inputs : List A) (p : A → Rat) (leak : A → S → Rat)
    (hp : ∀ a, a ∈ inputs → 0 ≤ p a)
    (hleak : ∀ a i, 0 ≤ leak a i) :
    ∀ i, 0 ≤ mixedLeak inputs p leak i := by
  intro i
  exact sumList_nonneg inputs (fun a => p a * leak a i)
    (fun a ha => Rat.mul_nonneg (hp a ha) (hleak a i))

theorem mixedKernel_row_sum {A : Type u} {S : Type v}
    (inputs : List A) (states : List S)
    (p : A → Rat) (K : A → S → S → Rat)
    (hmass : sumList inputs p = 1)
    (hrows : ∀ a i, sumList states (K a i) = 1) :
    ∀ i, sumList states (mixedKernel inputs p K i) = 1 := by
  intro i
  calc
    sumList states (mixedKernel inputs p K i) =
        sumList inputs (fun a =>
          sumList states (fun j => p a * K a i j)) := by
      unfold mixedKernel
      exact finite_double_sum_commute states inputs
        (fun j a => p a * K a i j)
    _ = sumList inputs (fun a =>
          p a * sumList states (K a i)) := by
      apply sumList_congr
      intro a ha
      exact sumList_mul_left states (p a) (K a i)
    _ = sumList inputs p := by
      apply sumList_congr
      intro a ha
      rw [hrows a i, Rat.mul_one]
    _ = 1 := hmass

theorem mixedKernel_support_iff {A : Type u} {S : Type v}
    (inputs : List A) (p : A → Rat) (K : A → S → S → Rat)
    (hp : ∀ a, a ∈ inputs → 0 < p a)
    (hK : ∀ a i j, 0 ≤ K a i j) (i j : S) :
    0 < mixedKernel inputs p K i j ↔
      ∃ a, a ∈ inputs ∧ 0 < K a i j := by
  constructor
  · intro hmix
    obtain ⟨a, ha, hterm⟩ := exists_pos_of_sumList_pos inputs
      (fun a => p a * K a i j)
      (fun a ha => Rat.mul_nonneg (Rat.le_of_lt (hp a ha)) (hK a i j))
      hmix
    have hne : K a i j ≠ 0 := by
      intro hz
      rw [hz, Rat.mul_zero] at hterm
      exact (Rat.lt_irrefl : ¬ (0 : Rat) < 0) hterm
    exact ⟨a, ha, Rat.lt_of_le_of_ne (hK a i j) (Ne.symm hne)⟩
  · rintro ⟨a, ha, hKa⟩
    exact sumList_pos_of_member inputs
      (fun b => p b * K b i j) ha
      (fun b hb => Rat.mul_nonneg (Rat.le_of_lt (hp b hb)) (hK b i j))
      (Rat.mul_pos (hp a ha) hKa)

theorem mixedKernel_dominance {A : Type u} {S : Type v}
    (inputs : List A) (p p0 : A → Rat)
    (K : A → S → S → Rat) (c : Rat)
    (hK : ∀ a i j, 0 ≤ K a i j)
    (hdom : ∀ a, a ∈ inputs → c * p0 a ≤ p a) :
    ∀ i j, c * mixedKernel inputs p0 K i j ≤
      mixedKernel inputs p K i j := by
  intro i j
  calc
    c * mixedKernel inputs p0 K i j =
        sumList inputs (fun a => c * (p0 a * K a i j)) := by
      unfold mixedKernel
      exact (sumList_mul_left inputs c (fun a => p0 a * K a i j)).symm
    _ = sumList inputs (fun a => (c * p0 a) * K a i j) := by
      apply sumList_congr
      intro a ha
      exact (Rat.mul_assoc _ _ _).symm
    _ ≤ sumList inputs (fun a => p a * K a i j) := by
      apply sumList_mono
      intro a ha
      exact Rat.mul_le_mul_of_nonneg_right (hdom a ha) (hK a i j)
    _ = mixedKernel inputs p K i j := rfl

theorem mixedLeak_dominance {A : Type u} {S : Type v}
    (inputs : List A) (p p0 : A → Rat)
    (leak : A → S → Rat) (c : Rat)
    (hleak : ∀ a i, 0 ≤ leak a i)
    (hdom : ∀ a, a ∈ inputs → c * p0 a ≤ p a) :
    ∀ i, c * mixedLeak inputs p0 leak i ≤ mixedLeak inputs p leak i := by
  intro i
  calc
    c * mixedLeak inputs p0 leak i =
        sumList inputs (fun a => c * (p0 a * leak a i)) := by
      unfold mixedLeak
      exact (sumList_mul_left inputs c (fun a => p0 a * leak a i)).symm
    _ = sumList inputs (fun a => (c * p0 a) * leak a i) := by
      apply sumList_congr
      intro a ha
      exact (Rat.mul_assoc _ _ _).symm
    _ ≤ sumList inputs (fun a => p a * leak a i) := by
      apply sumList_mono
      intro a ha
      exact Rat.mul_le_mul_of_nonneg_right (hdom a ha) (hleak a i)
    _ = mixedLeak inputs p leak i := rfl

def lazyKernel {S : Type v} [DecidableEq S]
    (M : S → S → Rat) (i j : S) : Rat :=
  ((if i = j then 1 else 0) + M i j) * (2 : Rat)⁻¹

theorem lazyKernel_nonneg {S : Type v} [DecidableEq S]
    (M : S → S → Rat) (hM : ∀ i j, 0 ≤ M i j) :
    ∀ i j, 0 ≤ lazyKernel M i j := by
  intro i j
  have hinv : 0 ≤ (2 : Rat)⁻¹ :=
    Rat.le_of_lt (Rat.inv_pos.mpr (by decide : (0 : Rat) < 2))
  unfold lazyKernel
  by_cases h : i = j
  · rw [if_pos h]
    exact Rat.mul_nonneg
      (Rat.add_nonneg (Rat.le_of_lt (by decide : (0 : Rat) < 1)) (hM i j)) hinv
  · rw [if_neg h, Rat.zero_add]
    exact Rat.mul_nonneg (hM i j) hinv

theorem lazy_edge_lower {S : Type v} [DecidableEq S]
    (M : S → S → Rat) (i j : S) (x : Rat)
    (hx : x ≤ M i j) :
    x * (2 : Rat)⁻¹ ≤ lazyKernel M i j := by
  have hinv : 0 ≤ (2 : Rat)⁻¹ :=
    Rat.le_of_lt (Rat.inv_pos.mpr (by decide : (0 : Rat) < 2))
  have hdelta : M i j ≤ (if i = j then 1 else 0) + M i j := by
    by_cases h : i = j
    · rw [if_pos h]
      exact rat_le_add_left 1 (M i j)
        (Rat.le_of_lt (by decide : (0 : Rat) < 1))
    · rw [if_neg h, Rat.zero_add]
      exact Rat.le_refl
  exact Rat.mul_le_mul_of_nonneg_right
    (Rat.le_trans hx hdelta) hinv

theorem lazy_self_lower {S : Type v} [DecidableEq S]
    (M : S → S → Rat) (i : S) (x : Rat)
    (hx : x ≤ 1) (hM : 0 ≤ M i i) :
    x * (2 : Rat)⁻¹ ≤ lazyKernel M i i := by
  have hinv : 0 ≤ (2 : Rat)⁻¹ :=
    Rat.le_of_lt (Rat.inv_pos.mpr (by decide : (0 : Rat) < 2))
  have hbase : x ≤ 1 + M i i :=
    Rat.le_trans hx (rat_le_add_right 1 (M i i) hM)
  unfold lazyKernel
  rw [if_pos rfl]
  exact Rat.mul_le_mul_of_nonneg_right hbase hinv

theorem path_to_lazy_minorization {S : Type v} [DecidableEq S]
    (M0 M : S → S → Rat) (c rho : Rat)
    (hc : 0 ≤ c)
    (href : ∀ i j, 0 < M0 i j → rho ≤ M0 i j)
    (hdom : ∀ i j, c * M0 i j ≤ M i j)
    {a b : S} (p : Path (fun i j => 0 < M0 i j) a b) :
    Path (fun i j => (c * rho) * (2 : Rat)⁻¹ ≤ lazyKernel M i j) a b := by
  exact p.map (fun i j hij =>
    lazy_edge_lower M i j (c * rho)
      (Rat.le_trans
        (Rat.mul_le_mul_of_nonneg_left (href i j hij) hc)
        (hdom i j)))

#print axioms Scientific.Inference.FinitePacketRatMachineSemantics.mixedKernel_row_sum
#print axioms Scientific.Inference.FinitePacketRatMachineSemantics.mixedKernel_support_iff
#print axioms Scientific.Inference.FinitePacketRatMachineSemantics.mixedKernel_dominance
#print axioms Scientific.Inference.FinitePacketRatMachineSemantics.path_to_lazy_minorization

end Scientific.Inference.FinitePacketRatMachineSemantics

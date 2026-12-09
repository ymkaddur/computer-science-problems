import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Sparse normalized affine fibers

One exact pivot preserves every supplied feature and normalization while
strictly reducing support. Iteration terminates under a supported
null-direction condition. The positive segment to the endpoint preserves
the feature constraints without using boundary continuity of a reader.

Working formalization; not kernel-checked. The linear-algebra rank-to-
direction lemma and its actual occupation-chart instantiation are separate
obligations. This file does not certify a Markov or entropy theorem.
-/

namespace Scientific.Inference.SparseFiber

open scoped BigOperators

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {I J : Type*} [Fintype I]

noncomputable def positiveSupport (p : I → K) : Finset I := by
  classical
  exact Finset.univ.filter (fun i => 0 < p i)

def feature (A : I → J → K) (p : I → K) (j : J) : K :=
  ∑ i, p i * A i j

def inFiber (A : I → J → K) (b : J → K) (p : I → K) : Prop :=
  (∀ i, 0 ≤ p i) ∧ (∑ i, p i) = 1 ∧ ∀ j, feature A p j = b j

def direction (A : I → J → K) (p d : I → K) : Prop :=
  (∀ i, p i = 0 → d i = 0) ∧ (∑ i, d i) = 0 ∧
    (∀ j, feature A d j = 0) ∧ ∃ i, d i < 0

/-- Take the first disappearing coordinate along a supported kernel
direction. Every feature is preserved and the support strictly shrinks. -/
theorem pivot (A : I → J → K) (b : J → K) (p d : I → K)
    (hp : inFiber A b p) (hd : direction A p d) :
    ∃ q, inFiber A b q ∧ (positiveSupport q).card < (positiveSupport p).card := by
  classical
  rcases hp with ⟨hp, hm, hf⟩
  rcases hd with ⟨hsupp, hsum, hdir, i, hi⟩
  let negs : Finset I := Finset.univ.filter (fun i => d i < 0)
  have hn : negs.Nonempty := ⟨i, by simp [negs, hi]⟩
  obtain ⟨i₀, hi₀, hmin⟩ := Finset.exists_min_image negs
    (fun i => p i / (-d i)) hn
  have hd₀ : d i₀ < 0 := by simpa [negs] using hi₀
  have hp₀ : 0 < p i₀ := by
    by_contra h
    have hz : p i₀ = 0 := le_antisymm (le_of_not_gt h) (hp i₀)
    have hd0 := hsupp i₀ hz
    linarith
  let t := p i₀ / (-d i₀)
  have ht : 0 ≤ t := div_nonneg (hp i₀) (le_of_lt (neg_pos.mpr hd₀))
  let q : I → K := fun i => p i + t * d i
  have hq : ∀ i, 0 ≤ q i := by
    intro i
    by_cases h : d i < 0
    · have hratio : t ≤ p i / (-d i) :=
        hmin i (by simp [negs, h])
      have hprod := (le_div_iff₀ (neg_pos.mpr h)).mp hratio
      dsimp [q]
      linarith
    · exact add_nonneg (hp i) (mul_nonneg ht (le_of_not_gt h))
  have hprod : t * (-d i₀) = p i₀ := by
    dsimp [t]
    field_simp [ne_of_lt hd₀] <;> ring
  have hq₀ : q i₀ = 0 := by
    dsimp [q]
    linarith
  have hm' : (∑ i, q i) = 1 := by
    calc
      _ = (∑ i, p i) + t * (∑ i, d i) := by
        simp only [q, Finset.sum_add_distrib, Finset.mul_sum]
      _ = 1 := by rw [hm, hsum, mul_zero, add_zero]
  have hf' : ∀ j, feature A q j = b j := by
    intro j
    calc
      _ = feature A p j + t * feature A d j := by
        simp only [feature, q, add_mul, Finset.sum_add_distrib,
          mul_assoc, Finset.mul_sum]
      _ = b j := by rw [hf j, hdir j, mul_zero, add_zero]
  have hsub : positiveSupport q ⊆ (positiveSupport p).erase i₀ := by
    intro i hi
    have hqi : 0 < q i := by simpa [positiveSupport] using hi
    have hpi : 0 < p i := by
      by_contra h
      have hz : p i = 0 := le_antisymm (le_of_not_gt h) (hp i)
      have hd0 := hsupp i hz
      have hzero : q i = 0 := by simp [q, hz, hd0]
      linarith
    have hne : i ≠ i₀ := by
      intro he
      subst i
      linarith
    exact Finset.mem_erase.mpr ⟨hne, by simpa [positiveSupport] using hpi⟩
  have hmem : i₀ ∈ positiveSupport p := by simpa [positiveSupport] using hp₀
  exact ⟨q, ⟨hq, hm', hf'⟩,
    lt_of_le_of_lt (Finset.card_le_card hsub) (Finset.card_erase_lt_of_mem hmem)⟩

/-- Termination of affine support elimination. The hypothesis explicitly
exposes the rank-to-null-direction obligation rather than hiding it. -/
theorem sparse_of_directions (A : I → J → K) (b : J → K)
    (k : ℕ) (p : I → K) (hp : inFiber A b p)
    (hdep : ∀ v, inFiber A b v → k < (positiveSupport v).card →
      ∃ d, direction A v d) :
    ∃ q, inFiber A b q ∧ (positiveSupport q).card ≤ k := by
  have aux : ∀ m : ℕ, ∀ v : I → K, inFiber A b v →
      (positiveSupport v).card = m →
      ∃ q, inFiber A b q ∧ (positiveSupport q).card ≤ k := by
    intro m
    induction m using Nat.strong_induction_on with
    | h m ih =>
      intro v hv hcard
      by_cases h : (positiveSupport v).card ≤ k
      · exact ⟨v, hv, h⟩
      · obtain ⟨d, hd⟩ := hdep v hv (lt_of_not_ge h)
        obtain ⟨q, hq, hlt⟩ := pivot A b v d hv hd
        exact ih (positiveSupport q).card (hcard ▸ hlt) q hq rfl
  exact aux (positiveSupport p).card p hp rfl

/-- No assumption about a reader at the sparse boundary is needed to
stay in the strictly positive part of the affine chart. -/
theorem positive_segment (A : I → J → K) (b : J → K) (p q : I → K)
    (hp : inFiber A b p) (hq : inFiber A b q)
    (hpPos : ∀ i, 0 < p i) (u : K) (hu : 0 ≤ u) (hu₁ : u < 1) :
    inFiber A b (fun i => (1 - u) * p i + u * q i) ∧
      ∀ i, 0 < (1 - u) * p i + u * q i := by
  have hpos : ∀ i, 0 < (1 - u) * p i + u * q i := by
    intro i
    exact add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr hu₁) (hpPos i))
      (mul_nonneg hu (hq.1 i))
  refine ⟨⟨fun i => le_of_lt (hpos i), ?_, ?_⟩, hpos⟩
  · calc
      _ = (1 - u) * (∑ i, p i) + u * (∑ i, q i) := by
        simp only [Finset.sum_add_distrib, Finset.mul_sum]
      _ = 1 := by rw [hp.2.1, hq.2.1]; ring
  · intro j
    calc
      _ = (1 - u) * feature A p j + u * feature A q j := by
        simp only [feature, add_mul, mul_assoc, Finset.sum_add_distrib,
          Finset.mul_sum]
      _ = b j := by rw [hp.2.2 j, hq.2.2 j]; ring

end Scientific.Inference.SparseFiber

#print axioms Scientific.Inference.SparseFiber.pivot
#print axioms Scientific.Inference.SparseFiber.sparse_of_directions
#print axioms Scientific.Inference.SparseFiber.positive_segment

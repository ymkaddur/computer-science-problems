import Scientific.Inference.SparseFiber
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
# Feature-count sparsification

The normalization row and the supplied feature rows form augmented columns
in a finite function space. Restriction to the current positive support
gives a linear dependence whenever that support exceeds the number of rows.
The existing sparse-fiber pivot consumes exactly this dependence.

Working formalization; not kernel-checked. This module imports the pinned
Mathlib dimension and linear-dependence infrastructure rather than proving
another rank-nullity or Carathéodory theorem. It does not instantiate the
finite-state graph or the entropy reader.
-/

namespace Scientific.Inference.SparseFiber

open scoped BigOperators

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {I J : Type*} [Fintype I] [Fintype J]

/-- The extra coordinate is normalization, not an additional input symbol. -/
def augmentedColumn (A : I → J → K) (i : I) : Option J → K
  | none => 1
  | some j => A i j

/-- A dependence on the actual positive support supplies the pivot direction.
No distinctness of feature columns or nondegeneracy of the affine fiber is
assumed. -/
theorem exists_direction_of_feature_count (A : I → J → K) (p : I → K)
    (hcard : Fintype.card J + 1 < (positiveSupport p).card) :
    ∃ d, direction A p d := by
  classical
  let s := positiveSupport p
  have hnot : ¬ LinearIndependent K
      (fun i : s => augmentedColumn A (i : I)) := by
    intro hi
    have hdim : Fintype.card s ≤ Module.finrank K (Option J → K) :=
      hi.fintype_card_le_finrank
    have hle : (positiveSupport p).card ≤ Fintype.card J + 1 := by
      simpa only [s, Fintype.card_coe, Module.finrank_pi, Fintype.card_option] using hdim
    exact (not_le_of_gt hcard) hle
  obtain ⟨g, hg, i₀, hi₀⟩ := Fintype.not_linearIndependent_iff.mp hnot
  let d : I → K := fun i => if h : i ∈ s then g ⟨i, h⟩ else 0
  have hsupp : ∀ i, p i = 0 → d i = 0 := by
    intro i hi
    have hn : i ∉ s := by simp [s, positiveSupport, hi]
    simp [d, hn]
  have hsum : (∑ i, d i • augmentedColumn A i) = 0 := by
    calc
      _ = ∑ i ∈ s, d i • augmentedColumn A i := by
        symm
        apply Finset.sum_subset (Finset.subset_univ s)
        intro i _ hi
        simp [d, hi]
      _ = ∑ i : s, g i • augmentedColumn A (i : I) := by
        rw [← Finset.sum_finset_coe]
        apply Finset.sum_congr rfl
        intro i _
        simp [d, i.property]
      _ = 0 := hg
  have hm : (∑ i, d i) = 0 := by
    have h := congrFun hsum (none : Option J)
    simpa [Finset.sum_apply, augmentedColumn] using h
  have hf : ∀ j, feature A d j = 0 := by
    intro j
    have h := congrFun hsum (some j)
    simpa [Finset.sum_apply, feature, augmentedColumn] using h
  have hdi : d (i₀ : I) ≠ 0 := by
    simpa [d, i₀.property] using hi₀
  by_cases hn : d (i₀ : I) < 0
  · exact ⟨d, hsupp, hm, hf, ⟨(i₀ : I), hn⟩⟩
  · have hp : 0 < d (i₀ : I) :=
      lt_of_le_of_ne (le_of_not_gt hn) (Ne.symm hdi)
    refine ⟨fun i => -d i, ?_, ?_, ?_, ⟨(i₀ : I), neg_neg_of_pos hp⟩⟩
    · intro i hi
      simp [hsupp i hi]
    · simp [Finset.sum_neg_distrib, hm]
    · intro j
      change (∑ i, (-d i) * A i j) = 0
      simp only [neg_mul, Finset.sum_neg_distrib]
      simpa [feature] using congrArg Neg.neg (hf j)

/-- Preserve every supplied feature with at most one more positive
coordinate than the number of feature equations. -/
theorem sparse_of_feature_count (A : I → J → K) (b : J → K)
    (p : I → K) (hp : inFiber A b p) :
    ∃ q, inFiber A b q ∧ (positiveSupport q).card ≤ Fintype.card J + 1 := by
  apply sparse_of_directions A b (Fintype.card J + 1) p hp
  intro v _ hv
  exact exists_direction_of_feature_count A v hv

/-- The sparse endpoint may be on the boundary. All mixtures before that
endpoint are strictly positive in the very same affine fiber. -/
theorem sparse_positive_segments_of_feature_count
    (A : I → J → K) (b : J → K) (p : I → K)
    (hp : inFiber A b p) (hpos : ∀ i, 0 < p i) :
    ∃ q, inFiber A b q ∧
      (positiveSupport q).card ≤ Fintype.card J + 1 ∧
      ∀ u : K, 0 ≤ u → u < 1 →
        inFiber A b (fun i => (1 - u) * p i + u * q i) ∧
        ∀ i, 0 < (1 - u) * p i + u * q i := by
  obtain ⟨q, hq, hc⟩ := sparse_of_feature_count A b p hp
  exact ⟨q, hq, hc, fun u hu hu₁ => positive_segment A b p q hp hq hpos u hu hu₁⟩

end Scientific.Inference.SparseFiber

#print axioms Scientific.Inference.SparseFiber.exists_direction_of_feature_count
#print axioms Scientific.Inference.SparseFiber.sparse_of_feature_count
#print axioms Scientific.Inference.SparseFiber.sparse_positive_segments_of_feature_count

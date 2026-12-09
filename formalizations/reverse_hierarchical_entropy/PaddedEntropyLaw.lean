import CompleteReverseHierarchy
import PaddedHierarchyGeometry
import Papers.arxiv_2406_06312.Defs

/-!
# The padded reverse hierarchy equals the BOS Shannon entropy

Real alphabet masses occupy the first `n` leaves of a complete tree of size
`2^(Nat.clog 2 n)`; all remaining leaves have mass zero.  Zero padding changes
neither total mass nor leaf entropy.  The complete-tree chain rule therefore
identifies the sum of reverse-layer targets with the exact BOS
`shannonEntropyBits` functional.
-/

namespace ReverseHierarchicalEntropy

open scoped BigOperators
open Finset InformationTheory Papers.arxiv_2406_06312

noncomputable section

def paddedPMFMass {n : Nat} (input : PMF (Fin n)) (index : Nat) : Real :=
  if h : index < n then (input ⟨index, h⟩).toReal else 0

theorem paddedPMFMass_nonneg {n : Nat} (input : PMF (Fin n)) (index : Nat) :
    0 ≤ paddedPMFMass input index := by
  unfold paddedPMFMass
  split <;> positivity

private theorem intervalSum_padded_eq_sum {n : Nat} (input : PMF (Fin n)) :
    intervalSum (paddedPMFMass input) (paddedAlphabetSize n) 0 =
      ∑ symbol : Fin n, (input symbol).toReal := by
  have hle : n ≤ paddedAlphabetSize n := alphabet_le_padded n
  have hsplit : n + (paddedAlphabetSize n - n) = paddedAlphabetSize n :=
    Nat.add_sub_of_le hle
  have hfirst : intervalSum (paddedPMFMass input) n 0 =
      ∑ symbol : Fin n, (input symbol).toReal := by
    unfold intervalSum
    rw [← Fin.sum_univ_eq_sum_range]
    apply Finset.sum_congr rfl
    intro symbol hsymbol
    simp [paddedPMFMass]
  have htail : intervalSum (paddedPMFMass input)
      (paddedAlphabetSize n - n) n = 0 := by
    unfold intervalSum
    apply Finset.sum_eq_zero
    intro offset hoffset
    simp [paddedPMFMass, Nat.not_lt.mpr (Nat.le_add_right n offset)]
  rw [← hsplit, intervalSum_add, hfirst, htail, add_zero]

theorem padded_rootMass_eq_one {n : Nat} (input : PMF (Fin n)) :
    (completeMassTree (paddedPMFMass input) (hierarchyHeight n) 0).rootMass = 1 := by
  rw [rootMass_completeMassTree, ← paddedAlphabetSize,
    intervalSum_padded_eq_sum, PMF.sum_toReal_eq_one]

private theorem intervalEntropy_padded_eq_sum {n : Nat} (input : PMF (Fin n)) :
    intervalSum (fun index => entropyAtomBits (paddedPMFMass input index))
        (paddedAlphabetSize n) 0 =
      ∑ symbol : Fin n, entropyAtomBits (input symbol).toReal := by
  have hle : n ≤ paddedAlphabetSize n := alphabet_le_padded n
  have hsplit : n + (paddedAlphabetSize n - n) = paddedAlphabetSize n :=
    Nat.add_sub_of_le hle
  have hfirst :
      intervalSum (fun index => entropyAtomBits (paddedPMFMass input index)) n 0 =
        ∑ symbol : Fin n, entropyAtomBits (input symbol).toReal := by
    unfold intervalSum
    rw [← Fin.sum_univ_eq_sum_range]
    apply Finset.sum_congr rfl
    intro symbol hsymbol
    simp [paddedPMFMass]
  have htail :
      intervalSum (fun index => entropyAtomBits (paddedPMFMass input index))
          (paddedAlphabetSize n - n) n = 0 := by
    unfold intervalSum
    apply Finset.sum_eq_zero
    intro offset hoffset
    simp [paddedPMFMass, Nat.not_lt.mpr (Nat.le_add_right n offset),
      entropyAtomBits]
  rw [← hsplit, intervalSum_add, hfirst, htail, add_zero]

theorem padded_leafEntropy_eq_shannon {n : Nat} (input : PMF (Fin n)) :
    (completeMassTree (paddedPMFMass input) (hierarchyHeight n) 0).leafEntropyBits =
      shannonEntropyBits input := by
  rw [leafEntropyBits_completeMassTree, ← paddedAlphabetSize,
    intervalEntropy_padded_eq_sum, shannonEntropyBits_def,
    pmfShannonEntropyReal_def]
  unfold entropyAtomBits
  rw [Finset.sum_div]

/-- End-to-end entropy identity: the exact reverse-layer targets sum to the
BOS target functional for every categorical input law, including zeros. -/
theorem reverseLayerTargets_sum_eq_shannon {n : Nat} (input : PMF (Fin n)) :
    (reverseLayerTargets (paddedPMFMass input) (hierarchyHeight n) 0).sum =
      shannonEntropyBits input := by
  have hchain := complete_entropy_chain_rule (paddedPMFMass input)
    (paddedPMFMass_nonneg input) (hierarchyHeight n) 0
  rw [padded_rootMass_eq_one input, padded_leafEntropy_eq_shannon input] at hchain
  simp [entropyAtomBits] at hchain
  exact hchain.symm

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.padded_rootMass_eq_one
#print axioms ReverseHierarchicalEntropy.padded_leafEntropy_eq_shannon
#print axioms ReverseHierarchicalEntropy.reverseLayerTargets_sum_eq_shannon

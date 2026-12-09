import Mathlib.Data.Nat.Log

/-!
# Exact geometry of the padded reverse binary hierarchy

For an alphabet of size `n > 1`, let `R = Nat.clog 2 n` and pad to `2^R`
leaves.  Reverse layer `r` groups leaves in blocks of size `2^(r+1)` and
therefore has `2^(R-r-1)` binary parents.

The key exact identity is

`parentCount n r * 2^r = 2^(R-1) < n`.

Thus the geometric parent decay used in the state and observation bounds does
not lose an extra factor from padding.
-/

namespace ReverseHierarchicalEntropy

def hierarchyHeight (n : Nat) : Nat := Nat.clog 2 n

def paddedAlphabetSize (n : Nat) : Nat := 2 ^ hierarchyHeight n

theorem alphabet_le_padded (n : Nat) : n ≤ paddedAlphabetSize n := by
  exact Nat.le_pow_clog (by decide : 1 < 2) n

theorem padded_lt_twice_alphabet {n : Nat} (hn : 1 < n) :
    paddedAlphabetSize n < 2 * n := by
  have hheight : 0 < hierarchyHeight n :=
    Nat.clog_pos (by decide : 1 < 2) hn
  have hpred : 2 ^ (hierarchyHeight n - 1) < n :=
    Nat.pow_pred_clog_lt_self (by decide : 1 < 2) hn
  have hsplit : hierarchyHeight n - 1 + 1 = hierarchyHeight n := by omega
  calc
    paddedAlphabetSize n = 2 ^ (hierarchyHeight n - 1 + 1) := by
      rw [paddedAlphabetSize, hsplit]
    _ = 2 ^ (hierarchyHeight n - 1) * 2 := by rw [pow_succ]
    _ < n * 2 := Nat.mul_lt_mul_right 2 hpred
    _ = 2 * n := Nat.mul_comm _ _

def layerBlockSize (r : Nat) : Nat := 2 ^ (r + 1)

def layerParentCount (n r : Nat) : Nat :=
  2 ^ (hierarchyHeight n - (r + 1))

theorem layer_partition_exact {n r : Nat} (hr : r < hierarchyHeight n) :
    layerParentCount n r * layerBlockSize r = paddedAlphabetSize n := by
  have hle : r + 1 ≤ hierarchyHeight n := by omega
  rw [layerParentCount, layerBlockSize, paddedAlphabetSize, ← pow_add,
    Nat.sub_add_cancel hle]

theorem layer_parent_decay_exact {n r : Nat} (hn : 1 < n)
    (hr : r < hierarchyHeight n) :
    layerParentCount n r * 2 ^ r = 2 ^ (hierarchyHeight n - 1) := by
  have hle : r + 1 ≤ hierarchyHeight n := by omega
  have hexponent : hierarchyHeight n - (r + 1) + r = hierarchyHeight n - 1 := by
    omega
  rw [layerParentCount, ← pow_add, hexponent]

theorem layer_parent_decay_lt {n r : Nat} (hn : 1 < n)
    (hr : r < hierarchyHeight n) :
    layerParentCount n r * 2 ^ r < n := by
  rw [layer_parent_decay_exact hn hr]
  exact Nat.pow_pred_clog_lt_self (by decide : 1 < 2) hn

theorem layer_parent_count_pos {n r : Nat} : 0 < layerParentCount n r := by
  exact pow_pos (by decide : 0 < 2) _

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.alphabet_le_padded
#print axioms ReverseHierarchicalEntropy.padded_lt_twice_alphabet
#print axioms ReverseHierarchicalEntropy.layer_partition_exact
#print axioms ReverseHierarchicalEntropy.layer_parent_decay_lt

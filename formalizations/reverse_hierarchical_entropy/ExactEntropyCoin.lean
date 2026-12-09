import BinaryEntropyPluginBias
import Mathlib.Probability.ProbabilityMassFunction.Constructions

/-!
# Exact entropy terminal coins in the BOS machine model

The BOS finite-state model allows an arbitrary fixed PMF at every transition.
For fixed `m`, the finitely many probabilities `h(k/m)` can therefore be used
exactly.  No dyadic approximation is required for the state-complexity theorem.

This removes one approximation error and permits `m = 4/α` under the elementary
bound `log 2 > 1/2`, rather than the earlier `m = 8/α` schedule.
-/

namespace ReverseHierarchicalEntropy

noncomputable section

theorem binaryEntropyBits_mem_Icc {q : Real} (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    binaryEntropyBits q ∈ Set.Icc (0 : Real) 1 := by
  rw [binaryEntropyBits_eq_binEntropy]
  have hlog : 0 < Real.log 2 := Real.log_pos one_lt_two
  exact ⟨div_nonneg (Real.binEntropy_nonneg hq0 hq1) hlog.le,
    (div_le_one hlog).2 Real.binEntropy_le_log_two⟩

def binaryEntropyProbability (q : Real) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) : NNReal :=
  ⟨binaryEntropyBits q, (binaryEntropyBits_mem_Icc hq0 hq1).1⟩

def exactEntropyCoin (q : Real) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) : PMF Bool :=
  PMF.bernoulli (binaryEntropyProbability q hq0 hq1)
    (binaryEntropyBits_mem_Icc hq0 hq1).2

@[simp] theorem exactEntropyCoin_true_toReal (q : Real)
    (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    (exactEntropyCoin q hq0 hq1 true).toReal = binaryEntropyBits q := by
  rw [exactEntropyCoin, PMF.bernoulli_apply]
  simp [binaryEntropyProbability]

/-- Exact terminal-coin table for `k = 0,...,m`. -/
def exactEntropyCoinTable (m : Nat) (hm : 0 < m) :
    Fin (m + 1) → PMF Bool := fun k =>
  let q : Real := (k : Nat) / (m : Real)
  exactEntropyCoin q (by positivity) (by
    apply (div_le_one (by positivity : (0 : Real) < m)).2
    exact_mod_cast Nat.le_of_lt_succ k.isLt)

@[simp] theorem exactEntropyCoinTable_true_toReal (m : Nat) (hm : 0 < m)
    (k : Fin (m + 1)) :
    (exactEntropyCoinTable m hm k true).toReal =
      binaryEntropyBits ((k : Nat) / (m : Real)) := by
  unfold exactEntropyCoinTable
  rw [exactEntropyCoin_true_toReal]

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.binaryEntropyBits_mem_Icc
#print axioms ReverseHierarchicalEntropy.exactEntropyCoinTable_true_toReal

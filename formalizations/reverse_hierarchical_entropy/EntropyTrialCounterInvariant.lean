import EntropyTrialMachine

/-!
# Reachable counter invariant for the generic one-trial machine

The rectangular trial transducer allocates all pairs of counters, including
invalid pairs.  Starting from `selectState`, however, its accepted-one counter
never exceeds its accepted-observation counter.  This Init-only module records
the invariant and the arithmetic fact needed to preserve it on an accepted
symbol.
-/

namespace ReverseHierarchicalEntropy

def trialStateCounterInvariant {Parent : Type} {m : Nat} :
    TrialState Parent m → Prop
  | Sum.inl _ => True
  | Sum.inr (Sum.inl (_, accepted, ones)) => ones.val ≤ accepted.val
  | Sum.inr (Sum.inr _) => True

theorem bumpOnes_le_of_counterInvariant {m : Nat}
    (accepted : Fin m) (ones : Fin (m + 1))
    (hones : ones.val ≤ accepted.val)
    (haccepted : accepted.val < m) (childOne : Bool) :
    (bumpOnes ones childOne).val ≤
      accepted.val + (if childOne then 1 else 0) := by
  cases childOne with
  | false =>
      simp [bumpOnes, hones]
  | true =>
      have hones_lt : ones.val < m := Nat.lt_of_le_of_lt hones haccepted
      simp [bumpOnes, hones_lt]
      omega

theorem trialStateCounterInvariant_select {Parent : Type} {m : Nat} :
    trialStateCounterInvariant (selectState (Parent := Parent) (sampleCount := m)) :=
  trivial

theorem trialStateCounterInvariant_done {Parent : Type} {m : Nat}
    (bit : Bool) :
    trialStateCounterInvariant (doneState (Parent := Parent)
      (sampleCount := m) bit) := trivial

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.bumpOnes_le_of_counterInvariant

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

/-- The accepted/one invariant is preserved for every fixed realization of
the private terminal coin.  Together with
`trialTransition_eq_fixedCoinStep`, this isolates all arithmetic needed by a
PMF-support proof: rejection is a self-loop, nonterminal acceptance increments
both counters consistently, and every terminal-coin outcome is absorbing. -/
theorem trialStepWithCoin_preserves_counterInvariant
    {Dist : Type → Type} [Pure Dist] [Functor Dist]
    {Input Parent : Type} {m : Nat}
    (spec : TrialSpec Dist Input Parent m)
    (hpositive : 0 < m) (terminalOutcome : Option Bool)
    (state : TrialState Parent m) (input : Input)
    (hstate : trialStateCounterInvariant state) :
    trialStateCounterInvariant
      (trialStepWithCoin spec hpositive terminalOutcome state input) := by
  cases state with
  | inl _ =>
      cases hparent : spec.parentOf input <;>
        simp [trialStepWithCoin, trialStateCounterInvariant, hparent,
          collectState, doneState, zeroAccepted, zeroOnes]
  | inr rest =>
      cases rest with
      | inl collecting =>
          rcases collecting with ⟨parent, accepted, ones⟩
          change ones.val ≤ accepted.val at hstate
          by_cases haccept : spec.accepts parent input
          · by_cases hnext : accepted.val + 1 < m
            · have hnextOnes :
                (bumpOnes ones (spec.childOne parent input)).val ≤
                  accepted.val + 1 := by
                have hstep := bumpOnes_le_of_counterInvariant
                  accepted ones hstate accepted.isLt (spec.childOne parent input)
                cases hchild : spec.childOne parent input <;>
                  simp [hchild] at hstep ⊢ <;> omega
              simp [trialStepWithCoin, trialStateCounterInvariant,
                collectState, haccept, hnext, hnextOnes]
            · cases terminalOutcome <;>
                simp [trialStepWithCoin, trialStateCounterInvariant,
                  doneState, haccept, hnext]
          · simpa [trialStepWithCoin, trialStateCounterInvariant, haccept,
              collectState] using hstate
      | inr output =>
          simp [trialStepWithCoin, trialStateCounterInvariant, doneState]

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.bumpOnes_le_of_counterInvariant
#print axioms ReverseHierarchicalEntropy.trialStepWithCoin_preserves_counterInvariant

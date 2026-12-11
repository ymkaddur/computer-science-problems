import Init

/-!
Candidate only: finite additive window contradiction and inclusive threshold.
No claim of a kernel run or real entropy formalization is made.
-/

namespace Scientific.Inference.CSP0028WindowDriftThreshold

/-- Repeated addition avoids casts, concrete fractions, and division. -/
def accumulated (γ : Rat) : Nat → Rat
  | 0 => 0
  | k + 1 => γ + accumulated γ k

theorem drift_window (F : Nat → Rat) (T : Nat) (γ : Rat)
    (hstep : ∀ t, T ≤ t → F (t + 1) + γ ≤ F t) :
    ∀ H : Nat, F (T + H) + accumulated γ H ≤ F T := by
  intro H
  induction H with
  | zero =>
    simp [accumulated, Rat.add_zero]
  | succ H ih =>
    have ht : T ≤ T + H := by omega
    have hs := hstep (T + H) ht
    have hadd := (Rat.add_le_add_right (c := accumulated γ H)).2 hs
    calc
      F (T + (H + 1)) + accumulated γ (H + 1) =
          (F ((T + H) + 1) + γ) + accumulated γ H := by
            rw [← Nat.add_assoc, accumulated, Rat.add_assoc]
      _ ≤ F (T + H) + accumulated γ H := hadd
      _ ≤ F T := ih

/-- Contradiction on a finite window, given an explicit horizon witness. -/
theorem finite_window_contradiction
    (F : Nat → Rat) (T H : Nat) (γ lo hi : Rat)
    (hstep : ∀ t, T ≤ t → F (t + 1) + γ ≤ F t)
    (hlo : lo ≤ F (T + H)) (hhi : F T ≤ hi)
    (hbudget : hi < lo + accumulated γ H) : False := by
  have ha := (Rat.add_le_add_right (c := accumulated γ H)).2 hlo
  have hb := drift_window F T γ hstep H
  exact (Rat.not_le.mpr hbudget) (Rat.le_trans ha (Rat.le_trans hb hhi))

/-- The classifier accepts exactly when level ≤ estimate + eta.
    This uses no literal division, doubled estimate, or normalization. -/
theorem inclusive_threshold
    (level eta gap nullEstimate altEstimate : Rat)
    (hgap : eta + eta < gap)
    (hnull : level ≤ nullEstimate + eta)
    (halt : altEstimate + gap ≤ level + eta) :
    level ≤ nullEstimate + eta ∧ altEstimate + eta < level := by
  have h₁ : (altEstimate + eta) + eta < altEstimate + gap := by
    rw [Rat.add_assoc]
    exact (Rat.add_lt_add_left (c := altEstimate)).2 hgap
  have h₂ : (altEstimate + eta) + eta < level + eta := by
    have hle := Rat.le_trans (Rat.le_of_lt h₁) halt
    apply Rat.lt_of_le_of_ne hle
    intro heq
    have hreverse : altEstimate + gap ≤ (altEstimate + eta) + eta := by
      rw [heq]
      exact halt
    exact (Rat.not_le.mpr h₁) hreverse
  exact ⟨hnull, (Rat.add_lt_add_right (c := eta)).1 h₂⟩

#print axioms drift_window
#print axioms finite_window_contradiction
#print axioms inclusive_threshold

end Scientific.Inference.CSP0028WindowDriftThreshold

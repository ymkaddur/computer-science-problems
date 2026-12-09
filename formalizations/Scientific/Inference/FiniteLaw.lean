import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Finite-law decision and estimation certificates

For finite output laws, disjoint success events force a quantitative
difference in one actual event probability. The common-law obstruction
and the threshold reduction are direct consequences. The probability-law
formation and asymptotic finite-state argument are separate obligations.

Formalization candidate: not yet kernel-checked.
-/

namespace Scientific.Inference

open scoped BigOperators

noncomputable def eventMass {ι : Type*} [Fintype ι]
    (w : ι → ℝ) (P : ι → Prop) : ℝ := by
  classical
  exact ∑ i, if P i then w i else 0

/-- Two disjoint success events certify a difference between the two
observable laws. This applies to arbitrary fixed decoders or decisions. -/
theorem disjoint_success_gap {ι : Type*} [Fintype ι]
    (w v : ι → ℝ) (P Q : ι → Prop) (da db : ℝ)
    (hv : ∀ i, 0 ≤ v i) (ht : ∑ i, v i = 1)
    (hdisj : ∀ i, ¬ (P i ∧ Q i))
    (ha : 1 - da ≤ eventMass w P)
    (hb : 1 - db ≤ eventMass v Q) :
    1 - da - db ≤ eventMass w P - eventMass v P := by
  classical
  have hp : ∀ i : ι,
      (if P i then v i else 0) + (if Q i then v i else 0) ≤ v i := by
    intro i
    by_cases hP : P i
    · have hQ : ¬ Q i := fun h => hdisj i ⟨hP, h⟩
      simp [hP, hQ]
    · by_cases hQ : Q i
      · simp [hP, hQ]
      · simpa [hP, hQ] using hv i
  have hs : (∑ i, (if P i then v i else 0) +
      (if Q i then v i else 0)) ≤ ∑ i, v i :=
    Finset.sum_le_sum (fun i _ => hp i)
  rw [Finset.sum_add_distrib, ht] at hs
  have hbnd : eventMass v P + eventMass v Q ≤ 1 := by
    simpa [eventMass] using hs
  linarith

/-- Separated estimation targets give the same witness without enumerating
all events or redoing the indistinguishability argument for each decoder. -/
theorem separated_estimates_gap {ι : Type*} [Fintype ι]
    (w v d : ι → ℝ) (a b ea eb da db : ℝ)
    (hv : ∀ i, 0 ≤ v i) (ht : ∑ i, v i = 1)
    (hgap : ea + eb < |a - b|)
    (ha : 1 - da ≤ eventMass w (fun i => |d i - a| ≤ ea))
    (hb : 1 - db ≤ eventMass v (fun i => |d i - b| ≤ eb)) :
    1 - da - db ≤
      eventMass w (fun i => |d i - a| ≤ ea) -
      eventMass v (fun i => |d i - a| ≤ ea) := by
  apply disjoint_success_gap w v _ (fun i => |d i - b| ≤ eb) da db hv ht
  · intro i h
    have hs : |a - d i| = |d i - a| := abs_sub_comm _ _
    have htri : |a - b| ≤ |a - d i| + |d i - b| := by
      calc
        |a - b| = |(a - d i) + (d i - b)| := by
          congr 1 <;> ring
        _ ≤ _ := abs_add_le _ _
    rw [hs] at htri
    linarith [h.1, h.2]
  · exact ha
  · exact hb

theorem equal_law_estimate_gap {ι : Type*} [Fintype ι]
    (w d : ι → ℝ) (a b eps delta : ℝ)
    (hw : ∀ i, 0 ≤ w i) (ht : ∑ i, w i = 1)
    (hd : delta < 1 / 2)
    (ha : 1 - delta ≤ eventMass w (fun i => |d i - a| ≤ eps))
    (hb : 1 - delta ≤ eventMass w (fun i => |d i - b| ≤ eps)) :
    |a - b| ≤ 2 * eps := by
  by_contra hn
  have hgap : eps + eps < |a - b| := by linarith
  have h := separated_estimates_gap w w d a b eps eps delta delta hw ht hgap ha hb
  linarith

/-- Fixed decoder threshold for the two separated hypotheses. -/
theorem threshold_from_estimate (target estimate h0 eps : ℝ)
    (he : 0 < eps) (herr : |estimate - target| ≤ eps / 3) :
    (target = h0 → h0 - eps / 2 < estimate) ∧
    (target ≤ h0 - eps → estimate < h0 - eps / 2) := by
  have hs := abs_le.mp herr
  constructor
  · intro ht
    linarith [hs.1, hs.2]
  · intro ht
    linarith [hs.1, hs.2]

end Scientific.Inference

#print axioms Scientific.Inference.disjoint_success_gap
#print axioms Scientific.Inference.equal_law_estimate_gap
#print axioms Scientific.Inference.threshold_from_estimate

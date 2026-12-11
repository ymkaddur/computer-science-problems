import Scientific.Inference.CSP0028RatThresholdPrefix
import Scientific.Inference.CSP0028FiniteMeanWorkClock

/-!
NOT_RUN. Concrete Rat specializations of the two new generic finite
arithmetic statements. The rational threshold theorem already operates
on actual padded rows. This file does not identify a real-law cutoff
with a rational risk promise.
-/
namespace Scientific.Inference.CSP0028RatFiniteComposition
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
open CSP0028FiniteProductTransfer CSP0028FiniteMeanWorkClock

local instance : ScalarOrder Rat := CSP0028RatThresholdPrefix.ratOrder

theorem rat_finite_slack {V : Type} (xs : List V)
    (P Q : V → V → Rat) (xi g : V → Rat) (e : Rat)
    (he : 0 ≤ e) (hp : Stochastic xs P) (hq : Stochastic xs Q)
    (hxi : Probability xs xi)
    (hPQ : ∀ i j, i ∈ xs → j ∈ xs → P i j ≤ (1+e)*Q i j)
    (hQP : ∀ i j, i ∈ xs → j ∈ xs → Q i j ≤ (1+e)*P i j)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1)
    (t : Nat) (hbudget : (2:Rat)*accumulated e t ≤ 1) :
    dot xs (trajectory xs P xi t) g ≤
      dot xs (trajectory xs Q xi t) g + 2*accumulated e t ∧
    dot xs (trajectory xs Q xi t) g ≤
      dot xs (trajectory xs P xi t) g + 2*accumulated e t :=
  reader_finite_slack xs P Q xi g e he hp hq hxi hPQ hQP hg t hbudget

theorem rat_local_weight_step {V : Type} (xs : List V) (P : V → V → Rat)
    (Vwork : V → Rat) (h B : Rat)
    (hh : 0 ≤ h) (hB : 2*h*B ≤ 1)
    (hP : Stochastic xs P)
    (hV : ∀ i, i ∈ xs → 0 ≤ Vwork i ∧ Vwork i ≤ B)
    (i : V) (hi : i ∈ xs)
    (hdrift : 1 ≤ Vwork i - col xs P Vwork i) :
    (1+h)*col xs P (localWeight h Vwork) i ≤ localWeight h Vwork i :=
  local_weight_step xs P Vwork h B hh hB hP hV i hi hdrift

#print axioms rat_finite_slack
#print axioms rat_local_weight_step

end Scientific.Inference.CSP0028RatFiniteComposition

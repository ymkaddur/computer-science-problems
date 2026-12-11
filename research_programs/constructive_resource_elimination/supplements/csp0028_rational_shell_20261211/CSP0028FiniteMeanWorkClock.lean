import Scientific.Inference.CSP0028FiniteProductTransfer

/-!
NOT_RUN. Elementary local mean-work clock and actual finite trajectory
iteration, without exponentials or stopping-time laws. Stage formation,
the multiplication of successive boundary factors and the principal
entropy theorem remain separate written obligations.
-/
namespace Scientific.Inference.CSP0028FiniteMeanWorkClock
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
open CSP0028FiniteProductTransfer

universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R]
variable [LE R] [LT R] [ScalarOrder R]

private theorem mul_mono_right {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) :
    a*c ≤ b*c := by
  apply ScalarOrder.le_of_sub_nonneg
  have he : b*c-a*c=(b-a)*c := by grind only
  rw [he]
  exact ScalarOrder.mul_nonneg (ScalarOrder.sub_nonneg h) hc

private theorem mul_mono_left {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) :
    c*a ≤ c*b := by
  apply ScalarOrder.le_of_sub_nonneg
  have he : c*b-c*a=c*(b-a) := by grind only
  rw [he]
  exact ScalarOrder.mul_nonneg hc (ScalarOrder.sub_nonneg h)

def localWeight (h : R) (Vwork : V → R) (i : V) : R :=
  1+2*h*Vwork i

/-- The expected local clock is evaluated against the actual row.
    The terminal work is zero but its local weight is one. -/
theorem local_weight_step (xs : List V) (P : V → V → R)
    (Vwork : V → R) (h B : R)
    (hh : 0 ≤ h) (hB : 2*h*B ≤ 1)
    (hP : Stochastic xs P)
    (hV : ∀ i, i ∈ xs → 0 ≤ Vwork i ∧ Vwork i ≤ B)
    (i : V) (hi : i ∈ xs)
    (hdrift : 1 ≤ Vwork i - col xs P Vwork i) :
    (1+h)*col xs P (localWeight h Vwork) i ≤ localWeight h Vwork i := by
  have hone : 0 ≤ (1:R) := ScalarOrder.nonneg_of_pos ScalarOrder.zero_lt_one
  have htwo : 0 ≤ (2:R) := by
    have hsum := ScalarOrder.add_nonneg hone hone
    have he : (1:R)+1=2 := by grind only
    rw [he] at hsum
    exact hsum
  have hc : col xs P Vwork i ≤ B := by
    unfold col
    calc
      _ ≤ ssum xs (fun j => P i j * B) := by
        apply ssum_mono
        intro j hj
        exact mul_mono_left (hV j hj).2 (hP.1 i j)
      _ = B := by rw [ssum_mul_right, hP.2 i hi]; grind only
  have hs : col xs P (localWeight h Vwork) i = 1+2*h*col xs P Vwork i := by
    unfold col localWeight
    calc
      _ = ssum xs (fun j => P i j + (2*h)*(P i j*Vwork j)) :=
        ssum_congr xs _ _ (by intro j _; grind only)
      _ = _ := by rw [ssum_add, ssum_scale, hP.2 i hi]
  have hbudget : 2*h*col xs P Vwork i ≤ 1 :=
    ScalarOrder.le_trans (mul_mono_left hc (ScalarOrder.mul_nonneg htwo hh)) hB
  have hnonneg : 0 ≤
      (2:R)*(Vwork i-col xs P Vwork i-1) + (1-2*h*col xs P Vwork i) :=
    ScalarOrder.add_nonneg
      (ScalarOrder.mul_nonneg htwo (ScalarOrder.sub_nonneg hdrift))
      (ScalarOrder.sub_nonneg hbudget)
  apply ScalarOrder.le_of_sub_nonneg
  rw [hs]
  unfold localWeight
  have he : 1+2*h*Vwork i - (1+h)*(1+2*h*col xs P Vwork i) =
      h*(2*(Vwork i-col xs P Vwork i-1)+(1-2*h*col xs P Vwork i)) := by
    grind only
  rw [he]
  exact ScalarOrder.mul_nonneg hh hnonneg

/-- A supplied actual global weight inequality propagates through the
    finite ordinary trajectory. No stopped distribution is used. -/
theorem finite_weight_iteration (xs : List V) (P : V → V → R)
    (xi W : V → R) (z : R) (hz : 0 ≤ z)
    (hP : Stochastic xs P) (hxi : Probability xs xi)
    (hW : ∀ i, i ∈ xs → z*col xs P W i ≤ W i) :
    ∀ t, gain z t * dot xs (trajectory xs P xi t) W ≤ dot xs xi W := by
  intro t
  induction t with
  | zero =>
    change 1 * dot xs xi W ≤ dot xs xi W
    have he : 1 * dot xs xi W = dot xs xi W := by grind only
    rw [he]
    exact ScalarOrder.le_refl _
  | succ t ih =>
    let mu := trajectory xs P xi t
    have hmu : Probability xs mu := trajectory_probability xs P xi hP hxi t
    have hstep : z*dot xs (row xs P mu) W ≤ dot xs mu W := by
      rw [← pairing]
      unfold dot
      rw [← ssum_scale]
      apply ssum_mono
      intro i hi
      calc
        _ = mu i * (z*col xs P W i) := by grind only
        _ ≤ _ := mul_mono_left (hW i hi) (hmu.1 i hi)
    change (z * gain z t) * dot xs (row xs P mu) W ≤ dot xs xi W
    calc
      _ = gain z t * (z*dot xs (row xs P mu) W) := by grind only
      _ ≤ gain z t * dot xs mu W :=
        mul_mono_left hstep (gain_nonneg z hz t)
      _ ≤ _ := ih

/-- Domination of the actual active indicator by the formed global
    weight transfers the same finite inequality to active mass. -/
theorem finite_active_weight_bound (xs : List V) (P : V → V → R)
    (xi W active : V → R) (z : R) (hz : 0 ≤ z)
    (hP : Stochastic xs P) (hxi : Probability xs xi)
    (hW : ∀ i, i ∈ xs → z*col xs P W i ≤ W i)
    (hactive : ∀ i, i ∈ xs → active i ≤ W i) (t : Nat) :
    gain z t * dot xs (trajectory xs P xi t) active ≤ dot xs xi W := by
  have hmu := trajectory_probability xs P xi hP hxi t
  have hd := dot_mono xs (trajectory xs P xi t) active W hmu.1 hactive
  exact ScalarOrder.le_trans
    (mul_mono_left hd (gain_nonneg z hz t))
    (finite_weight_iteration xs P xi W z hz hP hxi hW t)

#print axioms local_weight_step
#print axioms finite_active_weight_bound

end Scientific.Inference.CSP0028FiniteMeanWorkClock

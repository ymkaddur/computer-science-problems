import Scientific.Inference.CSP0028RealCompatibleDrift

/-!
NOT_RUN. Finite, positive trajectory comparison. No absolute-value,
topology, real-analysis, entropy or probability-library import. Reuses
the exact preceding finite row recursion and probability lemma. The
ordered-field instance is separate: this file does not establish a
concrete real or rational kernel receipt by itself.
-/
namespace Scientific.Inference.CSP0028FiniteProductTransfer
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift

universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R]
variable [LE R] [LT R] [ScalarOrder R]

def gain (a : R) : Nat → R
  | 0 => 1
  | t+1 => a * gain a t

private theorem scale_mono_right {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) :
    a*c ≤ b*c := by
  apply ScalarOrder.le_of_sub_nonneg
  have he : b*c-a*c = (b-a)*c := by grind only
  rw [he]
  exact ScalarOrder.mul_nonneg (ScalarOrder.sub_nonneg h) hc

private theorem scale_mono_left {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) :
    c*a ≤ c*b := by
  apply ScalarOrder.le_of_sub_nonneg
  have he : c*b-c*a = c*(b-a) := by grind only
  rw [he]
  exact ScalarOrder.mul_nonneg hc (ScalarOrder.sub_nonneg h)

theorem gain_nonneg (a : R) (ha : 0 ≤ a) (t : Nat) :
    0 ≤ gain a t := by
  induction t with
  | zero => exact ScalarOrder.nonneg_of_pos ScalarOrder.zero_lt_one
  | succ t ih => exact ScalarOrder.mul_nonneg ha ih

/-- Actual ordinary finite trajectories are compared term by term. -/
theorem trajectory_product_domination (xs : List V)
    (P Q : V → V → R) (xi : V → R) (a : R)
    (ha : 0 ≤ a) (hp : Stochastic xs P) (hq : Stochastic xs Q)
    (hxi : Probability xs xi)
    (hrel : ∀ i j, i ∈ xs → j ∈ xs → Q i j ≤ a * P i j) :
    ∀ t j, j ∈ xs →
      trajectory xs Q xi t j ≤ gain a t * trajectory xs P xi t j := by
  intro t
  induction t with
  | zero =>
    intro j _
    change xi j ≤ 1 * xi j
    have he : 1 * xi j = xi j := by grind only
    rw [he]
    exact ScalarOrder.le_refl _
  | succ t ih =>
    intro j hj
    have hm := trajectory_probability xs P xi hp hxi t
    change row xs Q (trajectory xs Q xi t) j ≤
      (a * gain a t) * row xs P (trajectory xs P xi t) j
    unfold row
    rw [← ssum_scale]
    apply ssum_mono
    intro i hi
    calc
      _ ≤ (gain a t * trajectory xs P xi t i) * Q i j :=
        scale_mono_right (ih i hi) (hq.1 i j)
      _ ≤ (gain a t * trajectory xs P xi t i) * (a * P i j) :=
        scale_mono_left (hrel i j hi hj)
          (ScalarOrder.mul_nonneg (gain_nonneg a ha t) (hm.1 i hi))
      _ = _ := by grind only

/-- Transfer to one bounded nonnegative reader. -/
theorem reader_product_domination (xs : List V)
    (P Q : V → V → R) (xi g : V → R) (a : R)
    (ha : 0 ≤ a) (hp : Stochastic xs P) (hq : Stochastic xs Q)
    (hxi : Probability xs xi)
    (hrel : ∀ i j, i ∈ xs → j ∈ xs → Q i j ≤ a * P i j)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i) (t : Nat) :
    dot xs (trajectory xs Q xi t) g ≤
      gain a t * dot xs (trajectory xs P xi t) g := by
  unfold dot
  rw [← ssum_scale]
  apply ssum_mono
  intro i hi
  calc
    _ ≤ (gain a t * trajectory xs P xi t i) * g i :=
      scale_mono_right
        (trajectory_product_domination xs P Q xi a ha hp hq hxi hrel t i hi)
        (hg i hi)
    _ = _ := by grind only

private theorem accumulated_nonneg (e : R) (he : 0 ≤ e) (t : Nat) :
    0 ≤ accumulated e t := by
  induction t with
  | zero => exact ScalarOrder.zero_nonneg
  | succ t ih => exact ScalarOrder.add_nonneg ih he

/-- Finite scalar estimate: no logarithm, binomial series or real limit. -/
theorem gain_linear (e : R) (he : 0 ≤ e) (t : Nat)
    (hbudget : (2:R) * accumulated e t ≤ 1) :
    gain (1+e) t ≤ 1 + (2:R) * accumulated e t := by
  induction t with
  | zero =>
    change (1:R) ≤ 1+2*0
    have h : (1:R)+2*0 = 1 := by grind only
    rw [h]
    exact ScalarOrder.le_refl _
  | succ t ih =>
    let x := accumulated e t
    have h2 : (0:R) ≤ 2 := by
      have h := ScalarOrder.add_nonneg
        (ScalarOrder.nonneg_of_pos (ScalarOrder.zero_lt_one (R:=R)))
        (ScalarOrder.nonneg_of_pos (ScalarOrder.zero_lt_one (R:=R)))
      have eq : (1:R)+1 = 2 := by grind only
      rw [eq] at h
      exact h
    have hxx : x ≤ x+e := by
      apply ScalarOrder.le_of_sub_nonneg
      have h : x+e-x=e := by grind only
      rw [h]
      exact he
    have hprev : 2*x ≤ 1 :=
      ScalarOrder.le_trans (scale_mono_left hxx h2) hbudget
    have hfactor : 0 ≤ (1:R)+e :=
      ScalarOrder.add_nonneg
        (ScalarOrder.nonneg_of_pos (ScalarOrder.zero_lt_one (R:=R))) he
    have hstep : 2*x*e ≤ e := by
      have h := scale_mono_right hprev he
      have eq : (1:R)*e=e := by grind only
      rw [eq] at h
      exact h
    change (1+e)*gain (1+e) t ≤ 1+2*(x+e)
    calc
      _ ≤ (1+e)*(1+2*x) := scale_mono_left (ih hprev) hfactor
      _ ≤ _ := by
        apply ScalarOrder.le_of_sub_nonneg
        have h : 1+2*(x+e)-(1+e)*(1+2*x) = e-2*x*e := by grind only
        rw [h]
        exact ScalarOrder.sub_nonneg hstep

/-- Both signs of the ordinary reader difference, using only
    nonnegative product comparison. The scalar horizon budget is explicit. -/
theorem reader_finite_slack (xs : List V)
    (P Q : V → V → R) (xi g : V → R) (e : R)
    (he : 0 ≤ e) (hp : Stochastic xs P) (hq : Stochastic xs Q)
    (hxi : Probability xs xi)
    (hPQ : ∀ i j, i ∈ xs → j ∈ xs → P i j ≤ (1+e)*Q i j)
    (hQP : ∀ i j, i ∈ xs → j ∈ xs → Q i j ≤ (1+e)*P i j)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1)
    (t : Nat) (hbudget : (2:R)*accumulated e t ≤ 1) :
    dot xs (trajectory xs P xi t) g ≤
      dot xs (trajectory xs Q xi t) g + 2*accumulated e t ∧
    dot xs (trajectory xs Q xi t) g ≤
      dot xs (trajectory xs P xi t) g + 2*accumulated e t := by
  let d := (2:R)*accumulated e t
  have hone : 0 ≤ (1:R) := ScalarOrder.nonneg_of_pos ScalarOrder.zero_lt_one
  have ha : 0 ≤ (1:R)+e := ScalarOrder.add_nonneg hone he
  have hd : 0 ≤ d := by
    unfold d
    have h2 : (0:R) ≤ 2 := by
      have h := ScalarOrder.add_nonneg hone hone
      have eq : (1:R)+1 = 2 := by grind only
      rw [eq] at h
      exact h
    exact ScalarOrder.mul_nonneg h2 (accumulated_nonneg e he t)
  have hforward (A B : V → V → R) (hA : Stochastic xs A)
      (hB : Stochastic xs B)
      (hr : ∀ i j, i ∈ xs → j ∈ xs → A i j ≤ (1+e)*B i j) :
      dot xs (trajectory xs A xi t) g ≤
        dot xs (trajectory xs B xi t) g + d := by
    let m := dot xs (trajectory xs B xi t) g
    have hb := dot_interval xs (trajectory xs B xi t) g 0 1
      (trajectory_probability xs B xi hB hxi t)
      (fun i hi => (hg i hi).1) (fun i hi => (hg i hi).2)
    calc
      _ ≤ gain (1+e) t * m :=
        reader_product_domination xs B A xi g (1+e) ha hB hA hxi hr
          (fun i hi => (hg i hi).1) t
      _ ≤ (1+d)*m := scale_mono_right (gain_linear e he t hbudget) hb.1
      _ = m+d*m := by grind only
      _ ≤ m+d := by
        have h := scale_mono_left hb.2 hd
        have eq : d*(1:R)=d := by grind only
        rw [eq] at h
        exact ScalarOrder.add_le_add (ScalarOrder.le_refl _) h
  exact ⟨hforward P Q hp hq hPQ, hforward Q P hq hp hQP⟩

#print axioms trajectory_product_domination
#print axioms gain_linear
#print axioms reader_finite_slack

end Scientific.Inference.CSP0028FiniteProductTransfer

import Scientific.Inference.CSP0028RealCompatibleDrift

/-!
Candidate source, NOT_RUN. Requires the exact earlier Init-only modules
CSP0028OrderedElimination, CSP0028GroundedPacket and
CSP0028RealCompatibleDrift from PR 51 (not yet in the base branch).
The mathematical target is the unnormalized single-cut inequality for
the actual finite reset-padded trajectory. No stationary row for the
actual matrix is assumed, nor any approximate-invariance bound supplied.
The reference row is an input to this cut theorem; its rational
construction is proved by the existing positive solver separately.
-/
namespace Scientific.Inference.CSP0028FinitePrefixCut
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift

universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R]

def decay (c : R) : Nat → R
  | 0 => 1
  | t+1 => c * decay c t

def padded (xs : List V) (P : V → V → R) (xi : V → R) (z : R) :
    Nat → V → R
  | 0 => xi
  | t+1 => fun i => z * xi i + (1-z) * row xs P (padded xs P xi z t) i

def reset (P : V → V → R) (xi : V → R) (z : R) (i j : V) : R :=
  (1-z) * P i j + z * xi j

theorem row_difference (xs : List V) (P : V → V → R) (x y : V → R) (i : V) :
    row xs P (fun j => x j - y j) i = row xs P x i - row xs P y i := by
  unfold row
  calc
    _ = ssum xs (fun j => x j * P j i - y j * P j i) :=
      ssum_congr xs _ _ (by intro j _; grind only)
    _ = _ := ssum_sub xs _ _

theorem row_scaled_difference (xs : List V) (P : V → V → R)
    (x y : V → R) (a : R) (i : V) :
    row xs P (fun j => a * (x j - y j)) i =
      a * (row xs P x i - row xs P y i) := by
  unfold row
  calc
    _ = ssum xs (fun j => a * (x j * P j i - y j * P j i)) :=
      ssum_congr xs _ _ (by intro j _; grind only)
    _ = _ := by rw [ssum_scale, ssum_sub]

/-- Difference of successive actual padded rows; pure finite field algebra. -/
theorem prefix_residual (xs : List V) (P : V → V → R) (xi : V → R)
    (z : R) (H : Nat) :
    ∀ i, padded xs P xi z (H+1) i - padded xs P xi z H i =
      decay (1-z) (H+1) *
        (trajectory xs P xi (H+1) i - trajectory xs P xi H i) := by
  induction H with
  | zero =>
    intro i
    change z * xi i + (1-z) * row xs P xi i - xi i =
      ((1-z)*1) * (row xs P xi i - xi i)
    grind only
  | succ H ih =>
    intro i
    have hr : row xs P (padded xs P xi z (H+1)) i -
        row xs P (padded xs P xi z H) i =
        decay (1-z) (H+1) *
          (row xs P (trajectory xs P xi (H+1)) i -
            row xs P (trajectory xs P xi H) i) := by
      calc
        _ = row xs P (fun j => padded xs P xi z (H+1) j -
            padded xs P xi z H j) i := (row_difference xs P _ _ i).symm
        _ = row xs P (fun j => decay (1-z) (H+1) *
            (trajectory xs P xi (H+1) j - trajectory xs P xi H j)) i := by
              rw [show (fun j => padded xs P xi z (H+1) j -
                padded xs P xi z H j) =
                (fun j => decay (1-z) (H+1) *
                  (trajectory xs P xi (H+1) j - trajectory xs P xi H j))
                from funext ih]
        _ = _ := row_scaled_difference xs P _ _ _ i
    change (z * xi i + (1-z) * row xs P (padded xs P xi z (H+1)) i) -
      (z * xi i + (1-z) * row xs P (padded xs P xi z H) i) =
      ((1-z) * decay (1-z) (H+1)) *
        (row xs P (trajectory xs P xi (H+1)) i -
          row xs P (trajectory xs P xi H) i)
    calc
      _ = (1-z) * (row xs P (padded xs P xi z (H+1)) i -
          row xs P (padded xs P xi z H) i) := by grind only
      _ = _ := by rw [hr]; grind only

variable [LE R] [LT R] [ScalarOrder R]

private theorem mul_mono_r {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) :
    a*c ≤ b*c := by
  apply ScalarOrder.le_of_sub_nonneg
  have he : b*c - a*c = (b-a)*c := by grind only
  rw [he]
  exact ScalarOrder.mul_nonneg (ScalarOrder.sub_nonneg h) hc

private theorem mul_mono_l {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) :
    c*a ≤ c*b := by
  apply ScalarOrder.le_of_sub_nonneg
  have he : c*b - c*a = c*(b-a) := by grind only
  rw [he]
  exact ScalarOrder.mul_nonneg hc (ScalarOrder.sub_nonneg h)

theorem decay_nonneg (c : R) (hc : 0 ≤ c) (H : Nat) :
    0 ≤ decay c H := by
  induction H with
  | zero => exact ScalarOrder.nonneg_of_pos ScalarOrder.zero_lt_one
  | succ H ih => exact ScalarOrder.mul_nonneg hc ih

theorem padded_probability (xs : List V) (P : V → V → R) (xi : V → R)
    (z : R) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (hP : Stochastic xs P) (hxi : Probability xs xi) (H : Nat) :
    Probability xs (padded xs P xi z H) := by
  induction H with
  | zero => exact hxi
  | succ H ih =>
    have hrow := row_probability xs P _ hP ih
    refine ⟨?_, ?_⟩
    · intro i hi
      exact ScalarOrder.add_nonneg (ScalarOrder.mul_nonneg hz (hxi.1 i hi))
        (ScalarOrder.mul_nonneg (ScalarOrder.sub_nonneg hz1) (hrow.1 i hi))
    · change ssum xs (fun i => z * xi i +
        (1-z) * row xs P (padded xs P xi z H) i) = 1
      rw [ssum_add, ssum_scale, ssum_scale, hxi.2, hrow.2]
      grind only

/-- Global nonnegativity outside the finite list is required by the existing
    Stochastic predicate. In the actual finite carrier, xi is extended by zero. -/
theorem reset_stochastic (xs : List V) (P : V → V → R) (xi : V → R)
    (z : R) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (hP : Stochastic xs P) (hxi : Probability xs xi)
    (hglobal : ∀ i, 0 ≤ xi i) :
    Stochastic xs (reset P xi z) := by
  refine ⟨?_, ?_⟩
  · intro i j
    exact ScalarOrder.add_nonneg
      (ScalarOrder.mul_nonneg (ScalarOrder.sub_nonneg hz1) (hP.1 i j))
      (ScalarOrder.mul_nonneg hz (hglobal j))
  · intro i hi
    unfold reset
    rw [ssum_add, ssum_scale, ssum_scale, hP.2 i hi, hxi.2]
    grind only

theorem reset_row (xs : List V) (P : V → V → R) (xi b : V → R)
    (z : R) (hb : Probability xs b) (i : V) :
    row xs (reset P xi z) b i = z * xi i + (1-z) * row xs P b i := by
  unfold row reset
  calc
    _ = ssum xs (fun j => (1-z) * (b j * P j i) + (z * xi i) * b j) :=
      ssum_congr xs _ _ (by intro j _; grind only)
    _ = _ := by rw [ssum_add, ssum_scale, ssum_scale, hb.2]; grind only

def flow (A B : List V) (P : V → V → R) (b : V → R) : R :=
  ssum A (fun i => ssum B (fun j => b i * P i j))

/-- The cut defect is incoming minus outgoing, from finite row sums alone. -/
theorem cut_balance (A B : List V) (P : V → V → R) (b : V → R)
    (hP : Stochastic (A++B) P) :
    ssum A (fun i => row (A++B) P b i - b i) =
      flow B A P b - flow A B P b := by
  have hrow : ssum A (row (A++B) P b) = flow A A P b + flow B A P b := by
    unfold row flow
    rw [ssum_exchange A (A++B), ssum_append]
  have hmass : flow A A P b + flow A B P b = ssum A b := by
    unfold flow
    rw [← ssum_add]
    apply ssum_congr
    intro i hi
    rw [← ssum_append, ssum_scale, hP.2 i (by simp [hi])]
    grind only
  rw [ssum_sub, hrow]
  grind only

private theorem stationary_cut (A B : List V) (Q : V → V → R) (sigma : V → R)
    (hQ : Stochastic (A++B) Q)
    (hs : ∀ i, i ∈ A++B → row (A++B) Q sigma i = sigma i) :
    flow B A Q sigma = flow A B Q sigma := by
  have h := cut_balance A B Q sigma hQ
  have he : ssum A (fun i => row (A++B) Q sigma i - sigma i) = 0 := by
    calc
      _ = ssum A (fun _ => (0 : R)) := by
        apply ssum_congr
        intro i hi
        rw [hs i (by simp [hi])]
        grind only
      _ = 0 := ssum_zero A
  rw [he] at h
  grind only

/-- Prefix masses over a part of a partition are at most one. -/
private theorem part_mass_le_one (A B : List V) (b : V → R)
    (hb : Probability (A++B) b) : ssum A b ≤ 1 := by
  have hsum := hb.2
  rw [ssum_append] at hsum
  apply ScalarOrder.le_of_sub_nonneg
  have he : 1 - ssum A b = ssum B b := by grind only
  rw [he]
  exact ssum_nonneg B _ (fun i hi => hb.1 i (by simp [hi]))

/-- The actual reset-padded trajectory has bounded cut defect, without
    convergence or the existence of an actual stationary row. -/
theorem padded_defect_upper (A B : List V) (P : V → V → R) (xi : V → R)
    (z : R) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (hP : Stochastic (A++B) P) (hxi : Probability (A++B) xi) (H : Nat) :
    ssum A (fun i => row (A++B) (reset P xi z) (padded (A++B) P xi z H) i -
      padded (A++B) P xi z H i) ≤ decay (1-z) (H+1) := by
  let xs := A++B
  have hb := padded_probability xs P xi z hz hz1 hP hxi H
  have hmu0 := trajectory_probability xs P xi hP hxi H
  have hmu1 := trajectory_probability xs P xi hP hxi (H+1)
  have he : ssum A (fun i => row xs (reset P xi z) (padded xs P xi z H) i -
      padded xs P xi z H i) =
      decay (1-z) (H+1) *
        (ssum A (trajectory xs P xi (H+1)) - ssum A (trajectory xs P xi H)) := by
    calc
      _ = ssum A (fun i => decay (1-z) (H+1) *
          (trajectory xs P xi (H+1) i - trajectory xs P xi H i)) := by
        apply ssum_congr
        intro i _
        rw [reset_row xs P xi _ z hb]
        exact prefix_residual xs P xi z H i
      _ = _ := by rw [ssum_scale, ssum_sub]
  change ssum A (fun i => row xs (reset P xi z) (padded xs P xi z H) i -
      padded xs P xi z H i) ≤ decay (1-z) (H+1)
  rw [he]
  have hupper := part_mass_le_one A B _ hmu1
  have hlower : 0 ≤ ssum A (trajectory xs P xi H) :=
    ssum_nonneg A _ (fun i hi => hmu0.1 i (by simp [xs, hi]))
  have hdiff : ssum A (trajectory xs P xi (H+1)) -
      ssum A (trajectory xs P xi H) ≤ 1 := by
    apply ScalarOrder.le_of_sub_nonneg
    have hsum := ScalarOrder.add_nonneg (ScalarOrder.sub_nonneg hupper) hlower
    have heq : 1 - (ssum A (trajectory xs P xi (H+1)) -
      ssum A (trajectory xs P xi H)) =
      (1 - ssum A (trajectory xs P xi (H+1))) +
        ssum A (trajectory xs P xi H) := by grind only
    rw [heq]
    exact hsum
  have hm := mul_mono_l hdiff (decay_nonneg (1-z) (ScalarOrder.sub_nonneg hz1) (H+1))
  have hone : decay (1-z) (H+1) * 1 = decay (1-z) (H+1) := by grind only
  rw [hone] at hm
  exact hm

/-- The single-cut comparison. The scalar ratio bounds are supplied by the
    finite ordering of the actual ratios; they are not bounds on the reader. -/
theorem cut_step (A B : List V) (P Q : V → V → R) (b sigma : V → R)
    (ell upper low high rho : R)
    (hP : Stochastic (A++B) P) (hQ : Stochastic (A++B) Q)
    (hb : Probability (A++B) b) (hsigma : Probability (A++B) sigma)
    (hstat : ∀ i, i ∈ A++B → row (A++B) Q sigma i = sigma i)
    (hlo0 : 0 ≤ low) (hhi0 : 0 ≤ high) (hell : 0 ≤ ell) (hu : 0 ≤ upper)
    (hrelIn : ∀ i, i ∈ B → ∀ j, j ∈ A → ell * Q i j ≤ P i j)
    (hrelOut : ∀ i, i ∈ A → ∀ j, j ∈ B → P i j ≤ upper * Q i j)
    (hlo : ∀ i, i ∈ A → b i ≤ low * sigma i)
    (hhi : ∀ i, i ∈ B → high * sigma i ≤ b i)
    (hdefect : ssum A (fun i => row (A++B) P b i - b i) ≤ rho) :
    (ell*high) * flow A B Q sigma ≤ (upper*low) * flow A B Q sigma + rho := by
  have hout : flow A B P b ≤ (upper*low) * flow A B Q sigma := by
    unfold flow
    rw [← ssum_scale]
    apply ssum_mono
    intro i hi
    rw [← ssum_scale]
    apply ssum_mono
    intro j hj
    calc
      _ ≤ (low * sigma i) * P i j := mul_mono_r (hlo i hi) (hP.1 i j)
      _ ≤ (low * sigma i) * (upper * Q i j) :=
        mul_mono_l (hrelOut i hi j hj)
          (ScalarOrder.mul_nonneg hlo0 (hsigma.1 i (by simp [hi])))
      _ = _ := by grind only
  have hin : (ell*high) * flow B A Q sigma ≤ flow B A P b := by
    unfold flow
    rw [← ssum_scale]
    apply ssum_mono
    intro i hi
    rw [← ssum_scale]
    apply ssum_mono
    intro j hj
    calc
      _ = (high * sigma i) * (ell * Q i j) := by grind only
      _ ≤ (high * sigma i) * P i j :=
        mul_mono_l (hrelIn i hi j hj)
          (ScalarOrder.mul_nonneg hhi0 (hsigma.1 i (by simp [hi])))
      _ ≤ b i * P i j := mul_mono_r (hhi i hi) (hP.1 i j)
  rw [stationary_cut A B Q sigma hQ hstat] at hin
  have hbalance := cut_balance A B P b hP
  rw [hbalance] at hdefect
  have hsum := ScalarOrder.add_le_add hout hdefect
  have he : flow A B P b + (flow B A P b - flow A B P b) = flow B A P b :=
    by grind only
  rw [he] at hsum
  exact ScalarOrder.le_trans hin hsum

/-- Principal candidate cut interface for the actual padded law. The actual
    residual bound is proved above, rather than accepted as an assumption. -/
theorem padded_cut_certificate (A B : List V) (P Q : V → V → R)
    (xi sigma : V → R) (z ell upper low high : R) (H : Nat)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (hP : Stochastic (A++B) P)
    (hxi : Probability (A++B) xi) (hglobal : ∀ i, 0 ≤ xi i)
    (hQ : Stochastic (A++B) Q) (hsigma : Probability (A++B) sigma)
    (hstat : ∀ i, i ∈ A++B → row (A++B) Q sigma i = sigma i)
    (hlo0 : 0 ≤ low) (hhi0 : 0 ≤ high) (hell : 0 ≤ ell) (hu : 0 ≤ upper)
    (hrelIn : ∀ i, i ∈ B → ∀ j, j ∈ A → ell * Q i j ≤ reset P xi z i j)
    (hrelOut : ∀ i, i ∈ A → ∀ j, j ∈ B → reset P xi z i j ≤ upper * Q i j)
    (hlo : ∀ i, i ∈ A → padded (A++B) P xi z H i ≤ low * sigma i)
    (hhi : ∀ i, i ∈ B → high * sigma i ≤ padded (A++B) P xi z H i) :
    (ell*high) * flow A B Q sigma ≤
      (upper*low) * flow A B Q sigma + decay (1-z) (H+1) := by
  exact cut_step A B (reset P xi z) Q (padded (A++B) P xi z H) sigma
    ell upper low high (decay (1-z) (H+1))
    (reset_stochastic (A++B) P xi z hz hz1 hP hxi hglobal) hQ
    (padded_probability (A++B) P xi z hz hz1 hP hxi H)
    hsigma hstat hlo0 hhi0 hell hu hrelIn hrelOut hlo hhi
    (padded_defect_upper A B P xi z hz hz1 hP hxi H)

#print axioms padded_cut_certificate

end Scientific.Inference.CSP0028FinitePrefixCut

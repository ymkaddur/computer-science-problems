import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# Occupation and absorption certificates

Finite algebraic interface for the direct affine indistinguishability
chart. The transient occupation equation and row conservation determine
the total exit flux. One class-exit equation and one coordinate of each
normalized stationary equation are redundant. No reset parameter occurs.

Working formalization; not kernel-checked. The finite visit identities
and forward-support obstruction below give a direct alternative to
inverting the transient block. Graph decomposition, real convergence,
and sparse formation are separate mathematical obligations.
-/

namespace Scientific.Inference.Occupation

open scoped BigOperators

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {T C : Type*} [Fintype T] [Fintype C]

def occupation (ξ x : T → K) (Q : T → T → K) : Prop :=
  ∀ j, x j = ξ j + ∑ i, x i * Q i j

def exitFlux (x : T → K) (R : T → C → K) (c : C) : K :=
  ∑ i, x i * R i c

/-- Finite conservation: the sum of exit fluxes equals the initial
transient mass, using the exact occupation equation. -/
theorem total_exit (ξ x : T → K) (Q : T → T → K) (R : T → C → K)
    (hocc : occupation ξ x Q)
    (hrows : ∀ i, (∑ j, Q i j) + (∑ c, R i c) = 1) :
    (∑ c, exitFlux x R c) = ∑ i, ξ i := by
  classical
  have hQ : (∑ j, ∑ i, x i * Q i j) =
      ∑ i, x i * (∑ j, Q i j) := by
    rw [Finset.sum_comm]
    simp only [Finset.mul_sum]
  have hR : (∑ c, exitFlux x R c) =
      ∑ i, x i * (∑ c, R i c) := by
    unfold exitFlux
    rw [Finset.sum_comm]
    simp only [Finset.mul_sum]
  have ho : (∑ i, x i) = (∑ i, ξ i) +
      ∑ i, x i * (∑ j, Q i j) := by
    calc
      (∑ j, x j) = ∑ j, (ξ j + ∑ i, x i * Q i j) :=
        Finset.sum_congr rfl (fun j _ => hocc j)
      _ = _ := by rw [Finset.sum_add_distrib, hQ]
  have hc : (∑ i, x i * (∑ j, Q i j)) +
      (∑ i, x i * (∑ c, R i c)) = ∑ i, x i := by
    calc
      _ = ∑ i, x i * ((∑ j, Q i j) + (∑ c, R i c)) := by
        simp only [mul_add, Finset.sum_add_distrib]
      _ = _ := Finset.sum_congr rfl (fun i _ => by rw [hrows i, mul_one])
  rw [hR]
  linarith

/-- Equal totals and equality away from one index determine that index. -/
theorem equal_of_sum_and_except {I : Type*} [Fintype I] (last : I)
    (f g : I → K)
    (hs : (∑ i, f i) = ∑ i, g i)
    (he : ∀ i, i ≠ last → f i = g i) :
    f = g := by
  classical
  have hzero : (∑ i, (f i - g i)) = 0 := by
    rw [Finset.sum_sub_distrib, hs, sub_self]
  have hone : (∑ i, (f i - g i)) = f last - g last := by
    apply Finset.sum_eq_single last
    · intro i _ hi
      rw [he i hi, sub_self]
    · simp
  funext i
  by_cases hi : i = last
  · subst i
    linarith
  · exact he i hi

/-- An occupation chart can omit one exit-flux equation. -/
theorem exit_chart_complete (last : C) (ξ x : T → K)
    (Q₁ Q₂ : T → T → K) (R₁ R₂ : T → C → K)
    (ho₁ : occupation ξ x Q₁) (ho₂ : occupation ξ x Q₂)
    (hr₁ : ∀ i, (∑ j, Q₁ i j) + (∑ c, R₁ i c) = 1)
    (hr₂ : ∀ i, (∑ j, Q₂ i j) + (∑ c, R₂ i c) = 1)
    (he : ∀ c, c ≠ last → exitFlux x R₁ c = exitFlux x R₂ c) :
    exitFlux x R₁ = exitFlux x R₂ := by
  apply equal_of_sum_and_except last
  · exact (total_exit ξ x Q₁ R₁ ho₁ hr₁).trans
      (total_exit ξ x Q₂ R₂ ho₂ hr₂).symm
  · exact he

/-- A normalized closed-class stationarity test likewise needs only
all but one coordinate of the stationary equation. -/
theorem stationary_chart_complete {I : Type*} [Fintype I]
    (last : I) (σ : I → K) (P : I → I → K)
    (hrows : ∀ i, (∑ j, P i j) = 1)
    (he : ∀ j, j ≠ last → (∑ i, σ i * P i j) = σ j) :
    ∀ j, (∑ i, σ i * P i j) = σ j := by
  classical
  have hs : (∑ j, ∑ i, σ i * P i j) = ∑ i, σ i := by
    calc
      _ = ∑ i, ∑ j, σ i * P i j := by rw [Finset.sum_comm]
      _ = ∑ i, σ i * (∑ j, P i j) := by simp only [Finset.mul_sum]
      _ = _ := Finset.sum_congr rfl (fun i _ => by rw [hrows i, mul_one])
  have h := equal_of_sum_and_except last (fun j => ∑ i, σ i * P i j) σ hs he
  intro j
  exact congrFun h j

/-- Row propagation by a nonnegative transient block. -/
def rowStep (Q : T → T → K) (v : T → K) (j : T) : K :=
  ∑ i, v i * Q i j

def advance (Q : T → T → K) (v : T → K) : ℕ → T → K
  | 0 => v
  | n + 1 => rowStep Q (advance Q v n)

theorem advance_nonnegative (Q : T → T → K) (v : T → K)
    (hQ : ∀ i j, 0 ≤ Q i j) (hv : ∀ i, 0 ≤ v i) :
    ∀ n j, 0 ≤ advance Q v n j := by
  intro n
  induction n with
  | zero => exact hv
  | succ n ih =>
    intro j
    change 0 ≤ ∑ i, advance Q v n i * Q i j
    exact Finset.sum_nonneg (fun i _ => mul_nonneg (ih i) (hQ i j))

/-- Propagate the occupation equation for any finite horizon. -/
theorem occupation_step (ξ x : T → K) (Q : T → T → K)
    (ho : occupation ξ x Q) :
    ∀ n j, advance Q x n j =
      advance Q ξ n j + advance Q x (n + 1) j := by
  intro n
  induction n with
  | zero =>
    intro j
    exact ho j
  | succ n ih =>
    intro j
    change (∑ i, advance Q x n i * Q i j) =
      (∑ i, advance Q ξ n i * Q i j) +
      (∑ i, advance Q x (n + 1) i * Q i j)
    calc
      _ = ∑ i, (advance Q ξ n i + advance Q x (n + 1) i) * Q i j :=
        Finset.sum_congr rfl (fun i _ => by rw [ih i])
      _ = _ := by simp only [add_mul, Finset.sum_add_distrib]

/-- A finite occupation certificate controls every finite visit sum,
with an exact nonnegative remainder, without a matrix inverse. -/
theorem occupation_prefix_eq (ξ x : T → K) (Q : T → T → K)
    (ho : occupation ξ x Q) :
    ∀ n j, (∑ t ∈ Finset.range n, advance Q ξ t j) +
      advance Q x n j = x j := by
  intro n
  induction n with
  | zero =>
    intro j
    simp [advance]
  | succ n ih =>
    intro j
    rw [Finset.sum_range_succ]
    linarith [ih j, occupation_step ξ x Q ho n j]

theorem occupation_prefix_le (ξ x : T → K) (Q : T → T → K)
    (ho : occupation ξ x Q) (hQ : ∀ i j, 0 ≤ Q i j)
    (hx : ∀ i, 0 ≤ x i) (n : ℕ) (j : T) :
    (∑ t ∈ Finset.range n, advance Q ξ t j) ≤ x j := by
  linarith [occupation_prefix_eq ξ x Q ho n j,
    advance_nonnegative Q x hQ hx n j]

/-- A finite path using only strictly positive matrix entries. -/
inductive PositivePath (Q : T → T → K) : T → T → Prop
  | refl (i : T) : PositivePath Q i i
  | tail {i j k : T} : PositivePath Q i j → 0 < Q j k → PositivePath Q i k

/-- No nonnegative invariant row can have mass on a block in which
every state can reach a row with strictly positive exit probability.
This only uses conservation and forward closure of positive support. -/
theorem invariant_zero_of_paths_to_exit (d : T → K) (Q : T → T → K)
    (leak : T → K) (hd : ∀ i, 0 ≤ d i)
    (hQ : ∀ i j, 0 ≤ Q i j) (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, (∑ j, Q i j) + leak i = 1)
    (hs : ∀ j, d j = rowStep Q d j)
    (hpath : ∀ i, ∃ j, PositivePath Q i j ∧ 0 < leak j) :
    ∀ i, d i = 0 := by
  classical
  have ho : occupation (fun _ => 0) d Q := by
    intro j
    simpa [rowStep] using hs j
  have hr : ∀ i, (∑ j, Q i j) + (∑ _ : Unit, leak i) = 1 := by
    intro i
    simpa using hrows i
  have hz : (∑ i, d i * leak i) = 0 := by
    simpa [exitFlux] using
      (total_exit (C := Unit) (fun _ => 0) d Q (fun i _ => leak i) ho hr)
  have hstep : ∀ i j, 0 < d i → 0 < Q i j → 0 < d j := by
    intro i j hi hij
    rw [hs j]
    exact lt_of_lt_of_le (mul_pos hi hij)
      (Finset.single_le_sum (f := fun k => d k * Q k j)
        (fun k _ => mul_nonneg (hd k) (hQ k j)) (Finset.mem_univ i))
  have hforward : ∀ {i j}, PositivePath Q i j → 0 < d i → 0 < d j := by
    intro i j hp
    induction hp with
    | refl i => exact fun h => h
    | tail _ hq ih => exact fun h => hstep _ _ (ih h) hq
  intro i
  by_contra hn
  have hi : 0 < d i := lt_of_le_of_ne (hd i) (Ne.symm hn)
  obtain ⟨j, hj, hjl⟩ := hpath i
  have hp := mul_pos (hforward hj hi) hjl
  have hb : d j * leak j ≤ ∑ k, d k * leak k :=
    Finset.single_le_sum (fun k _ => mul_nonneg (hd k) (hl k)) (Finset.mem_univ j)
  rw [hz] at hb
  exact (not_lt_of_ge hb) hp

/-- A bounded visit limit satisfying the occupation equation equals
the supplied certificate. The limit construction is a separate real
analysis step; no inverse or spectral theorem is used here. -/
theorem occupation_eq_of_dominated_solution (ξ x y : T → K)
    (Q : T → T → K) (leak : T → K)
    (hx : occupation ξ x Q) (hy : occupation ξ y Q)
    (hyx : ∀ i, y i ≤ x i) (hQ : ∀ i j, 0 ≤ Q i j)
    (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, (∑ j, Q i j) + leak i = 1)
    (hpath : ∀ i, ∃ j, PositivePath Q i j ∧ 0 < leak j) :
    y = x := by
  let d : T → K := fun i => x i - y i
  have hd : ∀ i, 0 ≤ d i := fun i => sub_nonneg.mpr (hyx i)
  have hs : ∀ j, d j = rowStep Q d j := by
    intro j
    change x j - y j = ∑ i, (x i - y i) * Q i j
    simp only [sub_mul, Finset.sum_sub_distrib]
    linarith [hx j, hy j]
  have hz := invariant_zero_of_paths_to_exit d Q leak hd hQ hl hrows hs hpath
  funext i
  have hi := hz i
  dsimp [d] at hi
  linarith

end Scientific.Inference.Occupation

#print axioms Scientific.Inference.Occupation.exit_chart_complete
#print axioms Scientific.Inference.Occupation.stationary_chart_complete
#print axioms Scientific.Inference.Occupation.occupation_prefix_le
#print axioms Scientific.Inference.Occupation.occupation_eq_of_dominated_solution

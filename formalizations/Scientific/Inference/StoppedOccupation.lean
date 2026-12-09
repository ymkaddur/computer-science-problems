import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Stopped occupation and trace certificates

Finite algebra for stopped finite-state episodes.  The first theorem turns
the one-step survival/exit recurrence into the exact truncated occupation
identity.  The second layer factors the stationarity defect of a lifted
occupation measure through the embedded chain.  The final layer gives the
two resolvent calculations behind the trace-chain correspondence.

The probabilistic instantiation still has to prove the survival/exit
recurrence from a genuine stopping time and pass to the integrable limit.
This file is a working formalization candidate and is not yet kernel-checked.
-/

namespace Scientific.Inference.StoppedOccupation

open scoped BigOperators

noncomputable def push {A B : Type*} [Fintype A]
    (μ : A → ℚ) (K : A → B → ℚ) : B → ℚ :=
  fun y => ∑ x, μ x * K x y

noncomputable def comp {A B C : Type*} [Fintype B]
    (K : A → B → ℚ) (L : B → C → ℚ) : A → C → ℚ :=
  fun x z => ∑ y, K x y * L y z

noncomputable def occupationPrefix {X : Type*} [Fintype X]
    (N : ℕ) (active : ℕ → X → ℚ) : X → ℚ :=
  fun x => ∑ t in Finset.range N, active t x

noncomputable def exitPrefix {X : Type*} [Fintype X]
    (N : ℕ) (exit : ℕ → X → ℚ) : X → ℚ :=
  fun x => ∑ t in Finset.range N, exit t x

theorem push_comp {A B C : Type*} [Fintype A] [Fintype B]
    (μ : A → ℚ) (K : A → B → ℚ) (L : B → C → ℚ) :
    push (push μ K) L = push μ (comp K L) := by
  classical
  funext z
  simp only [push, comp, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x hx
  apply Finset.sum_congr rfl
  intro y hy
  ring

theorem comp_assoc {A B C D : Type*} [Fintype B] [Fintype C]
    (K : A → B → ℚ) (L : B → C → ℚ) (M : C → D → ℚ) :
    comp (comp K L) M = comp K (comp L M) := by
  classical
  funext x z
  simp only [comp, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y hy
  apply Finset.sum_congr rfl
  intro w hw
  ring

theorem sum_succ_range (f : ℕ → ℚ) (N : ℕ) :
    (∑ t in Finset.range N, f (t + 1)) =
      (∑ t in Finset.range N, f t) - f 0 + f N := by
  induction N with
  | zero => simp
  | succ N ih =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]
      ring

/-- Finite-horizon stopped occupation balance.  `active t x` is the mass
still active at state `x` just before transition `t`; `exit t x` is the mass
that exits at state `x` on that transition. -/
theorem truncated_balance {X : Type*} [Fintype X]
    (N : ℕ) (active exit : ℕ → X → ℚ) (P : X → X → ℚ)
    (hstep : ∀ t y, t < N →
      push (active t) P y = active (t + 1) y + exit t y) :
    ∀ y, push (occupationPrefix N active) P y =
      occupationPrefix N active y - active 0 y + active N y +
        exitPrefix N exit y := by
  classical
  intro y
  calc
    push (occupationPrefix N active) P y =
        ∑ t in Finset.range N, push (active t) P y := by
      simp only [push, occupationPrefix, Finset.sum_mul]
      rw [Finset.sum_comm]
    _ = ∑ t in Finset.range N,
        (active (t + 1) y + exit t y) := by
      apply Finset.sum_congr rfl
      intro t ht
      exact hstep t y (Finset.mem_range.mp ht)
    _ = occupationPrefix N active y - active 0 y + active N y +
        exitPrefix N exit y := by
      simp only [occupationPrefix, exitPrefix]
      rw [Finset.sum_add_distrib, sum_succ_range]

/-- Algebraic form of the integrable stopped-episode identity
`V P = V - A + Q A`. -/
def regenerativeBalance {I X : Type*} [Fintype I] [Fintype X]
    (V A : I → X → ℚ) (Q : I → I → ℚ) (P : X → X → ℚ) : Prop :=
  ∀ i y, push (V i) P y = V i y - A i y + comp Q A i y

/-- The ordinary-chain stationarity defect of an occupation lift is exactly
the embedded-chain defect pushed through the entry map. -/
theorem regenerative_defect {I X : Type*} [Fintype I] [Fintype X]
    (ρ : I → ℚ) (V A : I → X → ℚ)
    (Q : I → I → ℚ) (P : X → X → ℚ)
    (hbal : regenerativeBalance V A Q P) :
    ∀ y, push (push ρ V) P y - push ρ V y =
      push (fun i => push ρ Q i - ρ i) A y := by
  classical
  intro y
  rw [push_comp]
  simp only [push, comp]
  calc
    (∑ i, ρ i * (∑ x, V i x * P x y)) - ∑ i, ρ i * V i y =
        (∑ i, ρ i * (V i y - A i y + comp Q A i y)) -
          ∑ i, ρ i * V i y := by
      have hs : (∑ i, ρ i * (∑ x, V i x * P x y)) =
          ∑ i, ρ i * (V i y - A i y + comp Q A i y) := by
        apply Finset.sum_congr rfl
        intro i hi
        rw [hbal i y]
      exact congrArg (fun z : ℚ => z - ∑ i, ρ i * V i y) hs
    _ = ∑ i, (push ρ Q i - ρ i) * A i y := by
      simp only [mul_add, mul_sub, Finset.sum_add_distrib,
        Finset.sum_sub_distrib, comp, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      ring

/-- A stationary law of the embedded chain lifts to an invariant ordinary
occupation measure.  No duration/exit independence is used. -/
theorem regenerative_stationary_lift {I X : Type*}
    [Fintype I] [Fintype X]
    (ρ : I → ℚ) (V A : I → X → ℚ)
    (Q : I → I → ℚ) (P : X → X → ℚ)
    (hbal : regenerativeBalance V A Q P)
    (hρ : push ρ Q = ρ) :
    push (push ρ V) P = push ρ V := by
  classical
  funext y
  have h := regenerative_defect ρ V A Q P hbal y
  have hz : push (fun i => push ρ Q i - ρ i) A y = 0 := by
    simp [hρ]
  linarith

noncomputable def traceTransient {E T : Type*} [Fintype T]
    (C : E → T → ℚ) (N : T → T → ℚ) : E → T → ℚ :=
  comp C N

noncomputable def traceKernel {E T : Type*} [Fintype T]
    (D : E → E → ℚ) (C : E → T → ℚ)
    (N : T → T → ℚ) (B : T → E → ℚ) : E → E → ℚ :=
  fun e f => D e f + comp (comp C N) B e f

/-- Composing a right resolvent equation `N = I + NQ` with the entry block
gives the transient part of the trace occupation balance. -/
theorem trace_transient_balance {E T : Type*} [Fintype T]
    (C : E → T → ℚ) (N Q : T → T → ℚ)
    (hN : ∀ u v, N u v = (if u = v then 1 else 0) + comp N Q u v) :
    ∀ e v, C e v + comp (comp C N) Q e v = comp C N e v := by
  classical
  intro e v
  rw [comp_assoc]
  simp only [comp]
  calc
    C e v + ∑ u, C e u * (∑ w, N u w * Q w v) =
        ∑ u, C e u * ((if u = v then 1 else 0) + comp N Q u v) := by
      simp only [mul_add, Finset.sum_add_distrib]
      simp [comp]
    _ = ∑ u, C e u * N u v := by
      apply Finset.sum_congr rfl
      intro u hu
      rw [hN u v]

/-- The entry block of the trace occupation balance is the definition of the
first-return kernel. -/
theorem trace_entry_balance {E T : Type*} [Fintype T]
    (D : E → E → ℚ) (C : E → T → ℚ)
    (N : T → T → ℚ) (B : T → E → ℚ) :
    ∀ e f, D e f + comp (comp C N) B e f = traceKernel D C N B e f := by
  intro e f
  rfl

/-- A stationary law of the first-return trace kernel gives stationary entry
and transient blocks of the original chain. -/
theorem trace_stationary_lift {E T : Type*} [Fintype E] [Fintype T]
    (π : E → ℚ) (D : E → E → ℚ) (C : E → T → ℚ)
    (B : T → E → ℚ) (Q N : T → T → ℚ)
    (hN : ∀ u v, N u v = (if u = v then 1 else 0) + comp N Q u v)
    (hπ : push π (traceKernel D C N B) = π) :
    (∀ f, push π D f + push (push π (comp C N)) B f = π f) ∧
    (∀ v, push π C v + push (push π (comp C N)) Q v =
      push π (comp C N) v) := by
  classical
  constructor
  · intro f
    have hcB : push (push π (comp C N)) B f =
        push π (comp (comp C N) B) f := by
      exact congrFun (push_comp π (comp C N) B) f
    rw [hcB]
    have hp := congrFun hπ f
    simpa [traceKernel, push, Finset.sum_add_distrib, mul_add,
      Finset.mul_sum] using hp
  · intro v
    have hCQ := trace_transient_balance C N Q hN
    have hcQ : push (push π (comp C N)) Q v =
        push π (comp (comp C N) Q) v := by
      exact congrFun (push_comp π (comp C N) Q) v
    rw [hcQ]
    simp only [push]
    calc
      (∑ e, π e * C e v) +
          ∑ e, π e * comp (comp C N) Q e v =
          ∑ e, π e * (C e v + comp (comp C N) Q e v) := by
        simp only [mul_add, Finset.sum_add_distrib]
      _ = ∑ e, π e * comp C N e v := by
        apply Finset.sum_congr rfl
        intro e he
        rw [hCQ e v]

/-- The left resolvent equation `N = I + QN` solves every finite occupation
equation `z = w + zQ` without expanding a geometric series. -/
theorem resolvent_solve {T : Type*} [Fintype T]
    (z w : T → ℚ) (Q N : T → T → ℚ)
    (hN : ∀ u v, N u v = (if u = v then 1 else 0) + comp Q N u v)
    (hz : ∀ v, z v = w v + push z Q v) :
    z = push w N := by
  classical
  funext v
  have hZN : push z N v = z v + push z (comp Q N) v := by
    simp only [push]
    calc
      ∑ u, z u * N u v =
          ∑ u, z u * ((if u = v then 1 else 0) + comp Q N u v) := by
        apply Finset.sum_congr rfl
        intro u hu
        rw [hN u v]
      _ = z v + ∑ u, z u * comp Q N u v := by
        simp only [mul_add, Finset.sum_add_distrib]
        simp
  have hrec : push z N v = push w N v + push (push z Q) N v := by
    simp only [push]
    calc
      ∑ u, z u * N u v =
          ∑ u, (w u + push z Q u) * N u v := by
        apply Finset.sum_congr rfl
        intro u hu
        rw [hz u]
      _ = (∑ u, w u * N u v) + ∑ u, push z Q u * N u v := by
        simp only [add_mul, Finset.sum_add_distrib]
  have hassoc : push (push z Q) N v = push z (comp Q N) v :=
    congrFun (push_comp z Q N) v
  rw [hassoc] at hrec
  linarith

/-- Every stationary block law of the original chain restricts to a
stationary trace law, and its transient block is reconstructed by the same
occupation lift. -/
theorem trace_stationary_restrict {E T : Type*} [Fintype E] [Fintype T]
    (μE : E → ℚ) (μT : T → ℚ)
    (D : E → E → ℚ) (C : E → T → ℚ)
    (B : T → E → ℚ) (Q N : T → T → ℚ)
    (hN : ∀ u v, N u v = (if u = v then 1 else 0) + comp Q N u v)
    (hE : ∀ f, μE f = push μE D f + push μT B f)
    (hT : ∀ v, μT v = push μE C v + push μT Q v) :
    μT = push μE (comp C N) ∧
      push μE (traceKernel D C N B) = μE := by
  classical
  have hsolve : μT = push (push μE C) N :=
    resolvent_solve μT (push μE C) Q N hN hT
  have hcomp : push (push μE C) N = push μE (comp C N) :=
    push_comp μE C N
  have hμT : μT = push μE (comp C N) := hsolve.trans hcomp
  constructor
  · exact hμT
  · funext f
    have hentry := hE f
    rw [hμT] at hentry
    have hcB : push (push μE (comp C N)) B f =
        push μE (comp (comp C N) B) f :=
      congrFun (push_comp μE (comp C N) B) f
    rw [hcB] at hentry
    simpa [traceKernel, push, Finset.sum_add_distrib, mul_add,
      Finset.mul_sum] using hentry.symm

end Scientific.Inference.StoppedOccupation

#print axioms Scientific.Inference.StoppedOccupation.truncated_balance
#print axioms Scientific.Inference.StoppedOccupation.regenerative_stationary_lift
#print axioms Scientific.Inference.StoppedOccupation.trace_stationary_lift
#print axioms Scientific.Inference.StoppedOccupation.trace_stationary_restrict

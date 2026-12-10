import Init
import Scientific.Inference.FiniteReachability
import Scientific.Inference.FinitePacketRatPoissonDoeblin

/-!
# Rational path minorization and finite transient escape

This module closes the finite combinatorial/numerical interfaces left explicit
in the lazy-minorization proof of CSP-0028.  It uses explicit lists and Lean's
kernel rational field.  The declarations prove:

* a lower bound on an exact matrix power from one listed path;
* padding of a path to the common `states.length - 1` horizon by self-loops;
* a uniform entrywise minorant from bounded reachability;
* finite exit/survival conservation for a substochastic kernel; and
* a uniform lower bound on exit probability from a path to positive leak.

The module does not invoke completeness, construct a real stationary law,
define Shannon entropy, or claim the principal CSP-0028 theorem.
-/

namespace Scientific.Inference.FinitePacketRatPathMinorization

open Scientific.Inference.FiniteReachability
open Scientific.Inference.FinitePacketListSumCore
open Scientific.Inference.FinitePacketRatAbsCore
open Scientific.Inference.FinitePacketOccupationRatCore

universe u

def ratPow (x : Rat) : Nat → Rat
  | 0 => 1
  | n + 1 => x * ratPow x n

theorem ratPow_nonneg (x : Rat) (hx : 0 ≤ x) :
    ∀ n, 0 ≤ ratPow x n := by
  intro n
  induction n with
  | zero => exact Rat.le_of_lt (by decide : (0 : Rat) < 1)
  | succ n ih => exact Rat.mul_nonneg hx ih

theorem sumList_zero {S : Type u} (states : List S) :
    sumList states (fun _ => (0 : Rat)) = 0 := by
  induction states with
  | nil => rfl
  | cons a states ih =>
      change (0 : Rat) + sumList states (fun _ => (0 : Rat)) = 0
      rw [ih, Rat.zero_add]

def loopSuffix {S : Type u} (b : S) : Nat → List S
  | 0 => []
  | n + 1 => loopSuffix b n ++ [b]

theorem loopSuffix_length {S : Type u} (b : S) :
    ∀ n, (loopSuffix b n).length = n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih => simp [loopSuffix, ih]

theorem listedPath_append_loop {S : Type u} {edge : S → S → Prop}
    {a b : S} {xs : List S}
    (p : ListedPath edge a xs b) (hbb : edge b b) :
    ListedPath edge a (xs ++ [b]) b := by
  induction p with
  | refl a =>
      simp
      exact ListedPath.cons hbb (ListedPath.refl a)
  | @cons a c b xs hac hcb ih =>
      simp only [List.cons_append]
      exact ListedPath.cons hac (ih hbb)

theorem listedPath_append_loops {S : Type u} {edge : S → S → Prop}
    {a b : S} {xs : List S}
    (p : ListedPath edge a xs b) (hbb : edge b b) :
    ∀ n, ListedPath edge a (xs ++ loopSuffix b n) b := by
  intro n
  induction n with
  | zero => simpa [loopSuffix] using p
  | succ n ih =>
      simpa [loopSuffix, List.append_assoc] using
        listedPath_append_loop ih hbb

theorem path_exists_exact_length_list {S : Type u} {edge : S → S → Prop}
    {a b : S} (p : Path edge a b) (states : List S)
    (cover : ∀ s, s ∈ states) (hbb : edge b b) :
    ∃ xs, ListedPath edge a xs b ∧ xs.length = states.length - 1 := by
  obtain ⟨ys, hp, hlen⟩ := p.exists_bounded_list states cover
  let extra := states.length - 1 - ys.length
  refine ⟨ys ++ loopSuffix b extra,
    listedPath_append_loops hp hbb extra, ?_⟩
  simp [loopSuffix_length, extra]
  omega

def kernelPow {S : Type u} [DecidableEq S] (states : List S)
    (K : S → S → Rat) : Nat → S → S → Rat
  | 0, i, j => if i = j then 1 else 0
  | n + 1, i, j =>
      sumList states (fun k => K i k * kernelPow states K n k j)

theorem kernelPow_nonneg {S : Type u} [DecidableEq S]
    (states : List S) (K : S → S → Rat)
    (hK : ∀ i j, 0 ≤ K i j) :
    ∀ n i j, 0 ≤ kernelPow states K n i j := by
  intro n
  induction n with
  | zero =>
      intro i j
      by_cases h : i = j
      · simp [kernelPow, h]
        exact Rat.le_of_lt (by decide : (0 : Rat) < 1)
      · simp [kernelPow, h]
  | succ n ih =>
      intro i j
      apply sumList_nonneg
      intro k hk
      exact Rat.mul_nonneg (hK i k) (ih k j)

theorem sumList_indicator_eq_one {S : Type u} [DecidableEq S]
    (states : List S) (hnd : states.Nodup) {i : S} (hi : i ∈ states) :
    sumList states (fun j => if i = j then (1 : Rat) else 0) = 1 := by
  induction states with
  | nil => simp at hi
  | cons a states ih =>
      have hparts := List.nodup_cons.mp hnd
      rcases List.mem_cons.mp hi with hia | hi
      · subst i
        have htail :
            sumList states (fun j => if a = j then (1 : Rat) else 0) = 0 := by
          calc
            sumList states (fun j => if a = j then (1 : Rat) else 0) =
                sumList states (fun _ => (0 : Rat)) := by
              apply sumList_congr
              intro j hj
              have hne : a ≠ j := by
                intro haj
                subst j
                exact hparts.1 hj
              simp [hne]
            _ = 0 := sumList_zero states
        simp only [sumList]
        rw [if_true, htail, Rat.add_zero]
      · have hne : i ≠ a := by
          intro hia
          subst i
          exact hparts.1 hi
        simp only [sumList]
        rw [if_neg hne, Rat.zero_add]
        exact ih hparts.2 hi

theorem kernelPow_row_sum {S : Type u} [DecidableEq S]
    (states : List S) (hnd : states.Nodup) (cover : ∀ s, s ∈ states)
    (K : S → S → Rat) (hrows : ∀ i, sumList states (K i) = 1) :
    ∀ n i, sumList states (kernelPow states K n i) = 1 := by
  intro n
  induction n with
  | zero =>
      intro i
      exact sumList_indicator_eq_one states hnd (cover i)
  | succ n ih =>
      intro i
      calc
        sumList states (kernelPow states K (n + 1) i) =
            sumList states (fun j =>
              sumList states (fun k => K i k * kernelPow states K n k j)) := rfl
        _ = sumList states (fun k =>
              sumList states (fun j => K i k * kernelPow states K n k j)) :=
          finite_double_sum_commute states states
            (fun j k => K i k * kernelPow states K n k j)
        _ = sumList states (fun k =>
              K i k * sumList states (kernelPow states K n k)) := by
          apply sumList_congr
          intro k hk
          exact sumList_mul_left states (K i k)
            (kernelPow states K n k)
        _ = sumList states (K i) := by
          apply sumList_congr
          intro k hk
          rw [ih k, Rat.mul_one]
        _ = 1 := hrows i

theorem listedPath_ratPow_le_kernelPow
    {S : Type u} [DecidableEq S]
    (states : List S) (cover : ∀ s, s ∈ states)
    (K : S → S → Rat) (gamma : Rat)
    (hK : ∀ i j, 0 ≤ K i j) (hgamma : 0 ≤ gamma)
    {a b : S} {xs : List S}
    (p : ListedPath (fun i j => gamma ≤ K i j) a xs b) :
    ratPow gamma xs.length ≤ kernelPow states K xs.length a b := by
  induction p with
  | refl a => simp [ratPow, kernelPow]
  | @cons a c b xs hac hcb ih =>
      change gamma * ratPow gamma xs.length ≤
        sumList states (fun k => K a k * kernelPow states K xs.length k b)
      have hfirst : gamma * ratPow gamma xs.length ≤
          K a c * ratPow gamma xs.length :=
        Rat.mul_le_mul_of_nonneg_right hac (ratPow_nonneg gamma hgamma xs.length)
      have hsecond : K a c * ratPow gamma xs.length ≤
          K a c * kernelPow states K xs.length c b :=
        Rat.mul_le_mul_of_nonneg_left ih (hK a c)
      have hsingle : K a c * kernelPow states K xs.length c b ≤
          sumList states (fun k => K a k * kernelPow states K xs.length k b) :=
        sumList_single_le states
          (fun k => K a k * kernelPow states K xs.length k b)
          (cover c)
          (fun k hk => Rat.mul_nonneg (hK a k)
            (kernelPow_nonneg states K hK xs.length k b))
      exact Rat.le_trans hfirst (Rat.le_trans hsecond hsingle)

/-- A fixed-length path minorant.  The explicit self-loop premise is exactly
what lazification supplies; no aperiodicity of the original kernel is assumed. -/
theorem uniform_kernelPow_minorization
    {S : Type u} [DecidableEq S]
    (states : List S) (cover : ∀ s, s ∈ states)
    (K : S → S → Rat) (gamma : Rat)
    (hK : ∀ i j, 0 ≤ K i j) (hgamma : 0 ≤ gamma)
    (reach : ∀ a b, Path (fun i j => gamma ≤ K i j) a b)
    (hloop : ∀ b, gamma ≤ K b b) :
    ∀ a b, ratPow gamma (states.length - 1) ≤
      kernelPow states K (states.length - 1) a b := by
  intro a b
  obtain ⟨xs, hp, hlen⟩ :=
    path_exists_exact_length_list (reach a b) states cover (hloop b)
  simpa [hlen] using
    listedPath_ratPow_le_kernelPow states cover K gamma hK hgamma hp

def exitWithin {S : Type u} (states : List S)
    (Q : S → S → Rat) (leak : S → Rat) : Nat → S → Rat
  | 0, _ => 0
  | n + 1, i =>
      leak i + sumList states (fun j => Q i j * exitWithin states Q leak n j)

def survival {S : Type u} (states : List S)
    (Q : S → S → Rat) : Nat → S → Rat
  | 0, _ => 1
  | n + 1, i =>
      sumList states (fun j => Q i j * survival states Q n j)

theorem exitWithin_nonneg {S : Type u} (states : List S)
    (Q : S → S → Rat) (leak : S → Rat)
    (hQ : ∀ i j, 0 ≤ Q i j) (hleak : ∀ i, 0 ≤ leak i) :
    ∀ n i, 0 ≤ exitWithin states Q leak n i := by
  intro n
  induction n with
  | zero => intro i; exact Rat.le_refl
  | succ n ih =>
      intro i
      exact Rat.add_nonneg (hleak i)
        (sumList_nonneg states
          (fun j => Q i j * exitWithin states Q leak n j)
          (fun j hj => Rat.mul_nonneg (hQ i j) (ih j)))

theorem survival_nonneg {S : Type u} (states : List S)
    (Q : S → S → Rat) (hQ : ∀ i j, 0 ≤ Q i j) :
    ∀ n i, 0 ≤ survival states Q n i := by
  intro n
  induction n with
  | zero => intro i; exact Rat.le_of_lt (by decide : (0 : Rat) < 1)
  | succ n ih =>
      intro i
      exact sumList_nonneg states
        (fun j => Q i j * survival states Q n j)
        (fun j hj => Rat.mul_nonneg (hQ i j) (ih j))

theorem exit_survival_conservation {S : Type u} (states : List S)
    (Q : S → S → Rat) (leak : S → Rat)
    (hrows : ∀ i, sumList states (Q i) + leak i = 1) :
    ∀ n i, exitWithin states Q leak n i + survival states Q n i = 1 := by
  intro n
  induction n with
  | zero =>
      intro i
      change (0 : Rat) + 1 = 1
      exact Rat.zero_add _
  | succ n ih =>
      intro i
      calc
        exitWithin states Q leak (n + 1) i + survival states Q (n + 1) i =
            leak i +
              (sumList states (fun j => Q i j * exitWithin states Q leak n j) +
                sumList states (fun j => Q i j * survival states Q n j)) := by
          simp only [exitWithin, survival]
          exact Rat.add_assoc _ _ _
        _ = leak i + sumList states (fun j =>
              Q i j * exitWithin states Q leak n j +
                Q i j * survival states Q n j) := by
          rw [sumList_add]
        _ = leak i + sumList states (fun j =>
              Q i j * (exitWithin states Q leak n j + survival states Q n j)) := by
          apply congrArg (fun z => leak i + z)
          apply sumList_congr
          intro j hj
          exact (Rat.mul_add _ _ _).symm
        _ = leak i + sumList states (fun j => Q i j) := by
          apply congrArg (fun z => leak i + z)
          apply sumList_congr
          intro j hj
          rw [ih j, Rat.mul_one]
        _ = 1 := by
          rw [Rat.add_comm]
          exact hrows i

theorem listedPath_exit_lower
    {S : Type u} (states : List S) (cover : ∀ s, s ∈ states)
    (Q : S → S → Rat) (leak : S → Rat) (gamma : Rat)
    (hQ : ∀ i j, 0 ≤ Q i j) (hleak : ∀ i, 0 ≤ leak i)
    (hgamma : 0 ≤ gamma)
    {a b : S} {xs : List S}
    (p : ListedPath (fun i j => gamma ≤ Q i j) a xs b)
    (hb : gamma ≤ leak b) :
    ratPow gamma (xs.length + 1) ≤
      exitWithin states Q leak (xs.length + 1) a := by
  induction p with
  | refl a =>
      have hsum : sumList states (fun j => Q a j * 0) = 0 := by
        calc
          sumList states (fun j => Q a j * 0) =
              sumList states (fun _ => (0 : Rat)) := by
            apply sumList_congr
            intro j hj
            exact Rat.mul_zero _
          _ = 0 := sumList_zero states
      change gamma * 1 ≤ leak a + sumList states (fun j => Q a j * 0)
      rw [Rat.mul_one, hsum, Rat.add_zero]
      exact hb
  | @cons a c b xs hac hcb ih =>
      change gamma * ratPow gamma (xs.length + 1) ≤
        leak a + sumList states (fun k =>
          Q a k * exitWithin states Q leak (xs.length + 1) k)
      have hfirst : gamma * ratPow gamma (xs.length + 1) ≤
          Q a c * ratPow gamma (xs.length + 1) :=
        Rat.mul_le_mul_of_nonneg_right hac
          (ratPow_nonneg gamma hgamma (xs.length + 1))
      have hsecond : Q a c * ratPow gamma (xs.length + 1) ≤
          Q a c * exitWithin states Q leak (xs.length + 1) c :=
        Rat.mul_le_mul_of_nonneg_left (ih hb) (hQ a c)
      have hsingle : Q a c * exitWithin states Q leak (xs.length + 1) c ≤
          sumList states (fun k =>
            Q a k * exitWithin states Q leak (xs.length + 1) k) :=
        sumList_single_le states
          (fun k => Q a k * exitWithin states Q leak (xs.length + 1) k)
          (cover c)
          (fun k hk => Rat.mul_nonneg (hQ a k)
            (exitWithin_nonneg states Q leak hQ hleak (xs.length + 1) k))
      have hleSum := Rat.le_trans hfirst (Rat.le_trans hsecond hsingle)
      exact Rat.le_trans hleSum
        (rat_le_add_left (leak a)
          (sumList states (fun k =>
            Q a k * exitWithin states Q leak (xs.length + 1) k))
          (hleak a))

/-- Every state exits within the common finite horizon with at least the
displayed path product.  The path may have length zero; padding uses the
explicit self-loop lower bound. -/
theorem uniform_exit_minorization
    {S : Type u} (states : List S) (cover : ∀ s, s ∈ states)
    (Q : S → S → Rat) (leak : S → Rat) (gamma : Rat)
    (hQ : ∀ i j, 0 ≤ Q i j) (hleak : ∀ i, 0 ≤ leak i)
    (hgamma : 0 ≤ gamma)
    (hloop : ∀ i, gamma ≤ Q i i)
    (reachLeak : ∀ a, ∃ b,
      Path (fun i j => gamma ≤ Q i j) a b ∧ gamma ≤ leak b) :
    ∀ a, ratPow gamma states.length ≤
      exitWithin states Q leak states.length a := by
  intro a
  obtain ⟨b, hp, hb⟩ := reachLeak a
  obtain ⟨xs, hlisted, hlen⟩ :=
    path_exists_exact_length_list hp states cover (hloop b)
  have hlower := listedPath_exit_lower states cover Q leak gamma
    hQ hleak hgamma hlisted hb
  have hnonempty : 0 < states.length := by
    cases states with
    | nil =>
        have ha := cover a
        simp at ha
    | cons s ss => simp
  have hlenEq : states.length - 1 + 1 = states.length := by omega
  rw [hlen, hlenEq] at hlower
  exact hlower

theorem uniform_survival_boundary
    {S : Type u} (states : List S) (cover : ∀ s, s ∈ states)
    (Q : S → S → Rat) (leak : S → Rat) (gamma : Rat)
    (hQ : ∀ i j, 0 ≤ Q i j) (hleak : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, sumList states (Q i) + leak i = 1)
    (hgamma : 0 ≤ gamma)
    (hloop : ∀ i, gamma ≤ Q i i)
    (reachLeak : ∀ a, ∃ b,
      Path (fun i j => gamma ≤ Q i j) a b ∧ gamma ≤ leak b) :
    ∀ a, ratPow gamma states.length + survival states Q states.length a ≤ 1 := by
  intro a
  have hexit := uniform_exit_minorization states cover Q leak gamma
    hQ hleak hgamma hloop reachLeak a
  have hsum := exit_survival_conservation states Q leak hrows states.length a
  have hadd := Rat.add_le_add_right
    (a := ratPow gamma states.length)
    (b := exitWithin states Q leak states.length a)
    (c := survival states Q states.length a)
  exact hsum ▸ (hadd.mpr hexit)

#print axioms Scientific.Inference.FinitePacketRatPathMinorization.uniform_kernelPow_minorization
#print axioms Scientific.Inference.FinitePacketRatPathMinorization.kernelPow_row_sum
#print axioms Scientific.Inference.FinitePacketRatPathMinorization.exit_survival_conservation
#print axioms Scientific.Inference.FinitePacketRatPathMinorization.uniform_exit_minorization
#print axioms Scientific.Inference.FinitePacketRatPathMinorization.uniform_survival_boundary

end Scientific.Inference.FinitePacketRatPathMinorization

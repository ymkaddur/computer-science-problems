import Init
import Scientific.Inference.FinitePacketRatPoissonDoeblin

/-!
# Rational finite-prefix bounds from eventual reader cutoffs

This module isolates the finite arithmetic used after a pointwise `limsup`
bound has supplied one cutoff for each fixed input law.  It does not formalize
topological `limsup`; it proves that nonnegative/unit-bounded early terms cost
at most their finite prefix length and that the eventual tail bounds average as
claimed.
-/

namespace Scientific.Inference.FinitePacketRatTemporalCutoff

open Scientific.Inference.FinitePacketRatPoissonDoeblin
open Scientific.Inference.FinitePacketRatAbsCore

def natScale (x : Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => natScale x n + x

def prefixSum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => prefixSum f n + f n

def tailSum (f : Nat → Rat) (T : Nat) : Nat → Rat
  | 0 => 0
  | n + 1 => tailSum f T n + f (T + n)

theorem natScale_nonneg (x : Rat) (hx : 0 ≤ x) :
    ∀ n, 0 ≤ natScale x n := by
  intro n
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih => exact Rat.add_nonneg ih hx

theorem prefixSum_nonneg (f : Nat → Rat) (hf : ∀ n, 0 ≤ f n) :
    ∀ n, 0 ≤ prefixSum f n := by
  intro n
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih => exact Rat.add_nonneg ih (hf n)

theorem prefixSum_tailSum (f : Nat → Rat) (T : Nat) :
    ∀ n, prefixSum f (T + n) = prefixSum f T + tailSum f T n := by
  intro n
  induction n with
  | zero =>
      change prefixSum f T = prefixSum f T + 0
      exact (Rat.add_zero _).symm
  | succ n ih =>
      change prefixSum f (T + n) + f (T + n) =
        prefixSum f T + (tailSum f T n + f (T + n))
      rw [ih]
      exact Rat.add_assoc _ _ _

theorem tailSum_lower (f : Nat → Rat) (T : Nat) (c : Rat)
    (htail : ∀ t, T ≤ t → c ≤ f t) :
    ∀ n, natScale c n ≤ tailSum f T n := by
  intro n
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih =>
      calc
        natScale c (n + 1) = natScale c n + c := rfl
        _ ≤ tailSum f T n + c :=
          (Rat.add_le_add_right (c := c)).2 ih
        _ ≤ tailSum f T n + f (T + n) :=
          (Rat.add_le_add_left (c := tailSum f T n)).2
            (htail (T + n) (by omega))
        _ = tailSum f T (n + 1) := rfl

theorem tailSum_upper (f : Nat → Rat) (T : Nat) (d : Rat)
    (htail : ∀ t, T ≤ t → f t ≤ d) :
    ∀ n, tailSum f T n ≤ natScale d n := by
  intro n
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih =>
      calc
        tailSum f T (n + 1) = tailSum f T n + f (T + n) := rfl
        _ ≤ natScale d n + f (T + n) :=
          (Rat.add_le_add_right (c := f (T + n))).2 ih
        _ ≤ natScale d n + d :=
          (Rat.add_le_add_left (c := natScale d n)).2
            (htail (T + n) (by omega))
        _ = natScale d (n + 1) := rfl

theorem prefixSum_le_natScale_one (f : Nat → Rat)
    (hf : ∀ n, f n ≤ 1) :
    ∀ n, prefixSum f n ≤ natScale 1 n := by
  intro n
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih =>
      calc
        prefixSum f (n + 1) = prefixSum f n + f n := rfl
        _ ≤ natScale 1 n + f n :=
          (Rat.add_le_add_right (c := f n)).2 ih
        _ ≤ natScale 1 n + 1 :=
          (Rat.add_le_add_left (c := natScale 1 n)).2 (hf n)
        _ = natScale 1 (n + 1) := rfl

/-- After a cutoff `T`, `n` tail terms each at least `c` contribute at least
`n • c`; the arbitrary early prefix costs nothing because it is nonnegative. -/
theorem cutoff_prefix_lower (f : Nat → Rat) (T : Nat) (c : Rat)
    (hf : ∀ n, 0 ≤ f n)
    (htail : ∀ t, T ≤ t → c ≤ f t) :
    ∀ n, natScale c n ≤ prefixSum f (T + n) := by
  intro n
  rw [prefixSum_tailSum]
  exact Rat.le_trans (tailSum_lower f T c htail n)
    (rat_le_add_left (prefixSum f T) (tailSum f T n)
      (prefixSum_nonneg f hf T))

/-- Before the cutoff, at most `T` unit-bounded terms are paid; after it, the
`n` tail terms are each at most `d`. -/
theorem cutoff_prefix_upper (f : Nat → Rat) (T : Nat) (d : Rat)
    (hf : ∀ n, f n ≤ 1)
    (htail : ∀ t, T ≤ t → f t ≤ d) :
    ∀ n, prefixSum f (T + n) ≤ natScale 1 T + natScale d n := by
  intro n
  rw [prefixSum_tailSum]
  calc
    prefixSum f T + tailSum f T n ≤
        natScale 1 T + tailSum f T n :=
      (Rat.add_le_add_right (c := tailSum f T n)).2
        (prefixSum_le_natScale_one f hf T)
    _ ≤ natScale 1 T + natScale d n :=
      (Rat.add_le_add_left (c := natScale 1 T)).2
        (tailSum_upper f T d htail n)

#print axioms Scientific.Inference.FinitePacketRatTemporalCutoff.cutoff_prefix_lower
#print axioms Scientific.Inference.FinitePacketRatTemporalCutoff.cutoff_prefix_upper

end Scientific.Inference.FinitePacketRatTemporalCutoff

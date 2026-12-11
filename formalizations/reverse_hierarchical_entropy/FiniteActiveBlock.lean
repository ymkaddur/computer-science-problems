import FiniteActivePerturbation

/-!
The actual floor-grid coupling needs only aligned diagonal masses and excess
mass routed to the last symbol. No product coupling or inverse is needed.
The remaining lemmas derive the survival and ordinary-time error interface
from explicit bounded harmonic and nonnegative work readers.
-/

namespace ReverseHierarchicalEntropy.FiniteActiveBlock

open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteActivePerturbation

structure GridAtom (X W : Type) where
  symbol : X
  common : W
  excess : W

def gridPairs {X W : Type} (last : X) : List (GridAtom X W) → List ((X × X) × W)
  | [] => []
  | a :: xs => ((a.symbol, a.symbol), a.common) ::
      ((a.symbol, last), a.excess) :: gridPairs last xs

def originalAtoms {X W : Type} (A : WeightAlgebra W) :
    List (GridAtom X W) → List (X × W)
  | [] => []
  | a :: xs => (a.symbol, A.add a.common a.excess) :: originalAtoms A xs

def roundedAtoms {X W : Type} : List (GridAtom X W) → List (X × W)
  | [] => []
  | a :: xs => (a.symbol, a.common) :: roundedAtoms xs

def totalExcess {X W : Type} (A : WeightAlgebra W) : List (GridAtom X W) → W
  | [] => A.zero
  | a :: xs => A.add a.excess (totalExcess A xs)

theorem grid_left_prefix {X W : Type} (A : WeightAlgebra W)
    (last : X) (xs : List (GridAtom X W)) (f : X → W) :
    expectAtoms A (fun xy => f xy.1) (gridPairs last xs) =
      expectAtoms A f (originalAtoms A xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [gridPairs, originalAtoms, expectAtoms, ih,
      A.right_distrib, A.add_assoc]

theorem grid_right_prefix {X W : Type} (A : WeightAlgebra W)
    (last : X) (xs : List (GridAtom X W)) (f : X → W) :
    expectAtoms A (fun xy => f xy.2) (gridPairs last xs) =
      A.add (expectAtoms A f (roundedAtoms xs))
        (A.mul (totalExcess A xs) (f last)) := by
  induction xs with
  | nil => simp [gridPairs, roundedAtoms, totalExcess, expectAtoms, A.zero_mul, A.zero_add]
  | cons a xs ih =>
    simp only [gridPairs, roundedAtoms, totalExcess, expectAtoms, ih,
      A.right_distrib]
    rw [← A.add_assoc (A.mul a.excess (f last)) _ _,
      A.add_comm (A.mul a.excess (f last)) (expectAtoms A f (roundedAtoms xs)),
      A.add_assoc, A.add_assoc]

theorem grid_weight_prefix {X W : Type} (A : WeightAlgebra W)
    (last : X) (xs : List (GridAtom X W)) :
    wsum A ((gridPairs last xs).map Prod.snd) =
      wsum A ((originalAtoms A xs).map Prod.snd) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [gridPairs, originalAtoms, List.map_cons, wsum, ih, A.add_assoc]

def gridJoint {X W : Type} (A : WeightAlgebra W) (last : X)
    (xs : List (GridAtom X W)) (lastMass : W)
    (norm : A.add (wsum A ((originalAtoms A xs).map Prod.snd)) lastMass = A.one) :
    FiniteLaw A (X × X) where
  atoms := gridPairs last xs ++ [((last,last),lastMass)]
  normalized := by
    rw [List.map_append, wsum_append, grid_weight_prefix]
    simpa [wsum, A.add_zero] using norm

theorem grid_left_marginal {X W : Type} (A : WeightAlgebra W) (last : X)
    (xs : List (GridAtom X W)) (lastMass : W) (norm) (f : X → W) :
    expectation A (gridJoint A last xs lastMass norm) (fun xy => f xy.1) =
      expectAtoms A f (originalAtoms A xs ++ [(last,lastMass)]) := by
  simp only [expectation, gridJoint, expectAtoms_append, grid_left_prefix, expectAtoms]

theorem grid_right_marginal {X W : Type} (A : WeightAlgebra W) (last : X)
    (xs : List (GridAtom X W)) (lastMass : W) (norm) (f : X → W) :
    expectation A (gridJoint A last xs lastMass norm) (fun xy => f xy.2) =
      expectAtoms A f (roundedAtoms xs ++
        [(last,A.add (totalExcess A xs) lastMass)]) := by
  simp only [expectation, gridJoint, expectAtoms_append, grid_right_prefix,
    expectAtoms, A.add_zero, A.right_distrib, A.add_assoc]

theorem grid_pairs_nonnegative {X W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (last : X) (xs : List (GridAtom X W))
    (h : ∀ a ∈ xs, O.le A.zero a.common ∧ O.le A.zero a.excess) :
    ∀ a ∈ gridPairs last xs, O.le A.zero a.2 := by
  induction xs with
  | nil => simp [gridPairs]
  | cons a xs ih =>
    intro y hy
    simp only [gridPairs, List.mem_cons] at hy
    rcases hy with he | he | ht
    · rw [he]; exact (h a (by simp)).1
    · rw [he]; exact (h a (by simp)).2
    · exact ih (fun z hz => h z (by simp [hz])) y ht

theorem grid_joint_nonnegative {X W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (last : X) (xs : List (GridAtom X W))
    (lastMass : W) (norm)
    (h : ∀ a ∈ xs, O.le A.zero a.common ∧ O.le A.zero a.excess)
    (hlast : O.le A.zero lastMass) :
    Nonnegative O (gridJoint A last xs lastMass norm) := by
  intro a ha
  change a ∈ gridPairs last xs ++ [((last,last),lastMass)] at ha
  rcases List.mem_append.mp ha with hleft | hright
  · exact grid_pairs_nonnegative O last xs h a hleft
  · have he : a = ((last,last),lastMass) := by simpa using hright
    rw [he]; exact hlast

theorem grid_mismatch_prefix {X W : Type} [DecidableEq X] (A : WeightAlgebra W)
    (last : X) (xs : List (GridAtom X W))
    (h : ∀ a ∈ xs, a.symbol ≠ last) :
    expectAtoms A (indicator A (fun xy : X × X => decide (xy.1 ≠ xy.2)))
        (gridPairs last xs) = totalExcess A xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have htail : ∀ z ∈ xs, z.symbol ≠ last := fun z hz => h z (by simp [hz])
    simp only [gridPairs, expectAtoms]
    rw [ih htail]
    simp [indicator, ha, totalExcess, A.mul_zero, A.zero_add, A.mul_one]

theorem grid_mismatch {X W : Type} [DecidableEq X] (A : WeightAlgebra W)
    (last : X) (xs : List (GridAtom X W)) (lastMass : W) (norm)
    (h : ∀ a ∈ xs, a.symbol ≠ last) :
    mismatch (gridJoint A last xs lastMass norm) = totalExcess A xs := by
  unfold mismatch expectation
  change expectAtoms A _ (gridPairs last xs ++ [((last,last),lastMass)]) = _
  rw [expectAtoms_append, grid_mismatch_prefix A last xs h]
  simp [expectAtoms, indicator, A.mul_zero, A.zero_add, A.add_zero]

theorem grid_risk_transfer {X S W : Type} [DecidableEq X]
    {A : WeightAlgebra W} (O : WeightOrder A)
    (comm : ∀ a b, A.mul a b = A.mul b a)
    (last : X) (xs : List (GridAtom X W)) (lastMass : W) (norm)
    (h : ∀ a ∈ xs, O.le A.zero a.common ∧ O.le A.zero a.excess)
    (hdiff : ∀ a ∈ xs, a.symbol ≠ last) (hlast : O.le A.zero lastMass)
    (K : S → X → FiniteLaw A S) (hk : ∀ s x, Nonnegative O (K s x))
    (active : S → Bool)
    (habs : ∀ s, active s = false → ∀ x, K s x = lawPure s)
    (start : S) (t : Nat) (small large : S → Bool)
    (incl : ∀ s, small s = true → large s = true)
    (B T : W)
    (hrisk : O.le (expectation A (horizonLaw A
      (rightStep (gridJoint A last xs lastMass norm) K) start t) (indicator A large)) B)
    (hwork : O.le (horizonCost A
      (rightStep (gridJoint A last xs lastMass norm) K) start (indicator A active) t) T) :
    O.le (expectation A (horizonLaw A
      (leftStep (gridJoint A last xs lastMass norm) K) start t) (indicator A small))
      (A.add B (A.mul (totalExcess A xs) T)) := by
  have hp := coupled_risk_transfer O comm _ (grid_joint_nonnegative O last xs lastMass norm h hlast)
    K hk active habs start t small large incl B T hrisk hwork
  rwa [grid_mismatch A last xs lastMass norm hdiff] at hp

/-! No absolute value is needed for bad-event inclusion. -/
noncomputable def intervalBad {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (reader target tolerance : W) : Bool := by
  classical
  exact if O.le reader (A.add target tolerance) ∧
    O.le target (A.add reader tolerance) then false else true

theorem intervalBad_inclusion {W : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (reader targetP targetQ smallTol margin : W)
    (hPQ : O.le targetP (A.add targetQ margin))
    (hQP : O.le targetQ (A.add targetP margin)) :
    intervalBad O reader targetP (A.add smallTol margin) = true →
      intervalBad O reader targetQ smallTol = true := by
  classical
  intro hb
  by_cases hg : O.le reader (A.add targetQ smallTol) ∧
    O.le targetQ (A.add reader smallTol)
  · have h1 := O.trans _ _ _ hg.1
      (O.add_mono _ _ _ _ hQP (O.refl smallTol))
    rw [A.add_assoc, A.add_comm margin smallTol] at h1
    have h2 := O.trans _ _ _ hPQ
      (O.add_mono _ _ _ _ hg.2 (O.refl margin))
    rw [A.add_assoc] at h2
    have hgood : intervalBad O reader targetP (A.add smallTol margin) = false := by
      simp [intervalBad, h1, h2]
    rw [hgood] at hb
    cases hb
  · simp [intervalBad, hg]

theorem active_row_decreases {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (P : S → FiniteLaw A S) (hp : ∀ s, Nonnegative O (P s))
    (active : S → Bool) (habs : ∀ s, active s = false →
      expectation A (P s) (indicator A active) = indicator A active s)
    (s : S) :
    O.le (expectation A (P s) (indicator A active)) (indicator A active s) := by
  cases h : active s
  · rw [habs s h]
    exact O.refl _
  · simpa [indicator, h] using (expect_unit O (P s) (hp s) _ (indicator_unit O active)).2

theorem survival_le_earlier {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (P : S → FiniteLaw A S) (hp : ∀ s, Nonnegative O (P s))
    (active : S → Bool) (habs : ∀ s, active s = false →
      expectation A (P s) (indicator A active) = indicator A active s)
    (start : S) (t i : Nat) (hi : i ≤ t) :
    O.le (expectation A (horizonLaw A P start t) (indicator A active))
      (expectation A (horizonLaw A P start i) (indicator A active)) := by
  induction t with
  | zero =>
    have he : i = 0 := by omega
    rw [he]
    exact O.refl _
  | succ t ih =>
    by_cases he : i = t + 1
    · rw [he]; exact O.refl _
    · have hlt : i ≤ t := by omega
      have hs := horizon_survival_monotone O P start (fun _ => True) trivial
        (fun _ _ _ _ => Or.inr trivial) hp (indicator A active)
        (fun s _ => active_row_decreases O P hp active habs s) t
      exact O.trans _ _ _ hs (ih hlt)

theorem absorption_budget {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (P : S → FiniteLaw A S) (hp : ∀ s, Nonnegative O (P s))
    (active : S → Bool) (habs : ∀ s, active s = false →
      expectation A (P s) (indicator A active) = indicator A active s)
    (start : S) (good : S → Prop) (hstart : good start)
    (hstep : ∀ s, good s → Supported A (P s) good)
    (V : S → W) (hV : ∀ s, good s → O.le A.zero (V s))
    (hlocal : ∀ s, good s → V s =
      A.add (indicator A active s) (expectation A (P s) V))
    (T : W) (hT : O.le (V start) T) (t : Nat) :
    O.le (repeatedAdd A
      (expectation A (horizonLaw A P start t) (indicator A active)) t) T := by
  have h := repeat_le_horizonCost O P start (indicator A active) t
    (fun i hi => survival_le_earlier O P hp active habs start t i hi) t (Nat.le_refl t)
  exact O.trans _ _ _ h
    (O.trans _ _ _
      (horizon_work_upper O P start good hstart hstep hp _ V hV hlocal t) hT)

theorem ordinary_event_upper {W S : Type} {A : WeightAlgebra W}
    (O : WeightOrder A) (P : S → FiniteLaw A S) (hp : ∀ s, Nonnegative O (P s))
    (start : S) (good : S → Prop) (hstart : good start)
    (hstep : ∀ s, good s → Supported A (P s) good)
    (active bad : S → Bool) (G : S → W)
    (hG : ∀ s, good s → O.le A.zero (G s))
    (habs : ∀ s, good s → active s = false → G s = indicator A bad s)
    (hharm : ∀ s, good s → expectation A (P s) G = G s)
    (t : Nat) :
    O.le (expectation A (horizonLaw A P start t) (indicator A bad))
      (A.add (G start)
        (expectation A (horizonLaw A P start t) (indicator A active))) := by
  have h := expectation_mono_on_support O (horizonLaw A P start t) good
    (horizon_supported A P start good hstart hstep t)
    (horizon_nonnegative O P start hp t) (indicator A bad)
    (fun s => A.add (G s) (indicator A active s)) (by
      intro s hs
      cases ha : active s
      · rw [habs s hs ha]
        simpa [indicator, ha, A.add_zero] using O.refl (indicator A bad s)
      · have hb := (indicator_unit O bad s).2
        have hc := O.add_mono A.zero (G s) A.one A.one (hG s hs) (O.refl _)
        rw [A.zero_add] at hc
        simpa [indicator, ha] using O.trans _ _ _ hb hc)
  rw [expectation_add, horizon_harmonic A P start good hstart hstep G hharm t] at h
  exact h

end ReverseHierarchicalEntropy.FiniteActiveBlock

#print axioms ReverseHierarchicalEntropy.FiniteActiveBlock.grid_left_marginal
#print axioms ReverseHierarchicalEntropy.FiniteActiveBlock.grid_right_marginal
#print axioms ReverseHierarchicalEntropy.FiniteActiveBlock.grid_mismatch
#print axioms ReverseHierarchicalEntropy.FiniteActiveBlock.grid_risk_transfer
#print axioms ReverseHierarchicalEntropy.FiniteActiveBlock.intervalBad_inclusion
#print axioms ReverseHierarchicalEntropy.FiniteActiveBlock.absorption_budget
#print axioms ReverseHierarchicalEntropy.FiniteActiveBlock.ordinary_event_upper

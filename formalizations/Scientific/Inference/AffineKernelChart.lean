import Scientific.Inference.FiniteReachability
import Scientific.Inference.OccupationChart
import Scientific.Inference.SparseFiberDimension
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.Ring

/-!
# Positive support and indexed affine charts of finite kernels

The graph part is supplied by the separately checked Init-only
FiniteReachability module. This candidate connects its actual subtype
paths to nonnegative mixed transition matrices, and constructs the
chart features from the reference occupation and stationary rows.

The feature index is the disjoint sum of transient coordinates and
class coordinates with exactly one class representative removed. Each
remaining class representative encodes the class flux, whereas each
other class coordinate encodes stationarity. This accounts for the
normalization row exactly once.

Working formalization; not kernel-checked. The finite partition into
terminal class subtypes, reference certificate formation, real limits
and the entropy reader must still be instantiated in the source model.
-/

namespace Scientific.Inference.AffineKernelChart

open scoped BigOperators
open Scientific.Inference

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {I : Type*} [Fintype I]

def mixed {A B : Type*} (p : I → K) (M : I → A → B → K)
    (i : A) (j : B) : K :=
  ∑ a, p a * M a i j

/-- Every strictly positive input law has exactly the union support
of its symbol-conditioned kernels. -/
theorem mixed_pos_iff {A B : Type*} (p : I → K) (M : I → A → B → K)
    (hp : ∀ a, 0 < p a) (hM : ∀ a i j, 0 ≤ M a i j)
    (i : A) (j : B) :
    0 < mixed p M i j ↔ ∃ a, 0 < M a i j := by
  classical
  constructor
  · intro h
    by_contra hn
    have hz : ∀ a, M a i j = 0 := by
      intro a
      exact le_antisymm (le_of_not_gt (fun ha => hn ⟨a, ha⟩)) (hM a i j)
    simp [mixed, hz] at h
  · rintro ⟨a, ha⟩
    unfold mixed
    exact lt_of_lt_of_le (mul_pos (hp a) ha)
      (Finset.single_le_sum
        (fun b _ => mul_nonneg (le_of_lt (hp b)) (hM b i j))
        (Finset.mem_univ a))

theorem mixed_path_iff {A : Type*} (p q : I → K) (M : I → A → A → K)
    (hp : ∀ a, 0 < p a) (hq : ∀ a, 0 < q a)
    (hM : ∀ a i j, 0 ≤ M a i j) (i j : A) :
    FiniteReachability.Path (fun a b => 0 < mixed p M a b) i j ↔
      FiniteReachability.Path (fun a b => 0 < mixed q M a b) i j := by
  apply FiniteReachability.path_iff_of_edge_iff
  intro a b
  exact (mixed_pos_iff p M hp hM a b).trans
    (mixed_pos_iff q M hq hM a b).symm

private theorem prepend_positive {A : Type*} (Q : A → A → K)
    {a b c : A} (hab : 0 < Q a b) (p : Occupation.PositivePath Q b c) :
    Occupation.PositivePath Q a c := by
  induction p with
  | refl b => exact .tail (.refl a) hab
  | tail _ h ih => exact .tail (ih hab) h

theorem positivePath_of_path {A : Type*} (Q : A → A → K)
    {a b : A} (p : FiniteReachability.Path (fun i j => 0 < Q i j) a b) :
    Occupation.PositivePath Q a b := by
  induction p with
  | refl a => exact .refl a
  | cons h _ ih => exact prepend_positive Q h ih

/-- The exit leak is the sum of actual transition probabilities from
the transient subtype to the terminal subtype, not an assumed
external nonzero constant. -/
theorem transient_positive_exit {A : Type*} (P : A → A → K)
    (hP : ∀ i j, 0 ≤ P i j) (vertices : List A) (cover : ∀ a, a ∈ vertices)
    [Fintype {a : A // FiniteReachability.Terminal (fun i j => 0 < P i j) a}]
    (i : {a : A // ¬ FiniteReachability.Terminal (fun i j => 0 < P i j) a}) :
    ∃ j : {a : A // ¬ FiniteReachability.Terminal (fun i j => 0 < P i j) a},
      Occupation.PositivePath (fun a b => P a.val b.val) i j ∧
      0 < ∑ k : {a : A // FiniteReachability.Terminal
          (fun i j => 0 < P i j) a}, P j.val k.val := by
  classical
  obtain ⟨j, k, hp, hjk⟩ := FiniteReachability.transient_subtype_exit
    (fun a b => 0 < P a b) vertices cover i
  refine ⟨j, positivePath_of_path _ hp, ?_⟩
  exact lt_of_lt_of_le hjk
    (Finset.single_le_sum (fun z _ => hP j.val z.val) (Finset.mem_univ k))

/-- A fixed linear row commutes with the finite input mixture. -/
theorem row_mixed_eq {A B : Type*} [Fintype A]
    (p : I → K) (v : A → K) (M : I → A → B → K) (j : B) :
    (∑ a, p a * (∑ i, v i * M a i j)) =
      ∑ i, v i * mixed p M i j := by
  classical
  calc
    _ = ∑ a, ∑ i, p a * (v i * M a i j) := by simp only [Finset.mul_sum]
    _ = ∑ i, ∑ a, v i * (p a * M a i j) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro a _
      ring
    _ = _ := by simp only [mixed, Finset.mul_sum]

section Features

variable {T C : Type*} [Fintype T] [Fintype C]
variable {R : C → Type*} [∀ c, Fintype (R c)]
variable [DecidableEq T] [DecidableEq C] [∀ c, DecidableEq (R c)]

abbrev Reachable := Sum T (Sigma R)

def omitted (last : C) (rep : ∀ c, R c) : Reachable (T := T) (R := R) :=
  Sum.inr ⟨last, rep last⟩

abbrev Row (last : C) (rep : ∀ c, R c) :=
  {j : Reachable (T := T) (R := R) // j ≠ omitted (T := T) last rep}

/-- A representative's feature is the total class flux, not its
stationary coordinate. The single omitted representative removes
the last redundant flux equation. -/
def columns (last : C) (rep : ∀ c, R c)
    (x : T → K) (σ : ∀ c, R c → K)
    (Q : I → T → T → K) (F : I → T → C → K)
    (M : I → ∀ c, R c → R c → K) :
    I → Row (T := T) last rep → K :=
  fun a row =>
    match row.val with
    | Sum.inl j => ∑ i, x i * Q a i j
    | Sum.inr ⟨c, j⟩ =>
        if j = rep c then ∑ i, x i * F a i c
        else ∑ i, σ c i * M a c i j

theorem feature_count (last : C) (rep : ∀ c, R c) :
    Fintype.card (Row (T := T) last rep) + 1 =
      Fintype.card (Reachable (T := T) (R := R)) := by
  have hpos : 1 ≤ Fintype.card (Reachable (T := T) (R := R)) :=
    Fintype.card_pos_iff.mpr ⟨omitted (T := T) last rep⟩
  change Fintype.card {j : Reachable (T := T) (R := R) //
    ¬ j = omitted (T := T) last rep} + 1 = _
  rw [Fintype.card_subtype_compl (fun j => j = omitted (T := T) last rep),
    Fintype.card_subtype_eq]
  exact Nat.sub_add_cancel hpos

/-- Equality of the actual symbol features preserves every equation of
the complete reference packet, including the omitted coordinates.
The numerical row-sum premises are those of the actual closed-class
partition; there is no stationary-law equality hypothesis. -/
theorem chart_preserves_packet
    (last : C) (rep : ∀ c, R c)
    (ξ x : T → K) (σ : ∀ c, R c → K)
    (Q : I → T → T → K) (F : I → T → C → K)
    (M : I → ∀ c, R c → R c → K)
    (p p₀ : I → K)
    (hchart : ∀ j, SparseFiber.feature (columns last rep x σ Q F M) p j =
      SparseFiber.feature (columns last rep x σ Q F M) p₀ j)
    (ho₀ : Occupation.occupation ξ x (mixed p₀ Q))
    (hr : ∀ i, (∑ j, mixed p Q i j) + (∑ c, mixed p F i c) = 1)
    (hr₀ : ∀ i, (∑ j, mixed p₀ Q i j) + (∑ c, mixed p₀ F i c) = 1)
    (hm : ∀ c i, (∑ j, mixed p (fun a => M a c) i j) = 1)
    (hm₀ : ∀ c j, (∑ i, σ c i * mixed p₀ (fun a => M a c) i j) = σ c j) :
    Occupation.occupation ξ x (mixed p Q) ∧
      Occupation.exitFlux x (mixed p F) = Occupation.exitFlux x (mixed p₀ F) ∧
      ∀ c j, (∑ i, σ c i * mixed p (fun a => M a c) i j) = σ c j := by
  classical
  have hQ : ∀ j, (∑ i, x i * mixed p Q i j) =
      ∑ i, x i * mixed p₀ Q i j := by
    intro j
    let row : Row (T := T) last rep := ⟨Sum.inl j, by simp [omitted]⟩
    have h := hchart row
    change (∑ a, p a * (∑ i, x i * Q a i j)) =
      ∑ a, p₀ a * (∑ i, x i * Q a i j) at h
    simpa only [row_mixed_eq] using h
  have ho : Occupation.occupation ξ x (mixed p Q) := by
    intro j
    rw [hQ j]
    exact ho₀ j
  have hF : ∀ c, c ≠ last → Occupation.exitFlux x (mixed p F) c =
      Occupation.exitFlux x (mixed p₀ F) c := by
    intro c hc
    let row : Row (T := T) last rep :=
      ⟨Sum.inr ⟨c, rep c⟩, by
        intro he
        exact hc (congrArg Sigma.fst (Sum.inr.inj he))⟩
    have h := hchart row
    change (∑ a, p a * (if rep c = rep c then
      ∑ i, x i * F a i c else ∑ i, σ c i * M a c i (rep c))) =
      ∑ a, p₀ a * (if rep c = rep c then
        ∑ i, x i * F a i c else ∑ i, σ c i * M a c i (rep c)) at h
    simpa only [if_pos rfl, row_mixed_eq, Occupation.exitFlux] using h
  have hM : ∀ c j, j ≠ rep c →
      (∑ i, σ c i * mixed p (fun a => M a c) i j) = σ c j := by
    intro c j hj
    let row : Row (T := T) last rep :=
      ⟨Sum.inr ⟨c, j⟩, by
        intro he
        let isRep : Reachable (T := T) (R := R) → Prop := fun z =>
          match z with
          | Sum.inl _ => False
          | Sum.inr z => z.2 = rep z.1
        have heq : (j = rep c) = (rep last = rep last) :=
          congrArg isRep he
        exact hj (Eq.mpr heq rfl)⟩
    have h := hchart row
    change (∑ a, p a * (if j = rep c then
      ∑ i, x i * F a i c else ∑ i, σ c i * M a c i j)) =
      ∑ a, p₀ a * (if j = rep c then
        ∑ i, x i * F a i c else ∑ i, σ c i * M a c i j) at h
    have heq : (∑ i, σ c i * mixed p (fun a => M a c) i j) =
        ∑ i, σ c i * mixed p₀ (fun a => M a c) i j := by
      simpa only [if_neg hj, row_mixed_eq] using h
    exact heq.trans (hm₀ c j)
  exact ⟨ho, Occupation.exit_chart_complete last ξ x
    (mixed p Q) (mixed p₀ Q) (mixed p F) (mixed p₀ F) ho ho₀ hr hr₀ hF,
    fun c => Occupation.stationary_chart_complete (rep c) (σ c)
      (mixed p (fun a => M a c)) (hm c) (hM c)⟩

/-- The source chart has a sparse endpoint and an entire positive
segment preserving the exact feature expectations. Its support bound
is the full reachable state count, because the normalization row
replaces the removed representative. On a distinguished-atom slice
use the conditional tail as the input index type I. -/
theorem sparse_chart
    (last : C) (rep : ∀ c, R c)
    (x : T → K) (σ : ∀ c, R c → K)
    (Q : I → T → T → K) (F : I → T → C → K)
    (M : I → ∀ c, R c → R c → K)
    (p₀ : I → K) (hpos : ∀ a, 0 < p₀ a) (hmass : ∑ a, p₀ a = 1) :
    ∃ q, SparseFiber.inFiber (columns last rep x σ Q F M)
        (SparseFiber.feature (columns last rep x σ Q F M) p₀) q ∧
      (SparseFiber.positiveSupport q).card ≤
        Fintype.card (Reachable (T := T) (R := R)) ∧
      ∀ u : K, 0 ≤ u → u < 1 →
        SparseFiber.inFiber (columns last rep x σ Q F M)
          (SparseFiber.feature (columns last rep x σ Q F M) p₀)
          (fun a => (1 - u) * p₀ a + u * q a) ∧
        ∀ a, 0 < (1 - u) * p₀ a + u * q a := by
  let A := columns last rep x σ Q F M
  have hf : SparseFiber.inFiber A (SparseFiber.feature A p₀) p₀ :=
    ⟨fun a => le_of_lt (hpos a), hmass, fun _ => rfl⟩
  obtain ⟨q, hq, hc, hsegment⟩ :=
    SparseFiber.sparse_positive_segments_of_feature_count A _ p₀ hf hpos
  exact ⟨q, hq, hc.trans_eq (feature_count (T := T) last rep), hsegment⟩

end Features

end Scientific.Inference.AffineKernelChart

#print axioms Scientific.Inference.AffineKernelChart.mixed_pos_iff
#print axioms Scientific.Inference.AffineKernelChart.transient_positive_exit
#print axioms Scientific.Inference.AffineKernelChart.chart_preserves_packet
#print axioms Scientific.Inference.AffineKernelChart.sparse_chart

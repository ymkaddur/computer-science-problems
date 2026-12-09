import resource_elimination_certificates.FinitePacketStationaryKernel
import Scientific.Inference.FiniteReachability
import Scientific.Inference.FiniteTerminalClassEnumeration
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.Order.Ring.Abs
/-!
# Strictly positive normalized stationary rows from a nonzero fixed row

The matrix convention is row-stochastic: `sum_j M i j = 1`, and rows act on the right, `(z M)_j = sum_i z_i M_i j`. The irreducibility premise is strong connectivity of the positive-entry graph. The final recurrent-class adapter obtains the nonzero fixed rows internally from `FinitePacketStationaryKernel.stationaryKernel_nontrivial`.


This module isolates the ordered-field part of the finite stationary-row
argument. Given a nonzero invariant row, absolute values produce an invariant
nonnegative row: the triangle inequalities sum to equality because the
transition matrix preserves total mass. Irreducibility propagates positivity
from one nonzero coordinate to every coordinate. The row is then normalized
by its strictly positive total mass.

The scalar theorem exposes a nonzero fixed row as an explicit input; the recurrent-class theorem below discharges that input by finite-dimensional rank-nullity.
-/

namespace ResourceEliminationCertificates.FinitePacketStationaryPositive

open scoped BigOperators
open Scientific.Inference.FiniteReachability

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {T : Type*} [Fintype T]

def rowStep (M : T → T → K) (x : T → K) (j : T) : K :=
  ∑ i, x i * M i j


private theorem sum_nonneg_on_finset {ι : Type*} [DecidableEq ι]
    (s : Finset ι) (f : ι → K) (hf : ∀ i ∈ s, 0 ≤ f i) :
    0 ≤ ∑ i ∈ s, f i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
      rw [Finset.sum_insert ha]
      apply add_nonneg
      · exact hf a (Finset.mem_insert_self a s)
      · apply ih
        intro i hi
        exact hf i (Finset.mem_insert_of_mem hi)

private theorem single_le_sum_nonneg {ι : Type*} [DecidableEq ι]
    (s : Finset ι) (f : ι → K) {a : ι} (ha : a ∈ s)
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    f a ≤ ∑ i ∈ s, f i := by
  classical
  rw [← Finset.add_sum_erase s f ha]
  exact le_add_of_nonneg_right
    (sum_nonneg_on_finset (s.erase a) f (fun i hi => hf i (Finset.mem_of_mem_erase hi)))

private theorem abs_sum_le_sum_abs {ι : Type*} [DecidableEq ι]
    (s : Finset ι) (f : ι → K) :
    |∑ i ∈ s, f i| ≤ ∑ i ∈ s, |f i| := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
      rw [Finset.sum_insert ha]
      calc
        |f a + ∑ i ∈ s, f i| ≤ |f a| + |∑ i ∈ s, f i| := abs_add_le _ _
        _ ≤ |f a| + ∑ i ∈ s, |f i| := add_le_add_left ih _

private theorem rowStep_mass (M : T → T → K) (u : T → K)
    (hrows : ∀ i, (∑ j, M i j) = 1) :
    (∑ j, rowStep M u j) = ∑ i, u i := by
  calc
    (∑ j, rowStep M u j) = ∑ j, ∑ i, u i * M i j := by rfl
    _ = ∑ i, ∑ j, u i * M i j := by rw [Finset.sum_comm]
    _ = ∑ i, u i * (∑ j, M i j) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [← Finset.mul_sum]
    _ = ∑ i, u i := by simp [hrows]

theorem absRow_fixed
    (M : T → T → K) (hM : ∀ i j, 0 ≤ M i j)
    (hrows : ∀ i, (∑ j, M i j) = 1)
    (z : T → K) (hfixed : ∀ j, rowStep M z j = z j) :
    ∀ j, rowStep M (fun i => |z i|) j = |z j| := by
  classical
  let u : T → K := fun i => |z i|
  have hineq : ∀ j, u j ≤ rowStep M u j := by
    intro j
    calc
      u j = |rowStep M z j| := by rw [← hfixed j]; rfl
      _ ≤ ∑ i, |z i * M i j| := by
        simpa using abs_sum_le_sum_abs Finset.univ (fun i => z i * M i j)
      _ = rowStep M u j := by
        unfold rowStep u
        apply Finset.sum_congr rfl
        intro i hi
        rw [abs_mul, abs_of_nonneg (hM i j)]
  have hmass := rowStep_mass M u hrows
  have hgap : ∀ j, 0 ≤ rowStep M u j - u j := fun j => sub_nonneg.mpr (hineq j)
  have hgap_sum : (∑ j, (rowStep M u j - u j)) = 0 := by
    rw [Finset.sum_sub_distrib, hmass]
    exact sub_self _
  have hcoord : ∀ j, u j = rowStep M u j := by
    intro j
    have hle := single_le_sum_nonneg Finset.univ
      (fun k => rowStep M u k - u k) (Finset.mem_univ j)
      (fun k hk => hgap k)
    rw [hgap_sum] at hle
    exact (sub_eq_zero.mp (le_antisymm hle (hgap j))).symm
  intro j
  exact (hcoord j).symm
theorem exists_positive_stationary_row_of_nonzero_fixed
    (M : T → T → K)
    (hM : ∀ i j, 0 ≤ M i j)
    (hrows : ∀ i, (∑ j, M i j) = 1)
    (hirr : ∀ i j, Path (fun a b => 0 < M a b) i j)
    (hexists : ∃ z, (∀ j, rowStep M z j = z j) ∧ z ≠ 0) :
    ∃ sigma : T → K,
      (∀ i, 0 < sigma i) ∧
      (∑ i, sigma i) = 1 ∧
      ∀ j, rowStep M sigma j = sigma j := by
  classical
  obtain ⟨z, hfixed, hzne⟩ := hexists
  let u : T → K := fun i => |z i|
  have hcoord : ∀ j, u j = rowStep M u j := by
    intro j
    exact absRow_fixed M hM hrows z hfixed j
  have hexists_root : ∃ root, z root ≠ 0 := by
    by_contra h
    apply hzne
    funext i
    by_contra hi
    exact h ⟨i, hi⟩
  obtain ⟨root, hzroot⟩ := hexists_root
  have hroot : 0 < u root := abs_pos.mpr hzroot
  have hpositive_edge : ∀ i j, 0 < u i → 0 < M i j → 0 < u j := by
    intro i j hi hij
    have hterm : u i * M i j ≤ rowStep M u j := by
      unfold rowStep
      exact single_le_sum_nonneg Finset.univ (fun k => u k * M k j)
        (Finset.mem_univ i) (fun k hk => mul_nonneg (abs_nonneg (z k)) (hM k j))
    rw [hcoord j]
    exact lt_of_lt_of_le (mul_pos hi hij) hterm
  have hpositive_path_aux : ∀ {a b}, Path (fun x y => 0 < M x y) a b →
      0 < u a → 0 < u b := by
    intro a b hp
    induction hp with
    | refl => intro ha; exact ha
    | @cons a b c hab hbc ih =>
        intro ha
        exact ih (hpositive_edge a b ha hab)
  have hpositive_path : ∀ j, 0 < u j := by
    intro j
    exact hpositive_path_aux (hirr root j) hroot
  have hmass : 0 < ∑ i, u i :=
    lt_of_lt_of_le hroot
      (single_le_sum_nonneg Finset.univ (fun i => u i)
        (Finset.mem_univ root) (fun i hi => abs_nonneg (z i)))
  let sigma : T → K := fun i => u i / (∑ k, u k)
  have hsumSigma : (∑ i, sigma i) = 1 := by
    dsimp [sigma]
    calc
      (∑ i, u i / (∑ k, u k)) =
          (∑ i, u i) * (∑ k, u k)⁻¹ := by
        rw [← Finset.sum_mul]
        congr 1
        funext i
        simp [div_eq_mul_inv]
      _ = 1 := by
        exact mul_inv_cancel₀ (ne_of_gt hmass)
  have hstat : ∀ j, rowStep M sigma j = sigma j := by
    intro j
    dsimp [rowStep, sigma]
    calc
      (∑ i, (u i / (∑ k, u k)) * M i j) =
          ∑ i, (u i * M i j) * (∑ k, u k)⁻¹ := by
        apply Finset.sum_congr rfl
        intro i hi
        simp [div_eq_mul_inv, mul_assoc, mul_left_comm, mul_comm]
      _ = (∑ i, u i * M i j) * (∑ k, u k)⁻¹ := by rw [← Finset.sum_mul]
      _ = u j / (∑ k, u k) := by rw [← hcoord j, div_eq_mul_inv]
  refine ⟨sigma, ?_, hsumSigma, hstat⟩
  intro i
  exact div_pos (hpositive_path i) hmass


def mixedClassKernel {I C : Type*} [Fintype I]
    {R : C → Type*} (p : I → K)
    (M : I → ∀ c, R c → R c → K) (c : C) (i j : R c) : K :=
  ∑ a, p a * M a c i j

/-- Construct the strictly positive stationary reference row on every
recurrent-class subtype from its reference-law stochastic block, strong
connectivity, and the nonzero fixed rows supplied by finite-dimensional
rank-nullity. This is the class-family adapter for `AffineKernelChart`.

The caller supplies `R c` as the actual finite recurrent class subtype;
`hirr` is obtained from the strongly connected component paths of its positive
support graph. `hexists` is obtained from the finite mass-preserving kernel
lemma applied to the mixed reference block. -/
theorem exists_positive_stationary_rows_for_classes
    {I C : Type*} [Fintype I]
    {R : C → Type*} [∀ c, Fintype (R c)]
    (p₀ : I → K) (M : I → ∀ c, R c → R c → K)
    (hp₀ : ∀ a, 0 < p₀ a)
    (hM : ∀ a c i j, 0 ≤ M a c i j)
    (hrows : ∀ c i, (∑ j, mixedClassKernel p₀ M c i j) = 1)
    (hirr : ∀ c i j, Path (fun a b => 0 < mixedClassKernel p₀ M c a b) i j)
    (hexists : ∀ c, ∃ z : R c → K,
      (∀ j, rowStep (mixedClassKernel p₀ M c) z j = z j) ∧ z ≠ 0) :
    ∃ sigma : ∀ c, R c → K,
      ∀ c, (∀ i, 0 < sigma c i) ∧
        (∑ i, sigma c i) = 1 ∧
        ∀ j, rowStep (mixedClassKernel p₀ M c) (sigma c) j = sigma c j := by
  classical
  let sigma : ∀ c, R c → K := fun c =>
    Classical.choose (exists_positive_stationary_row_of_nonzero_fixed
      (M := mixedClassKernel p₀ M c)
      (fun i j => sum_nonneg_on_finset Finset.univ
        (fun a => p₀ a * M a c i j)
        (fun a ha => mul_nonneg (le_of_lt (hp₀ a)) (hM a c i j)))
      (hrows c) (hirr c) (hexists c))
  refine ⟨sigma, ?_⟩
  intro c
  exact Classical.choose_spec (exists_positive_stationary_row_of_nonzero_fixed
    (M := mixedClassKernel p₀ M c)
    (fun i j => sum_nonneg_on_finset Finset.univ
      (fun a => p₀ a * M a c i j)
      (fun a ha => mul_nonneg (le_of_lt (hp₀ a)) (hM a c i j)))
    (hrows c) (hirr c) (hexists c))

/-- The nonzero fixed-row premise follows from the already isolated
finite-dimensional rank-nullity theorem for a row-stochastic block. -/
private theorem exists_nonzero_fixed_row_from_kernel
    [Nonempty T] (M : T → T → K)
    (hrows : ∀ i, (∑ j, M i j) = 1) :
    ∃ z : T → K, (∀ j, rowStep M z j = z j) ∧ z ≠ 0 := by
  have hker := FinitePacketStationaryKernel.stationaryKernel_nontrivial M hrows
  obtain ⟨z, hz, hzne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hker
  refine ⟨z, ?_, hzne⟩
  intro j
  have hj : z j - rowStep M z j = 0 := by
    simpa [FinitePacketStationaryKernel.rowAction,
      FinitePacketStationaryKernel.rowStep, rowStep] using
        congrFun (LinearMap.mem_ker.mp hz) j
  exact (sub_eq_zero.mp hj).symm

/-- Complete recurrent-class stationary-row construction: the nonzero fixed
rows are obtained internally from the finite-dimensional kernel theorem, then
absolute values, irreducibility and normalization produce positive stationary
probability rows for every actual finite class subtype. -/
theorem exists_positive_stationary_rows_for_classes_from_kernel
    {I C : Type*} [Fintype I] [Fintype C]
    {R : C → Type*} [∀ c, Fintype (R c)]
    (rep : ∀ c, R c)
    (p₀ : I → K) (M : I → ∀ c, R c → R c → K)
    (hp₀ : ∀ a, 0 < p₀ a)
    (hM : ∀ a c i j, 0 ≤ M a c i j)
    (hrows : ∀ c i, (∑ j, mixedClassKernel p₀ M c i j) = 1)
    (hirr : ∀ c i j, Path (fun a b => 0 < mixedClassKernel p₀ M c a b) i j) :
    ∃ sigma : ∀ c, R c → K,
      ∀ c, (∀ i, 0 < sigma c i) ∧
        (∑ i, sigma c i) = 1 ∧
        ∀ j, rowStep (mixedClassKernel p₀ M c) (sigma c) j = sigma c j := by
  letI : ∀ c, Nonempty (R c) := fun c => ⟨rep c⟩
  apply exists_positive_stationary_rows_for_classes p₀ M hp₀ hM hrows hirr
  intro c
  exact exists_nonzero_fixed_row_from_kernel
    (mixedClassKernel p₀ M c) (hrows c)

/-- The actual terminal communicating-class carrier in the positive-support
mixture graph. -/
def recurrentClassCarrier {I X : Type*} [Fintype I]
    (p : I → K) (M : I → X → X → K) (rep : X) : Type :=
  {x : X // Communicates (fun a b => 0 < mixedKernel p M a b) rep x}

/-- Construct positive normalized stationary rows on an explicitly enumerated
family of terminal SCCs of the actual symbol-mixture support graph. The class
carrier is the real communicating-class subtype from `FiniteReachability`;
strong connectivity is discharged by `terminal_class_internal_paths`. The
row-sum premise for each restricted symbol kernel is derived from its full
stochastic row sum and terminal closure: positive mixture edges cannot leave
a terminal class, and strictly positive reference weights force every
symbol-kernel entry outside the class to vanish.

`hcover` and `hseparated` certify that `rep` enumerates all terminal SCCs
exactly once. -/
theorem exists_positive_stationary_rows_for_terminal_classes
    {I X C : Type} [Fintype I] [Fintype X] [Fintype C]
    (p₀ : I → K) (M : I → X → X → K) (rep : C → X)
    (hp₀ : ∀ a, 0 < p₀ a) (hmass : (∑ a, p₀ a) = 1)
    (hM : ∀ a i j, 0 ≤ M a i j)
    (hrowsM : ∀ a i, (∑ j, M a i j) = 1)
    (hterminal : ∀ c, Terminal (fun i j => 0 < mixedKernel p₀ M i j) (rep c))
    (hcover : ∀ x, Terminal (fun i j => 0 < mixedKernel p₀ M i j) x →
      ∃ c, Communicates (fun i j => 0 < mixedKernel p₀ M i j) (rep c) x)
    (hseparated : ∀ c d, c ≠ d →
      ¬ Communicates (fun i j => 0 < mixedKernel p₀ M i j) (rep c) (rep d)) :
    ∃ sigma : ∀ c, recurrentClassCarrier p₀ M (rep c) → K,
      (∀ c, (∀ i, 0 < sigma c i) ∧
        (∑ i, sigma c i) = 1 ∧
        ∀ j, rowStep
          (mixedClassKernel p₀
            (fun a c i j => M a i.val j.val) c) (sigma c) j = sigma c j) ∧
      (∀ a c i, (∑ j : recurrentClassCarrier p₀ M (rep c), M a i.val j.val) = 1) ∧
      (∀ x, Terminal (fun i j => 0 < mixedKernel p₀ M i j) x →
        ∃ c, Communicates (fun i j => 0 < mixedKernel p₀ M i j) (rep c) x) ∧
      (∀ c d, c ≠ d →
        ¬ Communicates (fun i j => 0 < mixedKernel p₀ M i j) (rep c) (rep d)) := by
  classical
  let edge : X → X → Prop := fun i j => 0 < mixedKernel p₀ M i j
  let R : C → Type := fun c => recurrentClassCarrier p₀ M (rep c)
  letI : ∀ c, Fintype (R c) := fun c => Fintype.ofFinite (R c)
  let Mclass : I → ∀ c, R c → R c → K := fun a c i j => M a i.val j.val
  have hMclass : ∀ a c i j, 0 ≤ Mclass a c i j := by
    intro a c i j
    exact hM a i.val j.val
  have hrowClass : ∀ a c i, (∑ j : R c, M a i.val j.val) = 1 := by
    intro a c i
    let P : X → Prop := fun j => Communicates edge (rep c) j
    have hzero : ∀ j, ¬ P j → M a i.val j = 0 := by
      intro j hj
      by_contra hne
      have hpos : 0 < M a i.val j := lt_of_le_of_ne (hM a i.val j) (Ne.symm hne)
      have hterm : p₀ a * M a i.val j ≤ mixedKernel p₀ M i.val j :=
        Finset.single_le_sum
          (fun b _ => mul_nonneg (le_of_lt (hp₀ b)) (hM b i.val j))
          (Finset.mem_univ a)
      have hedge : edge i.val j := lt_of_lt_of_le (mul_pos (hp₀ a) hpos) hterm
      have hpath : Path edge (rep c) j := i.property.1.trans (Path.single hedge)
      have hback : Path edge j (rep c) := hterminal c j hpath
      exact hj ⟨hpath, hback⟩
    have hsplit :
        (∑ j : R c, M a i.val j.val) +
          (∑ j : {x : X // ¬ P x}, M a i.val j.val) =
            ∑ j : X, M a i.val j := by
      simpa [R, recurrentClassCarrier, P, edge] using
        Fintype.sum_subtype_add_sum_subtype P (fun j => M a i.val j)
    have hcomplement : (∑ j : {x : X // ¬ P x}, M a i.val j.val) = 0 := by
      apply Finset.sum_eq_zero
      intro j hj
      exact hzero j.val j.property
    rw [hcomplement, hrowsM a i.val] at hsplit
    simpa using hsplit
  have hrowsClass : ∀ c i, (∑ j, mixedClassKernel p₀ Mclass c i j) = 1 := by
    intro c i
    calc
      (∑ j, mixedClassKernel p₀ Mclass c i j) =
          ∑ a, p₀ a * (∑ j : R c, M a i.val j.val) := by
        unfold mixedClassKernel Mclass
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro a ha
        rw [Finset.mul_sum]
      _ = ∑ a, p₀ a := by
        apply Finset.sum_congr rfl
        intro a ha
        rw [hrowClass a c i, mul_one]
      _ = 1 := hmass
  have hirr : ∀ c i j, Path
      (fun a b => 0 < mixedClassKernel p₀ Mclass c a b) i j := by
    intro c i j
    exact terminal_class_internal_paths (hterminal c) i j
  let repClass : ∀ c, R c := fun c => ⟨rep c, communicates_refl edge (rep c)⟩
  obtain ⟨sigma, hsigma⟩ := exists_positive_stationary_rows_for_classes_from_kernel
    (R := R) repClass p₀ Mclass hp₀ hMclass hrowsClass hirr
  exact ⟨sigma, hsigma, hrowClass, hcover, hseparated⟩

/-- Complete ordered-field stationary-row instantiation for every terminal
communicating class of the finite reference-mixture graph. Unlike the lower-level
class theorem, this wrapper takes only a covering list of the actual finite
state set: the Init-only representative scan constructs the class index and
discharges terminality, coverage, and pairwise separation internally.

The result also returns the row sums of every symbol kernel restricted to each
terminal class, which are the candidate-law stochasticity premises consumed by
the affine packet chart. -/
theorem exists_positive_stationary_rows_for_every_terminal_class
    {I X : Type} [Fintype I] [Fintype X] [DecidableEq X]
    (p₀ : I → K) (M : I → X → X → K)
    (vertices : List X) (cover : ∀ x, x ∈ vertices)
    (hp₀ : ∀ a, 0 < p₀ a) (hmass : (∑ a, p₀ a) = 1)
    (hM : ∀ a i j, 0 ≤ M a i j)
    (hrowsM : ∀ a i, (∑ j, M a i j) = 1) :
    ∃ reps : List X, reps.Nodup ∧
      (∀ c : Fin reps.length, Terminal
        (fun i j => 0 < mixedKernel p₀ M i j) (reps.get c)) ∧
      (∀ x, Terminal (fun i j => 0 < mixedKernel p₀ M i j) x →
        ∃ c : Fin reps.length, Communicates
          (fun i j => 0 < mixedKernel p₀ M i j) (reps.get c) x) ∧
      (∀ c d : Fin reps.length, c ≠ d →
        ¬ Communicates (fun i j => 0 < mixedKernel p₀ M i j)
          (reps.get c) (reps.get d)) ∧
      ∃ sigma : ∀ c : Fin reps.length,
        recurrentClassCarrier p₀ M (reps.get c) → K,
        (∀ c, (∀ i, 0 < sigma c i) ∧
          (∑ i, sigma c i) = 1 ∧
          ∀ j, rowStep
            (mixedClassKernel p₀
              (fun a c i j => M a i.val j.val) c) (sigma c) j = sigma c j) ∧
        (∀ a c i,
          (∑ j : recurrentClassCarrier p₀ M (reps.get c), M a i.val j.val) = 1) := by
  let edge : X → X → Prop := fun i j => 0 < mixedKernel p₀ M i j
  obtain ⟨reps, hnodup, hterminal, hcover, hseparated⟩ :=
    Scientific.Inference.FiniteTerminalClassEnumeration.finite_terminal_representative_index
      edge vertices cover
  obtain ⟨sigma, hsigma, hrowClass, _, _⟩ :=
    exists_positive_stationary_rows_for_terminal_classes p₀ M
      (fun c : Fin reps.length => reps.get c) hp₀ hmass hM hrowsM
      hterminal hcover hseparated
  exact ⟨reps, hnodup, hterminal, hcover, hseparated, sigma, hsigma, hrowClass⟩
end ResourceEliminationCertificates.FinitePacketStationaryPositive

#print axioms ResourceEliminationCertificates.FinitePacketStationaryPositive.absRow_fixed
#print axioms ResourceEliminationCertificates.FinitePacketStationaryPositive.exists_positive_stationary_row_of_nonzero_fixed
#print axioms ResourceEliminationCertificates.FinitePacketStationaryPositive.exists_positive_stationary_rows_for_classes
#print axioms ResourceEliminationCertificates.FinitePacketStationaryPositive.exists_positive_stationary_rows_for_classes_from_kernel
#print axioms ResourceEliminationCertificates.FinitePacketStationaryPositive.exists_positive_stationary_rows_for_terminal_classes
#print axioms ResourceEliminationCertificates.FinitePacketStationaryPositive.exists_positive_stationary_rows_for_every_terminal_class

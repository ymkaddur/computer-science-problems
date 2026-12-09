import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.BigOperators.Field

/-!
# Finite stochastic blocks: invariant-row existence

This is a small, independent formal core for the finite-packet argument.
It isolates the rank-nullity step over an arbitrary field. Positivity and
normalization of the invariant row require the ordered-field argument recorded
in the accompanying D review; this theorem alone does not assert them.
-/

namespace ResourceEliminationCertificates.FinitePacketStationaryKernel

open scoped BigOperators

variable {K : Type*} [Field K]
variable {T : Type*} [Fintype T]

def rowStep (M : T → T → K) (x : T → K) (j : T) : K :=
  ∑ i, x i * M i j

def rowAction (M : T → T → K) : (T → K) →ₗ[K] (T → K) where
  toFun x j := rowStep M x j
  map_add' x y := by
    funext j
    simp [rowStep, add_mul, Finset.sum_add_distrib]
  map_smul' c x := by
    funext j
    simp [rowStep, mul_assoc, mul_comm, mul_left_comm]

theorem ker_ne_bot_of_range_le_proper
    {V W : Type*} [AddCommGroup V] [Module K V]
    [AddCommGroup W] [Module K W]
    [FiniteDimensional K V] [FiniteDimensional K W]
    (f : V →ₗ[K] W) (U : Submodule K W)
    (hdim : finrank K V = finrank K W)
    (hproper : U ≠ ⊤)
    (hrange : LinearMap.range f ≤ U) :
    LinearMap.ker f ≠ ⊥ := by
  have hUlt : U < ⊤ := lt_of_le_of_ne le_top hproper
  have hUrank : finrank K U < finrank K W :=
    Submodule.finrank_lt_finrank_of_lt hUlt
  have hrank : finrank K (LinearMap.range f) < finrank K V := by
    calc
      finrank K (LinearMap.range f) ≤ finrank K U :=
        Submodule.finrank_mono hrange
      _ < finrank K W := hUrank
      _ = finrank K V := hdim.symm
  exact LinearMap.ker_ne_bot_of_finrank_lt hrank

/-- A finite row-stochastic block has a nonzero invariant row.

The row-sum convention is `sum_j M i j = 1`, so `rowAction M` acts on row
vectors by `(x M)_j = sum_i x_i M_ij`. The proof only uses preservation of
the coordinate-sum functional and finite-dimensional rank-nullity.
-/
theorem stationaryKernel_nontrivial
    [Nonempty T] (M : T → T → K)
    (hrows : ∀ i, (∑ j, M i j) = 1) :
    LinearMap.ker (LinearMap.id - rowAction M) ≠ ⊥ := by
  classical
  let total : (T → K) →ₗ[K] K where
    toFun x := ∑ i, x i
    map_add' x y := by simp [Finset.sum_add_distrib]
    map_smul' c x := by simp [Finset.mul_sum, mul_comm]
  have hpreserve : total.comp (rowAction M) = total := by
    ext x
    change (∑ j, ∑ i, x i * M i j) = ∑ i, x i
    calc
      (∑ j, ∑ i, x i * M i j) =
          ∑ i, x i * (∑ j, M i j) := by
        rw [Finset.sum_comm]
        simp only [Finset.mul_sum]
      _ = ∑ i, x i := by
        apply Finset.sum_congr rfl
        intro i _
        rw [hrows i]
        simp
  have hproper : LinearMap.ker total ≠ ⊤ := by
    intro htop
    let e : T → K := fun _ => 1
    have he : e ∈ LinearMap.ker total := by
      rw [htop]
      exact Submodule.mem_top
    have heq : total e = 0 := LinearMap.mem_ker.mp he
    have hcard : (0 : K) < (Fintype.card T : K) :=
      Nat.cast_pos.mpr Fintype.card_pos
    have hsum : total e = (Fintype.card T : K) := by
      simp [total, e]
    rw [hsum] at heq
    exact (ne_of_gt hcard) heq
  have hrange :
      LinearMap.range (LinearMap.id - rowAction M) ≤ LinearMap.ker total := by
    intro y hy
    rcases hy with ⟨x, rfl⟩
    change total (x - rowAction M x) = 0
    rw [map_sub]
    have hMx : total (rowAction M x) = total x := congrFun hpreserve x
    rw [hMx]
    exact sub_self _
  exact ker_ne_bot_of_range_le_proper
    (LinearMap.id - rowAction M) (LinearMap.ker total) rfl hproper hrange

end ResourceEliminationCertificates.FinitePacketStationaryKernel

#print axioms ResourceEliminationCertificates.FinitePacketStationaryKernel.stationaryKernel_nontrivial

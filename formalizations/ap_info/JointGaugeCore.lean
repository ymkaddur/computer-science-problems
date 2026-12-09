import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-! Algebraic components of the joint forward/reverse observation theorem.
The span premises below are mathematical hypotheses, not admitted
matrix facts. The geometric rank-one generation is proved in the paper. -/
namespace JointGauge

theorem scalar_separation {K : Type*} [Field K]
    (a b θ t u : K) (hθ : θ ≠ 0) (htu : t ≠ u)
    (ht : (1+t*θ)*a=b) (hu : (1+u*θ)*a=b) :
    a=0 ∧ b=0 := by
  have he : (t-u)*θ*a=0 := by
    calc
      _ = (1+t*θ)*a-(1+u*θ)*a := by ring
      _ = 0 := by rw [ht,hu,sub_self]
  have htu' : t-u≠0 := sub_ne_zero.mpr htu
  have ha : a=0 := (mul_eq_zero.mp he).resolve_left (mul_ne_zero htu' hθ)
  exact ⟨ha,by simpa [ha] using ht.symm⟩

theorem mixed_inverse_identity {R : Type*} [Ring R]
    (X Y : R) :
    (1+Y)*(1+X)-(1+X)-(1+Y)+1=Y*X := by
  noncomm_ring

/-- Two scalar samples on each spanning direction separate the forward
and inverse linear forms. Remaining inverse directions are handled by
the actual joint-fiber relations. This proves the dual separation step. -/
theorem joint_linear_separation {K V : Type*}
    [Field K] [AddCommGroup V] [Module K V]
    (L D : Submodule K V) (S T : Set V)
    (hS : Submodule.span K S = L) (hT : Submodule.span K T = D)
    (a b : V →ₗ[K] K)
    (hs : ∀ z ∈ S, ∃ θ t u : K, θ≠0 ∧ t≠u ∧
        (1+t*θ)*a z=b z ∧ (1+u*θ)*a z=b z)
    (ht : ∀ d ∈ T, ∃ z ∈ L, a z+b d=0) :
    (∀ z∈L,a z=0) ∧ (∀ d∈D,b d=0) := by
  have hSa : S ⊆ LinearMap.ker a := by
    intro z hz
    obtain ⟨θ,t,u,hθ,htu,ht,hu⟩ := hs z hz
    exact LinearMap.mem_ker.mpr (scalar_separation (a z) (b z) θ t u hθ htu ht hu).1
  have hLa : L ≤ LinearMap.ker a := by
    rw [← hS]
    exact Submodule.span_le.mpr hSa
  have hzero : ∀ z∈L,a z=0 := fun z hz => LinearMap.mem_ker.mp (hLa hz)
  have hTb : T ⊆ LinearMap.ker b := by
    intro d hd
    obtain ⟨z,hz,he⟩ := ht d hd
    rw [hzero z hz,zero_add] at he
    exact LinearMap.mem_ker.mpr he
  have hDb : D ≤ LinearMap.ker b := by
    rw [← hT]
    exact Submodule.span_le.mpr hTb
  exact ⟨hzero,fun d hd => LinearMap.mem_ker.mp (hDb hd)⟩

#print axioms scalar_separation
#print axioms mixed_inverse_identity
#print axioms joint_linear_separation

end JointGauge

import Mathlib.Data.Rat.Lemmas
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.NormNum

namespace CycleSlice

/-- Scalar coordinates of the two rank-two triangular relative transforms. -/
structure TreeTuple (K : Type*) where
  x : K
  y : K
  z : K
  w : K

def admissible {K : Type*} [Zero K] (t : TreeTuple K) : Prop :=
  t.y ≠ 0 ∧ t.z ≠ 0

def closing {K : Type*} [Ring K] (t : TreeTuple K) : K × K :=
  (t.z+t.x*t.w,t.x)

def cyclic {K : Type*} [Ring K] (t : TreeTuple K) : Prop :=
  admissible t ∧ closing t = (1,0)

/-- Every actual cyclic tuple obeys the additional reader constraint. -/
theorem cyclic_reader {K : Type*} [Ring K] (t : TreeTuple K)
    (h : cyclic t) : t.z=1 := by
  have hx : t.x=0 := congrArg Prod.snd h.2
  have hz : t.z+t.x*t.w=1 := congrArg Prod.fst h.2
  simpa [hx] using hz

def plusTuple : TreeTuple ℚ := ⟨1,1,2,-1⟩
def minusTuple : TreeTuple ℚ := ⟨-1,1,2,1⟩
def referenceTuple : TreeTuple ℚ := ⟨0,1,1,0⟩

/-- Complete rational strict-slice certificate in the triangular chart.
The mean refers to the observed path-product coordinates, not to
multiplying the means of the two matrices. -/
theorem strict_slice_certificate :
    cyclic referenceTuple ∧ admissible plusTuple ∧ admissible minusTuple ∧
    ((closing plusTuple).1+(closing minusTuple).1)/2=1 ∧
    ((closing plusTuple).2+(closing minusTuple).2)/2=0 ∧
    (plusTuple.z+minusTuple.z)/2≠1 := by
  norm_num [cyclic,admissible,closing,referenceTuple,plusTuple,minusTuple]

/-- Row constraints on relative gauges become homogeneous linear
constraints in the original gauges, with two-sided inverse equations. -/
theorem homogeneous_gauge_iff {K : Type*} [Ring K]
    {a r : Type*} [Fintype r] [DecidableEq r]
    (A D : Matrix a r K) (G J Jinv : Matrix r r K)
    (hl : Jinv*J=1) (hr : J*Jinv=1) :
    A*(G*Jinv)=D ↔ A*G=D*J := by
  constructor
  · intro h
    calc
      A*G = (A*(G*Jinv))*J := by
        rw [Matrix.mul_assoc A (G*Jinv) J, Matrix.mul_assoc G Jinv J,hl,Matrix.mul_one]
      _ = D*J := by rw [h]
  · intro h
    calc
      A*(G*Jinv) = (A*G)*Jinv := (Matrix.mul_assoc A G Jinv).symm
      _ = (D*J)*Jinv := by rw [h]
      _ = D := by rw [Matrix.mul_assoc D J Jinv,hr,Matrix.mul_one]

/-- Full right factor is used through its right inverse, with
consistency of the observed rectangle explicitly required. -/
theorem full_side_equivalence {K : Type*} [Ring K]
    {a r b : Type*} [Fintype r] [Fintype b] [DecidableEq r]
    (A D : Matrix a r K) (H : Matrix r r K)
    (B : Matrix r b K) (R : Matrix b r K) (C : Matrix a b K)
    (hR : B*R=1) (hC : D*B=C) :
    (A*H)*B=C ↔ A*H=D := by
  constructor
  · intro h
    calc
      A*H = ((A*H)*B)*R := by
        rw [Matrix.mul_assoc (A*H) B R,hR,Matrix.mul_one]
      _ = C*R := by rw [h]
      _ = D := by rw [← hC, Matrix.mul_assoc D B R,hR,Matrix.mul_one]
  · intro h
    rw [h,hC]

#print axioms cyclic_reader
#print axioms strict_slice_certificate
#print axioms homogeneous_gauge_iff
#print axioms full_side_equivalence

end CycleSlice

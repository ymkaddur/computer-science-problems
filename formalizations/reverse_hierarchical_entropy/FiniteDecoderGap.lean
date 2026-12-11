import FiniteSignedBitScores

namespace ReverseHierarchicalEntropy.FiniteDecoderGap
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteSignedBitScores

set_option maxHeartbeats 25000

noncomputable def rangeBad {W : Type} {A : WeightAlgebra W} (O : WeightOrder A)
    (lo hi v : W) : Bool := by
  classical
  exact if O.le lo v ∧ O.le v hi then false else true

def scaledValue {W : Type} (A : WeightAlgebra W) (L J o : Nat) (i : Fin o) : W :=
  countWeight A (2*L*min i.val J)

theorem add_cancel_gap {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (x h m : W) (hle : O.le (A.add x h) m) :
    O.le h (A.add m (N.neg x)) := by
  have hh := O.add_mono _ _ _ _ hle (O.refl (N.neg x))
  rw [A.add_assoc, A.add_comm h (N.neg x), ← A.add_assoc, N.add_neg, A.zero_add] at hh
  exact hh

theorem decoded_gap {W : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (N : SignedOps O) (L J lo hi d F : Nat) (hL : 0 < L)
    (hlo : lo ≤ J) (m h : W)
    (hlow : 0 < lo → O.le (A.add (countWeight A (2*L*lo)) h) m)
    (hhigh : hi < J → O.le (A.add m h) (countWeight A (2*L*(hi+1))))
    (hb : rangeBad O (countWeight A (2*L*lo)) (countWeight A (2*L*hi))
        (countWeight A (2*L*min (d*F/L) J)) = true) :
    let z := A.add (countWeight A (2*d*F)) (N.neg m)
    O.le h z ∨ O.le h (N.neg z) := by
  classical
  by_cases hl : lo ≤ min (d*F/L) J
  · have hh : ¬ min (d*F/L) J ≤ hi := by
      intro hh
      have h1 := countWeight_mono O (Nat.mul_le_mul_left (2*L) hl)
      have h2 := countWeight_mono O (Nat.mul_le_mul_left (2*L) hh)
      simp [rangeBad,h1,h2] at hb
    have hhj : hi < J := by
      have h0 := Nat.min_le_right (d*F/L) J
      omega
    have hhf : hi+1 ≤ d*F/L := by
      have h0 := Nat.min_le_left (d*F/L) J
      omega
    have hn : (hi+1)*L ≤ d*F := (Nat.le_div_iff_mul_le hL).mp hhf
    have hn' := Nat.mul_le_mul_left 2 hn
    have hc : 2*L*(hi+1) ≤ 2*d*F := by
      rw [show 2*L*(hi+1) = 2*((hi+1)*L) by ac_rfl, Nat.mul_assoc]
      exact hn'
    left
    exact add_cancel_gap N m h _ (O.trans _ _ _ (hhigh hhj) (countWeight_mono O hc))
  · have hl' : 0 < lo := by
      cases lo with
      | zero => exact False.elim (hl (Nat.zero_le _))
      | succ k => exact Nat.succ_pos k
    have hlf : d*F/L < lo := by
      by_cases h1 : lo ≤ d*F/L
      · exact False.elim (hl (Nat.le_min.mpr ⟨h1,hlo⟩))
      · omega
    have hn : d*F < lo*L := (Nat.div_lt_iff_lt_mul hL).mp hlf
    have hn' := Nat.mul_le_mul_left 2 (Nat.le_of_lt hn)
    have hc : 2*d*F ≤ 2*L*lo := by
      rw [show 2*L*lo = 2*(lo*L) by ac_rfl, Nat.mul_assoc]
      exact hn'
    let v := countWeight A (2*d*F)
    have hm := O.trans _ _ _
      (O.add_mono _ _ _ _ (countWeight_mono O hc) (O.refl h)) (hlow hl')
    have hh := add_cancel_gap N v h m hm
    right
    change O.le h (N.neg (A.add v (N.neg m)))
    rw [N.neg_add,N.neg_neg,A.add_comm (N.neg v) m]
    exact hh

end ReverseHierarchicalEntropy.FiniteDecoderGap

#print axioms ReverseHierarchicalEntropy.FiniteDecoderGap.decoded_gap

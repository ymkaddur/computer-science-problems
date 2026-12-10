import Scientific.Algebra.BinaryGraphGramTransfer

/-! Candidate composition of the verified improper-binary determinant and
projection core with the minimum-driven full graph congruence. This file is
kept outside the checked roots until the exact-source bounded build passes.
-/

namespace Scientific.Algebra.BinaryImproperTransferComposition

open Scientific.Algebra.ExtendedBinaryNormWitness
open Scientific.Algebra.EffectiveDyadicDVR
open Scientific.Algebra.BinaryGraphTransfer
open Scientific.Algebra.BinaryGraphGramTransfer

theorem binaryImproperTransfer_with_minimum_graph
    {D : Scientific.Algebra.EffectiveDyadicDVR.SuppliedBackend}
    (pi a g c b correction : D.O) (t u n m : Nat)
    (hpi : D.ring.value pi = some 1)
    (hunit : UnitInverse D.ring (binaryDeterminant D.ring a g c))
    (ha : D.ring.value (D.ring.mul (ringPower D.ring pi t) a) = some u)
    (hmin : minE
      (D.ring.value (D.ring.mul (ringPower D.ring pi t) a))
      (minE (D.ring.value
        (doubledCross D.ring (D.ring.mul (ringPower D.ring pi t) g)))
        (D.ring.value (D.ring.mul (ringPower D.ring pi t) c))) = some n)
    (htn : t < n)
    (hb : D.ring.value b = some m)
    (hgap : m + D.ramification ≤ n - t)
    (hepos : 0 < D.ramification) :
    (D.ring.value (binaryDeterminant D.ring
        (D.ring.mul (ringPower D.ring pi t) a)
        (D.ring.mul (ringPower D.ring pi t) g)
        (D.ring.mul (ringPower D.ring pi t) c)) = some (2*t) ∧
      binaryProjectionValue D.ring
        (D.ring.mul (ringPower D.ring pi t) a)
        (D.ring.mul (ringPower D.ring pi t) g)
        (D.ring.mul (ringPower D.ring pi t) c) =
          some (Int.ofNat (2*t) - Int.ofNat u) ∧
      D.ring.value (binaryDeterminant D.ring
        (D.ring.add a correction) g c) = some 0) ∧
    BinaryMinimumGraphCertificate D
      (D.ring.mul (ringPower D.ring pi t) a)
      (D.ring.mul (ringPower D.ring pi t) g)
      (D.ring.mul (ringPower D.ring pi t) c)
      (D.ring.mul (ringPower D.ring pi t) b)
      n (t+m) hmin
      (by
        rw [D.ring.value_mul, value_ringPower D.ring pi hpi t, hb]
        rfl)
      (by omega) hepos := by
  refine ⟨binaryImproperTransferCore D.ring pi a g c correction t u n
      hpi hunit ha hmin htn, ?_⟩
  apply binaryMinimum_graph_gram_transfer (D := D)
    (D.ring.mul (ringPower D.ring pi t) a)
    (D.ring.mul (ringPower D.ring pi t) g)
    (D.ring.mul (ringPower D.ring pi t) c)
    (D.ring.mul (ringPower D.ring pi t) b)
    n (t+m) hmin
  · rw [D.ring.value_mul, value_ringPower D.ring pi hpi t, hb]
    rfl
  · omega
  · exact hepos

end Scientific.Algebra.BinaryImproperTransferComposition

#print axioms Scientific.Algebra.BinaryImproperTransferComposition.binaryImproperTransfer_with_minimum_graph

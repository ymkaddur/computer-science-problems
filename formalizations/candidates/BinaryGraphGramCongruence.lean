import Scientific.Algebra.BinaryGraphTransfer

/-!
# Candidate: full bilinear Gram congruence for the rank-two donor graph

This file preserves the current proof attempt outside the checked library.
It is a working candidate and is intentionally not imported by the theorem
root. The graph-map inverse is checked in `BinaryGraphTransfer.lean`; this
candidate attempts the additional bilinear Gram identity under the actual
cross-cancellation hypothesis. The remaining Lean goal is additive
reassociation/cancellation of the two opposite cross terms. No theorem in
this file is counted as kernel-verified.
-/

namespace Scientific.Algebra.BinaryGraphGramCongruenceCandidate

open Scientific.Algebra.ExtendedBinaryNormWitness
open Scientific.Algebra.BinaryGraphTransfer

abbrev Vec2 (R : Type) := R × R

structure BilinearForm2 {R : Type} (V : ValuedCommRing R) where
  pair : Vec2 R → Vec2 R → R
  symm : ∀ x y, pair x y = pair y x
  add_left : ∀ x y z,
    pair (vecAdd V x y) z = V.add (pair x z) (pair y z)
  add_right : ∀ x y z,
    pair x (vecAdd V y z) = V.add (pair x y) (pair x z)
  scale_left : ∀ r x y,
    pair (vecScale V r x) y = V.mul r (pair x y)
  scale_right : ∀ r x y,
    pair x (vecScale V r y) = V.mul r (pair x y)

def blockPair {R : Type} {V : ValuedCommRing R}
    (F : BilinearForm2 V) (b : R) (x y : Vec2 R × R) : R :=
  V.add (F.pair x.1 y.1) (V.mul b (V.mul x.2 y.2))

def updatedDonorPair {R : Type} {V : ValuedCommRing R}
    (F : BilinearForm2 V) (b : R) (c : Vec2 R) (x y : Vec2 R) : R :=
  V.add (F.pair x y)
    (V.mul b (V.mul (rowPair V c x) (rowPair V c y)))

def updatedRecipient {R : Type} {V : ValuedCommRing R}
    (F : BilinearForm2 V) (b : R) (x : Vec2 R) : R :=
  V.add b (F.pair x x)

theorem graphMap3_gram_congruence {R : Type} (V : ValuedCommRing R)
    (F : BilinearForm2 V) (b : R) (x c u v : Vec2 R) (r q : R)
    (hcross : ∀ z, F.pair x z = V.neg (V.mul b (rowPair V c z))) :
    blockPair F b (graphMap3 V x c (u, r))
        (graphMap3 V x c (v, q)) =
      V.add (updatedDonorPair F b c u v)
        (V.mul (updatedRecipient F b x) (V.mul r q)) := by
  have hpair : F.pair (vecAdd V u (vecScale V r x))
      (vecAdd V v (vecScale V q x)) =
      V.add
        (V.add (F.pair u v) (V.mul q (F.pair u x)))
        (V.add (V.mul r (F.pair x v))
          (V.mul r (V.mul q (F.pair x x)))) := by
    calc
      F.pair (vecAdd V u (vecScale V r x))
          (vecAdd V v (vecScale V q x)) =
        V.add (F.pair u (vecAdd V v (vecScale V q x)))
          (F.pair (vecScale V r x) (vecAdd V v (vecScale V q x))) :=
            F.add_left _ _ _
      _ = V.add
          (V.add (F.pair u v) (F.pair u (vecScale V q x)))
          (V.add (F.pair (vecScale V r x) v)
            (F.pair (vecScale V r x) (vecScale V q x))) := by
              rw [F.add_right, F.add_right]
      _ = V.add
          (V.add (F.pair u v) (V.mul q (F.pair u x)))
          (V.add (V.mul r (F.pair x v))
            (V.mul r (V.mul q (F.pair x x)))) := by
              rw [F.scale_right, F.scale_left, F.scale_left, F.scale_right]
  have hproduct (a r' c' q' : R) :
      V.mul (V.add a r') (V.add c' q') =
        V.add (V.add (V.mul a c') (V.mul a q'))
          (V.add (V.mul r' c') (V.mul r' q')) := by
    calc
      V.mul (V.add a r') (V.add c' q') =
          V.add (V.mul a (V.add c' q'))
            (V.mul r' (V.add c' q')) := V.right_distrib _ _ _
      _ = V.add (V.add (V.mul a c') (V.mul a q'))
            (V.add (V.mul r' c') (V.mul r' q')) := by
              rw [V.left_distrib, V.left_distrib]
  have hux : F.pair u x = V.neg (V.mul b (rowPair V c u)) :=
    (F.symm u x).trans (hcross u)
  have hxv : F.pair x v = V.neg (V.mul b (rowPair V c v)) := hcross v
  have hY : V.mul b (V.mul r (rowPair V c v)) =
      V.mul r (V.mul b (rowPair V c v)) := by
    calc
      V.mul b (V.mul r (rowPair V c v)) =
          V.mul (V.mul b r) (rowPair V c v) := (V.mul_assoc _ _ _).symm
      _ = V.mul (V.mul r b) (rowPair V c v) := by rw [V.mul_comm b r]
      _ = V.mul r (V.mul b (rowPair V c v)) := V.mul_assoc _ _ _
  have hZ : V.mul b (V.mul (rowPair V c u) q) =
      V.mul q (V.mul b (rowPair V c u)) := by
    calc
      V.mul b (V.mul (rowPair V c u) q) =
          V.mul (V.mul b (rowPair V c u)) q := (V.mul_assoc _ _ _).symm
      _ = V.mul q (V.mul b (rowPair V c u)) := V.mul_comm _ _
  have hW : V.mul r (V.mul q (F.pair x x)) =
      V.mul (F.pair x x) (V.mul r q) := by
    calc
      V.mul r (V.mul q (F.pair x x)) =
          V.mul (V.mul r q) (F.pair x x) := (V.mul_assoc _ _ _).symm
      _ = V.mul (F.pair x x) (V.mul r q) := V.mul_comm _ _
  unfold blockPair updatedDonorPair updatedRecipient graphMap3
  rw [hpair, hproduct (rowPair V c u) r (rowPair V c v) q, hux, hxv]
  simp only [V.left_distrib]
  rw [hY, hZ, hW]
  simp [V.add_assoc, V.add_comm, add_left_comm V, mul_neg_right,
    add_neg_right]

end Scientific.Algebra.BinaryGraphGramCongruenceCandidate

import Scientific.Algebra.BinaryGraphTransfer

/-!
# Full bilinear Gram congruence for the rank-two donor graph

This module connects the minimum-selected binary norm witness to the concrete
integral graph row, derives cross cancellation and recipient valuation
preservation, composes the Schur inverse, and proves the full bilinear Gram
congruence for the concrete rank-two donor pairing. It does not instantiate
the effective DVR contract for an arbitrary finite extension of Q2.
-/

namespace Scientific.Algebra.BinaryGraphGramTransfer

open Scientific.Algebra.ExtendedBinaryNormWitness
open Scientific.Algebra.BinaryGraphTransfer

abbrev Vec2 (R : Type) := R × R

theorem add_add_swap {R : Type} (V : ValuedCommRing R)
    (a b c d : R) :
    V.add (V.add a b) (V.add c d) =
      V.add (V.add a c) (V.add b d) := by
  calc
    V.add (V.add a b) (V.add c d) =
        V.add a (V.add b (V.add c d)) := V.add_assoc _ _ _
    _ = V.add a (V.add c (V.add b d)) := by
      congr 1
      calc
        V.add b (V.add c d) = V.add (V.add b c) d :=
          (V.add_assoc _ _ _).symm
        _ = V.add (V.add c b) d := by rw [V.add_comm b c]
        _ = V.add c (V.add b d) := V.add_assoc _ _ _
    _ = V.add (V.add a c) (V.add b d) := (V.add_assoc _ _ _).symm

theorem add_cancel_intervening {R : Type} (V : ValuedCommRing R)
    (s w z : R) :
    V.add (V.add s w) (V.add (V.neg s) z) = V.add w z := by
  calc
    V.add (V.add s w) (V.add (V.neg s) z) =
        V.add (V.add s (V.neg s)) (V.add w z) :=
          add_add_swap V s w (V.neg s) z
    _ = V.add w z := by rw [add_neg_right, V.zero_add]

theorem add_neg_rearrange {R : Type} (V : ValuedCommRing R)
    (a s w z u : R) :
    V.add (V.add a (V.add (V.neg s) w))
      (V.add z (V.add u s)) =
    V.add a (V.add z (V.add u w)) := by
  calc
    V.add (V.add a (V.add (V.neg s) w))
        (V.add z (V.add u s)) =
      V.add a (V.add (V.add (V.neg s) w) (V.add z (V.add u s))) :=
        V.add_assoc _ _ _
    _ = V.add a
        (V.add (V.add z (V.neg s)) (V.add w (V.add u s))) := by
          congr 1
          calc
            V.add (V.add (V.neg s) w) (V.add z (V.add u s)) =
                V.add (V.add (V.neg s) z) (V.add w (V.add u s)) :=
                  add_add_swap V (V.neg s) w z (V.add u s)
            _ = V.add (V.add z (V.neg s)) (V.add w (V.add u s)) := by
                  rw [V.add_comm (V.neg s) z]
    _ = V.add a
        (V.add (V.add z (V.neg s)) (V.add (V.add w u) s)) := by
          congr 1
          congr 1
          exact (V.add_assoc w u s).symm
    _ = V.add a
        (V.add (V.add z (V.add w u)) (V.add (V.neg s) s)) := by
          congr 1
          exact add_add_swap V z (V.neg s) (V.add w u) s
    _ = V.add a
        (V.add (V.add z (V.add w u)) (V.add s (V.neg s))) := by
          rw [V.add_comm (V.neg s) s]
    _ = V.add a (V.add z (V.add w u)) := by
          rw [add_neg_right, V.add_zero]
    _ = V.add a (V.add z (V.add u w)) := by
          rw [V.add_comm w u]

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

theorem binaryDonorPairing_symm {R : Type} (V : ValuedCommRing R)
    (a b c : R) (x y : Vec2 R) :
    (binaryDonorPairing V a b c).pair x y =
      (binaryDonorPairing V a b c).pair y x := by
  cases x with
  | mk x₁ x₂ =>
    cases y with
    | mk y₁ y₂ =>
      simp [binaryDonorPairing, V.right_distrib,
        V.mul_assoc, V.mul_comm, V.add_assoc, add_left_comm V]

theorem binaryDonorPairing_add_right {R : Type}
    (V : ValuedCommRing R) (a b c : R) (x y z : Vec2 R) :
    (binaryDonorPairing V a b c).pair x (vecAdd V y z) =
      V.add ((binaryDonorPairing V a b c).pair x y)
        ((binaryDonorPairing V a b c).pair x z) := by
  cases x with
  | mk x₁ x₂ =>
    cases y with
    | mk y₁ y₂ =>
      cases z with
      | mk z₁ z₂ =>
        simp [binaryDonorPairing, vecAdd, V.left_distrib,
          V.add_assoc, add_left_comm V]

theorem binaryDonorPairing_scale_right {R : Type}
    (V : ValuedCommRing R) (a b c r : R) (x y : Vec2 R) :
    (binaryDonorPairing V a b c).pair x (vecScale V r y) =
      V.mul r ((binaryDonorPairing V a b c).pair x y) := by
  cases x with
  | mk x₁ x₂ =>
    cases y with
    | mk y₁ y₂ =>
      simp [binaryDonorPairing, vecScale, V.left_distrib,
        V.mul_assoc, V.mul_comm, V.add_assoc]

def binaryDonorBilinearForm {R : Type} (V : ValuedCommRing R)
    (a b c : R) : BilinearForm2 V where
  pair := (binaryDonorPairing V a b c).pair
  symm := binaryDonorPairing_symm V a b c
  add_right := binaryDonorPairing_add_right V a b c
  scale_right := binaryDonorPairing_scale_right V a b c
  add_left := by
    intro x y z
    rw [binaryDonorPairing_symm, binaryDonorPairing_add_right,
      binaryDonorPairing_symm V a b c z x,
      binaryDonorPairing_symm V a b c z y]
  scale_left := by
    intro r x y
    rw [binaryDonorPairing_symm, binaryDonorPairing_scale_right,
      binaryDonorPairing_symm V a b c y x]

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
  simp only [mul_neg_right]
  have hnegPair :
      V.add (V.neg (V.mul q (V.mul b (rowPair V c u))))
        (V.add (V.neg (V.mul r (V.mul b (rowPair V c v))))
          (V.mul (F.pair x x) (V.mul r q))) =
      V.add (V.neg (V.add (V.mul r (V.mul b (rowPair V c v)))
        (V.mul q (V.mul b (rowPair V c u)))))
        (V.mul (F.pair x x) (V.mul r q)) := by
    calc
      V.add (V.neg (V.mul q (V.mul b (rowPair V c u))))
          (V.add (V.neg (V.mul r (V.mul b (rowPair V c v))))
            (V.mul (F.pair x x) (V.mul r q))) =
        V.add (V.add (V.neg (V.mul q (V.mul b (rowPair V c u))))
          (V.neg (V.mul r (V.mul b (rowPair V c v)))))
          (V.mul (F.pair x x) (V.mul r q)) := (V.add_assoc _ _ _).symm
      _ = V.add (V.neg (V.add (V.mul q (V.mul b (rowPair V c u)))
          (V.mul r (V.mul b (rowPair V c v)))))
          (V.mul (F.pair x x) (V.mul r q)) := by rw [← neg_add]
      _ = V.add (V.neg (V.add (V.mul r (V.mul b (rowPair V c v)))
          (V.mul q (V.mul b (rowPair V c u)))))
          (V.mul (F.pair x x) (V.mul r q)) := by
            exact congrArg (fun t =>
              V.add (V.neg t) (V.mul (F.pair x x) (V.mul r q)))
              (V.add_comm _ _)
  rw [V.add_assoc (F.pair u v)
    (V.neg (V.mul q (V.mul b (rowPair V c u))))
    (V.add (V.neg (V.mul r (V.mul b (rowPair V c v))))
      (V.mul (F.pair x x) (V.mul r q))), hnegPair]
  have hpos :
      V.add
        (V.add (V.mul b (V.mul (rowPair V c u) (rowPair V c v)))
          (V.mul q (V.mul b (rowPair V c u))))
        (V.add (V.mul r (V.mul b (rowPair V c v)))
          (V.mul b (V.mul r q))) =
      V.add (V.mul b (V.mul (rowPair V c u) (rowPair V c v)))
        (V.add (V.mul b (V.mul r q))
          (V.add (V.mul r (V.mul b (rowPair V c v)))
            (V.mul q (V.mul b (rowPair V c u))))) := by
    calc
      V.add (V.add (V.mul b (V.mul (rowPair V c u) (rowPair V c v)))
          (V.mul q (V.mul b (rowPair V c u))))
          (V.add (V.mul r (V.mul b (rowPair V c v)))
            (V.mul b (V.mul r q))) =
        V.add (V.mul b (V.mul (rowPair V c u) (rowPair V c v)))
          (V.add (V.mul q (V.mul b (rowPair V c u)))
            (V.add (V.mul r (V.mul b (rowPair V c v)))
              (V.mul b (V.mul r q)))) := V.add_assoc _ _ _
      _ = V.add (V.mul b (V.mul (rowPair V c u) (rowPair V c v)))
          (V.add (V.mul b (V.mul r q))
            (V.add (V.mul r (V.mul b (rowPair V c v)))
              (V.mul q (V.mul b (rowPair V c u))))) := by
                simp [V.add_assoc, V.add_comm]
  rw [hpos]
  rw [add_neg_rearrange V (F.pair u v)
    (V.add (V.mul r (V.mul b (rowPair V c v)))
      (V.mul q (V.mul b (rowPair V c u))))
    (V.mul (F.pair x x) (V.mul r q))
    (V.mul b (V.mul (rowPair V c u) (rowPair V c v)))
    (V.mul b (V.mul r q))]
  rw [← V.right_distrib]
  exact (V.add_assoc _ _ _).symm

/-- Full minimum-driven rank-two/rank-one transfer. The binary norm minimum
constructs the integral graph row, proves cross cancellation and recipient
valuation preservation, derives the Schur unit, and supplies both inverse
identities. The bilinear Gram congruence is then applied to the concrete
binary donor form, so the two updated blocks are exactly the orthogonal
diagonal blocks of the transformed Gram matrix. -/
def BinaryMinimumGraphCertificate
    {D : Scientific.Algebra.EffectiveDyadicDVR.SuppliedBackend}
    (a g c b : D.O) (n m : Nat)
    (hb : D.ring.value b = some m)
    : Prop :=
    (minE (D.ring.value a)
      (minE (D.ring.value (doubledCross D.ring g))
        (D.ring.value c)) = some n) ∧
    m + D.ramification ≤ n ∧ 0 < D.ramification ∧
    ∃ x row,
      ∃ hcross : ∀ z, (binaryDonorPairing D.ring a g c).pair x z =
        D.ring.neg (D.ring.mul b (rowPair D.ring row z)),
      ∃ hrecipient : D.ring.value
        (D.ring.add b ((binaryDonorPairing D.ring a g c).pair x x)) = some m,
      D.ring.value (binaryQuadraticForm D.ring a g c x.1 x.2) = some n ∧
      (∀ z : Vec2 D.O × D.O,
        graphMap3Inv D.ring x row
          (binary_schur_unit_of_preserved_recipient
            (binaryDonorPairing D.ring a g c) b x row m hcross hb
            hrecipient).inverse (graphMap3 D.ring x row z) = z ∧
        graphMap3 D.ring x row
          (graphMap3Inv D.ring x row
            (binary_schur_unit_of_preserved_recipient
              (binaryDonorPairing D.ring a g c) b x row m hcross hb
              hrecipient).inverse z) = z) ∧
      (∀ u v : Vec2 D.O, ∀ r q : D.O,
        blockPair (binaryDonorBilinearForm D.ring a g c) b
          (graphMap3 D.ring x row (u, r))
          (graphMap3 D.ring x row (v, q)) =
        D.ring.add
          (updatedDonorPair (binaryDonorBilinearForm D.ring a g c)
            b row u v)
          (D.ring.mul
            (updatedRecipient (binaryDonorBilinearForm D.ring a g c)
              b x)
            (D.ring.mul r q)))

theorem binaryMinimum_graph_gram_transfer
    {D : Scientific.Algebra.EffectiveDyadicDVR.SuppliedBackend}
    (a g c b : D.O) (n m : Nat)
    (hmin : minE (D.ring.value a)
      (minE (D.ring.value (doubledCross D.ring g))
        (D.ring.value c)) = some n)
    (hb : D.ring.value b = some m)
    (hme : m + D.ramification ≤ n)
    (hepos : 0 < D.ramification) :
    BinaryMinimumGraphCertificate a g c b n m hb := by
  obtain ⟨x, row, hcross, hrecipient, hnorm, hinverse⟩ :=
    binaryMinimum_transfer_graph_inverse (D := D)
      a g c b n m hmin hb hme hepos
  refine ⟨hmin, hme, hepos, x, row, hcross, hrecipient, hnorm,
    hinverse, ?_⟩
  intro u v r q
  exact graphMap3_gram_congruence D.ring
    (binaryDonorBilinearForm D.ring a g c) b x row u v r q hcross

end Scientific.Algebra.BinaryGraphGramTransfer

#print axioms Scientific.Algebra.BinaryGraphGramTransfer.graphMap3_gram_congruence
#print axioms Scientific.Algebra.BinaryGraphGramTransfer.binaryMinimum_graph_gram_transfer

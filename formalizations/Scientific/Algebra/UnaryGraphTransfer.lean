import Scientific.Algebra.EffectiveDyadicDVR

/-!
# Explicit graph congruence in the rank-one Schur-complement case

This module isolates the actual block change-of-basis map, not just its
determinant identity.  For a donor coordinate and a recipient coordinate the
graph matrix is `[[1,T],[S,1]]`.  Its Schur complement is `k=1-ST`; when `k`
is a unit the inverse is written explicitly.  The binary donor/recipient
transfer uses this same Schur complement after choosing the primitive norm
generator and recipient coordinate.  Higher-rank assembly must still verify
the corresponding rank-one module maps and their integrality in the supplied
DVR presentation.
-/

namespace Scientific.Algebra.UnaryGraphTransfer

open Scientific.Algebra.ExtendedBinaryNormWitness
open Scientific.Algebra.EffectiveDyadicDVR

/-- A two-by-two matrix over the supplied coefficient ring. -/
structure Matrix2 (R : Type) where
  m11 : R
  m12 : R
  m21 : R
  m22 : R

theorem matrix2_ext {R : Type} {M N : Matrix2 R}
    (h11 : M.m11 = N.m11) (h12 : M.m12 = N.m12)
    (h21 : M.m21 = N.m21) (h22 : M.m22 = N.m22) : M = N := by
  cases M
  cases N
  cases h11
  cases h12
  cases h21
  cases h22
  rfl

def Matrix2.apply {R : Type} (V : ValuedCommRing R)
    (M : Matrix2 R) (z : R × R) : R × R :=
  (V.add (V.mul M.m11 z.1) (V.mul M.m12 z.2),
   V.add (V.mul M.m21 z.1) (V.mul M.m22 z.2))

def Matrix2.transpose {R : Type} (M : Matrix2 R) : Matrix2 R :=
  ⟨M.m11, M.m21, M.m12, M.m22⟩

def Matrix2.mul {R : Type} (V : ValuedCommRing R)
    (M N : Matrix2 R) : Matrix2 R :=
  ⟨V.add (V.mul M.m11 N.m11) (V.mul M.m12 N.m21),
   V.add (V.mul M.m11 N.m12) (V.mul M.m12 N.m22),
   V.add (V.mul M.m21 N.m11) (V.mul M.m22 N.m21),
   V.add (V.mul M.m21 N.m12) (V.mul M.m22 N.m22)⟩

def Matrix2.diagonal {R : Type} (V : ValuedCommRing R)
    (a b : R) : Matrix2 R := ⟨a, V.zero, V.zero, b⟩

/-- The actual graph change-of-basis matrix `[[1,T],[S,1]]`. -/
def graphMatrix {R : Type} (V : ValuedCommRing R) (s t : R) : Matrix2 R :=
  ⟨V.one, t, s, V.one⟩

def graphMap {R : Type} (V : ValuedCommRing R) (s t : R)
    (z : R × R) : R × R :=
  (V.add z.1 (V.mul t z.2), V.add (V.mul s z.1) z.2)

theorem graphMatrix_apply {R : Type} (V : ValuedCommRing R)
    (s t : R) (z : R × R) :
    Matrix2.apply V (graphMatrix V s t) z = graphMap V s t z := by
  simp [Matrix2.apply, graphMatrix, graphMap, V.one_mul]

/-- Exact congruence calculation for the graph matrix.  The diagonal entries
are the donor and recipient rank-one updates, and both off-diagonal entries
are the same cross-block correction. -/
theorem graphMatrix_congruence_entries {R : Type}
    (V : ValuedCommRing R) (a b t s : R) :
    Matrix2.mul V
      (Matrix2.mul V (Matrix2.transpose (graphMatrix V s t))
        (Matrix2.diagonal V a b))
      (graphMatrix V s t) =
    ⟨V.add a (V.mul (V.mul s s) b),
      V.add (V.mul a t) (V.mul s b),
      V.add (V.mul t a) (V.mul b s),
      V.add b (V.mul (V.mul t t) a)⟩ := by
  apply matrix2_ext
  · simp [Matrix2.mul, Matrix2.transpose, Matrix2.diagonal,
      graphMatrix, V.one_mul, V.mul_one, V.mul_zero,
      V.add_zero, V.zero_add]
    calc
      V.add a (V.mul (V.mul s b) s) =
          V.add a (V.mul s (V.mul b s)) := by rw [V.mul_assoc]
      _ = V.add a (V.mul s (V.mul s b)) := by rw [V.mul_comm b s]
      _ = V.add a (V.mul (V.mul s s) b) := by
            rw [(V.mul_assoc _ _ _).symm]
  · simp [Matrix2.mul, Matrix2.transpose, Matrix2.diagonal,
      graphMatrix, V.one_mul, V.mul_one, V.mul_zero,
      V.add_zero, V.zero_add]
  · simp [Matrix2.mul, Matrix2.transpose, Matrix2.diagonal,
      graphMatrix, V.one_mul, V.mul_one, V.mul_zero,
      V.add_zero, V.zero_add]
  · simp [Matrix2.mul, Matrix2.transpose, Matrix2.diagonal,
      graphMatrix, V.one_mul, V.mul_one, V.mul_zero,
      V.add_zero, V.zero_add]
    calc
      V.add (V.mul (V.mul t a) t) b =
          V.add (V.mul t (V.mul a t)) b := by rw [V.mul_assoc]
      _ = V.add (V.mul t (V.mul t a)) b := by rw [V.mul_comm a t]
      _ = V.add (V.mul (V.mul t t) a) b := by rw [(V.mul_assoc _ _ _).symm]
      _ = V.add b (V.mul (V.mul t t) a) := V.add_comm _ _

/-- The supplied cross-cancellation identity makes the graph congruence
orthogonal: the transformed Gram matrix is exactly diagonal. -/
theorem graphMatrix_congruence_diagonal {R : Type}
    (V : ValuedCommRing R) (a b t s : R)
    (hcross : V.add (V.mul a t) (V.mul s b) = V.zero) :
    Matrix2.mul V
      (Matrix2.mul V (Matrix2.transpose (graphMatrix V s t))
        (Matrix2.diagonal V a b))
      (graphMatrix V s t) =
    Matrix2.diagonal V
      (V.add a (V.mul (V.mul s s) b))
      (V.add b (V.mul (V.mul t t) a)) := by
  rw [graphMatrix_congruence_entries]
  have hcross' : V.add (V.mul t a) (V.mul b s) = V.zero := by
    rw [V.mul_comm t a, V.mul_comm b s]
    exact hcross
  simp [Matrix2.diagonal, hcross, hcross']

def graphMapInv {R : Type} (V : ValuedCommRing R) (s t kinv : R)
    (z : R × R) : R × R :=
  let y := V.mul kinv (sub V z.2 (V.mul s z.1))
  (sub V z.1 (V.mul t y), y)

theorem sub_add_cancel_right {R : Type} (V : ValuedCommRing R)
    (x y : R) : sub V (V.add x y) y = x := by
  unfold sub
  calc
    V.add (V.add x y) (V.neg y) =
        V.add x (V.add y (V.neg y)) := V.add_assoc x y (V.neg y)
    _ = V.add x V.zero := by rw [add_neg_right]
    _ = x := V.add_zero x

theorem add_sub_cancel_left {R : Type} (V : ValuedCommRing R)
    (x y : R) : V.add x (sub V y x) = y := by
  unfold sub
  calc
    V.add x (V.add y (V.neg x)) =
        V.add (V.add x y) (V.neg x) := (V.add_assoc x y (V.neg x)).symm
    _ = V.add (V.add y x) (V.neg x) := by rw [V.add_comm x y]
    _ = V.add y (V.add x (V.neg x)) := V.add_assoc y x (V.neg x)
    _ = V.add y V.zero := by rw [add_neg_right]
    _ = y := V.add_zero y

theorem sub_add {R : Type} (V : ValuedCommRing R)
    (x y z : R) :
    V.add (sub V x y) z = sub V (V.add x z) y := by
  unfold sub
  calc
    V.add (V.add x (V.neg y)) z =
        V.add x (V.add (V.neg y) z) := V.add_assoc x (V.neg y) z
    _ = V.add x (V.add z (V.neg y)) := by
          rw [V.add_comm (V.neg y) z]
    _ = V.add (V.add x z) (V.neg y) := (V.add_assoc x z (V.neg y)).symm

theorem add_sub_cancel_right {R : Type} (V : ValuedCommRing R)
    (x y : R) : V.add (sub V x y) y = x := by
  unfold sub
  calc
    V.add (V.add x (V.neg y)) y =
        V.add x (V.add (V.neg y) y) := V.add_assoc x (V.neg y) y
    _ = V.add x V.zero := by rw [V.add_left_neg]
    _ = x := V.add_zero x

theorem mul_sub_right {R : Type} (V : ValuedCommRing R)
    (x y z : R) :
    V.mul (sub V x y) z = sub V (V.mul x z) (V.mul y z) := by
  unfold sub
  calc
    V.mul (V.add x (V.neg y)) z =
        V.add (V.mul x z) (V.mul (V.neg y) z) := V.right_distrib _ _ _
    _ = V.add (V.mul x z) (V.neg (V.mul y z)) := by
      rw [mul_neg_left]

/-- The cross-block cancellation equation and the recipient Gram update imply
the Schur-complement identity `k=1-ST`.  Cancellation is performed in the
supplied DVR domain, not by cancelling a nonunit inside an arbitrary ring. -/
theorem schur_eq_of_cross_and_update {D : SuppliedBackend}
    (donor recipient donorMap recipientMap schur : D.O)
    (n : Nat)
    (hrecipient : D.ring.value recipient = some n)
    (hcross : D.ring.add (D.ring.mul donor donorMap)
      (D.ring.mul recipientMap recipient) = D.ring.zero)
    (hupdate : D.ring.mul schur recipient =
      D.ring.add recipient
        (D.ring.mul (D.ring.mul donorMap donorMap) donor)) :
    schur = sub D.ring D.ring.one
      (D.ring.mul recipientMap donorMap) := by
  have hcross' : D.ring.mul recipientMap recipient =
      D.ring.neg (D.ring.mul donor donorMap) := by
    have hzero := hcross
    rw [D.ring.add_comm] at hzero
    exact add_right_cancel D.ring
      (hzero.trans (D.ring.add_left_neg (D.ring.mul donor donorMap)).symm)
  have hformula : D.ring.mul
      (sub D.ring D.ring.one (D.ring.mul recipientMap donorMap)) recipient =
      D.ring.add recipient
        (D.ring.mul (D.ring.mul donorMap donorMap) donor) := by
    calc
      D.ring.mul (sub D.ring D.ring.one
          (D.ring.mul recipientMap donorMap)) recipient =
        D.ring.mul recipient
          (sub D.ring D.ring.one
            (D.ring.mul recipientMap donorMap)) :=
              D.ring.mul_comm _ _
      _ = sub D.ring (D.ring.mul recipient D.ring.one)
          (D.ring.mul recipient (D.ring.mul recipientMap donorMap)) :=
            mul_sub_left D.ring recipient D.ring.one
              (D.ring.mul recipientMap donorMap)
      _ = sub D.ring recipient
          (D.ring.mul donorMap
            (D.ring.mul recipientMap recipient)) := by
              congr 1
              rw [D.ring.mul_one]
              calc
                D.ring.mul recipient (D.ring.mul recipientMap donorMap) =
                    D.ring.mul (D.ring.mul recipient recipientMap) donorMap :=
                      (D.ring.mul_assoc _ _ _).symm
                _ = D.ring.mul (D.ring.mul recipientMap recipient) donorMap := by
                      rw [D.ring.mul_comm recipient recipientMap]
                _ = D.ring.mul donorMap
                    (D.ring.mul recipientMap recipient) := D.ring.mul_comm _ _
      _ = sub D.ring recipient
          (D.ring.mul donorMap
            (D.ring.neg (D.ring.mul donor donorMap))) := by
              rw [hcross']
      _ = D.ring.add recipient
          (D.ring.mul donorMap (D.ring.mul donor donorMap)) := by
              unfold sub
              rw [mul_neg_right, neg_neg]
      _ = D.ring.add recipient
          (D.ring.mul (D.ring.mul donorMap donorMap) donor) := by
              congr 1
              calc
                D.ring.mul donorMap (D.ring.mul donor donorMap) =
                    D.ring.mul donorMap (D.ring.mul donorMap donor) := by
                      rw [D.ring.mul_comm donor donorMap]
                _ = D.ring.mul (D.ring.mul donorMap donorMap) donor :=
                      (D.ring.mul_assoc _ _ _).symm
  have hrecipient_ne : recipient ≠ D.ring.zero := by
    intro hz
    have hzero := (D.ring.value_eq_infinity_iff recipient).2 hz
    rw [hrecipient] at hzero
    cases hzero
  apply D.mul_cancel_right schur recipient
    (sub D.ring D.ring.one (D.ring.mul recipientMap donorMap)) hrecipient_ne
  calc
    D.ring.mul schur recipient =
        D.ring.add recipient
          (D.ring.mul (D.ring.mul donorMap donorMap) donor) := hupdate
    _ = D.ring.mul
        (sub D.ring D.ring.one (D.ring.mul recipientMap donorMap)) recipient :=
          hformula.symm

/-- The Schur complement identity behind the explicit graph inverse. -/
theorem graph_schur_identity {R : Type} (V : ValuedCommRing R)
    (s t x y : R) :
    sub V (V.add (V.mul s x) y)
      (V.mul s (V.add x (V.mul t y))) =
      V.mul (sub V V.one (V.mul s t)) y := by
  have hdistrib : V.mul s (V.add x (V.mul t y)) =
      V.add (V.mul s x) (V.mul (V.mul s t) y) := by
    rw [V.left_distrib, V.mul_assoc]
  rw [hdistrib, sub, neg_add]
  calc
    V.add (V.add (V.mul s x) y)
        (V.add (V.neg (V.mul s x))
          (V.neg (V.mul (V.mul s t) y))) =
      V.add (V.add (V.mul s x) (V.neg (V.mul s x)))
        (V.add y (V.neg (V.mul (V.mul s t) y))) := by
          simp [V.add_assoc, V.add_comm, add_left_comm V]
    _ = V.add V.zero
        (sub V y (V.mul (V.mul s t) y)) := by
          unfold sub
          rw [add_neg_right]
    _ = sub V y (V.mul (V.mul s t) y) := V.zero_add _
    _ = V.mul (sub V V.one (V.mul s t)) y := by
          symm
          calc
            V.mul (sub V V.one (V.mul s t)) y =
                V.mul y (sub V V.one (V.mul s t)) := V.mul_comm _ _
            _ = sub V (V.mul y V.one) (V.mul y (V.mul s t)) :=
              mul_sub_left V y V.one (V.mul s t)
            _ = sub V y (V.mul (V.mul s t) y) := by
              rw [V.mul_one, V.mul_comm y (V.mul s t)]

/-- The graph map followed by its explicit Schur-complement inverse is the
identity. -/
theorem graphMapInv_graphMap {R : Type} (V : ValuedCommRing R)
    (s t kinv : R)
    (hleft : V.mul kinv (sub V V.one (V.mul s t)) = V.one)
    (z : R × R) :
    graphMapInv V s t kinv (graphMap V s t z) = z := by
  rcases z with ⟨x, y⟩
  change
    (sub V (V.add x (V.mul t y))
      (V.mul t (V.mul kinv
        (sub V (V.add (V.mul s x) y)
          (V.mul s (V.add x (V.mul t y)))))),
      V.mul kinv
        (sub V (V.add (V.mul s x) y)
          (V.mul s (V.add x (V.mul t y))))) = (x, y)
  have hschur := graph_schur_identity V s t x y
  have hy : V.mul kinv
      (sub V (V.add (V.mul s x) y)
        (V.mul s (V.add x (V.mul t y)))) = y := by
    rw [hschur, ← V.mul_assoc, hleft, V.one_mul]
  rw [hy]
  exact Prod.ext (sub_add_cancel_right V x (V.mul t y)) rfl

/-- The explicit Schur-complement inverse followed by the graph map is also
the identity. -/
theorem graphMap_graphMapInv {R : Type} (V : ValuedCommRing R)
    (s t kinv : R)
    (hright : V.mul (sub V V.one (V.mul s t)) kinv = V.one)
    (z : R × R) :
    graphMap V s t (graphMapInv V s t kinv z) = z := by
  rcases z with ⟨u, v⟩
  let y := V.mul kinv (sub V v (V.mul s u))
  change (V.add (sub V u (V.mul t y)) (V.mul t y),
    V.add (V.mul s (sub V u (V.mul t y))) y) = (u, v)
  have hscaled :
      V.mul (sub V V.one (V.mul s t))
        y =
      sub V v (V.mul s u) := by
    rw [← V.mul_assoc, hright, V.one_mul]
  have hmul : V.mul s (sub V u (V.mul t y)) =
      sub V (V.mul s u) (V.mul (V.mul s t) y) := by
    rw [mul_sub_left, V.mul_assoc]
  have hsubmul : sub V y (V.mul (V.mul s t) y) =
      V.mul (sub V V.one (V.mul s t)) y := by
    simpa [V.zero_mul, V.mul_zero, V.zero_add, V.mul_assoc] using
      (graph_schur_identity V s t V.zero y)
  have hsecond : V.add (V.mul s (sub V u (V.mul t y))) y = v := by
    calc
      V.add (V.mul s (sub V u (V.mul t y))) y =
          V.add (sub V (V.mul s u) (V.mul (V.mul s t) y)) y := by
            rw [hmul]
      _ = sub V (V.add (V.mul s u) y)
          (V.mul (V.mul s t) y) := sub_add V (V.mul s u)
            (V.mul (V.mul s t) y) y
      _ = V.add (V.mul s u)
          (sub V y (V.mul (V.mul s t) y)) := by
            unfold sub
            rw [V.add_assoc]
      _ = V.add (V.mul s u)
          (V.mul (sub V V.one (V.mul s t)) y) := by rw [hsubmul]
      _ = V.add (V.mul s u) (sub V v (V.mul s u)) := by rw [hscaled]
      _ = v := add_sub_cancel_left V (V.mul s u) v
  exact Prod.ext (add_sub_cancel_right V u (V.mul t y)) hsecond

/-- A unary donor/recipient transfer certificate in the supplied effective
dyadic DVR.  `cross_zero` is exactly the off-diagonal block cancellation;
`schur_update` identifies the Schur complement with the recipient's updated
Gram coefficient.  The strict valuation gaps are the norm-transfer
hypotheses, not hidden invertibility assumptions. -/
structure UnaryTransferData (D : SuppliedBackend) where
  donor : D.O
  recipient : D.O
  donorMap : D.O
  recipientMap : D.O
  schur : D.O
  donorValue : Nat
  recipientValue : Nat
  donorCorrectionValue : Nat
  recipientCorrectionValue : Nat
  donor_value : D.ring.value donor = some donorValue
  recipient_value : D.ring.value recipient = some recipientValue
  donor_correction_value :
    D.ring.value (D.ring.mul (D.ring.mul recipientMap recipientMap) recipient) =
      some donorCorrectionValue
  recipient_correction_value :
    D.ring.value (D.ring.mul (D.ring.mul donorMap donorMap) donor) =
      some recipientCorrectionValue
  donor_gap : donorValue < donorCorrectionValue
  recipient_gap : recipientValue < recipientCorrectionValue
  cross_zero : D.ring.add (D.ring.mul donor donorMap)
      (D.ring.mul recipientMap recipient) = D.ring.zero
  schur_update : D.ring.mul schur recipient =
      D.ring.add recipient
        (D.ring.mul (D.ring.mul donorMap donorMap) donor)

/-- Full unary graph transfer: both diagonal norm valuations are preserved,
the cross block is eliminated, and the explicit graph matrix
`[[1,T],[S,1]]` is invertible over the integer ring.  Its inverse is
`k^{-1} [[1,-T],[-S,1]]`, with `k=1-ST` obtained as a unit from the
recipient's unchanged valuation. -/
theorem unaryTransfer_complete {D : SuppliedBackend}
    (data : UnaryTransferData D) :
    D.ring.value (D.ring.add data.donor
      (D.ring.mul (D.ring.mul data.recipientMap data.recipientMap) data.recipient)) =
        some data.donorValue ∧
    D.ring.value (D.ring.add data.recipient
      (D.ring.mul (D.ring.mul data.donorMap data.donorMap) data.donor)) =
        some data.recipientValue ∧
    (∃ unitCert : UnitInverse D.ring data.schur,
      (∀ z : D.O × D.O,
        graphMapInv D.ring data.recipientMap data.donorMap
          unitCert.inverse
          (graphMap D.ring data.recipientMap data.donorMap z) = z) ∧
      (∀ z : D.O × D.O,
        graphMap D.ring data.recipientMap data.donorMap
          (graphMapInv D.ring data.recipientMap data.donorMap
            unitCert.inverse z) = z)) := by
  have hdonor := value_add_of_strict D.ring data.donor_value
    data.donor_correction_value data.donor_gap
  have hrecipient := value_add_of_strict D.ring data.recipient_value
    data.recipient_correction_value data.recipient_gap
  have hschurEq := schur_eq_of_cross_and_update
    data.donor data.recipient data.donorMap data.recipientMap data.schur
    data.recipientValue data.recipient_value data.cross_zero data.schur_update
  have hschurUnit := unit_of_preserved_product_value D data.schur
    data.recipient data.recipientValue data.recipient_value (by
      rw [data.schur_update]
      exact hrecipient)
  have hleft : D.ring.mul hschurUnit.inverse
      (sub D.ring D.ring.one
        (D.ring.mul data.recipientMap data.donorMap)) = D.ring.one := by
    rw [← hschurEq]
    exact hschurUnit.mul_left_inv
  have hright : D.ring.mul
      (sub D.ring D.ring.one
        (D.ring.mul data.recipientMap data.donorMap))
      hschurUnit.inverse = D.ring.one := by
    rw [← hschurEq]
    exact hschurUnit.mul_right_inv
  refine ⟨hdonor, hrecipient, ⟨hschurUnit, ?_, ?_⟩⟩
  · intro z
    exact graphMapInv_graphMap D.ring data.recipientMap data.donorMap
      hschurUnit.inverse hleft z
  · intro z
    exact graphMap_graphMapInv D.ring data.recipientMap data.donorMap
      hschurUnit.inverse hright z

end Scientific.Algebra.UnaryGraphTransfer

#print axioms Scientific.Algebra.UnaryGraphTransfer.graph_schur_identity
#print axioms Scientific.Algebra.UnaryGraphTransfer.graphMatrix_apply
#print axioms Scientific.Algebra.UnaryGraphTransfer.graphMapInv_graphMap
#print axioms Scientific.Algebra.UnaryGraphTransfer.graphMap_graphMapInv
#print axioms Scientific.Algebra.UnaryGraphTransfer.schur_eq_of_cross_and_update
#print axioms Scientific.Algebra.UnaryGraphTransfer.unaryTransfer_complete

import Scientific.Algebra.UnaryGraphTransfer

/-!
# Rank-two donor / rank-one recipient graph congruence

This is the active block of the binary norm-transfer matrix.  A binary donor
is represented by `R × R`; the recipient coordinate is scalar.  The graph
matrix is the explicit 3-by-3 block matrix

    [ I₂  x ]
    [ cᵀ  1 ] .

The Schur complement is `1-cᵀx`.  The theorem proves both inverse identities
for the graph action from a two-sided inverse of this scalar.  A passive
recipient coordinate is left unchanged, so this is the nontrivial active
submatrix of a binary-to-binary transfer.  The complete bilinear Gram
congruence is kept as an unverified candidate in
`formalizations/candidates/BinaryGraphGramCongruence.lean`; no concrete DVR
matrix instance or donor/receptor norm-preservation theorem is claimed here.
-/

namespace Scientific.Algebra.BinaryGraphTransfer

open Scientific.Algebra.ExtendedBinaryNormWitness
open Scientific.Algebra.EffectiveDyadicDVR
open Scientific.Algebra.UnaryGraphTransfer

abbrev Vec2 (R : Type) := R × R

def vecAdd {R : Type} (V : ValuedCommRing R) (x y : Vec2 R) : Vec2 R :=
  (V.add x.1 y.1, V.add x.2 y.2)

def vecSub {R : Type} (V : ValuedCommRing R) (x y : Vec2 R) : Vec2 R :=
  (sub V x.1 y.1, sub V x.2 y.2)

def vecScale {R : Type} (V : ValuedCommRing R) (r : R) (x : Vec2 R) : Vec2 R :=
  (V.mul r x.1, V.mul r x.2)

/-- A row functional on the binary donor. -/
def rowPair {R : Type} (V : ValuedCommRing R)
    (c x : Vec2 R) : R :=
  V.add (V.mul c.1 x.1) (V.mul c.2 x.2)

theorem rowPair_vecAdd {R : Type} (V : ValuedCommRing R)
    (c x y : Vec2 R) :
    rowPair V c (vecAdd V x y) =
      V.add (rowPair V c x) (rowPair V c y) := by
  unfold rowPair vecAdd
  rw [V.left_distrib, V.left_distrib]
  simp [V.add_assoc, add_left_comm V]

theorem rowPair_vecScale {R : Type} (V : ValuedCommRing R)
    (c x : Vec2 R) (r : R) :
    rowPair V c (vecScale V r x) =
      V.mul (rowPair V c x) r := by
  unfold rowPair vecScale
  have h₁ : V.mul c.1 (V.mul r x.1) =
      V.mul (V.mul c.1 x.1) r := by
    calc
      V.mul c.1 (V.mul r x.1) =
          V.mul (V.mul c.1 r) x.1 := (V.mul_assoc _ _ _).symm
      _ = V.mul (V.mul r c.1) x.1 := by rw [V.mul_comm c.1 r]
      _ = V.mul r (V.mul c.1 x.1) := V.mul_assoc _ _ _
      _ = V.mul (V.mul c.1 x.1) r := V.mul_comm _ _
  have h₂ : V.mul c.2 (V.mul r x.2) =
      V.mul (V.mul c.2 x.2) r := by
    calc
      V.mul c.2 (V.mul r x.2) =
          V.mul (V.mul c.2 r) x.2 := (V.mul_assoc _ _ _).symm
      _ = V.mul (V.mul r c.2) x.2 := by rw [V.mul_comm c.2 r]
      _ = V.mul r (V.mul c.2 x.2) := V.mul_assoc _ _ _
      _ = V.mul (V.mul c.2 x.2) r := V.mul_comm _ _
  rw [h₁, h₂, ← V.right_distrib]

theorem vecSub_add_cancel_right {R : Type} (V : ValuedCommRing R)
    (x y : Vec2 R) : vecAdd V (vecSub V x y) y = x := by
  cases x with
  | mk x₁ x₂ =>
    cases y with
    | mk y₁ y₂ =>
      simp [vecAdd, vecSub, add_sub_cancel_right]

theorem vecAdd_sub_cancel_right {R : Type} (V : ValuedCommRing R)
    (x y : Vec2 R) : vecSub V (vecAdd V x y) y = x := by
  cases x with
  | mk x₁ x₂ =>
    cases y with
    | mk y₁ y₂ =>
      simp [vecAdd, vecSub, sub_add_cancel_right]

theorem rowPair_vecSub {R : Type} (V : ValuedCommRing R)
    (c u x : Vec2 R) (y : R) :
    rowPair V c (vecSub V u (vecScale V y x)) =
      sub V (rowPair V c u) (V.mul (rowPair V c x) y) := by
  have hv : vecSub V u (vecScale V y x) =
      vecAdd V u (vecScale V (V.neg y) x) := by
    cases u with
    | mk u₁ u₂ =>
      cases x with
      | mk x₁ x₂ =>
        simp [vecSub, vecScale, vecAdd, sub, mul_neg_left]
  rw [hv, rowPair_vecAdd, rowPair_vecScale, mul_neg_right]
  rfl

def graphMap3 {R : Type} (V : ValuedCommRing R)
    (x c : Vec2 R) (z : Vec2 R × R) : Vec2 R × R :=
  (vecAdd V z.1 (vecScale V z.2 x),
    V.add (rowPair V c z.1) z.2)

/-- A concrete 3-by-3 matrix over the supplied integer ring. -/
structure Matrix3 (R : Type) where
  m11 : R
  m12 : R
  m13 : R
  m21 : R
  m22 : R
  m23 : R
  m31 : R
  m32 : R
  m33 : R

def Matrix3.apply {R : Type} (V : ValuedCommRing R)
    (M : Matrix3 R) (z : Vec2 R × R) : Vec2 R × R :=
  ((V.add (V.add (V.mul M.m11 z.1.1) (V.mul M.m12 z.1.2))
      (V.mul M.m13 z.2),
    V.add (V.add (V.mul M.m21 z.1.1) (V.mul M.m22 z.1.2))
      (V.mul M.m23 z.2)),
   V.add (V.add (V.mul M.m31 z.1.1) (V.mul M.m32 z.1.2))
     (V.mul M.m33 z.2))

/-- The Leibniz determinant of a 3-by-3 matrix over the commutative
coefficient ring. -/
def Matrix3.det {R : Type} (V : ValuedCommRing R) (M : Matrix3 R) : R :=
  V.add
    (V.add (V.mul (V.mul M.m11 M.m22) M.m33)
      (V.add (V.mul (V.mul M.m12 M.m23) M.m31)
        (V.mul (V.mul M.m13 M.m21) M.m32)))
    (V.neg
      (V.add
        (V.mul (V.mul M.m13 M.m22) M.m31)
        (V.add (V.mul (V.mul M.m12 M.m21) M.m33)
          (V.mul (V.mul M.m11 M.m23) M.m32))))

/-- Explicit integral graph matrix `[[1,0,x₁],[0,1,x₂],[c₁,c₂,1]]`. -/
def graphMatrix3 {R : Type} (V : ValuedCommRing R)
    (x c : Vec2 R) : Matrix3 R :=
  ⟨V.one, V.zero, x.1, V.zero, V.one, x.2, c.1, c.2, V.one⟩

theorem graphMatrix3_apply {R : Type} (V : ValuedCommRing R)
    (x c : Vec2 R) (z : Vec2 R × R) :
    Matrix3.apply V (graphMatrix3 V x c) z = graphMap3 V x c z := by
  rcases z with ⟨u, y⟩
  rcases u with ⟨u₁, u₂⟩
  simp [Matrix3.apply, graphMatrix3, graphMap3, vecAdd, vecScale,
    rowPair, V.one_mul, V.zero_mul, V.mul_comm, V.add_zero, V.zero_add]

/-- The determinant of the explicit graph matrix is exactly its Schur
complement `1-cᵀx`. -/
theorem graphMatrix3_det {R : Type} (V : ValuedCommRing R)
    (x c : Vec2 R) :
    Matrix3.det V (graphMatrix3 V x c) =
      sub V V.one (rowPair V c x) := by
  cases x with
  | mk x₁ x₂ =>
    cases c with
    | mk c₁ c₂ =>
      simp [Matrix3.det, graphMatrix3, rowPair, sub,
        V.one_mul, V.mul_one, V.zero_mul, V.mul_zero,
        V.add_zero, V.zero_add, V.mul_comm]

def graphMap3Inv {R : Type} (V : ValuedCommRing R)
    (x c : Vec2 R) (kinv : R) (z : Vec2 R × R) : Vec2 R × R :=
  let y := V.mul kinv (sub V z.2 (rowPair V c z.1))
  (vecSub V z.1 (vecScale V y x), y)

/-- The donor's bilinear pairing, with the actual coefficient ring operations. -/
structure BinaryDonorPairing {R : Type} (V : ValuedCommRing R) where
  pair : Vec2 R → Vec2 R → R

/-- The symmetric binary Gram pairing, written in coordinates so that its two
row coefficients are explicit. -/
def binaryDonorPairing {R : Type} (V : ValuedCommRing R)
    (a b c : R) : BinaryDonorPairing V :=
  ⟨fun x z =>
    V.add
      (V.mul (V.add (V.mul a x.1) (V.mul b x.2)) z.1)
      (V.mul (V.add (V.mul b x.1) (V.mul c x.2)) z.2)⟩

theorem binaryDonorPairing_first_coordinate {R : Type}
    (V : ValuedCommRing R) (a b c : R) (x : Vec2 R) :
    (binaryDonorPairing V a b c).pair x (V.one, V.zero) =
      V.add (V.mul a x.1) (V.mul b x.2) := by
  simp [binaryDonorPairing, V.mul_one, V.mul_zero, V.add_zero]

theorem binaryDonorPairing_second_coordinate {R : Type}
    (V : ValuedCommRing R) (a b c : R) (x : Vec2 R) :
    (binaryDonorPairing V a b c).pair x (V.zero, V.one) =
      V.add (V.mul b x.1) (V.mul c x.2) := by
  simp [binaryDonorPairing, V.mul_one, V.mul_zero, V.zero_add]

theorem binaryDonorPairing_coordinates {R : Type}
    (V : ValuedCommRing R) (a b c : R) (x z : Vec2 R) :
    (binaryDonorPairing V a b c).pair x z =
      V.add
        (V.mul ((binaryDonorPairing V a b c).pair x (V.one, V.zero)) z.1)
        (V.mul ((binaryDonorPairing V a b c).pair x (V.zero, V.one)) z.2) := by
  simp [binaryDonorPairing, V.mul_one, V.mul_zero, V.add_zero, V.zero_add]

theorem binaryDonorPairing_self_eq_norm {R : Type}
    (V : ValuedCommRing R) (a b c : R) (x : Vec2 R) :
    (binaryDonorPairing V a b c).pair x x =
      binaryQuadraticForm V a b c x.1 x.2 := by
  cases x with
  | mk x₁ x₂ =>
    have hdouble : doubledCross V b = V.add b b := by
      unfold doubledCross
      rw [V.right_distrib, V.one_mul]
    have hcross : V.mul (V.mul (V.add b b) x₁) x₂ =
        V.add (V.mul (V.mul b x₁) x₂) (V.mul (V.mul b x₁) x₂) := by
      rw [V.right_distrib, V.right_distrib]
    have hswap : V.mul (V.mul b x₂) x₁ =
        V.mul (V.mul b x₁) x₂ := by
      calc
        V.mul (V.mul b x₂) x₁ = V.mul b (V.mul x₂ x₁) :=
          V.mul_assoc _ _ _
        _ = V.mul b (V.mul x₁ x₂) := by rw [V.mul_comm x₂ x₁]
        _ = V.mul (V.mul b x₁) x₂ := (V.mul_assoc _ _ _).symm
    unfold binaryDonorPairing binaryQuadraticForm
    calc
      V.add
          (V.mul (V.add (V.mul a x₁) (V.mul b x₂)) x₁)
          (V.mul (V.add (V.mul b x₁) (V.mul c x₂)) x₂) =
        V.add
          (V.add (V.mul (V.mul a x₁) x₁) (V.mul (V.mul b x₂) x₁))
          (V.add (V.mul (V.mul b x₁) x₂) (V.mul (V.mul c x₂) x₂)) := by
            rw [V.right_distrib, V.right_distrib]
      _ = V.add (V.mul (V.mul a x₁) x₁)
          (V.add (V.add (V.mul (V.mul b x₁) x₂)
            (V.mul (V.mul b x₁) x₂)) (V.mul (V.mul c x₂) x₂)) := by
              rw [hswap]
              simp [V.add_assoc]
      _ = V.add (V.mul (V.mul a x₁) x₁)
          (V.add (V.mul (V.mul (V.add b b) x₁) x₂)
            (V.mul (V.mul c x₂) x₂)) := by rw [← hcross]
      _ = V.add (V.mul (V.mul a x₁) x₁)
          (V.add (V.mul (V.mul (doubledCross V b) x₁) x₂)
            (V.mul (V.mul c x₂) x₂)) := by rw [← hdouble]
      _ = V.add (V.add (V.mul (V.mul a x₁) x₁)
          (V.mul (V.mul (doubledCross V b) x₁) x₂))
          (V.mul (V.mul c x₂) x₂) := (V.add_assoc _ _ _).symm

/-- If the two basis pairings are divisible by the recipient coefficient,
the selected vector's entire cross row is cancelled by an integral graph row. -/
theorem binaryDonorPairing_cross_of_quotients {R : Type}
    (V : ValuedCommRing R) (a g c recipient : R)
    (x : Vec2 R) (q₁ q₂ : R)
    (h₁ : V.mul recipient q₁ = V.neg
      ((binaryDonorPairing V a g c).pair x (V.one, V.zero)))
    (h₂ : V.mul recipient q₂ = V.neg
      ((binaryDonorPairing V a g c).pair x (V.zero, V.one))) :
    ∀ z, (binaryDonorPairing V a g c).pair x z =
      V.neg (V.mul recipient (rowPair V (q₁, q₂) z)) := by
  intro z
  rw [binaryDonorPairing_coordinates]
  have hp₁ : (binaryDonorPairing V a g c).pair x (V.one, V.zero) =
      V.neg (V.mul recipient q₁) := by
    calc
      (binaryDonorPairing V a g c).pair x (V.one, V.zero) =
          V.neg (V.neg
            ((binaryDonorPairing V a g c).pair x (V.one, V.zero))) :=
              (neg_neg V _).symm
      _ = V.neg (V.mul recipient q₁) := by rw [← h₁]
  have hp₂ : (binaryDonorPairing V a g c).pair x (V.zero, V.one) =
      V.neg (V.mul recipient q₂) := by
    calc
      (binaryDonorPairing V a g c).pair x (V.zero, V.one) =
          V.neg (V.neg
            ((binaryDonorPairing V a g c).pair x (V.zero, V.one))) :=
              (neg_neg V _).symm
      _ = V.neg (V.mul recipient q₂) := by rw [← h₂]
  rw [hp₁, hp₂, mul_neg_left, mul_neg_left, ← neg_add]
  apply congrArg V.neg
  unfold rowPair
  calc
    V.add (V.mul (V.mul recipient q₁) z.1)
        (V.mul (V.mul recipient q₂) z.2) =
        V.add (V.mul recipient (V.mul q₁ z.1))
          (V.mul recipient (V.mul q₂ z.2)) := by
            rw [← V.mul_assoc, ← V.mul_assoc]
    _ = V.mul recipient (V.add (V.mul q₁ z.1) (V.mul q₂ z.2)) :=
          (V.left_distrib _ _ _).symm

/-- The cross-block equation identifies the updated recipient coefficient with
`b*(1-cᵀx)`. If the recipient's norm valuation is preserved and `b` is
nonzero, the supplied DVR unit criterion therefore proves that the Schur
complement is a unit. This derives invertibility from transfer data rather
than assuming the Schur unit as an input. -/
def binary_schur_unit_of_preserved_recipient {D : SuppliedBackend}
    (F : BinaryDonorPairing D.ring) (b : D.O) (x c : Vec2 D.O)
    (n : Nat)
    (hcross : ∀ z, F.pair x z =
      D.ring.neg (D.ring.mul b (rowPair D.ring c z)))
    (hb : D.ring.value b = some n)
    (hrecipient : D.ring.value
      (D.ring.add b (F.pair x x)) = some n) :
    UnitInverse D.ring (sub D.ring D.ring.one (rowPair D.ring c x)) := by
  let k := sub D.ring D.ring.one (rowPair D.ring c x)
  have hupdate : D.ring.mul b k =
      D.ring.add b (F.pair x x) := by
    calc
      D.ring.mul b k = D.ring.mul b
          (sub D.ring D.ring.one (rowPair D.ring c x)) := rfl
      _ = sub D.ring (D.ring.mul b D.ring.one)
          (D.ring.mul b (rowPair D.ring c x)) :=
            mul_sub_left D.ring b D.ring.one (rowPair D.ring c x)
      _ = D.ring.add b (D.ring.neg
          (D.ring.mul b (rowPair D.ring c x))) := by
            rw [D.ring.mul_one]
            rfl
      _ = D.ring.add b (F.pair x x) := by rw [hcross x]
  have hkb : D.ring.value (D.ring.mul k b) = some n := by
    rw [D.ring.mul_comm, hupdate]
    exact hrecipient
  have hunit := unit_of_preserved_product_value D k b n hb hkb
  simpa [k] using hunit

/-- The row/column rank-one Schur identity. -/
theorem rowSchur_identity {R : Type} (V : ValuedCommRing R)
    (x c u : Vec2 R) (y : R) :
    sub V (V.add (rowPair V c u) y)
      (rowPair V c (vecAdd V u (vecScale V y x))) =
        sub V y (V.mul (rowPair V c x) y) := by
  rw [rowPair_vecAdd, rowPair_vecScale]
  unfold sub
  rw [neg_add]
  let a := rowPair V c u
  let b := V.mul (rowPair V c x) y
  calc
    V.add (V.add a y) (V.add (V.neg a) (V.neg b)) =
        V.add a (V.add (V.add (V.neg a) y) (V.neg b)) := by
          calc
            V.add (V.add a y) (V.add (V.neg a) (V.neg b)) =
                V.add a (V.add y (V.add (V.neg a) (V.neg b))) :=
                  V.add_assoc _ _ _
            _ = V.add a (V.add (V.add y (V.neg a)) (V.neg b)) := by
                  rw [V.add_assoc]
            _ = V.add a (V.add (V.add (V.neg a) y) (V.neg b)) := by
                  rw [V.add_comm y (V.neg a)]
    _ = V.add (V.add a (V.add (V.neg a) y)) (V.neg b) :=
          (V.add_assoc _ _ _).symm
    _ = V.add (V.add (V.add a (V.neg a)) y) (V.neg b) := by
          congr 1
          exact (V.add_assoc _ _ _).symm
    _ = V.add (V.add V.zero y) (V.neg b) := by rw [add_neg_right]
    _ = V.add y (V.neg b) := by rw [V.zero_add]
    _ = sub V y (V.mul (rowPair V c x) y) := rfl

/-- The rank-two donor / rank-one recipient graph map has a left inverse
whenever the Schur complement is a unit. -/
theorem graphMap3Inv_graphMap3 {R : Type} (V : ValuedCommRing R)
    (x c : Vec2 R) (kinv : R)
    (hleft : V.mul kinv
      (sub V V.one (rowPair V c x)) = V.one)
    (z : Vec2 R × R) :
    graphMap3Inv V x c kinv (graphMap3 V x c z) = z := by
  rcases z with ⟨u, y⟩
  change
    (vecSub V (vecAdd V u (vecScale V y x))
      (vecScale V
        (V.mul kinv (sub V (V.add (rowPair V c u) y)
          (rowPair V c (vecAdd V u (vecScale V y x))))) x),
      V.mul kinv (sub V (V.add (rowPair V c u) y)
        (rowPair V c (vecAdd V u (vecScale V y x))))) = (u, y)
  have hrow := rowSchur_identity V x c u y
  have hsubmul : sub V y (V.mul (rowPair V c x) y) =
      V.mul (sub V V.one (rowPair V c x)) y := by
    simpa [V.zero_mul, V.mul_zero, V.zero_add, V.one_mul, V.mul_one] using
      (graph_schur_identity V (rowPair V c x) V.one V.zero y)
  have hy : V.mul kinv
      (sub V (V.add (rowPair V c u) y)
        (rowPair V c (vecAdd V u (vecScale V y x)))) = y := by
    calc
      V.mul kinv
          (sub V (V.add (rowPair V c u) y)
            (rowPair V c (vecAdd V u (vecScale V y x)))) =
        V.mul kinv (sub V y (V.mul (rowPair V c x) y)) := by rw [hrow]
      _ = V.mul kinv
          (V.mul (sub V V.one (rowPair V c x)) y) := by rw [hsubmul]
      _ = V.mul (V.mul kinv (sub V V.one (rowPair V c x))) y :=
            (V.mul_assoc _ _ _).symm
      _ = V.mul V.one y := by rw [hleft]
      _ = y := V.one_mul y
  rw [hy]
  exact Prod.ext (vecAdd_sub_cancel_right V u (vecScale V y x)) rfl

/-- The explicit Schur-complement inverse is also a right inverse. -/
theorem graphMap3_graphMap3Inv {R : Type} (V : ValuedCommRing R)
    (x c : Vec2 R) (kinv : R)
    (hright : V.mul (sub V V.one (rowPair V c x)) kinv = V.one)
    (z : Vec2 R × R) :
    graphMap3 V x c (graphMap3Inv V x c kinv z) = z := by
  rcases z with ⟨u, v⟩
  let y := V.mul kinv (sub V v (rowPair V c u))
  change (vecAdd V (vecSub V u (vecScale V y x)) (vecScale V y x),
    V.add (rowPair V c (vecSub V u (vecScale V y x))) y) = (u, v)
  have hscaled : V.mul (sub V V.one (rowPair V c x)) y =
      sub V v (rowPair V c u) := by
    rw [← V.mul_assoc, hright, V.one_mul]
  have hrowSub : rowPair V c (vecSub V u (vecScale V y x)) =
      sub V (rowPair V c u) (V.mul (rowPair V c x) y) := by
    exact rowPair_vecSub V c u x y
  have hsubmul : sub V y (V.mul (rowPair V c x) y) =
      V.mul (sub V V.one (rowPair V c x)) y := by
    simpa [V.zero_mul, V.mul_zero, V.zero_add, V.one_mul, V.mul_one] using
      (graph_schur_identity V (rowPair V c x) V.one V.zero y)
  have hsecond : V.add (rowPair V c (vecSub V u (vecScale V y x))) y = v := by
    rw [hrowSub]
    calc
      V.add (sub V (rowPair V c u)
          (V.mul (rowPair V c x) y)) y =
        sub V (V.add (rowPair V c u) y)
          (V.mul (rowPair V c x) y) := sub_add V _ _ _
      _ = V.add (rowPair V c u)
          (sub V y (V.mul (rowPair V c x) y)) := by
            unfold sub
            rw [V.add_assoc]
      _ = V.add (rowPair V c u)
          (V.mul (sub V V.one (rowPair V c x)) y) := by rw [hsubmul]
      _ = V.add (rowPair V c u)
          (sub V v (rowPair V c u)) := by rw [hscaled]
      _ = v := add_sub_cancel_left V (rowPair V c u) v
  exact Prod.ext (vecSub_add_cancel_right V u (vecScale V y x)) hsecond

/-- Composed rank-two graph equivalence: the cross-block equation and
preserved finite recipient valuation first produce the Schur unit, and that
unit supplies both explicit inverse identities for the active graph map. -/
theorem binary_graph_map3_inverse_of_preserved_recipient {D : SuppliedBackend}
    (F : BinaryDonorPairing D.ring) (b : D.O) (x c : Vec2 D.O)
    (n : Nat)
    (hcross : ∀ z, F.pair x z =
      D.ring.neg (D.ring.mul b (rowPair D.ring c z)))
    (hb : D.ring.value b = some n)
    (hrecipient : D.ring.value
      (D.ring.add b (F.pair x x)) = some n)
    (z : Vec2 D.O × D.O) :
    graphMap3Inv D.ring x c
        (binary_schur_unit_of_preserved_recipient F b x c n
          hcross hb hrecipient).inverse
        (graphMap3 D.ring x c z) = z ∧
    graphMap3 D.ring x c
        (graphMap3Inv D.ring x c
          (binary_schur_unit_of_preserved_recipient F b x c n
            hcross hb hrecipient).inverse z) = z := by
  let kUnit := binary_schur_unit_of_preserved_recipient
    F b x c n hcross hb hrecipient
  refine ⟨?_, ?_⟩
  · exact graphMap3Inv_graphMap3 D.ring x c kUnit.inverse
      kUnit.mul_left_inv z
  · exact graphMap3_graphMap3Inv D.ring x c kUnit.inverse
      kUnit.mul_right_inv z

/-- Effective binary-minimum transfer. The three-way norm minimum supplies a
primitive witness; polarization at the two donor basis vectors and
`v(2)=e` show that both cross-row coefficients have valuation at least
`n-e`. If the recipient valuation `m` satisfies `m+e≤n`, the DVR divisibility
criterion produces actual integral quotients, hence an integral graph row
`c`. The cross block is then cancelled, the recipient valuation is preserved
because its correction has strictly larger value, and the Schur-unit theorem
gives both inverse identities. Thus neither cross cancellation nor recipient
preservation is an extra hypothesis. -/
theorem binaryMinimum_transfer_graph_inverse {D : SuppliedBackend}
    (a d c b : D.O) (n m : Nat)
    (hmin : minE (D.ring.value a)
      (minE (D.ring.value (doubledCross D.ring d))
        (D.ring.value c)) = some n)
    (hb : D.ring.value b = some m)
    (hme : m + D.ramification ≤ n)
    (hepos : 0 < D.ramification) :
    ∃ x row,
      ∃ hcross : ∀ z, (binaryDonorPairing D.ring a d c).pair x z =
        D.ring.neg (D.ring.mul b (rowPair D.ring row z)),
      ∃ hrecipient : D.ring.value
        (D.ring.add b ((binaryDonorPairing D.ring a d c).pair x x)) = some m,
      D.ring.value (binaryQuadraticForm D.ring a d c x.1 x.2) = some n ∧
      (∀ z : Vec2 D.O × D.O,
        graphMap3Inv D.ring x row
          (binary_schur_unit_of_preserved_recipient
            (binaryDonorPairing D.ring a d c) b x row m hcross hb
            hrecipient).inverse (graphMap3 D.ring x row z) = z ∧
        graphMap3 D.ring x row
          (graphMap3Inv D.ring x row
            (binary_schur_unit_of_preserved_recipient
              (binaryDonorPairing D.ring a d c) b x row m hcross hb
              hrecipient).inverse z) = z) := by
  obtain ⟨x₁, y₁, hnormN, hpairMin⟩ :=
    binaryMinimumWitness_pairing_ge D.ring a d c D.two D.ramification n
      D.two_value D.two_eq_one_add_one hmin (by omega)
  let x : Vec2 D.O := (x₁, y₁)
  have hrow₁ : leE (some (n-D.ramification))
      (D.ring.value ((binaryDonorPairing D.ring a d c).pair x
        (D.ring.one, D.ring.zero))) := by
    rw [binaryDonorPairing_first_coordinate]
    simpa [binaryBilinearForm, D.ring.one_mul, D.ring.mul_one,
      D.ring.zero_mul, D.ring.mul_zero, D.ring.add_zero,
      D.ring.zero_add] using hpairMin D.ring.one D.ring.zero
  have hrow₂ : leE (some (n-D.ramification))
      (D.ring.value ((binaryDonorPairing D.ring a d c).pair x
        (D.ring.zero, D.ring.one))) := by
    rw [binaryDonorPairing_second_coordinate]
    simpa [binaryBilinearForm, D.ring.one_mul, D.ring.mul_one,
      D.ring.zero_mul, D.ring.mul_zero, D.ring.add_zero,
      D.ring.zero_add] using hpairMin D.ring.zero D.ring.one
  have hm_bound : leE (some m) (some (n-D.ramification)) := by
    simp [leE]
    omega
  have hdiv₁ : Scientific.Algebra.EffectiveDyadicDVR.Divides D.ring b
      (D.ring.neg ((binaryDonorPairing D.ring a d c).pair x
        (D.ring.one, D.ring.zero))) := by
    apply (D.dvd_iff_value b _).2
    rw [D.ring.value_neg, hb]
    exact leE_trans hm_bound hrow₁
  have hdiv₂ : Scientific.Algebra.EffectiveDyadicDVR.Divides D.ring b
      (D.ring.neg ((binaryDonorPairing D.ring a d c).pair x
        (D.ring.zero, D.ring.one))) := by
    apply (D.dvd_iff_value b _).2
    rw [D.ring.value_neg, hb]
    exact leE_trans hm_bound hrow₂
  obtain ⟨q₁, hq₁⟩ := hdiv₁
  obtain ⟨q₂, hq₂⟩ := hdiv₂
  let row : Vec2 D.O := (q₁, q₂)
  have hcross : ∀ z, (binaryDonorPairing D.ring a d c).pair x z =
      D.ring.neg (D.ring.mul b (rowPair D.ring row z)) := by
    intro z
    simpa [row] using binaryDonorPairing_cross_of_quotients
      D.ring a d c b x q₁ q₂ hq₁ hq₂ z
  have hm_lt_n : m < n := by omega
  have hrecipientQ : D.ring.value
      (D.ring.add b (binaryQuadraticForm D.ring a d c x.1 x.2)) = some m :=
    value_add_of_strict D.ring hb hnormN hm_lt_n
  have hrecipient : D.ring.value
      (D.ring.add b ((binaryDonorPairing D.ring a d c).pair x x)) = some m := by
    rw [binaryDonorPairing_self_eq_norm]
    exact hrecipientQ
  refine ⟨x, row, hcross, hrecipient, hnormN, ?_⟩
  intro z
  exact binary_graph_map3_inverse_of_preserved_recipient
    (binaryDonorPairing D.ring a d c) b x row m hcross hb hrecipient z

end Scientific.Algebra.BinaryGraphTransfer

#print axioms Scientific.Algebra.BinaryGraphTransfer.rowPair_vecScale
#print axioms Scientific.Algebra.BinaryGraphTransfer.graphMatrix3_apply
#print axioms Scientific.Algebra.BinaryGraphTransfer.graphMatrix3_det
#print axioms Scientific.Algebra.BinaryGraphTransfer.graphMap3Inv_graphMap3
#print axioms Scientific.Algebra.BinaryGraphTransfer.graphMap3_graphMap3Inv
#print axioms Scientific.Algebra.BinaryGraphTransfer.binary_schur_unit_of_preserved_recipient
#print axioms Scientific.Algebra.BinaryGraphTransfer.binary_graph_map3_inverse_of_preserved_recipient
#print axioms Scientific.Algebra.BinaryGraphTransfer.binaryDonorPairing_self_eq_norm
#print axioms Scientific.Algebra.BinaryGraphTransfer.binaryDonorPairing_cross_of_quotients
#print axioms Scientific.Algebra.BinaryGraphTransfer.binaryMinimum_transfer_graph_inverse

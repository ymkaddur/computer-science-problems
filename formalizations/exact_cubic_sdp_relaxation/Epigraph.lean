import Mathlib

/-! Full finite-dimensional formulation of SDP-R, including the two
positive semidefinite block constraints and the rank-one feasible lift.
The tensor hypotheses are symmetry of its slices and exchange of the
first two indices. No Slater, definiteness, or attainment assumption. -/

namespace CubicSDPEpigraph
open Matrix
open scoped Matrix MatrixOrder BigOperators

variable {ι : Type*} [Fintype ι]

def col (x : ι → ℝ) : Matrix ι Unit ℝ := Matrix.of (fun i _ => x i)

def block (A : Matrix ι ι ℝ) (g : ι → ℝ) (z : ℝ) :
    Matrix (ι ⊕ Unit) (ι ⊕ Unit) ℝ :=
  Matrix.fromBlocks A (col g) (col g)ᴴ (Matrix.of (fun _ _ => z))

def quad (A : Matrix ι ι ℝ) (x : ι → ℝ) : ℝ :=
  x ⬝ᵥ (A *ᵥ x)

def outer (x : ι → ℝ) : Matrix ι ι ℝ := Matrix.vecMulVec x x

theorem block_quadratic (A : Matrix ι ι ℝ) (g x : ι → ℝ) (z t : ℝ) :
    quad (block A g z) (Sum.elim x (fun _ => t)) =
      quad A x + 2*t*(g ⬝ᵥ x) + z*t^2 := by
  unfold quad block
  rw [Matrix.fromBlocks_mulVec, sumElim_dotProduct_sumElim]
  simp only [Function.comp_def, Sum.elim_inl, Sum.elim_inr, dotProduct_add]
  have h₁ : col g *ᵥ (fun _ : Unit => t) = t • g := by
    ext i
    simp [col, Matrix.mulVec, dotProduct, mul_comm]
  have h₂ : (col g)ᴴ *ᵥ x = fun _ : Unit => g ⬝ᵥ x := by
    ext i
    simp [col, Matrix.mulVec, dotProduct]
  have h₃ : (Matrix.of (fun _ _ : Unit => z)) *ᵥ (fun _ : Unit => t) =
      fun _ : Unit => z*t := by
    ext i
    simp [Matrix.mulVec, dotProduct]
  rw [h₁, h₂, h₃, dotProduct_smul, dotProduct_comm x g]
  simp [dotProduct]
  ring

omit [Fintype ι] in
theorem block_hermitian (A : Matrix ι ι ℝ) (g : ι → ℝ) (z : ℝ)
    (hA : A.IsHermitian) : (block A g z).IsHermitian := by
  unfold block
  apply hA.fromBlocks rfl
  ext i j
  simp

theorem block_psd_iff (A : Matrix ι ι ℝ) (g : ι → ℝ) (z : ℝ) :
    (block A g z).PosSemidef ↔
      A.IsHermitian ∧ ∀ (x : ι → ℝ) (t : ℝ),
        0 ≤ quad A x + 2*t*(g ⬝ᵥ x) + z*t^2 := by
  constructor
  · intro h
    have hh := h.isHermitian
    unfold block at hh
    refine ⟨(Matrix.isHermitian_fromBlocks_iff.mp hh).1, ?_⟩
    intro x t
    have hq := h.dotProduct_mulVec_nonneg (Sum.elim x (fun _ : Unit => t))
    rw [star_trivial] at hq
    change 0 ≤ quad (block A g z) (Sum.elim x (fun _ : Unit => t)) at hq
    rwa [block_quadratic] at hq
  · rintro ⟨hA,hq⟩
    apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg (block_hermitian A g z hA)
    intro w
    have hw : w = Sum.elim (fun i => w (Sum.inl i)) (fun _ : Unit => w (Sum.inr ())) := by
      funext i
      cases i with
      | inl i => rfl
      | inr i => cases i; rfl
    rw [hw, star_trivial, ← quad, block_quadratic]
    exact hq _ _

theorem quad_outer (x y : ι → ℝ) :
    quad (outer y) x = (y ⬝ᵥ x)^2 := by
  unfold quad outer
  rw [Matrix.vecMulVec_mulVec, dotProduct_smul, dotProduct_comm x y]
  simp [pow_two]

theorem quad_sub (A B : Matrix ι ι ℝ) (x : ι → ℝ) :
    quad (A-B) x = quad A x - quad B x := by
  simp [quad, Matrix.sub_mulVec, dotProduct_sub]

theorem block_moment_psd (Y : Matrix ι ι ℝ) (y : ι → ℝ)
    (h : (block Y y 1).PosSemidef) : (Y - outer y).PosSemidef := by
  obtain ⟨hy,hq⟩ := (block_psd_iff Y y 1).mp h
  have ho : (outer y).PosSemidef := by
    simpa [outer] using Matrix.posSemidef_vecMulVec_self_star y
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg (hy.sub ho.isHermitian)
  intro x
  have ht := hq x (-(y ⬝ᵥ x))
  rw [star_trivial, ← quad, quad_sub, quad_outer]
  nlinarith

theorem psd_trace_product (A Z : Matrix ι ι ℝ) (hA : A.PosSemidef)
    (hZ : Z.PosSemidef) : 0 ≤ (A*Z).trace := by
  classical
  obtain ⟨B, rfl⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hZ.nonneg
  rw [Matrix.star_eq_conjTranspose, ← Matrix.mul_assoc,
    Matrix.trace_mul_comm (A*Bᴴ) B, ← Matrix.mul_assoc]
  exact (hA.mul_mul_conjTranspose_same B).trace_nonneg

theorem trace_outer (A : Matrix ι ι ℝ) (x : ι → ℝ) :
    (A*outer x).trace = quad A x := by
  rw [outer, Matrix.mul_vecMulVec, Matrix.trace_vecMulVec, quad, dotProduct_comm]

def hessian (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ) (y : ι → ℝ) :
    Matrix ι ι ℝ := Q + ∑ i, y i • H i

def liftedGradient (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (Y : Matrix ι ι ℝ) (y : ι → ℝ) : ι → ℝ :=
  fun i => (H i * Y).trace + (Q *ᵥ y) i

noncomputable def cubic (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (y : ι → ℝ) : ℝ :=
  quad (hessian Q H y) y / 6 + quad Q y / 3 + b ⬝ᵥ y + c

noncomputable def objective (Q : Matrix ι ι ℝ) (b : ι → ℝ) (c : ℝ)
    (Y : Matrix ι ι ℝ) (y : ι → ℝ) (z : ℝ) : ℝ :=
  (Q*Y).trace/3 + b ⬝ᵥ y + c + z/6

def feasible (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (Y : Matrix ι ι ℝ) (y : ι → ℝ) (z : ℝ) : Prop :=
  (block Y y 1).PosSemidef ∧
  (block (hessian Q H y) (liftedGradient Q H Y y) z).PosSemidef

theorem trace_contraction (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (Y : Matrix ι ι ℝ) (y : ι → ℝ) :
    (hessian Q H y * Y).trace -
      (liftedGradient Q H Y y ⬝ᵥ y) = (Q*Y).trace - quad Q y := by
  unfold hessian liftedGradient quad
  rw [Matrix.add_mul, Matrix.trace_add, Matrix.sum_mul, Matrix.trace_sum]
  simp only [Matrix.smul_mul, Matrix.trace_smul, smul_eq_mul, dotProduct,
    add_mul, Finset.sum_add_distrib]
  have h₁ : ∑ i, y i * (H i * Y).trace = ∑ i, (H i * Y).trace * y i := by
    apply Finset.sum_congr rfl
    intro i _
    ring
  have h₂ : ∑ i, (Q *ᵥ y) i * y i = ∑ i, y i * (Q *ᵥ y) i := by
    apply Finset.sum_congr rfl
    intro i _
    ring
  linarith

theorem gap_identity (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (Y : Matrix ι ι ℝ) (y : ι → ℝ) (z : ℝ) :
    objective Q b c Y y z - cubic Q H b c y =
      (hessian Q H y * (Y-outer y)).trace/3 +
        (z - 2*(liftedGradient Q H Y y ⬝ᵥ y) +
          quad (hessian Q H y) y)/6 := by
  rw [Matrix.mul_sub, Matrix.trace_sub, trace_outer]
  have h := trace_contraction Q H Y y
  unfold objective cubic
  linarith

theorem feasible_projects (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (Y : Matrix ι ι ℝ) (y : ι → ℝ) (z : ℝ)
    (h : feasible Q H Y y z) :
    (hessian Q H y).PosSemidef ∧ cubic Q H b c y ≤ objective Q b c Y y z := by
  obtain ⟨hM,hT⟩ := h
  obtain ⟨hh,hq⟩ := (block_psd_iff _ _ _).mp hT
  have hA : (hessian Q H y).PosSemidef := by
    apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg hh
    intro x
    have ht := hq x 0
    simpa [quad] using ht
  have hZ := block_moment_psd Y y hM
  have htrace := psd_trace_product (hessian Q H y) (Y-outer y) hA hZ
  have hr := hq (-y) 1
  have hr' : 0 ≤ z - 2*(liftedGradient Q H Y y ⬝ᵥ y) +
      quad (hessian Q H y) y := by
    simp [quad, Matrix.mulVec_neg, neg_dotProduct, dotProduct_neg] at hr
    unfold quad
    linarith
  refine ⟨hA, ?_⟩
  have he := gap_identity Q H b c Y y z
  linarith

theorem liftedGradient_outer (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (hH : ∀ i j k, H i j k = H j i k) (y : ι → ℝ) :
    liftedGradient Q H (outer y) y = hessian Q H y *ᵥ y := by
  ext i
  simp only [liftedGradient, trace_outer, quad, hessian, Matrix.add_mulVec,
    Pi.add_apply]
  have hs : ((∑ j, y j • H j) *ᵥ y) i = ∑ j, y j * ((H j *ᵥ y) i) := by
    simp only [Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply,
      smul_eq_mul, Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [hs]
  have hsum : y ⬝ᵥ (H i *ᵥ y) = ∑ j, y j * (H j *ᵥ y) i := by
    unfold dotProduct
    apply Finset.sum_congr rfl
    intro j _
    apply congrArg (fun a : ℝ => y j * a)
    unfold Matrix.mulVec dotProduct
    apply Finset.sum_congr rfl
    intro k _
    exact congrArg (fun a : ℝ => a * y k) (hH i j k)
  rw [hsum]
  ring

theorem rank_one_moment_feasible (y : ι → ℝ) :
    (block (outer y) y 1).PosSemidef := by
  apply (block_psd_iff _ _ _).2
  have h : (outer y).PosSemidef := by
    simpa [outer] using Matrix.posSemidef_vecMulVec_self_star y
  refine ⟨h.isHermitian, ?_⟩
  intro x t
  rw [quad_outer]
  nlinarith [sq_nonneg ((y ⬝ᵥ x)+t)]

theorem bilinear_symm (A : Matrix ι ι ℝ) (hA : A.IsHermitian)
    (x y : ι → ℝ) : x ⬝ᵥ (A *ᵥ y) = y ⬝ᵥ (A *ᵥ x) := by
  have hs : ∀ i j, A i j = A j i := by
    intro i j
    have h := congr_fun (congr_fun hA.eq j) i
    simpa using h
  unfold Matrix.mulVec dotProduct
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  rw [hs i j]
  ring

theorem rank_one_T_feasible (A : Matrix ι ι ℝ) (y : ι → ℝ)
    (hA : A.PosSemidef) :
    (block A (A *ᵥ y) (quad A y)).PosSemidef := by
  apply (block_psd_iff _ _ _).2
  refine ⟨hA.isHermitian, ?_⟩
  intro x t
  have h := hA.dotProduct_mulVec_nonneg (x+t • y)
  rw [star_trivial, ← quad] at h
  have he : quad A (x+t • y) =
      quad A x + 2*t*((A *ᵥ y) ⬝ᵥ x) + quad A y*t^2 := by
    unfold quad
    rw [Matrix.mulVec_add, Matrix.mulVec_smul]
    simp only [add_dotProduct, dotProduct_add, smul_dotProduct, dotProduct_smul,
      smul_eq_mul]
    rw [bilinear_symm A hA.isHermitian y x, dotProduct_comm (A *ᵥ y) x]
    ring
  rwa [he] at h

theorem exact_lift (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (y : ι → ℝ)
    (hH : ∀ i j k, H i j k = H j i k)
    (hA : (hessian Q H y).PosSemidef) :
    feasible Q H (outer y) y (quad (hessian Q H y) y) ∧
      objective Q b c (outer y) y (quad (hessian Q H y) y) =
        cubic Q H b c y := by
  constructor
  · refine ⟨rank_one_moment_feasible y, ?_⟩
    rw [liftedGradient_outer Q H hH y]
    exact rank_one_T_feasible (hessian Q H y) y hA
  · unfold objective cubic
    rw [trace_outer]
    ring

/-- Exact projected epigraph for the actual two-block SDP-R.
    This includes singular Hessians and the empty convexity region. -/
theorem epigraph_exact (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (y : ι → ℝ) (t : ℝ)
    (hH : ∀ i j k, H i j k = H j i k) :
    ((hessian Q H y).PosSemidef ∧ cubic Q H b c y ≤ t) ↔
      ∃ (Y : Matrix ι ι ℝ) (z : ℝ),
        feasible Q H Y y z ∧ objective Q b c Y y z ≤ t := by
  constructor
  · rintro ⟨hA,ht⟩
    obtain ⟨hf,he⟩ := exact_lift Q H b c y hH hA
    exact ⟨outer y,quad (hessian Q H y) y,hf,he ▸ ht⟩
  · rintro ⟨Y,z,hf,ht⟩
    obtain ⟨ha,hp⟩ := feasible_projects Q H b c Y y z hf
    exact ⟨ha,hp.trans ht⟩

#print axioms epigraph_exact

/-- In a zero-gap feasible lift, both nonnegative slack terms vanish.
    This is derived from the actual PSD blocks, not assumed. -/
theorem zero_gap_facts (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (Y : Matrix ι ι ℝ) (y : ι → ℝ) (z : ℝ)
    (hf : feasible Q H Y y z)
    (he : objective Q b c Y y z = cubic Q H b c y) :
    (Y-outer y).PosSemidef ∧
      (hessian Q H y * (Y-outer y)).trace = 0 ∧
      z - 2*(liftedGradient Q H Y y ⬝ᵥ y) +
        quad (hessian Q H y) y = 0 := by
  have hA := (feasible_projects Q H b c Y y z hf).1
  have hZ := block_moment_psd Y y hf.1
  have hp := psd_trace_product (hessian Q H y) (Y-outer y) hA hZ
  have ht := ((block_psd_iff _ _ _).mp hf.2).2 (-y) 1
  have hr : 0 ≤ z - 2*(liftedGradient Q H Y y ⬝ᵥ y) +
      quad (hessian Q H y) y := by
    simp [quad, Matrix.mulVec_neg, neg_dotProduct, dotProduct_neg] at ht
    unfold quad
    linarith
  have hg := gap_identity Q H b c Y y z
  rw [he, sub_self] at hg
  exact ⟨hZ,by linarith,by linarith⟩

/-- Equality in the block slack forces its off-diagonal vector to
    agree with the Hessian applied to the projected point. -/
theorem zero_slack_gradient (A : Matrix ι ι ℝ) (g y : ι → ℝ) (z : ℝ)
    (hf : (block A g z).PosSemidef)
    (hs : z-2*(g ⬝ᵥ y)+quad A y=0) :
    g=A*ᵥ y := by
  let w : ι ⊕ Unit → ℝ := Sum.elim (-y) (fun _ => 1)
  have hw : quad (block A g z) w = 0 := by
    dsimp [w]
    rw [block_quadratic]
    simp [quad, Matrix.mulVec_neg, neg_dotProduct, dotProduct_neg]
    unfold quad at hs
    linarith
  have hn : (block A g z) *ᵥ w = 0 := by
    apply (hf.dotProduct_mulVec_zero_iff w).mp
    rw [star_trivial, ← quad]
    exact hw
  unfold block at hn
  dsimp [w] at hn
  rw [Matrix.fromBlocks_mulVec] at hn
  have hc : col g *ᵥ (fun _ : Unit => (1:ℝ)) = g := by
    ext i
    simp [col, Matrix.mulVec, dotProduct]
  ext i
  have hi := congrFun hn (Sum.inl i)
  simp only [Function.comp_def, Sum.elim_inl, Sum.elim_inr, Pi.zero_apply] at hi
  rw [hc, Matrix.mulVec_neg] at hi
  change -(A*ᵥ y) i + g i = 0 at hi
  linarith

/-- Every zero-gap feasible lift annihilates all coefficient slices
    of the affine Hessian pencil under the trace pairing. -/
theorem zero_gap_defect_cone (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (Y : Matrix ι ι ℝ) (y : ι → ℝ) (z : ℝ)
    (hH : ∀ i j k, H i j k = H j i k)
    (hf : feasible Q H Y y z)
    (he : objective Q b c Y y z = cubic Q H b c y) :
    (Y-outer y).PosSemidef ∧ (Q*(Y-outer y)).trace=0 ∧
      (∀ i, (H i*(Y-outer y)).trace=0) ∧
      z=quad (hessian Q H y) y := by
  obtain ⟨hZ,hA,hslack⟩ := zero_gap_facts Q H b c Y y z hf he
  have hg := zero_slack_gradient (hessian Q H y)
    (liftedGradient Q H Y y) y z hf.2 hslack
  have hg0 := liftedGradient_outer Q H hH y
  have hh : ∀ i, (H i*(Y-outer y)).trace=0 := by
    intro i
    have h1 := congrFun hg i
    have h2 := congrFun hg0 i
    simp only [liftedGradient] at h1 h2
    rw [Matrix.mul_sub, Matrix.trace_sub]
    linarith
  have hq : (Q*(Y-outer y)).trace=0 := by
    unfold hessian at hA
    rw [Matrix.add_mul, Matrix.trace_add, Matrix.sum_mul, Matrix.trace_sum] at hA
    simp [Matrix.smul_mul, Matrix.trace_smul, hh] at hA
    exact hA
  refine ⟨hZ,hq,hh,?_⟩
  rw [hg, dotProduct_comm (hessian Q H y *ᵥ y) y] at hslack
  unfold quad at hslack ⊢
  linarith

/-- A positive scalar spectral margin at any anchor rules out a
    nonzero zero-gap moment defect, including at a singular Hessian. -/
theorem strict_anchor_rigidity [DecidableEq ι]
    (Q : Matrix ι ι ℝ) (H : ι → Matrix ι ι ℝ)
    (b : ι → ℝ) (c : ℝ) (Y : Matrix ι ι ℝ) (y x₀ : ι → ℝ) (z μ : ℝ)
    (hH : ∀ i j k, H i j k = H j i k)
    (hμ : 0 < μ)
    (hanchor : (hessian Q H x₀ - μ • (1 : Matrix ι ι ℝ)).PosSemidef)
    (hf : feasible Q H Y y z)
    (he : objective Q b c Y y z = cubic Q H b c y) :
    Y=outer y ∧ z=quad (hessian Q H y) y := by
  obtain ⟨hZ,hQ,hHtr,hz⟩ := zero_gap_defect_cone Q H b c Y y z hH hf he
  have ha : (hessian Q H x₀ * (Y-outer y)).trace=0 := by
    unfold hessian
    rw [Matrix.add_mul, Matrix.trace_add, Matrix.sum_mul, Matrix.trace_sum]
    simp [Matrix.trace_smul, hQ, hHtr]
  have hp := psd_trace_product
    (hessian Q H x₀ - μ • (1 : Matrix ι ι ℝ)) (Y-outer y) hanchor hZ
  rw [Matrix.sub_mul, Matrix.trace_sub,ha,Matrix.smul_mul,Matrix.one_mul,
    Matrix.trace_smul] at hp
  have ht := hZ.trace_nonneg
  have he0 : (Y-outer y).trace=0 := by
    simp only [smul_eq_mul] at hp
    by_contra hn
    have htpos : 0 < (Y-outer y).trace := lt_of_le_of_ne ht (Ne.symm hn)
    exact (not_lt_of_ge hp) (by linarith [mul_pos hμ htpos])
  exact ⟨sub_eq_zero.mp (hZ.trace_eq_zero_iff.mp he0),hz⟩

#print axioms zero_gap_facts
#print axioms zero_slack_gradient
#print axioms zero_gap_defect_cone
#print axioms strict_anchor_rigidity
end CubicSDPEpigraph

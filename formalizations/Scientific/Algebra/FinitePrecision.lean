import Init

/-!
# Constructive finite-precision inversion

A correction that advances a certified finite precision schedule has a unique
fixed point after finitely many steps.  The same iteration gives an explicit
two-sided inverse for a coordinate change and transports every fiber to a
normal form simultaneously.

The schedule is arbitrary.  In a finite quotient it can encode ordinary
one-digit contraction, precision doubling above a valuation threshold, or any
other proved filtration gain.  The theorem requires only the corresponding
logical contraction hypotheses; valuation estimates and polynomial expansions
are instantiated separately.
-/

namespace Scientific.Algebra.FinitePrecision

universe u v

/-- A dependency-free explicit equivalence record.  This small interface keeps
the finite-precision kernel available under `Init` alone. -/
structure ExplicitEquiv (A : Type u) (B : Type v) where
  toFun : A → B
  invFun : B → A
  left_inv : ∀ a, invFun (toFun a) = a
  right_inv : ∀ b, toFun (invFun b) = b

/-- Iterate a supplied correction, without search or choice. -/
def correctionIterate {A : Type u} (step : A → A) (seed : A) : Nat → A
  | 0 => seed
  | j + 1 => step (correctionIterate step seed j)

/-- A finite filtration along an arbitrary certified schedule gives an exact
fixed point after `N` steps, unique among all points in the initial precision
ball represented by `hstart`. -/
theorem finite_contraction_schedule
    {A : Type u} (close : Nat → A → A → Prop)
    (level : Nat → Nat) (N : Nat)
    (step : A → A) (seed : A)
    (hstart : ∀ a b, close (level 0) a b)
    (hsep : ∀ a b, close (level N) a b → a = b)
    (hstep : ∀ j a b,
      close (level j) a b → close (level (j + 1)) (step a) (step b)) :
    step (correctionIterate step seed N) = correctionIterate step seed N ∧
      ∀ a, step a = a → a = correctionIterate step seed N := by
  have hconsecutive : ∀ j : Nat,
      close (level j) (correctionIterate step seed j)
        (correctionIterate step seed (j + 1)) := by
    intro j
    induction j with
    | zero => exact hstart _ _
    | succ j ih =>
      simpa [correctionIterate] using hstep j _ _ ih
  have hfix : step (correctionIterate step seed N) =
      correctionIterate step seed N := by
    simpa [correctionIterate] using
      (hsep _ _ (hconsecutive N)).symm
  refine ⟨hfix, ?_⟩
  intro a ha
  have hall : ∀ j : Nat,
      close (level j) a (correctionIterate step seed N) := by
    intro j
    induction j with
    | zero => exact hstart _ _
    | succ j ih =>
      have hh := hstep j a (correctionIterate step seed N) ih
      rw [ha, hfix] at hh
      simpa using hh
  exact hsep _ _ (hall N)

/-- The one-level-at-a-time contraction theorem is the identity schedule. -/
theorem finite_contraction
    {A : Type u} (close : Nat → A → A → Prop) (N : Nat)
    (step : A → A) (seed : A)
    (hzero : ∀ a b, close 0 a b)
    (hsep : ∀ a b, close N a b → a = b)
    (hstep : ∀ j a b, close j a b → close (j + 1) (step a) (step b)) :
    step (correctionIterate step seed N) = correctionIterate step seed N ∧
      ∀ a, step a = a → a = correctionIterate step seed N := by
  simpa using finite_contraction_schedule close (fun j => j) N step seed
    hzero hsep hstep

/-- Explicit two-sided inverse for a finite-precision coordinate change along
an arbitrary precision schedule. -/
theorem finite_coordinate_inverse_schedule
    {A : Type u} (close : Nat → A → A → Prop)
    (level : Nat → Nat) (N : Nat)
    (phi : A → A) (step : A → A → A)
    (hstart : ∀ a b, close (level 0) a b)
    (hsep : ∀ a b, close (level N) a b → a = b)
    (hstep : ∀ z j a b,
      close (level j) a b →
        close (level (j + 1)) (step z a) (step z b))
    (hsolve : ∀ z a, phi a = z ↔ step z a = a) :
    (∀ z, phi (correctionIterate (step z) z N) = z) ∧
      (∀ a, correctionIterate (step (phi a)) (phi a) N = a) := by
  constructor
  · intro z
    have hc := finite_contraction_schedule close level N (step z) z
      hstart hsep (hstep z)
    exact (hsolve z _).mpr hc.1
  · intro a
    have hc := finite_contraction_schedule close level N
      (step (phi a)) (phi a) hstart hsep (hstep (phi a))
    exact (hc.2 a ((hsolve (phi a) a).mp rfl)).symm

/-- The correction iteration packages the coordinate change as an explicit
equivalence, rather than only proving existential bijectivity. -/
def finiteCoordinateEquivSchedule
    {A : Type u} (close : Nat → A → A → Prop)
    (level : Nat → Nat) (N : Nat)
    (phi : A → A) (step : A → A → A)
    (hstart : ∀ a b, close (level 0) a b)
    (hsep : ∀ a b, close (level N) a b → a = b)
    (hstep : ∀ z j a b,
      close (level j) a b →
        close (level (j + 1)) (step z a) (step z b))
    (hsolve : ∀ z a, phi a = z ↔ step z a = a) : ExplicitEquiv A A := by
  have h := finite_coordinate_inverse_schedule close level N phi step
    hstart hsep hstep hsolve
  exact
    { toFun := phi
      invFun := fun z => correctionIterate (step z) z N
      left_inv := h.2
      right_inv := h.1 }

/-- Identity-schedule specialization of the explicit coordinate inverse. -/
theorem finite_coordinate_inverse
    {A : Type u} (close : Nat → A → A → Prop) (N : Nat)
    (phi : A → A) (step : A → A → A)
    (hzero : ∀ a b, close 0 a b)
    (hsep : ∀ a b, close N a b → a = b)
    (hstep : ∀ z j a b,
      close j a b → close (j + 1) (step z a) (step z b))
    (hsolve : ∀ z a, phi a = z ↔ step z a = a) :
    (∀ z, phi (correctionIterate (step z) z N) = z) ∧
      (∀ a, correctionIterate (step (phi a)) (phi a) N = a) := by
  simpa using finite_coordinate_inverse_schedule close (fun j => j) N phi step
    hzero hsep hstep hsolve

/-- The explicit inverse transports all fibers of `original` to the supplied
normal form at once.  The normal form may retain a residual nonlinear system. -/
theorem finite_precision_normal_form_schedule
    {A : Type u} {B : Type v}
    (close : Nat → A → A → Prop) (level : Nat → Nat) (N : Nat)
    (phi : A → A) (step : A → A → A)
    (original normal : A → B)
    (hstart : ∀ a b, close (level 0) a b)
    (hsep : ∀ a b, close (level N) a b → a = b)
    (hstep : ∀ z j a b,
      close (level j) a b →
        close (level (j + 1)) (step z a) (step z b))
    (hsolve : ∀ z a, phi a = z ↔ step z a = a)
    (hform : ∀ a, original a = normal (phi a)) :
    ∃ inverse : A → A,
      (∀ a, inverse (phi a) = a) ∧
      (∀ z, phi (inverse z) = z) ∧
      (∀ z b, original (inverse z) = b ↔ normal z = b) := by
  have h := finite_coordinate_inverse_schedule close level N phi step
    hstart hsep hstep hsolve
  let inverse : A → A := fun z => correctionIterate (step z) z N
  refine ⟨inverse, h.2, h.1, ?_⟩
  intro z b
  have hz : phi (inverse z) = z := h.1 z
  rw [hform (inverse z), hz]

/-- Identity-schedule specialization of simultaneous normal-form transport. -/
theorem finite_precision_normal_form
    {A : Type u} {B : Type v}
    (close : Nat → A → A → Prop) (N : Nat)
    (phi : A → A) (step : A → A → A)
    (original normal : A → B)
    (hzero : ∀ a b, close 0 a b)
    (hsep : ∀ a b, close N a b → a = b)
    (hstep : ∀ z j a b,
      close j a b → close (j + 1) (step z a) (step z b))
    (hsolve : ∀ z a, phi a = z ↔ step z a = a)
    (hform : ∀ a, original a = normal (phi a)) :
    ∃ inverse : A → A,
      (∀ a, inverse (phi a) = a) ∧
      (∀ z, phi (inverse z) = z) ∧
      (∀ z b, original (inverse z) = b ↔ normal z = b) := by
  simpa using finite_precision_normal_form_schedule close (fun j => j) N
    phi step original normal hzero hsep hstep hsolve hform

/-- Repeatedly double a certified initial precision excess. -/
def doubledExcess (initial : Nat) : Nat → Nat
  | 0 => initial
  | j + 1 => doubledExcess initial j + doubledExcess initial j

/-- Absolute precision obtained by adding a fixed threshold to the doubled
excess.  A local residue ball supplies the corresponding `hstart` premise. -/
def doublingLevel (threshold initial j : Nat) : Nat :=
  threshold + doubledExcess initial j

@[simp] theorem doublingLevel_zero (threshold initial : Nat) :
    doublingLevel threshold initial 0 = threshold + initial := rfl

@[simp] theorem doublingLevel_succ (threshold initial j : Nat) :
    doublingLevel threshold initial (j + 1) =
      threshold +
        (doubledExcess initial j + doubledExcess initial j) := rfl

/-- Precision-doubling specialization of finite contraction. -/
theorem finite_doubling_contraction
    {A : Type u} (close : Nat → A → A → Prop)
    (threshold initial N : Nat) (step : A → A) (seed : A)
    (hstart : ∀ a b, close (doublingLevel threshold initial 0) a b)
    (hsep : ∀ a b,
      close (doublingLevel threshold initial N) a b → a = b)
    (hstep : ∀ j a b,
      close (doublingLevel threshold initial j) a b →
        close (doublingLevel threshold initial (j + 1)) (step a) (step b)) :
    step (correctionIterate step seed N) = correctionIterate step seed N ∧
      ∀ a, step a = a → a = correctionIterate step seed N := by
  exact finite_contraction_schedule close (doublingLevel threshold initial) N
    step seed hstart hsep hstep

end Scientific.Algebra.FinitePrecision

#print axioms Scientific.Algebra.FinitePrecision.finite_contraction_schedule
#print axioms Scientific.Algebra.FinitePrecision.finiteCoordinateEquivSchedule
#print axioms Scientific.Algebra.FinitePrecision.finite_precision_normal_form_schedule
#print axioms Scientific.Algebra.FinitePrecision.finite_doubling_contraction

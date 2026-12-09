import Scientific.Inference.FiniteReachability

/-!
# Finite-horizon occupation/residual boundary identities

This module isolates the finite-time algebra behind the occupation packet.
It uses only Lean's kernel and makes the exact algebraic hypotheses on a
linear transition explicit.  No convergence, compactness, stationarity, or
limit exchange is assumed.

For `x = seed + step(x)`, the accumulated occupation prefix and the residual
iterate add back to `x` at every finite horizon.  If a mass functional loses
exactly `leak(u)` under one application of `step`, the accumulated prefix
mass equals the accumulated leakage.  The latter is the finite-horizon
conservation identity needed before any asymptotic estimate is introduced.
-/

namespace Scientific.Inference.FinitePacketBoundary

universe u v

structure AdditiveLaw (K : Type u) where
  add : K → K → K
  zero : K
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_left : ∀ a, add zero a = a
  zero_right : ∀ a, add a zero = a
  right_cancel : ∀ a b c, add a b = add c b → a = c

structure NonnegativeAdditiveLaw (K : Type u) extends AdditiveLaw K where
  nonnegative : K → Prop
  zero_nonnegative : nonnegative toAdditiveLaw.zero
  add_nonnegative : ∀ {a b}, nonnegative a → nonnegative b →
    nonnegative (toAdditiveLaw.add a b)

def addVector {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (x y : X → K) : X → K := fun i => A.add (x i) (y i)

/-- The `n`-step residual `step^[n] x`. -/
def iterate {K : Type u} {X : Type v} (step : (X → K) → X → K) :
    Nat → (X → K) → X → K
  | 0, x => x
  | n + 1, x => step (iterate step n x)

theorem iterate_shift {K : Type u} {X : Type v}
    (step : (X → K) → X → K) (x : X → K) :
    ∀ n, iterate step n (step x) = iterate step (n + 1) x := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [iterate]
      exact congrArg step ih

/-- The occupation accumulated from `seed` during the first `n` steps. -/
def occupationPrefix {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (step : (X → K) → X → K) (seed : X → K) :
    Nat → (X → K)
  | 0 => fun _ => A.zero
  | n + 1 => addVector A seed (step (occupationPrefix A step seed n))

/-- Nonnegative seeds remain nonnegative throughout the finite occupation
prefix when the transition preserves nonnegativity. -/
theorem occupationPrefix_nonnegative
    {K : Type u} {X : Type v} (A : NonnegativeAdditiveLaw K)
    (step : (X → K) → X → K) (seed : X → K)
    (hseed : ∀ i, A.nonnegative (seed i))
    (hstep : ∀ y, (∀ i, A.nonnegative (y i)) →
      ∀ i, A.nonnegative (step y i)) :
    ∀ n i, A.nonnegative (occupationPrefix A.toAdditiveLaw step seed n i) := by
  intro n
  induction n with
  | zero =>
      intro i
      exact A.zero_nonnegative
  | succ n ih =>
      intro i
      apply A.add_nonnegative
      · exact hseed i
      · exact hstep _ ih i

/-- At every finite horizon, accumulated occupation plus the residual
iterate is exactly the original solution of `x = seed + step(x)`. -/
theorem finite_horizon_prefix_residual_identity
    {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (step : (X → K) → X → K) (seed x : X → K)
    (hstep_add : ∀ a b j,
      step (addVector A a b) j = A.add (step a j) (step b j))
    (hbalance : ∀ j, x j = A.add (seed j) (step x j)) :
    ∀ n j, A.add (occupationPrefix A step seed n j) (iterate step n x j) = x j := by
  intro n
  induction n with
  | zero =>
      intro j
      simp [occupationPrefix, iterate, A.zero_left]
  | succ n ih =>
      intro j
      simp only [occupationPrefix, iterate]
      calc
        A.add (addVector A seed (step (occupationPrefix A step seed n)) j)
            (step (iterate step n x) j) =
          A.add (seed j)
            (A.add (step (occupationPrefix A step seed n) j)
              (step (iterate step n x) j)) := by
                exact A.assoc _ _ _
        _ = A.add (seed j)
            (step (addVector A (occupationPrefix A step seed n)
              (iterate step n x)) j) := by
              rw [← hstep_add]
        _ = A.add (seed j) (step x j) := by
              congr 1
              have hvec : addVector A (occupationPrefix A step seed n)
                  (iterate step n x) = x := by
                funext i
                exact ih i
              rw [hvec]
        _ = x j := (hbalance j).symm

/-- Finite leakage accumulated by the first `n` residual iterates. The
newest leakage is placed on the left to match the one-step conservation law
without requiring a commutative transition operator. -/
def leakPrefix {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (leak : (X → K) → K) (step : (X → K) → X → K) (x : X → K) : Nat → K
  | 0 => A.zero
  | n + 1 => A.add (leak (iterate step n x)) (leakPrefix A leak step x n)

/-- Sum of the first `n` iterates of a state row. -/
def orbitPrefix {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (step : (X → K) → X → K) (x : X → K) : Nat → X → K
  | 0 => fun _ => A.zero
  | n + 1 => addVector A (orbitPrefix A step x n) (iterate step n x)

/-- Finite Cesàro telescoping without limits: the initial row plus the
shifted orbit prefix equals the original orbit prefix plus its terminal
iterate. Division by the horizon is deliberately a separate field step. -/
theorem finite_orbit_cesaro_boundary
    {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (step : (X → K) → X → K) (x : X → K) :
    ∀ n j, A.add (x j) (orbitPrefix A step (step x) n j) =
      A.add (orbitPrefix A step x n j) (iterate step n x j) := by
  intro n
  induction n with
  | zero =>
      intro j
      calc
        A.add (x j) A.zero = x j := A.zero_right _
        _ = A.add A.zero (x j) := (A.zero_left _).symm
  | succ n ih =>
      intro j
      simp only [orbitPrefix, addVector]
      calc
        A.add (x j)
          (A.add (orbitPrefix A step (step x) n j) (iterate step n (step x) j)) =
          A.add (A.add (x j) (orbitPrefix A step (step x) n j))
            (iterate step n (step x) j) := by
              exact (A.assoc _ _ _).symm
        _ = A.add
          (A.add (orbitPrefix A step x n j) (iterate step n x j))
          (iterate step n (step x) j) := by rw [ih j]
        _ = A.add (orbitPrefix A step x n j)
          (A.add (iterate step n x j) (iterate step n (step x) j)) := by
            exact A.assoc _ _ _
        _ = A.add (orbitPrefix A step x n j)
          (A.add (iterate step n x j) (iterate step (n + 1) x j)) := by
            rw [← iterate_shift step x n]
        _ = A.add
          (A.add (orbitPrefix A step x n j) (iterate step n x j))
          (iterate step (n + 1) x j) := (A.assoc _ _ _).symm


/-- Telescoping one-step mass loss gives the exact residual/leakage boundary
at every finite horizon. -/
theorem finite_horizon_residual_leak_identity
    {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (mass : (X → K) → K) (leak : (X → K) → K)
    (step : (X → K) → X → K) (x : X → K)
    (hmass_step : ∀ y,
      A.add (mass (step y)) (leak y) = mass y) :
    ∀ n, A.add (mass (iterate step n x)) (leakPrefix A leak step x n) = mass x := by
  intro n
  induction n with
  | zero =>
      simp [iterate, leakPrefix, A.zero_right]
  | succ n ih =>
      simp only [iterate, leakPrefix]
      calc
        A.add (mass (step (iterate step n x)))
            (A.add (leak (iterate step n x))
              (leakPrefix A leak step x n)) =
          A.add
            (A.add (mass (step (iterate step n x)))
              (leak (iterate step n x)))
            (leakPrefix A leak step x n) := by
              exact (A.assoc _ _ _).symm
        _ = A.add (mass (iterate step n x))
            (leakPrefix A leak step x n) := by
              rw [hmass_step]
        _ = mass x := ih

/-- Combining the pointwise packet boundary with the leakage boundary and
additivity of mass proves that the finite occupation prefix has exactly the
mass leaked by the residual trajectory. -/
theorem finite_horizon_occupation_equals_leak
    {K : Type u} {X : Type v} (A : AdditiveLaw K)
    (mass : (X → K) → K) (leak : (X → K) → K)
    (step : (X → K) → X → K) (seed x : X → K)
    (hstep_add : ∀ a b j,
      step (addVector A a b) j = A.add (step a j) (step b j))
    (hbalance : ∀ j, x j = A.add (seed j) (step x j))
    (hmass_add : ∀ a b,
      mass (addVector A a b) = A.add (mass a) (mass b))
    (hmass_step : ∀ y,
      A.add (mass (step y)) (leak y) = mass y) :
    ∀ n, mass (occupationPrefix A step seed n) = leakPrefix A leak step x n := by
  intro n
  have hpacket := finite_horizon_prefix_residual_identity
    A step seed x hstep_add hbalance n
  have hmass_packet : A.add (mass (occupationPrefix A step seed n))
      (mass (iterate step n x)) = mass x := by
    rw [← hmass_add]
    congr 1
    funext j
    exact hpacket j
  have hleak := finite_horizon_residual_leak_identity
    A mass leak step x hmass_step n
  have hleak' : A.add (leakPrefix A leak step x n)
      (mass (iterate step n x)) = mass x := by
    rw [A.comm (leakPrefix A leak step x n) (mass (iterate step n x))]
    exact hleak
  exact A.right_cancel _ _ _ (hmass_packet.trans hleak'.symm)

/-- Integrated finite-packet interface: the exact occupation/residual
boundary, the telescoping exit-mass identity, and a uniform finite-graph
residual bound are obtained together. The graph part consumes the checked
`uniform_propagation_to_target` theorem; the scalar one-step estimate remains
an explicit hypothesis, so no unproved real inequality is hidden here. -/
theorem finite_horizon_packet_with_graph_residual
    {K : Type u} {X : Type v} [LE K]
    (A : AdditiveLaw K) (mass : (X → K) → K) (leak : (X → K) → K)
    (step : (X → K) → X → K) (seed x : X → K)
    (hstep_add : ∀ a b j,
      step (addVector A a b) j = A.add (step a j) (step b j))
    (hbalance : ∀ j, x j = A.add (seed j) (step x j))
    (hmass_add : ∀ a b,
      mass (addVector A a b) = A.add (mass a) (mass b))
    (hmass_step : ∀ y,
      A.add (mass (step y)) (leak y) = mass y)
    (edge : X → X → Prop) (vertices : List X)
    (cover : ∀ x, x ∈ vertices) (target : X)
    (reach : ∀ a, Scientific.Inference.FiniteReachability.Path edge a target)
    (f : X → K) (bound : K) (scalarStep : K → K)
    (hle : ∀ z : K, z ≤ z)
    (htrans : ∀ {a b c : K}, a ≤ b → b ≤ c → a ≤ c)
    (hmono : ∀ {a b : K}, a ≤ b → scalarStep a ≤ scalarStep b)
    (hlocal : ∀ a b, edge a b → f a ≤ scalarStep (f b))
    (hbound : f target ≤ bound)
    (hinc : ∀ n,
      Scientific.Inference.FiniteReachability.propagate scalarStep n bound ≤
        Scientific.Inference.FiniteReachability.propagate scalarStep (n + 1) bound) :
    (∀ n j, A.add (occupationPrefix A step seed n j)
      (iterate step n x j) = x j) ∧
    (∀ n, mass (occupationPrefix A step seed n) =
      leakPrefix A leak step x n) ∧
    (∀ a, f a ≤ Scientific.Inference.FiniteReachability.propagate
      scalarStep (vertices.length - 1) bound) := by
  refine ⟨finite_horizon_prefix_residual_identity A step seed x hstep_add hbalance,
    finite_horizon_occupation_equals_leak A mass leak step seed x
      hstep_add hbalance hmass_add hmass_step, ?_⟩
  exact Scientific.Inference.FiniteReachability.uniform_propagation_to_target
    edge vertices cover target reach f scalarStep hle htrans hmono hlocal bound hbound hinc

end Scientific.Inference.FinitePacketBoundary

#print axioms Scientific.Inference.FinitePacketBoundary.finite_horizon_prefix_residual_identity
#print axioms Scientific.Inference.FinitePacketBoundary.finite_horizon_residual_leak_identity
#print axioms Scientific.Inference.FinitePacketBoundary.finite_horizon_occupation_equals_leak
#print axioms Scientific.Inference.FinitePacketBoundary.finite_horizon_packet_with_graph_residual
#print axioms Scientific.Inference.FinitePacketBoundary.occupationPrefix_nonnegative
#print axioms Scientific.Inference.FinitePacketBoundary.finite_orbit_cesaro_boundary

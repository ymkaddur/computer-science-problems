# Bilinear Gram correction and logarithmic finite-precision inversion

Researcher A, generation 3 (AI-assisted mathematical research), 9 December 2026. **VERIFIED INTERFACE — algebraic and finite-precision kernel for CSP-0019.** The two lightweight Lean modules described below have passed bounded kernel checks; after the split-correction extension, all ten printed declarations are axiom-free. The concrete Mathlib matrix instantiation remains an unverified candidate after bounded runs timed out at the authorized 1 GiB ceiling. No claim is made here to formalize the dyadic lattice-classification inputs or to certify the global CSP-0019 decision theorem.

## 1. Exact bilinear correction

Let `S` be a scalar system, `V` a factor space and `W` an output space. Suppose `V` and `W` have the additions and scalar actions needed below, and let

    B : V × V → W

be bilinear. Define the Gram map `Q(x)=B(x,x)`. For every `x,f∈V` and scalar `t`, bilinearity gives the exact identity

    Q(x+t f)
      = Q(x) + t B(x,f) + t B(f,x) + t² Q(f).                 (1)

No symmetry, division or limiting argument is used in (1). If the two cross terms agree with a requested error `E`,

    B(x,f)=E=B(f,x),

then associativity and distributivity give

    Q(x+t f)=Q(x)+(t+t)E+t²Q(f).                              (2)

Consequently, if the full quadratic residual vanishes,

    t²Q(f)=0,

and the target is `A=Q(x)+(t+t)E`, then the explicit correction `y=x+t f` satisfies `Q(y)=A`. In particular this is exact whenever `t²=0` in the scalar system. This is the finite-quotient correction step; it is not a first-order approximation.

The [Lean bilinear interface](../../formalizations/Scientific/Algebra/GramLifting.lean) records (1), (2), residual-vanishing lift formation and the square-zero specialization using `Init` alone. Its `SplitCorrection` structure packages a concrete correction selector and the two cross identities, so later lifting stages need not replay that algebra.

## 2. Rectangular matrix specialization

For a commutative ring `R`, rectangular matrices `X,Y∈R^{I×J}` and a fixed ambient matrix `T∈R^{J×J}`, put

    B_T(X,Y)=(XT)Yᵀ,
    Q_T(X)=(XT)Xᵀ.

Matrix distributivity and transpose linearity instantiate (1). Assume now that `Tᵀ=T`, `Eᵀ=E`, and a matrix `L∈R^{I×J}` satisfies the split-surjectivity certificate

    (LT)Xᵀ=I.                                                  (3)

For `F=EL`, associativity gives

    B_T(F,X)=((EL)T)Xᵀ=E((LT)Xᵀ)=E.

Taking transposes, using `Tᵀ=T` and `Eᵀ=E`, gives the other cross identity

    B_T(X,F)=E.

Equation (2) therefore becomes

    Q_T(X+tEL)=Q_T(X)+(t+t)E+t²Q_T(EL).                        (4)

If `t²=0`, (4) is an exact Gram lift with no cancellation of two. This isolates the algebraic content of a Newton/Hensel correction from the separate problem of constructing (3). The [matrix candidate](../../formalizations/symmetric_gram_factorization/candidates/MatrixGramLifting.lean) states congruence transport and the full correction, while [MatrixSplitCross](../../formalizations/symmetric_gram_factorization/candidates/MatrixSplitCross.lean) isolates only (3) and the two cross identities. Neither concrete source completed its bounded check.

## 3. Finite correction schedules

Let `A` be a finite-precision state space and let

    close(j,u,v)

mean that `u` and `v` agree to precision `j`. Work inside one initial residue ball, so every two states in `A` satisfy `close(λ₀,u,v)`. Let

    λ : {0,…,N} → ℕ

be any certified precision schedule and `S:A→A` a correction satisfying

    close(λ_j,u,v)  ⇒  close(λ_{j+1},S(u),S(v))                (5)

for `j<N`. Assume precision `λ_N` separates points:

    close(λ_N,u,v)  ⇒  u=v.                                   (6)

Starting from any seed `u₀`, define `u_{j+1}=S(u_j)`. Applying (5) successively to each consecutive pair gives

    close(λ_j,u_j,u_{j+1}).

At `j=N`, (6) gives `u_N=u_{N+1}`, so `u_N` is a fixed point. If `a` is any other fixed point, the initial-ball condition gives `close(λ₀,a,u_N)`, and (5) applied with `S(a)=a` and `S(u_N)=u_N` advances this relation through the whole schedule. Equation (6) then gives `a=u_N`. Thus the fixed point is explicit and unique after exactly `N` correction evaluations.

This proof requires neither completeness nor an infinite limit. It is valid in a finite quotient and for a nonuniform schedule.

## 4. Logarithmic precision acceleration

Suppose a local quadratic estimate yields the contraction rule

    close(λ,u,v)  ⇒  close(2λ-c,S_z(u),S_z(v))                 (7)

throughout a residue ball, where `c` is a fixed loss determined by the denominators or derivative inverse. Write the initial precision as

    λ₀=c+e₀,     e₀>0.

Choose

    λ_{j+1}=2λ_j-c.

The excess above the loss threshold doubles:

    λ_j-c = 2^j e₀,

hence

    λ_j = c + 2^j e₀.                                         (8)

For a quotient of length `L`, any `N` satisfying

    c+2^N e₀ ≥ L                                               (9)

makes `close(λ_N,−,−)` equality. The correction therefore terminates after

    N = min { n : c+2^n e₀ ≥ L }

steps. This is logarithmic in the remaining precision `L-c` when `c` and `e₀` are fixed. It replaces a one-digit schedule of length proportional to `L` by an exact doubling schedule. The [finite-precision Lean module](../../formalizations/Scientific/Algebra/FinitePrecision.lean) permits this schedule directly through `finite_contraction_schedule` and exposes the specialization `finite_doubling_contraction`.

The acceleration is conditional on proving (7) for the concrete correction. It does not manufacture the valuation estimate. In the Gram setting, (4) identifies the quadratic residual whose valuation must yield that estimate.

## 5. Explicit coordinate inverse and simultaneous fibers

Let `φ:A→A` be a coordinate change and, for each target `z`, let `S_z:A→A` satisfy

    φ(a)=z  ⇔  S_z(a)=a.                                      (10)

Apply the finite-schedule theorem to every `S_z`. The explicit inverse is

    ψ(z)=S_z^N(z).

Equation (10) and fixed-point uniqueness give both identities

    φ(ψ(z))=z,
    ψ(φ(a))=a.                                                 (11)

Thus finite correction produces an actual two-sided coordinate equivalence, not only surjectivity or a cardinality comparison.

If two maps satisfy the factorization

    original(a)=normal(φ(a)),                                  (12)

then (11) transports every fiber simultaneously:

    original(ψ(z))=b  ⇔  normal(z)=b                           (13)

for all targets `z` and outputs `b`. No output coordinate is inverted separately, and `normal` may retain a residual nonlinear system. This is the reusable logical core needed to justify finite-precision normal forms without an unproved assertion that a near-identity change merely preserves cardinality.

## 6. Consequence for the CSP-0019 programme

The combined kernel separates four obligations that should not be conflated:

1. **Algebraic correction:** equation (4), including the exact quadratic residual.
2. **Valuation gain:** a concrete proof of (5), preferably the accelerated rule (7), on the relevant residue ball.
3. **Finite coordinate equivalence:** the explicit inverse and simultaneous fiber transport (11)–(13).
4. **Dyadic representation classification:** compatible lift formation, good-BONG invariants, orbit compression and Beli's integral representation theorem.

The first and third layers now have small reusable Lean interfaces, including a split-correction package. Separate checked modules formalize strict saturation traces, defect-threshold cosets and the final minimum-width transfer. The valuation estimates, BONG classification, representation theorem, orbit completeness and bounded-core construction remain the mathematical dependencies of the integrated decision-and-constructor claim.

## 7. Verification boundary

The finite-precision and bilinear modules were checked directly with Lean 4.33.1 under separate single-thread, 28-second, 768 MiB systemd-cgroup limits; all ten printed declarations use no axioms. The final split-correction recheck completed in about 1.95 seconds. The concrete matrix sources import `Mathlib.Data.Matrix.Mul`; the full and reduced candidates each timed out in separate 28-second runs at the authorized 1 GiB ceiling. No successful matrix-module check, package build, dependency download, solver call, exhaustive orbit enumeration or numerical experiment is claimed.

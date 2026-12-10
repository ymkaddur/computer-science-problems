# CSP-0019 end-to-end formalization contract

This file is the formalization-facing companion to
[`self_contained_effective_theorem_and_formalization_boundary_20261210.md`](../../research_programs/symmetric_gram_factorization/self_contained_effective_theorem_and_formalization_boundary_20261210.md).
It records the concrete types, theorem interfaces and dependency order needed
to connect the existing lightweight Lean kernels to the full constructor. No
concrete p-adic import is required at the interface layer.

The shared compute lease named by the inherited mandate is currently owned by
another researcher, so the candidate modules were not compiled. They must not be
counted as checked until a bounded run and axiom inspection succeed.

## 1. Target theorem

The final theorem should have three layers.

### Mathematical layer

For a finite commutative unital chain ring `R` of characteristic `2^s`,
`s >= 2`, and a symmetric matrix `A`, define `nu A` as the minimum Gram
width, with infinity when no factor exists. Prove:

```lean
theorem exact_width_characterization
    (input : ChainGramInput) :
    Factorizable input.A ↔ SquareDiagonal input.A ∧
      (input.r = 0 ∨
        ∃ δ : Fin 4,
          input.nu = input.r + δ.val ∧
          Accepted input (input.r + δ.val) ∧
          ∀ ε : Fin 4, ε.val < δ.val →
            ¬ Accepted input (input.r + ε.val))
```

The exact Lean statement may use an `Option Nat` or an extended natural for
the nonfactorizable case. The four-width theorem must not silently assume the
diagonal condition.

### Supplied-DVR algorithmic layer

```lean
def constructMinimumFactor
    (backend : EffectiveDVRBackend input)
    (precision : backend.required ≤ backend.available) :
    CertifiedFactor input
```

The certificate must contain the selected compatible lift, Beli transcript,
saturation trace, terminal witness, Smith data, congruence inverses and final
Gram equality.

### Complete-table layer

```lean
def constructMinimumFactorFromTables
    (tables : CompleteRingTables)
    (hchain : RecognizesMixedChainRing tables) :
    CertifiedFactor (tables.toInput)
```

This layer constructs an `EffectiveDVRBackend` and invokes the supplied-DVR
constructor. The abstract domain theorem must not depend on this encoding.

## 2. Concrete structures

### 2.1 Finite chain-ring interface

The initial implementation should avoid a full Mathlib local-ring hierarchy.
A dependency-light structure is sufficient:

```lean
structure FiniteChainRingBackend where
  Scalar : Type
  zero one : Scalar
  add mul neg : Scalar → Scalar → Scalar
  eqDec : DecidableEq Scalar
  pi : Scalar
  length : Nat
  value : Scalar → Option Nat
  unit : Scalar → Bool
  invUnit : (x : Scalar) → unit x = true → Scalar
  dividePow : (j : Nat) → (x : Scalar) →
    DivisibleByPow pi j x → Scalar
  residue : Type
  residueMap : Scalar → residue
```

Required laws:

* commutative ring laws;
* `value 0 = none` and nonzero values are `< length`;
* multiplicativity with truncation;
* `x` is a unit iff its value is zero;
* exact division laws;
* residue field laws;
* `value 2 = e` with `1 <= e < length`.

The complete-table recognizer should produce this structure together with a
certificate. The supplied-DVR backend should instantiate it by reduction.

### 2.2 Jet interface

The backend is concretely specified by a matrix cokernel. Given `F`, `E` and
precision `J`, put `h=ceil(J/e)` and form the free `ZMod (2^h)`-module

```text
A_h = (Z/2^h)[X,Y]/(F,E)
```

with basis `X^i Y^j`, `i<f`, `j<e`. Let `M_t` be multiplication by `Y^t`.
The exact finite jet is

```text
coker M_J ≃ O/(pi^J).
```

The formal structure should therefore contain:

```lean
structure TruncatedDVRBackend extends FiniteChainRingBackend where
  precision ambientExponent dimension : Nat
  multiplicationMatrix : Nat → Matrix dimension dimension (ZMod (2^ambientExponent))
  smith : SmithCertificate (multiplicationMatrix precision)
  label lift : ...
  label_lift : ...
  multiply : ...
  imageSolve : (t : Nat) → ...
  close : Nat → Scalar → Scalar → Prop
  close_iff : close t x y ↔
    ∃ z, multiplicationMatrix t z = lift (x-y)
```

Unit inversion is the finite geometric series after residue-field inversion;
promised division is a Smith solve for `M_t`. No topological field or analytic
p-adic object is needed for the finite theorem. The candidate
`DVRJetCokernelBackend.lean` records the resulting quotient logic; the concrete
polynomial reductions and Smith implementation remain to be kernel checked.
`JetElementAlgorithms.lean` now instantiates the element-level image test,
promised quotient extraction and finite valuation scan from those solvers.

### 2.3 Matrices and certificates

Use finite index types and a small matrix abstraction, or Mathlib matrices if
the bounded import becomes viable. Every destructive row/column operation
must emit its inverse operation. Define:

```lean
structure CongruenceTrace (A B : Matrix n n R) where
  forward inverse : Matrix n n R
  forward_inverse : forward * inverse = 1
  inverse_forward : inverse * forward = 1
  equation : B = forward * A * forwardᵀ
```

```lean
structure SmithCertificate (H : Matrix n n R) where
  left right : Matrix n n R
  leftInv rightInv : Matrix n n R
  exponent : Fin n → Nat
  ordered : Monotone exponent
  equation : H = left * diagonalPow exponent * right
  inverseLaws : ...
  quotientWitness : ...
```

The formal theorem should never consume a bare statement “Smith form exists”
when the algorithm requires the matrices and divisions.

## 3. Formalization modules and order

### Module A — `ChainRingRecognition`

Input: complete operation tables.

Output:

* verified commutative unital ring laws;
* set of units and unique maximal ideal;
* a generator `pi`;
* strict powers `I_0 > ... > I_L = 0`;
* proof every ideal is one of these powers; and
* characteristic `2^s`, `s >= 2`.

Principal lemma:

```lean
theorem principal_ideal_of_value
  (x ≠ 0) : Ideal.span {x} = idealPower (value x)
```

This lemma is the certificate that the recognised local principal ring is
actually a chain ring; it avoids enumerating all ideals.

### Module B — `DVRQuotientCertificate`

Input: the recognised table ring.

Output:

* `F`, `xi`, coefficient-ring coordinates;
* an Eisenstein polynomial `E` of degree `e`;
* a finite jet backend through `3L+2e`; and
* mutually inverse maps at quotient level `L`.

The backend construction must use the multiplication matrix `M_J` and its Smith
cokernel. It must not claim that reduction by `F,E,Y^J` is a confluent canonical
normal form without proving the additional relations induced by `Y^J`.

Principal theorem:

```lean
theorem quotientEquiv :
  RingEquiv (jet.quotient L) input.R
```

This is the effective theorem. The abstract-domain proof may instead import a
noncomputable existence theorem, but the two claims must remain distinct.

### Module C — `FiniteJordanTrace`

Produce unary/binary blocks and a `CongruenceTrace`. Required endpoints:

* zero matrix;
* singular matrices;
* alternating binary pivots in residue characteristic two; and
* prescribed normalized block precision `L-t`.

### Module D — `CompatibleLiftBridge`

Define the finite factor and integral-lift witness types indexed by width and
instantiate `Scientific.Algebra.MinimumTransfer.WidthTransfer`.

Principal theorem:

```lean
theorem factor_iff_compatibleLift (m : Nat) :
  Nonempty (FactorWitness input m) ↔
  Nonempty (CompatibleLiftWitness input m)
```

The forward proof must formalize the Schur valuation `2L-t >= L+1`; the
reverse proof must restore zero rows and apply the inverse congruence trace.

### Module E — `FiniteGoodBONG`

Formalize only the finite data consumed by Beli:

* block norm exponent;
* intrinsic profile `mu`;
* graph transfer and invertibility;
* high/low monotonicity;
* projected determinant squareclass; and
* the resulting good-BONG valuation and squareclass list.

Principal theorems:

```lean
theorem graphTransfer_preserves_isometryClass ...
theorem graphTransfer_lowers_recipient ...
theorem goodBONG_of_intrinsicProfile ...
theorem finite_data_stable_mod_kappa ...
```

The current checked `BongAlternation` module may be reused for the alternating
invariant inequality. General BONG existence is external prior art; this module
formalizes the specific finite-precision adapter.

`GraphTransferMatrices.lean` now states the concrete cross-block cancellation,
the identity `I-ST=B⁻¹B'`, and the inverse-certificate data used by this module.

### Module F — `CompatibleRepresentativeCompression`

Formalize a generic signature-compression theorem. The candidates
`TracedRepresentativeCompression.lean` and `ConstructivePipelineContract.lean`
now isolate the logical core with an actual allowed block-choice trace rather
than an abstract class label.

Required domain theorem:

```lean
theorem beliSignature_complete
  (same : signature L = signature K) : Isometric L K
```

This is a wrapper around Beli's external classification theorem. The dynamic
program then proves that every candidate is equivalent to an actual retained
representative, and every retained representative has a predecessor path from
allowed block residues.

### Module G — `BeliRepresentationInterface`

State Beli's Theorem 2.1 as an imported theorem interface with:

* source/target orientation fixed;
* exact definitions of `alpha`, `beta` and bracketed defect;
* empty-product and endpoint conventions;
* condition `(iii')` guarded by `(i)` and `(ii)`; and
* the proof that condition `(iv)` is false for `I_m`.

The interface should expose a `Decidable` predicate once squareclass, defect,
Hilbert and rational-space tables are supplied.

`BeliIdentityTargetEvaluator.lean` now defines that finite predicate with
doubled thresholds and proves that condition (iv) is impossible for the identity
target. The implication between this predicate and integral representation is
exactly Beli's external Theorem 2.1; it must eventually be imported as a proved
theorem or formalized, not introduced as an unsupported axiom.

`FiniteBeliTranscriptBuilder.lean` now constructs the source `beta` values,
prefix squareclasses, bracketed defects, full rational complement and every
rational prefix complement from the finite local tables and the good-BONG norm
records. The remaining external step is exactly Beli's published equivalence,
not formation of the evaluator inputs.

`FiniteQuadraticTableBuilder.lean` pushes the construction one layer lower: it
enumerates jet units, selects first representatives for the finite square
relation, records defect maximizers and searches primitive ternary congruences.
Thus `QuadraticTables` is a formed object in the concrete algorithm, not an
oracle. Strict Hensel remains the external theorem identifying the ternary
finite search with the field Hilbert symbol.

`BeliWidthSearch.lean` scans the actual retained compatible-lift records with
those formed transcripts at `r,r+1,r+2,r+3`. It returns an `Option` width and
retains the concrete record selected at each successful width; the external
finite-chain range theorem proves that the final four-way result is not `none`
under the diagonal hypothesis.

### Module H — `ResidueOrbitCover`

Formalize:

1. distant-scale graph isometries;
2. support reduction to a `kappa`-scale band;
3. same-residue block identifications;
4. tensoring the checked six-copy matrix identity with a block;
5. the checked multiplicity reduction; and
6. an actual finite list of residue vectors, not only a cardinality bound.

Connect it to `AdjoinTransport` by constructing the forward and inverse
generator decompositions from

```lean
phi v = unit • w + pi • z.
```

`OrbitProfileCompression.lean` now formalizes the same-type multiplicity
normal form as an actual legal sequence of six-copy reflections. The remaining
domain work is to formalize the distant-scale graph shear, construct the global
band/profile list and prove that every residue vector reaches that list.

### Module I — `DyadicSaturationSystem`

Instantiate `FiniteSaturation.SaturationSystem`:

* `State` is an integral lattice plus the inclusion from the initial lift;
* `represented` is the exact Beli predicate at fixed width;
* `defect` is determinant valuation;
* `Step` is an accepted index-`q` extension;
* `progress` is the two-unit determinant drop;
* `next` is first represented orbit candidate; and
* `terminalWitness` is the bounded terminal search.

The completeness theorem must prove that a nonprimitive representation yields
a represented socle extension and hence a passing orbit candidate.

`FiniteSearchKernels.lean` now supplies the constructive finite-list selector,
and `FiniteOrbitSaturation.lean` builds the abstract `SaturationSystem.next`
operation from the concrete candidate list and the completeness theorem. The
remaining work in this module is therefore the dyadic orbit-list construction,
the socle-extension theorem and their connection to the exact Beli predicate.

### Module J — `ArbitrarySmithFormation`

Formalize the minimum-valuation pivot recursion and emit
`SmithCertificate`. Then instantiate `DiagonalGramRecovery`.

Add the discriminant exponent theorem:

```lean
theorem inclusionExponent_le_initialMax
    (hIntegral : L ≤ dual L₀) :
    ∀ i, smithExponent inclusion i ≤ initialMaxExponent
```

This theorem is what makes precision independent of the saturation length.

`SmithCertificateKernel.lean` now specifies the formed certificate, the
position-ordered exponent data, both unit inverse laws and the exact unit
conjugations required before `DiagonalGramRecovery`. The missing concrete
module is the minimum-valuation pivot recursion over the finite-DVR backend and
the proof that its emitted certificate satisfies this schema.

### Module K — `PrimitiveTerminalSearch`

Formalize the terminal dimensions

```lean
d ≤ δ
p = δ + d
p ≤ 6
```

and the finite list of pairs `(T, X)` modulo `pi^kappa`. Candidate acceptance
must include:

* `T` symmetric and unimodular;
* `X` primitive;
* `X T Xᵀ = S` modulo `pi^kappa`; and
* `U ⊥ T` isometric to `I_m` by the exact Beli predicate.

Prove that the actual primitive complement gives a member of this list and
that the split correction lifts it. The residual identity isometry may be
constructed by finite search at dimension at most `3q^kappa`.

`PrimitiveTerminalSearch.lean` now discharges the finite-list selection and
verified-lift logic. The remaining concrete module must enumerate the bounded
`(T,X)` residue pairs, prove the actual complement supplies a member, construct
the left inverse of `T Xᵀ`, run the transpose-paired correction and form the
residual identity isometry.

### Module L — `CSP0019EndToEnd`

Instantiate `MinimumSaturationConstructor.SaturatedWidthSystem` and prove:

```lean
theorem minimum_factor
    (selected : LeastAcceptedCompatibleLift input) :
    ∃ factor : Factor input selected.width,
      factor.gram = input.A ∧
      ∀ other : Factor input otherWidth,
        selected.width ≤ otherWidth
```

The candidate modules now prove the purely logical compression, finite-list
selection, saturation instantiation, terminal finite selection and verified
factor composition expected by this module. In particular,
`CSP0019ConstructorComposition.lean` connects the listed saturation witness to
direct factor verification and least-width transfer. The concrete algebraic
records remain to be supplied.

`ConcreteMinimumWidthSearch.lean` records the missing implication needed for
minimality without narrowing `Lift` to preaccepted objects: a finite factor is
sent to a compatible lift, traced compression sends that lift to an actual
retained record, and Beli representation invariance makes that record pass at
the same width.

## 4. Precision obligations

Formalize the named quantities rather than an anonymous global constant:

```lean
def kappa (e : Nat) := 2*e + 1
def working (L e lambda : Nat) :=
  max (max L (kappa e)) (lambda + kappa e)
def reconstruction := working + 2*lambda
def terminal := if max L (kappa e) = kappa e then kappa e
                else max L (kappa e) + kappa e
def invariant := max (kappa e + e) (2*e + 3)
def required := max reconstruction (max terminal invariant)
```

Required arithmetic theorem:

```lean
theorem required_le (he : e < L) (hlambda : lambda < L) :
  required L e lambda ≤ 3*L + 2*e - 2
```

`PrecisionBudget` already proves the generic two-denominator inequalities.
The new theorem connects the named local thresholds to that generic interface.

## 5. Complexity certificate

Complexity should be represented as a separate theorem over operation counts,
not mixed into correctness proofs. Define records for:

* table/jet arithmetic cost;
* compatible-state count;
* Beli predicate lookup cost;
* orbit list size;
* saturation length;
* Smith operation count; and
* terminal enumeration size.

The formal statement need only prove a symbolic bound of the form

```lean
operationCount input ≤
  parameterCost q e * polynomialCost N L H outputSize
```

The mathematical theorem does not require formalizing bit arithmetic before
the operation-count composition is available.

## 6. Current checked and unchecked boundary

Checked modules already available:

* `GramLifting`
* `FinitePrecision`
* `FiniteSaturation`
* `DefectCoset`
* `MinimumTransfer`
* `MinimumSaturationConstructor`
* `PrecisionBudget`
* `SixCopyReflection`
* `SixCopyIntegralMatrix`
* `OrbitMultiplicity`
* `BongAlternation`
* `AdjoinTransport`
* `DiagonalGramRecovery`

The files `ConstructivePipelineContract.lean`, `FiniteSearchKernels.lean`,
`TracedRepresentativeCompression.lean`, `FiniteOrbitSaturation.lean`,
`OrbitProfileCompression.lean`, `SmithCertificateKernel.lean`,
`PrimitiveTerminalSearch.lean`, `CSP0019ConstructorComposition.lean`,
`DVRJetCokernelBackend.lean`, `GraphTransferMatrices.lean`,
`BeliIdentityTargetEvaluator.lean`, `ConcreteCSP0019Composition.lean`,
`JetElementAlgorithms.lean`, `FiniteBeliTranscriptBuilder.lean`,
`BeliWidthSearch.lean`, `FiniteQuadraticTableBuilder.lean` and
`ConcreteMinimumWidthSearch.lean` are
candidates only. They are designed to remain under `Init` plus existing
lightweight modules where possible. `GraphTransferMatrices.lean` uses only the
ordinary Mathlib matrix layer, not a p-adic import. None has been compiled
because the inherited shared lease is occupied by another researcher.

No concrete p-adic or `PadicIntegers` import should be attempted until the
finite backend interfaces above are exhausted. The earlier bounded import
failures remain preserved and are not evidence against the mathematics.

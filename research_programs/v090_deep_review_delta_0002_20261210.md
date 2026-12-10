# V090 deep-review delta 0002

## Scope

This note completes current-cut P1--P4 records for four additional URLs from the inherited fixed 303-URL V090 corpus. The unit is the exact repository URL and pinned README blob. Source-reported Lean verification is documentary evidence; no local kernel replay was performed.

The four records raise F5's current-cut deep URL count from four to eight. They do not close the inherited 243-review floor or the 303-URL denominator.

## 1. exact-integer-kernels

Pinned README blob: 7aceec4d6be767da7197f5799659740494388a24.

### P1 — census and current statement

The repository proves exact bit-shift, shared-bit-code, group-correction and storage-budget identities. Its new mathematical claim is an effective factor law for a shift/clip kernel under explicit no-saturation hypotheses.

### P2 — proof reconstruction

The central exact branch is:

1. integer right shifts are floors by powers of two;
2. successive floors by dyadic divisors fuse exactly;
3. if the total requested reduction does not exceed the initial left shift, the result is an exact integer multiple;
4. otherwise one residual floor shift remains;
5. clipping is semantically inert only when the resulting value lies inside the target signed range.

The storage statements are arithmetic consequences of exact field widths and grouping factors, not empirical compression measurements.

### P3 — transfer

The result supplies a typed simplification rule for any later proof that treats a chain of dyadic reconstruction shifts as separate stages. Under the fit hypothesis, the whole chain can be replaced by one integer factor before the protected reader is evaluated.

This is a formation-law transfer, not a claim that the best bit allocation can be found cheaply: choosing the code parameters still depends on an external error/distribution objective.

### P4 — destruction and boundary

Active saturation is the exact falsifier. Once clipping changes a value, shift fusion remains an identity only up to the clipped semantics; linear scale-factor reasoning no longer transfers through the boundary. The repository itself leaves tight active-saturation error chains open.

## 2. gram-trace-bounds

Pinned README blob: 3b797fb201bc4895c2b3a8eabb771635cb59d82e.

### P1

The current source contains scalar, block and full-matrix ellipsoidal metric optima, including the singular case.

### P2

After the congruence change of variables, the matrix objective reduces to a largest-eigenvalue term plus an inverse-trace term. The inequality

\\[
\\operatorname{tr}K
\\le
\\lambda_{\\max}(M)\\operatorname{tr}(M^{-1}K)
\\]

and the scalar AM--GM step give

\\[
J(A)\\ge\\sqrt{\\operatorname{tr}(RG)}.
\\]

Equality occurs at the isotropic reduced metric, yielding the explicit optimizer

\\[
A^*=\\sqrt{\\operatorname{tr}(RG)}\\,R^{-1}
\\]

when the trace is positive.

### P3

The block theorem identifies when replacing several uncertainty balls by one global ball loses sharpness: the loss is exactly the Cauchy--Schwarz step

\\[
\\sum_jD_j\\sqrt{T_j}
\\le
\\sqrt{\\sum D_j^2}\\sqrt{\\sum T_j}.
\\]

This is transferable to certificate design whenever blocks are truly independent. It does not justify splitting correlated uncertainty into independent balls.

### P4

The singular case is a useful falsifier: when the Gram term is zero the infimum is zero but is not attained over strictly positive metrics. Any downstream argument that promotes an infimum to an optimizer must separately exclude this boundary.

## 3. hadamard-transform-lean

Pinned README blob: 262d252e58af01c0f6a911134f2415d3fec388c6.

### P1

The source covers Walsh orthogonality/FWHT, Paley-I Hadamard matrices and a newer algebra of Walsh-diagonal operator codes.

### P2

For code c, the operator

\\[
T_cx=2^{-k}H(c\\odot Hx)
\\]

is diagonal in the Walsh character basis. Hence

\\[
T_cT_d=T_{c\\odot d}
\\]

and its exact Euclidean operator norm is max |c|, attained on a character. Quantized-code composition remains in the same code space, with an explicit defect bounded by the code errors.

### P3

This gives an exact operation-elimination mechanism: a whole family of mutually Walsh-diagonal dense operators can be represented and composed by n code values instead of dense matrices. The useful invariant is simultaneous diagonalizability in the supplied Walsh basis, not merely low rank or orthogonality.

### P4

The transfer fails for a general matrix. A Hadamard transform being fast and orthogonal does not imply that an arbitrary operator is Walsh diagonal, nor that preconditioning removes its formation cost. Paley matrices enlarge the available transform orders but do not by themselves supply the corresponding fast transform or closed diagonal code algebra.

## 4. quadratic-producer-rank

Pinned README blob: 5d353bb230ae53eb04b19045e2b866dc5032b20b.

### P1

The source identifies the exact number of weighted square producers required by one real quadratic law and adds a shared-producer lower bound for several protected readers.

### P2

For one law x^T M x, polarization forces any square realization

\\[
x^TMx=\\sum_{k<r}c_k(a_k^Tx)^2
\\]

to satisfy

\\[
M=A\\operatorname{diag}(c)A^T,
\\]

so rank M <= r. The spectral theorem gives the matching upper bound, hence the minimum number of square producers is exactly rank M.

For several protected laws M_l, every shared producer family must also satisfy

\\[
s\\ge\\dim\\operatorname{span}\\{M_l\\},
\\]

in addition to the individual rank bounds.

### P3

The shared-reader theorem is a direct analogue of reader closure: optimizing each reader separately can underestimate the joint representation dimension. Three rank-one laws can span a three-dimensional matrix space and therefore require three shared producers even though every individual law has rank one.

### P4

Producer count in an existing expression is not an invariant; joint cancellation can reduce it. Conversely, largest individual rank is not a valid shared lower bound. The protected object is the span of the joint quadratic laws, and formation of those matrices remains a separate cost from the existence of an optimal decomposition.

## Cross-source synthesis

The four sources expose the same lifecycle distinction in different forms:

- exact algebra can fuse operations only while the representation class is closed;
- a smaller certificate can exist while its formation remains expensive;
- marginally cheap readers can require a larger joint representation;
- boundary phenomena such as saturation or singularity invalidate interior optimizer identities.

These are structural transfer rules. None changes a canonical CSP state.

## Coverage

Current-cut F5 V090 deep URL records: 8/303.

Inherited target: at least 243/303 URLs with P1--P4 depth, plus the separate canonical-work deduplication requirement. The remaining 295 URL units have not received a current-cut F5 P1--P4 record merely because their titles or catalogue entries were seen.

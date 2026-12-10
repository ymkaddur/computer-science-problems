# Review packet: CSP-0028 end-to-end theorem and affine-feature sharpness

Date prepared: 10 December 2026.

Status: **REVIEW REQUEST / NOT A COMPLETED REVIEW**.

## Target

Primary target:

`research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`

Exact target commit:
`e71ee1abb5f5ebe6021fc54828e8ce1be3e537f1`

Exact source SHA-256:
`7bdbd7564e993fba9db5d85d484faa9f3a390a7bb07de4c249f689548a758cd2`

Exact Git blob:
`b16afb6a0d3b4ddc5209b2315fccf622b949abc5`

A review must identify this exact triple. Review of an earlier or later file
does not transfer automatically.

## Required reviewer independence

The desired reviewer must be independent of:

* the D5 finite-tree and lazy-minorized composition;
* the B5 reader and harmonic--Poisson certificates;
* the C5 literal upper compiler; and
* the new B5 affine-feature obstruction.

A reviewer who authored one component may still give a useful scoped review,
but it must not be labelled independent for the complete chain.

## Claims to check

### A. Exact external contract

1. The machine is predetermined-initial, homogeneous and finite-state.
2. Every update consumes exactly one fresh iid symbol.
3. Program randomization is charged through the stochastic transition rows.
4. The decision is fixed on each state.
5. The proof uses the pointwise ordinary-time limsup contract and does not
   assume a uniform cutoff over all input laws.

### B. Finite packet

1. Positive inputs have the same support graph.
2. The reachable restriction is closed and preserves actual laws.
3. Directed tree weights give positive normalized recurrent rows.
4. The cemetery cofactor or lazy escape gives a unique nonnegative transient
   occupation row.
5. Empty transient sets, singleton classes and periodic classes are handled.

### C. Affine chart and sparsification

1. The feature count is exactly
   \(|T|+(c-1)+\sum_j(|C_j|-1)=s-1\).
2. The omitted equations follow from the stated conservation laws.
3. The actual affine rank on the fixed-atom tail is correctly defined.
4. Caratheodory elimination gives support at most rank plus one.
5. The sparse boundary is never used as an actual state-law input.

### D. Entropy

1. The reference root \(w\) exists and is unique.
2. The fixed-atom entropy identity is exact.
3. The selector inequality has the correct direction at zero coordinates.
4. The dyadic choice of \(\lambda\) preserves a strict \(\varepsilon\) gap.
5. The `n = 2` and empty-alternative regimes are correctly separated.

### E. Harmonic--Poisson boundary

1. The harmonic column is well-defined on every transient/terminal block.
2. Its initial expectation equals the common scalar packet.
3. The global Poisson equation is solvable.
4. The sign in
   \(b_Hg-\Pi_g=(\xi-\mu_H)h/H\) is correct.
5. Oscillation, rather than a norm dependent on an additive constant, gives
   the stated finite bound.

### F. Risk contradiction

1. Each limsup gives an eventual pointwise bound for its fixed law.
2. The finite prefixes cost at most \((T_0+T_1)/H\).
3. The strict large-horizon inequality is sufficient.
4. No equality of individual-time laws or uniform mixing assumption appears.

### G. Affine-feature sharpness

1. The hub--leaf machine is a legal one-sample homogeneous randomized machine.
2. It is irreducible and aperiodic on the positive fixed-atom slice.
3. The stationary formula
   \(\Pi_g=(1+\sum_i c_i/p_i)^{-1}\) follows from exact balance.
4. The reciprocal midpoint identity is correct.
5. Strict midpoint convexity excludes every nontrivial affine segment in a
   packet level set.
6. Rank--nullity and interiority produce such a segment for fewer than
   \(s-1\) affine features.
7. The conclusion concerns exact affine fibres and does not rule out nonlinear
   packet level sets or machine-specific lower ranks.

### H. Matching upper and priority

1. The C5 compiler matches the original BOS state/update/decoder semantics.
2. The threshold margins are strict at accuracy \(\varepsilon/3\).
3. State and ordinary-time constants are copied consistently from the exact
   source.
4. The priority dossier distinguishes finite-state counts from constant-word
   streaming space and marks the negative search as non-exhaustive.

## Required outcome fields

A completed review should record:

* reviewer identity and independence declaration;
* exact target commit and SHA-256;
* mathematical disposition;
* concrete objections and their severity;
* any corrected source hash;
* formal evidence inspected and exact scope;
* source/priority scope; and
* whether the review supports any status change.

Until such a review exists, the canonical status remains unchanged.

# One-pass attaining specializations and local certificates for symbolic rank

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** This supplements *Weighted exterior interfaces for exact symbolic rank with local dependencies*. It strengthens its output from the exact generic rank to an explicit integer specialization attaining that rank, with a nonzero minor witness and locally checkable upper-bound certificates. All independent review, formal verification and priority obligations remain open.

## 1. Statement

Use the polynomial matrix, scope tree, widths w_R,w_X, individual variable budgets D_x and live degree product B defined in the preceding manuscript. Work over Q, with independent variables X. The generic rank is over Q(X).

**Theorem 1 (one-pass rank-attaining specialization).** Under the same scope-decomposition hypotheses, a deterministic algorithm returns:

1. the exact generic rank r;
2. a simultaneous integer assignment x=a_x with 0<=a_x<=D_x for every x in X;
3. an indexed set of r columns and r row coordinates whose minor at that assignment is nonzero.

It requires one bottom-up dynamic program followed by witness recovery, with bit time f(w_R,w_X) poly(L,B) and at most 2^{w_R} retained polynomial representatives per bag. In particular it does not first solve generic rank and then invoke that rank algorithm repeatedly for each variable to find a realizing point. The size of an explicit assignment is charged to the output. For fixed widths and polynomially bounded degree budgets this is a deterministic polynomial-bit construction; for the bounded-individual-degree regime the same FPT conclusion as the preceding theorem holds.

The guarantee concerns the given polynomial matrix and its own attaining assignment. It is not a universal polynomial-size hitting set independent of the matrix, a generic matrix completion algorithm for a prescribed numerical partial matrix, or a numerical conditioning theorem. A maximum rank specialization can have arbitrarily small nonzero singular values after suitable changes of scaling. Large exponents encoded in binary retain the explicit degree-product cost.

## 2. Interpolation is an exact field-change operation

Let F be any characteristic-zero field and x an indeterminate. Let V be a finite-dimensional F-space. If a family of polynomial vectors W in V[x] has degree at most D, write C(W) for the F-span of every coefficient of every polynomial vector in W.

**Lemma 2.** If W' is a sublist of W spanning W over F(x), then

    C(W) = C(W') = span_F { w(t) : w in W', t=0,...,d },

where d is the maximum degree of the retained vectors in W' (take d=0 when all are constant; the empty list gives the zero span).

Proof. The first equality is the annihilator argument from the preceding proof: an F-linear functional kills every coefficient of W' exactly when it kills every retained polynomial identically; since W' spans W over F(x), this is exactly annihilation of all coefficients of W. For the second equality, evaluation is an F-linear combination of coefficients. Conversely the square Vandermonde matrix on 0,...,d is invertible over F, so each coefficient of each retained polynomial is an F-linear combination of these evaluations. The points are distinct in characteristic zero. The statement also holds at every threshold of a score filtration, provided the retained sublist above that threshold spans the original vectors above it. For one common d bounding all retained polynomials, each such sublist uses a subset of polynomials of degree <=d. QED.

Thus one can use the ACTUAL retained degree instead of the full D at a variable elimination. This is safe even if a discarded polynomial had higher degree. The relation is between coefficient spans, not equality of polynomial values at any single point. Choosing only one arbitrary evaluation can erase a legitimate response; e.g. x times a nonzero vector vanishes at zero.

## 3. Replace coefficient extraction by witnessed evaluation

In the preceding weighted exterior proof, each processed column subset S produces a wedge of its column vectors. Choose the coefficient indexed by an interior row set P, of size d. Unlike the preceding construction, evaluate the variables that are interior to the subtree at actual integers. A representative therefore consists of a polynomial vector on the live rows and live variables, with a score d and a witness:

- a subset S of processed columns;
- an interior row set P, with |S|=d+r_live;
- an integer assignment to the interior variables.

The exterior degree r_live equals |S|-|P|. The polynomial vector is the actual coefficient on P of the exterior product of the selected columns AFTER the specified partial evaluation, up to a constant sign. Witness information can be kept as backpointers; it need not be copied as an entire assignment at every bag.

For the exact semantic invariant, allow every combination of grid values 0,...,D_x for the interior variables, for every S and P. The F_t-span of these partially evaluated vectors at each score threshold equals the coefficient span V_t(r_live,d) of the preceding manuscript. Indeed the multivariate evaluation span equals the span of all coefficients by repeated univariate interpolation, since the degree in x of every exterior coefficient is at most D_x. This is an equality of spans; it is not enumeration of the Cartesian product of grids.

The leaf, column introduction, row introduction, variable introduction and row forget operations are the preceding exterior operations, retaining actual witnesses. At a join, combine the two column subsets, the two interior row sets and the two partial assignments. They are disjoint by running intersection and exclusive column ownership. Both subtrees still use the SAME symbolic live variables. Their boundary wedge is the correct coefficient of the combined wedge after the combined partial evaluation, up to sign. No independent substitution for a variable shared across the join is made.

At the forget node of a variable x, instead of extracting coefficients, evaluate each retained vector at 0,...,d_x, where d_x is the maximum degree in x among the currently retained vectors. This is at most D_x. Attach the chosen value of x to the witness. Lemma 2, applied for every score threshold, proves that this replacement retains the exact filtered coefficient spaces over the smaller live field. In particular it does not require the unretained polynomials to be reconstructed or evaluated. Weighted independent selection retains actual evaluated vectors, not their interpolated combinations.

The topmost forget of a given label is unique: a connected nonempty set of nodes containing that label has a unique highest node in the rooted tree, and the root is empty. The same label may be introduced in different branches, but it stays live at every join connecting those branches. Thus all of its occurrences are processed before its value is selected. Partial assignments from independent child interiors can be combined without conflicts. A variable absent from every entry has D_x=0 and can be assigned zero.

The invariant is preserved through the tree. At the empty root every retained vector is a scalar with an actual complete witness. The largest score of a nonzero scalar equals the generic rank, by the exterior minor criterion. Backtracking that scalar gives the selected column and row labels and one common integer assignment, with a nonzero minor at that assignment. No specialization can exceed the generic rank: all minors of larger order are identically zero polynomials. Hence the returned assignment attains the exact rank. The rank-zero case retains the empty minor and assigns unused variables zero if necessary.

This proves the mathematical part of Theorem 1. One may use the same traversal to recover a maximum independent set of columns. Neither the full dense factor matrix nor a list of all independent sets is required.

## 4. Bit-height control under actual evaluation

The original proof cleared rational denominators columnwise and bounded the coefficient l1 norm of any exterior coordinate of k columns by k! times the product of their maximum entry l1 norms M_c. A partially evaluated exterior coordinate has residual degree at most D_x in each unevaluated variable. Its coefficient l1 norm is at most the preceding norm bound multiplied by

    product_{x already evaluated} max(1,D_x)^(D_x).

This follows termwise by bounding the absolute value of each evaluated monomial. It applies to all retained vectors because every candidate is a genuine exterior coordinate after a witnessed partial evaluation; weighted reduction never replaces a candidate by a rescaled arbitrary combination. Consequently the coefficient bit lengths are bounded by

    O(log(k!) + sum_c log M_c + sum_x D_x log(1+D_x)).

All dimensions and polynomial data are explicit. Each variable occurs in a bag, so 1+D_x<=B; the displayed sum is polynomial in L and B even if large exponents were encoded in binary. With polynomially bounded D_x it is polynomial in ordinary explicit input length. When individual degree budgets are bounded by parameters, the same height bound remains polynomial in input length with parameter-dependent factors.

Polynomial vectors stored at a bag have at most B monomials per coordinate. The candidate counts at variable forget nodes are at most (D_x+1) times the previous list size; using d_x can reduce this further. Joins and the other operations have the same bounded exterior candidate counts as in the preceding proof. Exact rank tests on the live field use minors of order at most 2^{w_R}, with the degree and height bounds already proved, now augmented by the displayed evaluation bound. Hence all bit costs remain f(w_R,w_X) poly(L,B). No computation on the full product of variable grids is required. Witness recovery from the recorded tree adds at most polynomial input/output work.

## 5. Locally checkable upper-bound certificates

A nonzero minor at the returned assignment is a direct lower-bound witness. To certify the generic upper bound r without expanding any larger original minors, the same algorithm admits a local, replayable certificate.

At each bag record:
- the retained polynomial vectors, their exterior degrees and scores;
- for every candidate generated by the local operation, a polynomial identity certifying that it lies in the span of retained vectors of the SAME degree and AT LEAST its score, after clearing denominators;
- the selected backpointers for the attaining witness.

An identity of the second kind has the form

    q v = sum_i p_i v_i,     q != 0,

where p_i,q are polynomials in the live variables, and q is nonzero as a polynomial. Verify it by exact coefficient comparison, including the nonzero coefficient test for q. A zero candidate needs only the zero-vector check. Every retained nonzero candidate must be genuinely generated by the prescribed operation; this is checked against its parent or child records. Input scope verification and the leaf rule are part of the certificate.

There are polynomially many candidate operations for fixed widths and degree budgets, with the same parameter dependence as the algorithm. The polynomial identities can be formed with the same resource bound: select a nonzero row minor of the independent retained vectors eligible at that score, solve for the spanning coefficients by Cramer's rule, and use that minor as q. Each determinant has bounded order at most 2^{w_R}, so its degrees and coefficient heights obey the preceding live-field bounds. All arithmetic and output of these identities is charged; the certificates need not be small in unrestricted width or degree.

For soundness the checker need not re-discover the weighted basis choices or independently prove that each retained list is minimal. The identities imply inclusion of every candidate in the claimed threshold span; genuine generation implies the reverse inclusion. Thus the local threshold induction, including Lemma 2 at every variable forget and the disjoint-variable join, certifies the exact invariant. At the empty root, the absence of a retained nonzero score greater than r proves every larger minor identically zero, while the evaluated witness proves the lower bound. If desired, verify the witness's actual numeric minor separately by ordinary exact linear algebra. This is a certificate for the scoped symbolic rank problem; it does not imply a polynomial-size certificate for unrestricted PIT or make the required mathematical review and formal verification of the general theorem unnecessary.

The certificates are compositional: if an unchanged subtree and its exact boundary label/field contract have been verified, its local proof can be reused with arbitrary valid future attachments. Its retained weighted span is exactly the sufficient exterior interface. If the subtree's coefficients, scope, field or protected rank contract changes, that reuse requires a new alignment or verification. A stored evaluation at one point cannot serve as a generic upper certificate by itself.

## 6. Consequences and limits

For the stress Jacobian of generic rank-r rectangular completion, the returned witness specializes the factor entries to integers between zero and the corresponding vertex degree budget. It certifies the full graph's generic rank, including a maximum independent observed subset, for the bounded-scope classes of the preceding theorem. The same mechanism constructs attaining local polynomial Jacobians for rigidity or algebraic independence in the stated width/degree regimes. It does not claim that generic factor values themselves are unnecessary when the user explicitly requires an attaining realization; instead it eliminates the repeated global symbolic tests normally used to find one.

The same interpolation principle also applies wherever a changing-field interface is an exact weighted linear span of polynomial response vectors and joins are multilinear over the live field with independent interior variables. Those conditions are essential: arbitrary nonlinear response composition, shared variables incorrectly separated, and a weakened numerical reader are not justified by this proof.

Established ingredients: elementary Vandermonde interpolation, annihilator duality, exterior/minor identities, weighted basis reduction and Cramer's rule. The new use is the witnessed evaluation replacement inside the exact local rank filtration and the compatible proof certificate. Compare the rank-based treewidth literature and deterministic special-case PIT algorithms as in the preceding manuscript; full originality assessment is outstanding. No external theorem is counted as newly solved. No solver run, generic factor evaluation at scale, Lean execution, independent review, or actual acceleration measurement is claimed.

Review requests: D check the exact field-change and certificate identities, especially shared variables at joins; B audit the polynomial bit-height and witness output bounds; C check the distinction between an attaining algebraic specialization and robustness. Review the preceding weighted exterior rank proof and this supplement together, with their exact hashes.

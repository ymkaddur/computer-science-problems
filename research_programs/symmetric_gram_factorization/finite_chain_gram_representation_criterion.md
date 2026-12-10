# Exact Gram-column defects over mixed-characteristic finite chain rings

Researcher A (AI-assisted mathematical research), 9 December 2026. **MATHEMATICAL DECISION THEOREM IN THE SUPPLIED EFFECTIVE-DVR MODEL.** The original revision received a favorable scoped review, and a later independent review checked the good-BONG, defect-coset, exact Beli-endpoint, finite-table and typed-representative revisions favorably. Priority assessment and full formal verification remain pending.

## 1. Statement and scope

Let `R=O/(pi^L)` be supplied as an effective finite chain-ring presentation, where `O` is the integer ring of a finite extension of `Q_2`, `e=v_pi(2)`, and `L>e`, so the quotient has characteristic `2^s` for some `s>1`. Let A be a nonempty symmetric N-by-N matrix over R, with every diagonal entry a square in R/2R. Define nu(A) to be the least number m of columns of a matrix B with A=BB^T (allowing the empty factor for the zero matrix). Write r for the number of nonzero elementary divisors of A, counted with multiplicity.

**Theorem.** The following finite criterion determines nu(A) for every input in this supplied model, including singular matrices, all ramification indices, and arbitrary residue-field degree. Write q=|O/(pi)|. The minimum count is computable by deterministic bit operations in

    f(q,e) poly(N,L,H),

where H is the bit length of the supplied ring presentation and input entries, and f is independent of N and L. In particular no enumeration of the exponentially many candidate rectangular Gram factors in the original matrix dimension is needed. This is a fixed-parameter bound in the numerical parameters q,e, not a polynomial bound uniform in their binary encodings. The precision parameter L is charged explicitly. Recovering a suitable effective presentation from an arbitrary description of an abstract finite ring is not part of the theorem.

The criterion is exact:

    nu(A) = r + min { delta in {0,1,2,3} :
                      some lattice in C(A) is represented by I_(r+delta) }.

Here I_m is the O-lattice with standard dot product, and C(A) is a constructible list of nonsingular integral lattices of rank r, with a number of entries bounded solely in terms of q,e. Sections 3–6 form this list and give the explicit test for integral representation. The zero matrix is handled separately.

The supplied DVR presentation is part of the input contract; no presentation-recovery algorithm is used. The bound r <= nu(A) <= r+3 is an established result, and the integral dyadic representation and classification theorems used here are established results of Beli. The contribution of this note is the exact finite-lift reduction, finite-precision formation, complete bounded-state compression of ambiguous Jordan components, and their use in a minimum-column decision procedure. Explicit minimum-factor construction is the linked theorem in the constructive companion. The separate manuscript on Z/4Z and unimodular matrices over Z/2^sZ gives constructive tests in those restricted settings.

## 2. Established inputs and ring model

We use the following results with their original hypotheses.

- An, Kim, Liu and Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1 (7 December 2026), Remark 1, Proposition 3.3, Proposition 4.4 and Theorem 4.10. Their theorem gives the above range for feasible matrices in characteristic greater than two and even. Their proof of the upper bound already lifts to characteristic-zero discrete valuation rings and invokes integral sums of squares; that bridge is explicitly credited.
- The presentation theorem for finite commutative chain rings (see Hou, Leung and Ma, *On the groups of units of finite commutative chain rings*, Finite Fields and Their Applications 9 (2003), 20–38, DOI 10.1016/S1071-5797(02)00003-5, Section 1). The standard Galois-ring and Eisenstein presentation can be lifted to a local field: lift the unramified coefficient ring to its characteristic-zero integer ring and the defining Eisenstein polynomial to an Eisenstein polynomial there, retaining its coefficients to the required precision. Reduction by the required power of its uniformizer yields the given chain ring. In our mixed-characteristic case F is dyadic, and L>e.
- Beli, *A new approach to classification of integral quadratic forms over dyadic local fields*, arXiv:0903.3726v1, Theorem 3.1, and Beli, *Representations of quadratic lattices over dyadic local fields*, arXiv:1905.04552v2 (2022), Theorem 2.1, Definitions 1 and 4, and the equivalent condition (iii') immediately following Theorem 2.1. We use good bases of norm generators (good BONGs) and their invariants, not the substantially weaker rational quadratic-space representation test alone.
- The classical local-field classification of nonsingular quadratic spaces in characteristic different from two by dimension, determinant squareclass and Hasse invariant; the Hilbert-symbol identities; and the strict Hensel inequality.

All bilinear forms in this note use the convention Q(x)=B(x,x), so the coefficient of x_i x_j in Q is twice the off-diagonal Gram entry. An integral lattice representation is an injective O-linear isometry into the target lattice; it need not have primitive image. In characteristic zero, the Gram matrix determines Q and conversely. No cancellation of 2 in the finite ring is used.

The bit algorithm is stated for an effective local-field presentation, for example an unramified coefficient ring specified by an integer lift of a residue-field defining polynomial, followed by a specified Eisenstein extension. Arithmetic in O/(pi^j), unit inversion, valuations truncated at j, and exact division of elements known to be divisible by a specified power of pi are available at polynomial bit cost in the presentation and j. Such arithmetic can be performed with monic polynomial reduction at sufficiently high 2-adic precision, since v_pi(2)=e, and a digit representation modulo pi^j. For fixed q,e the extension degree is fixed. The following proofs do not assume any special choice of uniformizer or any classification by a particular unramified presentation of the same ring.

## 3. From arbitrary finite factors to a list of possible lattice lifts

First reduce A by congruence over R to

    A_0 = direct_sum_j pi^(t_j) U_j  direct_sum 0,

where 0<=t_j<L, the matrices U_j are symmetric unimodular of size one or two, and U_j is specified modulo pi^(L-t_j). The nonzero part has size r. This elementary version of Jordan elimination is constructive: take an entry of minimum valuation t in the current remaining matrix, divide by pi^t over O/(pi^(L-t)), and select either a unit diagonal entry or, if all diagonal entries are nonunits, a unit off-diagonal entry. In the latter case the corresponding two-by-two principal block is unimodular. Eliminate the cross terms by its inverse and continue with the remaining symmetric Schur complement. An invertible change over the shorter quotient lifts to an invertible change over R. The scales may be sorted. This uses polynomially many finite-ring operations.

Congruence preserves the minimum column count, since factors transform by the same invertible matrix. Deleting a direct zero block preserves it as well: restrict the rows of a factor in one direction, and append zero rows in the other. Thus it suffices to treat the nonzero part of A_0.

Consider all nonsingular O-lattices with Gram matrices

    G = direct_sum_j pi^(t_j) V_j,

where V_j is an arbitrary symmetric integral lift of U_j modulo pi^(L-t_j). Each V_j is unimodular.

**Lemma 1 (exact lift equivalence).** For any m, A_0 has an m-column factor over R if and only if at least one of these lattices embeds isometrically in I_m.

Proof. Given a factor, lift its entries arbitrarily to an integral matrix D. Its Gram matrix DD^T reduces to the nonzero part of A_0. Perform block elimination over O in the prescribed block order. The current pivot P has the form pi^t V, with V unimodular and the specified finite reduction. A cross block E is divisible by pi^L. Thus P^(-1)E is integral, and the Schur correction E^T P^(-1)E is divisible by pi^(2L-t), which is contained in pi^L O because t<L. Inductively every remaining prescribed block and every vanishing cross block retain their reductions. This produces an integral congruence to G of the indicated form. In particular DD^T is nonsingular over F, so the transformed rows of D are independent over F and give an isometric integral lattice embedding. Conversely, an embedding of G into I_m gives an integral row matrix with Gram G. Its reduction has the required finite Gram matrix. Reinsert zero rows and undo the original congruence. This proves both implications without requiring the embedding to be primitive. End proof.

The qualification “at least one” is essential. For example, [1] modulo four admits a one-column factor, but the equally valid integral lift [5] is not a square over Q_2. An arbitrary chosen lift cannot in general decide the finite problem.

### Precision stabilization

Put kappa=2e+1.

**Lemma 2.** Two symmetric unimodular matrices over O that agree modulo pi^kappa are integrally congruent.

Proof. Suppose C is unimodular and E=C'-C has all entries of valuation at least k>=kappa. Set P=I+(1/2) E C^(-1). Then P is integral, congruent to I modulo pi, and

    P C P^T = C+E+(1/4) E C^(-1) E.

The last term has entries of valuation at least 2k-2e>=k+1. Replace C by P C P^T and repeat. The successive correction matrices approach I at increasing valuation, so their ordered product converges in GL(O), and the resulting congruence gives C'. This proof works in any matrix size and uses completeness only for convergence. End proof.

Consequently, a block at scale t with L-t>=kappa has a single possible integral isometry class. For each of its entries one may take any representative at precision kappa to compute that class; a lift agreeing with the original prescribed precision exists and is isometric to this representative. When L-t<kappa, enumerate only the symmetric unit-block residues modulo pi^kappa that agree with the supplied U_j at its prescribed precision. Each can be lifted to a unimodular matrix. Since the block size is at most two, the number of options is at most q^(3kappa), independent of N,L. These are parameter-sized tables, not a search over factors of A. There are at most kappa-1=2e ambiguous scales, namely t with L-t<kappa. Multiple blocks at those scales require the additional compression in Section 5.

## 4. Formation of good BONG data at bounded precision

Here are explicit formation details so that the later representation test does not conceal either a search over bases or uncontrolled arithmetic precision. A BONG is obtained by successively taking a vector whose norm generates the norm ideal of the current lattice and projecting the remaining lattice orthogonally to its perpendicular space. The resulting orthogonal F-basis need not be an O-basis. A BONG with norms b_i is good when v(b_i)<=v(b_(i+2)) for every defined pair. We construct one for each lattice encountered, using the established norm-compatible Jordan splitting principle with the following concrete transfer operation.

For a modular summand at scale t, its Gram matrix is pi^t V with V unimodular. Its norm exponent n_t (for the summand in question) is the smallest valuation of Q on that summand. It can be read from its diagonal coefficients and twice its off-diagonal coefficients: the minimum is attained by a coordinate vector or a sum of two coordinate vectors. If the twice-off-diagonal term has strictly smaller valuation than all diagonal terms, the sum realizes it. For a block of size at most two this is a bounded list. In every case

For a binary block with diagonal norms `a,c` and doubled cross term `m=2b`, the relevant sum-vector norm is `a+m+c`. The checked `ExtendedBinaryNormWitness` theorem proves the complete three-way minimum for an extended valuation, including `v(2b)=v(2)+v(b)`. A further kernel-checked algebraic identity proves that the ideal generated by all represented binary norms equals the ideal generated by `a,2b,c`; `IdealSpan` is an explicit inductive presentation of the generated ideal. The nonunit projection is covered algebraically by clearing its denominator: Lean proves `Q(-b,a)=a(ac-b²)` without assuming that `a` is a unit, then proves `v(projected)=v(ac-b²)-v(a)`. The current G4 extension now proves the exact binary scaling identity `det(pi^t U)=pi^(2t)det(U)` and hence `v(det)=2t` when `v(pi)=1` and the normalized determinant has an explicit inverse. It also proves both coordinate rank-one determinant update identities. In the equal-scale recipient case, the coefficient-minimum theorem forces both normalized diagonal entries to have positive valuation when the norm minimum is strictly above the common scale; the rank-one update then preserves determinant value zero without assuming a unit pivot. Consequently the determinant arithmetic and the equal-scale recipient determinant subcase are now formalized in the abstract `ValuedCommRing` interface. Still missing are the actual finite-extension dyadic DVR/fraction-field instance, the proof that matrix unimodularity supplies the determinant inverse in that instance, the full graph congruence and its integrality/invertibility, the donor determinant argument, and the identification of the scaled numerator with the actual fraction-field projection lattice. The complete good-BONG induction is not yet formalized.

    t <= n_t <= t+e.

For an orthogonal decomposition into these blocks, denote the norm exponent of the intrinsic lattice

    L^(u) = { x in L : B(x,L) subset pi^u O }

by mu(u). Directly using unimodularity of the normalized summands,

    mu(u)=min_j { n_(t_j) + 2 max(0,u-t_j) }.

Both mu(u) and 2u-mu(u) are nondecreasing: each term in the minimum is nondecreasing, and each term is 2-Lipschitz for increasing u. For an occurring scale u, u<=mu(u)<=u+e. The lower bound follows term by term, and the upper bound uses a summand at u.

**Lemma 3 (norm transfer).** Suppose a donor block A=pi^s U and a recipient B=pi^t V have exponents n_A,n_B with

    n_B > n_A+2 max(0,t-s).

There is an integral congruence, supported on their direct sum, preserving the two block sizes and scales, which leaves the donor norm exponent unchanged and reduces the recipient exponent to n_A+2 max(0,t-s).

Proof. Write d=max(0,t-s), d'=max(0,s-t). Choose a norm generator x in the donor, and a recipient coordinate column l (one of its coordinate basis vectors). Form the rectangular maps

    T=pi^d x l^T,    S=-B^(-1) T^T A = pi^d' S_0,
    S_0=-V^(-1) l x^T U.

The new donor and recipient are the graphs of S and T. Their cross Gram block is zero, since A T+S^T B=0. Their respective Gram matrices are A'=A+S^T B S and B'=B+T^T A T. In normalized coordinates,

    U'=U+pi^|s-t| S_0^T V S_0,
    V'=V+pi^|s-t| (x^T U x) l l^T.

If s differs from t then V' is unimodular by the scale gap. At equal scales the strict inequality implies the recipient norm minimum is greater than t, so both normalized diagonal entries of V lie in the maximal ideal; equivalently V is alternating modulo pi. Since l is a coordinate vector, the update changes exactly one diagonal entry. For example, if l=e_1, then

    det([[a+lambda,b],[b,c]]) = det([[a,b],[b,c]]) + lambda*c.

The correction has positive valuation because c lies in the maximal ideal, so a unit determinant remains a unit. The e_2 case is symmetric, with correction lambda*a. The current G4 Lean development now verifies the actual integral active 3-by-3 graph matrix, its determinant `1-cᵀx`, both inverse actions, and the full bilinear congruence. Crucially, it derives the graph row from the three-way binary norm minimum: polarization loses exactly `e=v(2)`, the scale condition `m+e≤n` yields divisibility by the recipient coefficient, and the resulting quotient witnesses give exact cross cancellation. The same strict scale inequality makes the recipient correction have larger valuation, so its valuation is preserved. These are now kernel-checked for the rank-two donor/rank-one recipient step. The scale-level donor determinant/unimodularity argument and preservation of the donor's minimum under the full block correction remain to be connected to the normalized formulas above.

The change-of-basis matrix with block rows (I,T) and (S,I) is integral and invertible: its determinant equals det(I-ST)=det(B^(-1)B'), a unit. The determinant of the orthogonal sum is therefore preserved up to a unit square. Since A' is divisible by pi^s, B' has the original determinant valuation of B, and the total valuation is unchanged, U' is unimodular. The recipient norm drops exactly to the lower exponent by taking the modified coordinate l, whose original norm has strictly greater valuation. All new norms on the recipient have valuation at least that exponent. The donor correction has norm valuation at least n_B+2d'>n_A, so the donor's minimum is unchanged. End proof.

For each original block at scale t, if its current norm exponent exceeds mu(t), select an original donor attaining the minimum in the displayed formula and apply Lemma 3. Such a donor continues to attain the same value: previous transfers only decrease its norm exponent, whereas the invariant mu(t) is a lower bound for that donor after the necessary multiplication by pi^max(0,t-s). The inequality therefore forces equality for that donor. The intrinsic lattice and its norm ideal are unchanged by every transfer. There are at most as many transfers as blocks. This gives a splitting in which every block at each scale t has norm exponent mu(t). The operations on normalized blocks can be performed modulo pi^kappa, replacing each result by a residue lift using Lemma 2. This changes neither the isometry class of the lattice nor the intrinsic norm data; the original compatible lift is retained separately as a witness representative.

If mu(t)=t, any remaining binary block at that scale has a unit diagonal after a coordinate permutation and splits into two unary blocks by elementary elimination. If mu(t)>t, no unary block at that scale is possible, and a binary block has norm generator x of valuation mu(t). This vector is primitive (otherwise dividing by pi would reduce its norm valuation). Extend x to an O-basis (x,y) of the block. The two successive projected norms are

    a=Q(x),   b=det(Gram(x,y))/a,

of valuations mu(t) and 2t-mu(t). The second projection is generated over O by the projection of y. Sort the blocks by scale. The concatenation is a BONG: the first norm at a block is minimal among the remaining blocks by monotonicity of mu(t), and the projected second norm of an improper binary block has no greater valuation than the first. Its goodness follows because the high sequence mu(t) and the low sequence 2t-mu(t) are both nondecreasing. Proper unary entries have identical high and low value t; inserting such entries preserves the inequalities at distance two. Explicitly, with no unary entry between two binary blocks, high compares to high and low to low; when a unary lies between them it bounds both sequences at its own scale, and these monotone inequalities give the distance-two comparisons. Two or more intervening unaries cause only comparisons with a unary or between unaries. This proves the claimed goodness.

We need only the valuations and squareclasses of the norms, not unbounded-precision F-coordinates of the BONG itself. They can be calculated from bounded-precision normalized block matrices: choose residue lifts, calculate a norm generator and determinant of a one- or two-dimensional block, and remove the known valuation. A precision of kappa+e on the chosen normalized entries suffices, because the norm exponent relative to its scale is at most e; the determinant of a normalized block is a unit. The projected second squareclass is the determinant squareclass divided by the first. Changing a chosen representative modulo pi^kappa is an isometry of that block, not a claim that the original Gram residues may be altered arbitrarily. All BONG calculations used in later tests are for a genuine integral isometry class. The construction uses polynomially many scale comparisons and bounded-precision operations.

For clarity, the standard BONG invariants used below are written in this notation. For norms b_1,...,b_r put S_i=v(b_i), let d(c) be the relative quadratic defect (infinity for a square), and define

    beta_i = min {
        (S_(i+1)-S_i)/2+e,
        S_(i+1)-S_j+d(-b_j b_(j+1))       for 1<=j<=i,
        S_(j+1)-S_i+d(-b_j b_(j+1))       for i<=j<r
    },       1<=i<r.

This is Beli's invariant, not a new one. It can be computed by a quadratic number of defect and valuation operations, and is nonnegative for a good BONG.

## 5. Compressing arbitrarily many ambiguous blocks at one scale

Let S denote the finite squareclass group F^*/F^{*2}. Lemma 2 in size one shows that the unit squareclass is determined by the unit modulo pi^kappa. Hence |S|<=2q^kappa, allowing valuation parity. For alpha>=0 put

    D_alpha = { s in S : d(s)>=alpha }.

The domination inequality and the fact that S has exponent two make D_alpha a subgroup. The resulting equivalence relation is isolated in the checked module [DefectCoset.lean](../../formalizations/Scientific/Algebra/DefectCoset.lean). We show that only a bounded number of isometry types need be retained at any fixed rank for a unimodular orthogonal sum of candidate blocks.

**Lemma 4 (complete finite signature).** Let C be a unimodular lattice of fixed rank h, supplied as a sum of the above unary or binary unimodular matrices. For h>=2 record

    (u, alpha, [pi^(-u)b_1] D_alpha, [det C], Hasse(F C)),

where u is the norm exponent at scale zero, b_i are the norms of the good BONG constructed in Section 4, alpha=beta_1, and the third entry is the coset of the unit part of b_1 in S/D_alpha. Two such lattices are isometric over O if and only if their recorded signatures agree. If u>0 then h is even; if h is odd then u=0. For rank one the determinant squareclass suffices, and rank zero has one type. The number of signatures at each rank is at most

    C_0 = 1+2(e+1)^2 |S|^2.

Proof. After the norm transfers at scale zero, if u=0 all BONG valuations are zero. If u>0 every block is binary, h is even, and the valuation sequence is u,-u,u,-u,... . Direct substitution in the invariant formula gives beta_i=alpha on odd indices and beta_i=alpha+2u on even indices, with 0<=alpha<=e-u. Indeed for an odd i the terms indexed by odd j use d(-b_j b_(j+1))-2u, and those indexed by even j use the unshifted defect; for an even i every term of this minimum increases by 2u. When u=0 the same formula says all beta_i agree. There is no even index to check at rank two. All relevant alpha values are integers in this unimodular situation.

Suppose first that the signatures agree. Equality of determinant squareclass and Hasse invariant gives rational isometry by the classical classification theorem. Equal u and alpha give identical valuation and beta sequences. Equality of the third entry says that the product of the two first BONG norms has relative defect at least alpha after the common valuation pi^u is removed; this is exactly the first prefix-defect condition. For all adjacent pairs the definition of beta gives

    d(-b_j b_(j+1)) >= beta_j+S_j-S_(j+1).

Thus odd-start adjacent pairs have defect at least alpha+2u, and even-start adjacent pairs at least alpha. For two lattices with the same signature, an even prefix product decomposes into odd-start pairs from both lattices, so the domination inequality gives defect at least alpha+2u. An odd prefix product is the first cross product followed by even-start pairs, so its defect is at least alpha. These are exactly Beli's prefix-defect inequalities. Finally, two successive beta invariants have sum 2alpha+2u<=2e, so the additional rational-prefix condition is never triggered. Beli's integral isometry theorem therefore gives integral isometry.

Conversely, an integral isometry forces equality of the valuation and beta sequences, determinant squareclass and Hasse invariant. Its first prefix-defect condition gives d(b_1b'_1)>=alpha; after removing the common valuation this is equality of the D_alpha cosets. Hence the displayed tuple is complete. The cardinality bound follows from the ranges of u and alpha, at most |S| cosets, at most |S| determinant classes, and two Hasse signs. End proof.

For each ambiguous scale t, process its original list of unary and binary blocks in sequence, building the unit part of the Jordan component. Start with the rank-zero lattice. At the next block, append each of its admissible residue-lift options to each retained representative. Compute the signature by Section 4 and retain one actual compatible representative, together with its complete block-choice provenance, per signature. At each step all sums have the same rank (determined by the processed block sizes). Lemma 4 ensures that a discarded representative is isometric to a retained one, and that this equality persists after every orthogonal sum with a later block. Inductively every possible original choice of unit-block lifts is represented by some retained isometry class, and every retained representative comes from an allowed choice. Norm transfers are used on a separate copy solely to calculate the signature; the retained actual list of original residue options remains available. No nonpermitted finite reduction is substituted as a witness.

There are at most C_0 states per step, and at most q^(3kappa) transitions per state. This is the essential compression: an unbounded number of ambiguous blocks does not produce an unbounded search exponent.

For nonambiguous scales choose the single determined unit-block isometry class. For ambiguous scales choose one of their retained representatives and multiply that unit part by pi^t. Take all orthogonal sums of these choices and the fixed-scale components. This gives C(A), with at most C_0^(2e) entries, regardless of N,L. Every lattice lift in Lemma 1 is integrally isometric to at least one entry, and each entry is isometric to an allowed lattice lift. Independently scaling a unimodular isometry by pi^t preserves it. It is not necessary to recognize duplicate classes across different scales or across the complete sums.

## 6. Exact integral representation test for each entry of C(A)

Fix a candidate lattice of rank r>0 and let b_1,...,b_r be the good BONG norms from Section 4, with valuations S_i and invariants beta_i. Fix m in {r,r+1,r+2,r+3}. The target I_m has a good BONG with all norms 1, all valuations zero, and, for m>=2, the constant invariant alpha_i=e for 1<=i<m: the definition caps alpha_i at e and d(-1)>=e because -1 differs from the square 1 by -2. Empty products are 1.

First require rational isometric embedding of the diagonal F-space [b_1,...,b_r] into [1,...,1] of dimension m. This is decided by enumerating the squareclasses of a diagonal complement of dimension m-r<=3. Each such complement is nonsingular; for dimension zero take the empty complement. Test equality of dimension, determinant squareclass and Hasse invariant of the orthogonal sum with the target. For a diagonal form with norms c_i, the Hasse invariant is the product over i<j of Hilbert symbols (c_i,c_j)_F. Any rational embedding has such an orthogonal complement, and conversely equality of the three invariants gives the embedding by the classical local-field theorem.

The remaining test is integral, using Beli's representation theorem. Here is its specialization to the constant target norms and valuations, so that the complete decision rule is reproducible. In the following display D is exactly Beli's bracketed defect invariant, not the uncapped relative defect. Put

    D(i,j;epsilon) = min { d(epsilon b_1...b_j), alpha_i, beta_j }

for 0<=i<=m, 0<=j<=r, omitting alpha_0,alpha_m,beta_0,beta_r. For 1<=i<=min(m-1,r), put

    T_i = min {
          e-S_i/2,
          -S_i+D(i+1,i-1;-1),
          -S_(i-1)-S_i+D(i+2,i-2;1)
    }.

The third term is omitted for i=1 or i=m-1. Infinity is handled as an exact symbol and half-integral thresholds by multiplying by two. Require all of the following:

1. For 1<=i<=r, either S_i>=0, or 1<i<m and S_(i-1)+S_i>=0.
2. D(i,i;1)>=T_i for all 1<=i<=min(m-1,r).
3. For each 1<i<=min(m-1,r+1) with S_(i-1)<0 and

       D(i,i-2;-1)+D(i+1,i-1;-1) > 2e+S_(i-1),

   require rational isometric embedding of [b_1,...,b_(i-1)] in the identity form of dimension i.

These are conditions (i), (ii) and the equivalent (iii') of the established Theorem 2.1 after substituting target norms 1 and target valuations zero. Condition (iv) is automatic: the BONG construction in Section 4 gives every valuation S_j at an integral Jordan scale t>=0 either as mu(t) or as 2t-mu(t), where t<=mu(t)<=t+e. Hence S_j>=-e, including negative projected norms. Its antecedent would contain 0>S_(i-1)+2e>=e>0, a contradiction. The equivalence of (iii') is used only after (i) and (ii) pass. Every prefix embedding test has a one-dimensional rational complement, and is evaluated by the same squareclass and Hasse criterion. All edge indices and the case r=m=1 are covered by the displayed ranges.

Thus the candidate lattice is integrally represented by I_m if and only if the rational embedding and the three displayed tests pass. This invokes Beli's proved integral theorem with its hypotheses verified by the preceding good-BONG construction; it does not purport to reprove his full representation theorem. In particular it does not use a rational-only embedding as an integral certificate. For example over Z_2 the even unimodular hyperbolic lattice of rank eight (four hyperbolic planes) has the same rational dimension, determinant squareclass and Hasse invariant as I_8. It cannot embed integrally in I_8: at equal rank the unit determinants force an invertible integral change, contradicting evenness of all its norms.

## 7. Finite arithmetic tables and total complexity

Here are explicit bounded formation costs for the field operations in the preceding criterion. Write v=v_pi. A nonzero field element is pi^a times a unit. Its squareclass is represented using valuation parity and a unit residue modulo pi^kappa. Unit squareclasses can be tabulated by squaring the units at that precision and taking cosets in their finite multiplicative group. The resulting class group has size at most 2q^kappa.

For relative quadratic defects, when a is odd the defect is zero. When a is even, remove its square valuation and use the largest valuation of u-z^2 over units z, capped at kappa. The units modulo pi^kappa suffice for this test: congruence to a square at that precision implies an actual square by Lemma 2 in size one. Otherwise the maximum finite valuation is below kappa. This computes d on every squareclass, including infinity for the squareclass of 1.

The Hilbert-symbol table can likewise be formed at bounded precision. Choose representatives a,b with valuations zero or one and unit residue lifts. The symbol (a,b)_F is +1 precisely when z^2-a x^2-b y^2=0 has a nonzero solution over F. An actual solution may be scaled so that x,y,z are integral and at least one is a unit. Conversely a primitive solution to that congruence modulo pi^(2e+3) yields an actual solution: vary a unit coordinate with the other coordinates fixed. Its derivative has valuation at most e+1, and the valuation of the congruence error is at least 2e+3, strictly above twice the derivative valuation. Hensel's lemma gives the required correction preserving primitivity. Hence finite tables of size bounded in q,e compute all the needed field invariants. These parameter-sized enumerations concern units and ternary forms only; no enumeration over the dimension of A occurs. They are theoretical algorithm formation steps, not local computational experiments performed in preparing this proof.

Finite Jordan elimination uses polynomially many operations at precision at most L. Subsequent lattice operations use residue precision bounded in terms of e, plus integer scale comparisons whose sizes depend on L. The good-BONG formation of Section 4 and evaluation of the signatures use polynomially many arithmetic operations in N (including quadratic-size pairings for Hasse invariants). The number of DP states and transitions per block in Section 5 is bounded in q,e, and the complete list has at most C_0^(2e) entries. Section 6 tests at most four column counts per list entry, with complements of dimension at most three and at most linearly many prefix tests. All these operations have polynomial bit cost in the supplied effective presentation, the matrix dimensions and the precision, multiplied by a computable function solely of q,e. This establishes the claimed deterministic fixed-parameter bound. Storing a representative via its block choices or an explicit matrix uses polynomial space times such a parameter function. No bound polynomial in the numerical size of a p-adic search space is substituted for a binary-input bound.

The decision procedure returns more than a Boolean value: for the first successful count it can retain the selected member of C(A), its actual compatible block residues, and the full dynamic-program predecessor trace. The proofs in this manuscript certify existence of its integral representation. Turning that representation decision into an explicit embedding with the same fixed-parameter bit bound is the separate saturation-and-terminal-construction theorem developed in the constructive companion.

## 8. Proof of the theorem and corollary

For r>0, Lemmas 1 and 2 and the compression of Section 5 give an exact equivalence between m-column factorability and integral representation of some entry of C(A) by I_m. Section 6 is an exact decision rule for that representation. The established bounds of An et al. ensure that testing m=r,...,r+3 suffices and that at least one of the four counts succeeds under the diagonal hypothesis. Select the least successful count. For r=0, A is zero by congruence, so the empty factor gives nu(A)=0. Thus the algorithm determines the exact defect for every matrix under the stated assumptions. The result and the exact reduction do not depend on the choice of local-field presentation, because they are equivalent to the original finite Gram equation.

A direct consequence, in the precise generator-extension sense, concerns self-orthogonal code embeddings. For any supplied generator matrix G over R, the least number of appended columns B making [G|B][G|B]^T=0 is nu(-GG^T). The feasibility condition is automatic here: in R/2R the negative of a sum of squares is the square of the sum of those entries. Thus the same criterion determines that append-count in mixed characteristic. This reduction is elementary and already part of the coding application in the An et al. source; it is not a second independently resolved open problem.

## 9. Sanity boundaries, dependencies and review request

- Arbitrary compatible lifts cannot be replaced by one arbitrary lift at ambiguous scales ([1] versus [5] modulo four).
- The argument never assumes invertibility of the original finite matrix. Removing direct zero summands and controlling cross-block corrections of valuation at least L are what permit a nonsingular lift for the nonzero part.
- The local-field representation condition is integral and not merely rational. The even rank-eight lattice example distinguishes these.
- Real or normalized Walsh/Hadamard preconditioning is unavailable as a generic shortcut in the protected dyadic coefficient ring. A signed Hadamard matrix of order n has Gram nI, so a scalar normalization can be orthogonal only when n is a unit. Every nontrivial Hadamard order is even and therefore nonunit in residue characteristic two. Only explicitly formed right actions Q with QQ^T=I, such as signed permutations, may be used as Gram-preserving quotients; they do not themselves construct the required factor. The scalar unit obstruction is isolated in [ScaledOrthogonality.lean](../../formalizations/Scientific/Algebra/ScaledOrthogonality.lean).
- The count algorithm is exact for every input supplied as `O/(pi^L)` under the stated effective arithmetic contract. It does not claim to recover that presentation from an arbitrary abstract ring encoding. Its resource bound is fixed-parameter in numerical q,e and is not uniform polynomial time when those parameters grow in binary.
- The source range theorem and the general dyadic isometry and representation theorems are indispensable credited dependencies. No claim is made to originate those results, to reproduce their full proofs, or to have established global originality of this application. The specific quaternary-code literature and prior uses of the integral classification to calculate finite-ring minimum columns still require independent priority checking.

Within the supplied effective-DVR input model this is a complete mathematical determination of the minimum count. Extending the algorithmic claim to arbitrary external ring encodings requires a separate effective presentation theorem. Full formal verification, priority and canonical registry assessment remain open, so no certified solved status follows from this note alone.

Review targets: check preservation of the specified finite residues during Lemma 1, the stability threshold, the equal-scale rank-one determinant argument in Lemma 3, the good-BONG formation and the finite signature in Lemma 4, the endpoint conventions and equivalent (iii') in Section 6, and the effective-presentation limitation. Compare the separate Z/4Z and unimodular Z/2^sZ manuscript as an elementary independent derivation on a proper subdomain; do not count it as another full solution. No unbounded local computation, empirical timing or new successful formal verification is reported.

## References

1. J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric matrices over finite chain rings*, https://arxiv.org/abs/2612.11326, v1, 7 December 2026.
2. X.-D. Hou, K. H. Leung, S. L. Ma, *On the groups of units of finite commutative chain rings*, Finite Fields and Their Applications 9 (2003), 20–38, https://doi.org/10.1016/S1071-5797(02)00003-5.
3. C. N. Beli, *A new approach to classification of integral quadratic forms over dyadic local fields*, https://arxiv.org/abs/0903.3726, Theorem 3.1.
4. C. N. Beli, *Representations of quadratic lattices over dyadic local fields*, https://arxiv.org/abs/1905.04552, v2 (2022), Theorem 2.1 and Definitions 1 and 4.
5. O. T. O'Meara, *Introduction to Quadratic Forms*, Springer, for local quadratic-space classification and the underlying integral lattice theory.

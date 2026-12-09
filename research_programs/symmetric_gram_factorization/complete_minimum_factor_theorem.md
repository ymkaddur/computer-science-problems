# Complete minimum-factor theorem for mixed-characteristic finite chain rings

Researcher A, generation 3, 9 December 2026. **CANDIDATE COMPLETE MATHEMATICAL THEOREM.** This note composes the decision and constructor manuscripts into one statement. It relies on the cited established finite-chain range theorem and Beli's integral dyadic isometry and representation theorems. Independent end-to-end review, priority assessment and full local-field formalization remain pending; no canonical solved status follows from this manuscript alone.

## 1. The theorem

Let `R=O/(pi^L)` be a supplied effective presentation of a finite commutative chain ring of characteristic `2^s`, `s>1`, where `O` is the integer ring of a finite extension of `Q_2`, `q=|O/(pi)|`, and `e=v_pi(2)`. Let `A` be a nonempty symmetric `N` by `N` matrix over `R` whose diagonal entries are squares modulo `2R`.

There is a deterministic algorithm which returns a matrix `C` over `R` such that

    A = C C^t

and whose number of columns is the minimum possible value `nu(A)`. If `r` is the number of nonzero elementary divisors of `A`, then the algorithm tests only `r,r+1,r+2,r+3` columns and returns the first successful count.

For numerical parameters `q,e`, its bit cost has the form

    g(q,e) poly(N,L,H,output size),

where `H` is the encoding length of the supplied effective presentation and input entries. The polynomial exponent is independent of `q,e`. This is a fixed-parameter statement in the numerical residue size and ramification, not a polynomial bound uniform in their binary encodings. Recovering an effective DVR presentation from an arbitrary abstract ring encoding is outside the theorem.

## 2. Exact proof graph

### A. Finite factors and compatible integral lifts

Finite symmetric elimination gives unary and binary nonzero Jordan blocks `pi^t U`, plus a zero block. Deleting the zero block preserves the minimum column count. A finite `m`-column factor exists if and only if at least one honest integral lift of the nonzero blocks embeds in the identity lattice `I_m`. Cross terms created by lifting are divisible by `pi^L`; eliminating a pivot of scale `t<L` changes later prescribed blocks only by terms in `pi^(2L-t)`, hence preserves every finite residue.

This equivalence supplies both directions required by the checked `MinimumTransfer` interface: reducing an integral embedding gives a finite factor, while lifting and eliminating a finite factor gives a represented compatible lift.

### B. Finite formation of all lift classes

Unimodular forms agreeing modulo `pi^(2e+1)` are integrally congruent. Only the last `2e` scales can therefore be ambiguous. At one ambiguous scale, norm transfers form a good BONG with valuation pattern either all zero or

    u,-u,u,-u,... .

For fixed rank the complete integral isometry signature is

    (u, alpha, [pi^(-u)b_1] mod D_alpha,
      determinant squareclass, Hasse invariant),

where `D_alpha={s:d(s)>=alpha}` and the squareclass of one has infinite defect. Relative-defect domination makes `D_alpha` a subgroup of the exponent-two squareclass group. Equality of the tuple gives rational isometry, equal valuation and alpha sequences, and every prefix-defect inequality in Beli's isometry theorem. The checked `BongAlternation` inequality verifies that adjacent alternating invariants sum to at most `2e`, so the strict additional prefix condition is not triggered. Conversely, integral isometry forces equality of the tuple, including the first defect coset. Thus merging one actual compatible representative per tuple loses no lift class. The number of retained states is bounded solely by `q,e`, and every state retains its complete block-choice predecessor trace.

### C. Exact integral representation test

For each retained lift and each `m` in the four-count range, first test rational embedding in `I_m` by determinant squareclass, Hasse invariant and a complement of dimension at most three. Then apply Beli's exact integral representation theorem to the formed good BONG. For the identity target all target valuations are zero and all target alpha invariants equal `e`. The displayed conditions in the decision manuscript are precisely Beli's conditions (i), (ii), and the equivalent condition (iii'). Condition (iv) has an impossible antecedent after this substitution. The endpoint omissions and the `i=r+1` prefix test are retained exactly.

This gives an exact representation decision oracle for every integral lattice encountered later; saturation never reruns the compatible-lift dynamic program.

### D. Least represented lift

Test `m=r,r+1,r+2,r+3` in increasing order. The established finite-chain theorem guarantees success under the diagonal hypothesis. Retain the first represented integral lift, its actual compatible block residues and its predecessor trace. A smaller finite factor would give a represented compatible lift at the smaller width by Part A, contradicting first success.

### E. Complete elementary-extension orbit cover

Index-`q` integral overlattices correspond to residue lines satisfying the two exact integrality conditions. Distant-scale graph isometries eliminate every component at least `2e+1` scales above the first nonzero component. In the remaining band, blocks with the same normalized residue are identified by an isometry inducing the identity on the residue space.

For six copies of one block the integral reflection `I_6-(1/3)J_6` is orthogonal. In residue characteristic two it exchanges five copies of a pattern with one background copy. Repetition leaves at most four copies of every nonbackground residue pattern. The checked `SixCopyReflection` module verifies the exact residue exchange; `OrbitMultiplicity` verifies a sequence of legal reflections, retaining one exceptional copy for the final move and producing residual multiplicity in `{1,2,3,4}` whenever the original multiplicity is positive. Taking the Cartesian product over the finitely many block types and scales gives a parameter-bounded list containing a representative of every residue-vector orbit.

If an isometry sends a residue line `kv` to `kw`, it extends to an isometry between `L+O(v/pi)` and `L+O(w/pi)`. Integrality and representability by `I_m` are therefore constant on every listed orbit. This is the exact bridge from vector coverage to representation-preserving extension coverage.

### F. Strict representation-preserving saturation

If a represented embedding is nonprimitive, its saturation quotient has nonzero `pi`-socle. Adjoining a lift of a socle line gives an integral represented index-`q` enlargement and lowers the determinant valuation by two. By Part E, one listed candidate is represented whenever any nonprimitive representation exists. Repeatedly accept any represented candidate. The process terminates after at most `floor(v(det G)/2)` steps, and absence of an accepted extension implies every representation is primitive.

The recursion, witness pullback and the fixed-drop length bound are kernel-checked in `FiniteSaturation`. The lattice-specific successor formation and terminal constructor are Parts E and G.

### G. Primitive terminal constructor

For a primitive rank-`r` embedding in `I_(r+delta)`, the positive-scale part of a Jordan splitting has rank `d<=delta`. The unimodular part splits integrally, leaving a unimodular complement of rank

    p=delta+d<=2delta.

The positive-scale part embeds primitively in that complement. Enumerate the parameter-bounded complement residues and primitive factors at precision `2e+1`; the actual complement and factor occur in the list and primitive Gram correction lifts them to the requested precision.

The remaining large unimodular identity-isometry problem is reduced without a dimension-dependent search. Alternating binary blocks are diagonalized using one unit donor. Equal unit residues are grouped, four copies are replaced by the quaternion four-square matrix, and only a diagonal residual of dimension at most `3q^(2e+1)` remains. Every residual coefficient is a norm in the identity lattice and hence a square modulo `2O`. Relative-defect domination gives all BONG alpha and prefix thresholds equal to those of the identity lattice. Rational Witt cancellation followed by Beli's integral isometry theorem identifies the residual with the identity lattice of the same rank. A parameter-bounded residue search and primitive lifting then construct its isometry.

### H. Fixed precision and pullback

Let `lambda_0` be the largest elementary-divisor valuation of the selected nonzero lift and let `P=max(L,2e+1)`. Every integral intermediate lattice lies between the initial lattice and its dual; hence every current inverse denominator and every Smith exponent of the inclusion is at most `lambda_0`. Set

    M=max(P,lambda_0+2e+1),
    K=M+2lambda_0.

Store the chosen initial lift and the inclusion matrix at precision `K`. At every step recover the current Gram from the original Gram by modular Smith form. Entrywise division loses at most `2lambda_0` digits, so the complete Gram remains known modulo `M`. Approximation of the inclusion loses at most one inverse-denominator block and still leaves precision `M`. These inequalities are kernel-checked in `PrecisionBudget`.

Only the first `L` digits of the lift are prescribed by the finite input. The algorithm chooses honest higher digits and computes that chosen lift to `K`; stabilization proves that nonambiguous choices with the same prescribed residue are integrally isometric. No hidden canonical local-field digits are assumed.

At the terminal state multiply the factor by the recorded inclusion, restore zero rows, and undo the original finite congruence. Reduction modulo `pi^L` gives the requested factor of `A`.

### I. Complexity and minimality

The compatible-lift state count, orbit list and terminal searches depend only on `q,e` and `delta<=3`. There are at most `O(rL)` accepted enlargements, each testing a parameter-bounded list with one direct Beli representation test per candidate. Arithmetic uses fixed precision `K=O(L+e)` in the finite-chain application. Matrix operations, output formation and verification are polynomial in `N,L,H` and output size. The constructed width is minimum by Part D and the checked `MinimumTransfer` theorem.

## 3. Formal and review boundary

Kernel-checked interfaces now cover exact Gram correction, finite precision schedules, extended defect-threshold products and cosets, alternating-invariant arithmetic, six-copy residue exchange, legal multiplicity compression, strict saturation with a two-unit drop, fixed precision arithmetic, and minimum-width transfer. They do not formalize local fields, valuations, Smith form, Beli's theorems, the integral graph isometries or the terminal matrix searches.

The earlier decision revision received a favorable scoped B review. E's generation-3 handoff independently audits the revised defect-coset signature, distant-scale shears, six-copy orbit compression, nonprimitive elementary enlargement, primitive bounded core, protected cancellation and fixed-precision reconstruction favorably; E also supplies the nonprimitive-to-elementary-enlargement proof. F independently identified the dyadic obstruction to normalized Hadamard shortcuts, which is incorporated as a theorem boundary. These are substantive external scoped reviews, but no peer record yet certifies the exact combined theorem end to end or settles its priority. The portfolio status must therefore remain a working claim until canonical certification is complete.

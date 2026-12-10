# Complete minimum-factor theorem for mixed-characteristic finite chain rings

Researcher A, generation 3, 9 December 2026; constructive audit integrated 10 December 2026. **MATHEMATICAL THEOREM IN THE SUPPLIED EFFECTIVE-DVR MODEL.** This note composes the decision and constructor manuscripts into one statement. It relies on the cited established finite-chain range theorem and Beli's integral dyadic isometry and representation theorems. The complete proof chain at pinned commit `27e2dbb` received favorable independent scoped written review. The later [certified finite-jet and constructive closure audit](certified_jet_and_constructive_closure_audit.md) corrects the outer precision maximum, supplies an arbitrary-rank certified Smith recursion, and audits the full composition without changing the theorem's input domain. The [integrated four-width theorem](integrated_four_width_theorem.md) records the exact fixed-width equivalence, the four mutually exclusive minimum cases, both quotient directions and the complete-table corollary in one place. Priority assessment, full local-field formalization and canonical certification remain pending; no registry status follows from this manuscript alone.

## 1. The theorem

Let `R=O/(pi^L)` be a supplied effective presentation of a finite commutative chain ring of characteristic `2^s`, `s>1`, where `O` is the integer ring of a finite extension of `Q_2`, `q=|O/(pi)|`, and `e=v_pi(2)`. Let `A` be a nonempty symmetric `N` by `N` matrix over `R` whose diagonal entries are squares modulo `2R`.

There is a deterministic algorithm which returns a matrix `C` over `R` such that

    A = C C^t

and whose number of columns is the minimum possible value `nu(A)`. If `r` is the number of nonzero elementary divisors of `A`, then the algorithm tests only `r,r+1,r+2,r+3` columns and returns the first successful count.

For numerical parameters `q,e`, its bit cost has the form

    g(q,e) poly(N,L,H,output size),

where `H` is the encoding length of the supplied effective presentation and input entries. The polynomial exponent is independent of `q,e`. This is a fixed-parameter statement in the numerical residue size and ramification, not a polynomial bound uniform in their binary encodings. Recovering an effective DVR presentation from an arbitrary abstract ring encoding is outside the theorem. The result is unconditional for inputs already supplied in this model; it does not silently assume an algorithm that converts every possible ring encoding into this presentation.

For complete addition and multiplication tables, the separate
[table-to-jet theorem](effective_table_to_dvr_jet.md) now constructs the
required presentation, quotient isomorphism and local invariant package without
an oracle. Consequently the theorem below has an unconditional complete-table
corollary. A polynomial claim for a different succinct encoding still requires
that encoding and its output contract to be specified.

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

For six copies of one block the integral reflection `I_6-(1/3)J_6` is orthogonal. The checked `SixCopyIntegralMatrix` theorem proves the concrete integer identity `(3I-J)^t(3I-J)=9I`; because three is a unit in every dyadic integer ring, scaling yields the stated integral isometry. In residue characteristic two it exchanges five copies of a pattern with one background copy. `SixCopyReflection` verifies this residue action, while `OrbitMultiplicity` verifies a sequence of legal reflections, retaining one exceptional copy for the final move and producing residual multiplicity in `{1,2,3,4}` whenever the original multiplicity is positive. Each lowest-scale band has parameter-bounded pattern data; including the choice of lowest nonzero scale gives the global bound `r F(q,e)`.

If an isometry sends a residue line `kv` to `kw`, it extends to an isometry between `L+O(v/pi)` and `L+O(w/pi)`. Integrality and representability by `I_m` are therefore constant on every listed orbit. This bridge is now checked abstractly in `AdjoinTransport`: the map and its inverse carry the two adjoined generators into the opposite one-generator extensions, hence identify the complete extensions.

### F. Strict representation-preserving saturation

If a represented embedding is nonprimitive, its saturation quotient has nonzero `pi`-socle. Adjoining a lift of a socle line gives an integral represented index-`q` enlargement and lowers the determinant valuation by two. By Part E, one listed candidate is represented whenever any nonprimitive representation exists. Repeatedly accept any represented candidate. The process terminates after at most `floor(v(det G)/2)` steps, and absence of an accepted extension implies every representation is primitive.

The recursion, witness pullback and the fixed-drop length bound are kernel-checked in `FiniteSaturation`. `MinimumSaturationConstructor` composes this trace with the least-width compatible lift and terminal witness-to-factor map, proving axiom-free that the resulting factor is minimum. The lattice-specific successor formation and terminal constructor are Parts E and G.

### G. Primitive terminal constructor

For a primitive rank-`r` embedding in `I_(r+delta)`, the positive-scale part of a Jordan splitting has rank `d<=delta`. The unimodular part splits integrally, leaving a unimodular complement of rank

    p=delta+d<=2delta.

The positive-scale part embeds primitively in that complement. Enumerate the parameter-bounded complement residues and primitive factors at precision `2e+1`; the actual complement and factor occur in the list and primitive Gram correction lifts them to the requested precision.

The remaining large unimodular identity-isometry problem is reduced without a dimension-dependent search. Alternating binary blocks are diagonalized using one unit donor. Equal unit residues are grouped, four copies are replaced by the quaternion four-square matrix, and only a diagonal residual of dimension at most `3q^(2e+1)` remains. Every residual coefficient is a norm in the identity lattice and hence a square modulo `2O`. Relative-defect domination gives all BONG alpha and prefix thresholds equal to those of the identity lattice. Rational Witt cancellation followed by Beli's integral isometry theorem identifies the residual with the identity lattice of the same rank. A parameter-bounded residue search and primitive lifting then construct its isometry.

### H. Fixed precision and pullback

Let `lambda_0` be the largest elementary-divisor valuation of the selected nonzero lift, put `kappa=2e+1`, and let `P=max(L,kappa)`. Every integral intermediate lattice lies between the initial lattice and its dual; hence every current inverse denominator and every Smith exponent of the inclusion is at most `lambda_0`. The reconstruction-only budget was

    M=max(P,lambda_0+kappa),
    K_rec=M+2lambda_0.

The complete constructor also charges the terminal full-precision correction and the finite invariant tables. Define

    T(P)=kappa       if P=kappa,
         P+kappa     if P>kappa,

    B=max(kappa+e,2e+3),
    J=max(K_rec,T(P),B).

Store the chosen initial lift and the inclusion matrix at precision `J`. At every step form a certified arbitrary-rank modular Smith decomposition and use the first `K_rec` digits to recover the current Gram modulo `pi^M` from the original Gram. After the unit factors are removed, the diagonal equation is `G0_ij=pi^(h_i+h_j)G_ij`; exact entrywise recovery and its finite-precision version are checked in `DiagonalGramRecovery`. Entrywise division loses at most `2lambda_0` digits, while approximation of the inclusion loses at most one inverse-denominator block. Terminal and invariant computations form their additional digits on stable representatives, so they do not pay the Smith loss again. `PrecisionBudget` checks the reconstruction inequalities; the finite-jet audit proves the Smith recursion and the outer maximum above.

Since `lambda_0<=L-1`, the audit proves

    J <= 3L+2e-2.

Thus a certified jet modulo `pi^(3L+2e)` suffices for the entire chain with two digits of slack. Only the first `L` digits of the lift are prescribed by the finite input. The algorithm chooses honest higher digits and computes that chosen lift inside this finite jet; stabilization proves that nonambiguous choices with the same prescribed residue are integrally isometric. No hidden canonical local-field digits are assumed.

At the terminal state multiply the factor by the recorded inclusion, restore zero rows, and undo the original finite congruence. Reduction modulo `pi^L` gives the requested factor of `A`.

### I. Complexity and minimality

The compatible-lift state count and terminal searches depend only on `q,e` and `delta<=3`. The orbit list has size at most `r F(q,e)`. There are at most `O(rL)` accepted enlargements, each testing that parameter-multiplied linear-size list with one direct Beli representation test per candidate. Arithmetic uses fixed precision `J=O(L+e)` in the finite-chain application. Matrix operations, output formation and verification are polynomial in `N,L,H` and output size. The constructed width is minimum by Part D and the checked `MinimumSaturationConstructor` composition theorem.

## 3. External theorem hypotheses discharged

The proof uses the following external results only at their stated hypotheses.

| External result | Required hypotheses | Where they are supplied |
|---|---|---|
| An--Kim--Liu--Luo finite-chain range | finite commutative chain ring of characteristic `2^s`, `s>1`; symmetric input; diagonal entries square modulo `2R` | These are exactly the theorem input. The nonzero elementary-divisor count is the `r` formed by finite symmetric elimination. |
| Rational quadratic-space classification and Witt cancellation | nonsingular quadratic spaces over a nonarchimedean local field of characteristic different from two | `F` is the supplied finite extension of `Q_2`; every retained lift and every terminal complement is nonsingular over `F`. |
| Beli integral isometry theorem | integral lattices over a dyadic local field; good BONGs; equal rational space, valuation and alpha data; prefix-defect and exceptional-prefix conditions | Part B constructs a good BONG from the intrinsic norm profile. The complete signature supplies rational invariants and the first defect coset; adjacent pairs supply all later prefixes. `BongAlternation` verifies the numerical bound suppressing the exceptional condition. |
| Beli integral representation theorem | source and target good BONGs with the theorem's endpoint conventions; conditions (i)--(iv) | The source BONG is Part B. The identity target has valuations zero and alpha invariant `e`. The decision manuscript retains the exact omitted endpoint invariants and the `i=r+1` prefix case. Condition (iv) has an impossible antecedent after substitution. |
| Strict Hensel lifting | error valuation strictly greater than twice the derivative valuation | The finite Hilbert-symbol search uses precision `2e+3`; a primitive coordinate has derivative valuation at most `e+1`, and `2e+3>2(e+1)`. Primitive Gram correction starts beyond `2e` and doubles the excess. |

No external theorem is invoked over the finite quotient by cancelling two. All
uses of division by two occur in the characteristic-zero DVR after the error is
known to be divisible by `2`; finite output is obtained only by final reduction.

## 4. Effective arithmetic contract and operation count

The supplied presentation consists of a finite residue-field model, an
unramified coefficient-ring lift, a specified Eisenstein polynomial, the
uniformizer and the quotient length `L`. It provides the following deterministic
operations at precision `j`: addition, multiplication, equality, unit inversion,
truncated valuation, exact division by a promised power of `pi`, and monic
polynomial reduction. Their bit costs are polynomial in `H+j`; for fixed `q,e`
the extension degree is fixed. More precisely, the arithmetic contract supplies
an absolute exponent `c` and a computable coefficient `h(q,e)` such that every
primitive costs at most `h(q,e)(H+j)^c` bit operations. A monic integer-polynomial
presentation with schoolbook multiplication/reduction, finite residue-field
inversion and digitwise exact uniformizer division satisfies this contract. This
is the reason the polynomial exponent below is independent of `q,e`.

With these operations formed, the algorithm has the following charged costs.

1. Finite symmetric Jordan elimination and every certified modular Smith decomposition use
   polynomially many row/column operations in `N` or `r` at precision at most
   `J=O(L+e)`. The algorithms form and store every basis matrix `Q`, its inverse
   modulo the required precision, and the unit Smith factors `U,V`. Pivot
   valuations and exact divisions are verified before use. The arbitrary-rank
   recursion selects a least-valued entry, clears its row and column with explicit
   quotient witnesses, and recurses on a residual whose pivot valuations cannot
   decrease.
2. Unit squareclasses, relative defects and Hilbert symbols are precomputed from
   sets of size `q^(O(e))`. These are the only exhaustive local-field tables.
   Their size belongs to `g(q,e)`, never to the polynomial exponent in `N,L,H`.
3. Good-BONG formation uses at most one graph transfer per original unary or
   binary block, followed by `O(r^2)` defect and Hilbert-symbol lookups.
4. At one ambiguous scale the dynamic program retains at most
   `C_0=1+2(e+1)^2|S|^2` states and tests at most `q^(3(2e+1))` transitions per
   state and block. There are only `2e` ambiguous scales, so the complete lift
   list has parameter-bounded cardinality.
5. Saturation performs at most `floor(v(det G_0)/2)<=r(L-1)/2` accepted steps.
   Each round tests at most `rF(q,e)` residue representatives. Every candidate
   uses one integrality check from the pairings modulo `pi^2`, one inclusion
   update at precision `J`, one Smith recovery, and one direct representation
   test; it does not rebuild the compatible-lift dynamic program. Rational
   complement tests have dimension at most three initially and one in the
   prefix conditions. Determinants and Hasse invariants may be updated
   incrementally or recomputed by a polynomial cubic routine.
6. In the primitive terminal stage, the positive-scale rank is at most three,
   the complement rank at most six, and the large unimodular residual search has
   dimension at most `3q^(2e+1)`. All terminal enumerations therefore belong to
   `g(q,e)`. Each successful primitive or square correction doubles its excess
   precision, so lifting to output precision uses `O(log L)` correction rounds
   with the explicit reserve `T(P)` included before the Smith-denominator loss in
   `J=O(L+e)`.
7. The returned factor has at most `r+3<=N+3` columns. Forming, pulling back and
   directly checking its Gram matrix is polynomial in the encoded output size.

Thus the polynomial exponent is uniform in `N,L,H`; every nonuniform local
enumeration is isolated in the computable multiplier `g(q,e)`.

### Complete-table corollary

Let `n=|R|` and supply the complete operation tables of `R`. The companion
construction forms the certified jet and local invariant tables in

    O(n^13 poly(log n))

bit operations under a coarse absolute bound. Substitution into the present
algorithm gives a total bound

    O(n^13 poly(log n))
      + g(q,e) poly(N,L,log n,output size).

This removes the presentation oracle in the complete-table model. It does not
make `g(q,e)` polynomial when the numerical parameters grow, and it does not
claim polynomial time in an unspecified shorter encoding.

## 5. Exceptional dyadic and boundary cases

- If `r=0`, congruence reduction proves that the input is zero and the empty
  factor is returned before `lambda_0` or a nonsingular lift is formed.
- Rank-one and `m=1` use only rational compatibility, nonnegative final
  valuation and the displayed endpoint-free Beli conditions. Empty products
  are one.
- An improper unimodular component has positive norm exponent and therefore
  even rank; its BONG valuation pattern is exactly `u,-u,...`. Odd-rank
  components necessarily have `u=0`.
- Ramification is arbitrary. The only stability threshold is `2e+1`, so the
  unramified and highly ramified cases enter the same argument.
- Zero positive-scale rank, zero complement rank and zero terminal residual are
  represented by the corresponding empty matrices; no dummy unit pivot is
  introduced.
- The squareclass of one has infinite relative defect. The formal defect
  interface represents this by an actual infinity constructor, so no finite cap
  is silently used in the signature proof.
- A residue multiplicity of four is already terminal. The legal compression
  trace acts only when at least five exceptional copies and one background copy
  are present.
- Normalized Hadamard rotations are excluded because their even order is a
  nonunit. The six-copy reflection is different: its only denominator is three,
  a unit in every dyadic integer ring.

## 6. Formal and review boundary

Kernel-checked interfaces now cover exact Gram correction, finite precision schedules, extended defect-threshold products and cosets, alternating-invariant arithmetic, the concrete integral six-copy matrix identity and its residue action, legal multiplicity compression, conditional one-generator extension transport from supplied decompositions, strict saturation with a two-unit drop, exact diagonal Smith recovery, fixed precision arithmetic, protected reduction composition and minimum-width transfer. The integrated audit closes arbitrary-rank Smith formation and the global jet accounting at written algorithmic level. It does not turn them into one kernel-checked declaration, and it does not formalize local fields, Beli's theorems, distant-scale graph matrices or the bounded terminal searches.

The earlier decision revision received a favorable scoped B review. E independently reviewed the combined good-BONG, Beli-specialization, finite-table, typed-representative, orbit, terminal and precision chain favorably; the exact scope is recorded in [`peer_review/csp0019_complete_minimum_factor.md`](../../peer_review/csp0019_complete_minimum_factor.md). F independently identified the dyadic obstruction to normalized Hadamard shortcuts, which is incorporated as a theorem boundary. These records establish written-proof scrutiny, not full formal verification, priority or canonical certification.

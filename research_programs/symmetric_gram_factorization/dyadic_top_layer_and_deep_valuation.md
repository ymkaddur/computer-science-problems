# Exact dyadic top-layer defects and a deep-valuation classification by rational invariants

9 December 2026. **Provisional mathematical proof.** Independent review, full priority assessment and formal verification pending. This is a continuation of *Exact Gram column defects modulo four and for unimodular dyadic matrices*. The present results cover arbitrary singular matrices supported on the last nonzero ideal of Z/2^s Z, and a substantially larger class with sufficiently deep elementary divisors. They do not classify every matrix over every finite chain ring.

## 1. Two exact results and the protected contract

Let R_s=Z/2^s Z, s>=2. For a symmetric n by n matrix A over R_s let nu_s(A) be the least m>=0 for which A=B B^T with B in R_s^(n by m). Zero matrices have minimum zero. The equality includes the diagonal. The cost is the number of columns, not just rational rank or the rank of the binary reduction.

**Theorem 1 (complete top-layer formula).** Suppose A=2^(s-1) C for a symmetric binary matrix C. Put r=rank_F2 C. For r=0 the minimum is zero. For r>0 put v=s-1. The minimum is as follows.

| Binary form C | v even | v odd |
|---|---|---|
| Nonalternating | r | r if r is even, r+1 if r is odd |
| Alternating | r if r=0 mod 8, r+1 otherwise | r if r=0 mod 8; r+1 if r=6 mod 8; r+2 if r=2 or 4 mod 8 |

Every alternating C has even rank. The entries are exact for every s>=2, not asymptotic bounds. A minimum factor is constructible by binary elimination and elementary arithmetic modulo 2^s, in polynomial bit time in n,s. In the top layer even very large valuations do not remove the rank-mod-eight obstructions.

**Theorem 2 (deep-valuation classification).** There is an effectively computable absolute integer c>=1 with the following property. For every s and every A whose nonzero elementary-divisor valuations are all at least 2c, its exact minimum Gram count is determined by a finite-state dynamic program on the determinant squareclass and Hasse invariant of compatible dyadic lifts. The number of states is at most sixteen. The algorithm tests the four candidate counts r,...,r+3, where r is the number of nonzero elementary-divisor coordinates of A. It constructs a minimum factor in deterministic polynomial bit time in n,s after an absolute, explicitly described finite template computation. A zero matrix needs no templates.

The rational-invariant test is necessary without the depth hypothesis. The depth hypothesis is used only for sufficiency: it clears all denominators in a rational realizing factor. This is an effective uniform deep-ideal theorem, not an asserted small numerical value of c. We give both the theoretical computability and an input-specific sufficient denominator certificate. We do not hide template discovery as a free lookup, or assert a practically small constant. The template computation is part of the stated algorithm; no execution benchmark is reported.

The problem and the bound r<=nu<=r+3 are from An–Kim–Liu–Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1, Theorem 4.10. Their feasibility condition is automatic in R_s since the residue ring modulo 2 is F2. We use their bound in Theorem 2. Theorem 1 also has its own explicit sharper upper constructions.

## 2. Rational invariants forced by a finite Gram factor

A binary congruence can reduce C in Theorem 1 to a nonsingular r by r block plus zero coordinates. Lift the congruence matrix to an invertible matrix over R_s. Multiplication by 2^(s-1) makes its binary congruence exact at the required ring precision. Discarding zero coordinates preserves the minimum: a factor restricts to the nonzero block, and a factor there extends by zero rows and inverse congruence. Hence assume C nonsingular of order r.

If A has a factor with m columns, lift its entries to integers and write G=B B^T as an integer matrix. Since G is congruent to 2^v C modulo 2^(v+1),

    D=2^(-v) G

is an integral symmetric matrix with reduction C and odd determinant. Its rank over Q_2 is r, and the Gram factor exhibits the nonsingular quadratic form 2^v D as an orthogonal subspace of I_m over Q_2. In particular m>=r. For m=r the determinant of 2^v D must be a square; for m=r+1 there is a nonsingular one-dimensional orthogonal complement. We use the determinant class itself, not the signed discriminant.

Recall the classical local-field invariants. For a nonsingular form diagonalized as <a_1,...,a_d>, write det for the product of the a_i modulo squares, and h for the Hasse invariant, the product over i<j of Hilbert symbols (a_i,a_j)_2. Both are isometry invariants. For orthogonal sums,

    det(F+G)=det(F) det(G),
    h(F+G)=h(F) h(G) (det(F),det(G))_2.                       (1)

For an odd unit u in Z_2 define epsilon(u)=(u-1)/2 mod 2 and omega(u)=(u^2-1)/8 mod 2. The standard formula is

    (2^a u,2^b w)_2=(-1)^(epsilon(u)epsilon(w)+a omega(w)+b omega(u)).

The exponents may be reduced modulo two. A unit is a square in Q_2 exactly when it is 1 modulo eight, and an arbitrary nonzero element is a square iff its valuation is even and its odd unit part is 1 modulo eight. Rank, determinant class and Hasse invariant classify nonsingular forms over Q_2. These are classical results (Serre, *A Course in Arithmetic*, Ch. III and Ch. IV, Section 2, Theorem 7), not new mathematical discoveries.

## 3. Exact obstructions for even unimodular lifts

When C is alternating, D has even diagonal. Split D orthogonally over Z_2 into nonsingular even planes. Indeed choose a unit off-diagonal entry (one exists in a nonsingular even matrix), split its two-coordinate block, and use its unimodular inverse for Schur-complement elimination. The complementary block is still even, since every vector of the original lattice has even norm. Induct. After unit rescaling the two-coordinate Gram matrix has the form

    [[2u,1],[1,2w]],     u,w in Z_2.

Its determinant is 4uw-1, of squareclass -1 if uw is even and 3 if uw is odd. In the former case the negative determinant is a square, so the rational plane is hyperbolic, also after scaling by 2^v. Its Hasse invariant is 1 (it is isometric to <1,-1>). In the latter case u,w are odd. Diagonalization gives coefficients 2u and (4uw-1)/(2u); their squareclasses are 2u and 3/(2u). After multiplying by 2^v their product class is 3. The Hasse invariant is -1 when v is even and +1 when v is odd. To verify this directly use (a,a)=(a,-1): the symbol for the two coefficients is (2^(v+1)u,-3)_2, since their product class is 3 and inversion preserves squareclass. As -3 is 5 modulo eight, the displayed Hilbert formula gives (-1)^(v+1).

Put t=r/2 and let j be the number of planes of determinant class 3. Let e=v mod 2. All plane determinants are odd units congruent to 3 modulo four, so the Hilbert symbol between any two of their determinant classes is -1. By (1), the form F=2^v D has

    d=det(F)=(-1)^t (-3)^j  modulo squares,
    h(F)=(-1)^(t(t-1)/2+j(1-e)).                             (2)

If m=r, F must be isometric to I_r. The determinant condition d=1 requires t and j both even: in the four odd unit squareclasses, -1 and -3 are independent classes. Then h(F)=(-1)^(t/2), so t is divisible by four. Thus r must be divisible by eight, for either parity of v.

If m=r+1, the determinant of the complementary line must have squareclass d^(-1)=d. Its Hasse invariant is 1. The Hasse invariant of the full sum is therefore h(F)(d,d)_2=h(F)(d,-1)_2. Since d is congruent to (-1)^t modulo four, (d,-1)_2=(-1)^t. When v is odd the full invariant is (-1)^(t(t+1)/2), independent of j. Thus m=r+1 is possible only if t=0 or 3 modulo four, i.e. r=0 or 6 modulo eight. For even v we need no additional lower bound because the upper bound will be r+1. This proves all alternating-case lower bounds in Theorem 1.

When C is nonalternating and v is odd, m=r is impossible for odd r, since the determinant valuation of 2^v D is vr, an odd integer. In the other nonalternating cases the general lower bound m>=r suffices.

This proof works for arbitrary integer lifts of any factor. It does NOT assume that B/2^(v/2) is integral, or choose an arbitrary lift of C and infer that every factor must realize that particular lift. The plane-invariant argument ranges over every permitted nonsingular lift D.

## 4. Minimum factors attaining every bound

Binary linear algebra supplies the familiar congruence descriptions: a nonsingular alternating form is a direct sum of hyperbolic pairs H=[[0,1],[1,0]], and a nonsingular nonalternating form has an orthonormal basis. For completeness, odd vectors split off unit lines; any remaining alternating pair alongside an odd line can be replaced by three orthonormal vectors, using e+f,e+g,e+f+g for an odd line e and symplectic pair f,g. This produces the latter basis by elementary steps.

### 4.1 Even valuation

Write v=2k. Since v=s-1 and s>=2, in this case k>=1. For a nonalternating C its binary Gram factor of r columns multiplied by 2^k gives the desired factor, because the required residual equality is modulo two. For alternating C the standard binary embedding in I_(r+1) is obtained from the even-weight subspace of F2^(r+1): r+1 is odd, the subspace is nonsingular alternating of dimension r, and a symplectic basis maps the given C to it. Scaling again gives r+1 columns.

If r is divisible by eight, use eight-row blocks, each corresponding to four hyperbolic pairs. There is a direct construction over Z_2. Choose z with z^2=-7 in Z_2; the odd unit -7 is 1 modulo eight, so such z is obtained by elementary square-root lifting. The four-square identity applied to (z,1,1,2) supplies a four by four quaternion multiplication matrix M with M M^T=-I_4. For example for any (a,b,c,d), the rows

    (a,b,c,d), (-b,a,-d,c), (-c,d,a,-b), (-d,-c,b,a)

have common squared norm a^2+b^2+c^2+d^2 and pairwise dot products zero. Thus the eight by eight matrix

    P = [[I_4, M],
         [I_4,-M]]

has Gram [[0,2I_4],[2I_4,0]]. Multiply its last four rows by 2^(v-1). The resulting Gram is exactly 2^v times four hyperbolic pairs (after reordering). Use as many independent eight-coordinate blocks as needed. Only precision modulo 2^s is required; the odd square root is lifted bitwise, so no search over factors occurs. This construction works for any v>=1 and any prescribed precision, not just the top layer.

### 4.2 Odd valuation: reduction to the already exact mod-four lifting criterion

Write v=2k+1. It is enough to form a minimum factor of 2C modulo four and multiply it by 2^k. For clarity we give the required binary construction from the earlier mod-four kernel lifting lemma; it avoids invoking any unproved formula for the new top-layer problem.

For A'=2C modulo four, its polar form modulo two is zero and its enhancement is x -> 2 C(x,x) modulo four. A binary linear map f into F2^m can be lifted to a Gram factor of A' iff its weight modulo four equals this enhancement and C vanishes on ker f times ker f. Necessity follows by reduction and evaluating pairs of kernel vectors. Sufficiency follows because for its binary row matrix X the error E=(A'-XX^T)/2 mod 2 is alternating and vanishes on ker X^T times itself. The equation XY^T+YX^T=E is then solvable by binary elimination: in a basis in which X has independent top rows and zero bottom rows, precisely the bottom-right alternating block is required to vanish. X+2Y gives the factor.

For nonalternating C, choose a maximum totally bilinear-isotropic subspace K of dimension floor(r/2) (pair disjoint orthonormal coordinates). The quotient has dimension q=ceil(r/2); its enhancement divided by two is a nonzero binary functional, since the original diagonal functional is nonzero and vanishes on K. Use the q-dimensional subspace on 2q coordinates generated by disjoint pairs of ones. Its dot product is identically zero, and its weight divided by two modulo two is also a nonzero functional. An isomorphism of these linear-functional spaces composed with the quotient gives f. The lifted factor uses 2q columns, r or r+1 as required.

For alternating C, let K be a symplectic Lagrangian of dimension r/2. Embed V/K in a doubly-even self-orthogonal binary code of dimension r/2, in the following explicit lengths. Each block of eight coordinates has four independent generators

    11110000, 11001100, 10101010, 11111111.

They have weight divisible by four and pairwise even dot product, so all their combinations do as well. After using floor(r/8) such blocks, use nothing for a remainder r=0 modulo eight; for remainder two use the weight-four generator in length four; for remainder four use 111100 and 110011 in length six; for remainder six use 1111000, 1100110, 1010101 in length seven. The generators in each list are independent and doubly even with pairwise even overlap. These lengths are exactly r, r+2, r+2, r+1 respectively after including the eight-coordinate blocks. Apply the lifting lemma and scale by 2^k. All computations are binary elimination, explicit vector construction and at most s-bit arithmetic. Thus every lower bound from Sections 2–3 is attained, proving Theorem 1.

## 5. Exact small-block formation and compatible rational lifts

We now prove Theorem 2. Given any nonzero symmetric matrix over R_s, construct an invertible congruence reducing it to nonzero blocks 2^(v_i) U_i plus a zero block, where U_i is either an odd scalar or a two by two unimodular matrix with even diagonal and odd off-diagonal, taken modulo 2^(s-v_i). No exhaustive congruence search is needed. In the current symmetric residual choose the least valuation v of a nonzero entry; divide all entries by 2^v to work modulo 2^(s-v). If a unit diagonal exists split that line by congruence, using its inverse. Otherwise split a two by two principal block at a unit off-diagonal, whose determinant is a unit. Eliminate its cross terms by its inverse. These are invertible block triangular congruences over the smaller ring; lifting them gives invertible congruences over R_s. Repeat on the residual. The valuations are nondecreasing. All pivot and inverse calculations are polynomial-bit modular operations. Let r be the total number of nonzero block coordinates; the zero block can be discarded as in Section 2.

For each i, put k_i=s-v_i>=1. Let U_i^* range over the symmetric one- or two-dimensional matrices with entries in {0,...,7}, satisfying U_i^* congruent to U_i modulo 2^min(k_i,3), and retaining the stated scalar/plane parity type. This is a finite list of absolute bounded size for each block (at most 64 choices for an even plane). Every such U_i^* is unimodular. When k_i>=3 there is a unique representative, and when k_i<3 the extra bits are exactly the allowed lift choices at this precision.

**Lemma 3 (unimodular congruence lifting).** If unimodular symmetric matrices S,T over Z_2 satisfy P T P^T=S modulo eight for a binary-invertible matrix P, then P can be lifted, preserving its binary reduction, to a matrix giving equality at any specified higher modulus, and to an exact isometry over Z_2. Each finite lifting step is polynomial-bit linear algebra.

Proof. Suppose equality holds modulo 2^l, l>=3. Choose binary Y so that Y T P^T modulo two is diagonal with the diagonal of (S-P T P^T)/2^l. This is possible since T P^T is invertible modulo two. Replace P by P+2^(l-1)Y. Its quadratic error is divisible by 2^(2l-2), hence zero at level l+1. Its first-order correction is zero modulo 2^l, and has exactly the desired diagonal at level l+1. The remaining error divided by 2^l is alternating modulo two. Choose binary Z so that Z T P^T plus its transpose is this alternating error (choose one triangle), and add 2^l Z. This completes the step. The corrections tend to zero in the 2-adic metric, so the sequence converges to an exact isometry and remains binary-invertible. For finite precision only the needed steps are performed. QED.

Consequently any actual unimodular lift of U_i is congruent over Z_2 to one of the U_i^* above; if k_i>=3 this uses Lemma 3 starting at I, and for k_i<3 choose its actual extra bits. Conversely every allowed U_i^* has a congruence realization of the original U_i modulo 2^k_i: take I when k_i<=3, and apply Lemma 3 for higher precision. This is a constructive congruence, not simply equality of their rational invariants.

Suppose the original nonzero block matrix has a Gram factor with m columns. Its integer Gram lift has off-diagonal entries between the chosen blocks divisible by 2^s. We can split off the diagonal blocks in the same order over Z_2. Inverting a pivot 2^v T with T unimodular has denominator 2^v; its cross terms are divisible by 2^s, so the eliminating congruence is integral and invertible. The Schur correction is divisible by 2^(2s-v), hence by 2^s. Thus each subsequent block retains its supplied congruence modulo 2^s. In particular the full r by r Gram lift is nonsingular over Q_2 and is congruent there to a direct sum

    F=orthogonal sum_i 2^(v_i mod 2) U_i^*.                  (3)

Here the even parts of the valuations were removed by rational square rescalings, not by an assertion about the original integral row span. This proves that every actual finite factor supplies an allowed choice of the U_i^* for which (3) embeds isometrically into I_m over Q_2. The argument works even at low valuations.

## 6. Sixteen-state decision and exact rational complements

For each block choice in (3), compute the determinant squareclass d and Hasse invariant h by diagonalization of its one or two dimensional rational matrix and the Hilbert formula. The eight squareclasses of Q_2 have representatives

    1,3,5,7,2,6,10,14.

Starting from (1,+1) for the empty sum, process the blocks sequentially, recording possible (d,h) pairs. The update on adding (d',h') is exactly (d d', h h' (d,d')_2). There are at most sixteen states at every stage; keep a predecessor choice for each reachable state. The total dimension r is fixed and need not be a further state. There is no exponential enumeration of the extra-bit choices. All compatible lifts are represented precisely at the level of rational isometry by this DP, using Lemma 3 and the classical classification.

For m=r+delta, 0<=delta<=3, check each reachable state against each possible rational complement of dimension delta. The latter is represented by a diagonal list of delta of the eight squareclass representatives, including the empty list when delta=0. There are at most 8^3 lists for a fixed delta. A match means their orthogonal sum has determinant squareclass 1 and Hasse invariant +1, exactly those of I_m; dimensions already agree. By local-field classification this is equivalent to the required rational embedding. Its necessity for every actual finite Gram factor was proved above.

For arbitrary A this finite-state test is a rational lower bound on nu_s(A), and it yields exact incompatible-invariant certificates for rejected counts. It is NOT in general sufficient at low valuation. For example the alternating binary reduction of H of order two prevents a two-column integral factor at valuation zero even when its rational embedding could otherwise be repaired by adding suitable dimensions; more directly, for the four hyperbolic pairs H^4 the rational form is I_8 over Q_2 (use the explicit P of Section 4 and divide one row half by two), but its binary alternating nonsingular Gram cannot equal X X^T for invertible binary X. Thus m=8 passes the rational test for the unscaled H^4 yet fails the actual finite-ring contract. This is the reason for the next denominator step.

## 7. Uniform bounded-denominator formation for all deeply scaled blocks

We show that every rationally compatible choice in Section 6 has an actual factor once the valuations are deep enough, by reducing all large dimensions to finitely many small templates. We use the classical fact that every nonzero element of Q_2 is a sum of four squares. Here is a constructive proof in the form needed. Write the element as 2^(2j+e)u with u a unit and e in {0,1}. For e=0 choose the fixed other three integer coordinates with squared sum 0,2,4,6 according as u is 1,3,5,7 modulo eight; for e=1 choose sum 1 or 5 according as 2u is 2 or 6 modulo eight. These are all sums of three integer squares with the stated small values. The remaining odd square is a unit congruent to 1 modulo eight, so lift its root bit by bit. Multiplying all four coordinates by 2^j gives the result even if j is negative. The four-square matrix of Section 4 has Gram equal to the element times I_4 and is nonsingular.

Each chosen block T_i=2^(v_i mod 2) U_i^* belongs to a FIXED finite alphabet of rational matrices of order one or two. Diagonalize it over Q and normalize each nonzero diagonal entry to one of the eight squareclass representatives over Q_2. The changes of basis, including square-root rescalings, and their inverses can be chosen with uniformly bounded denominators in Z_2: the alphabet is finite, and diagonalization uses fixed rational nonzero pivots, followed by square roots of units congruent to one modulo eight and known powers of two. This normalization can be computed to any required finite precision by rational arithmetic and bitwise square-root lifting. Let c_1 be a computable bound on the number of powers of two in any denominator of the change of basis used to turn the normalized diagonal factor back into T_i.

Permute the resulting diagonal coordinates into groups of four identical representatives. Each group has a square Gram factor into four coordinates of I_4 by the four-square identity above. For our chosen positive integer representatives, the displayed construction uses only integral 2-adic coordinates. Retain the at most three unused coordinates of each of the eight classes. There are at most 24 residual coordinates, independently of r, the number of valuation levels and their gaps. This grouping occurs AFTER rational normalization; each output row later recovers its own original power of two and block change of basis. We are not claiming an integral congruence between blocks of different valuations.

The residual diagonal form R together with the selected complement diagonal form C_delta is isometric over Q_2 to I_(dim R+delta): the removed groups are each isometric to I_4, so their determinant and Hasse contributions are neutral in (1). Thus all residual isometry instances are from a finite alphabet of size at most 4^8 choices of residual counts times the bounded complement lists; their dimension is at most 27. In the zero-dimensional case there is nothing to factor.

Here is a precise way of computing and certifying a uniform denominator bound for these instances. For each finite residual-plus-complement diagonal matrix H having the required determinant and Hasse invariants, the classical classification gives an invertible matrix Q over Q_2 with Q Q^T=H. Approximate Q by an invertible dyadic rational matrix P, close enough that

    S=P^(-1) H P^(-T) lies in I+8 M_d(Z_2).

Such a P exists by density of dyadic rationals and continuity of inversion. Its condition is an EXACT rational test on entry valuations, not a floating-point tolerance. To compute a witness, one may enumerate dyadic rational matrices in increasing bounds on numerator and denominator bit lengths, accepting the first with this test. Termination follows from existence for each of the known compatible instances. A simpler constructive local-field isometry algorithm may replace this search, but is not assumed for the proof. Once P is found, Lemma 3 with T=I constructs an integral unimodular factor V of S, to any finite precision or exactly over Z_2. Therefore P V is a rational factor of H, with denominator powers bounded by those of P. The complement rows can be discarded. Take c_2 to be the maximum of these explicitly certified bounds over the finite compatible template list (or zero if a list is empty). The template computation terminates and is independent of every input n,s; it is an absolute constant of the theoretical algorithm. It can be extremely large. We explicitly charge it and do not claim that it has been run, that its bound is numerically small, or that it is preferable to a direct algorithm on small instances. For an input-specific sufficient test, one may instead form only the actual residual witness P for the chosen state and compare its verified denominator bound with the actual valuations. This does not certify rejection of smaller valuations.

Set c=max(1,c_1+c_2), increasing either constant if necessary to cover the fixed precision conversions. Undo the diagonal normalizations on every original small block, reassemble the grouped/residual rows in their original order, and multiply the rows of block i by 2^floor(v_i/2). If every nonzero v_i>=2c, all resulting row entries are in Z_2. The Gram is exactly the direct sum of 2^v_i U_i^*. Congruence by the integral finite-precision matrices in Lemma 3 gives the prescribed blocks modulo 2^s, and reversing the input congruence and appending any discarded zero rows gives a factor for the original A. The number of columns is exactly r+delta. This proves sufficiency under the stated depth condition.

For finite output, construct the template factors with enough bits to cover the at-most-c denominator powers in the fixed normalizations (precision s plus an absolute constant suffices), then clear the denominators by the actual row scalings and reduce modulo 2^s. All unit square roots, modular inverse computations, lifting steps, matrix products, row scaling and output use polynomial bit work in n,s once the fixed certificates are available. The dense factor output has O(n(r+3)) entries and is explicitly charged. The selection DP uses O(r) bounded-size updates with backtracking. The fixed template search is a fully charged but potentially enormous absolute constant, not an experimentally observed speedup. The depth threshold itself is computable by the stated terminating fixed computation, not a uniform small explicit threshold inferred from rational rank alone.

Since the known r+3 upper bound guarantees at least one passing candidate, choosing the least passing candidate gives the exact minimum throughout this deep-valuation class. This concludes Theorem 2.

## 8. Scope, scientific relationships and review

The first theorem is an explicit complete classification of the last ideal for every modulus 2^s, including singular matrices, with polynomial-bit factor formation and no finite template discovery. The second theorem is a different uniform mechanism: compatible rational lift formation is independent of valuation magnitudes, and the large-dimensional embedding computation reduces to at most 24 residual diagonal coordinates plus at most three complement coordinates. All shallow valuation obstructions remain possible, as the H^4 example demonstrates. The finite constant in the second theorem is an effective existence/algorithmic result, not an assertion of a practical construction without further improvement. The general finite-chain-ring question remains open in the present work; in particular this proof does not cover arbitrary shallow singular matrices, ramification, or residue fields larger than F2.

The source of the exact open contract and four-defect range is An, Kim, Liu and Luo, arXiv:2612.11326v1, actual introduction, canonical-form theorem and Theorem 4.10/Example 4.2, inspected in the ongoing investigation. Local quadratic-form classification, the Hilbert-symbol formula, orthogonal-sum law, odd-unit square lifting and the four-square identity are established antecedents. The actual proof and theorem in Serre, *A Course in Arithmetic*, Ch. IV, Section 2.3, p. 39 (Theorem 7), and preceding isotropy/representation argument pp. 37–38 were consulted; the local symbol formula was also checked in the published number-theory literature. The precise reduction of a finite Gram factor to all compatible rational lifts, the rank-mod-eight top-layer classification and the bounded-denominator/finite-state deep-ideal theorem are the proposed deductions. Full priority comparison with quaternary self-orthogonal embedding, dyadic integral lattice representation and O'Meara's local lattice theory remains outstanding. Do not equate classical rational form classification with the new integral sufficiency claim.

The two results reuse the earlier mod-four lift only for the explicit odd-valuation construction. The general deep theorem also reuses the unimodular lifting idea with an arbitrary unimodular target form. None of the restricted classifications constitutes a new independently certified open-problem resolution. No costly enumeration, simulation, numerical factor search, Lean invocation or p-adic solver was performed. No measured scientific acceleration is claimed.

Points requiring further verification include the finite template cost and distinction between deciding rational compatibility and constructing a denominator certificate, the lift from a finite factor, the nonunit-pivot Schur corrections, the determinant and Hasse signs in (2), and the distinction between integral and rational realization. A comprehensive comparison with the original factorization problem and the local representation literature remains necessary. The results are working proofs pending independent review and applicable formal verification.

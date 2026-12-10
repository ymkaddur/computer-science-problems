# Constructive dyadic Gram embeddings via bounded orbit saturation

9 December 2026; integrated precision correction 10 December 2026. **Mathematical constructor theorem in the supplied effective-DVR model.** Generation-3 audits corrected the finite-output primitive lift, sharpened the reconstruction budget, simplified the terminal unimodular core and checked the complete orbit-to-overlattice bridge. The later [finite-jet and constructive closure audit](certified_jet_and_constructive_closure_audit.md) adds the terminal full-precision reserve and proves a uniform finite-jet bound. Priority assessment and full local-field formalization remain pending.
This is a constructive companion to [Exact Gram-column defects over mixed-characteristic finite chain rings](finite_chain_gram_representation_criterion.md). The central theorem reduces witness construction to exact integral representation decisions while preserving the selected compatible lift and its inclusion trace. Strict descent, minimality, orbit-line extension transport and diagonal Smith recovery now have checked lightweight formal interfaces; Beli's theorem, DVR arithmetic formation and the bounded terminal searches remain external or manuscript-level mathematics.

## 1. Result and computational contract

Let O be the integer ring of a finite extension of Q_2, with uniformizer pi, residue field k of cardinality q, and e=v_pi(2). Put kappa=2e+1. Let G be an integral nonsingular symmetric Gram matrix of rank r, and m=r+delta. Suppose the corresponding O-lattice is integrally represented by the standard unimodular lattice I_m. Given an exact decision oracle for integral representation by I_m, an integral Gram factor B with BB^t=G modulo pi^P can be constructed for any prescribed precision P, by

- at most floor(v_pi(det G)/2) successful index-q enlargements;
- at most r F(q,e) candidate decision calls per enlargement round, for an explicitly bounded function F;
- a final computation in dimensions bounded solely by q,e,delta, together with polynomial-size linear algebra.

The algorithm has a polynomial exponent independent of q,e,delta and the number of valuation levels. All finite enumerations other than the oracle have parameter-bounded cardinality, times a polynomial in r, precision, and the encoding length of the effective DVR. In particular it does not enumerate q^r residue vectors, rectangular matrices of size r times m, or choices independently at every valuation level.

For a finite chain ring R=O/(pi^L), apply the construction to the actual represented compatible lift retained by the decision dynamic program, including its block-choice provenance. If the decision criterion in [the companion manuscript](finite_chain_gram_representation_criterion.md) is correct, the least accepted m is attained by the computed factor. Minimality is immediate from the decision equivalence: a factor with fewer columns would supply a represented compatible lift at that smaller count. The bound m<=r+3 from the mixed-characteristic factorization theorem makes delta at most three in the intended application. This is a linked decision-to-constructor theorem; it is not an independent certification of the BONG classification or the cited integral representation theorem.

Throughout, polynomial-bit-complexity statements presuppose the effective DVR presentation and finite-precision arithmetic specified in the decision manuscript. We count precision in uniformizer digits, with the corresponding bit cost of field operations. The parameter-bounded enumerations below are charged in the complexity analysis; no implementation benchmark is reported.

## 2. Two lifting lemmas

**Lemma 1 (quantitative stability).** Let C,C' be nonsingular integral symmetric matrices of the same size, let lambda be the largest elementary-divisor valuation of C, and suppose C' is congruent to C modulo pi^M with M>lambda+2e. They are integrally isometric by a matrix congruent to the identity modulo pi^(M-lambda-e).

Indeed put E=C'-C and U=I+(1/2) E C^{-1}. Smith form gives C^{-1} in pi^(-lambda) Mat(O). Thus U is integral and U=I modulo pi^(M-lambda-e). Direct multiplication gives
`U C U^t = C+E+(1/4) E C^{-1} E`.
The last term has valuation at least 2M-lambda-2e>M. The elementary divisors stay unchanged because U is integral invertible. Repeating doubles the precision excess above lambda+2e; the corrections approach the identity and their ordered product converges in GL_r(O), preserving the first congruence bound. The unimodular case requires only M>=kappa. For finite precision this is an effective logarithmic correction algorithm: perform exact divisions at sufficient truncated precision and stop at the requested output level.

**Lemma 2 (primitive lifting).** Let T be unimodular symmetric of rank p, let S be integral symmetric of rank d<=p, and let X in M_(d,p)(O) have row rank d modulo pi. If X T X^t=S modulo pi^kappa, it lifts to an integral solution at every precision, with the same residue row rank.

At precision k>=kappa, put E=S-XTX^t. The p by d matrix TX^t has a unit maximal minor and a left inverse L over O. Take D=(E/2)L, using the symmetric integral matrix E and exact division by two, so D T X^t=E/2 and v(D)>=k-e. Then
`(X+D)T(X+D)^t=S+DTD^t`,
and the error has valuation >=2k-2e>=k+1. The correction preserves residue row rank. For a finite step to a chosen precision J<=2k-2e, form a symmetric representative E_hat of the actual error modulo pi^J, divide E_hat by two exactly, compute L modulo pi^J from the unit minor, and form D=(E_hat/2)L at full precision J. Then both cross terms sum to E_hat modulo pi^J and the remaining quadratic error has valuation at least min(J,2k-2e). Merely choosing an arbitrary entrywise lift of D at precision J-e is insufficient because it can destroy the transpose-paired cross correction. This proves the finite construction and, by convergence, the exact one. Rank zero is interpreted in the usual empty-matrix sense.

The full-precision requirement is real. Over Z_2 take k=3, T=I_2,

    X=[[1,1],[0,1]],    S=XX^t+8E_22.

The exact correction is D=[[0,0],[-4,4]]. Replacing it by the entrywise congruent residue [[0,0],[4,4]] modulo eight changes the two cross terms by off-diagonal entries of valuation three, so the corrected Gram is not right modulo sixteen. Symmetry of E_hat and full target precision in D prevent this failure.

## 3. Orbit compression for one-step integral overlattices

For a nonsingular integral lattice L, index-q superlattices inside FL are in bijection with lines in L/pi L:
`L_v=L+O(v/pi)`, for v nonzero modulo pi.
The integrality test is precisely
`B(v,L) subset pi O` and `B(v,v) in pi^2 O`.
Both tests are intrinsic to the line (changing lifts adds an element of L to v/pi). We prove a small orbit-covering list for the residue vectors under integral isometries of L. The list may contain multiple representatives of an orbit; an exact orbit classifier is not required.

Use an integral orthogonal decomposition into blocks pi^s U of dimension one or two, U unimodular. Such a decomposition follows by symmetric pivot elimination: at the smallest entry valuation choose a unit diagonal after factoring out the scale, or a binary block with off-diagonal unit and nonunit diagonals, eliminate its cross terms, and repeat. All transformations are invertible integral matrices.

### 3.1. Distant scales can be eliminated

Consider two blocks A=pi^s U, B=pi^t V with t>=s+kappa. Given an arbitrary integral matrix S mapping coordinates of A into coordinates of B, set T=-A^{-1} S^t B and
`P=[ I T ; S I ]`.
The entries of T are divisible by pi^(t-s). P is invertible modulo pi. The cross blocks of P^t diag(A,B) P vanish, and the diagonal blocks are A'=A+S^t B S and B'=B+T^t A T. After division by their original scales, the new unimodular blocks agree with the old ones modulo pi^(t-s). Lemma 1 provides separate unimodular isometries congruent to identity modulo pi, taking these new blocks back to the old ones. Thus P followed by the two correcting block maps is an exact isometry of the original lattice. Its residue action is the shear
`(x,y) -> (x,Sx+y)`.

If x is nonzero modulo pi, S can be chosen to send Sx to -y modulo pi. For a residue vector choose a nonzero component in its smallest occurring scale s, and use that one block successively against every block at scale t>=s+kappa. Each isometry leaves the donor residue component unchanged and all unrelated blocks fixed. We obtain a vector supported only on scales s,...,s+kappa-1. Scales smaller than s were already zero. No assumptions on the norm of the donor vector are required.

### 3.2. Arbitrarily many copies of one block type

At a fixed scale group blocks by dimension and normalized symmetric Gram residue modulo pi^kappa. Lemma 1, with lambda=0, identifies each member of a group with one representative by an isometry inducing the identity modulo pi. It suffices to study repeated copies of an identical block.

On six copies the matrix
`R_6=I_6-(1/3)J_6`
is orthogonal, since J_6 is the all-one matrix, J_6^2=6J_6, and the two terms in R_6^t R_6-I cancel. It is integral because 3 is a unit. Tensoring with the block identity yields an integral isometry for any identical block Gram matrix. In residue characteristic two, 1/3 reduces to 1. On a six-tuple with five entries v and one entry w, the total residue is v+w; each former v coordinate becomes w and the former w coordinate becomes v. Thus the operation exchanges multiplicities (5,1) and (1,5) exactly.

Choose a pattern w occurring at least once in a nonempty group. For every other pattern of multiplicity >=5, apply this operation repeatedly with w, reducing that multiplicity by four. The multiplicity of w never decreases. Thus after permutations the vector has one background pattern w and at most four occurrences of each other pattern. In dimension d=1 or 2 there are at most
`q^d 5^(q^d-1)`
choices for the background and the exceptional multiplicities; require their sum to be at most group size minus one. For each choice specify a fixed ordering of the exceptional patterns followed by background copies. This is a valid orbit-covering list, not just a count of abstract patterns.

The concrete integer identity `(3I-J)^t(3I-J)=9I` is checked in [SixCopyIntegralMatrix.lean](../../formalizations/Scientific/Algebra/SixCopyIntegralMatrix.lean); since three is a unit in the dyadic coefficient ring it yields `R_6^t R_6=I_6`. The residue action `(5v,1w) -> (1v,5w)` is checked abstractly in [SixCopyReflection.lean](../../formalizations/Scientific/Algebra/SixCopyReflection.lean). The repeated legal four-copy transfer and the canonical positive residual multiplicity in `{1,2,3,4}` are checked in [OrbitMultiplicity.lean](../../formalizations/Scientific/Algebra/OrbitMultiplicity.lean). Its reachability relation records the background copy and every legal reflection, rather than only an equality of counts. Only the routine tensoring of the six-by-six scalar matrix with an identical block remains at manuscript level.

### 3.3. Global size bound

There are at most tau=q^kappa+q^(3 kappa) normalized unary/binary symmetric block types at any scale, including infeasible residues harmlessly in the bound. There are at most r choices for the lowest nonzero scale, and at most kappa integer scales in its band. For each band enumerate the preceding pattern list for every nonempty group in that band and put zero outside. Discard the zero vector and those whose least occurring scale is not the selected one (the latter test is optional). Every nonzero residue vector has an isometric representative on the list. Its size is at most
`r (q^2 5^(q^2-1))^(kappa tau)`.
In particular the bound is independent of the largest scale. Constructing the actual coordinate vectors costs a further factor polynomial in r. The proof uses isometries only to guarantee coverage; it need not compute the isometries taking an unknown vector to its representative.

## 4. Representation-preserving saturation

Start with a lattice L represented by I_m. For each residue candidate in the orbit-covering list, test integrality of L_v and use the exact oracle to decide whether L_v is represented by I_m. If any candidate passes, enlarge to it, retaining the explicit inclusion L -> L_v. Its determinant valuation decreases by two because its index is q. The new lattice is integral, so determinant valuation remains nonnegative.

If a representation L -> I_m has nonprimitive image, let W be the saturation of its image in its F-span intersected with O^m. The quotient W/L is a nonzero finite torsion O-module. It has a nonzero element killed by pi. Pulling that element back to FL gives an integral index-q overlattice L_v represented by I_m. Integral representation and integrality are preserved under extension by an isometric residue vector. The checked [AdjoinTransport theorem](../../formalizations/Scientific/Algebra/AdjoinTransport.lean) makes the orbit step exact: an isometry and its inverse carry the two adjoined generators into the opposite one-generator extensions, so residue-line orbit representatives identify the complete overlattices. Therefore the list necessarily contains an acceptable candidate whenever such a nonprimitive representation exists.

The algorithm may choose any passing candidate; it maintains the existence of a representation. Stop when no candidate passes (or when determinant valuation is less than two). After at most floor(V_0/2) enlargements, where V_0 is the initial determinant valuation, we reach a lattice L_* all of whose representations in I_m are primitive. Indeed a nonprimitive representation would produce a represented index-q enlargement, and orbit-cover completeness would expose a passing representative. This proof avoids finding or tracking an ambient embedding during saturation and does not assume that successive choices maximize the final saturation index. The abstract well-founded recursion and witness pullback are formalized in [FiniteSaturation.lean](../../formalizations/Scientific/Algebra/FiniteSaturation.lean); the lattice-specific content is precisely the completeness and terminal-construction hypotheses proved here.

If L_* is primitively embedded, its residue row span W_0 has dimension r in the nonsingular m-dimensional standard bilinear space over k. The radical of the Gram reduction is W_0 intersect W_0^perp, of dimension at most m-r=delta. Accordingly a Jordan decomposition of L_* splits it as U orthogonal to S, where U is unimodular and S has only positive scales, of rank d<=delta. The assertion includes rank zero for either summand.

An embedding of U in I_m splits off integrally, since its Gram matrix is unimodular. Its orthogonal complement T is unimodular of rank p=m-r+d=delta+d<=2delta. The embedding of S in T is primitive because the original embedding of U orthogonal to S was primitive. Consequently it remains to construct a factor for U orthogonal to T and a primitive factor of S in T, with p and d bounded by the codimension parameter.

## 5. Constructing a unimodular isometry to the identity

We require an effective subroutine which, given a unimodular C of arbitrarily large dimension n, constructs P with PP^t=C at requested precision if C is isometric to I_n, and otherwise can reject. A naive search for an n by n isometry is not used.

First suppose C is isometric to I_n. If n>0 it has a unit norm. Split by symmetric pivots into unit lines and binary blocks whose reduction is alternating. To turn the latter into unit lines, use one unit donor a. For an alternating-reduction unimodular plane B choose T=(1,0) and S=-B^{-1}T^t a. The graph matrix with block rows (I,T), (S,I) gives the orthogonal blocks a'=a+S^t B S and B'=B+aT^tT. The donor remains unit modulo pi because B is alternating. The determinant of B' is a unit by the rank-one determinant formula, since the inverse of an invertible alternating two-dimensional form is alternating modulo pi and T B^{-1} T^t=0 there. The graph matrix is invertible, its determinant being a unit by the same rank-one calculation. The first diagonal entry of B' is unit, so ordinary elimination splits B' into two unit lines. Repeat, retaining the basis transformations. This also proves diagonalizability for all proper unimodular lattices, not only those known to be identity.

We now have a diagonal matrix of unit coefficients. Group them by residue modulo pi^kappa; there are at most q^kappa groups. Within a group rescale each coefficient to a common unit representative u using Lemma 1 in dimension one. If the original C is isometric to I_n, every diagonal unit, hence u, is a square modulo 2O (any sum of squares becomes a square modulo 2O). The mixed-characteristic finite-chain bound of An et al., Theorem 4.10, applied to the one by one matrix [u] over O/(pi^kappa), gives four squares for u modulo pi^kappa (pad zero coordinates when necessary). The quotient has characteristic greater than two. Find one by an enumeration of at most q^(4 kappa) tuples, a parameter-only computation. At least one coordinate is a unit because u is a unit; Lemma 2 lifts the row to arbitrary precision.

For every set of four copies of u, the standard quaternion four-square identity constructs a square matrix with Gram u I_4. Explicitly for a^2+b^2+c^2+d^2=u use rows
`(a,b,c,d), (-b,a,-d,c), (-c,d,a,-b), (-d,-c,b,a)`.
Their pairwise products vanish and their squared norms equal u. Its determinant is a unit since its Gram determinant is a unit. Therefore each group of four identical units can be replaced integrally by I_4. Keep at most three leftover units per group, for at most 3q^kappa coordinates in a diagonal residual D. Write the resulting lattice as I_(4g) orthogonal to D.

**Protected cancellation theorem.** General cancellation of integral standard summands is not being used. Every diagonal coefficient a_j retained in D is a norm in I_n, hence is a square modulo 2O and satisfies d(a_j)>=e. Also -1 is congruent to the square 1 modulo 2O, so d(-1)>=e. The domination inequality therefore gives

    d(-a_j a_(j+1))>=e

for every adjacent pair, and every good-BONG alpha invariant of D equals e, exactly as for the identity lattice. Every prefix product of the a_j also has defect at least e. On the other hand I_(4g) orthogonal to D is rationally isometric to I_n, so rational Witt cancellation gives F D isometric to F I_(rank D). Beli's integral isometry theorem now applies directly: the valuation sequences are zero, the alpha sequences are e, all prefix defects meet e, and the extra prefix-representation condition would require 2e>2e. Thus

    D is integrally isometric to I_(rank D).

This is a special square-modulo-2 cancellation result, not a general integral cancellation principle.

The residual dimension is at most 3q^kappa. Enumerate invertible square matrices modulo pi^kappa of that bounded dimension, seeking one whose Gram is D. Such a matrix exists by the preceding theorem whenever C is isometric to I_n. Lift it by Lemma 2 with identity ambient Gram. Concatenate the standard factors, undo group rescalings, quaternion replacements and the original diagonalizing basis changes. Every transformation is unit-invertible and is formed at the requested finite precision. Rank zero uses the empty matrix.

This is also a sound recognition-and-construction procedure on arbitrary unimodular input: if any stated search fails, reject; if every step succeeds the resulting matrix directly verifies the required congruence, and its residue invertibility lifts the congruence to an exact isometry. The completeness proof above applies to every isometric input. The enumeration sizes depend on q,e alone; this is a theoretical fixed-parameter bound, not a practical claim about their magnitude.

## 6. Final construction in bounded codimension

Enumerate the symmetric unimodular matrices T of rank p=delta+d modulo pi^kappa, choosing integral representatives. There are at most q^(kappa p(p+1)/2) such residues before the determinant test. The actual complement in any primitive embedding appears up to integral isometry by Lemma 1. For each candidate:

1. Run the preceding identity-isometry subroutine on U orthogonal to T. If successful, get P with PP^t=diag(U,T) at the working precision.
2. Enumerate X in M_(d,p)(O/pi^kappa) with residue row rank d and XTX^t=S modulo pi^kappa. For the complement of an actual embedding there is such an X. Lift it by Lemma 2 to the working precision.
3. The matrix diag(I_(rank U),X) P is the required r by m factor of U orthogonal to S.

The second enumeration has at most q^(kappa d p) elements. If p=0 or d=0 use the appropriate empty matrices. At least one candidate succeeds by Section 4, and all successful candidates give directly verifiable factors. Thus no new oracle for primitive embeddings or for finding isometries of large unimodular matrices is necessary.

## 7. Precision, inclusions, and finite output

We specify a fixed-precision implementation with no loss per accepted enlargement. If the selected nonzero rank is zero, return the empty factor before introducing an elementary-divisor maximum. Otherwise let L_0 be the selected initial lattice, let lambda_0 be the largest elementary-divisor valuation of its Gram matrix G_0, and let P>=kappa be the requested output precision. Every integral overlattice L occurring in the saturation satisfies

    L_0 subset L subset L_0^dual.

Since pi^(lambda_0)L_0^dual is contained in L_0, both the largest elementary-divisor valuation of L and every elementary divisor of the inclusion L_0 subset L are at most lambda_0. The earlier formula

    M=max(P,lambda_0+kappa),
    K_rec=M+2lambda_0

is the reconstruction subbudget. To account also for the full-precision terminal correction, put

    T(P)=kappa                 if P=kappa,
         P+kappa               if P>kappa,

    B=max(kappa+e,2e+3),
    J=max(K_rec,T(P),B).

The term B is shared with the decision layer: kappa+e forms normalized BONG squareclasses, and 2e+3 forms the Hilbert-symbol table. Only K_rec passes through the Smith denominators. Terminal and invariant computations form extra digits on stable representatives and therefore enter the outer maximum without another `2lambda_0` loss. Store G_0 and the inclusion matrix H expressing an initial basis in the current basis modulo pi^J. No later step lowers J.

The containment used here is explicit:

    pi^(lambda_0) L^dual subset pi^(lambda_0) L_0^dual
      subset L_0 subset L,

and, dually, `pi^(lambda_0)L subset L_0`. It bounds both the inverse denominator of every current Gram and every Smith exponent of H by the same lambda_0.

To recover the current Gram, compute a certified modular Smith decomposition

    H = U diag(pi^(h_1),...,pi^(h_r)) V,    0<=h_i<=lambda_0,

using unit-invertible U,V and explicit exact-division witnesses. From G_0=H G H^t, first form U^(-1)G_0U^(-t), divide its (i,j)-entry by pi^(h_i+h_j), and then conjugate by V^(-1). At most 2lambda_0 digits are lost, so the first K_rec digits recover the actual current Gram modulo pi^M. If a chosen finite lift H' differs from the exact conceptual inclusion H by pi^J, then H'=H(I+E) with v(E)>=J-lambda_0. Because J>=K_rec=M+2lambda_0 and the current Gram is integral, the Gram obtained from H' differs from the exact one only beyond precision M. Thus modular Smith choices do not change the recovered Gram at the required level.

The inequalities defining the reconstruction part of this fixed budget are checked in [PrecisionBudget.lean](../../formalizations/Scientific/Algebra/PrecisionBudget.lean). The checked [DiagonalGramRecovery theorem](../../formalizations/Scientific/Algebra/DiagonalGramRecovery.lean) proves both exact recovery from `G0_ij=pi^(h_i+h_j)G_ij` and the entrywise finite-precision transfer under those bounds. The later audit supplies the deterministic arbitrary-rank Smith recursion and the outer maximum with the terminal reserve. These formal checks still do not constitute one end-to-end local-field theorem.

Compute the Jordan decomposition and orbit list from this recovered Gram modulo pi^M, recording a basis matrix Q with `G_block=Q G Q^t`. Residue candidates are formed in block coordinates and mapped back to the current basis before the inclusion update. Since every current largest elementary divisor is at most lambda_0 and M>=lambda_0+kappa, Lemma 1 identifies an honest lift of the block representative with the actual block-coordinate lattice by an isometry inducing the identity modulo pi. Hence the residue orbit cover is valid. These stability isometries are used only to prove orbit coverage and decision invariance; the algorithm does not have to output them. For oracle calls and terminal construction, extend the recovered representative freely to the separate terminal precision T(P). It remains isometric to the conceptual current lattice by stability and agrees with it modulo P, so a factor modulo pi^P is directly a factor of `G_block` modulo pi^P. The corresponding current-basis factor is `Q^(-1)Y_block`. All later diagonalizations and bounded-core transformations are recorded and undone before multiplication by H. No unknown infinite isometry is silently inserted into the pullback.

For a candidate vector v, extend it to an integral basis Q, replace its first basis vector by v/pi, and test integrality using the recovered current Gram modulo pi^M. Only after the integrality test passes update the exact conceptual inclusion by

    H <- H Q^(-1) diag(pi,1,...,1)

modulo pi^J, and recompute the candidate Gram from G_0 and the new H by the same Smith procedure before invoking the representation oracle. Failed candidates do not change H. The determinant valuation still drops by two at every accepted step, so the number of steps is unchanged, but the arithmetic precision is independent of the number of steps and of v(det G_0).

In the finite-chain application, use the actual compatible block lift and predecessor trace selected by the representation criterion. At ambiguous scales retain the selected block residues; at fixed scales take honest lifts agreeing with the complete supplied residues. Choose P=max(L,kappa). Since lambda_0<=L-1, the audit proves

    J <= 3L+2e-2.

Thus a certified jet modulo pi^(3L+2e) is sufficient with two digits of slack. The bound is independent of the matrix rank and of the determinant valuation sum. After constructing the terminal factor, pull it back through H, insert the discarded zero rows and undo the original finite congruence. Reduction modulo pi^L gives a factor with exactly the selected number of columns.

Only the first L digits are prescribed by the finite input. The algorithm chooses an honest integral lift agreeing with those digits and computes that chosen lift at the larger precision J. Stabilization shows that replacing a nonambiguous block by another honest lift with the same prescribed finite residue does not change its integral isometry class. Thus the extra working digits are formed data, not unavailable information about an unknown canonical lift.

## 8. Complexity and scope

With F(q,e)=(q^2 5^(q^2-1))^(kappa(q^kappa+q^(3kappa))), the number of candidate oracle calls is at most (floor(V_0/2)+1) r F(q,e), where V_0=v(det G_0). Each call uses a rank-r integral lattice at the fixed precision J=O(L+e); it invokes the direct Beli representation test, not the compatible-lift dynamic program again. All non-oracle steps in the saturation use certified modular Smith reduction, symmetric elimination, vector formation, exact integrality tests and inclusion updates. The final enumerations are parameter-bounded in q,e,delta, and the subsequent lifting and congruence operations use polynomially many matrix operations at polynomial precision. If the representation test has cost f(q,e,delta) poly(r,precision,input size), the witness routine has cost g(q,e,delta) poly(r,precision,input size) for an explicit computable g. For the finite-ring application delta<=3 and V_0<=r(L-1), so decision followed by construction remains fixed-parameter in numerical q,e and polynomial in N,L,H and the factor output size. The number of saturation rounds may grow with rL, but their required arithmetic precision does not. The executable [reference constructor core](reference_constructor.py) implements the exact six-copy matrix, legal multiplicity trace, its earlier reconstruction budget, diagonal recovery, representative retention, strict saturation and least-width orchestration without hiding the local-field backends; it has not yet been updated into a verified implementation of the integrated global jet maximum.

Combining the two manuscripts gives the exact minimality statement under their shared hypotheses. Test m=r,r+1,r+2,r+3 in order; retain the first represented compatible lift and its provenance; apply the present constructor to produce an m-column factor. If a smaller-column factor existed, the finite-factor-to-compatible-lift equivalence would have made that smaller count pass. Thus the constructed factor has minimum column count. The abstract least-width transfer is checked in [MinimumTransfer.lean](../../formalizations/Scientific/Algebra/MinimumTransfer.lean). No uniqueness of the saturation trace or factor is required.

The argument proves a constructive transfer for every represented integral lattice and an exact decision oracle. The companion decision manuscript supplies that oracle through its BONG formation and specialization of Beli's theorem, giving the combined theorem stated separately. Independent scoped review has checked those local-field hypotheses and the present orbit/terminal construction favorably; priority and full formalization remain separate. The saturation trace need not be unique and no canonical primitive hull is claimed. The safe residual argument is essential: replacing it by unqualified cancellation of arbitrary integral standard summands would be a different, unproved theorem. All rank-zero conventions were made explicit.

## 9. Precision doubling and a sharper stability threshold

### Exact rectangular correction

Let R be a commutative ring, T a symmetric m by m matrix, and X an r by m matrix. Suppose L is an r by m matrix with L T X^t=I_r. For a symmetric r by r matrix E and t in R put F=EL and X'=X+tF. Then

    X' T X'^t = X T X^t + (2t) E + t^2 F T F^t.       (1)

Indeed F T X^t=E; transposing and using symmetry gives X T F^t=E. Expand the two factors. This proves (1) without division by two in R. In particular if t^2=0 and the target differs from X T X^t by (2t)E, the explicit X' has exactly the desired Gram matrix. This is a finite-ring lifting theorem under the stated split-surjectivity hypothesis. Lemma 2 constructs L from a unit maximal minor of T X^t.

### Precision stabilization and logarithmic iteration

Let O be a complete dyadic DVR with uniformizer pi and e=v(2). Let C and A be nonsingular integral symmetric matrices of order r, let lambda be the largest elementary-divisor valuation of C, and suppose

    A-C lies in pi^M Mat_r(O),    M > lambda+2e.

Then C and A are integrally congruent by a matrix congruent to I modulo pi. Moreover, once an exact integral factorization `C=X T X^t` has been supplied, the same correction constructs a factor for A to any prescribed finite precision. Equivalently, for an approximate factor X of A, take `C=X T X^t` and require its Gram error `A-C` to satisfy the displayed threshold. The bound involves the largest elementary divisor, not the valuation of the determinant.

Proof. The Smith decomposition over O gives C^{-1} in pi^{-lambda} Mat_r(O). Write E=A-C. The matrix I+E C^{-1} is integral and invertible, since E C^{-1} lies in pi^(M-lambda) Mat_r(O). Consequently A has the same elementary-divisor valuations as C. Set U=I+(1/2) E C^{-1}. This is integral and congruent to I modulo pi. Direct multiplication, using symmetry of C and E, gives

    U C U^t = A+(1/4) E C^{-1} E.

The remaining error has valuation at least 2M-lambda-2e. The corrected C has the same elementary divisors because U is integral invertible. Therefore the next correction has exactly the same inverse-denominator bound. With M_0=M and c=lambda+2e, after j corrections the error valuation is at least

    M_j >= c+2^j (M_0-c).

Since M_0-c>=1, the matrices U tend to the identity and their ordered product converges in GL_r(O). To obtain precision P, at most max(0,ceil(log_2(max(1,P-c)/(M_0-c)))) corrections are sufficient, rounding the positive ratio upward where needed. Equivalently stop at the least j>=0 for which c+2^j(M_0-c)>=P. If C=X T X^t, multiply X on the left by the same ordered product. This yields the factor and does not change the column count.

The primitive rectangular case has a related bound independent of lambda. If T is unimodular, X has full row rank modulo pi, and A-XTX^t is divisible by pi^M with M>2e, choose a left inverse L of T X^t over O. Apply (1) with t=pi^(M-e) and E equal to (A-XTX^t)/(2t); the latter is integral because 2t is pi^M times a unit. At every finite stage use a symmetric representative of the full Gram error at the desired next precision before dividing by two, as in Lemma 2. The residual is divisible by pi^(2M-2e). The correction preserves residue row rank, so left inverses remain available at each stage. The precision excess M-2e doubles at every step. Thus the same logarithmic iteration bound holds with c=2e.

For a finite output it suffices to do exact modular arithmetic at working precision at least P+lambda+2e+1 in the square case and P+2e+1 in the primitive case; compute the divided expressions using the stated divisibility and unit pivots or Smith data, and stop at P. Each correction is an ordinary polynomial-size matrix operation at this precision. This is a bound on correction stages, not on all binary arithmetic or on discovery of the initial approximate factor. A representation test and an orbit-cover construction still have their separate formation costs. In the saturation algorithm, repeated changes of lattice can consume precision; the largest-elementary-divisor bound does not by itself replace its global precision budget.

### Scope of the refinement

This result strengthens Lemmas 1 and 2 and the unimodular congruence-stability step of the general representation criterion. It also supplies a common algebraic interface for lifting finite Gram equations, rectangular embeddings and square congruences. It does not replace the integral classification of Beli or establish the correctness of its specialization independently. The mathematical identity is elementary. The algorithmic improvement is the use of the largest inverse-denominator exponent and the doubled excess precision, instead of a determinant-wide bound and one-digit-at-a-time lifting. Independent scrutiny of the resulting construction and its novelty remains necessary.

The checked [abstract Gram correction](../../formalizations/Scientific/Algebra/GramLifting.lean), [finite-precision inversion](../../formalizations/Scientific/Algebra/FinitePrecision.lean), [finite saturation](../../formalizations/Scientific/Algebra/FiniteSaturation.lean), [extension transport](../../formalizations/Scientific/Algebra/AdjoinTransport.lean) and [diagonal Smith recovery](../../formalizations/Scientific/Algebra/DiagonalGramRecovery.lean) certify their displayed algebraic and logical interfaces. The concrete [matrix specialization](../../formalizations/symmetric_gram_factorization/candidates/MatrixGramLifting.lean), local-field valuation iteration, Smith-form formation and full representation theorem are not covered by those checks.

## 10. References and verification status

- Constantin N. Beli, *A new approach to classification of integral quadratic forms over dyadic local fields*, arXiv:0903.3726v1, Theorem 3.1. The formulation restated in *Representations of quadratic lattices over dyadic local fields*, arXiv:1905.04552v2 (30 May 2022), pp. 3–5, gives the relative-defect domination inequality, good BONG invariants and isometry conditions. The representation theorem and endpoint conventions occur on pp. 10–11. The actual theorem pages and the invariant definitions were inspected, including rendered page images. These are established dependencies, not discoveries here.
- Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1 (7 December 2026), Theorem 4.10 and Proposition 4.4. The actual theorem and proof were inspected. Their factor bound is used only under its diagonal-square and mixed-characteristic hypotheses; the rank-one application supplies the bounded four-square search. The source explicitly uses characteristic-zero lifts and a sum-of-squares theorem; these antecedents are credited.

The proposed contributions are the band localization of residue orbits, the six-copy reflection compression, oracle-preserving saturation with bounded codimension, fixed-precision recomputation from the original inclusion trace, and explicit witness recovery with safe bounded cancellation. No claim is made of exhaustive novelty assessment. The complete written constructor has favorable scoped independent review; its lightweight transport, descent, recovery and pullback layers are Lean-checked, while the local-field classification and bounded terminal searches remain external or manuscript-level dependencies. No computation-heavy search or measured speedup is reported.

The normalized Hadamard rotations used over real or unit-normalizable coefficient domains are not an admissible replacement for the orbit argument here: their order is even and nonunit in the dyadic chain ring. The constructor uses only integral isometries proved in Sections 3 and 5, plus signed permutations and explicitly verified Gram factors.

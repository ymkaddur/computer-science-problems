# Exact Gram column defects modulo four and for unimodular dyadic matrices

9 December 2026. **Provisional mathematical proof.** Restricted results for mixed-characteristic Gram factorization. Independent review, complete priority assessment and formal verification pending.

## 1. Protected contract and results

For a symmetric n by n matrix A over R=Z/2^s Z, let nu(A) be the least m>=0 such that A=BB^T for an n by m matrix B over R, allowing the empty factor for the zero matrix. The exact equality is over R, including the diagonal and all off-diagonal entries. The objective is column count, not the free rank of a lifted lattice or the rank of the reduction alone.

We give a deterministic polynomial-bit algorithm that returns nu(A) and a minimum-column factor in each of two regimes:

1. s=2, with no restriction on A, including singular matrices.
2. s>=3, when A is unimodular (its reduction modulo two is nonsingular).

The second regime has an exact test modulo eight, after which all higher levels are obtained by linear lifting. No search through a family of candidate Gram matrices or factors is required. These statements do not cover general ramified finite chain rings, Galois rings with residue fields larger than F_2, or arbitrary singular matrices modulo 2^s with s>=3. Thus they do not resolve the full mixed-characteristic finite-chain-ring problem.

The main primary source is J. An, J.-L. Kim, H. Liu and J. Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1, submitted 7 December 2026, Proposition 4.4, Theorem 4.10, Example 4.2 (https://arxiv.org/html/2612.11326v1). Their feasibility criterion applies automatically over Z/2^s Z, and their lower and upper bounds are r<=nu(A)<=r+3, where r is the number of nonzero elementary-divisor coordinates in the chain-ring decomposition. We explicitly use their bound to restrict the candidate column counts. The quadratic-enhancement classification and Witt-index formula below are established work of J. A. Wood (1993), not claims of novelty here. The proposed new mechanism is the exact kernel/lifting equivalence and its use to decide the full Gram-column defect in the two regimes above.

## 2. Binary invariants of the mod-four matrix

For now work over Z/4 Z. Let V=F_2^n, b(x,y)=x^T (A mod 2)y, and W=rad b. Define the Z/4-valued quadratic enhancement

    q_A(x)=lift(x)^T A lift(x) mod 4.

This is independent of the chosen integer lift, since adding 2z changes the norm by a multiple of four. It satisfies

    q_A(x+y)=q_A(x)+q_A(y)+2b(x,y) mod 4.

On W define the secondary symmetric binary form

    beta(x,y)= (lift(x)^T A lift(y))/2 mod 2.

The numerator is even. Changing either lift by 2z changes that numerator by zero modulo four because the other argument lies in W. Hence beta is a well-defined bilinear form. In particular q_A(x)=2 beta(x,x) on W.

Put p=rank b, t=rank beta, and choose a complement V_0 to W in V. The restricted b on V_0 is nonsingular. Write Q_0=q_A restricted to V_0 and let sigma_0 be its Brown invariant modulo eight. Use this same chosen complement throughout; when q_A is nonzero on W different complements need not give the same enhancement invariant. The algorithm is valid for any one such choice, and does not assume sigma_0 alone is intrinsic without the other data.

In the canonical decomposition A congruent to S_0 direct sum 2 S_1 direct sum 0, with S_0,S_1 unimodular, p is the size of S_0 and t the size of S_1. Indeed b is the nonsingular reduction of S_0 plus a zero block; beta on its radical is S_1 mod two plus a zero block. Both ranks are unchanged by congruence. Therefore r=p+t is exactly the lower-bound parameter of the primary source. The direct invariant construction does not require the full congruence decomposition.

## 3. Exact factorization criterion at four

For m>=0 write Q_m(z)=wt(z) mod four on F_2^m, with polar form the usual binary dot product. The function Q_m is a quadratic enhancement: the integer formula for the weight of the sum subtracts twice the number of common ones.

**Lemma 1 (linear lifting).** A has an m-column Gram factor if and only if there is a linear map f:V->F_2^m such that q_A=Q_m composed with f and K=ker f is totally isotropic for beta (beta vanishes on K times K). Necessarily K is contained in W.

Proof. A factor B reduces to a linear map f(x)=(B mod 2)^T x. The norm modulo four is the weight of its binary reduction, so the enhancements agree and their polar forms agree. If x in K, polarization gives b(x,y)=0 for all y; thus K is contained in W. For x,y in K their lifts multiplied by B have only even entries. Their dot product vanishes modulo four, so beta(x,y)=0.

Conversely let X be the binary n by m matrix of f^T, represented by zeros and ones. Equality of enhancements gives equality of the diagonal entries of A and XX^T modulo four. Polarization gives A=XX^T modulo two. Hence

    E=(A-XX^T)/2 mod 2

is a symmetric alternating matrix. A lift B=X+2Y gives the required Gram exactly when

    X Y^T+Y X^T=E over F_2.                         (1)

For x,y in K the form of XX^T evaluated on their integer lifts vanishes modulo four, so the restriction of E to K times K is beta. We now show that the image of the linear map Y -> XY^T+YX^T is exactly the alternating forms vanishing on K times K. Necessity follows by multiplying on the two sides by x^T,y. For sufficiency change the binary row basis so that X has k independent first rows and its remaining rows are zero, where k=rank X. Apply the same congruence to E. Its bottom-right block is zero by hypothesis. Because the first k rows of X are independent, every row of YX^T can be assigned arbitrary first k coordinates and zero remaining coordinates. Assign the bottom-left block to agree with E and choose the top-left block with prescribed symmetrization (for example one triangle). This solves (1); undo the binary change of basis. Thus an exact Z/4 factor exists, and the lift can be found by binary Gaussian elimination. QED.

The kernel condition is essential: preserving the mod-four quadratic enhancement alone ignores the secondary pairing. For instance A=2H where H is the two-dimensional binary hyperbolic matrix has q_A identically zero, but its secondary form is nonzero. The zero map preserves q_A and fails to lift.

## 4. Reduce the kernel choice to one radical dimension and type

Let k=ceil(t/2). Write epsilon=0 if beta is alternating and epsilon=1 otherwise. Thus the restriction of q_A to W, divided by two, is the zero linear functional when epsilon=0 and is nonzero when epsilon=1.

**Lemma 2.** There is an m-column Gram factor if and only if the quadratic space

    Q_0 orthogonal sum L_(k,epsilon)

embeds isometrically into Q_m as a binary linear subspace. Here L_(k,epsilon) has dimension k, identically zero polar form, and enhancement twice the zero linear functional if epsilon=0 or twice any nonzero linear functional if epsilon=1.

Proof. The symmetric form beta on W splits into a nonsingular t-dimensional form plus its radical. A nonsingular symmetric binary form of dimension t has maximal totally bilinear-isotropic dimension floor(t/2): the upper bound follows from orthogonal complements, and equality follows from a symplectic basis in the alternating case or from disjoint pairs of orthonormal basis vectors in the nonalternating case. To obtain an orthonormal basis, split off odd vectors and use the explicit replacement of an odd line plus a symplectic pair e,f,g by e+f,e+g,e+f+g until all vectors are orthonormal. These are binary linear operations.

Thus a maximum beta-isotropic K can be chosen by including rad beta and a maximum isotropic subspace of its nonsingular complement. It has codimension k in W. It is contained in the zero locus of q_A because q_A=2 beta(x,x) there. The quotient V/K inherits its enhancement and is the orthogonal sum of Q_0 and a k-dimensional radical whose enhancement has exactly type epsilon. Conversely any kernel allowed by Lemma 1 has codimension at least k in W. Its quotient radical has the same zero or nonzero linear type, because a nonzero functional that vanishes on K remains nonzero on W/K. If that larger quotient embeds in Q_m, choose a k-dimensional subspace of its radical on which the induced linear functional has the required type. This is possible by choosing one vector of nonzero value and extending it when epsilon=1 (then k>=1). Its direct sum with the image of the fixed V_0 gives the desired embedding. Any embedding of the smaller quadratic space can be precomposed with the quotient associated to the constructed maximum K; Lemma 1 then gives the Gram factor. QED.

This eliminates the need to enumerate kernel subspaces. In particular a candidate m with a factor must satisfy m>=p+2k, since a k-dimensional totally bilinear-isotropic subspace of the nonsingular complement to the p-dimensional Q_0 has dimension at most half the complement. This recovers the source lower bound and strengthens it by one whenever t is odd.

## 5. A finite invariant test for the embedding

We use the classification of nonsingular binary Z/4-valued quadratic enhancements in Wood, *Witt's extension theorem for mod four valued quadratic forms*, Transactions of the AMS 336 (1993), 445–461, Sections 3 and 5, especially pp. 448 and 454–456 (https://webhomes.maths.ed.ac.uk/~v1ranick/papers/woodj.pdf). At a fixed dimension the complete invariants are the alternating/nonalternating type of the polar form and the Brown invariant sigma modulo eight. For an orthonormal basis the enhancement values are +1 or -1 and sigma is the sum of those signs modulo eight. For a symplectic basis with alternating polar form, sigma is four times the Arf invariant of Q/2. Orthogonal direct sums add Brown invariants. The ordinary weight enhancement Q_m has sigma=m mod eight and is nonalternating when m>0. These statements, including the index formula below, are established results; we do not claim a new classification of enhancements.

If m=0, accept only A=0. For a positive candidate m>=p set d=m-p. List the following nonsingular enhancement representatives T of dimension d:

* d=0: the zero space, alternating, sigma=0.
* d>0 even: the two alternating representatives (hyperbolic pairs, or one anisotropic pair plus hyperbolic pairs), with sigma=0 and 4.
* d>0: all orthonormal sign lists with j negative basis values, 0<=j<=d, and sigma=d-2j mod eight.

This list has at most d+3 entries, includes every isometry class, and may contain harmless repetitions. A representative is retained precisely when

    sigma(T)+sigma_0 = m mod 8,
    at least one of T, Q_0 has nonalternating polar form.       (2)

By Wood's theorem these conditions are exactly Q_0 orthogonal sum T isometric to Q_m. The complement of a nonsingular embedded Q_0 in Q_m is nonsingular and supplies one of these representatives, so (2) is also necessary.

It remains to test the radical of Lemma 2 in T, whose polar form will be denoted B_T.

If k=0 there is no further test. If k>0 and epsilon=0, require k<=i(T), where Wood's Witt-index theorem gives

    i(T)=floor(d/2)       if sigma(T) is 0,1,7 mod 8,
         floor(d/2)-1     otherwise.                         (3)

This is the maximum dimension of a subspace on which the enhancement vanishes, and hence the polar form also vanishes. The formula includes the zero space with index zero.

If k>0 and epsilon=1, require k<=floor(d/2) and the existence of z in T with B_T(z,z)=0 and Q_T(z)=2. This last test needs no vector enumeration. The self-orthogonal locus E_T={z:B_T(z,z)=0} is a linear subspace. On a basis for it inspect the enhancement of each basis vector and each sum of two different basis vectors. If all these values are zero, polarization implies the enhancement is identically zero on E_T. Otherwise one of the tested vectors has value two. Any such vector can be extended to a maximum totally bilinear-isotropic subspace. Indeed if B_T is alternating then E_T is symplectic; if B_T is nonalternating its orthonormal-basis description makes E_T the even-weight subspace. In odd dimension this is nonsingular symplectic, and in even dimension its radical is the all-one line and its quotient is symplectic. Extend the isotropic span using that radical and a symplectic quotient, or greedily add a self-orthogonal vector in the current perpendicular space outside the span. Maximal dimension is floor(d/2) in all cases. Taking a k-dimensional subspace containing z gives precisely the nonzero radical type in Lemma 2.

Therefore (2) and the appropriate radical test are necessary and sufficient for an m-column Gram factor. Sufficiency uses an actual isometry of Q_0 plus T into Q_m and the actual radical subspace of T, then Lemmas 2 and 1. Necessity uses the orthogonal complement to the image of Q_0, not a purported decomposition of the degenerate image itself.

**Theorem 3.** For every nonzero symmetric matrix over Z/4 Z, its minimum Gram column count is the least m in {p+t,p+t+1,p+t+2,p+t+3} for which one of the representatives T passes the preceding tests. This is an exact classification of the four possible defects by explicitly computable invariants. The zero matrix has nu=0. Existence of a passing count follows from Theorem 4.10 of An et al.; the equivalence for each individual count is independent of that existence theorem.

## 6. Constructive bit cost

All rank, complement, restriction, basis, kernel and linear-system calculations above are binary Gaussian elimination, except the direct evaluations of q_A and beta using lifts modulo four. The Brown invariant is computed by orthonormalizing a nonalternating nonsingular form or obtaining a symplectic basis in the alternating case and evaluating the enhancement on that basis. No Gauss sum over exponentially many vectors is formed.

For completeness the isometries and isotropic choices used in the test can be constructed polynomially. For an alternating representative the hyperbolic summands give a q-zero subspace using one generator per pair, except for the possible final anisotropic pair. For a nonalternating representative pair opposite signs to obtain mutually orthogonal q-zero vectors; the unpaired basis coordinates all have the same sign. For successive groups of eight use the binary subspace generated by

    11110000, 11001100, 10101010, 11111111.

It is self-orthogonal, all four generators have weight divisible by four, and they are independent. In a remainder of length 0,1,2,3 use no vector; in length 4 or 5 use the first weight-four vector with trailing zeros; in length 6 use the first two (111100,110011); in length 7 use the first three (1111000,1100110,1010101). These attain the index (3), because every opposite-sign pair contributes one, eight same-sign coordinates contribute four, and the remaining lengths give the stated index of the residual Brown invariant. Restrict a basis to the required k. For nonzero linear type the preceding symplectic/linear-algebra extension constructs a suitable basis directly.

To map Q_0 plus T to Q_m under (2), first construct an orthonormal basis using the odd-line/symplectic-pair replacement of Lemma 2. The number of negative enhancement values is a multiple of four, since the total Brown invariant is m. For each four mutually orthogonal negative basis vectors, replace them by the four sums of three, omitting a different original vector in each sum. These are again orthonormal and each has enhancement +1. This follows by the binary dot products and the enhancement's additivity on mutually orthogonal vectors. The basis change is invertible. Repeating yields a positive orthonormal enhancement basis, giving the required isometry. This is the constructive sign switch underlying Wood's classification. Only linearly many such switches are required.

The total number of candidate complement types across the four counts is O(n); all matrix dimensions are O(n). Reconstructing the quotient map, embedding, and mod-four lift of Lemma 1 uses polynomially many bit operations and outputs O(n^2) entries. One can state the algorithm without optimizing the polynomial exponent; exact bit complexity is polynomial in the explicitly supplied matrix size, not in the numerical cardinality of a search space. No computations with large enumerated codes or matrices are required.

## 7. Unimodular matrices modulo eight: the characteristic-norm obstruction

Now let A be symmetric unimodular over Z/2^s Z for s>=3, n>=1. Let A_4 be its reduction modulo four and Q_0=q_(A_4) on all of F_2^n (its polar form is nonsingular). Define the unique binary characteristic vector lambda by

    (A mod 2) lambda = diag(A mod 2).                          (4)

Write chi=lift(lambda)^T A lift(lambda) mod 8. This does not depend on the choice of lift: a change by 2z changes the norm modulo eight by

    4(z^T A lift(lambda)+z^T A z),

which vanishes by (4) and the binary identity z^T A z=z^T diag(A) modulo two.

**Lemma 4.** For m>=n there is an m-column Gram factor modulo eight if and only if there exists a nonsingular enhancement complement T of dimension m-n satisfying (2) with Q_0 as here, and

    T is nonalternating, or chi=m mod 8.                      (5)

Proof. Suppose first that X is a binary n by m representation of an isometric embedding of Q_0 in Q_m. Its rows are independent, since its Gram matrix modulo two is nonsingular. Write c for the all-one vector in F_2^m, and W_X for the row span. This is the characteristic vector of the ambient dot product: z dot c=z dot z. Orthogonal decomposition into W_X and its nonsingular complement shows that c lies in W_X if and only if the complement's polar form is alternating. In that case c=X^T lambda by the defining relation (4).

If a lift B modulo eight exists and c lies in W_X, the coordinates of lift(lambda)^T B are odd. Every odd square is one modulo eight, so chi=m modulo eight. This proves necessity of (5), together with mod-four isometry and the complement test.

For sufficiency let X be an embedding afforded by (2). Represent X by zeros and ones. Define E=(A-XX^T)/2 mod 2; it is alternating by the mod-four enhancement condition. Define also

    delta_i=(A_ii - wt(X_i))/4 mod 2,

where X_i is row i; the numerator is divisible by four. A candidate X+2Y with binary Y has the correct Gram modulo four precisely when

    T_0+T_0^T=E,   T_0=YX^T over F_2.                        (6)

Its diagonal modulo eight is correct precisely when

    Y_i dot (c+X_i)=delta_i for all i,                         (7)

because an odd coordinate contributes one modulo eight to the squared norm, while a coordinate congruent to two modulo four contributes four. These are linear equations over F_2.

If c does not lie in W_X, then the independent rows of X together with c are linearly independent. We may prescribe arbitrary rowwise inner products with them. Choose any T_0 satisfying (6) and prescribe Y_i dot c=delta_i+(T_0)_ii, solving (7) by Gaussian elimination.

If c lies in W_X, use c=X^T lambda. Let S be the set of indices with lambda_i=1; it is nonempty because c is nonzero. Equation (7) becomes

    (T_0 lambda)_i+(T_0)_ii=delta_i.

For i outside S the diagonal variable (T_0)_ii is free and can satisfy this equation. For i in S it reduces to

    sum_(j in S, j!=i) (T_0)_ij=delta_i.

The off-diagonal variables within S must have pairwise sums E_ij by (6). The row-sum equations are solvable exactly when

    sum_(i in S) delta_i = sum_(i<j, i,j in S) E_ij mod 2.      (8)

To see sufficiency, start with any choice of one triangle satisfying (6). Flipping both off-diagonal entries of a pair preserves (6) and changes the two row sums. Such vectors span the even-sum subspace on S (use a fixed distinguished index), including the singleton case where the required row sum is zero. This proves (8) without a combinatorial search. The remaining cross and outside off-diagonal entries can be chosen arbitrarily subject to (6), and outside diagonal entries then satisfy the remaining equations. Since X has full row rank, any prescribed T_0=YX^T can be realized rowwise.

Finally, lift lambda using zeros and ones. The coordinates of lift(lambda)^T X are odd, so its squared norm is m modulo eight. Expanding the norm difference gives

    chi-m = 4(sum_(i in S) delta_i + sum_(i<j in S) E_ij) mod 8.

Thus (5) in the alternating-complement case is exactly (8). We have a lift X+2Y correct modulo four and with all diagonals correct modulo eight. Its remaining error divided by four is an alternating binary matrix. Adding 4Z changes that error by XZ^T+ZX^T; this map is onto the alternating matrices by full row rank (Lemma 1's linear argument, now with zero kernel). Hence all off-diagonal entries can be corrected modulo eight without changing any diagonal. This constructs a Gram factor and proves sufficiency. QED.

## 8. Lift from eight to every higher power without new obstruction

**Lemma 5.** Suppose A is unimodular modulo 2^s and B satisfies BB^T=A modulo 2^ell for some ell>=3 with ell<s. Then B can be modified to satisfy the equation modulo 2^(ell+1) with the same number of columns and unchanged binary reduction.

Proof. Use arbitrary lifts of B and A to the next modulus. The binary X=B mod 2 has full row rank. Choose a binary matrix Y so that YX^T is diagonal, with entries equal to diag((A-BB^T)/2^ell) modulo two. This is possible rowwise by the full rank. Set B'=B+2^(ell-1)Y. The quadratic correction term is divisible by 2^(2ell-2), hence vanishes modulo 2^(ell+1) for ell>=3. In the first-order term B Y^T+Y B^T the mod-two off-diagonal entries vanish (because YX^T is diagonal); therefore the correction preserves congruence modulo 2^ell. Its diagonal correction at the next level is exactly 2^ell diag(YX^T) by construction. Thus the remaining error divided by 2^ell is alternating. Add 2^ell Z, choosing XZ^T+ZX^T equal to that residual via full binary row rank. This fixes the off-diagonal error without changing the new diagonal congruence. QED.

**Theorem 6.** For a symmetric unimodular n by n matrix over Z/2^s Z with s>=3, the minimum Gram count is the least m in {n,n+1,n+2,n+3} for which an enhancement representative T of dimension m-n satisfies (2) and (5). It equals the minimum count of the reduction modulo eight. A minimum factor can be constructed in deterministic polynomial bit time in n and s.

Indeed reduction makes the condition necessary, Lemma 4 constructs a factor at level eight, and Lemma 5 lifts it through every remaining level with the same count. The source upper bound applies since every diagonal residue modulo two is a square. The complement dimension is at most three. The number of lifting steps is s-3, and each consists of exact products modulo an at-most-s-bit modulus and binary linear solves of O(n) dimensions. No claim is made for singular binary reductions: the residual correction map then has the nontrivial kernel obstruction in Lemma 1 and its higher-order analogues.

## 9. Exact sanity examples and relation to prior work

These are symbolic checks, not results of a computational enumeration:

* A=[0] has zero columns; A=[2] modulo four has two columns (1,1); the invariant formula requires complement dimension at least two because the secondary form has odd rank one.
* A=[3] modulo four has minimum three by the sign/Brown test (and the factor (1,1,1)).
* For A=[5] modulo eight, a single odd square has residue one, so one column fails condition (5); (1,2) supplies two. For A=[7], the three-column candidate requires an alternating complement and fails chi=3; four columns (1,1,1,2) realize seven. The tests at one and two columns also fail already modulo four.
* For I_4 direct sum 2I_2 modulo four (An et al.'s lower-bound example), p=4, t=2, k=1, epsilon=1, sigma_0=4. At m=6 take the positive orthonormal plane as complement: sigma=2 and (1,1) has enhancement two. This recovers their exact six-column result.
* For H direct sum H direct sum [[2,1],[1,2]] modulo four (their upper-bound example), p=6,t=0 and Q_0 is alternating with Brown invariant four. The complement dimensions zero and one do not have the required Brown invariant; at dimension two the only candidate with the required invariant is alternating, which makes the whole ambient polar form alternating and is inadmissible. Dimension three with three negative signs passes, giving nine columns. This recovers their exact upper endpoint by the same general rule.

## 10. Scope, priority and review

The primary An–Kim–Liu–Luo source proves the bounds over general finite chain rings and exact formulas in odd characteristic and characteristic two. Its proof and examples for Theorem 4.10 and Proposition 4.4 were inspected. Wood's actual classification and index proof pages were inspected, not merely its abstract. A related antecedent is J. An, J.-L. Kim and S. Ling, *Embedding linear codes over Z4 into self-orthogonal codes*, arXiv:2606.08964v2 (revised 3 September 2026). Its accessible abstract reports special exact quaternary embedding results and an all-case binary doubly-even embedding classification. Attempts to access the primary full text through the available source tools did not succeed. Consequently priority relative to its full quaternary results and the classical dyadic lattice classification remains unverified. Do not claim that the two restricted classifications here are the first in the literature.

The new contribution proposed is a reduction of the complete mod-four Gram-factorization problem to a kernel-isotropy constraint plus Brown-complement test, and the exact characteristic-norm criterion and linear lift for unimodular matrices at all dyadic precisions. The degree of novelty of these consequences of classical quadratic-form theory requires independent investigation. The proof uses no probabilistic or numerical rank assumption, no exhaustive code search, and no new solver or compiler execution.

Points requiring further verification: check the exact secondary pairing and minimum-kernel quotient criterion, compare the prior quaternary-code paper, verify the full image of the linear symmetrization map and mod-eight parity equation (8), including m=n and a singleton S, and inspect the factor-count contract and distinction from generic or approximate Gram formation. The general finite-chain-ring problem remains open in this manuscript outside the stated rings and rank regimes. No new certified registry resolution or measured scientific acceleration is asserted.

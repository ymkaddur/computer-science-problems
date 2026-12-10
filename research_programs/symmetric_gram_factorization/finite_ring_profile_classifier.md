# An intrinsic finite-ring classifier by joint profiles and saturation

10 December 2026. **WORKING_PROOF.** Written decision-and-constructor theorem. Independent review, formal verification, and comprehensive priority assessment are pending.

## 1. Statement

Let R be a finite commutative chain ring with identity, uniformizer pi, nilpotence length L, residue field of cardinality q, and characteristic c=2^s with s>=2. Write M=|R|. The ring may be supplied by its complete operation tables; alternatively assume an effective enumeration of its elements and effective ring operations. No extension of R, local field, compatible DVR lift, or BONG classification is supplied.

For a symmetric N-by-N matrix A over R, let r be the number of its nonzero Smith elementary divisors. Remove the zero block by an invertible congruence, which preserves all Gram widths. For a fixed nonnegative integer delta, put m=r+delta. More generally, let T be any symmetric unimodular m-by-m matrix over R.

**Theorem A (intrinsic fixed-excess decision and construction).** There is a deterministic algorithm deciding whether

\[
A=XTX^{\mathsf T}
\]

for an N-by-m matrix X over R and constructing one when it exists. For fixed R and fixed delta, the bit time and memory are polynomial in N and the explicit output size. Uniformly, with K=M+M^3, a deliberately crude time bound is

\[
F(M,\delta)(N+\delta+4)^{2K+C}
\]

ring operations for an absolute constant C, plus ring acquisition/operation/encoding and output costs; a similar bound suffices for memory. The function F is explicit below. The dependence in the exponent on M makes this an XP bound in the ring size, **not an FPT bound in M, q, e or L**. In particular it need not be polynomial in the joint input length when the operation tables are allowed to grow.

For T=I_m, the feasibility criterion and four-width theorem of An--Kim--Liu--Luo [AKLL, Proposition 4.4 and Theorem 4.10] imply that testing delta=0,1,2,3 gives the minimum Gram width or proves infeasibility. No local-field machinery is invoked by the decision and witness algorithm; the published four-width bound is used solely to limit the number of widths to test.

This fills a different gap from the precision reduction of [G6-P] and the contemporaneous [A6-P], which reduce the necessary modulus but leave an exponential initial factor search in the dimension. The earlier effective DVR route [A5] has a stronger parameter-polynomial complexity guarantee in numerical q and e. The present theorem trades that stronger dependence for a direct, finite-ring-only classifier.

## 2. Exact block decomposition and finite state keys

We record the elementary reduction since it also supplies the state space. A matrix whose entries are not all zero has a least valuation a<L. For a symmetric matrix choose a diagonal entry at that valuation if one exists, or otherwise an off-diagonal entry at that valuation with its two indices. In the first case the pivot is a one-by-one matrix pi^a U with U a unit; in the second it is a two-by-two matrix pi^a U with U invertible, since after division its diagonal is zero modulo the maximal ideal and its off-diagonal is nonzero modulo that ideal. All divisions here choose representatives satisfying the indicated multiplication equation in R. In the binary case symmetry is preserved by choosing the same preimage on transposed entries.

Every cross-block entry is divisible by pi^a. Divide it by pi^a, multiply by U^{-1}, and use the resulting triangular invertible basis change to clear the cross block exactly. Recursion on the smaller symmetric matrix yields a direct sum of actual symmetric blocks of size one or two of the form pi^a U, a<L, with a possible zero block. No unit cancellation of pi is used. Each nonzero block has all its elementary divisors at valuation a. Thus the active dimension r is the number of nonzero Smith factors, and compression by congruence, projection to the active block, and insertion of zero rows are width preserving in both directions. The transformations and inverses can be formed with polynomially many ring operations and exact divisions.

Choose a deterministic pivot order, deterministic division preimages, and fixed ordering of ring elements. Normalize an active matrix by sorting its actual one-by-one and two-by-two symmetric blocks into a multiset key, storing the congruence and its inverse. There are at most K=M+M^3 possible block labels: one entry for a unary block and three entries for a symmetric binary block. We do not need a canonical classification of isometry classes. Equality of keys implies congruence, which suffices for memoization; equivalent forms may have different keys. At any fixed dimension n the number of keys is at most (n+1)^K. Both the active input and the ambient unimodular forms admit these keys.

In the complete-table model, choose a uniformizer by testing principal ideals and the maximal ideal (the nonunits). Valuation, ideal membership, unit inversion and all promised divisions can be tabulated or found by finite scans of the ring. These computations cost polynomially in the explicit operation-table size. With other encodings, the full enumeration and the cost of the same operations are charged; no succinct-input bound is implicit.

## 3. Exact joint-profile compression in identical block groups

The key new ingredient is an orbit-cover construction over R itself, including nonprimitive data. Consider n copies of the *same actual matrix* B of size d=1 or 2. They form I_n tensor B, whether or not B is unimodular. Any permutation of copies acts orthogonally on copy indices and preserves the form.

Let k=c+2, and let J_k be the all-ones k-by-k matrix. Over R,

\[
Q_k=J_k-I_k,\qquad
Q_k^{\mathsf T}=Q_k,\qquad
Q_k^2=I_k+(k-2)J_k=I_k.
\]

Thus Q_k tensor I_d is an exact orthogonal isometry on any k identical copies. It acts on a tuple of at most two row vectors by the same copy-index transformation on all tuple entries. A tuple pattern z at one copy is an element of R^{ad} for a=1 or 2. If c+1 copies have pattern z and one has pattern w, their sum in R^{ad} is z+w. Consequently multiplying by Q_k exchanges the c+1 z copies and one w copy into c+1 w copies and one z copy, **exactly over R**, not merely over the residue field.

Fix any occurring background pattern w. Whenever another pattern z has multiplicity at least c+1, the move reduces its multiplicity by c and increases the background count by c. It preserves all tuple entries up to an explicit simultaneous isometry and never exhausts the background. Repeating leaves each nonbackground multiplicity in {0,1,...,c}. A final permutation puts all copies in a fixed order.

For a group of n copies, enumerate a background w in R^{ad}, enumerate all nonbackground multiplicities in {0,...,c}, retain those whose sum is at most n-1, and give the background the remaining multiplicity. There are at most

\[
P_d(c+1)^{P_d-1},\qquad P_d=M^{ad}\le M^4
\]

such tuples. The empty group contributes one choice. Doing this independently for every block label gives a list of actual representative tuples with cardinality bounded by

\[
F_0(M)=\bigl(1+M^4(M+1)^{M^4-1}\bigr)^K.
\]

It covers every tuple orbit under the displayed orthogonal copy operations, though it may contain several representatives of one orbit. Here c<=M. To construct the list one enumerates the bounded profiles, writes each actual tuple of length at most n, and tests the desired equations. There is no enumeration over all M^n vectors or over all isometries of a form.

This is related to the six-copy residue-profile construction of [A5, Explicit orbit, Smith and terminal closure, §4]. The change is deliberate: exact full-ring joint patterns, with a reflection length depending on the characteristic, will preserve two coupled row quantities simultaneously even at the last precision layer. Grouping by actual blocks avoids any implicit isometry-classification oracle.

## 4. Primitive embedding subroutine

Fix an active symmetric r-by-r matrix B and an ambient unimodular T of size m=r+delta. Call a factor primitive if its r rows have rank r over the residue field. Let d be the rank of the nonunit-scale part of the block decomposition of B, i.e. the number of its Smith exponents that are positive. If a primitive factor exists, the residue row space has dimension r in the nondegenerate ambient bilinear space of dimension m. Its restricted form has radical of dimension d. This radical lies in the orthogonal complement of the row space, which has dimension delta. Therefore d<=delta. If not, the primitive test fails at once.

Assume d<=delta and write the active form as U direct sum S, with U a sequence of unimodular unary and binary blocks and S the remaining d-by-d positive-scale block sum. Process the blocks of U in a fixed order. The current ambient form G is unimodular and is stored in the normalized block-key coordinates of §2.

For the next source block C of size a in {1,2}, enumerate the profile list of §3 for a row vectors in the current ambient form G, and keep precisely the tuples Y with Y G Y^t=C. Since C is unimodular, the rows of Y are primitive: reducing the Gram equation modulo the maximal ideal gives an invertible a-by-a Gram, so their residue rows are independent. They extend to a basis of the ambient free module: take suitable coordinate rows completing the residue basis, whose lifted determinant is a unit.

The orthogonal projection coefficient row for any ambient row x is x G Y^t C^{-1}. Subtracting this coefficient times Y from each added basis row gives a basis of the free orthogonal complement. The complement Gram G' is unimodular because the new total basis is invertible and the Gram block diagonal with unimodular first block C. Normalize G' and continue.

Completeness of this step follows from the tuple orbit cover: in any primitive embedding of the remaining source, its next block rows can be transported by a copy isometry into one listed tuple. Every other source row is orthogonal to this tuple, so it lies in the constructed complement. Its residue independence together with the split block is equivalent to residue independence in that complement. Conversely any successful tail in the complement gives a primitive factor upon concatenating the split rows and undoing the ambient basis changes. The test only uses formed ambient complements, never assumes cancellation of a common unimodular summand.

At the end, the remaining ambient rank is p=m-(r-d)=delta+d<=2delta. Enumerate the at most M^{dp} row matrices, require full row rank modulo pi and test their Gram equality with S in this ambient. This is complete for the primitive problem and depends on dimension only through delta, since dp<=2delta^2. The case d=0 is the empty row matrix (primitive by convention).

Memoize primitive subproblems by the source-block index and the current ambient multiset key. There are at most (r+1)(m+1)^K such keys, even when U has many repeated blocks. For each key at most F_0(M) tuples need checking; ambient complements and basis changes use polynomial matrix/ring operations. A stored successful path reconstructs actual rows in the original ambient by multiplication with the saved bases. Thus the primitive test is deterministic polynomial time in dimension for fixed M and delta.

## 5. Nonprimitive extension: compress the divisibility data jointly

It remains to handle factors whose residue row rank is less than r. The following reduction is intrinsic over R and does not divide a Gram entry by cancellation.

Suppose B is an active matrix of dimension r>0 and B=XTX^t. If X is nonprimitive, choose a row v in R^r with at least one unit coordinate such that vX is divisible by pi. Choose a row z in R^m with pi z=vX (any promised preimage), and put

\[
\ell=zTX^{\mathsf T},\qquad a=zTz^{\mathsf T}\in R.
\]

Then the following equations hold in R:

\[
\boxed{\pi\ell=vB,\qquad \ell v^{\mathsf T}=\pi a.} \tag{5.1}
\]

The second follows from X^t v^t=pi z^t and symmetry of T. In particular vBv^t=pi^2 a. The pair (v,ell) is essential: a choice of a particular quotient for the Gram entries alone can lose a genuine factor.

Normalize B as in §2. For an orthogonal copy isometry P of this block matrix, PBP^t=B and P^tP=PP^t=I. Transport a factor to X'=P^t X and replace v by v'=vP, ell by ell'=ell P. Then v'X'=vX, z is unchanged, and ell'=zTX'^t. The scalar a is unchanged. Therefore the exact simultaneous two-vector compression of §3 applies to the actual data (v,ell), preserving feasibility and all equations. This is why a residue-only orbit cover or compressing v but selecting a single arbitrary ell is not sufficient here.

The intrinsic successor list is now explicit:

1. Enumerate the two-row profile representatives (v,ell) for B; enumerate all a in R.
2. Keep those with v primitive and (5.1) satisfied, with exact finite-ring equality tests.
3. Extend v to the first row of an invertible r-by-r matrix Q, for instance by taking the other coordinate rows except at a unit coordinate of v. Write C=QBQ^t, and let H=diag(pi,1,...,1).
4. Define the symmetric successor B' of size r by
   - B'_{11}=a;
   - B'_{1j}=B'_{j1}=ell q_j^t for the j-th row q_j of Q, j>1;
   - B'_{ij}=C_{ij} for i,j>1.

The equations give

\[
C=H B'H^{\mathsf T}. \tag{5.2}
\]

Indeed the (1,1) entry is pi^2 a=vBv^t, and the off-diagonal row is pi ell q_j^t=vBq_j^t. No other entries change.

If B' factors at width m in the same ambient T, then

\[
X=Q^{-1}H X'
\]

factors B. Conversely, in an actual nonprimitive factor, transport (v,ell) into a listed representative as above; use the corresponding z as the first row and q_j X for the remaining rows of X'. Their Gram is precisely B'. So some listed successor is factorable. The list is allowed to contain nonfactorable successors or multiple representatives; each is tested, and it has cardinality at most M F_0(M). Every choice of the high-layer division data needed for an actual factor is covered without enumerating exponentially many independent cross-row entries.

## 6. Strict descent using finite module length, not determinant cancellation

Write the Smith elementary divisors of an active r-by-r matrix D as pi^{b_i}, 0<=b_i<L, and set

\[
\sigma(D)=\sum_{i=1}^r b_i=rL-\operatorname{len}(\operatorname{im}D),
\]

where len of a finite module is log_q of its cardinality. An active image contains pi^{L-1}R^r: this is immediate in Smith coordinates and invariant under invertible basis changes. Also, the number of nonzero Smith factors of a product cannot exceed that of either factor. For example, a matrix with k nonzero Smith factors factors through R^k, and any submodule of R^k needs at most k generators (apply Smith reduction to a matrix of generators over the chain ring); its image under a map likewise needs at most k. This establishes the product bound and the lower width bound r<=m.

In (5.2), C has r nonzero Smith factors. Therefore B' and HB' also have r nonzero Smith factors. In particular B' is active, with no new discarded zero block. The kernel of H is the one-dimensional residue-space module pi^{L-1}R e_1. It is contained in the image of the active matrix B'. Hence

\[
\operatorname{len}(\operatorname{im}HB')=
\operatorname{len}(\operatorname{im}B')-1.
\]

Right multiplication by H^t also decreases image length by exactly one: transpose HB'H^t, use the same left multiplication argument for the active transpose (HB')^t, and use that Smith factors of a matrix and its transpose agree. Consequently

\[
\sigma(B')=\sigma(C)-2=\sigma(B)-2. \tag{6.1}
\]

All equalities concern finite module lengths and exact matrix equations. In particular a zero determinant in R causes no problem, and there is no appeal to a determinant in a DVR. If sigma(B)<2 there cannot be any passing successor. Every recursive successor, after normalization, decreases this nonnegative integer by two. Starting with sigma<=r(L-1), every branch has at most floor(r(L-1)/2) extension steps.

## 7. Full decision, witness and complexity

For a fixed m and T, the active-state recursion is:

- normalize B and look up its key;
- apply the primitive subroutine of §4; if it succeeds, return its factor;
- otherwise enumerate the finite successor list of §5, normalize each B', and test recursively at the same width and ambient;
- if a child succeeds, pull back its factor by its normalization inverse and Q^{-1}H;
- if every child fails, return infeasible at this width.

All returned factors are exact by the split-complement identities and (5.2). Completeness follows by induction on sigma: an existing factor is primitive or gives a listed successor with lower sigma. The base case sigma=0 includes all active unimodular forms; every factor of an unimodular form is primitive, so the primitive branch is complete there. The induction also covers sigma=1 and any infeasible state. Normalized-key equality is sound because the matrices are congruent and the stored factors can be transported by their formed invertible matrices.

The zero input has minimum width zero in the identity problem; for any fixed m it has the all-zero factor. Restoring deleted zero rows and undoing the initial congruence handles every N-by-N input. The product bound excludes smaller widths. For the identity ambient, check each diagonal entry is square modulo 2R (enumerating residues if needed), which is the exact feasibility test of [AKLL]. For feasible A test r,...,r+3 in order; [AKLL, Theorem 4.10] guarantees success, and the first success is minimum.

There are at most (r+1)^K active-state keys, because the active dimension remains r. Each state enumerates at most M F_0(M) successors, each formed by polynomial matrix operations, exact equality and ideal-division tests. For each state the primitive test has at most (r+1)(m+1)^K keys, each examining at most F_0(M) tuples and using at most M^{2delta^2} terminal candidates. Thus a safe bound is

\[
F(M,\delta)(N+\delta+4)^{2K+C},\quad
F(M,\delta)=(1+M)^{C}\,(1+F_0(M))^2(1+M^{2\delta^2}),
\]

after increasing the absolute constant C to cover all ring-operation, exact-division scan, elementary elimination and list construction overhead. This conservative bound includes even separately solving the primitive subproblem at every active key. The number of states, profile sizes, rank checks, and witness restoration are charged; no exponential dependence on N for fixed R and delta is concealed in the subroutines. A memo entry can store either rejection or a successful factor/transition, with polynomially many entries per state; the same safe time bound bounds memory. Verification of a returned factor costs ordinary matrix multiplication O(N^2 m) ring operations. Negative certificates are exhaustive finite-state reachability at the stated cost; no succinct coNP certificate is claimed.

An optional preprocessing of [G6-P] or [A6-P] replaces R by R/(pi^k), k=min(L,lambda+2e+1), on the active block, and corrects the final Gram by an explicit congruence over R. The weighted ambient T reduces and remains unimodular; the same correction works on the lifted approximate weighted Gram. This can replace M by q^k in the expensive decision stage, charging quotient formation and final lifting. It is not a uniform polynomial-in-binary-parameter bound.

## 8. Manual regression tests and adversarial boundaries

**Nonprimitive versus primitive.** Over Z/8 take B=[4] and m=1. The unique nonzero elementary divisor has valuation 2; d=1>delta=0, so no primitive factor exists. Take v=1, ell=2, a=1. Both equations (5.1) hold and B'=[1] has sigma=0, with primitive factor [1]. Pullback gives [2], whose square is 4. This verifies one strict descent and the need for the nonprimitive branch.

**A single quotient choice is insufficient.** For the same B=[4] and v=1, ell=2, the choice a=5 also passes (5.1). Its successor [5] has no width-one factor because every odd square is 1 modulo 8, and even squares are 0 or 4. A rule choosing this valid preimage alone would reject the true width-one input. The joint-profile list includes both possibilities; the scalar a is explicitly enumerated.

**No false negative at valuation one.** Over Z/8 the form [2] has no width-one factor: d>delta and sigma=1 excludes every extension. At width two the primitive row (1,1) works. This checks the strict-descent boundary and the role of the width parameter. The four widths occur already for [1],[2],[3],[7] over Z/8 (square residues 0,1,4), as also noted in [A6-P].

**Exact reflection.** Over Z/4 the copy count is k=6; take joint patterns z=(2,1), w=(3,0) in two rows of unary blocks. Five z and one w sum to z+w, so J_6-I_6 interchanges these multiplicities exactly. This holds for arbitrary actual entries of the repeated block, including nonunits.

**Cancellation is false in the actual finite-ring model.** Over Z/4 put w=(1,1,1,1,1) and y_j=e_j-e_5 for j=1,...,4. These rows form an invertible basis (determinant 5 up to sign), with w.w=1 and w.y_j=0. Their Gram yields

\[
I_5\simeq [1]\perp (I_4+J_4).
\]

Also I_5=[1] direct sum I_4. But I_4+J_4 is alternating modulo 2 (zero diagonal), whereas I_4 is not, so they are not congruent over Z/4. Thus cancelling an identity summand in a finite-ring isometry test is invalid. The primitive complement recursion deliberately explores actual complement keys rather than assuming a unique complement. This example does not refute the local-field classification or the separately justified integral cancellation arguments in [A5]. It does explain why simply compressing four equal unit lines and cancelling identity blocks is not by itself a complete intrinsic algorithm.

## 9. A stronger state bound by actual hyperbolic extraction

The large exponent 2K in Theorem A can be removed from the dependence on the number of block types. The following construction is an additional intrinsic normalization, not an appeal to stable cancellation.

Let H denote the symmetric hyperbolic plane with matrix [[0,1],[1,0]]. Consider n_0=2c-1 copies of the same block B=pi^a U, of size d=1 or 2, with U unimodular. In the copy-index identity space R^{n_0}, let v be the indicator of the first c indices and w the indicator of the last c indices. Their supports overlap at exactly one index. As char(R)=c,

\[
v v^{\mathsf T}=w w^{\mathsf T}=0,\qquad v w^{\mathsf T}=1.
\]

Thus their Gram is exactly H, and these two rows are primitive. Complete them to a basis by residue elimination and orthogonally project the remaining basis rows to their complement, using H^{-1}=H. This gives an invertible formed basis with identity Gram congruent to H direct sum G, where G is unimodular of rank n_0-2. Tensor the basis change with I_d. The extracted block H tensor U is congruent to a direct sum of d hyperbolic planes: for its two d-dimensional halves the cross-pairing is U and both within-half pairings are zero, so rescale one half by U^{-1} and permute the coordinates. The remaining block G tensor U is unimodular. After multiplication by pi^a, we obtain an actual finite-ring congruence

\[
B^{\perp n_0}\ \simeq
(\pi^a H)^{\perp d}\ \perp
\pi^a(G\otimes U).
\]

A symmetric unary/binary pivot decomposition of the normalized remaining matrix G tensor U preserves its scale a after multiplication by pi^a. The procedure uses no division by pi without a promised preimage; in particular this works even when B is singular as a ring endomorphism.

Reserve every actual scaled hyperbolic plane encountered. Among the unreserved blocks, whenever a label has at least n_0 identical copies, apply this extraction to n_0 of them, reserving the d newly extracted planes and any actual scaled hyperbolic blocks of the remaining decomposition. The unreserved dimension falls by at least 2d. Therefore this terminates in at most r/2 extractions. At the end each unreserved label has multiplicity at most n_0-1=2c-2. With the K labels of §2 the total unreserved dimension is at most 2K(2c-2); the number of possible residual multiplicity profiles is bounded by

\[
C_0(M)=(2c-1)^K\le (2M)^K.
\]

The entire normalized matrix is now specified by this bounded profile plus the multiplicities of the reserved actual planes pi^a H, 0<=a<L. Choose all pivot and extraction orders deterministically and retain the actual congruence. Two equal new keys again imply congruence; no reverse implication, uniqueness or cancellation is needed.

For a prescribed vector n_a of Smith-scale multiplicities (including scale zero), the counts of reserved planes are forced by the residual profile: at each scale subtract the profile's total dimension of that scale from n_a and divide by two. Thus there are at most C_0(M) new keys per prescribed Smith multiplicity vector. For an ambient unimodular form of any dimension n, all scales except zero are absent and n_0 is determined by n, so the primitive subroutine has at most (r+1) C_0(M) states, rather than (r+1)(m+1)^K. Here n_0 in the scale multiplicity vector denotes the multiplicity at scale zero, not the extraction group size 2c-1.

For the active recursion, the number of scale multiplicity vectors with sum r is at most (r+1)^{L-1}, since the last coordinate is determined by the others. In addition, write d_0 for the number of positive-scale Smith divisors of the initial active form. A successor in (5.2) satisfies

\[
\operatorname{rank}_{R/(\pi)}\bar B
=\operatorname{rank}\bar C
\le \operatorname{rank}\bar B',
\]

so its positive-scale multiplicity sum cannot exceed d_0. There are at most L^{d_0} such multiplicity vectors: encode the at most d_0 positive exponents as a sorted list padded with zeros, entries in {0,...,L-1}. Consequently the total number of reachable normalized active keys is at most

\[
C_0(M)\min\{(r+1)^{L-1},L^{d_0}\}.
\]

Apply the same joint-profile enumeration of §3 to these new normalized keys (including the reserved actual hyperbolic plane groups). Its bound remains F_0(M), since grouping uses actual labels. All congruences used in the new normalization are explicit and can be reversed when reconstructing a successful witness. Normalizing a matrix by the extra extraction costs only polynomially many ring operations in its dimension, with parameter overhead depending on M. The strict length descent and the two-way extension argument are unchanged. Memoization need not identify every pair of isometric matrices; the key count bound follows solely from the finite profile and the Smith multiplicities.

**Theorem B (improved complexity).** The decision and witness algorithm of Theorem A can instead use

\[
F_1(M,\delta)\,
\min\{(r+1)^{L-1}, L^{d_0}\}
(N+\delta+4)^{C'}
\]

ring operations and no greater order of memory, for an absolute constant C' and explicit computable parameter function F_1. One may take F_1 to be the function F from §7 multiplied by C_0(M)^2 and a polynomial in M, after increasing the absolute exponent and parameter constants. Ring acquisition/encoding costs and explicit output costs are still charged. This is FPT in M, delta, d_0, and gives a dimension-polynomial exponent independent of M on any family with a fixed bound on L. In particular the primitive decision problem has FPT dependence on M and delta with an absolute polynomial exponent, and the complete fixed-excess problem does so for length two. For arbitrary growing L and unbounded d_0, the displayed bound is still not an FPT theorem in M alone.

The maximum initial Smith valuation plus one can replace L in both state-count factors. Indeed pi^lambda R^r is contained in im C and hence in im(HB'). Transposition preserves Smith exponents, so pi^lambda R^r is also contained in im((HB')^t)=im(B'H^t), which is contained in im B'. Consequently the largest Smith exponent of B' is at most lambda. This refinement concerns the state-count factors, not the full-ring profile alphabet or the formation cost of ring operations.

The distinction from an invalid cancellation argument is decisive. The algorithm keeps the counts of all actual reserved planes and the bounded core, and carries them into every profile and successor calculation. It never removes matching hyperbolic planes from two different forms to infer congruence or representability.

A hand check at R=Z/4, c=4: in seven identical unary copies, the indicator rows of positions 1,2,3,4 and 4,5,6,7 have Gram H exactly. The orthogonal complement is a five-dimensional unimodular form, as follows by extending the rows and projecting. Tensoring by [2] gives an actual extraction of 2H from seven copies of [2], still within the original finite ring. In the mixed-scale recursion the scalar [4] over Z/8 still descends to [1], so its sole positive-scale divisor disappears; no artificial constraint requiring the scale multiplicities to remain constant is used.

## 10. Remaining frontier

The profile list is dimension-independent for fixed M. The stronger extraction normalization makes the core profile bounded, but the active-state count can still grow as (r+1)^(L-1) when d_0 is unbounded. An FPT algorithm in M alone, or preferably numerical q and e without a dependence on L in the parameter function, requires controlling the reachable Smith multiplicity vectors or replacing the full-ring pattern alphabet. Precision reduction alone does not provide it. For growing L the earlier dyadic-lattice route has a stronger complexity contract. No lower bound rules out a stronger intrinsic algorithm; the cancellation example excludes only that naive shortcut.

The main eliminated dependency is an effective presentation of a higher-precision DVR and its local-field representation classifier for **polynomial dependence on matrix dimension over each fixed finite chain ring**. The four-width theorem is a cited mathematical input for minimum-width search, not an algorithmic oracle. The fixed-excess decision theorem itself uses no such external classification.

## References and provenance

- [AKLL] Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1, Proposition 4.4, Theorem 4.10.
- [A5] *Explicit orbit, Smith and terminal closure for CSP-0019* and *Final effective minimum-factor closure for CSP-0019*, repository revision c8509f930dc36050240ca92845ea09c99b19c2c5, especially the six-copy residue profile, represented-index extension and terminal primitive rank bound.
- [G6-P] *Intrinsic congruence stability and Gram lifting over finite chain rings*, repository revision 50657f2071e23c4e9207e6fd376599aa5ea1ff15.
- [A6-P] *Intrinsic Precision Reduction for Minimum Gram Width over Finite Chain Rings*, repository revision 3d473267cb47e34e03087fc35190274ca158655e, independent contemporaneous scaled-inverse and precision work.
- *On the presentation of the Grothendieck--Witt group of symmetric bilinear forms over local rings*, Mathematische Zeitschrift (2024), DOI 10.1007/s00209-024-03513-9. Stable classes and local isometry of actual forms must be distinguished in characteristic two. No classification theorem from this work is assumed here.

AI-assisted original written mathematics, with explicit use and attribution of the prior residue-profile and primitive-saturation strategies. No local execution of mathematical code, solver, proof assistant, compiler, or experiment. The proofs and costs are submitted for independent review; this is not a certified resolution or a priority claim.

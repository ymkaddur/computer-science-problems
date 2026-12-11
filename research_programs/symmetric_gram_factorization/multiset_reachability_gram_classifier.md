# Intrinsic fixed-parameter Gram classification by local rewriting and periodicity

11 December 2026. **WORKING_PROOF.** Written decision and construction theorem; independent mathematical review, historical priority assessment and formal verification pending.

## 1. Statement

Let R be a finite commutative chain ring with identity, |R|=M, characteristic c>=2, maximal ideal (pi), length L and residue field of size q. Use pi=0 if R is a field (L=1). Let A be symmetric N-by-N, with r nonzero Smith elementary divisors. Define nu_R(A) as the least width m with A=XX^t over R, or infinity if none exists; the zero matrix has width zero.

**Theorem A.** Given the promised complete operation tables of R, a uniform deterministic algorithm computes nu_R(A), including nonexistence, and constructs an actual minimum-width factor in time

\[
F(M)(N+1)^C
\]

in bit operations, for a computable function F and an absolute constant C. Table acquisition, finite precomputation, formation and output are included. Testing a specified excess delta>=0 at width m=r+delta costs F(M,delta)(N+delta+1)^C. The finite precomputation is reusable for the same labelled ring.

The argument uses no DVR, BONG, Hilbert symbol or local-field classification. It uses the classical decidability of ordinary exact Petri-net reachability [Mayr] solely in parameter-only precomputation, not in the dimension-dependent input stage. The parameter function may be extraordinarily large. This is not a bound g(q,e) poly(N,L) independent of L in the parameter function, with e=v_pi(2), nor a practical implementation proposal.

This refines [G6-P2, Theorem B], whose state count still contains min{(r+1)^(L-1),L^d0}. The stronger q,e-parametric construction in [A6-v2] uses local classification mathematically, even though its algorithm avoids constructing a local field. Here exact local rewriting and eventual periodicity give a different, fully finite-ring route. No claim to its stronger parameter dependence or comprehensive novelty is made. The proof below also works in odd and equal characteristic; the four-width theorem of [AKLL] is optional, not a logical dependency.

## 2. Smith exponent interlacing

Call a square matrix active when all its Smith factors are nonzero. Its image contains the socle pi^(L-1)R^r. As in [G6-P2, §§2,6], symmetric elimination splits a matrix by congruence into actual blocks pi^a U of size one or two, 0<=a<L, U unimodular, plus zero blocks. It uses promised divisions (preimages), then invertible basis changes. The least-valuation diagonal gives a unary pivot; if only an off-diagonal entry attains the least valuation, its binary normalized block is invertible. Clear cross terms using the normalized inverse. Zero blocks can be deleted and restored, preserving every factor width in both directions. Track the transformations explicitly.

**Lemma 1 (two unit decreases).** Suppose B and B' are symmetric r-square matrices, B active, and

\[
QBQ^t=HB'H^t,\qquad
Q\in GL_r(R),\quad H=\operatorname{diag}(\pi,1,\ldots,1).
\tag{1}
\]

Then B' is active, and its multiset of Smith exponents is obtained from that of B by two decrements by one, possibly on the same entry, followed by sorting. Each sorted exponent is nonincreasing, the largest cannot increase, and their sum falls by two.

Proof. The inner rank of a matrix over a chain ring equals the number of its nonzero Smith factors: Smith reduction gives the factorization through that many free coordinates, and a submodule of an s-generated module needs at most s generators (lift it to a submodule of R^s and use Smith reduction). Thus this number cannot increase in a product. From (1), B', HB' and B'H^t are all active. For an active image, ker H is contained in the image and has module length one. Left multiplication by H loses exactly one unit of image length. Transposition preserves Smith factors, so right multiplication by H^t does likewise if the product is active.

For active D and DH^t, im(DH^t) is contained in im D with quotient of length one. Hence coker(DH^t) surjects onto coker D with a simple kernel. Such cokernels are sums of cyclic R/(pi^a), a the respective Smith exponents (a=0 contributes zero). Quotienting this sum by a simple submodule decreases precisely one positive cyclic length by one. Indeed choose a nonzero socle vector generating that simple submodule and choose a summand of least length a among its nonzero components. Rescale its generator to make that component pi^(a-1) times the generator. For another nonzero component of length b>=a, a homomorphism from the length-a summand sending its generator to a suitable unit times pi^(b-a) times the length-b generator sends the socle generator to the required component. A shear automorphism of the direct sum therefore carries the selected socle generator to the given vector. The quotient shortens only the selected summand. This proves one increment on right multiplication; use transposition for left multiplication. Apply both to (1) and reverse. Sorting preserves componentwise monotonicity. Over a field (1) cannot occur for nonempty active B. □

Conservation here means nonincrease, not equality: over Z/8, [4] -> [1] is a saturation with lambda dropping from two to zero; diag(4,4) -> diag(1,4) retains lambda=2. This strengthens the maximum-valuation observation in [G6-P2, §9].

## 3. Bounded localization of exact tuples

The block alphabet S consists of all actual symmetric unary and binary matrices C=pi^a U with U unimodular, a<L. In full tables it is finite of size K<=M+M^3; labels are actual entries, not canonical isometry classes. For an ambient unimodular matrix use its subalphabet T of scale-zero blocks.

For two rows v,ell indexed by the source coordinates, their transformation laws under B_new=PBP^t are

\[
v_{\rm new}=vP^{-1},\qquad \ell_{\rm new}=\ell P^t.
\tag{2}
\]

They are dual laws, not identical laws for a general basis change.

**Lemma 2 (localization).** By invertible congruences supported on at most 2(c+1) coordinates at a time, followed by local unary/binary block normalization, the two rows can be made jointly supported on at most D=2c K M^4 coordinates, while the matrix stays in block form after each step. An analogous result holds for one or two rows Y in an ambient G transforming by Y_new=YP^{-1} when G_new=PGP^t.

Proof. Select c+1 copies of an identical block C of size d<=2 with the same nonzero joint pattern (z,w) of the rows. In copy-index identity space the all-ones row has norm c+1=1 in R. Complete it to an invertible basis by residue elimination and lift, then subtract the orthogonal projection onto that row from all the added rows. The resulting P_0 satisfies

\[
P_0 I_{c+1}P_0^t=[1]\perp G_0
\]

with G_0 unimodular. On these copies apply P_0 tensor I_d. The new block is C direct sum G_0 tensor C. In (2), a repeated row of copies z is the first block row of the old-to-new transformation with coefficient z, so it becomes (z,0,...,0) under the inverse. The repeated w row has products w,0,...,0 with the transformed rows, so it too localizes. For the ambient case both rows follow the first law. If C=pi^a U, normalize G_0 tensor U into unary/binary unimodular blocks and then multiply by pi^a. The scale is unchanged and the tuple on those complement coordinates is zero. This argument does not assume G_0 congruent to I_c.

The number of nonzero pattern copies decreases by c. Repeat whenever c+1 copies of one label carry the same nonzero pattern. No new nonzero pattern on other blocks is introduced. There are at most M^4 joint patterns per label; at termination each occurs at most c times. This gives the bound D on coordinate dimension. □

Unlike the exact J-I involution in [G6-P2], this permits actual complement block labels to change. A local congruence, not cancellation, supplies the needed localization.

## 4. Finite multiset rewriting

For fixed R and delta form a finite ordinary Petri net with places S for source blocks and T for ambient blocks. A marking records multiplicities, representing the predicate E(B,G): there exists X with B=XGX^t, B active, G unimodular. Empty matrices are allowed. A rule consumes and produces specified nonnegative integer multiplicities, enabled when its inputs are present. All rules below can be formed by finite enumeration solely in R and delta. Include a certificate with each rule.

1. **Local congruence.** On source or ambient separately, replace a block list of dimension at most 2(c+1) by an actually congruent block list of the same dimension. Enumerate matrices and invertible transformations and compare equality. This includes the localization move with its local complement normalization.
2. **Local saturation.** For source block lists B_0,B_0' of equal dimension at most D include B_0 -> B_0' when invertible Q,P satisfy QB_0Q^t=H P B_0' P^t H^t, H=diag(pi,1,...). Store Q^{-1}HP as pullback. Both lists are active. The additional P explicitly accounts for normalizing the successor; it does not change Lemma 1.
3. **Unimodular split.** Consume one unimodular source block C of size one or two and an ambient list G_0 of dimension at most D. If an actual congruence G_0 ~ C direct sum G_0' exists for a unimodular complement list G_0', produce G_0'. Store the basis transformation.
4. **Terminal consumption.** Consume any source and ambient block lists of dimensions at most delta and 2delta respectively that admit a factor in the indicated ambient. Store that factor, found by finite enumeration. These rules are allowed on a sublist, without testing that the rest of the marking is empty. This is essential: there are no inhibitor arcs or global zero tests.

All rules are finite bounded-size matrix tests. Rules 1--3 preserve the excess; rule 4 need not do so on an arbitrary path.

**Lemma 3 (exact reachability).** From an initial source of dimension r and ambient of dimension r+delta, the all-zero marking is reachable exactly when E(B,G) holds.

Soundness is backward along any path. Congruence is reversible. For rule 2 a successor factor pulls back by Q^{-1}HP, extended by the identity on the untouched source blocks. For rule 3 use the split copy of C and the factor of the remainder in its orthogonal complement, then undo the ambient basis change. For rule 4 use the stored local factor and the factor of the remainder in orthogonal direct sum. Zero has its empty factor. Soundness requires no claim that all choices preserve feasibility forward.

For completeness suppose B=XGX^t. If X is not primitive, choose a primitive row v of source coordinates such that vX is divisible by pi, and choose z with pi z=vX. Put ell=zGX^t and a=zGz^t. Then

\[
\pi\ell=vB,\qquad \ell v^t=\pi a.
\tag{3}
\]

Under source congruence P take X_new=PX, v_new=vP^{-1}, ell_new=ell P^t, z unchanged. Thus their witness origin is preserved. Apply Lemma 2 via rule 1, localizing both v and ell. Choose Q extending v to a basis only on the jointly supported blocks (one unit coordinate of v suffices), and the identity elsewhere. The Gram of the rows z and q_j X for j>1 is a symmetric successor satisfying (1). Its cross entries to untouched blocks vanish: the new first row pairs with them by ell=0 there, and the other original cross terms were zero. Hence the successor is the direct sum of its small modified block and all untouched blocks. It is active by Lemma 1. Normalize the small block and use rule 2 with its normalization P. The corresponding witness is the divided row and the unchanged/transformed other rows, then normalized. Each extension decreases the nonnegative sum of Smith exponents by two; after at most floor(r(L-1)/2) extensions the witness is primitive. In a field every active witness is already primitive.

A primitive witness has residue row space of dimension r in a nondegenerate ambient of dimension r+delta. If its Gram has d positive Smith exponents, the radical dimension of the restricted form is d and lies in the orthogonal complement of dimension delta. Thus d<=delta. Process one unimodular source block C at a time. Its one or two factor rows Y have Gram C. Apply the ambient version of Lemma 2 to localize them on at most D coordinates. Complete these rows to a basis of the indicated bounded ambient list and subtract orthogonal projections using C^{-1}; this splits off C and leaves a free unimodular complement. Normalize the complement and apply rule 3. All other source rows lie in it by orthogonality, and their residue independence in the complement follows from the original primitive witness. After splitting all unimodular source blocks the remaining source dimension is d<=delta and ambient dimension delta+d<=2delta, so rule 4 applies to the whole remainder. □

The proof never enumerates high-dimensional tuples as part of the finite rule list. An arbitrary witness yields a sequence of bounded moves. In particular localization of the dual row ell is what makes the row-division transition genuinely local.

## 5. Effective periodicity from hyperbolic extraction

Write H_0=[[0,1],[1,0]] for the unimodular hyperbolic plane, distinct from H in (1). The extraction of [G6-P2, §9] works in every finite characteristic. In 2c-1 copy coordinates, the indicator rows of the first c and last c positions have norms zero and inner product one, since they overlap in exactly one coordinate. They form a primitive pair with Gram H_0. Complete to a basis and project away their hyperbolic span. Tensor the change with I_d for C=pi^a U of size d. The extracted H_0 tensor U is congruent to d copies of H_0 by rescaling one half by U^{-1}. Multiply by pi^a and normalize the remaining scale-a part. This gives an exact decomposition of 2c-1 copies of C into d copies of pi^a H_0 and a remaining scale-a form.

Normalize a power C^{perp n}, reserving actual copies of pi^a H_0 and repeatedly extracting from unreserved identical block groups of size 2c-1. The unreserved dimension falls by at least two at each step. Each unreserved label at termination has multiplicity at most 2c-2. The residual core therefore belongs to a list of at most J=(2c-1)^K block profiles.

Among the J+1 powers C^{perp n}, 0<=n<=J, two have the same residual core (fix deterministic orders). Call the exponents n_C and n_C+p_C, p_C>0. Equal core labels give an actual congruence by comparing the extracted orthogonal sums:

\[
C^{\perp(n_C+p_C)}
\simeq C^{\perp n_C}\perp(\pi^a H_0)^{\perp d p_C/2}.
\tag{4}
\]

The exponent d p_C/2 is a positive integer because both dimensions minus the common core dimension are even. Store the isometry and inverse, formed by the two decompositions and a permutation of reserved planes. Direct sum extends (4) to every n>=n_C. Repeating allows any positive multiple of p_C. Do the same for the identity unary block, with threshold n_I and even period p_I. Enlarge each p_C to make d p_C a multiple of p_I (multiplying by p_I suffices), storing the resulting parameter-sized isometries.

Since

\[
\pi^a H_0=\operatorname{diag}(\pi^a,1)H_0
                       \operatorname{diag}(\pi^a,1)^t ,
\]

the added source planes in (4) are represented by the same number of ambient H_0 planes. At any source marking with at least n_C copies of C and ambient identity of rank m>=n_I, increasing the C count by p_C and the ambient rank by d p_C preserves representation feasibility forward. Take the old factor in direct sum with these explicit factors, then use (4) on the source and its identity-period version on the ambient. The excess is unchanged. The construction uses actual parameter-size transformations per increment plus placement in the current matrices.

This stabilization is not a cancellation theorem. It does not infer a congruence by deleting matching hyperbolic planes from two forms.

## 6. Effective finite bases and parameter-only reachability

Choose T_0>=max(1,n_I,max_C n_C). Partition source count vectors into finitely many cells. For each label C either its count is one fixed integer <T_0, or it is in a fixed residue class above T_0, written

\[
n_C=b_C+p_C t_C,\quad T_0\le b_C<T_0+p_C,\quad t_C\in\mathbb N.
\]

Let t be the vector of high-count variables in a cell. The ambient identity rank is the source rank plus delta. If any high-count variable exists, that rank is at least n_I. By (4) the feasible t form an upward-closed set U under the componentwise order. A cell with no high variables is a singleton. Dickson's lemma gives finitely many minimal elements.

**Effectivity is essential.** A membership test alone does not compute this basis uniformly: the decidable sets {n: a specified machine halts within n steps} are upward closed, but computing their bases from their membership programs would decide halting. Nor is the reachability set of a general Petri net necessarily semilinear.

For a box of t-vectors whose coordinate bounds are upper finite bounds or infinity, decide if any vector in the box is feasible. Enumerate the finitely many choices of bounded coordinates, fixing a base source marking and its identity ambient marking. Add a generation control token to the net of §4. During generation, for each unbounded coordinate allow a rule adding p_C copies of C and d p_C identity ambient blocks, leaving the generation token unchanged. At any time switch the token irreversibly to an execution token. Each rule of §4 requires and returns the execution token; the generation rules are thereafter disabled. Target the exact marking with execution token one, generation token zero and no block tokens. This is an ordinary finite Petri net. The classical exact reachability theorem [Mayr] decides this query, and Lemma 3 proves its equivalence to existence of a feasible vector in the box. No semilinearity or zero-test transition is assumed. Empty boxes return no.

Start with an empty list U_0 of feasible vectors. The complement of their upward closure is a finite union of boxes: for each listed u choose a coordinate i with t_i<u_i and intersect the resulting coordinate upper bounds. If the list contains the zero vector, the complement is empty. With no listed vectors it is the full box. Apply the box-existence test to this union. If all tests say no, the list is a finite upward basis (remove dominated entries). If one says yes, enumerate t in that box and factors of its finite matrices until an actual factor is found. The affirmative test guarantees termination of this search. Store t and its factor and repeat. Every added t is not greater than or equal to any earlier listed vector, so Dickson's lemma forbids an infinite sequence of additions. The procedure terminates and computes an exact finite basis with witnesses, uniformly in R and delta. All these queries and representative witnesses are parameter-only work, *before* dimension-dependent decision; no small upper bound on this work is asserted.

For an input count vector in its cell, test componentwise dominance against the precomputed basis. If it dominates no basis vector, it is infeasible at that width. Otherwise start from the stored factor and add the requisite periods by (4). There are at most the source dimension many increments, each using polynomial matrix work with parameter-sized local transformations. Restore the initial symmetric elimination and the deleted zero block.

There is an effective finite-index congruence description. For each label choose a clipping threshold above T_0 and above all counts required by any minimal vector of any cell. Below that threshold retain the exact count; above it retain only its residue modulo p_C. Equal clipped data are preserved under addition of any further block counts and give identical feasibility at fixed excess: above threshold every applicable lower bound of every basis vector is satisfied in that coordinate, and the cell and residue agree. Below threshold equality is exact. Addition preserves either equality or the common residue above threshold. Thus the decision predicate is recognized by an effectively formed finite quotient of the commutative monoid of source block counts. It need not classify isometry or be the coarsest congruence. This is analogous in purpose to the property-directed contextual congruences of Wang--Cousot [WC, §§3.1--3.2], but their mixed-word theorem does not prove existence or effectivity here: extraction, local rewriting and box reachability supply those facts.

## 7. Minimum width without the four-width dependency

For each block C test factorability using the finite additive graph of symmetric matrices of its dimension: from zero add rank-one Grams xx^t. A path exists exactly when a factor exists, and a shortest path uses at most M^3-1 edges since the matrix space has at most M^3 elements. Store such a factor. If any block in a source decomposition is not factorable, no factor of the whole matrix exists (project to those rows); conversely a direct sum of factors works.

For each cell of §6 its base count vector (all high variables zero) has total dimension r_0 bounded in terms of R. If its blocks are factorable, concatenate their factors to get width m_0, padding zero columns if necessary to ensure m_0>=max(r_0,n_I). This width is bounded in terms of R. For any vector in the cell repeatedly add periods by (4), obtaining a factor at width r+delta_0 where delta_0=m_0-r_0. Every factorable large vector has only factorable types, hence its base does too. Take the maximum of these excesses over the finitely many factorable bases, including the empty base. This gives a computable D_*(R). For any factorable source a width between r and r+D_*(R) works; below r is impossible by inner rank. Test the classifier of §6 at delta=0,...,D_*(R) in order, and return the first success. The zero matrix is handled separately. In the mixed-characteristic regime of [AKLL], their stronger bound delta<=3 may instead be used to reduce the tests. Neither Beli nor that four-width theorem is a logical dependency of Theorem A.

## 8. Uniform complexity and adversarial checks

All precomputation terminates and depends only on the actual finite ring and delta (or just R for §7). There are finitely many labelled operation tables of size at most M; decide which are commutative chain rings by finite axiom/ideal tests and run the terminating precomputation on them. Taking the maximum number of steps and storage sizes gives a computable parameter function uniformly in M and delta. This is a theoretical bound, not a numerical estimate or executed computation.

For the dimension-dependent input, reading tables and matrix, valuation and preimage formation by table scans, symmetric elimination with tracked congruences, counting labels, finite dominance checks and reconstruction by O(N+delta) increments cost F(M,delta) times a polynomial with an absolute exponent. Dense matrix multiplication at each increment suffices; O((N+delta+1)^4) ring arithmetic plus polynomial label/address overhead is a safe upper bound before choosing a larger absolute bit exponent. Width is O(N+D_*(R)), so explicit output is included. This is uniform FPT in M (or M,delta), not just an uneffective fixed-ring polynomial. Exact reachability has very high general worst-case complexity [JL]; we do not claim that its lower bounds apply to Gram factorization.

Negative controls:
- Smith maximum may strictly decrease, or remain equal. The precise invariant is the two unit decreases.
- For [4] over Z/8, v=1, ell=2, both a=1 and a=5 satisfy (3), but only the former successor is a square. Arbitrary single quotient choice or ignoring the dual tuple can lose completeness.
- A terminal rule demanding that the entire remaining marking be bounded would be a global zero-test, not an ordinary Petri-net rule. Local consumption is sound by direct sum and avoids that defect.
- [1] and [5] over Z/8 have the same Smith data but different width-one feasibility.
- Unimodular splitting requires an actually formed complement. I_5 ~ [1] direct sum (I_4+J_4) over Z/4, also I_5=[1] direct sum I_4; the complements differ in alternating residue type. No cancellation is used.
- Dickson's lemma plus membership tests is insufficient for uniform effectivity. Exact target reachability for the finite generation net supplies precisely the missing box-existence query.

Open: a small explicit bound on clipped thresholds, replacement of reachability by a specialized elementary algorithm, and a purely finite-ring parameter function g(q,e) independent of L. The theorem does not imply joint polynomial time for growing M. It eliminates the dependence of the exponent in N on the number of Smith scales and works in R itself, including short rings without a supplied lift.

## References and provenance

- [G6-P2] *An intrinsic finite-ring classifier by joint profiles and saturation*, repository commit d827da5954388f6ee465ddbfe3c109197e6150a3, §§2--9. Active normalization, length descent, primitive residual bound and hyperbolic extraction are antecedents. Here the exact dual-tuple localization, local rewriting, periodicity and effective upward-basis construction are new derivations.
- [A6-v2] *Intrinsic finite-ring minimum Gram width: bounded-window decision, saturation and norm-sensitive precision*, repository commit 87de3ce8dba3ff0aeebb21b67b81298de53b9864, 10 December 2026. Its q,e-parametric result and socle compression are contemporary independent work.
- [AKLL] Junmin An, Jon-Lark Kim, Hongwei Liu and Jinquan Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1.
- [Mayr] Ernst W. Mayr, *An algorithm for the general Petri net reachability problem*, SIAM Journal on Computing 13 (1984), 441--460, DOI 10.1137/0213029. Used only for decidability of ordinary exact reachability.
- [JL] Petr Jancar and Jerome Leroux, *The Semilinear Home-Space Problem Is Ackermann-Complete for Petri Nets*, CONCUR 2023, DOI 10.4230/LIPIcs.CONCUR.2023.36. Context on exact reachability versus stronger semilinear problems.
- [WC] Zayn Wang and Patrick Cousot, *Abstract Interpretation for Linear Temporal Logic Semantics: Syntax-Directed Congruences for Temporal Verification*, arXiv:2612.15770v1, submitted 9 December 2026 20:45 UTC, Definition 3.1, Theorems 3.2, 3.4, 3.6. A conceptual comparison to contextual finite-index quotients, not an invoked Gram-classification theorem.

AI-assisted original written mathematics. No local execution of Petri-net reachability algorithms, enumeration, mathematical code, proof assistant, solver, compiler or experiment was performed. All stated algorithms are mathematical constructions, not executed tests. Independent mathematical review, verification of the full dependency chain and comprehensive historical priority remain pending.

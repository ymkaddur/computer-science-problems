# Bounded-overlap stress interfaces: exact rank without an anchor cover

9 December 2026. **Provisional mathematical proof.** Independent review, priority comparison and full formal verification pending. This extends *Tensor interchange and anchored-light formation of generic stress ranks* and the canonical coordinate-section lattice. It is an exact deterministic bit-complexity result for a recognizable class, not an unrestricted generic rank-two independence algorithm.

## 1. Contract and theorem

Let an explicit bipartite graph have m rows, n indexed columns, and row supports E_j. Let 1<=a<=m and b>=1. Work over Q with independent generic row vectors X_v of length a and independent generic column vectors y_j of length b; K is their rational function field. Write H=ker X^T, S(A)=H intersect K^A. For a support of size at most a the stress space is zero. A light column has size a+1, and a heavy column has size at least a+2. Keep repeated column labels distinct. The generic stress nullity is

    nu = dim ker [ direct sum_j S(E_j) -> H tensor K^b ],
    (w_j)_j -> sum_j w_j tensor y_j.

For a=b=2 the observed generic Jacobian rank is |E|-nu, and independence is nu=0. This is the same characteristic-zero generic rank contract as the preceding manuscripts.

Let h be the number of heavy columns, L the list of light columns, and define a row set directly from the input:

    Z = union { T intersect T' :
               T,T' are light supports and 0 < |T intersect T'| < a }.

Put s=|Z|. The exact set Z can be formed by pairwise support intersections in polynomial input time; no optimum partition, generic basis or decomposition is supplied.

**Theorem.** Generic stress nullity is deterministically computable in f(a,b,h,s) poly(m+n+|E|) bit time for a computable function f. In particular for rank two, a bounded number of heavy columns and a bounded number of rows carrying partial light-light overlaps suffice, with no bound on the number of light supports, their anchor cover number, the number of resulting coordinate-section blocks, or treewidth. A single shared row in rank two may support arbitrarily many light triples of the form {z,u,v}, with an arbitrary graph of pairs {u,v}.

All original row and column variables are formal generic variables in the proof. Only parameter-bounded symbolic interfaces are formed by the algorithm; the full generic coefficient matrices and stress bases are not formed. The algorithm is FPT in the combined parameter, not a practical guarantee about its potentially large parameter function. No numerical evaluation, simulation, or large symbolic computation was performed to obtain the proof.

## 2. Finite-type rank formation in a common response space

Let F be a field and T a vector space of finite dimension N over F. Consider maps G_i: V_i -> T, where V_i is a vector space over F(x_i), specified for example by the kernel of a rational matrix. Each finite variable list x_i is algebraically independent of the other lists over F. All maps are considered over the common rational function field in their variable lists. Shared parameters belong to F. Suppose the indices are divided into types, such that within a type the rational descriptions of V_i and G_i are identical after renaming their private variables; in particular domain dimensions agree.

**Lemma 1 (finite-type truncation).** Retain any min(N, multiplicity) representatives of each type. Then the generic rank of the concatenation of all the maps equals the generic rank of the retained concatenation. Its full original kernel dimension equals the sum of ALL original domain dimensions minus this retained rank.

Proof. Choose rational bases of the domains, and form a nonzero maximal minor of the full concatenation. It uses at most N columns, hence uses at most N different indices of each type. A permutation of indices within each type, together with the corresponding renaming of independent variables, moves all contributing indices into the retained list. This is a field automorphism fixing F; it preserves the nonzero minor. Domain bases may be chosen by the same deterministic rational elimination recipe within a type, so the renamed columns are legitimate columns of the retained maps. Thus the retained rank is at least the full rank; the reverse inequality is inclusion. The full kernel dimension follows from rank-nullity. For N=0 the result says the entire domain is the kernel. A separate distinguished map may be included as its own type, or retained regardless of N. QED.

The lemma keeps correlations among all columns of a single map; it is not an assumption that its response directions vary independently. In particular there is no need to form all exterior coefficient spaces when the types and target dimension are bounded. The same proof works with arbitrary independent parameter families described by identical rational models. It is an existential maximal-minor argument, not an algorithm enumerating minors on the unbounded input. If the number of types, per-type variable count, per-type matrix sizes and the common field's rational description are bounded by parameters, one can form and rank the retained symbolic interface entirely at parameter-dependent cost. Actual full multiplicities still enter the output nullity and must be charged.

## 3. Canonical blocks concentrate all partial overlaps

For a queried sublist J of the light labels let W_J=sum_{j in J} S(E_j). The preceding canonical section theorem, based on the Lovasz–Raz–Wigderson generic-section formula, represents this sum by inclusion-maximal supports A_1,...,A_p of size >a:

    W_J = direct sum_i S(A_i).

The representation is formed by merging inclusion-minimal families whose union cost is no larger than their summed section dimensions. Each final support is therefore a union of some of the original queried light supports, and each original label belongs to exactly one merging family. The final blocks are distinct and inclusion-maximal in the sense that any positive-dimensional coordinate section contained in W_J has support inside some A_i. Their total size is at most (a+1)(m-a). These statements, including polynomial formation by incidence min-cut queries and the equality case of merging, are proved in *Canonical coordinate-section blocks and saturation without probe enumeration*, Sections 2–3.

**Lemma 2.** For any J, the sets P_i=A_i minus Z are pairwise disjoint.

Proof. If v is a shared row of distinct A_i,A_k, choose an original light support T in the merging family of A_i containing v, and T' in the family of A_k containing v. If |T intersect T'|>=a, then S(T)+S(T')=S(T union T'): this follows directly from the dimension formula for the intersection S(T intersect T'), since both supports have size a+1 (the equal-support case is included). The union section is contained in W_J, so the canonical maximal-support characterization puts T union T' in a single maximal block. Moreover each positive section S(T) belongs to a unique canonical block: two distinct blocks containing T would have the nonzero section S(T) in both of their direct summands, impossible. This contradicts the assignment of T and T' to different blocks. Thus 0<|T intersect T'|<a, and v lies in Z. QED.

One could use a smaller supplied row set that covers all such partial intersections, with a direct incidence check. The definition of Z above is canonical and sufficient. It is not claimed to be a necessary parameter for easy rank formation.

## 4. Exact local balance elimination

Index the heavy supports by H_j, 1<=j<=h, with coefficient directions y_j. Set Y=K^b, and let D_H=sum_{j=1}^h S(H_j) tensor K y_j. To evaluate the Rado oracle later we need the rank

    R(J)=dim(D_H + W_J tensor Y).

Replace W_J by the canonical direct-sum blocks, not by an independent generic list of lines. In the addition map from

    direct sum_{j=1}^h S(H_j) tensor K y_j
       direct sum direct sum_i S(A_i) tensor Y,

the full domain dimension is

    C = sum_j (|H_j|-a) + b sum_i (|A_i|-a).

A point of its kernel has coefficients c_{vj} in K for each heavy incidence v in H_j, and vectors z_{vi} in Y for each block incidence v in A_i. Impose exactly three sets of equations:

    heavy balances:     sum_{v in H_j} c_{vj} X_v = 0       for each j;
    block balances:     sum_{v in A_i} X_v tensor z_{vi}=0  for each i;
    row cancellations: sum_{j:v in H_j} c_{vj} y_j
                         + sum_{i:v in A_i} z_{vi}=0       for each v.

This is merely an explicit coordinate description of the same kernel, including every correlation from repeated use of row factors and heavy coefficient directions. No numerical matrices are assumed given.

Let Z_i=A_i intersect Z. At a row v in P_i=A_i minus Z, Lemma 2 gives a unique block i. The row equation determines

    z_{vi} = -sum_{j:v in H_j} c_{vj} y_j.

Thus each block is now an independent local domain comprising its private heavy coefficients c_{vj} (v in P_i) and its boundary vectors z_{zi} (z in Z_i), subject only to its block balance

    -sum_{j=1}^h (sum_{v in P_i intersect H_j} c_{vj} X_v) tensor y_j
                         + sum_{z in Z_i} X_z tensor z_{zi} = 0.      (2)

Its response to the remaining equations is the vector in the common target T= (K^a)^h direct sum Y^Z defined by

    G_i(c,z) = ((sum_{v in P_i intersect H_j} c_{vj} X_v)_j,
                (z_{zi})_{z in Z}),

with zero entries for z outside Z_i.

Let P_0 be the rows outside Z and outside every P_i. At v in P_0 there is no light block incidence; the local heavy coefficient tuple must belong to

    B_I = { (c_j)_{j in I}: sum_{j in I} c_j y_j=0 },
    I= {j:v in H_j}.

For each z in Z use its heavy coefficients without any local cancellation condition. These variables together form a distinguished central domain, with response G_0 into T: it contributes the heavy balances from all rows in P_0 and Z, and contributes sum_j c_{zj} y_j to the z-coordinate of the shared row equations. There are no other constraints. All original kernel points correspond bijectively and linearly to points in the kernel of [G_0 G_1 ... G_p] on the external sum of these local domains: recover private z_{vi} by the displayed row rule, and use (2), G=0 and the central local row conditions for all the original equations. The response dimension is

    N = a h + b s.

In particular it does not depend on the number of blocks or the number of private rows. Heavy coefficient directions y_j and all row factors X_z, z in Z, are common parameters. Private row factors in distinct domains are disjoint independent variables over F=Q(y_1,...,y_h,(X_z)_{z in Z}). This distinction is essential.

## 5. Two-level exact truncation and the rank algorithm

First cap repeated private row incidence types within each block. For v in P_i let I(v)={j:v in H_j}, and let n_{i,I} count its type I. Write k_{i,I}=min(n_{i,I},a). For each j in I the variables c_{vj} on this type of row enter all local constraints and output only through sum_v c_{vj} X_v. Retain k_{i,I} actual row factors of that type. If n_{i,I}>a, those retained row factors form a generic basis of K^a; if n_{i,I}<=a, all rows are retained. The type-wise map from the original c variables to the tuple of aggregated vectors has the same image as the retained one, and has kernel dimension (n_{i,I}-k_{i,I})|I|, whereas the retained one is injective. This is true simultaneously for all j: the c lists for distinct heavy labels are independent even on the same row, and their shared span of row factors is kept. Hence the original local domain maps surjectively to an equivalent retained local domain with the same response, losing precisely

    e_i = sum_I (n_{i,I}-k_{i,I})|I|

kernel dimensions. To see the surjection explicitly, represent the type-wise sums uniquely in the retained independent row vectors for each j; both (2) and the response depend only on these sums and z. Conversely every retained choice lifts by zero padding. Rows of type empty have no free c and contribute zero. This argument concerns a change of source coordinates inside one already fixed generic field; it does not replace row factors in unrelated blocks by the same numeric realization.

For the central domain, rows in P_0 of type I contribute B_I tensor X_v to the heavy-balance target. Choose a basis of B_I over the common field F. Using the same cap k_{0,I}=min(n_{0,I},a), the map from the type's tuples in B_I to its aggregated response has unchanged image and kernel offset

    e_0=sum_I (n_{0,I}-k_{0,I}) dim B_I.

No central shared-row variables are dropped. Thus after the first level of truncation all local domains and maps have matrices of size bounded solely by (a,b,h,s), with at most a^2 2^h private row indeterminates per local domain. The common field has b h+a s independent indeterminates. Let d_i be the dimension of each retained local domain, computed by exact symbolic rank of its local equations.

Next classify all blocks i by (Z_i, (k_{i,I})_{I subset [h]}). There are at most

    P = 2^s (a+1)^(2^h)

types. Blocks of the same type have identical retained rational maps after renaming private row indeterminates; their common directions and boundary factors are the SAME, not separately specialized. Hence Lemma 1 applies with common target dimension N. Keep at most N blocks of each type, and keep the distinguished central map. Compute the rank rho of their concatenated response maps by exact rational-function linear algebra. The full original addition kernel has dimension

    sum_{i=0}^p (e_i+d_i) - rho.

Consequently

    R(J)=C-sum_{i=0}^p (e_i+d_i)+rho.                          (3)

All full counts, including those for dropped domains, occur in this formula. It is valid also for J empty (no blocks), h=0, s=0 and N=0. In particular the rank R_H=dim D_H is obtained with J empty using exactly the same equation. No independence of multidimensional directions within one local domain is presumed, and no response image is replaced by a scalar dimension alone.

The full symbolic calculation for rho has at most 1+NP retained domains, each with a parameter-bounded matrix and private variable list. Form rational nullspace bases by Gaussian elimination over Q of rational functions, and use exact polynomial numerator tests and arithmetic. Degrees, numbers of monomials, and bit heights are bounded by a computable function of the parameters: after capping, the symbolic descriptions involve only integers of bounded size (indeed input coefficients are principally 0,1 and named variables), and a bounded number of symbols and algebraic operations. Row-label names and counts are handled outside this symbolic stage; the names can be replaced by fixed type indices. No uncharged generic evaluation or general polynomial identity test is invoked. Multiplicity-dependent offsets and dimensions are integer computations of polynomial bit length in explicit input. Canonical block formation, the row type scans, classification, local domain dimensions (cached by type if desired), and all counts are charged. The global Z is computed once from the input and is used for every J. Thus (3) is a uniform f(a,b,h,s) poly(input) exact rank oracle. Its parameter function may be much larger than the input for large parameters.

## 6. Rado optimization and independence

Work first over the field of all row and heavy coefficient indeterminates, keeping the light coefficient variables independent. Quotient the target by D_H. Each original light source is one stress line, with its independent generic coefficient vector ranging over all of Y. Its image is therefore an independently generic vector in the projected image of that line tensor Y. For a sublist J their target subspaces have sum rank

    r(J)=R(J)-R_H.

The function r is one fixed submodular integer rank function on the indexed light list over the common field. The oracle (3) evaluates that very rank, although it forms different capped symbolic interfaces for different J. Rado's independent representative theorem with deficiency gives the maximal generic light-image rank

    t = min_{J subset L} (|L minus J|+r(J)).

Use standard deterministic exact integer submodular minimization with the charged oracle (3), not enumeration of the subsets. The image of the whole original tensor map has dimension R_H+t. Therefore the exact generic stress nullity is

    nu = sum_j (|H_j|-a) + |L| - R_H - t.

Zero-stress columns are omitted from the source calculation but all original observed edges remain in |E| for the Jacobian rank. This proves the theorem, with exact recognition and all formation cost included. When h<=b the earlier few-heavy oracle can be cheaper; the present theorem has a different parameter regime. It does not imply potential equality for h>=5 at b=2; the rank is computed directly, not via a possibly unequal noncommutative rank.

## 7. A strict new family and falsifiers

For a=b=2, take a single row z, m-1 other rows, and ALL light columns on {z,u,v} for distinct u,v among those other rows, one per pair. Add h>=3 heavy columns on pairwise disjoint subsets of the other rows, each of size >=4. For fixed h, let the number of private rows grow. The only possible nonempty intersection of fewer than two rows between distinct light triples is {z}; hence s=1 (with sufficiently many rows). Any anchor (a pair of rows) is contained in at most m-2 distinct light triples, while their number is binom(m-1,2), so any anchor cover requires at least (m-1)/2 anchors. This shows a genuine removal of the fixed-anchor-cover assumption. The incidence graph after deleting z and heavy columns contains the subdivision of the complete graph on m-1 vertices, so its treewidth is unbounded (the complete graph is a minor).

This example also evades the specific row-sided two-heavy saturation and small-clique split criteria. No three-row support belongs to two original distinct columns: heavy supports are disjoint and avoid z, and distinct light triples differ. The canonical saturation closure is zero. The primal graph is complete, so no small clique cut separates the surviving heavy supports. For the residual direct-sum grouping, choose a common basis so X_z=(1,0), and write x_v for the nonzero second coordinate of X_v for other rows. Projection of H to the coordinates other than z, followed by multiplication by x_v on coordinate v, identifies H with the zero-sum subspace on those rows: the first row-factor equation determines the z-coordinate, and the second is precisely zero sum. Each light stress line on {z,u,v} maps to the line K(e_u-e_v). All such lines belong to one finest direct-sum group because triangular cycles link their edges (any two adjacent edges lie in a triangle, and the line graph of a complete graph is connected). They span H. Each nonzero heavy space is contained in that span, so cannot form a separate direct summand. Thus the earlier two-heavy group test fails. This comparison concerns the stated earlier row-sided criteria; it does not exclude other algorithms or a transposed certificate.

The critical hypothesis is that outside Z the canonical light blocks are disjoint for EVERY Rado query. Checking overlap only in the full selected list's canonical decomposition is insufficient: taking a sublist can split a previously merged block and create new overlaps. The definition of Z from original light pairs avoids that error by Lemma 2. If shared rows grow without bound, N and the finite-type count grow; no uniform polynomial rank oracle is inferred. Replacing a type by just its rank or treating its response vectors as independent generics would lose the shared equations (2) and can change the sum rank, as the earlier multidimensional private-block obstruction demonstrates.

## 8. Reuse, costs, and provenance

The finite-type truncation lemma is a reusable rank-formation mechanism for independent rational response families in a fixed-dimensional common target. It permits exact symbolic computation on a bounded number of representatives even if the number of original groups is unbounded. It is distinct from a pointwise substitution of a numerical response: rank is over the joint generic field, the maps within a group remain coupled, and kernel offsets retain full source dimensions. It does not preserve numerical Gram matrices, arbitrary output vectors, their conditioning, or the exact spectrum of the uncompressed system. These would be different contracts.

The strongest comparison for this particular class is the preceding anchored-light FPT oracle (bounded h and anchor cover) and the canonical saturation/direct-sum recognizer. The new class can have no bounded anchor cover, no saturation, no small clique cut, and unbounded incidence width. Conversely the anchored-light class can have many partial-overlap rows, so this is not a universal strict inclusion of those two sufficient classes. The general three-heavy case with arbitrary light supports is still open here. The unrestricted generic rank-two independence problem is not resolved.

Established antecedents: Lovasz generic-section formula (Raz and Wigderson, arXiv:1901.09423v1, Theorem 5.5), Rado's independent representative theorem, standard exact submodular minimization, ordinary rational linear algebra and elementary tensor balance regrouping. Brakensiek–Chen–Dhar–Zhang, arXiv:2510.13777v1, Section 5 and Remark 5.6, distinguish the general deterministic rank question and the potential condition from the now separately refuted stronger maximality conjecture. The present theorem does not use either conjecture. The companion notes *Canonical coordinate-section blocks*, *Canonical saturation closure* and *Tensor interchange and anchored-light formation* supply the exact dependencies. Compare classical neighborhood-type compression and structural parameterization before asserting priority. The contribution proposed here is the two-level truncation of a correlated generic response, its graph-derived partial-overlap guarantee for all Rado queries, and the exact offset accounting.

Points requiring further verification: check Lemma 2 under equality of repeated supports and arbitrary queried sublists; audit the bijection of original kernel equations to local constraints and common response; check both multiplicity offsets and the independent-variable renaming in Lemma 1; audit all symbolic bit costs and the strict family example. The formation cost and exact algebraic verification require scrutiny; numerical robustness is a separate issue. No independent review, formal verification, measured speedup or new registered-problem resolution is asserted.

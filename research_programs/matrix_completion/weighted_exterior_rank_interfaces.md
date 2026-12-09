# Weighted exterior interfaces for exact symbolic rank with local dependencies

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** Independent review, full priority comparison and formal verification pending. This develops an exact compositional rank mechanism that applies directly to polynomial matrices, including generic tensor-code and algebraic rigidity Jacobians. It is not a solution of unrestricted polynomial identity testing or unrestricted CSP-0003.

## 1. Protected input and result

Let R be a finite set of row coordinates, C a finite set of indexed matrix columns, and X a finite set of independent indeterminates. The input is an explicit matrix A over Q[X], with polynomial entries supplied by finite coefficient/monomial lists. Zero entries can be implicit. The column scope is the union of (i) its potentially nonzero row coordinates, and (ii) every variable occurring in its entries. Row labels and variable labels are considered disjoint, even if a given application associates both with the same underlying object.

A scope decomposition is a finite tree of bags of labels in R disjoint union X. Every column has its whole scope in some bag, and bags containing each label form a nonempty connected subtree. Empty-scope columns can be assigned anywhere. Each column is assigned to exactly one containing bag. Let w_R,w_X be the maximum counts of row labels and variable labels in a bag. All these conditions are verified by incidence scans. For a variable x define the degree budget

    D_x = sum_{c in C} max_{r in R} deg_x A_rc,

where zero/constant entries contribute degree zero. Put L equal to the explicit bit length of the polynomial data, row and column labels, and decomposition. Define a product bound

    B = max_bag product_{x live in that bag} (1+D_x),

with empty product one. Degrees and products refer to mathematical integers, not their binary encodings as a proxy for actual work.

**Theorem 1 (weighted exterior formation).** Given this scope decomposition, the exact rank of A over Q(X) can be computed deterministically by a bottom-up algorithm with at most 2^{w_R} retained polynomial vectors per bag, each carrying an integer weight. Its bit cost is bounded by

    f(w_R,w_X) poly(L,B)

for a computable parameter function and an absolute polynomial exponent, using polynomial arithmetic on the live variables only. In particular:
- if polynomial entries have bounded or polynomially bounded explicit degree and w_R,w_X are fixed, this is a deterministic polynomial-bit algorithm;
- with Delta=max_x D_x it is FPT in (w_R,w_X,Delta), including all symbolic arithmetic;
- when degree budgets may grow with the input, the fixed-width bound is in general XP, not asserted to be FPT in width alone.

There is no need to form symbolic determinants, nullspace bases or generic factor coordinates on the full input variable set. Local exterior coefficient vectors ARE formed, and their size, coefficient height and arithmetic are charged. The algorithm is exact over characteristic zero, not a random evaluation or numerical-conditioning theorem. If supplied polynomials have huge exponents encoded in binary, the displayed degree-product cost is not necessarily polynomial in that binary length.

The decomposition is a charged input. One can instead form it by finding a tree decomposition of the graph on R disjoint union X in which each column scope is made a clique, and then using clique containment in a tree decomposition. The graph and a decomposition can be formed by standard fixed-width algorithms, charging the explicit scope clique edges and the decomposition cost. No claim is made that arbitrary symbolic matrices admit small scope width.

## 2. A weighted coefficient signature

Use a rooted nice scope decomposition: leaf bags empty; introduce and forget one label at a time; binary joins have equal bags; column-introduction nodes have the same bag as their child and introduce exactly one assigned column; root empty. A supplied scope tree can be converted by elementary edge-bag paths, binary duplication of bags, and insertion of column-introduction nodes. The size of this conversion is polynomial in the given description and number of columns. All columns are introduced only at their containing bags. Running intersection implies that a label confined to the interior of a subtree cannot occur in a column introduced outside that subtree.

At a node t, write Q_t for its live row coordinates and Z_t for its live variable labels. Let P_t denote all interior row coordinates in its subtree, namely those occurring below t but not in Q_t. Define I_t analogously for interior variable labels. The processed column set C_t consists of the columns introduced in that subtree. Each such column is a polynomial vector on P_t disjoint union Q_t with variables I_t disjoint union Z_t.

Let F_t=Q(Z_t), the rational function field in the live variables. For every subset S of processed columns form its exterior product omega_S in the exterior algebra of the row-coordinate space. Use the fixed order inherited from the column-introduction tree; different consistent orders can change only signs. For every interior row subset P of P_t and interior variable monomial x^alpha in I_t, take the corresponding coefficient:

    omega_S = sum_P e_P wedge sum_alpha x^alpha v_{S,P,alpha}(Z_t),

where each v_{S,P,alpha} is a polynomial vector in exterior degree r=|S|-|P| on Q_t. The interior rows are placed first in the exterior ordering and the live rows last. A coefficient can be zero. Associate score d=|P| with that vector. These formulas are definitions of an invariant, NOT a directive to enumerate all S,P,alpha.

For each exterior degree r and integer threshold d let

    V_t(r,d) = span_{F_t}{v_{S,P,alpha} : |S|-|P|=r, |P|>=d}.

The spaces form a decreasing filtration in d. The algorithm stores a weighted independent list of polynomial vectors (v,d) in each degree r, with the exact property that the span of stored vectors of score at least d is V_t(r,d) for every threshold d.

A simple universal reduction establishes this representation: process a finite candidate list in nonincreasing score order, retaining a vector iff it is not in the span of those already retained over F_t. Every rejected vector is a linear combination of retained vectors of at least its score. Thus every threshold span is preserved. The retained vectors themselves are not normalized by row reduction: keep the actual polynomial candidates, using exact elimination or determinants only to decide independence. There are at most binom(|Q_t|,r) retained vectors in degree r, and at most 2^{|Q_t|} overall. The scores are nonnegative integers at most |R|. This weighted reduction is the same general linear-representative principle used in rank-based treewidth optimization, but the vectors here are coefficient exterior forms over a changing rational function field.

## 3. Five exact operations

At an empty leaf store the scalar 1 in degree zero with score zero. The following candidate constructions, followed by weighted reduction in each degree over the current field, preserve the invariant.

**Introduce a row label.** Embed the stored exterior vectors into the larger live row-coordinate space. Neither scores nor exterior degrees change. No already introduced column can use the new row if it was absent in the child subtree, by running intersection.

**Introduce a variable label.** Extend the coefficient field by the new indeterminate; the stored polynomials are unchanged. Linear independence and all span identities are preserved by extension of scalars. No earlier column uses that variable.

**Introduce column c.** Its vector u_c is a degree-one exterior vector supported on the live rows with coefficients polynomial in live variables. Keep every stored candidate and additionally take v wedge u_c, increasing the exterior degree by one and retaining the score. Indeed every newly processed subset either omits c or includes it. Every interior coefficient of a wedge with u_c is the corresponding coefficient wedged with u_c, up to a constant sign. Wedge multiplication by a fixed vector is linear over F_t. Therefore weighted spanning relations remain sufficient for all thresholds.

**Forget a row label j.** Decompose each stored exterior vector uniquely as v=v_0+e_j wedge v_1, with v_0 and v_1 using only the other live rows (reorder once if necessary). Add candidates (v_0,d) in the same exterior degree, and (v_1,d+1) in degree r-1. The maps are linear over the live field. The first candidate corresponds to an interior row set not including j; the second includes j and therefore increases the score by one. Moving e_j past the previous interior factors changes at most a sign for each coefficient. Each original coefficient at the new node comes from exactly one old interior row set and one of these two maps. For each desired threshold the two types require old score at least d or d-1 respectively; hence the weighted representation is sufficient.

**Forget a variable x.** Replace each retained polynomial vector by all its coefficient vectors in x, leaving exterior degree and score unchanged, and reduce over Q(Z_t minus {x}) at the new node. The following field-change lemma proves exactness.

**Lemma 2.** Let F be a field and let W be a collection of vectors polynomial in x over F, contained in F[x]^l. If a subset W' spans W over F(x), then the F-span of all coefficient vectors of W' equals that of all coefficient vectors of W.

Proof. A linear functional over F annihilates all coefficients of W' iff it annihilates each polynomial vector in W' identically in x. Since the latter span W over F(x), this is equivalent to annihilating W identically and hence annihilating all coefficients of W. Finite-dimensional annihilator duality gives equality of the two coefficient spans. No degree bound is needed for this identity itself. QED.

Apply the lemma separately at each score threshold, with F the field of the remaining live variables. Taking coefficients in x is now precisely the additional coefficient extraction defining the new interior-variable set. It is crucial to use the whole coefficient span, not evaluation at a single point or just the rank of the old field-span. It is also crucial that the retained polynomial vectors are legitimate spanning generators over the old field; selecting actual candidates ensures polynomial bit-height control.

## 4. Join, exact extension equivalence and root output

At a join the two child bags have the same Q and Z. Their interior row sets are disjoint, their interior variable sets are disjoint, and their introduced column sets are disjoint. The first two statements follow from running intersection. Shared variables in Z have exactly the SAME indeterminates on both sides.

For every pair of stored candidates (v_1,d_1), (v_2,d_2) take

    (v_1 wedge v_2, d_1+d_2)

in exterior degree r_1+r_2 (if greater than |Q| it is zero). The exact invariant follows from exterior expansion of the wedge of the two child column subsets. Fix an interior row set P at the joined node. It splits uniquely as P_1 disjoint union P_2 on the two interiors. Likewise its monomial in the interior variable set splits uniquely into the two child monomials. Consequently the associated boundary coefficient is, up to sign, the wedge of the associated two child coefficients; no sum over different splits of interior data is being replaced by one term. All sums over common live row coordinates that occur in the wedge are performed exactly with their signs. The common live polynomial variables are multiplied in the same field, preserving possible cancellations.

Conversely every pair of genuine child coefficients yields such a coefficient of a genuine combined column subset. Bilinearity of wedge over Q(Z) and the score filtration imply that if either child coefficient was discarded, its product is a combination of products of retained vectors with score at least the original combined score. This proves equality of all threshold spans. Repeated exterior products are permitted as candidate computations but vanish when the shared row labels would be used twice.

At the empty root the exterior space has only its scalar degree-zero part. A nonzero scalar coefficient with score d exists exactly when some exterior product of d original columns has a nonzero polynomial coordinate. This is equivalent to the existence of a nonzero d-by-d minor of A. Therefore the largest retained score at the root is the exact generic rank. The empty subset guarantees score zero even when A is zero.

In fact the invariant is an exact extension interface: two subtrees with identical filtered exterior coefficient spaces over the common live field have equal rank outcomes under every independently parameterized exterior attachment using only their shared row/variable labels at the boundary. This follows by the same join and forget operations and their threshold preservation. It is not a numerical equivalence of response spaces at fixed factor values. At specialization, a rational spanning coefficient can be singular and the generic rank can drop.

**Falsifiers for weaker interfaces.** Keeping only dimensions of the boundary span loses the orientation of its subspaces: in a two-dimensional live row space a line equal to an exterior line cannot extend to a two-wedge, while an independent line can. Forgetting a variable before all its occurrences have been processed is likewise invalid: in a two-dimensional row space, two columns (1,x) and (1,x) with the SAME x always have rank one. If they are incorrectly given independent x,y, the rank becomes two. Even eliminating the variable by independent coefficient spans before joining would give the wrong answer. Scores cannot be discarded if the number of already usable interior coordinates differs: a rank-zero live vector signature can accompany different numbers of independent interior columns. The exact weighted spaces and running-intersection variable ownership are necessary hypotheses of the proof.

## 5. Bit complexity without hidden full symbolic determinants

Clear rational denominators separately for each input column by a product of its supplied denominators; this multiplies each column by a nonzero integer, preserving every subset independence. The bit lengths of the products are bounded by the total encoding size. Let M_c be the maximum, over entries of column c after clearing, of their polynomial coefficient l1 norm, or one if all entries vanish. A coordinate of any wedge of k columns is a k-by-k determinant, with coefficient l1 norm at most k! product_{c in S} M_c. Thus every single coefficient vector appearing in the defining invariant has integral coefficients of bit length O(log(k!)+sum_c log M_c), polynomial in L and the explicit dimensions. Its degree in each remaining variable x is at most D_x.

This height bound applies to the actual retained candidates without expanding any full determinant. Inductively each stored polynomial vector is, up to sign, a genuine coefficient of a wedge of an actual selected column subset: this was checked at introduce, forget and join, and weighted reduction retains a subset rather than rescaled or arbitrary linear-combination vectors. Hence the bound survives arbitrarily deep decomposition trees. The number of monomials of a retained polynomial on live Z is at most product_{x in Z}(D_x+1)<=B. Store coefficients exactly in dense bounded-exponent arrays or sparse lists.

For independence decisions over Q(Z), the vectors have coordinate dimension l<=2^{w_R}. A direct finite minor test of a candidate and the already retained independent list suffices. Determinants of size <=l involve only live polynomials; they can be computed by the finite permutation formula (or exact fraction-free elimination). Their variable degrees are at most l D_x, and their coefficient heights are bounded by the product-of-l1-norm bound, with an additional factor depending on l. The number of monomials in these intermediate determinants is at most

    product_{x in Z}(l D_x+1) <= max(1,l)^{w_X} B.

The cost of forming products and checking all resulting coefficients for zero is thus bounded by f(w_R,w_X) poly(L,B), with an absolute polynomial exponent. No unproved deterministic PIT routine is called. The minor enumeration factor depends only on the boundary dimension, not on the original number of columns. Weighted sorting costs only polynomial work on integer scores.

Each join generates at most 4^{w_R} pairs, each column introduction at most twice the stored list size, and each row forget at most twice that size. A variable forget generates at most D_x+1 coefficients per stored vector (the child bag still contains x, so this number is at most B). Tree conversion, input reading, scope verification and all polynomial data movement are charged in L up to polynomial factors. This proves the claimed total time and storage bound. A more refined implementation can use each bag's actual degree product and maintain only active subtrees, but no sharper runtime is required for the theorem.

For polynomial entries of column degree at most d_0, D_x<=d_0 |C|, so B<=(1+d_0 |C|)^{w_X}. If a variable occurs in at most Delta columns with individual degree at most d_0, then D_x<=Delta d_0; the resulting bound is FPT in the widths, Delta and d_0. More generally the theorem charges only the product of live degree budgets, permitting large degrees for a bounded number of live variables. No equivalence between a small number of retained vectors and a small total bit representation is assumed.

One may attach backpointers to each retained genuine coefficient (column choice, row membership, forgotten variable exponent, child candidates). They recover an actual selected column set and a row/monomial coefficient witness for a nonzero minor at the root. This is not a claim that arbitrary high-dimensional coefficients are cheap to verify independently without the decomposition; a verifier can replay the charged local operations or the selected derivation. The output rank alone is a bounded integer, whereas explicit stress bases or a numerical factor realization are different output contracts.

## 6. Consequences for tensor codes, rigidity and local algebraic maps

For the generic rectangular rank-r matrix completion problem, the transpose Jacobian has one column for each observed pair (i,j). Its nonzero row blocks are at i and j, with the opposite endpoint factor vectors as coefficients. More generally for a,b tensor-code stress, a column on edge (i,j) has a-component X_i in the column-vertex row block and b-component y_j in the row-vertex row block. These are polynomial entries of degree one, using independent generic vertex factor coordinates. A tree decomposition of the original bipartite graph of width w yields a scope decomposition by replacing each vertex with its row-coordinate block and its factor-variable labels; each edge is introduced once at a bag containing both endpoints. Both label families satisfy running intersection, and the bag bounds are at most max(a,b)(w+1) for each family. No full dense stress matrix is needed: the edge vectors are generated locally from the incidence list.

Therefore for every fixed a,b and fixed incidence treewidth w, exact generic tensor-code independence is deterministically computable in polynomial bit time. The theorem supplies an explicit XP dependence when the width varies, and FPT when maximum degree is also a parameter. For a=b=2 the earlier Bernstein orientation/signature algorithm is a stronger width-only FPT result and should remain the preferred method for that restricted contract. The new consequence is general a,b, including rank r>=3, without using a rank-specific combinatorial orientation characterization. The unrestricted rank-two or rank-three graph question is not resolved by a bounded-scope theorem.

The same proof applies to the generic bar-joint rigidity matrix in any fixed ambient dimension: transpose its edge rows into columns, each supported on the coordinate blocks of the two endpoints, with their differences as coefficients. Width and degree costs are as above, with the ambient dimension as a parameter. Likewise, for an explicitly supplied family of local polynomial outputs f_c on independent variables, the transpose Jacobian columns are their gradients. The scope graph of each f_c supplies both row-coordinate and variable labels; differentiating the given polynomials is charged (including integer exponent multiplication). In characteristic zero, the Jacobian rank is the transcendence degree of the output family. Hence the theorem decides exact algebraic independence for local polynomial maps on such a decomposition. These are applications of one structural proof, not distinct certified resolutions of externally posed open problems.

The family of admissible scopes can be strengthened by an EXACT preceding local rank reduction: if an original matrix is reduced to independent local response blocks with polynomial entries and a fixed additive kernel offset, and the resulting column scopes admit the required decomposition, the theorem applies to the reduced matrix with its actual formation cost charged. Rational local descriptions can be converted by clearing denominators columnwise over their common field; the degrees and heights of the cleared descriptions must be bounded and counted. This gives a route for extending the earlier bounded-overlap or componentwise tensor methods to large interacting interfaces. No automatic width bound or inexpensive rational formation is inferred merely from a separator dimension or component count.

## 7. Antecedents, priority and review requests

Classical exterior rank/minor identities, rank-based weighted linear representative sets and nice tree decomposition algorithms are established. Compare H. L. Bodlaender, M. Cygan, S. Kratsch and J. Nederlof, *Deterministic single exponential time algorithms for connectivity problems parameterized by treewidth*, Information and Computation 243 (2015), 86–111, especially the weighted-partition span reduction in Section 3 (arXiv:1211.1505). Their connectivity partitions and numeric determinant approach are not the changing-field polynomial exterior signature used here. Compare ordinary numerical rank algorithms on sparse decompositions (e.g. Furer, Hoppen and Trevisan, 2025) and the deterministic rank-one-variable symbolic rank work of Ivanyos, Karpinski and Saxena, SIAM J. Comput. 39 (2010), 3736–3751. Numerical rank algorithms over a formal field do not automatically supply the polynomial binary cost of symbolic arithmetic. The earlier Raz–Wigderson generic-section theorem and Bernstein's rank-two orientation result provide separate established algorithms for their respective special classes. The general derandomization challenge is discussed in Brakensiek–Chen–Dhar–Zhang arXiv:2510.13777v1, Section 5. Complete comparison with existing symbolic determinant algorithms for bounded variable interaction and algebraic constraint decomposition remains pending. No global novelty claim is made for the elementary exterior operations or weighted basis selection.

Review requests: test the exact coefficient extraction at joins when both children use shared variables; check the field-change lemma at every score threshold; verify the true-candidate height argument, including cancellation and sign conventions; and audit the degree-product cost and applications' scope containment. B should inspect bit cost and witness formation; D the polynomial identity and reusable verification mechanism; C the contract difference between generic rank and numerical/information stability. No computation experiment, Lean compilation, or independent review is claimed for this proof. The result is a scoped symbolic formation theorem, not a measured acceleration factor or count of newly resolved registered problems.

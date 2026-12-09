# Tensor interchange and anchored-light formation of generic stress ranks

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** Independent review, full priority comparison and formal verification pending. This extends the prior few-heavy-column, clique-adhesion and canonical saturation results. The new parameterized local oracle works with arbitrarily many light columns and more than two heavy columns in rank two; it does not assert unrestricted deterministic generic matrix-completion independence.

## 1. Exact tensor interchange

Let F be a characteristic-zero field, with m row labels, and let X_r in K^a be generic row coefficient vectors, where K=F(X) is the rational function field in their independent entries. Suppose 0<=a<=m. Put H=ker X^T, S(A)=H intersect K^A for A subset [m]. Let Y be a b-dimensional vector space over F. Fix p indexed supports A_j with |A_j|>a, and arbitrary fixed subspaces D_j<=Y, with d_j=dim D_j. Extend these subspaces to K where necessary. Consider the image rank

    R = dim sum_{j=1}^p S(A_j) tensor D_j  in K^m tensor Y.       (1)

This includes heavy column coefficient directions, and full b-dimensional attachments of coordinate sections. Let D be the external direct sum of the D_j, keeping indexed summands distinct, and for I subset [p] set

    B_I = { (z_1,...,z_p) in D : z_j=0 for j notin I,
                                    sum_j z_j=0 in Y }.
    I(r) = { j : r in A_j },     n_I = #{ r : I(r)=I }.

**Theorem 1 (tensor interchange).** Define

    C = sum_j (|A_j|-a)d_j,
    M = sum_I n_I dim B_I.

Then

    R = C-M + dim sum_{r=1}^m B_{I(r)} tensor K X_r.             (2)

The final rank on the right is formed inside D tensor K^a. For each type I, its contribution uses at most min(n_I,a) independently generic X_r; all excess occurrences can be discarded in the final rank computation, while the full counts n_I are retained in M and C.

Proof. The addition map with domain the external direct sum of S(A_j) tensor D_j has domain dimension C by generic rank a on each positive support. A member can be written as row-indexed vectors z_{r,j} in D_j, zero outside A_j, with the column balance constraints sum_{r in A_j} z_{r,j} tensor X_r=0. The domain kernel of addition further requires sum_j z_{r,j}=0 in Y at each row. Grouping by rows identifies this kernel exactly with the kernel of

    direct sum_r B_{I(r)} -> D tensor K^a,
    (z_r)_r |-> sum_r z_r tensor X_r.

No projection, independent-copy or numerical genericity assumption is hidden in this identification: it is a permutation of the same entries and the same balance constraints. Its domain dimension is M, so rank-nullity proves (2). For any one type, the sum of its images is B_I tensor span{X_r : I(r)=I}; its coefficient span has generic dimension min(n_I,a). Retaining that many actual row variables preserves the entire image over the original rational function field, since when n_I>=a the retained vectors already span K^a. The coefficients from distinct types are still jointly independent generic variables. If a=0, the balance target is zero, the last rank is zero and the same proof is valid. QED.

The law applies when F itself is a field of independent generic coefficient parameters for the D_j. In particular one may take F=Q(y_1,...,y_h) and D_j=F y_j for indexed generic heavy coefficient directions. The row coefficients are then independent over F. The algebra preserves common row and column variables, including all correlations induced by multiple occurrences of the same row. The count cap is a consequence of a shared tensor factor; it does not apply to arbitrary families of different B_I having merely equal dimensions.

## 2. A fixed-parameter exact rank oracle

For p bounded, the list of row types has at most 2^p members, and the final rank computation in (2) requires at most a*2^p row representatives, with target dimension at most a*sum_j d_j. In the case where D_j is either Y or a single independently generic direction in Y, all B_I are determined by the type and the same generic direction variables, and have a rational-function basis formed by linear elimination in matrices with at most sum_j d_j columns and b rows.

For clarity, use coordinates for every D_j: its columns are either the identity basis of Y or one vector y_j. The local sum equation uses precisely these columns, and the kernel basis is computed over Q(y) from this explicit small matrix. The resulting target D is a coordinate direct sum of all local source factors. For each retained type representative take independent a-component indeterminates x. The last matrix in (2) has column blocks consisting of these fixed kernel bases tensored with x. Its exact rank is obtained by symbolic Gaussian elimination or finite minor testing over Q(y,x). There are at most b*p+a^2*2^p indeterminates, a*sum d_j target rows, and at most a*2^p*sum d_j columns. Rational-function arithmetic can be done by ordinary exact polynomial operations. These bounds depend only on (a,b,p); the coefficient input to this symbolic stage is just 0,1 and the named generic variables. Thus its bit cost is bounded by a computable function of the parameters, including all coefficient expansion and identity testing costs. No unproved generic evaluation heuristic or uncharged determinant algorithm is used. Alternatively one may cache the final rank for each type presence/count pattern capped at a; there are finitely many parameter-bounded patterns and the same exact computation charges their formation. No large symbolic computation has been executed.

The counts n_I and support sizes are computed by scanning memberships and use O(log(m+2)) bits each. Uncapped counts, C and M remain in the final formula. Hence (1) can be evaluated in f(a,b,p) times polynomial bit time in the explicit support lists and row count. The algorithm never forms the original generic X, never forms any basis of S(A_j), and need not form a dense m-by-m matrix. It DOES compute a bounded-size symbolic interface, and that cost is charged. The original data cannot be recovered from this representation and no numerical stability or completion-values claim is made.

## 3. Anchored-light rank formation for actual graphs

Consider an explicit bipartite graph with n indexed column neighborhoods E_j on the m rows. Work in the characteristic-zero generic tensor-code model of the earlier few-heavy-column theorem: generic stress nullity is the nullity of

    direct sum_j S(E_j) -> H tensor K^b,
    (v_j)_j |-> sum_j v_j tensor y_j,

with independent generic y_j in K^b. In matrix completion at a=b=2 the observed generic Jacobian rank is |E|-nu. Columns of degree <=a have zero stress source dimension. Let h be the number of heavy columns (degree >=a+2), and L the list of light columns (degree a+1).

An anchor is an a-element row set. Say that the light list has anchor cover number <=k if there are at most k anchors, each contained in at least one light support, such that every light support contains one of the chosen anchors. Repeated original column labels remain distinct. Empty light lists have cover number zero. For any supplied k, the cover can be found or rejected in at most (a+1)^k times polynomial work: if an uncovered light support T remains, any cover must use an a-subset of T, of which there are a+1. Branch on these choices, mark covered supports and decrease the remaining budget. This is a theoretical fixed-parameter recognition algorithm (not a local search undertaken in preparing this proof).

Assign each light label deterministically to one containing chosen anchor. For any sublist J of light labels, let A_l(J) be the union of supports assigned to anchor l that occur in J, ignoring empty groups. Then

    W_J = sum_{j in J} S(E_j) = sum_{l=1}^k S(A_l(J)).           (3)

Indeed for one anchor A of size a, each light support is A union {v}. Its unique stress line has nonzero coordinate v and can be normalized there. Distinct added rows give independent such vectors, and they span S(A union all added rows) by the dimension count. Repeated lines do not change this span. If two anchor groups overlap, their sum need not be direct; equation (3) remains exact, and Theorem 1 handles all correlations without assuming it is direct.

Let D_H denote the sum of the heavy images S(E_i) tensor K y_i over the same generic row field and generic heavy parameters, and let R_H=dim D_H. Quotient the target by D_H. Each light line with independent generic coefficient vector gives a generic representative of the image of S(E_j) tensor K^b in that quotient. For J subset L its sum rank is

    r(J)=dim(D_H + W_J tensor K^b)-R_H.                         (4)

Compute R_H and the first rank by Theorem 1, with p<=h+k, directions the generic heavy vectors or all of K^b for each nonempty anchor group. Independence of all light coefficient parameters over the heavy-and-row field is essential here. By Rado's independent representative theorem with deficiency, the generic rank of the light contribution in the quotient is

    T = min_{J subset L} (|L minus J|+r(J)).                    (5)

This is minimization of a submodular integer rank plus a modular term. Standard exact polynomial-time submodular minimization uses polynomially many calls to (4) and integer arithmetic on polynomial-bit objective values. The proof of Rado's formula can alternatively be read from the earlier few-heavy-column result. It concerns a freely variable vector in each projected image subspace; it does not split a multidimensional heavy source into independent variables.

**Theorem 2.** On graphs with h heavy columns and anchor cover number <=k the exact generic stress nullity is

    nu = sum_{heavy i} (|E_i|-a) + |L| - R_H - T.              (6)

It is deterministically computable in f(a,b,h,k) poly(m+n+|E|) bit time, including anchor recognition. Consequently this is an FPT graph-only algorithm for generic rank with the stated combined parameter, and supplies a local rank oracle for fixed a,b,h,k. The same proof applies to weighted objective (5) if a valid matroid optimization contract is specified; no weighted result is claimed here.

Proof. The total source dimension is the first two terms of (6); the image dimension is R_H+T because the projected light rank is T. Equations (1)–(5) compute those ranks without any original generic factors. The rank evaluations are over a common field, so the abstract Rado rank function is indeed one fixed submodular function for all queried J, not a collection of unrelated specializations. If one works with rational numeric evaluations instead, the genericity and simultaneous attainment would require separate certification; the present algorithm uses exact symbolic ranks only in the bounded interface. Type counts and unions are constructed from explicit incidence input, with row/column indices and counts of polynomial bit length. The submodular rank oracle is charged per call; no enumeration of the subsets J is made. This proves the claimed bit bound.

If no finite positive parameter bounds are imposed, the function f may be enormous; in particular this is not a uniform polynomial-time algorithm on arbitrary graphs. The rank-two three-heavy question without any anchor restriction remains open. The new result does not imply potential equality for h>=5; generic rank is computed directly instead of substituting a noncommutative rank whose gap may be positive.

## 4. A strict new family, with a coupled unbounded boundary

For a=b=2 take h>=3 disjoint private row sets P_i, each of size at least four, and four other rows c_1,c_2,c_3,c_4. Include one heavy column on each P_i. For each private row v include two light columns on {c_1,c_2,v} and {c_3,c_4,v}. No other columns are required. The two anchor sets give k=2, with no bound on private set sizes. This family is not forced into the earlier row-sided two-heavy canonical saturation plus small-clique recognizer.

First the saturation closure is zero: no triple of rows belongs to two original distinct column supports. All heavy supports are disjoint, and the distinct light triples each contain two boundary rows. Next, in the primal graph no deletion of <=3 rows separates any two heavy supports' surviving rows: at least one of the four boundary rows survives and is adjacent to every surviving private row, and every heavy support has at least one survivor. Thus no admissible <=3 clique cut distinguishes these labels.

Finally all heavy spaces belong to a single finest direct-sum residual group. Normalize the two light stress generators l_{1,v},l_{2,v} to have v-coordinate one. Their difference lies in S(C) for C={c_1,c_2,c_3,c_4}. Since the two anchor pairs are disjoint and each has independent row factors, the difference map taking X_v to l_{1,v}-l_{2,v} is a linear isomorphism from K^2 onto S(C): the two compensating anchor solutions are uniquely determined and a zero difference would make both zero and hence X_v=0. Thus the differences of any two distinct private rows are independent generically, and any three are dependent with all coefficients nonzero. The six light generators on three such rows form a minimal dependent family: cancellation of private coordinates requires both generators on each involved row with opposite coefficients, and no nonzero dependence can use fewer than three differences. This links all light pairs in one linear matroid component, since every two private rows can be included in such a triple. Each heavy space S(P_i) is contained in the span of the first-anchor light generators on P_i, by (3), and is nonzero. It cannot be placed in a separate direct summand from that light component. Hence the earlier group heavy threshold two fails (and the earlier clique algorithm with that threshold cannot split the three labels). The present exact oracle applies for fixed h. This proves an extension of those specific row-sided sufficient classes; it does not claim that no other prior algorithm or transpose can handle this example.

## 5. Composition with the preceding clique grammar

The small-adhesion replacement from the earlier clique theorem inserts only zero or ordinary light columns with supports of size a+1, at most b for each child and for the outgoing augmentation. The h original heavy count does not increase. A bag with an existing anchor cover may acquire new light supports whose anchors are not covered. The new local oracle can therefore replace the two-heavy oracle when BOTH the ordinary reduced light list and the augmented list have bounded anchor cover, or when the bag is supplied with k anchors covering original light supports and every incident size-(a+1) adhesion. In the latter sufficient case, the cover is independent of the actual outgoing virtual multiplicities. Every local rank and boundary replacement is then computed bottom-up with its full interface cost; generic variables of child and exterior remain independent over the common row field. The global number of heavy columns can be unbounded even when each bag has bounded h. This gives another precise route to propagate one local oracle through an existing recognizer, rather than re-proving the entire graph composition. Do not infer this cover condition from a bound on original light columns alone, or claim an exact recognizer for all possible such decompositions.

## 6. General mechanism and limitations

Tensor interchange is a linear kernel equivalence that applies to any fixed subspaces D_j, with appropriately charged exact coefficient descriptions. The type count eliminates all repeated generic row geometry while retaining the correlated relations B_I. It can be reused for a rank query involving a bounded number of section-generated summands whose source coordinates share a generic factor, even if the summands' row supports overlap. A generic section span by itself is not a certificate for a triple ordinary intersection; the earlier coordinate-section lattice obstruction remains. Here the exact row-wise relations retain what that meet would lose.

External antecedents: ordinary rank-nullity and tensor distribution over direct sums; Lovasz generic sections and O. E. Raz and A. Wigderson, arXiv:1901.09423v1; Rado's independent representative theorem; Edmonds' matroid union and exact integer submodular minimization. Brakensiek–Chen–Dhar–Zhang, arXiv:2510.13777v1, Section 5, supplies the distinct general derandomization problem. The earlier laboratory results on few-heavy columns, canonical section saturation, exterior responses and clique adhesion provide the specific inputs. No priority claim is made for elementary regrouping of tensor coordinates, Rado or the generic-section theorem. A comprehensive comparison with tensor-code erasure closure, neighborhood-type compression and parameterized algebraic rigidity remains needed. Numerical minimum-rank completion with given entries (e.g. Ganian–Kanj–Ordyniak–Szeider, 2018) is a different problem. This theorem's novelty candidate is the exact type-truncated symbolic local rank oracle plus the anchor-cover Rado optimization and its propagation through a separator grammar.

Falsifiers and review requests: test equation (2) when several directions are identical or their sum is not direct; distinguish uncapped M from capped representative counts; inspect genericity over the joint heavy field in (4), repeated light labels in (5), and the proof of strict family nonmembership; audit the parameter-dependent symbolic rank and anchor search costs. No computation of the generic source matrices, solver experiment, exhaustive parameter sweep or compiler check was performed. No unrestricted problem resolution, independent review or measured acceleration is asserted.

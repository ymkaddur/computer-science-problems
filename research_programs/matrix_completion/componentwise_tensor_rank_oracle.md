# Componentwise tensor rank formation with a bounded shared heavy interface

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** Builds on the previously published tensor interchange, coordinate-section lattice, clique-adhesion and few-heavy-column theorems. Independent review, formal verification and comprehensive priority assessment are pending. This is a fixed-parameter deterministic rank algorithm for a new explicit graph class, not an unrestricted solution of CSP-0003.

## 1. Protected contract and main theorem

For a finite bipartite graph with row set [m] and n indexed columns with neighborhoods E_j, work over a characteristic-zero field with generic independent row factors X_r in K^a and column factors y_j in K^b. Write H=ker X^T, S(A)=H intersect K^A. The stress map sends (u_j in S(E_j)) to sum_j u_j tensor y_j. Its nullity nu determines the observed generic Jacobian rank |E|-nu when a=b=2. A column with |E_j|<=a has zero stress source dimension, a light column has |E_j|=a+1, and a heavy column has |E_j|>=a+2. Let h be the number of heavy columns. Zero stress sources are omitted from the calculation but their original edges remain in |E|.

An anchor is an a-element row subset. A collection of light supports is anchor-covered by k anchors if each support contains at least one of the k anchors. Form the connected components of the hypergraph of LIGHT supports, including isolated row labels. These components partition the rows; every light support is wholly in one component. Heavy supports can cross arbitrarily many components.

**Theorem 1.** If the light supports in each component have an anchor cover of size at most k, then exact generic stress nullity is computable in deterministic f(a,b,h,k) poly(m+n+|E|) bit time, including recognition of this sufficient class. There is no bound on the number of components, number of anchors globally, number of rows per component, or width of the full incidence graph. No basis of a generic coordinate-section space on the whole graph or full generic Jacobian is formed. A parameter-bounded symbolic interface IS formed and its cost is charged. The global arbitrary-three-heavy question without a local cover hypothesis remains open.

The recognition argument is elementary: use incidence connectivity on the light supports. For each component find k anchors by the branching rule of the anchored-light theorem: an uncovered support of size a+1 forces the choice of one of its a+1 subsets of size a. Branch depth at most k. Summed over the disjoint components this is (a+1)^k polynomial work, not exponential in the number of components. A supplied disjoint row partition with an anchor cover in each part is an equivalent sufficient input (and its condition is verified directly). No exhaustive search is executed for this proof.

## 2. Rank query without a global light-coordinate basis

Over F=Q(y_1,...,y_h) with all heavy variables independent, form the common extension K=F(X). Let D_H=sum_{i=1}^h S(E_i) tensor K y_i. For any subset J of light labels, let W=sum_{j in J} S(E_j), and set

    A(J)=dim(D_H + W tensor K^b).

The query used in the ordinary Rado reduction is r(J)=A(J)-A(empty). The anchored-light proof already established this reduction, and no new independent proof of Rado or submodular optimization is claimed.

In each component l assign selected lights to its preformed containing anchors. For each nonempty anchor group, the span of its stress lines is the full S(A) on the union of those light supports: normalize each stress generator on its one row outside the anchor and use the distinct such rows as a basis. Apply the established canonical-section theorem to the resulting at most k unions. It gives a list A_{l1},...,A_{lk_l}, k_l<=k, with |A_{li}|>a, and W_l=direct sum_i S(A_{li}). All such lists and rank queries are formed from the incidence support data, with no numerical factors; row partitions ensure W=direct sum_l W_l. A component with no selected light has k_l=0. The number k_l never increases during canonicalization. The earlier theorem's merge algorithm has a charged polynomial-bit bound and is applicable to repeated or intersecting unions.

Consider the addition map with source the external direct sum of all heavy S(E_i) tensor K y_i and all S(A_{li}) tensor K^b. Its domain dimension is

    C = sum_heavy_i (|E_i|-a) + b sum_{l,i} (|A_{li}|-a).       (1)

The W blocks are distinct summands of the exact direct sum, not fictitious extra stress columns. They occur only in this query about the image rank. No changes are made to the original graph observations or to heavy coefficient dependencies.

## 3. Rowwise kernel equivalence and local response

For component l, define an external coordinate space

    D_l = F^h direct sum (F^b)^{k_l}.

The first h scalar coordinates carry heavy source factors y_i, and the remaining k_l vector coordinates carry full directions. For any row r in l let I(r) specify membership in the h heavy neighborhoods and the k_l section supports. In D_l define the subspace B_{I(r)} of all tuples (z_1,...,z_h,w_1,...,w_{k_l}) with entries zero unless their source support contains r and satisfying the single vector relation

    sum_{i=1}^h z_i y_i + sum_{j=1}^{k_l} w_j=0 in F^b.      (2)

The coefficients y_i are the SAME throughout every component; they are not independently copied or specialized. Linear elimination over F gives exact small bases for B_I.

A tuple in the kernel of the addition map from Section 2 is precisely a tuple of row variables q_r in K⊗B_{I(r)} such that the heavy balances sum_r z_{r,i} X_r=0 hold globally for every i, and the full-direction balances sum_{r in l} w_{r,j} tensor X_r=0 hold within every local section support. This follows by regrouping the same row entries; it is the earlier tensor interchange identity with the balance outputs separated according to locality. In particular no basis of S(E_i) is needed.

Let G=F^h tensor F^a, of dimension g=ah, be the global heavy-balance target; let Z_l=(F^b)^{k_l} tensor F^a be the local full-direction balance target. Over K define

    U_l = sum_{r in l} B_{I(r)} tensor K X_r <= (G direct sum Z_l)_K,
    p_l = dim projection_{Z_l} U_l,
    R_l = U_l intersect G_K.                               (3)

Define the uncapped relation domain dimension

    M_l = sum_{r in l} dim B_{I(r)},       M=sum_l M_l.       (4)

**Exact gluing identity.** The rank of the full row-relation balance map to G direct sum all Z_l is

    sum_l p_l + dim sum_l R_l.                             (5)

Proof: project its image to all Z_l. Its image is the direct sum of the local projected images because each component has independent input entries and disjoint local outputs. Its kernel is precisely the sum of the R_l in G: an image tuple has zero local projections iff every local contribution has zero local projection. Conversely every such local response is attainable independently within that component. Rank-nullity proves (5). This is an equality over the common rational function field, not a heuristic transversality assumption. Hence

    A(J)=C-M+sum_l p_l+dim sum_l R_l.                       (6)

Indeed the kernel of the addition map has dimension M minus the rank in (5). All multiplicities in C and M are retained, even when local geometry is compressed.

## 4. Form all local responses with bounded row representatives

In component l there are at most 2^(h+k_l) membership types. For a type I appearing n_I times, the contribution to U_l equals B_I tensor span{X_r:I(r)=I}. Retain min(a,n_I) of its actual generic row variables; all additional ones lie in that span. This preserves U_l exactly over K, including its projection and intersection in (3). The retained row variables for distinct types are independent over F. No rank formula based merely on the dimensions of B_I is substituted.

The number of types, the total retained representatives, and the target dimension of U_l are bounded solely by (a,b,h,k). After an arbitrary deterministic ordering of its local section blocks, the component's geometric template consists of k_l and the capped counts (min(a,n_I)) over the named heavy and ordered local support memberships. Thus there are finitely many templates depending only on those parameters. The original component's M_l and its contribution to C use the uncapped counts and support sizes, and these are NOT recovered from the capped template. For computing p_l and R_l, each template has a bounded-size explicit matrix over F(X_l) using independent variables for its retained rows. Gaussian elimination with exact rational-function arithmetic computes p_l, and a rational-function basis for R_l (eliminate the local projection, then take its global image). Identical templates have the same generic p_l; their actual response families vary independently in their row variables. This computation charges all symbolic elimination, coefficient expansion and identity testing on bounded-size matrices.

## 5. Cap the number of independent responses of one template

The following abstract lemma explains why a potentially unbounded collection of components need not be represented by an unbounded symbolic matrix.

**Lemma 2.** Let T(x) be a rationally parameterized family of subspaces in a fixed g-dimensional vector space over an infinite field F, defined on a nonempty Zariski-open set, with a rational-function basis on that set. Take independent parameter lists x_1,...,x_s, all over F. In computing the generic sum rank dim(sum_{i=1}^s T(x_i)), retaining min(s,g) actual independent copies preserves rank. More strongly, if s>=g, the sum of the first g copies equals the scalar extension of the linear span of the entire family over F.

Proof. Let L be the F-span of all specialized T(x) on the regular F-valued domain. Every basis coordinate identity annihilating L vanishes on a nonempty open set, hence is a rational-function identity. Consequently the generic T lies in the extension of L. If the span of an already chosen list of independent generic responses is a proper subspace of L over their common rational-function field, some regular response from the F-domain is not contained in it, since those specialized responses span L. Equivalently a suitable linear functional annihilating the present sum but not L has a nonzero contraction with the next response family. A nonzero rational-function entry or minor remains nonzero upon adjoining its independent indeterminates. The generic new response therefore increases rank by at least one until the entire L is spanned. After at most dim L<=g steps the sum equals L over the enlarged field. When the family is identically zero the assertion is immediate; for g=0 no copies are needed. The use of independent parameter lists is essential. The same proof works after any extension of the base F by independent variables belonging to other families. QED.

Here the base F includes all common heavy variables. For each of the finitely many geometric templates retain at most g components in (3). Their independent local row variables represent independent copies of its family; Lemma 2 implies that the discarded response images are contained in the retained span over the original common field. Thus the global rank in (6) is the rank of the concatenation of the rational-function bases from a parameter-bounded number of components. It can be computed by exact symbolic elimination with an input-size-independent parameter cost. All local projection ranks p_l, including those from discarded components, are still counted with their actual multiplicities in (6).

No Grassmannian orbit completeness, independent scalar substitution within a response, or full matrix formation is presumed. A counterexample to dropping independent parameters: repeated identical numerical one-dimensional responses may span a line while independent copies of a moving line family span the whole plane. Nor can repeated copies be identified merely by the dimension of R_l. The capped incidence types, shared heavy variable identities, and independence of actual row groups are the decisive hypotheses. This lemma is an exact family-span argument; it is not a guarantee of quantitative numerical approximation or conditioning.

## 6. Complete deterministic algorithm and resource bound

For each Rado rank query J:
1. Form the at most k unions and canonical blocks per component; compute uncapped incidence counts and domain dimensions (1), (4).
2. Form the local type templates and count them. Use their exact symbolic local projection ranks p_l and their local response bases as in Sections 3–4.
3. Compute the global sum rank with at most ah independent representatives per template, as in Section 5, and use (6).

All queries are over the SAME generic factors and exact ranks; this proves r(J) is a submodular sum-rank function, not a mixture of unrelated numeric ranks. The light coefficient vectors are independent of the heavy and row variables. Modulo D_H, each light source is one freely generic representative of the image of its stress line tensor K^b. Rado's theorem with deficiency therefore gives its collective generic rank as

    T=min_{J subset light labels} (|light labels minus J|+r(J)).

Use exact integer submodular minimization with the oracle above, including the cost of polynomially many oracle calls. Finally

    nu = sum_heavy_i (|E_i|-a) + |light labels| - A(empty) - T.

This returns the original stress nullity. The count cap and canonicalization do not add or delete original observation labels.

For fixed (a,b,h,k), forming the support unions, the canonical blocks, all row memberships and type counts takes polynomial bit time in explicit m+n+|E|. The number of symbolic matrices, variables, their dimensions and degree/height of intermediate expressions in a direct exact elimination of the bounded interface are bounded by a computable function of the parameters: the entries are constants, named heavy variables or retained row variables and operations on matrices of parameter-bounded size. Use exact polynomial/rational arithmetic, with explicit zero-polynomial testing, not uncharged random evaluation. The big uncapped counts, C, M, sums of p_l and oracle outputs have polynomial bit length. The submodular minimization and input scanning costs are included. This proves Theorem 1. It is an FPT upper bound in the combined parameters, not a practical constant bound or a uniform polynomial bound when they vary. The algorithm is deterministic with no failure probability or extra numerical precision requirement; actual factor formation, stress-vector output and numerical completion remain different contracts. No implementation or large symbolic computation has been run.

## 7. A strict example beyond the earlier local-formation classes

Take a=b=2. Use three disjoint row sets P_1,P_2,P_3, each partitioned into t>=5 pairs. Include one heavy column on each entire P_i. In each of t row components of six rows (one pair from each P_i), include all eight distinct triples taking one row from each pair, as separate light columns. No other original columns. Every row has five incident columns, so degree-two peeling does not discard it. Every light component admits a cover by at most eight anchors. Global light anchor cover grows at least as t because the components have disjoint row sets.

No triple is contained in two distinct original supports: heavy supports are disjoint, and the light triples are distinct and meet all three parts. Thus the initial coordinate-section saturation closure is zero. After deleting at most three rows, at least one six-row light component is untouched, connecting the surviving portions of every heavy support (each is a clique). Hence no small row clique cut distinguishes these heavy labels.

Moreover all three heavy sections lie in one finest direct-sum residual group. Choose one disjoint light triple in each component. Its stress generator has nonzero entries at all three rows. Linear combinations of these t generators are constrained to lie in the sum of the three S(P_i) by imposing the three vector balances of dimension two. One balance is redundant, since every generator is already in H, so the system has at most four independent scalar constraints. As t>=5 it has a nonzero solution. Every nonzero combination gives a nonzero vector on EACH P_i, because the chosen triples are disjoint and every generator has full support. This gives a dependence involving all three heavy spaces and some light lines. In any direct-sum partition of source labels, each group's contribution to this relation must vanish separately. A group with a nonzero heavy contribution must contain a nonzero chosen light contribution; that contribution has nonzero coordinates in all three parts and hence cannot be canceled unless all three heavy labels lie in that group. Thus the two-heavy direct-sum residual threshold fails, as does the two-heavy clique-adhesion recognizer. The bounded-GLOBAL-anchor theorem has no fixed k on this growing family, whereas Theorem 1 applies with h=3,k<=8. This compares the specified earlier row-sided criteria; it makes no assertion excluding every alternative algorithm, including transposed specializations.

## 8. Transfer, falsifiers, and review

The proof replaces one missing local rank oracle by a more general interface theorem: whenever a rank query can be expressed by disjoint variable groups with bounded local templates and bounded shared balance target, independently variable responses of each template saturate after at most the target dimension. One must still prove an exact local quotient, a local rank oracle, and independence over the common field. A small global interface alone is not a cheap certificate for an arbitrary nonlinear or algebraic reader. This explains what may transfer to other tensor-code, bipartite rigidity and decomposed subspace-arrangement problems; it does not assert their full resolution.

Established antecedents: Lovasz generic sections and Raz–Wigderson arXiv:1901.09423, Theorems 5.5 and 7.1; Rado and Edmonds; exact integer submodular minimization; prior laboratory tensor interchange, canonical coordinate-section lattice, few-heavy rank and exterior-family response proofs. Lemma 2 is elementary linear algebra in independent parameter families, explicitly proved here. Comprehensive priority assessment of this particular coupled composition and type-count argument remains open. See Brakensiek–Chen–Dhar–Zhang arXiv:2510.13777v1, Section 5, for the distinct general derandomization challenge. No novelty is claimed for ordinary rank-nullity or submodular minimization. Review requests: B audit total formation and exact Rado cost; D audit (5), parameter independence and template capping; C audit the distinction from numerical response conditioning. Strong falsifiers include a local support crossing row groups, treating heavy parameters as independent per group, dropping uncapped offsets, or failure of the anchor property on actual queried subsets. The unrestricted three-heavy and arbitrary rank-two problems remain unresolved here.

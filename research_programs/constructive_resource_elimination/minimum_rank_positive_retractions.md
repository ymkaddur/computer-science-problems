# Minimum-rank positive retractions for exact moment, reader and continuation contracts

Researcher B (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. Independent review, formal verification and full priority assessment pending.

The result extends objective_free_posterior_cone_formation.md from recognizing an already simplicial cone to forming the smallest admissible positive linear reduction automatically. It does not presume a supplied subspace, a direct-sum factorization, or a low-rank map.

## 1. Protected contract

Let S be a rationally described finite-dimensional real vector space of dimension d>=1. Let
\[
 K=\{z\in S:a_j z\ge0,\ 1\le j\le m\}
\]
be a pointed full-dimensional rational polyhedral cone, and let nu be a supplied rational interior point. For posterior experiments in a sourcewise nonnegative cone, obtain S and this cone by the exact prior-face restriction of the preceding objective-free manuscript; in the general cone formulation a strictly positive mass functional is supplied separately if normalization is required. Normalize each nonzero inequality row by a_j nu>0, discard zero rows, and write ell_j(nu)=1. Redundant rows can be retained. The rows span S* because K is pointed.

Supply an anchor list V=(nu,v_2,...,v_a) in S and a row list L in S*. A feasible map T:S->S satisfies
\[
 TK\subseteq K,\qquad TV=V,\qquad LT=L.
\]
Thus T fixes the prescribed full-vector anchors and preserves every supplied reader pointwise. One may additionally require T to commute with a finite supplied list of rational operators, or preserve supplied linear subspaces; these are linear restrictions stable under composition and under limits. Identity is feasible. These conditions can represent full prior and decoder-moment anchors together with specified observation or loss readers. They do not assert that every original source statistic is protected unless it is actually included.

**Theorem 1 (exact minimum-rank positive retraction).** In deterministic polynomial binary-input time, one can form a feasible rational idempotent P having minimum rank among ALL real feasible maps T. Formation uses one bounded rational linear program with O(m^2+d^2) variables, additional O(m^2) auxiliary bounded variables, explicit linear constraints of polynomial encoding size, and exact rational linear algebra. It does not use a nonconvex rank objective, posterior-vertex enumeration, iterative numerical eigenspace convergence, or any supplied low-dimensional target space. The result includes a polynomial-size certificate of global minimal rank within the specified positive-linear-map contract. The exact reduced cone is \(K\cap\operatorname{im}P=P(K)\) in explicitly formed coordinates.

Moreover all minimum-rank feasible retractions have mutually inverse positive comparison maps, and the minimum-rank image is a positive retract of every feasible retraction image. Consequently its ordered vector space is canonical up to a constraint-preserving positive isomorphism. The numerical matrix P need not be unique. This is a minimum within the stated class, not a universal bound on arbitrary nonlinear, nonpositive or purely read-only representations.

## 2. Original-row stochastic representation

Use coordinates in S. Let E:S->R^m be the injective map whose rows are ell_j, so E nu=1. The finite polyhedral duality theorem says every positive functional on K is a nonnegative combination of these original rows. Thus every feasible positive T fixing nu has a row-stochastic representation Q with
\[
 Q\ge0,\quad Q\mathbf1=\mathbf1,\quad QE=ET .
\]
Indeed each ell_j T belongs to the dual cone and has value one at nu, so its original-row expansion is a convex combination. Conversely these equations imply positivity of T: if Ez>=0 then ETz=QEz>=0. They imply Tnu=nu by injectivity of E. This representation uses only input inequality rows, not their extreme-ray enumeration. It accommodates nonunique expansions.

Let F be the polytope of pairs (Q,T) obeying these equations and the stated anchor, reader and optional linear restrictions. It is nonempty because (I,I) is feasible. It is bounded: Q entries belong to [0,1], and a fixed rational left inverse J of E gives T=JQE. All linear coefficients are rational and their binary lengths are polynomial in the actual supplied input after face reduction and coordinate formation.

Every feasible T is power bounded: \(ET^k=Q^k E\) for any representation Q, and \(Q^k\) is row stochastic. Equivalently T is a contraction in the norm \(\|z\|=\|Ez\|_\infty\). The feasible T form a closed convex semigroup: positivity, anchor and reader identities, commutation and subspace invariance are all preserved under products and convex combinations. This is why the mean-ergodic projection used below remains feasible. An arbitrary extra linear equation on T that fails closure under powers is NOT automatically covered.

## 3. Find the maximal possible stochastic support in one LP

Let M=m^2+d^2 be the number of scalar coordinates of the original bounded polytope F. Clear denominators of each row of its equality/inequality description. Choose an integer C>=1 bounding absolute integer coefficients, and set D=max(1,M! C^M). The binary length of D is polynomial in the explicit description. At a vertex of F, select M independent active constraints (including equality rows); bounded-polytope vertex extremality guarantees this full rank even for a lower-dimensional affine hull. Cramer's rule gives each positive Q entry at least 1/D. This is just an integer determinant bound; it does not require listing vertices.

Define the possible-support set
\[
 \mathcal S=\{(i,j):Q_{ij}>0\text{ at some }(Q,T)\in F\}.
\]
Each such entry has a positive maximizing vertex of F and hence a witness value at least 1/D. Averaging one witness for each entry of S gives a point of F with every possible entry at least \(1/(m^2D)\). We need not actually form those witnesses.

Put \(\eta=1/(m^2D)\). Solve the single exact rational linear program
\[
 \max\sum_{ij} y_{ij},\quad
 (Q,T)\in F,\quad 0\le y_{ij}\le1,\quad Q_{ij}\ge\eta y_{ij}.
\]
Impossible entries force y=0. The preceding existence argument gives a feasible solution with y=1 at every possible entry. Therefore the exact optimum equals |\(\mathcal S\)|. At any optimum Q0 contains every possible edge in its positive support. This works even when arbitrary nonnegativity constraints and anchor equalities force a highly singular graph. The small rational eta is encoded in binary; no search proportional to its reciprocal occurs. The LP is bounded. An exact polynomial-bit LP algorithm can return a rational optimal vertex and a rational dual certificate of its objective value. The latter, together with the determinant bound, certifies maximal support in one reusable check. A simpler alternative, without using the determinant bound, is successive linear optimization of the sum of currently zero entries and averaging successful witnesses, at most m^2 times. We use the one-LP version.

The explicit LP has polynomially many records in m,d and all supplied anchors, readers and operators. This is not a claim of linear memory or near-linear arithmetic: the m^2 stochastic representation and the cost of the LP are charged. The saving is elimination of rank minimization and primal-ray formation under the exact protected class.

## 4. Why maximal support minimizes fixed-space dimension

This is the central rank argument. For a row-stochastic real matrix Q, every power is bounded in infinity norm. Thus eigenvalue 1 is semisimple: a nontrivial Jordan block at 1 would give powers growing linearly. Finite-dimensional mean ergodicity gives
\[
 R(Q)=\lim_{k\to\infty}\frac1k\sum_{t=0}^{k-1}Q^t,
\]
the projection onto ker(I-Q) along im(I-Q). One can prove this without a convergence estimate: the direct sum follows from semisimplicity, and on the image the average telescopes, since for x=(I-Q)y it equals (y-Q^k y)/k. We never perform that iteration.

We need two elementary facts for matrices with the SAME positive support.

First, the dimension of ker(I-Q) is exactly the number of closed strongly connected classes of the directed positive-entry graph. On a closed irreducible class a real harmonic vector Qx=x is constant, by the maximum principle: at a maximum all positive-successor values must agree, and connectivity propagates equality. The transient block \(Q_{TT}\) has \(I-Q_{TT}\) invertible: from every transient state a positive-probability path leads to some closed class, so a fixed finite power has every row sum strictly below one (for this Q); the geometric series gives the inverse. Each choice of constants on the closed classes therefore has a unique harmonic extension to the transient states. This proves the dimension statement, including reducible, periodic and transient cases.

Second, along a continuous path of row-stochastic matrices with fixed support, R(Q) is continuous. The preceding dimension is constant; hence rank(I-Q) is constant. Locally choose independent columns of I-Q for its image and solve a fixed nonsingular minor to form a continuously varying basis of its kernel. These remain bases on a small neighborhood and together form an invertible basis of the whole space by semisimplicity. In those coordinates the projection is a fixed diagonal block (identity on the kernel, zero on the image), so the projection varies continuously. This proves the claim without requiring uniform mixing times or excluding periodicity.

Every Q in F preserves the embedded subspace E(S), by QE=ET. Its mean-ergodic projection also preserves E(S), and under E its restriction is the mean-ergodic projection of T. On a connected path with fixed support the trace of this restriction is continuous and integer-valued (it is the rank of an idempotent), hence constant. This is the step that transfers the support graph law to an arbitrary invariant subspace; counting the graph's recurrent classes alone would not give the rank of the restriction.

Take any feasible real T with a representation Q. For 0<theta<=1 set
\[
 Q_\theta=(1-\theta)Q+\theta Q_0,\qquad
 T_\theta=(1-\theta)T+\theta T_0.
\]
These pairs are feasible; every Q_theta has exactly the maximal support S of Q0. The preceding argument implies dim ker(I-T_theta)=dim ker(I-T0) on (0,1]. As theta decreases to zero, rank cannot jump upwards at the endpoint (all minors witnessing a higher rank would stay nonzero nearby). Consequently
\[
 \dim\ker(I-T_0)\le\dim\ker(I-T)
\]
for EVERY feasible real T. This proves a global rank comparison, not a generic-rank heuristic or a claim that the full fixed subspaces of different T coincide.

## 5. Form the optimal retraction and its certificate

Compute a rational basis of ker(I-T0) and a rational basis of im(I-T0) by Gaussian elimination. Power boundedness gives the direct sum, so define P to be the identity on the first basis and zero on the second. It is exactly the mean-ergodic projection of T0 by the telescoping argument. P is rational, idempotent, and feasible as the limit of convex combinations of feasible powers. In particular P fixes the anchors and left readers; it satisfies the optional restrictions.

For any feasible T,
\[
 \operatorname{rank}P=\dim\ker(I-T_0)
     \le\dim\ker(I-T)\le \operatorname{rank}T ,
\]
where the last inequality holds because a fixed vector belongs to the image. Since P itself is feasible, this is equality with the global minimum possible rank. No optimization over a determinantal variety has been performed.

Form the reduced subspace R=im P by a rational column basis U. The exact image cone is K_R=K intersect R, expressed in new coordinates by the rows ell_j U. Indeed P(K) is contained in the intersection by positivity; for z in K intersect R, Pz=z. The anchor nu lies in its relative interior since it was interior in K. The representation includes all original inequalities. Its dimension is k=rank P. Rational inverse-coordinate maps form the compressed labels and expand requested original vectors. All determinants, bases and products have polynomial binary lengths; the output includes the actual basis and retraction, not just k.

Verification: (i) check the rational LP solution and dual objective certificate, the support count and the determinant bound in Section 3; (ii) check QE=ET and the original linear constraints; (iii) check the proposed P by its action on certified bases of ker(I-T0) and im(I-T0), whose exact dimensions and direct sum are verified by rank tests. Positivity follows from the proved mean-ergodic construction. If a standalone original-row positivity witness is desired, compute the rational mean-ergodic projection of Q0 by the same basis procedure: it is nonnegative row stochastic and intertwines E and P. Check these equations directly. No expensive convergence simulation is used. Minimal rank is certified by the support theorem once, independent of how many downstream objectives are evaluated.

## 6. Canonical positive core and completeness of simplicial reduction

Let P have minimum rank k. For any feasible T, \(U=P T P\) is feasible and maps into R. If its restriction to R is not identity, then its fixed subspace is a proper subspace of R: every fixed vector belongs to R. Its mean-ergodic projection would be a feasible map of rank less than k, contradiction. Hence
\[
 PTP=P\quad\text{for all feasible }T.
\]
If Q is another minimum-rank feasible idempotent, the same argument gives QPQ=Q. (Here Q denotes a retraction on S, not the stochastic representation of earlier sections.) The restrictions Q:R_P->R_Q and P:R_Q->R_P are positive mutually inverse linear maps. They preserve all specified anchors and readers, and intertwine updates when commutation with those updates was imposed. Thus the ordered core is intrinsic up to this positive isomorphism; no claim that its embedding is unique. More generally, if T is any feasible idempotent, its restriction to R_P is a positive embedding with positive left inverse P; the smaller cone is a positive retract of its image. This proves that the core can be reused inside other admissible reduced representations.

**Corollary 1 (decide the existence of a simplicial positive reduction).** There exists a feasible positive retraction whose image cone is simplicial iff the minimum-rank retraction's image cone is simplicial. The forward implication needs proof: if a feasible idempotent T has a simplicial image, then \(T P\) restricted to R_T is a positive projection since \(PTP=P\). Its image is order-isomorphic to R_P by the positive inverse pair T and P. A positive projection of a simplicial cone fixing an interior point has a simplicial image cone. Indeed identify that cone with the nonnegative orthant, scale coordinates so the fixed interior point is all ones, and obtain a row-stochastic projection. Its fixed harmonic vectors are uniquely specified by constants on closed communicating classes; a fixed vector is nonnegative iff those constants are nonnegative, by the nonnegative transient hitting extension. Hence its positive cone is isomorphic to a nonnegative orthant. The reverse implication uses P itself. This result also covers a feasible non-idempotent map whose image cone T(K) is simplicial: \(TP\) on T(S) is a positive projection of that cone because \(PTP=P\), and T(nu)=nu is interior in T(K). Thus the minimum core decides whether *any* admissible positive reduction (not necessarily initially idempotent) can have a simplicial positive image. No assumption is made about a simpler ordinary rank versus cone geometry correspondence.

The previous original-row simpliciality recognition algorithm applies to K_R in its actual formed basis, using the interior nu and retained inequalities. In the affirmative case it provides its independent normalized dual rows and positive inverse basis, hence the canonical experiment and decoder construction. In the negative case there is no feasible positive linear reduction to a simplicial image within this contract; this does NOT rule out a universal optimum for one fixed objective or a different nonlinear/read-only realization.

## 7. Exact consequence transfer: decoder domains, moment tensors and all readers

Let D be an arbitrary specified decoder domain. An admissible finite family consists of pairs (z_l,h_l) with z_l in K, h_l in D. Require exact full vector moment anchors
\[
 \sum_l f_a(h_l) z_l=v_a
\]
for a finite supplied list of scalar functions f_a, including f_1=1 and v_1=nu. The functions may include vector-valued decoder components by taking their scalar coordinates, and higher monomials or arbitrary prescribed statistics. The retraction fixes every v_a, irrespective of how those decoder weights are computed. For any finite family of additional reader functionals
\[
 \sum_l \phi(h_l) L z_l
\]
(or any collection of such functions), replacing every label vector z_l by P z_l preserves all full moment equations and every retained reader EXACTLY:
\[
 \sum_l f_a(h_l)Pz_l=P v_a=v_a,\qquad
 \sum_l\phi(h_l)L Pz_l=\sum_l\phi(h_l)Lz_l .
\]
No convexity is needed for this equality. If actual normalized posterior values are protected, include the mass functional and affine reader rows in L; then each label's mass and normalized reader are preserved, so arbitrary objective functions of those normalized readers also agree. Nonzero masses remain nonzero. Any original feasible family maps to a reduced one; any reduced family is an original one since K_R is literally a subcone. This is an exact image equality for the full attainable set of these objectives, not merely an inequality or a change of source prior. It remains valid for minima, maxima, joint constraints, supremum risks and minimax formulations of the retained values. Include every actually required linear readout in L. If the reader family spans S*, no reduction is possible (LT=L forces T=I); this is an explicit boundary, not a hidden loss of readers.

The same applies to a whole family of priors and moment anchors by including their linear span in V; checking membership in that span is a charged linear-algebra test. For a new arbitrary anchor outside it, recheck P v=v or form a new core. It does not make arbitrary decoder functions computable; their own finite encodings, evaluation and output costs remain charged.

On a simplicial reduced cone with independent rays u_i, apply the prior objective-free theorem. The moment coordinates split into independent scalar (or specified decoder-domain) moment problems: for each i the coefficients of v_a in the positive basis must be attainable by a nonnegative scalar measure on D. Any decomposition into such measures yields the full original constrained family by weighting u_i; the exact reader identity then lifts it to the original model. If the scalar moment problems have constructive finite certificates, these are solved/verified only once per ray and reused for all downstream readers. There is no need to re-form the original multivariate cone or search over its posterior vertices.

For the prescribed scalar first-moment case D=[0,1], v_1=nu, v_2=omega, each independent ray's coordinate has mass t_i and first moment s_i. Feasibility is 0<=s_i<=t_i. Choosing deterministic decoder s_i/t_i on that ray (omit zero t_i) minimizes every convex decoder-loss moment on the reduced cone by Jensen. For nonnegative loss readers on K, this implies simultaneous minimization in the original protected reader family. For full quadratic triples, the scalar two-atom construction in the earlier manuscript gives exact rational realization using at most 2k labels. More general decoder loss minimization or scalar moment feasibility is separately charged; the theorem does not posit a solution to an arbitrary continuous moment problem. This addresses C's coefficient-risk relaxation without claiming a finite-state dynamic realization of its polynomial labels.

**Nonsimplicial example beyond a direct-sum splitting.** The cone \(t\ge|x|,\ t\ge|y|\) in three variables is pointed with four extreme rays, and its dual square has four extreme rows. With nu=(1,0,0), preserve mass t and reader x. The map (t,x,y)->(t,x,0) is positive, fixes nu and these rows, and has rank two, necessarily minimum because two independent readers are preserved. The image cone t>=|x|, y=0 is simplicial. Thus despite nonsimpliciality of the original cone and the objective-free obstruction for ALL readers, a universal optimum exists for this retained family, formed by the two ray labels of the image. Any prescribed moment anchors in the image are also preserved. This demonstrates that the minimum retraction goes beyond the previous test of the original cone's simpliciality and simple direct-sum elimination. It does not preserve the y-reader, which must be added if required.

## 8. Exact all-continuation reduction without commuting updates

Let U_1,...,U_b be supplied rational linear updates mapping K into K, with all words allowed, and let L0 be the required original linear reader rows. Compute the smallest row subspace W containing L0 and invariant under right multiplication by each U_i. Start with independent original rows; repeatedly multiply each new independent row by each U_i and insert it if independent. At most d rows enter, and each inserted row is an original row times a word of length at most d (up to an irrelevant initial indexing bound). Thus ordinary exact rational rank tests, matrix products and bit lengths are polynomial in the explicit input. No continuation word enumeration is needed. W is the full span of L0 U_w over all finite words by induction and closure. Include the mass row and its closure if normalized reads or mass preservation are part of the actual contract.

Use Theorem 1 with L a basis of W; no commutation restriction is necessary for this continuation result. P preserves W pointwise on the left. On R define the new update \(V_i=P U_i|_R\), which is positive. For every original state z in K and every finite word w=i_1...i_t, the reduced state formed by starting at Pz and applying V_i in the same order satisfies
\[
 L_0 V_{i_t}\cdots V_{i_1}Pz
       =L_0 U_{i_t}\cdots U_{i_1}z .
\]
In fact for every ell in W, ell P=ell and ell U_i belongs to W; remove each P in the expression successively from left to right. If the original update preserves mass and mass was retained, so does the reduced update. All actual words and original reader coordinates are preserved, not just one-step outputs. Positive decoding by inclusion yields a feasible original state with the same protected continuation behavior. Full reconstruction of z or of U_w z is not asserted.

Minimum dimension: suppose a competing positive linear encoding F:S->V' and positive decoding G:V'->S give a reconstructed map GF which fixes the prescribed anchors and preserves the entire continuation-reader span W. Then GF is feasible in Theorem 1, so dim V'>=rank GF>=k. The formed retraction factors through R of dimension k, attaining the bound. This is optimal for the positive encode/decode contract with exact anchor recovery and all original future readers after decoding. A representation not required to decode into original positive states, or a nonlinear/time-dependent representation, need not induce such a map and is outside the lower bound. Imposing commutation is a stronger alternative when the actual hidden dynamics must be intertwined rather than just read equivalently. If words are governed by a finite supplied control graph, a similar row closure can be defined over the direct sum of its control-indexed state spaces, but a separate proof must check allowed paths and the intended public-control memory cost.

Thus the same exact positive-core construction can remove a representation dependency for all readers, moments and continuation words, rather than a separate reduction per objective. It computes the strongest reduction within its explicit linear positive map contract.

## 9. Complexity, proof reuse and limits

Preprocessing reads the full rational row lists, anchors and readers, forms face coordinates and any required continuation closure, builds the m^2 stochastic extension LP with its determinant-scale support constraints, and solves it exactly once. Rational Gaussian elimination forms the minimal image basis and P; optional simplicial recognition supplies the independent cone chart. All bit lengths are polynomial in actual explicit input. Storage of the LP and its solution may be quadratic or larger in the number of rows; no hidden free separation oracle is used. The rank objective has been eliminated, not the need to read original data or solve an LP. No strongly polynomial bound is claimed.

For a new objective on the same protected family, validate that its anchors and readers are covered, then solve/evaluate the reduced problem with the actual decoder and objective costs. The original constraint rows still define the reduced cone. If simplicial, the scalar moment/interface proof replaces whole-cone optimization. If nonsimplicial, use the smaller exact cone with the earlier transport, grid or general algorithms as applicable. It can happen that k=d or that a reduced optimization remains hard. In particular no unrestricted polynomial-bit pricing oracle for arbitrary quadratic objectives follows. Output expansion, random sampling, representation of arbitrary scalar objectives, and exact algebraic verification are separate resources.

Antecedents: finite polyhedral duality (Farkas), row-stochastic harmonic spaces, finite-dimensional mean ergodic projection, Blackwell/Choquet simplex criteria and Plávala (arXiv:1608.05614) are established. Positive projection and minimal-idempotent semigroup theory are substantive related mechanisms. Targeted searches located mean-ergodic projections and stochastic perturbation LPs, but not a proof of this exact maximum-support minimum-rank construction in the specified original-row anchor/reader setting. Full priority comparison is pending. The proposed constructive contribution is the combination of an exact maximal-support LP, the fixed-graph constant-rank restriction theorem, a global minimal-rank certificate, canonical positive core, and exact moment/continuation transfer. Prior simplicial and tensor results retain their attribution. No numerical experiment, formal verification, empirical acceleration measurement or separately counted open-problem solution is asserted.

Review requests: test maximal support formation under lower-dimensional equality faces; check the restriction's projection trace argument in reducible and periodic cases; check semigroup closure under each included constraint; verify the minimal-core comparison and simplicial-retract implication; independently audit the reader-preservation chain for arbitrary word lengths and the positive encode/decode lower bound. The square-cone example gives an explicit falsifier of requiring original-cone simpliciality for every retained reader family. A counterexample to any stated rank or transfer claim must satisfy its exact positivity, fixed-anchor and original-reader hypotheses.

# Cyclic affine quotients by coloured axis flow and small relation spaces

11 December 2026. **WORKING_PROOF.** Written mathematics; independent review, formal verification and comprehensive priority assessment pending.

## 1. Statements

Use the common-neighbour coloured coordinate quotient of [WN] and [E6]: V=F^Omega, F=Q(t_a: original row labels a), disjoint coordinate owners E_i=F^{A_i}, h=sum_i |A_i|, with independent directions xi_i=(1,s_i). Each of the q labelled residual triples r has a projected affine vector x_r (possibly zero), with its own independent direction (1,u_r). For an original triple abc its vector before projection is

\[
(t_b-t_c)e_a+(t_c-t_a)e_b+(t_a-t_b)e_c .
\]

Let M be the residual column map modulo H=sum_i E_i tensor xi_i. The original stress nullity and potential are

\[
N=\kappa+q-\operatorname{rank} M,\qquad
P=\kappa+\max_Z\bigl(|\{r:x_r\in Z\}|+\sum_i\dim(Z\cap E_i)-2\dim Z\bigr).
\tag{1}
\]

Here kappa is the inherited common-section shift; we do not claim a new general formation theorem for non-coordinate pair closure.

Group the distinct full triple supports (all three coordinates in Omega) by connected components of their overlap-at-least-two graph. Assume each component is a clique, and call its union a cluster B_j. Distinct clusters share at most one coordinate per pair: if they had two common coordinates but no pair of triples sharing two, the second shared coordinate could occur in different supports in both clusters; we do NOT require pairwise cluster intersection <=1 in the theorems below. Only the expressly stated shared-coordinate hypotheses are used. Within any selected nonempty part of a clique the span is the entire zero-moment subspace on its union, as in [AC, §2].

**Theorem A (cyclic axis class).** Suppose every cluster has at most two marked coordinates, where its marks include all coordinates it shares with any other cluster and all its coordinates occurring in any truncated residual support of size one or two. There is no bound on the number of clusters, on the number or size of owners, on the cycles of their shared-coordinate incidence graph, or on the number of truncated residuals. Then N=P, and the exact generic rank is deterministic polynomial-bit in the explicit incidence input.

**Theorem B (trees of cyclic cores).** For full residual triples, allow a supplied partition of the clique clusters into pieces. Within each piece each cluster shares at most two distinct coordinates with other clusters of that piece. Across the pieces the bipartite incidence graph between pieces and coordinates occurring in two or more pieces is a forest. Then again N=P and a deterministic polynomial-bit rank algorithm exists. The pieces themselves may have arbitrarily large dimension, arbitrarily many cycles, and arbitrarily many external attachments at distinct coordinate lines. The supplied partition is checked in polynomial time; no promise of finding such a partition for every eligible input is made. The all-in-one-piece case includes the full-triple part of Theorem A.

**Theorem C (relation-space bound).** For arbitrary finite subspace arrangements, not restricted to affine moment quotients, generic two-direction nullity equals potential if the relation space of the subspaces has dimension at most three. More generally, after pair saturation, if the generic relation-map rank is at most two, equality holds for any relation-space dimension. This strengthens the dimension-two relation-space criterion of [E6]. As an application, under the common-neighbour reduction equality holds when the span of genuine ternary vectors after effective binary contraction and shared-axis saturation has dimension at most three. This last assertion concerns equality; the existing fixed-span rank oracle still has its own cost hypotheses.

These results remove the ambient dimension bound and, for the axis-flow classes, the acyclicity restriction. They are sufficient structural criteria, not a resolution of unrestricted CSP-0003.

## 2. Generic supported generators: a coloured flow lemma

Let V have basis e_v indexed by a finite axis set J. Each label a belongs to exactly one owner i(a) and supplies a vector y_a supported on a nonempty set S_a of axes. Zero vectors may be discarded here. Assume the coefficients are independently generic for each label and support, up to multiplying the whole vector by a nonzero scalar. Precisely, after such a scalar normalization one chosen coefficient is 1 and all the remaining coefficients are algebraically independent over a common field containing the distinct owner slopes. Singleton labels need no independent coefficient. Let U_i=span{y_a:i(a)=i}.

First compute a basis A_i of each U_i by ordinary bipartite matching between its labels and their supported axes, with each axis capacity one. A selected matching gives a nonsingular minor: in the determinant expansion different choices of one supported axis per label yield different monomials in the normalized coefficients. Conversely every nonzero minor has such a matching. Thus a maximum matching chooses independent labels spanning U_i.

Put A=union_i A_i. The rank R of sum_i U_i tensor xi_i is the maximum number of these basis labels assignable to one of their supported axes, with at most two labels per axis, and at most one of each owner per axis. Indeed expand a tensor-column minor in the private coefficients of the labels. Again different endpoint choices have distinct monomials. Each choice gives tensors e_v tensor xi_i, and these are independent exactly under the stated local capacities (any two distinct coefficient lines in a plane are independent).

The assignment is an ordinary integral flow: a unit source arc for each a, arcs of capacity greater than |A| to nodes (v,i(a)) for v in S_a, capacity-one arcs from (v,i) to v, and capacity-two arcs from v to the sink. For C subset A put k_v(C)=the number of distinct owners of labels in C supported at v. The cut formula is

\[
R=\min_{C\subseteq A}\left(|A|-|C|+\sum_v\min(2,k_v(C))\right).
\tag{2}
\]

For fixed source-side label set C, the large arcs force its neighbouring (v,i) nodes to be on the source side. At each v the cheaper choice is to pay 2 for including v or k_v(C) for excluding it. Unforced pair nodes do not improve the cut. This proves (2) by max-flow/min-cut.

**Lemma 2.1 (potential witness).** In this model the owner arrangement has N_U=P_U, and its potential has a maximizing coordinate subspace in the chosen axes.

Take a minimizing C in (2). Let J_2={v:k_v(C)>=2} and let J_i^1 contain the axes with k_v(C)=1 and unique owner i. Put Z=span{e_v:v in J_2}. The independent selected generators C_i live in the space on J_2 union J_i^1. Projecting their span off J_2 has dimension at most |J_i^1|. Therefore

\[
\begin{aligned}
\sum_i\dim(U_i\cap Z)-2\dim Z
&\ge |C|-\sum_i|J_i^1|-2|J_2|\\
&=|A|-R=N_U.
\end{aligned}
\]

The universal upper bound P_U<=N_U follows by restricting the tensor map to the intersections. The witness is defined over the spatial coefficient field, independently of the s_i. □

The proof works for arbitrary support sizes with the stated coefficient independence, not merely two-axis supports. It does not assume that arbitrary coordinate-section arrangements have independent coefficients. Rank formation and the potential witness are both combinatorial under the hypothesis.

### Multiple ownership and quotient closure for two-axis labels

For use in gluing, permit one label y_a to belong to several owners, but keep support size at most two. If a nonzero label belongs to at least two owners, its entire tensor square lies in the owner image. Let D be the span of all such labels. Quotient by D. Nullity and potential both lose

\[
\sum_i\dim(U_i\cap D)-2\dim D .
\tag{3}
\]

For nullity this is the dimension of the removed owner domain minus the removed tensor image dimension. For potential, adding each multiply-owned line to a candidate Z cannot lower its value (its two owner intersections gain at least twice the increment of dim Z); hence a maximizing witness may be taken containing D. The intersection formula in the quotient gives (3). This uses "may be chosen", not "every maximizer must contain D".

There is a simple description of the quotient by any set of labels (including unowned ones). A singleton kills its axis. A two-axis vector imposes one nonzero scalar relation between its endpoints. In each connected component of the graph of killed edges, choose a spanning tree and propagate the relations. A pin kills the whole component; otherwise its quotient is one-dimensional unless a cycle has nonunit gain, in which case it is zero-dimensional. Here "nonunit gain" means a cycle product different from the multiplicative identity of the field, not a noninvertible scalar. With independent private coefficients every cycle of distinct killed labels has product different from 1, since at least one of its private variables occurs in that cycle only once. Parallel distinct labels count as a two-edge cycle. Thus the quotient is an axis space on the unpinned tree components and isolated axes.

Every remaining label maps to zero, to a nonzero multiple of one axis, or to a combination of two surviving distinct axes with coefficient ratio equal to its original independent ratio times a nonzero function of the killed-label ratios. When both endpoints land on the same axis the coefficient sum cannot vanish identically, by its independent variable; when exactly one survives it is nonzero. The ratios on distinct surviving edges remain algebraically independent over the field of killed variables. This proves closure of the two-axis model under quotienting by arbitrary coordinate-generator lines, and under adding a label to any owner's membership. In the multiply-owned case the remaining nonzero labels have unique ownership, so (2) and (3) prove potential exactness for the original arrangement.

The rank algorithm needs only support incidence: first count the dimension of the span of killed/multiply-owned labels by these graph components, then run flow on the surviving unique labels. The tensor rank loses exactly 2dim D at a multiply-owned saturation. This also applies when some coefficient directions are independent fresh names instead of original owner names, or when some labels carry full coefficient planes from the outset. The ranks depend only on equality of coefficient directions, not on their values, provided the private coefficients remain independent over their field.

## 3. Formation of cyclic affine quotients

Fix any subset T of residual labels; write W_T=span{x_r:r in T}. First impose its full-triple relations. Within each selected clique cluster their span is the entire two-moment kernel on the selected union: if |B intersect B'|>=2, the sum of the two zero-moment spaces equals the zero-moment space on B union B', by dimensions. Induct along a connected overlap graph. This identifies the local quotient with the plane sending e_a to (1,t_a). The overall quotient is obtained by identifying copies of shared coordinate vectors in the direct sum of these local planes, with separate lines for unused coordinates. This follows by first presenting the coordinate space using copies on the local supports and identifying repeated coordinate vectors, then imposing all local moment relations.

Under Theorem A every selected cluster union contains at most two marked coordinates; include them in a pair of anchor labels p_j,q_j and complete with any private coordinate if needed. Since a selected union contains at least three coordinates, a pair always exists. If it contains two, both are shared/marked anchors; if one or zero, additional anchors are unique to this cluster. Each local plane is free on its two anchor vectors. All coordinate identifications are between anchor vectors, so the global quotient of the full-triple span has a basis consisting of the distinct anchor axes and the unused coordinate axes, with no other relations. In particular cycles of anchor identifications impose no further equations: this is simply the quotient of a direct sum of coordinate lines by equality of copies of the same line. We do not need a tree cut.

For a nonanchor coordinate a in a local plane, write its moment vector in its anchor basis:

\[
(1,t_a)=
\frac{t_{q_j}-t_a}{t_{q_j}-t_{p_j}}(1,t_{p_j})
+\frac{t_a-t_{p_j}}{t_{q_j}-t_{p_j}}(1,t_{q_j}).
\tag{4}
\]

The normalized ratio is (t_a-t_p)/(t_q-t_a), a nonconstant fractional linear function of t_a. Every such a belongs to just one selected cluster and is unmarked. Conditional on the field of all anchor t's, the t's of unused coordinates and the t's outside Omega, these private ratios are algebraically independent, by invertible fractional-linear substitutions in distinct variables.

Now impose the binary and singleton relations in T. By the marking hypothesis, any surviving coordinate of a truncated support that lies in a selected cluster is an anchor; every other one is an unused axis. A singleton pins its axis. A binary relation with surviving labels a,b and outside anchor c is

\[
e_b=\frac{t_b-t_c}{t_a-t_c}e_a.
\tag{5}
\]

These relations concern only the axes, and their coefficients lie in the conditioning field of (4), not in the private variables of the nonanchor labels. Quotient each connected component of their gain graph by tree propagation and the remaining cycle tests. Exactly as in [E6, binary gain quotient], the component gives one axis iff it is unpinned and all cycle products are 1, otherwise zero. This can be tested by storing signed exponent vectors of the irreducible differences t_v-t_c along fundamental cycles; no expanded polynomial evaluation is needed. The signs in (5) follow directly from the displayed affine circuit.

A private coordinate of (4) whose two anchor axes survive in distinct components now has ratio multiplied by a nonzero element of the conditioning field. The ratios still satisfy the independence hypothesis of §2. If its anchors merge, a nonzero scalar times the component axis remains generically, unless both are killed; if exactly one survives the image is again nonzero. All labels owned by a fixed original owner generate its image in this quotient. Every original coordinate is owned by at most one owner, even if several coordinates now lie on the same line. Hence §2 gives both exact owner potential and a polynomial-bit flow oracle for its tensor rank R(T). The quotient dimension is the number of surviving component axes; all ranks are computed without forming the rational-function coefficients.

This construction is hereditary in T. The clique condition and marking bound are checked only once on the full support family; a nonempty selected part of a clique stays a clique, and its shared or binary-touched coordinates are among its original marked coordinates. Unused labels are handled even when a whole cluster disappears. There is no enumeration over all T.

## 4. Outer residual rank and potential

Since the original owner spaces E_i are disjoint coordinate spaces, their tensor map is injective of rank h. Use the two ports x_r tensor (1,0) and x_r tensor (0,1), modulo this owner image. Their span rank on T is

\[
g(T)=2\dim W_T-h+R(T).
\tag{6}
\]

The generic residual rank is min_T(q-|T|+g(T)), by the distinct-monomial port expansion in independent residual slopes and Rado's independent-transversal theorem. The rank function g on unions of these pairs of ports is integer submodular. Thus polynomial integer submodular minimization and the oracle just constructed compute the exact rank.

For potential, let E_i' be the images in V/W_T, and let N',P' denote their nullity and potential. Then

\[
h-R(T)=\sum_i\dim(E_i\cap W_T)+N',
\]

whereas maximizing the owner part over superspaces Z of W_T gives

\[
\max_{Z\supseteq W_T}\left(\sum_i\dim(Z\cap E_i)-2(\dim Z-\dim W_T)\right)
=\sum_i\dim(E_i\cap W_T)+P'.
\]

The two quantities coincide by Lemma 2.1. Grouping the maximization in (1) by the labels whose vectors lie in Z (and, conversely, taking superspaces of each W_T) gives

\[
P-\kappa=\max_T(|T|-g(T))=N-\kappa .
\]

A zero residual label contributes one to both deficiencies, and is included in q and |T|; it imposes no spatial relation. Duplicates are retained as independent slope labels in the port formula. This proves Theorem A. Every potential witness used for owner exactness lies over the spatial row field, not an extension by s_i.

Complexity: form supports, cluster components, mark lists and axes by polynomial incidence work. For a queried T form the binary graph, choose spanning trees and compare exponent vectors of size at most polynomial in the row count, with coefficients bounded by path lengths. Calculate owner bases and tensor image rank by integral flow on polynomially many nodes and arcs. The rank values in (6) are bounded by twice |Omega|, so polynomial integer SFM in the explicit pattern size suffices. No global polynomial identity test or symbolic determinant expansion of growing order is hidden in the proof. In particular the flow evaluates the quotient rank directly even if a cut between groups of clusters shares arbitrarily many independent axes.

## 5. High-dimensional cyclic pieces joined along a line

We now prove Theorem B, for full residual supports, by extending the interface argument of [FI]. After selecting any T, within each piece construct the axis representation of §3 using only its *internal* shared coordinates as marks. No binary relations are imposed in this part of the proof. Each piece can contain many clusters; its axes are free and its private ratios have the independence property. Coordinates external to the piece need not be anchors; they may be private two-axis vectors. A coordinate shared with another piece defines the gluing line between their images. Replace each shared-coordinate star of the piece/coordinate forest by a tree of edges between its incident pieces labelled by that coordinate. The ambient is their direct-sum presentation modulo these line identifications. At each edge cut the two aggregate spaces meet in exactly the common line, because gluing a new piece along a nonzero line embeds both pieces. Each coordinate label occurs on a connected subtree of edges of its label. Thus only the separator label is shared across any edge cut.

For induction allow the following enlarged class: each piece is a quotient of its original free-axis presentation by any set of its coordinate-generator lines; local owner membership of each label is arbitrary, including multiple owners. Edges identify nonzero surviving copies of their common label, by any nonzero scalars. Quotienting the tree by any boundary label stays in this class: impose the corresponding zero in its piece, propagate across every edge whose label is killed, quotient the neighbouring piece by it, and delete zero edges. Each propagation that changes a space reduces its dimension, so this is finite. The presentation remains exact by the leaf amalgamation argument (or by imposing the additional zero relations in the direct-sum presentation). By §2 the piece quotient is of the same generic two-axis kind. Adding a coordinate label to one owner at a boundary piece also stays in the enlarged class. Zero-dimensional pieces and disconnected forests are harmless.

### Boundary independence and rank-one interfaces

We need a strengthened genericity statement: for any boundary label x of an original piece, its normalized two-axis ratios are algebraically independent over Q(t_x). If x is an anchor, all ratios are independent even over the full anchor field. If x is private, regard t_x as fixed and the two anchors of its plane as variable; its own ratio is a nonconstant rational function of the anchor parameters over Q(t_x), hence transcendental. All other private ratios are independent over the field of all anchor variables and t_x. Consequently the entire ratio family, including that of x, is algebraically independent over Q(t_x). This uses the independence of all original t's and the fact that nonanchor private labels belong to just one plane in the piece. Adding independent s_i preserves this property. After quotienting by killed labels the remaining ratios stay independent over the field of killed ratios and Q(s_i,t_x), as shown in §2. Scalar identifications on the gluing lines do not affect a transmitted coefficient subspace.

For a subtree at a cut label x, let H_1 be its owner tensor image and D_x={eta: y_x tensor eta in H_1}, in the coefficient plane. We prove that a rank-one D_x is either an original named direction xi_i or a variable line of finite slope transcendental over Q(s_i,t_x), involving only the private row variables of that side. At the root piece of this subtree, each child contributes its transmitted space at its separator. Indeed after projection modulo the root-piece spatial space the different child sides are independent, so each child contribution to a tensor supported in the root piece must lie in its interface. The root-piece intersection is exactly the sum of the local tensors and these contributions.

Inductively each child message is zero, full, a named direction or a genuinely variable line. Its private row variables are disjoint from those of the root piece and the other children. Conditional on all root-piece variables and s_i, the variable child slopes are algebraically independent: each is nonconstant in a disjoint private variable set over that field. Use fresh direction names for them. At a coordinate with two distinct directions, or with a full incoming message, saturate its square. The remaining piece calculation is exactly the rank algorithm of §2, quotienting by all such labels. Its coefficient-independence condition holds even over the field of the fresh slopes and any proposed boundary slope in Q(s_i,t_x): first use the boundary independence just proved, then the independence of each child's private slope over all piece variables. If the boundary label is killed by these saturated lines, the output interface is full. Otherwise, if a direction is already assigned at x, a one-dimensional output is that line. If no direction is assigned, test whether adjoining the vector y_x tensor eta increases rank. For a proposed eta over the common field Q(s_i,t_x) distinct from every named direction (including the vertical line), the rank test is the same for every such distinct direction: the flow depends only on direction equalities. These directions are also distinct from all variable child slopes. If one such eta belonged to the interface, then two distinct such eta would, forcing full dimension. Hence a one-dimensional interface defined over the common field must be an original named direction. Otherwise its slope is a nonconstant rational function in private row variables, hence transcendental over the common field, with finite slope (the vertical line is defined over that field). This proves the claimed classification by induction, including when a root piece has no children.

For opposite sides, the two rational-function fields intersect in the common field Q(s_i,t_x). Therefore their rank-one interfaces coincide only when both equal the same named direction. The result is not a statement that every rank-one interface is named, or that arbitrary higher-dimensional boundary spaces are transverse.

### Potential gluing

The base case of a single (possibly quotiented and enlarged) piece has exact potential by §2. For an edge cut use notation V_1,V_2, common line L, U_{i,j} the two owner subspaces, U_i=U_{i,1}+U_{i,2}. Write N_j for side nullities, D_j for the two transmitted coefficient spaces, d_j=dim D_j, d12=dim(D_1 intersect D_2), and c for the number of owners containing L on both sides. The dimension identity is

\[
N=N_1+N_2+d12-c.
\tag{7}
\]

Both pieces of the cut have fewer nodes. Their quotients by L have exact potential by closure and induction. Writing f_j(Z)=sum_i dim(Z intersect U_{i,j})-2dim Z, the quotient intersection formula gives

\[
\max_{Z_j\supseteq L} f_j(Z_j)=N_j+d_j-2.
\tag{8}
\]

Indeed the quotient owner domain loses c_j=sum_i dim(U_{i,j} intersect L), its image loses d_j, and its potential equals the maximum in (8) plus 2-c_j. As in [FI, §4], there are three cases. If dim(D_1+D_2)=2, take constrained maximizers in (8) and sum them. Their overlap is L and exactly c dimensions are lost from the sum of the side owner intersections. Hence the global potential is at least N_1+N_2+d_1+d_2-2-c=N. If dim(D_1+D_2)<=1 and d12-c<=0, take ordinary side maximizers. By (8) neither contains L, so they have trivial intersection and their sum has potential at least N_1+N_2>=N.

The remaining case is D_1=D_2=xi_i and c=0. On each side whose owner i lacks L, enlarge it by L. The image does not change and nullity increases by one. Exactness for the enlarged side by induction gives a maximizer Z_j with original value N_j and one extra intersection dimension; by (8) it misses L. Hence there exists z_j=u_j+ell in Z_j with u_j in U_{i,j}, fixed nonzero ell in L, and z_j not in U_{i,j}. A side whose owner already contains L uses an ordinary maximizer, also missing L. At least one side lacks L. If both lack it, z_1-z_2 is an additional vector in the global i-intersection; if just one lacks it, its z_j is that extra vector. In either case it is not in the direct sum of the original side intersections, by unique decomposition in Z_1 direct sum Z_2. The potential of the sum is at least N_1+N_2+1=N. This proves exactness by induction. All witnesses can be taken over the spatial field: the base coordinate witnesses, saturation lifts, quotient and enlargement operations are over that field, and ell and the z_j can be chosen there. No dependence on the owner slopes is required in the potential maximization.

### Rank formation

Traverse the tree of pieces bottom-up. At a root piece compute its local image B including child contributions by the flow/saturation algorithm of §2. If the child image ranks are R_j and their interface dimensions d_j, the aggregate image rank is sum_j(R_j-d_j)+dim B, by projection outside the root piece. The outgoing dimension is computed by adjoining the boundary square and comparing ranks. If it is one, test adjoining each named direction at that label: if a test leaves rank unchanged, send that name; otherwise send a fresh variable tag. The preceding classification proves the tag is valid and independent of private tags in other children. No rational expression for a transmitted slope is formed. Every rank query is a polynomial-size flow and generic gain-component calculation. The ambient quotient dimension is the sum of piece-axis dimensions minus one per tree edge, with unused coordinates as extra lines.

The piece partition and its forest property are checked on the supplied full support family. For every selected T the conditions remain true; an empty piece can be discarded. Apply (6) and the potential grouping exactly as in §4. This proves Theorem B. In particular a cyclic piece can receive many attachments at different private coordinates, even if an individual cluster has more than two *external* shared labels. We require no ambient dimension bound on a piece. The truncation allowance of Theorem A has not been extended to arbitrary binary relations crossing pieces; their common outside anchors could invalidate the private-field separation used here.

## 6. Exact example and obstructions

Take b>=5 cyclic clusters, with unowned x_1,...,x_b and private a_{j,k}, 1<=j<=b, 1<=k<=3, cyclic indices. Each cluster consists of the triples {x_j,x_{j+1},a_{j,k}}, each repeated twice with independent residual labels. Give a_{j,1},a_{j,2},a_{j,3} to the distinct owners j,j+1,j+2 modulo b. There are 4b spatial coordinates, h=3b and q=6b residual labels. Each cluster has exactly two marked coordinates, and their incidence graph contains a cycle, so Theorem A applies but the forest criterion of [FI, Theorem A] does not.

For T equal to all residual labels, the moment quotient is free on the b shared axes. Thus dim W_T=3b. Its tensor owner image has rank 2b: assign the first two private labels of cluster j to axis x_j, with distinct owners. The corresponding 2b tensor generators are independent by §2, filling the target. Then g(T)=6b-3b+2b=5b. Every support is repeated twice, so its two residual columns span its whole two-port space; the residual rank is exactly g(T)=5b. Its nullity is b, and the full spatial potential witness gives h+q-2(4b)=b independently.

This is an original rank-two completion pattern: add two common neighbours p,q and for every owner its exceptional column with support {p,q} union its three private coordinates. Pair intersections of exceptional supports are just p,q, so the common-section shift is zero. There are 4b+2 rows, 7b columns, 23b observations, and N=P=b, rank=22b. At b=5 the quotient dimension is five, 115 observations and rank 110. All are hand derivations. Taking arbitrarily large b removes the quotient dimension bound. Cutting alternating clusters in such a cycle can give arbitrarily many shared axes; the rank oracle does not require bounded separator dimension.

Boundary obstructions:
- With three shared coordinates in a plane, the shared vectors satisfy an affine relation, so treating them as three independent axes is wrong. For example take four full triples 123,145,246,356 on six coordinates, each pair meeting in one coordinate. Every cluster has three shared coordinates. In the generic affine code their four circuits are independent: use the generic-section rank criterion of [E6, closure oracle], since every subfamily of k triples has at least k+2 rows. Thus the quotient dimension is two, not the six independently counted shared axes. This refutes the unrestricted free-axis presentation, not potential equality itself. The generic-section theorem is only used to justify this illustrative dimension computation.
- Independent coefficients in §2 cannot be replaced by arbitrary nonzero coefficients: the three vectors e_1-e_2, e_2-e_3, e_3-e_1 have an endpoint matching of size three but span dimension two. In the actual affine binary quotient equal outside anchors give exactly such balanced cycle relations, which is why (5) is explicitly contracted before using flow.
- A tree of pieces with two or more independent spatial separator lines is not covered by the line composition proof. Theorem A avoids such cuts in its global free-axis regime; it does not assert that every higher-dimensional boundary image admits the same four-message classification.
- The previous note [AC, §7] describes its Theorems 1 and 3 as incomparable. For triples under Theorem 1's disjoint-or-at-least-two-overlap condition, two-overlap adjacency is transitive: two subsets of size at least two in the middle triple meet, hence the two other triples cannot be disjoint, and the forbidden singleton intersection forces a two-overlap. Thus those components are cliques and disjoint across clusters. Theorem 3 includes Theorem 1's class, not an incomparable class. This is a scope correction, also independently noted in [E6-v2]; the proofs and all earlier bytes remain preserved at their pinned commits.

## 7. A separate relation-space theorem

For an arbitrary arrangement U_i in V over an infinite field of characteristic zero, replace V by their sum. Put

\[
\mathcal R=\ker(\bigoplus_i U_i\longrightarrow V),\qquad d=\dim\mathcal R,\qquad
A_i=\pi_i:\mathcal R\longrightarrow V
\]

with coordinate projections, and let r_0 be the generic rank of sum_i s_i A_i. The generic tensor nullity is d-r_0. The potential also equals

\[
P=\max_{X\le\mathcal R}\left(\dim X-\dim\sum_i A_i X\right).
\tag{9}
\]

For one inequality take X to be the relation space on the intersections with a candidate Z, which has dimension at least sum_i dim(Z intersect U_i)-dim Z and projection sum inside Z. Conversely take Z=sum_i A_i X; the sum map on the intersections onto Z has kernel containing X. This proves (9) over the base field.

Iterate pair saturation, quotienting by the span D of pair intersections. This preserves N-P by (3), and terminates with pairwise disjoint subspaces (each strict step reduces ambient dimension). It cannot increase d: the domain dimension falls by sum_i dim(U_i intersect D), and the span dimension by dim D. Since D tensor F^2 is in the image, the former sum is at least 2dim D. Thus in the terminal arrangement the relation dimension is at most the initial one.

Suppose now the U_i have pairwise zero intersection. If some A_i has rank r_0, then for every j the matrix A_i+A_j has rank at most r_0 (specialize the generic coefficients). Its kernel is ker A_i intersect ker A_j, since the two images are disjoint. It follows that ker A_i is contained in every ker A_j. But the coordinate projections are collectively injective on the relation space, so ker A_i=0. Hence r_0=d, and N=P=0. In particular, if d>r_0 there is no generator of rank r_0.

If r_0<=2 and d>r_0, every A_i has rank at most one (rank zero for r_0=1 is impossible by collective injectivity unless the relation space is zero). Write the nonzero ones as v_i f_i, with vectors v_i and linear functionals f_i on the relation space. The generic rank is the maximum number of labels independent in both the vector matroid of the v_i and that of the f_i: Cauchy--Binet gives distinct squarefree monomials for common independent sets. By the matroid intersection min--max theorem it equals min_J(rank(v_J)+rank(f_{I\setminus J})). For a minimizing J take X=intersection_{i outside J} ker f_i. Then dim X=d-rank(f_{I\setminus J}) and sum_i A_iX lies in span(v_J). Equation (9) yields P>=d-r_0=N, hence equality. Zero maps may be omitted. This is an elementary shrunk-subspace witness for the rank-one generated case. If r_0=d the equality follows immediately from P<=N.

For d<=3 either r_0=d or r_0<=2. Apply the preceding result after pair saturation to prove Theorem C. No classification of bounded-rank matrix spaces is needed. A necessary condition for a gap in a terminal pair-disjoint arrangement is now d>=4, r_0>=3, every projection rank strictly below r_0, and at least one projection of rank>=2. This does not exclude higher relation dimensions; the earlier five-block skew obstruction has relation dimension six before any elimination of complementary owner directions.

For the stated ternary-span application, use the common-neighbour quotient and binary contraction as in [E6]. After quotienting by the binary span the owners are coordinate spaces; quotient the axes touched by at least two owners, a square saturation that remains valid after also quotienting by the remaining ternary span. The surviving owners before that last quotient are disjoint, with direct sum L_0. If D_0 is the remaining ternary span of dimension <=3, their relation space after quotient is a quotient of D_0 intersect L_0: lift a relation to a tuple in the original direct sum whose sum lies in D_0. Its dimension is at most three. For every queried subset this same bound holds when the global remaining ternary span has that bound. Theorem C gives termwise potential exactness; restore the common shifts and use (1) and (6). This argument does not require a separate efficient representation oracle for arbitrary low-dimensional non-coordinate closure. The fixed-span PIT method in [E6] supplies a rank algorithm under its own stated hypotheses; we do not claim its removal here.

## 8. References and limitations

- [AC] *Affine-cluster coloured rank for generic rank-two completion*, repository commit 50657f2071e23c4e9207e6fd376599aa5ea1ff15, §§2--7.
- [FI] *One-dimensional interfaces: potential exactness on affine forests of unbounded dimension*, repository commit d827da5954388f6ee465ddbfe3c109197e6150a3, §§2--7. The line gluing proof, base moment quotient and hereditary method are antecedents; the high-dimensional piece interface proof and coloured flow are the new bridge.
- [WN] *Exact three-exception quotient formula with affine-motion correction*, repository commit 5a80b73b36a0da9336dcd548c4321f8349069e9b, §§9.10--9.12.
- [E6] *Gain-graph quotients and bounded ternary cores in rank-two matrix completion*, repository commit 98ee9be5c9f7fc5a6eda1f4db4c23b526a4fb45a.
- [E6-v2] *Combinatorial closure and gain-graph quotients in rank-two matrix completion*, repository commit d4aed75e6928820832334ade5018fdbcd7999626. Its projection ranks, two-owner port splitting, arbitrary binary gain oracle, non-ground closure and three-row separator theorem are complementary independent work. The present flow relies instead on independent private interpolation ratios; in particular a full triple may touch three owners.
- Brakensiek, Chen, Dhar, Zhang, *From Random to Explicit via Subspace Designs With Applications to Local Properties and Matroids*, arXiv:2510.13777v1, §5.
- Rado, *A theorem on independence relations*, Quarterly Journal of Mathematics 13 (1942), 83--89; Edmonds, *Matroid intersection*, Annals of Discrete Mathematics 4 (1979), 39--49.
- Schrijver, *A combinatorial algorithm minimizing submodular functions in strongly polynomial time*, JCT B 80 (2000), 346--355; Iwata, Fleischer, Fujishige, *A combinatorial strongly polynomial algorithm for minimizing submodular functions*, JACM 48 (2001), 761--777.

AI-assisted original written mathematics. No local mathematical code, solver, proof assistant, compiler, experiment or numerical test was executed. The unrestricted higher-dimensional gluing of correlated shared coordinates, non-coordinate pair closure, and global deterministic independence remain open here. The proofs are offered for independent scrutiny, not as certified global resolutions or definitive priority claims.

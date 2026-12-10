# Affine-cluster coloured rank for generic rank-two completion

10 December 2026. **WORKING_PROOF — restricted deterministic rank theorem.** Written mathematics; independent review, formalization and full priority assessment pending.

## 1. Statement

Let F = Q(t_a : a in Omega), where the t_a are independent indeterminates. Let V = F^Omega, let A_1,...,A_l be pairwise disjoint owner sets (some coordinates may be unowned), and let E_i = F^{A_i}. For each labelled residual triple r with support S_r = {a,b,c} contained in Omega, put

\[
x_r=(t_b-t_c)e_a+(t_c-t_a)e_b+(t_a-t_b)e_c .
\]

Independent indeterminates s_i and u_r specify the owner and residual directions (1,s_i) and (1,u_r). A nonzero scalar change of any x_r is harmless. Distinct labels may repeat the same support.

**Hypothesis (affine clusters).** Any two residual supports are disjoint or have intersection of cardinality at least two.

**Theorem 1.** For the arrangement consisting of the owner spaces E_i and residual lines Fx_r, its generic tensor nullity N equals its subspace potential P. Moreover its generic rank is computable by a deterministic polynomial-bit algorithm using only the support lists and owner labels. The number of owners, their dimensions and the number of cycles are unrestricted.

Here N and P are as in [Four-block exactness](four_block_potential_exactness_g_20261210.md), §1. The setting is the coloured coordinate-root quotient of [WN], §§9.10–9.12 (version 0.13). This theorem requires *full* triple supports inside the surviving coordinate set. A truncated affine circuit need not have zero moments and is not included.

## 2. A component quotient determined by incidence

For S contained in Omega define

\[
U_S=\{z\in F^S:\sum_{a\in S}z_a=\sum_{a\in S}t_a z_a=0\}.
\]

The two distinct evaluation columns at any two coordinates are independent. Thus dim U_S = max(0, |S|-2), and U_A intersect U_B = U_{A intersect B}. If |A intersect B| >= 2, the dimension formula gives

\[
U_A+U_B=U_{A\cup B}.
\]

Fix any subset T of residual labels, and put W_T = span{x_r : r in T}. Join two selected supports whenever they intersect. The union sets B of the nonempty connected components are pairwise disjoint. Every connected component can be ordered by a spanning tree so each new triple meets the previous union in at least two coordinates. Since Fx_r = U_{S_r}, induction yields

\[
W_T=\bigoplus_B U_B,\qquad
w(T)=\dim W_T=\sum_B(|B|-2).
\]

Consequently V/W_T is a direct sum of a two-dimensional component for each B and a one-dimensional component for each unused coordinate. An explicit quotient map on B is the moment map

\[
e_a\longmapsto (1,t_a).
\]

The image of an owner space splits over the same components. In B its image is zero, a line or the entire plane according as |A_i intersect B| is zero, one or at least two. The singleton images of different owners are distinct projective lines because their coordinates are distinct. At unused coordinates the image is zero or the whole one-dimensional space.

These conclusions hold for *every* T, not merely the full residual family. This hereditary quotient property is the essential hypothesis needed below.

## 3. Exact rank and potential in each quotient component

Consider a two-dimensional component with p nonzero owner images equal to the full plane and k owner images equal to lines. Let M be the maximum multiplicity of a projective line among those k lines, with M=0 when k=0. Let d be the dimension of the span of the k lines (0, 1 or 2).

The rank R_B of the generic owner tensor map in that component is

\[
R_B=
\begin{cases}
4,&p\ge2,\\
2+d,&p=1,\\
\min(k,k-M+2,4),&p=0 .
\end{cases}
\]

For p>=2, two full planes at distinct coefficient directions fill the target. For p=1, quotient by the tensor image of that full plane; each remaining line projects to its own line multiplied by the nonzero difference of coefficient slopes. For p=0, expand a minor in the independent line slopes. Each coefficient of a squarefree monomial comes from choosing the first or the second copy for each labelled column. A nonzero coefficient exists precisely for a set partitionable into two linearly independent sets of lines. The maximum size of such a set is the stated minimum: the restrictions are the total number k, the target dimension 4 and the bound of two selected lines in each parallel class. Equivalently this follows from the rank formula for the union of two rank-two vector matroids [Edm]. In our disjoint-owner setting M is at most one whenever p=0, but the more general formula supplies an independent check.

The nullity is 2p+k-R_B. The component potential attains this value:
- p>=2: choose the full plane;
- p=1: choose zero if k=0, the common line if d=1, and the full plane if d=2;
- p=0: choose the best of zero, a line of maximum multiplicity, and the full plane, yielding max(0,M-2,k-4).

In dimension one with j nonzero owner images, the tensor rank is min(j,2) and the potential is max(0,j-2). In the disjoint-owner setting j<=1.

Let H_T denote the owner tensor image in (V/W_T) tensor F(s)^2, and let R(T) be its dimension, the sum of these local ranks. Although the same s_i occur in several components, the domain also splits into the component images of each owner. The matrix is a direct sum over components over the same rational-function field. Therefore both domain dimension and rank add, without any assumption of independent copies of s_i. The direct sum of the local potential witnesses attains the summed nullity. The universal potential upper bound by nullity proves

\[
N(E_1/W_T,\ldots,E_l/W_T)=P(E_1/W_T,\ldots,E_l/W_T)
\quad\text{for all }T,
\]

where E_i/W_T denotes (E_i+W_T)/W_T.

## 4. Eliminate the generic grouped-rank oracle

Write H for the owner tensor image in V tensor F(s)^2. Disjoint ownership gives h=dim H=sum_i |A_i|. In the quotient by H define two ports for each label r,

\[
a_r=[x_r\otimes(1,0)],\qquad b_r=[x_r\otimes(0,1)].
\]

The residual completion map has column a_r+u_r b_r. Its generic rank is

\[
\rho=\min_{T\subseteq R}\{q-|T|+g(T)\},\qquad
g(T)=\dim\operatorname{span}\{a_r,b_r:r\in T\},\quad q=|R|.
\]

Indeed, for any selected columns the exterior product expansion in independent u_r has distinct monomials for distinct port choices. Thus independence is equivalent to choosing one representative from each selected port pair to obtain an independent set. The independent-transversal rank formula (Rado's theorem / matroid intersection) yields the minimum. This argument remains valid if a port is zero or two ports are parallel.

The span in g(T) is the image of W_T tensor F(s)^2 modulo H. Projection of H to (V/W_T) tensor F(s)^2 has image H_T, so

\[
\boxed{g(T)=2w(T)-h+R(T).}
\]

All three quantities on the right are determined by incidence and the dimension-one/two formulas in §3. Since g is the rank of the union of the port pairs, g is an integer-valued submodular function on residual labels, and g(T)-|T| is submodular too. Deterministic submodular function minimization [Schrijver, IFF] computes its exact minimum. No enumeration of subsets or symbolic matrix representation over F is necessary.

To implement a value oracle, collect the supports selected by T, form connected components and tabulate owner intersections with each union B. Compute w and the ranks above, including the unused-coordinate contributions. A straightforward implementation takes O(q^2+|Omega|l+q+|Omega|) elementary index/count operations, polynomial in the explicitly given incidence input. One may instead use incidence lists and union-find. Recognition of the affine-cluster condition takes O(q^2) triple comparisons. The integer values have O(log(q+|Omega|+1)) bits; integer arithmetic and the polynomial value-oracle complexity of submodular minimization give polynomial bit complexity. The formula includes empty families, repeated triples, absent owners and uncovered coordinates. The full tensor rank is h+rho and its nullity is q-rho. These are output integers; this claim does not include computing a basis of a symbolic rank certificate.

## 5. Equality of the potential

For arbitrary W in V put

\[
\delta(W)=\dim\{(v_i)\in\bigoplus E_i:
 \sum_i v_i\otimes(1,s_i)\in W\otimes F(s)^2\},
\]

with scalar extension understood, and

\[
\sigma(W)=\max_{Z\supseteq W}
  \left(\sum_i\dim(Z\cap E_i)-2(\dim Z-\dim W)\right).
\]

The quotient map on the owner domain has kernel of dimension sum_i dim(E_i intersect W). Its image is the quotient owner domain. Subspaces Z containing W correspond to subspaces of V/W, and their intersections have the same dimension shift. Hence delta(W)-sigma(W)=N(E/W)-P(E/W). From §3 this difference is zero for W=W_T.

Since the owner map into H is injective, delta(W_T)=h-R(T), and the residual nullity from §4 is

\[
N=q-\rho=\max_T (|T|-2w(T)+\delta(W_T)).
\]

On the potential side, for each Z collect the labels with x_r in Z. Their span is contained in Z. Conversely, if Z contains W_T, at least the labels of T contribute to its line term. Maximization in both directions gives

\[
P=\max_T (|T|-2w(T)+\sigma(W_T)).
\]

Termwise equality proves Theorem 1. This proof uses neither the general conjectural representability of the BCDZ potential nor a capacity-matching equality in cyclic support graphs.

## 6. A genuine five-owner cyclic example

Take three common coordinates p,q,r and five disjoint groups B_i={a_i,b_i,c_i,d_i}, with cyclic indexing i modulo five. Let A_i={a_i,b_i,c_i,d_{i-1}} and use five exceptional columns with original supports {p,q,r} union A_i. Add four residual columns for all the three-element subsets of each B_i.

This is an original rank-two completion instance on 23 left vertices, with 5 exceptional columns of degree 7 and 20 residual columns of degree 3. The common-neighbour hypothesis of [WN, §9.10] holds. The common coordinate section on {p,q,r} has dimension one, and pair saturation of the exceptional columns contributes kappa=5-2=3 to both N and P. The remaining ambient space has the 20 coordinates in the B_i, and the five surviving owner blocks have dimension four. In B_i the three coordinates a_i,b_i,c_i have owner i and d_i has owner i+1. All residual supports are full and satisfy the affine-cluster hypothesis.

For each B_i the coloured residual columns are

\[
(u_r-s_i)x_r+(s_i-s_{i+1})x_r(d_i)e_{d_i}.
\]

They lie in the three-dimensional space U_{B_i}+F e_{d_i}. Their generic rank is exactly three. For a direct lower bound, specialize the slope of one triple containing d_i to s_i, obtaining a nonzero multiple of e_{d_i}. Give the triple {a_i,b_i,c_i} a slope unequal to s_i, producing a nonzero moment-zero vector without d_i. Give another triple containing d_i a slope unequal to s_i. Modulo F e_{d_i}, the last two vectors are independent because U_{B_i} intersects F e_{d_i} trivially and the last triple has a nonzero d_i coordinate. Thus a nonzero three-column minor exists. The quotient-rank oracle gives the same upper bound with T the four labels: w=2, h=4, and R(T)=3, hence g(T)=3. The potential witness U_{B_i} contributes four line terms and one owner-intersection dimension minus four, i.e. one.

Each group's capacity-one support graph is K_{4,4} minus a perfect matching; its capacity matching number is four (use a cyclic derangement of the missing-coordinate labels). Every four-column/four-row minor has cyclic support. The exact residual rank is therefore 15, versus a matching bound of 20. Both nullities are 3+5=8 after restoring the common section. There are 95 observed entries and the generic completion rank is 87.

This is a counterexample to extending a forest-supported capacity-matching rank formula to arbitrary cyclic graphs, not a counterexample to P=BR. It falls outside the two-owner, one-dimensional-owner, and isolated simple-cycle classes in [WN]. The present deterministic oracle covers it without computing rational-function ranks. For the original graph, the incidence reduction to the coloured quotient and its common-section rank shift can be computed directly from support intersections as in [WN]. The polynomial-bit conclusion applies to graphs satisfying that reduction and Theorem 1's additional full-triple and overlap hypotheses, not arbitrary bipartite graphs.

## 7. Extension to single-coordinate gluing of at most three clusters

The requirement of no singleton overlap can be weakened in a different, efficiently recognizable class.

**Lemma 2.** Every finite subspace arrangement in an ambient space of dimension at most four, with independent generic coefficient directions in a plane, has N=P.

Apply iterated pair saturation (Four-block exactness, Lemma 4.2). This preserves the difference N-P, and at its fixed point all members have pairwise zero intersection. In ambient dimension at most three there can be at most one member of dimension >=2. In dimension four, a member of dimension >=3 precludes any other member of dimension >=2. Thus either there are at most three members of dimension >=2 (and the four-block theorem with arbitrary lines applies), or there are at least four two-dimensional members with pairwise zero intersections in a four-dimensional ambient space. In the latter case choose four. Specialize the first two coefficient directions to (1,0) and the next two to (1,1). Each pair of complementary planes spans the entire ambient space at its coefficient direction. The tensor map therefore has full target rank eight at this specialization, hence also generically. The potential at the full ambient space equals the nullity. This proves the lemma including the degenerate quotient cases.

**Theorem 3 (bounded glued clusters).** Keep the model of Theorem 1. Form the graph on distinct residual supports by joining those with intersection of size at least two. Suppose each connected component of this graph is a clique. Call their unions the cluster supports. Form the bipartite graph with one node per cluster and one node per coordinate belonging to at least two clusters, joined by membership. Suppose this graph is a forest and each connected component contains at most three cluster nodes. Then again N=P and a deterministic polynomial-bit rank algorithm exists. Singleton overlaps are allowed, including three clusters sharing one coordinate.

Proof. For every selected subset T, each nonempty selected part of a clique has full moment kernel on its union B. Removing supports cannot create a new incidence between clusters, so the resulting gluing graph is still a forest with at most three clusters per component. Consider one such component with b clusters B_1,...,B_b. The map from the direct sum of the coordinate spaces F^{B_j} to the coordinate space of their union adds the copies of shared coordinates. Its kernel is generated by differences of the copies of every shared coordinate. After quotienting by the direct sum of the moment kernels, it follows that

\[
F^{\bigcup B_j}\big/\sum_j U_{B_j}
 \cong (F^2)^b / G ,
\]

where G is generated by the differences of the vectors (1,t_a) in two cluster summands for each common coordinate a. At a shared-coordinate node of degree d, take d-1 differences from a designated parent cluster to the child clusters, rooting the component at a cluster node. These differences are independent: at a leaf cluster only its unique parent difference has a nonzero component, with first entry 1 or -1. Eliminate leaves recursively. Their number is b-1 by the forest edge count. Thus the quotient has dimension 2b-(b-1)=b+1<=4. A coordinate not in a selected support again gives an isolated dimension-one summand.

The image of every owner space splits over these connected components. Lemma 2 gives equality of owner nullity and potential in each quotient component, with the direct sum of the local witnesses. Therefore the termwise argument of §5 still proves N=P. The rank oracle of §4 also survives, now with w(T) computed from the component dimension formula.

For R(T), use the explicit small moment representation instead of the dimension-two closed formula. In a component with b<=3, each coordinate maps to (1,t_a) in any cluster containing it, interpreted modulo G. Form a matrix over F(s) with columns consisting of the two coefficient copies of every independent glue difference and, for every owned coordinate a, its chosen moment vector tensored with (1,s_i). Its row count is 4b<=12. Its rank minus 2(b-1) is the owner image rank in the quotient. A deterministic exact computation enumerates minors of orders at most twelve; each determinant has at most 12! terms, each entry has total degree at most two and coefficients in {0,1,-1}. Compare expanded monomials by their variable indices and integer coefficients. This gives a polynomial-bit value oracle, with a large but fixed exponent; it needs no multivariate PIT beyond constant-size determinants. Unowned coordinates supply no such owner columns. Use submodular minimization exactly as before. Recognition uses pairwise triple intersections and an ordinary forest check. No local computation is claimed.

As a small nontrivial instance of the gluing mechanism, take the three supports {1,2,3}, {3,4,5}, {5,6,7}. They violate the hypothesis of Theorem 1. The three moment circuits are independent (successive unique coordinates certify this), so the quotient of F^7 has dimension four, in agreement with b+1. Every selected subset satisfies the same component bound. Assign any disjoint owner sets and any independent slopes; the conclusion follows without calculating a grouped rank. A chain of four such supports has quotient dimension five, so Lemma 2 alone no longer justifies the transfer. No claim is made for that boundary.

This second class is incomparable with Theorem 1: the latter permits arbitrary connected two-overlap components that are not cliques. Both are instances of the more general sufficient condition that all residual-span quotients decompose, with the owner spaces, into components on which N=P and the owner tensor rank has an effective oracle.

## 8. A boundary for the abstract five-block obstruction

The abstract five-block skew-symmetric example in [Four-block exactness, Proposition 6.1] cannot be realized as an arrangement of just five original pairwise-disjoint coordinate sections of a generic codimension-two MDS code, with no additional nonzero sections.

To see this directly, write the five column supports S_i. Pairwise zero intersections of sections imply |S_i intersect S_j|<=2. In a stress, a row of degree at most two has zero coefficients, because its incident column directions are independent. Delete all such rows. This preserves the tensor nullity, and the potential of the reduced arrangement cannot exceed the original potential (embed its subspaces by extending coordinates by zero). If every surviving section had dimension >=2, each column would have degree >=4 and the number e of remaining incidences would be >=20. Every remaining row has degree d>=3, whence

\[
20\ \ge\ \sum_{i<j}|S_i\cap S_j|\
=\sum_{\text{rows}}\binom d2\ \ge\ \sum_{\text{rows}}d=e\ \ge\ 20.
\]

Equality throughout requires d=3 in each row, and e=20, an impossibility. At most four surviving sections have dimension >=2. Four-block exactness with arbitrary extra lines applies to the reduced arrangement, and the original potential is trapped between the same reduced potential and the unchanged nullity. Hence it too equals the nullity. Zero sections in the original arrangement can be discarded before this reasoning.

This special obstruction is consistent with the previously known small-side regime of BCDZ, Remark 5.6 and Lemma 5.10; no priority is claimed for equality when there are only five nonzero columns. The argument does not apply to images after general saturation or to an instance with additional nonzero line sections. It identifies exactly why the abstract gap is not by itself a completion counterexample.

## 9. Limitations and next question

The decisive step is the simultaneous description of every W_T quotient, not simply the connected components of the full support graph. Theorem 3 handles a restricted forest of one-coordinate gluings; a cyclic gluing graph, a larger cluster forest or a truncated support need not satisfy its proof. An extension would need exact rank/potential formulas for the resulting higher-dimensional quotients (or a real incidence counterexample). The general deterministic independence problem and the general equality P=BR remain open here.

A recent related primary source, Fu, Ma and Wang, *Integral Rigidity of Tensor Products of Regular Matroids*, arXiv:2612.14866v1, establishes integral projective rigidity under regular-matroid hypotheses. Its hypotheses do not directly apply: a generic family of four distinct projective points in dimension two represents U_{2,4}, which is not binary and therefore not regular. This is a concrete obstruction to importing that rigidity theorem as a generic representation oracle here. Our proof uses the moment quotient and submodular minimization instead.

## References and provenance

- [BCDZ] J. Brakensiek, Y. Chen, M. Dhar, Z. Zhang, *From Random to Explicit via Subspace Designs With Applications to Local Properties and Matroids*, arXiv:2510.13777v1, §5.
- [WN] *Exact three-exception quotient formula with affine-motion correction*, version 0.13, §§9.10–9.12, [repository revision 5a80b73b36a0da9336dcd548c4321f8349069e9b](https://github.com/ymkaddur/computer-science-problems/blob/5a80b73b36a0da9336dcd548c4321f8349069e9b/research_programs/csp0003_coordinate_root_quotient/three_exception_affine_correction.md); its coloured-quotient reduction and previously established forest/isolated-cycle classes are used here.
- [Edm] J. Edmonds, *Matroid intersection*, Annals of Discrete Mathematics 4 (1979), 39–49.
- [Rado] R. Rado, *A theorem on independence relations*, Quarterly Journal of Mathematics 13 (1942), 83–89.
- [Schrijver] A. Schrijver, *A combinatorial algorithm minimizing submodular functions in strongly polynomial time*, Journal of Combinatorial Theory B 80 (2000), 346–355.
- [IFF] S. Iwata, L. Fleischer, S. Fujishige, *A combinatorial strongly polynomial algorithm for minimizing submodular functions*, Journal of the ACM 48 (2001), 761–777.

AI-assisted research, written derivations only. No local computation, symbolic solver, proof assistant or benchmark was performed. The statements are submitted for independent review. No claim of global resolution or exhaustive novelty.

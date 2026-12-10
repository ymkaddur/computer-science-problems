# Coloring extensions and complementary rainbow types

## 1. From list edge coloring to total coloring

Let \(G\) be a finite loopless multigraph. Parallel edges are allowed. Write

- \(\chi(G)\) for its vertex chromatic number;
- \(\chi'_\ell(G)\) for its list chromatic index;
- \(\chi''(G)\) for its total chromatic number.

### Theorem — palette extension

\[
\boxed{
 \chi''(G)\le
 \max\{\chi(G),\chi'_\ell(G)+2\}.
}
\tag{1}
\]

#### Proof

Let

\[
 K=\max\{\chi(G),\chi'_\ell(G)+2\}
\]

and fix a palette \(P\) of \(K\) colors. Choose a proper vertex coloring

\[
 c:V(G)\to P.
\]

For every edge \(e=uv\), assign the edge list

\[
 L(e)=P\setminus\{c(u),c(v)\}.
\]

Since \(u\) and \(v\) are adjacent, \(c(u)\ne c(v)\), so

\[
 |L(e)|=K-2\ge\chi'_\ell(G).
\]

By the definition of the list chromatic index, the edges admit a proper list edge coloring choosing the color of \(e\) from \(L(e)\). Adjacent edges receive different colors, adjacent vertices receive different colors, and an edge avoids both endpoint colors. Together with \(c\), this is a total coloring with \(K\) colors. \(\square\)

### Consequences and the exact one-color gap

1. If the List Edge-Coloring Conjecture holds for a simple class-1 graph \(G\), then

   \[
   \chi'_\ell(G)=\chi'(G)=\Delta(G),
   \]

   while \(\chi(G)\le\Delta(G)+1\). Hence (1) gives

   \[
   \chi''(G)\le\Delta(G)+2.
   \]

2. For bipartite multigraphs, Kőnig's edge-coloring theorem and Galvin's list-edge theorem give \(\chi'_\ell(G)=\Delta(G)\), so (1) recovers the Total Coloring Conjecture bound.

3. If a simple graph is class 2, the conjectural equality \(\chi'_\ell(G)=\chi'(G)=\Delta(G)+1\) yields only

   \[
   \chi''(G)\le\Delta(G)+3
   \]

   through this construction. Thus the general List Edge-Coloring Conjecture does not, by this palette argument alone, imply the full Total Coloring Conjecture. The remaining one color is a genuine contract boundary, not a bookkeeping loss.

4. The converse implication is also unavailable: a total coloring supplies one successful common palette, whereas list edge coloring quantifies over every admissible edge-list assignment.

This theorem gives a typed transfer between CSP-0084 and CSP-0085 without identifying the two conjectures.

## 2. Current partial source frontier

A December 2026 proof of the corrected Conformability Conjecture implies the Total Coloring Conjecture for all sufficiently large graphs of order \(n\) with

\[
 \Delta\ge (n-1)/2.
\]

This is a major dense-graph partial result, not a proof for all finite simple graphs.

For list edge coloring, a 2026 preprint proves the conjecture, in fact its online form in a later version, for new infinite complete-graph families including \(K_{p-1}\) and \(K_{2p}\) for odd primes \(p\). These families do not imply the conjecture for arbitrary loopless multigraphs.

## 3. A mandatory supply of rainbow triangles

Now consider the explicit balanced-coloring test associated with CSP-0081.

Let

\[
 n=6t+1
\]

and color the edges of \(K_n\) with six colors so that every vertex is incident to exactly \(t\) edges of each color. Let

- \(R\) be the number of rainbow triangles;
- \(B\) be the number of triangles using exactly two colors.

### Theorem — rainbow-triangle lower bound

\[
\boxed{
 R\ge nt(3t+2).
}
\tag{2}
\]

#### Proof

At a fixed vertex, choose an unordered pair of incident edges having distinct colors. There are

\[
 \binom62t^2=15t^2
\]

such pairs. Summing over all vertices gives \(15nt^2\) heterochromatic wedges.

A rainbow triangle contributes one heterochromatic wedge at each of its three vertices. A two-colored triangle contributes two: the unique vertex incident to the two equal-colored edges contributes none. A monochromatic triangle contributes none. Therefore

\[
 15nt^2=3R+2B.
\tag{3}
\]

Every two-colored triangle has a unique repeated-color center. At a fixed vertex and for a fixed color, at most

\[
 \binom t2
\]

pairs of same-colored incident edges can form such a triangle. Hence

\[
 B\le 6n\binom t2=3nt(t-1).
\tag{4}
\]

Substituting (4) into (3) yields

\[
 3R\ge15nt^2-6nt(t-1)=9nt^2+6nt,
\]

which is (2). \(\square\)

There are twenty three-color subsets of the six-color palette, so some color triple occurs on at least

\[
 \left\lceil\frac{nt(3t+2)}{20}\right\rceil
\]

rainbow triangles.

## 4. Why this does not yet force a rainbow \(2K_3\)

For each three-color set \(C\subseteq[6]\), let \(\mathcal H_C\) be the 3-uniform family of vertex triples whose triangle uses exactly the colors in \(C\).

A rainbow copy of \(2K_3\) is exactly a pair of disjoint triples

\[
 F\in\mathcal H_C,
 \qquad
 G\in\mathcal H_{C^c}
\]

for some \(C\). Thus, if no rainbow \(2K_3\) exists, every complementary pair

\[
 (\mathcal H_C,\mathcal H_{C^c})
\]

is cross-intersecting.

If \(\mathcal H_C\ne\varnothing\), fix \(F\in\mathcal H_C\). Every member of \(\mathcal H_{C^c}\) must meet \(F\), so the elementary bound

\[
 |\mathcal H_{C^c}|
 \le
 \binom n3-\binom{n-3}3
 =\frac{3n^2-15n+20}{2}
\tag{5}
\]

holds. The symmetric statement holds after exchanging \(C\) and \(C^c\).

Equations (2) and (5) isolate the remaining obstruction:

- total rainbow mass is necessarily large;
- a solution requires complementary color-type support and vertex disjointness;
- a coloring may still concentrate rainbow triangles in noncomplementary or strongly cross-intersecting type families.

Therefore (2) is a structural reduction, not a resolution of the \(2K_3\) case. It identifies the next exact target: exploit the balance equations to control the distribution among complementary color triples, rather than only the total number of rainbow triangles.

## 5. Status boundary

The palette theorem and the rainbow count are elementary deductions supplied here. The cited 2026 coloring papers are external partial results. No CSP card, registry status or external theorem is certified by this note.

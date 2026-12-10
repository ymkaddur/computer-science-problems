# A complement-free fractional obstruction for rainbow `2K_3`

## Scope

Consider a balanced six-colouring of the edges of

\[
K_{6t+1},
\]

where every vertex is incident to exactly `t` edges of each colour. A rainbow copy of `2K_3` is a pair of vertex-disjoint rainbow triangles whose six edge colours are all distinct.

The preceding counting argument gives at least

\[
R\ge (6t+1)t(3t+2)
\]

rainbow triangles. This note proves that a substantially richer family of **type-count linear constraints** still cannot force a rainbow `2K_3`. The obstruction is an explicit complement-free fractional design saturating every colour-pair capacity.

It follows that any successful proof must use information absent from aggregate type counts, such as realizability by one edge-colouring, vertex-level incidence, codegrees, or a stronger cross-intersection theorem tied to the balance equations.

## 1. Rainbow colour types

Identify the six colours with

\[
\Omega=\{\infty\}\cup\mathbb Z_5.
\]

For every three-element colour set `C`, let `x_C` denote the number of rainbow triangles whose three edge colours are exactly `C`. Complementation partitions the twenty triples into ten pairs

\[
\{C,\Omega\setminus C\}.
\]

A rainbow `2K_3` exists precisely when, for some `C`, there are vertex-disjoint triangles of types `C` and `C^c`.

The most immediate linear constraints are:

1. `x_C\ge0`;
2. for every colour pair `{a,b}`,

   \[
   \sum_{C\supseteq\{a,b\}}x_C\le nt^2,
   \tag{1}
   \]

   because a triangle containing colours `a,b` consumes one heterochromatic `{a,b}` wedge, and there are exactly `nt^2` such wedges;
3. for every colour `a`,

   \[
   \sum_{C\ni a}x_C
   \le \frac{nt(n-2)}2,
   \tag{2}
   \]

   because the colour-`a` graph has `nt/2` edges and every such edge lies in `n-2` triangles; and
4. the global lower bound on `R=\sum_Cx_C`.

Avoiding the desired conclusion at type level would mean choosing at most one member of each complementary pair.

## 2. A complement-free `2-(6,3,2)` design

For `i\in\mathbb Z_5`, define

\[
A_i=\{\infty,i,i+1\},
\qquad
B_i=\{i+1,i+3,i+4\},
\tag{3}
\]

with indices modulo five. Let

\[
\mathcal D=\{A_i,B_i:i\in\mathbb Z_5\}.
\]

### Proposition 2.1

`\mathcal D` has the following properties.

1. It contains ten triples and never contains both a triple and its complement.
2. Every pair of colours belongs to exactly two triples of `\mathcal D`.
3. Every colour belongs to exactly five triples of `\mathcal D`.

#### Proof

The complement of `A_i` is the finite consecutive triple

\[
\{i+2,i+3,i+4\}.
\]

Every `B_j` has finite complement pair `\{j,j+2\}` together with `\infty`, so no `B_j` is the complement of an `A_i`. Two `A` blocks both contain `\infty`, and two `B` blocks both omit it, so neither subfamily contains complementary pairs. There are ten complement pairs in total and ten chosen blocks, hence exactly one block is selected from every pair.

A pair `\{\infty,i\}` lies in `A_i` and `A_{i-1}`, and in no `B` block. An adjacent finite pair `\{i,i+1\}` lies in `A_i` and in exactly one `B` block. A nonadjacent finite pair lies in no `A` block and in exactly two `B` blocks. Thus every pair has multiplicity two.

Each finite colour occurs in two `A` blocks. The five `B` blocks have fifteen finite incidences and are cyclically symmetric, so every finite colour occurs in three of them. The colour `\infty` occurs in all five `A` blocks. Hence every colour has multiplicity five. `\square`

## 3. Fractional saturation

Assign normalized weight

\[
y_C=\begin{cases}
1/2,&C\in\mathcal D,\\
0,&C\notin\mathcal D.
\end{cases}
\tag{4}
\]

Then Proposition 2.1 gives

\[
\sum_{C\supseteq\{a,b\}}y_C=1
\qquad\text{for every colour pair }\{a,b\},
\tag{5}
\]

\[
\sum_{C\ni a}y_C=\frac52
\qquad\text{for every colour }a,
\tag{6}
\]

and

\[
\sum_Cy_C=5.
\tag{7}
\]

Moreover,

\[
y_Cy_{C^c}=0
\qquad\text{for every }C.
\tag{8}
\]

Scaling by `nt^2` gives a fractional type vector

\[
x_C=nt^2y_C.
\tag{9}
\]

It saturates every pair constraint (1), has total mass `5nt^2`, and satisfies the one-colour capacity (2), since for `t\ge1`

\[
\frac52nt^2
\le
\frac{nt(6t-1)}2.
\]

It also exceeds the previously proved universal lower bound:

\[
5nt^2\ge nt(3t+2).
\]

Thus all of the displayed aggregate constraints are simultaneously compatible with complete complementary-type avoidance.

## 4. No-go theorem for count-only linear arguments

### Theorem 4.1

No argument that uses only nonnegativity, the pair capacities (1), the colour capacities (2), the global rainbow-triangle lower bound, and the requirement `x_Cx_{C^c}=0` can prove the existence of a complementary type pair.

#### Proof

The fractional vector (9) is feasible for every `t\ge1` and has at most one positive member in each complementary pair. Therefore the corresponding relaxation has a feasible complement-free point. `\square`

The theorem concerns a relaxation. It does not claim that (9) is realized by an actual balanced edge-colouring, nor that an actual colouring without rainbow `2K_3` exists.

## 5. What additional information could close the gap

The obstruction identifies four viable next targets.

### 5.1 Vertex-resolved type counts

Let `x_C(v)` count rainbow triangles of type `C` through vertex `v`. The aggregate design forgets whether two complementary types can be supported on disjoint vertex sets. Balance gives exact local wedge budgets at every vertex, so inequalities involving the vectors `(x_C(v))_C` can exclude fractional designs invisible after summing over `v`.

### 5.2 Complementary cross-intersection with degree data

For every `C`, the two 3-uniform families `\mathcal H_C` and `\mathcal H_{C^c}` are cross-intersecting when no rainbow `2K_3` exists. A useful theorem must incorporate their vertex degrees or shadows, not only their cardinalities.

### 5.3 Edge-realizability constraints

Every triangle type comes from three pairwise compatible coloured edges. The type vector belongs to a projection of the balanced edge-colouring polytope, which is much smaller than the elementary capacity polytope above. Finding a separating inequality for that projection would be sufficient.

### 5.4 Higher-order flag counts

Counts of two triangles sharing an edge or a vertex retain the correlations destroyed by the type marginal. They are natural candidates for a flag-algebra or spectral argument.

## 6. Portfolio boundary

This obstruction is a negative structural result for the explicit `2K_3` test in CSP-0081. It neither resolves nor refutes the classification problem. Its actionable conclusion is precise:

> further work based only on the twenty aggregate type variables and elementary wedge capacities cannot succeed; the next proof must introduce local incidence or realizability information.

## 7. Exact realizability obstruction at pair-capacity saturation

For a colour pair `{a,b}`, let `B_ab` be the number of triangles using exactly those two colours and put

\[
R_{ab}=\sum_{C\supseteq\{a,b\}}x_C.
\]

Counting `{a,b}`-heterochromatic wedges gives the exact identity

\[
nt^2=R_{ab}+2B_{ab}.
\tag{10}
\]

Hence equality in every pair capacity is equivalent to having no two-coloured triangles at all.

### Theorem 7.1 — saturation rigidity

Suppose a balanced six-colouring of `K_(6t+1)` saturates every pair capacity in (1). Then `t=4`. Moreover every colour graph is a disjoint union of five copies of `K_5`, and the six colour classes form the six parallel classes of a resolvable `2-(25,5,1)` design.

#### Proof

Let `M` be the number of monochromatic triangles, `B=\sum_{a<b}B_ab`, and `R` the number of rainbow triangles. Summing (10) over the fifteen colour pairs gives

\[
15nt^2=3R+2B.
\tag{11}
\]

Under saturation `B=0`, so `R=5nt^2`. Since

\[
\binom n3=nt(6t-1),
\]

we obtain

\[
M=\binom n3-R=nt(t-1).
\tag{12}
\]

For one colour its graph is `t`-regular. If it contains `M_a` triangles, then counting pairs of neighbours at vertices gives

\[
3M_a\le n\binom t2,
\qquad
M_a\le\frac{nt(t-1)}6.
\tag{13}
\]

Summing (13) over all six colours yields the right side of (12). Equality in (12) therefore forces equality in (13) for every colour. Thus every pair of neighbours of every vertex in every colour graph is adjacent in that same colour. Each connected component is consequently a clique, and `t`-regularity makes every component `K_(t+1)`.

Therefore `t+1` divides `n=6t+1`. But

\[
6t+1=6(t+1)-5,
\]

so `t+1` divides `5`. For positive `t`, this gives `t=4` and `n=25`.

At `t=4`, each colour partitions the vertices into five `K_5` components. Because the six colour graphs partition all edges of `K_25`, every vertex pair lies in exactly one of the resulting thirty five-sets. Thus they form a resolvable `2-(25,5,1)` design. \(\square\)

The handshake lemma gives an earlier necessary condition: because each colour graph is `t`-regular on the odd number `6t+1` of vertices, any balanced colouring already requires `t` even.

### Theorem 7.2 — the saturated case forces a rainbow `2K_3`

Every balanced colouring saturating all pair capacities contains a rainbow `2K_3`.

#### Proof

By Theorem 7.1 only `t=4` is possible. The resulting resolvable `2-(25,5,1)` design already satisfies the affine-plane incidence axioms needed below: blocks in one colour class partition the 25 points, and a block from another class meets each of those five blocks in exactly one point. Indeed it cannot meet one of them twice because every pair of points lies in a unique block.

Fix three distinct colour classes. Choose a point `x` and a second point `y` on the first-class block through `x`. The second-class block through `x` and the third-class block through `y` meet in a unique point `z`. This gives a triangle of the prescribed three colours. Conversely, fixing `x` and `y` determines `z`, so every three-colour type contains exactly

\[
25\cdot4=100
\]

triangles.

For one fixed point `v` and one fixed three-colour type, exactly 12 of those triangles contain `v`: choose which two of the three colours occur on the two edges incident with `v` (three choices), then choose the second endpoint on the first chosen colour block through `v` (four choices); the third endpoint is forced by the remaining colour class. Hence a fixed triangle `T` of type `C` meets at most

\[
3\cdot12=36
\]

triangles of complementary type `C^c`. A complementary-type triangle cannot meet `T` in two vertices because it would then share an edge whose colour lies in both disjoint colour sets. Since there are 100 triangles of type `C^c`, at least 64 are disjoint from `T`. Any one of them together with `T` is a rainbow `2K_3`. \(\square\)

Consequently the explicit fractional design from Section 2 cannot be realized at full pair saturation by a counterexample. Any genuine counterexample must have positive pair slack

\[
s_{ab}=nt^2-R_{ab}=2B_{ab}
\]

for at least one pair. The next quantitative target is a stability theorem converting small total slack `2B=\sum s_ab` into proximity to the clique-partition geometry above and then showing that this proximity still forces complementary disjoint rainbow types.

## 8. Exact local constraints under complementary cross-intersection

Assume now that no rainbow `2K_3` exists. For a three-colour set `C`, write

\[
\mathcal A=\mathcal H_C,
\qquad
\mathcal B=\mathcal H_{C^c}.
\]

Then `\mathcal A` and `\mathcal B` are cross-intersecting. More is true: every cross pair meets in **exactly one** vertex. Two triangles of complementary colour types cannot share an edge, because the colour of that edge would have to belong to both disjoint colour sets.

Let

\[
d_\mathcal A(v)=|\{A\in\mathcal A:v\in A\}|,
\qquad
d_\mathcal B(v)=|\{B\in\mathcal B:v\in B\}|.
\]

### Proposition 8.1 — exact incidence product

If both families are nonempty and no rainbow `2K_3` exists, then

\[
\boxed{
|\mathcal A||\mathcal B|
=
\sum_v d_\mathcal A(v)d_\mathcal B(v).
}
\tag{14}
\]

#### Proof

The right side counts triples `(A,B,v)` with `v\in A\cap B`. Every ordered pair `(A,B)` has exactly one common vertex, so it contributes exactly once. \(\square\)

This identity is invisible in the aggregate type vector `x_C`: it involves the full vertex-degree profiles of the two complementary type families.

### Proposition 8.2 — disjoint-pair squeeze

If `\mathcal A` contains two vertex-disjoint triangles, then

\[
|\mathcal B|\le 9(n-6).
\tag{15}
\]

#### Proof

Let `A_1,A_2\in\mathcal A` be disjoint. Every `B\in\mathcal B` must meet both, and by complementary colour disjointness it meets each in exactly one vertex. Its third vertex lies outside `A_1\cup A_2`. There are at most

\[
3\cdot3\cdot(n-6)
\]

such choices. \(\square\)

Consequently, by the Erdős--Ko--Rado theorem, for every complementary pair with both families nonempty one has the dichotomy

\[
|\mathcal A|\le\binom{n-1}{2}
\quad\text{or}\quad
|\mathcal B|\le9(n-6),
\tag{16}
\]

and symmetrically with the roles exchanged.

The classical nonempty cross-intersection bound, recorded in the [source note](../bibliography/frankl_tokushige_cross_intersection.md), supplies the independent cardinality bound

\[
|\mathcal A|+|\mathcal B|
\le
\binom n3-\binom{n-3}3+1
\tag{17}
\]

for nonempty cross-intersecting 3-uniform families. The new information in (14)--(16) is specific to complementary rainbow types: cross intersections have size exactly one and therefore admit a vertex-resolved product identity and the disjoint-pair squeeze.

These constraints still do not close CSP-0081 because a counterexample could concentrate most rainbow mass on one member of many complementary pairs. They identify a sharper next target: combine the balance equations with (14) to force simultaneous degree mass on both members of some complementary pair, or prove that avoiding this forces enough bicoloured slack to contradict the saturation-stability geometry of Section 7.

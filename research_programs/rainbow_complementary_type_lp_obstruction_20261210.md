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

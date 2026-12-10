# Variable cross-ratio dominance for positive determinants

## Scope

The earlier uniform theorem showed that a positive matrix whose ordered cross ratios are all at least nine has positive determinant. A uniform constant is too rigid for the Eulerian square: already along its first two columns, adjacent cross ratios tend to two.

This note proves a variable-gap replacement. It converts local adjacent cross ratios into products controlling every off-diagonal entry after a canonical scaling. A rowwise product-sum condition then gives strict diagonal dominance and determinant positivity.

## 1. TP2 and adjacent diagonal cross ratios

Let `M=(M_{ij})_{1\le i,j\le r}` be a positive matrix satisfying total positivity of order two:

\[
M_{ij}M_{i'j'}\ge M_{ij'}M_{i'j}
\qquad(i<i',\ j<j').
\tag{1}
\]

For `1\le i<r`, define

\[
\rho_i=
\frac{M_{ii}M_{i+1,i+1}}
     {M_{i,i+1}M_{i+1,i}},
\qquad
q_i=\rho_i^{-1/2}.
\tag{2}

Condition (1) gives `\rho_i\ge1`, hence `0<q_i\le1`.

## 2. Canonical scaling

Choose positive column multipliers recursively by

\[
\frac{c_{i+1}}{c_i}
=
\sqrt{
\frac{M_{ii}M_{i+1,i}}
     {M_{i,i+1}M_{i+1,i+1}}
}.
\tag{3}

Then normalize every row and put

\[
K_{ij}=\frac{M_{ij}c_j}{M_{ii}c_i}.
\tag{4}

The matrix `K` has

\[
K_{ii}=1,
\qquad
K_{i,i+1}=K_{i+1,i}=q_i.
\tag{5}

Positive row and column scaling preserves the sign of the determinant.

## 3. Product decay away from the diagonal

### Lemma 3.1

For `i<j`,

\[
K_{ij}
\le
\prod_{h=i}^{j-1}q_h,
\tag{6}

and for `j<i`,

\[
K_{ij}
\le
\prod_{h=j}^{i-1}q_h.
\tag{7}

#### Proof

Fix `i<j`. Applying (1) to rows `i,j` and columns `j,j+1` gives

\[
\frac{M_{i,j+1}}{M_{ij}}
\le
\frac{M_{j,j+1}}{M_{jj}}.
\]

After column scaling,

\[
\frac{K_{i,j+1}}{K_{ij}}
\le K_{j,j+1}=q_j.
\]

Iteration from `K_{ii}=1` proves (6).

For the lower triangle, fix a column `j` and move downward. Applying (1) to rows `i,i+1` and columns `j,i`, where `j<i`, gives

\[
\frac{M_{i+1,j}}{M_{ij}}
\le
\frac{M_{i+1,i}}{M_{ii}}.
\]

After row normalization,

\[
\frac{K_{i+1,j}}{K_{ij}}
\le K_{i+1,i}=q_i.
\]

Iteration from `K_{jj}=1` proves (7). `\square`

## 4. Determinant criterion

For each row `i`, define

\[
L_i=
\sum_{j<i}\prod_{h=j}^{i-1}q_h,
\qquad
R_i=
\sum_{j>i}\prod_{h=i}^{j-1}q_h.
\tag{8}

### Theorem 4.1 — variable cross-ratio dominance

If

\[
L_i+R_i<1
\qquad(1\le i\le r),
\tag{9}

then

\[
\boxed{\det M>0.}
\]

#### Proof

By Lemma 3.1, the sum of the off-diagonal entries in row `i` of `K` is at most `L_i+R_i<1=K_{ii}`. Thus `K` is strictly row diagonally dominant.

For `0\le t\le1`, let

\[
K(t)=I+t(K-I).
\]

Every `K(t)` is strictly diagonally dominant and hence nonsingular. The determinant varies continuously, starts at `1`, and never vanishes, so `\det K>0`. Positive scaling then gives `\det M>0`. `\square`

### Uniform corollary

If every `\rho_i\ge9`, then every `q_i\le1/3`. Because the matrix is finite,

\[
L_i+R_i
<2\sum_{h\ge1}3^{-h}=1.
\]

Hence Theorem 4.1 recovers the earlier uniform threshold nine.

## 5. Why the Eulerian square needs the variable theorem

For the Eulerian square

\[
M_{n,k}=A(n+k,k),
\]

with `A(m,k)` counting permutations with `k-1` excedances,

\[
M_{n,1}=1,
\qquad
M_{n,2}=2^{n+2}-n-3.
\]

The adjacent cross ratio between the first two columns is therefore

\[
\rho_n^{(1,2)}
=
\frac{2^{n+3}-n-4}{2^{n+2}-n-3}
=
2+rac{n+2}{2^{n+2}-n-3}.
\tag{10}

Consequently

\[
\rho_n^{(1,2)}\longrightarrow2,
\qquad
q_n^{(1,2)}\longrightarrow2^{-1/2}.
\tag{11}

Thus no proof requiring a uniform adjacent cross-ratio lower bound of nine can cover all row and column choices of the Eulerian square.

The variable theorem identifies the correct replacement: a weak local ratio can be tolerated when nearby ratios make the complete product tails in (8) summable below one.

## 6. Relation with condensation

For solid minors

\[
D_s(n,k)=\det[M_{n+i,k+j}]_{0\le i,j<s},
\]

Desnanot--Jacobi converts positivity of `D_s` into strict log-supermodularity of `D_{s-1}` once lower orders are positive. Theorem 4.1 is complementary:

- condensation propagates determinant signs between orders;
- variable cross-ratio dominance proves a given determinant positive from order-two data with quantitative decay.

A complete Eulerian-square proof would need a uniform mechanism showing that one of these two routes closes for arbitrary selected axes and arbitrary order. Equation (10) shows that a constant-gap shortcut cannot be that mechanism.

## 7. Exact boundary

The theorem is sufficient, not necessary. Positive determinants can occur without diagonal dominance, and strict total positivity of the Eulerian square remains open. The contribution is the variable product criterion and the explicit proof that the uniform-nine route cannot extend to all axes.

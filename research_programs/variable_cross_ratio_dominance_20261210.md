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

## 8. Perron-weighted envelope criterion

The row-sum test (9) is itself only one way to certify the product envelope. Define the symmetric path-product matrix

\[
C(q)_{ii}=1,
\qquad
C(q)_{ij}=\prod_{h=\min(i,j)}^{\max(i,j)-1}q_h
\quad(i\ne j),
\tag{12}
\]

and put `H(q)=C(q)-I`. Lemma 3.1 gives

\[
0\le K-I\le H(q)
\tag{13}
\]

entrywise.

### Theorem 8.1 — spectral envelope

If

\[
\rho(H(q))<1,
\tag{14}
\]

then `det M>0`.

#### Proof

For nonnegative matrices, entrywise domination implies spectral-radius domination, hence

\[
\rho(K-I)\le\rho(H(q))<1.
\]

Every eigenvalue `\lambda` of `K-I` therefore has `|\lambda|<1`. For `0\le t\le1`, no eigenvalue `1+t\lambda` of `I+t(K-I)` can vanish. The determinant stays nonzero along the homotopy from the identity to `K`, so it remains positive. Positive scaling transfers the sign to `M`. \(\square\)

Because `H(q)` is symmetric and nonnegative, (14) is equivalent to

\[
\lambda_{\max}(C(q))<2.
\tag{15}
\]

The earlier rowwise criterion follows from the maximum-row-sum bound on `\rho(H)`, but the spectral criterion can succeed even when a row sum exceeds one.

For order two,

\[
H=\begin{pmatrix}0&q_1\\q_1&0\end{pmatrix},
\]

so every strict `TP_2` inequality `q_1<1` passes Theorem 8.1. Thus the criterion reduces exactly to the expected two-by-two condition at the first nontrivial order instead of imposing an artificial constant gap.

Equivalently, a positive vector `w` satisfying

\[
\sum_{j\ne i}H(q)_{ij}w_j<w_i
\qquad\text{for every }i
\tag{16}
\]

is a weighted diagonal-dominance certificate. Perron--Frobenius gives such a vector whenever `\rho(H(q))<1`.

## 9. A finite-axis reduction from current Eulerian work

A current external working proof on the Eulerian square establishes a complementary partial theorem: for every fixed finite row set with maximum row index `A`, all sufficiently far columns form a strictly totally positive tail. One explicit coarse threshold is

\[
T(A)=\left\lceil16(A+2)^3\log(2A+4)\right\rceil.
\tag{17}
\]

The proof uses the Eulerian inclusion--exclusion formula to compare the tail with a Vandermonde matrix and then invokes Fekete's contiguous-minor criterion. Consequently, for a fixed row set, strict positivity against all column choices reduces to finitely many contiguous minors whose first column is below `T(A)`. The same source proves that for every fixed order `r`, sufficiently far row or column tails are strictly totally positive through order `r`, allowing arbitrary gaps on the other axis.

This is not an unrestricted solution: `A` and the minor order vary in CSP-0076. Combined with Theorem 8.1, it separates two remaining routes:

1. **finite-axis route:** fix one axis, use the tail theorem, and attack the finite initial family by condensation or exact inequalities;
2. **uniform spectral-envelope route:** prove `\rho(H(q))<1` directly for arbitrary selected axes, avoiding a constant local cross-ratio threshold.

The first route is nonuniform in the row set; the second would be genuinely all-axis. Nearby total-positivity theorems for refined Eulerian matrices concern different arrays and do not discharge either obligation.

## 10. Tridiagonal inverse and a local variable-gap certificate

The path-product matrix C(q) has an explicit inverse whenever every q_i<1. Put q_0=q_r=0 for notation. Then C(q)^{-1} is tridiagonal, with

\[
(C^{-1})_{i,i+1}=(C^{-1})_{i+1,i}
=-\frac{q_i}{1-q_i^2},
\tag{18}
\]

endpoints

\[
(C^{-1})_{11}=\frac1{1-q_1^2},
\qquad
(C^{-1})_{rr}=\frac1{1-q_{r-1}^2},
\tag{19}
\]

and, for 1<i<r,

\[
(C^{-1})_{ii}
=
\frac1{1-q_{i-1}^2}
+\frac{q_i^2}{1-q_i^2}
=
\frac{q_{i-1}^2}{1-q_{i-1}^2}
+\frac1{1-q_i^2}.
\tag{20}
\]

This follows directly by multiplying the claimed tridiagonal matrix by C(q): the product-tail relation C_{i,j+1}=q_j C_{ij} cancels every off-diagonal column, while the diagonal terms telescope to one.

Since C is positive definite, the spectral-envelope condition

\[
\lambda_{\max}(C)<2
\]

is equivalent to

\[
C^{-1}-\frac12I\succ0.
\tag{21}
\]

Strict diagonal dominance of the symmetric matrix in (21) gives a fully local sufficient condition. At the two endpoints the dominance gap is

\[
\frac1{1-q^2}-\frac12-\frac q{1-q^2}
=
\frac{1-q}{2(1+q)}>0
\]

for every q<1. At an interior index i, after subtracting the two off-diagonal magnitudes, the gap is

\[
\frac1{1+q_{i-1}}
+\frac1{1+q_i}
-\frac32.
\tag{22}
\]

Therefore:

### Corollary 10.1 — two-neighbour variable certificate

If every q_i<1 and

\[
\boxed{
q_{i-1}+q_i+3q_{i-1}q_i<1
}
\qquad(1<i<r),
\tag{23}
\]

then det M>0.

The equivalence of (22)>0 and (23) is obtained by clearing the positive denominators. Uniform q_i<1/3 recovers the rho_i>9 regime, but (23) is genuinely nonuniform. For example, a local q_i close to 1/sqrt(2), as occurs asymptotically between the first two Eulerian columns, is compatible with the certificate if each adjacent q is sufficiently small.

This identifies a concrete arbitrary-axis research question for CSP-0076: can the Eulerian recurrence or asymptotics force (23), perhaps after choosing the diagonal matching of a selected minor adaptively, except for a finite set handled by condensation? A negative answer to (23) would not refute positivity; it would only close this particular spectral-envelope route.

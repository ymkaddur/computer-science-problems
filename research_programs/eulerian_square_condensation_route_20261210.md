# A condensation route for the Eulerian square

## 1. The array and its exact recurrence

Let \(A(m,k)\) denote the Eulerian number counting permutations of \([m]\) with \(k-1\) excedances, and define the Eulerian square

\[
 M_{n,k}=A(n+k,k),
 \qquad n,k\ge1.
\]

The Eulerian recurrence

\[
 A(m,k)=kA(m-1,k)+(m-k+1)A(m-1,k-1)
\]

becomes

\[
\boxed{
 M_{n,k}=kM_{n-1,k}+(n+1)M_{n,k-1}.
}
\tag{1}
\]

This two-direction recurrence is useful because the conjecture concerns arbitrary minors of the two-dimensional array, not merely one row-generating polynomial.

## 2. Solid minors

For \(r\ge1\), define the contiguous or solid minor

\[
 D_r(n,k)
 =\det\big[M_{n+i,k+j}\big]_{0\le i,j<r},
\]

and put \(D_0=1\).

Desnanot--Jacobi condensation applied to the \(r\times r\) solid block gives, for \(r\ge2\),

\[
\boxed{
 D_r(n,k)D_{r-2}(n+1,k+1)
 =D_{r-1}(n,k)D_{r-1}(n+1,k+1)
 -D_{r-1}(n+1,k)D_{r-1}(n,k+1).
}
\tag{2}
\]

No conjectural property of Eulerian numbers is used in (2); it is an exact determinant identity.

## 3. Positivity as strict ratio monotonicity

Assume the relevant minors of orders \(r-2\) and \(r-1\) are positive. Then (2) shows that

\[
 D_r(n,k)>0
\]

is equivalent to

\[
 D_{r-1}(n,k)D_{r-1}(n+1,k+1)
 >D_{r-1}(n+1,k)D_{r-1}(n,k+1).
\tag{3}
\]

Equivalently,

\[
 \frac{D_{r-1}(n,k)}{D_{r-1}(n+1,k)}
 >
 \frac{D_{r-1}(n,k+1)}{D_{r-1}(n+1,k+1)}.
\tag{4}
\]

Thus positivity of the next solid-minor order is a strict adjacent ratio-monotonicity statement for the previous order. In logarithmic language, \(D_{r-1}\) must be strictly log-supermodular on every adjacent square.

This converts an \(r\)-dimensional determinant sign into a two-dimensional comparison between four \((r-1)\)-minors.

## 4. Interaction with the current partial frontier

The external research record for the Eulerian square currently contains:

- positivity of all principal minors;
- positivity of all \(2\times2\) minors;
- strict positivity through order three in the reported current dossier;
- fixed-order tail results and finite reductions for the remaining mixed corner cases.
- a source-reported working theorem producing infinite sparse row/column submatrices whose minors are positive in every order, while explicitly leaving the unrestricted square open.

The condensation identity sharpens the fixed-order route:

1. prove positivity at orders \(r-2\) and \(r-1\);
2. establish the adjacent ratio inequality (4) in the tail using the recurrence (1) or asymptotics;
3. isolate the finite boundary where (4) is not covered;
4. certify those boundary ratios or exhibit a failing solid minor.

This is compatible with a finite-boundary computation at each fixed \(r\), but it does not make the all-orders conjecture finite. A uniform proof still needs one of:

- a ratio inequality valid for every \(r,n,k\);
- a planar-network or production-matrix representation giving all minors at once;
- a uniform finite-boundary theorem whose size is controlled independently of \(r\);
- a concrete negative minor.

## 5. A uniform cross-ratio gap forces all minor signs

The sparse-submatrix source uses a general matrix mechanism that can be isolated and sharpened.

### Theorem — cross-ratio diagonal-dominance criterion

Let \(M=[M_{ij}]_{i,j=1}^m\) be a positive square matrix. Suppose every ordered cross ratio satisfies

\[
 \frac{M_{ij}M_{i'j'}}{M_{ij'}M_{i'j}}\ge\rho
 \qquad(i<i',\ j<j')
\tag{5}
\]

for some \(\rho\ge9\). Then

\[
 \det M>0.
\]

Consequently, a positive infinite matrix satisfying (5) on every finite ordered rectangle is strictly totally positive.

#### Proof

Positive row and column scaling preserves determinant sign and all cross ratios. Choose \(c_1=1\) and recursively set

\[
 \frac{c_{i+1}}{c_i}
 =\sqrt{\frac{M_{ii}M_{i+1,i}}
 {M_{i,i+1}M_{i+1,i+1}}},
\]

then put

\[
 K_{ij}=\frac{M_{ij}c_j}{M_{ii}c_i}.
\]

The resulting matrix has diagonal one and

\[
 K_{i,i+1}=K_{i+1,i}
 =\sqrt{\frac{M_{i,i+1}M_{i+1,i}}
 {M_{ii}M_{i+1,i+1}}}
 \le q:=\rho^{-1/2}\le\frac13.
\tag{6}
\]

Condition (5) with \(\rho>1\) says that each ratio of two successive columns is nondecreasing down the rows. Hence, for \(j\ge i\),

\[
 \frac{K_{i,j+1}}{K_{i,j}}
 \le \frac{K_{j,j+1}}{K_{jj}}
 \le q.
\]

The reciprocal comparison gives the same estimate when moving left from the diagonal. Therefore

\[
 K_{ij}\le q^{|i-j|}.
\tag{7}
\]

For every finite row,

\[
 \sum_{j\ne i}K_{ij}
 \le\sum_{h=1}^{i-1}q^h+
     \sum_{h=1}^{m-i}q^h
 <\frac{2q}{1-q}\le1.
\tag{8}
\]

Thus \(K\) is strictly row diagonally dominant. The homotopy that multiplies every off-diagonal entry by \(t\in[0,1]\) remains strictly diagonally dominant, so its determinant never vanishes. At \(t=0\) the determinant is one; hence \(\det K>0\), and positive scaling gives \(\det M>0\). \(\square\)

The constant \(16\) in the external sparse-Eulerian argument is therefore more than the diagonal-dominance step requires: a uniform gap \(9\) suffices for that abstract step. This does **not** improve the analytic estimates used there to obtain a gap on specific Eulerian subsequences; it only separates the matrix-theoretic threshold from the Eulerian asymptotics.

### External sparse-submatrix theorem

The source-reported theorem takes increasing row and column sequences \((x_i)\) with, eventually,

\[
 x_{i+1}\le2x_i,
 \qquad
 x_{i+1}-x_i
 \ge12\sqrt{x_i}(\log x_i)^{1/4},
\]

proves a uniform Eulerian cross-ratio gap at least \(16\), and concludes that after deleting finite prefixes the selected infinite submatrix is strictly totally positive. In particular it proposes \(x_i=\lceil i^2\log(i+2)\rceil\). This supplies minors of unbounded order and arbitrary distance from the diagonal, but only on sparse selected axes.

F5 has reviewed the displayed proof chain as a mathematical working source. It has not been independently formalized or certified here.

## 6. Why nearby total-positivity results do not settle the square

Recent work proves total positivity for a matrix of refined Eulerian numbers arising from barycentric subdivision. That matrix and the Eulerian triangle are different arrays from

\[
 [A(n+k,k)]_{n,k\ge1}.
\]

Likewise, total positivity of order three for the Eulerian triangle does not imply strict total positivity of the reindexed square. A valid transfer must identify an exact matrix factorization or a minor-preserving specialization, not merely a shared row sum or Eulerian recurrence.

## 7. Status

Equations (1)--(4) and the general criterion (5)--(8) are exact deductions and provide a new proof organization for CSP-0076. They do not prove strict total positivity of the unrestricted Eulerian square. The sparse-submatrix theorem is an external working claim at a pinned source revision and remains separate from certification or canonical resolution.

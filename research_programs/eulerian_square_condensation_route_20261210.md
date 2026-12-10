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

## 5. Why nearby total-positivity results do not settle the square

Recent work proves total positivity for a matrix of refined Eulerian numbers arising from barycentric subdivision. That matrix and the Eulerian triangle are different arrays from

\[
 [A(n+k,k)]_{n,k\ge1}.
\]

Likewise, total positivity of order three for the Eulerian triangle does not imply strict total positivity of the reindexed square. A valid transfer must identify an exact matrix factorization or a minor-preserving specialization, not merely a shared row sum or Eulerian recurrence.

## 6. Status

Equations (1)--(4) are exact deductions and provide a new proof organization for CSP-0076. They do not prove strict total positivity of all minors. The external source claims and theorem scopes remain subject to their own review and verification records.

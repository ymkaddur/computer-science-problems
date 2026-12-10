# Log-concave spectral isolation from partition functions

## Scope

This note extracts a reusable mechanism from a candidate FPRAS proof for Perron roots of permanental compounds. The mechanism is deterministic mathematics: a positive log-concave sequence can be isolated by one scalar tilt, and a partition function that approximates the tilted maximum within multiplicative constants recovers each coordinate after taking a large root.

The final algorithmic conclusion still depends on how the partition function is represented and approximated. No permanent sampler, verifier, numerical experiment or formal checker was run here.

## 1. Scalar isolation of one log-concave coordinate

Let

\[
 a_0,a_1,\ldots,a_n\ge0
\]

have positive support equal to an initial interval \(\{0,\ldots,m\}\), and suppose

\[
 a_j^2\ge a_{j-1}a_{j+1}
 \qquad(1\le j<m).
\tag{1}
\]

For \(s>0\), put

\[
 \Lambda(s)=\max_{0\le j\le n}a_js^j.
\]

### Theorem — exact tilt isolation

For every \(k\le m\),

\[
\boxed{
 a_k=\inf_{s>0}\frac{\Lambda(s)}{s^k}.
}
\tag{2}
\]

#### Proof

The right side is at least \(a_k\) because the maximum contains the \(k\)-th term.

For an interior index, log-concavity says that the adjacent ratios

\[
 r_j=\frac{a_{j-1}}{a_j}
\]

are nondecreasing. Choose

\[
 r_k\le s\le r_{k+1}.
\]

Then the tilted terms \(a_js^j\) are nondecreasing up to \(k\) and nonincreasing after \(k\), so \(\Lambda(s)=a_ks^k\). The endpoint cases use \(s\le r_1\) or \(s\ge r_m\). \(\square\)

In logarithmic coordinates,

\[
 F_k(x)=\log\Lambda(e^x)-kx
 =\max_j\bigl(\log a_j+(j-k)x\bigr)
\tag{3}
\]

is convex, piecewise affine and \(n\)-Lipschitz wherever the positive terms are used.

## 2. A partition-function sandwich

Suppose that for every integer \(t\ge1\) and \(s>0\) there is a positive quantity \(Z_t(s)\) with

\[
 c_-\Lambda(s)^t
 \le Z_t(s)\le
 c_+\Lambda(s)^t,
\tag{4}
\]

where \(0<c_-\le c_+\) do not depend on \(s\) or \(t\).

### Corollary — root extraction

\[
\boxed{
 c_-^{1/t}a_k
 \le
 \inf_{s>0}\frac{Z_t(s)^{1/t}}{s^k}
 \le
 c_+^{1/t}a_k.
}
\tag{5}
\]

The lower bound follows from (2) and the left side of (4). For the upper bound, use a supporting tilt where the \(k\)-th term attains the maximum.

Thus fixed multiplicative losses disappear exponentially in \(t\) after taking the \(t\)-th root.

## 3. Finite grids

Assume a supporting tilt satisfies \(|\log s_*|\le B\). On a logarithmic grid of mesh \(\eta\), choose \(s\) with

\[
 |\log s-\log s_*|\le\eta.
\]

Equation (3) gives

\[
 \frac{\Lambda(s)}{s^k}
 \le e^{n\eta}a_k.
\tag{6}
\]

Consequently, a polynomial-size grid suffices whenever \(B\) and \(1/\eta\) are polynomially bounded. If each \(Z_t(s)\) can be approximated in randomized polynomial time with controlled relative error and confidence, equations (5)--(6) turn that oracle into an FPRAS for \(a_k\), provided zero coordinates can be detected separately.

This statement isolates the representation-independent part of the argument. The remaining obligations are:

1. prove log-concavity and the initial-interval support property;
2. construct the sandwich (4) with controlled constants;
3. encode and approximate \(Z_t(s)\) efficiently;
4. bound a supporting tilt;
5. detect \(a_k=0\) exactly; and
6. account for oracle and root-approximation errors.

## 4. Permanental-compound instantiation

For a nonnegative rational matrix \(A\), let

\[
 a_j=\rho(P_j(A)),
\]

where \(P_j(A)\) is the \(j\)-th permanental compound. The candidate proof audited here supplies:

- log-concavity of \((a_j)\) from stable-polynomial path sums and Newton inequalities;
- initial-interval support from a directed-cycle-packing characterization;
- the partition function

  \[
  Z_t(s)=\sum_j\operatorname{tr}(P_j(A)^t)s^{jt};
  \]

- the sandwich

  \[
  \frac{n!}{n^n}\Lambda(s)^t
  \le Z_t(s)\le2^n\Lambda(s)^t;
  \]

- an exact identity expressing \(Z_t(s)\) as the permanent of one nonnegative cyclic layered matrix; and
- polynomial support, grid and bit-length bounds.

The permanent FPRAS of Jerrum--Sinclair--Vigoda then supplies the randomized oracle. This yields the claimed FPRAS if every load-bearing step is accepted.

## 5. Boundaries

- The method is randomized, not deterministic.
- It approximates the Perron root; it does not compute the permanent or an algebraic eigenvalue exactly.
- A finite verification script can test identities and small support cases, but cannot certify the unbounded theorem.
- The candidate proof is unrefereed and its priority audit remains open.

The abstract isolation theorem (2)--(6) is independent of permanental compounds and can be reused whenever a log-concave spectral family admits an efficiently approximable partition-function sandwich.

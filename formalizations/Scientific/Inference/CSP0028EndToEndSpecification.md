# CSP-0028 end-to-end formal specification

10 December 2026.

Status: **STRUCTURED WRITTEN FORMALIZATION; VERIFIED SUBINTERFACES ONLY**.

Exact mathematical target:

* source commit `e5b510b5c81a54a4a7652828d7edc840e6e11c49`;
* source SHA-256
  `d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16`;
* Git blob `73ccffeec8fed738df8ee47a75980062c038e312`.

This document states the complete theorem as a sequence of typed mathematical
interfaces. It separates:

* `WRITTEN_PROVED`: a proof is given in the cited mathematical source;
* `KERNEL_VERIFIED`: the exact declaration appears in a successful receipt;
* `STATIC_VALIDATED`: hashes, paths, JSON, TeX structure, or registry
  consistency were checked without proving the mathematics;
* `CANDIDATE_UNCHECKED`: Lean-shaped source exists but has no successful
  receipt; and
* `OPEN_OBLIGATION`: neither a checked declaration nor an independent complete
  review is claimed.

No status in this file promotes CSP-0028, PAP-0030, authorship, priority, or
external acceptance.

## 1. Scalar parameters and promise

### Definition 1.1 — parameters

An instance has real parameters

\[
n\in\mathbb N,\quad n\ge2,\qquad
0<\alpha<1,\qquad
\varepsilon>0,\qquad
0<\delta<\frac12.
\]

Put \(N=n-1\).

### Definition 1.2 — entropy promises

For a probability row \(p\) on \([n]\), with entropy in bits, define

\[
\mathcal H_0=\{p:H(p)=\alpha\log_2n\},
\qquad
\mathcal H_1=\{p:H(p)\le\alpha\log_2n-\varepsilon\}.
\]

### Definition 1.3 — reference root

Let

\[
f_N(w)=h_2(w)+w\log_2N
\quad
\left(0\le w\le\frac{N}{N+1}\right).
\]

The reference root is the unique \(w=w_n\) satisfying

\[
f_N(w)=\alpha\log_2n.
\]

### Lemma 1.4 — root existence and uniqueness

`WRITTEN_PROVED`.

The endpoint values are

\[
f_N(0)=0,
\qquad
f_N\left(\frac{N}{N+1}\right)=\log_2(N+1),
\]

and

\[
f_N'(w)=\log_2\frac{N(1-w)}w>0
\]

on the open interval. Hence \(w\) exists and is unique for every admissible
\(n,\alpha\), including \(N=1\).

### Degenerate branches

`WRITTEN_PROVED`.

1. If \(n=2\), then \(N2^{-\varepsilon/w}<1\), so the lower bound follows
   from the nonempty state carrier.
2. If \(\varepsilon>\alpha\log_2n\), then \(\mathcal H_1=\varnothing\).
3. If \(\varepsilon=\alpha\log_2n\), then \(\mathcal H_1\) is the set of
   point masses.
4. In cases 2–3, \(N2^{-\varepsilon/w}\le1\), so the lower bound is again
   automatic.

The nontrivial proof may therefore assume \(N\ge2\) and
\(S<N2^{-\varepsilon/w}\).

## 2. BOS machine interface

### Structure 2.1 — `BOSMachine`

For an input alphabet `A` of cardinality \(n\), a machine contains:

```text
state carrier       U_alloc, finite, nonempty
allocated count     S = |U_alloc|
initial state       s0 : U_alloc
symbol kernels      K : A -> U_alloc -> U_alloc -> Real
row stochasticity   K_a(i,j) >= 0 and sum_j K_a(i,j) = 1
reader              g : U_alloc -> {0,1}
```

Fresh private randomization is integrated into the rows of `K`. At every
ordinary update exactly one fresh iid input symbol is consumed.

### Definition 2.2 — mixed kernel and state law

\[
P(p)=\sum_{a\in A}p_aK_a,
\qquad
\xi=\delta_{s_0},
\qquad
\mu_t(p)=\xi P(p)^t.
\]

### Hypothesis 2.3 — ordinary-time risk

\[
\sup_{p\in\mathcal H_0}
\limsup_{t\to\infty}(1-\mu_t(p)g)\le\delta,
\]

\[
\sup_{p\in\mathcal H_1}
\limsup_{t\to\infty}\mu_t(p)g\le\delta.
\]

This supplies an eventual cutoff separately for every fixed law; no common
finite cutoff is a hypothesis.

### Evidence map

| Interface | Evidence |
|---|---|
| Literal finite-state carrier and compiled transition shape | `KERNEL_VERIFIED` within `LiteralStateBOS.lean`, exact C5 receipt |
| Finite complete-trial traces and ranked concatenation | `KERNEL_VERIFIED` within `FiniteTraceKernel.lean`, exact C5 receipt |
| Real entropy schedule and the complete instantiated transition table | `WRITTEN_PROVED`; outside that receipt |
| Lower-bound machine abstraction | `WRITTEN_PROVED`; no end-to-end checked structure yet |

## 3. Positive-input support decomposition

### Definition 3.1 — common support graph

For strictly positive \(p\), define an edge \(i\to j\) when
\(P(p)_{ij}>0\). Nonnegativity gives

\[
P(p)_{ij}>0
\iff
\exists a,\ K_a(i,j)>0,
\]

so this graph does not depend on the positive input law.

### Definition 3.2 — reachable restriction

Let \(U\) be the states reachable from \(s_0\) in the common support graph.
Every symbol-conditioned outgoing edge from \(U\) remains in \(U\). Put
\(s=|U|\le S\).

### Definition 3.3 — terminal decomposition

Partition \(U\) into the transient carrier \(T\) and closed communicating
classes \(C_1,\ldots,C_c\). Then \(c\ge1\), and

\[
P(p)=
\begin{pmatrix}
Q(p)&R_1(p)&\cdots&R_c(p)\\
0&M_1(p)&&0\\
\vdots&&\ddots&\\
0&0&&M_c(p)
\end{pmatrix}.
\]

Empty \(T\), singleton classes, and periodic classes are permitted.

### Evidence map

`FiniteReachability.lean` and `FiniteTerminalClassEnumeration.lean` have exact
successful bounded receipts for their finite graph declarations. The
conversion from positive real transition entries to their support relation is
`WRITTEN_PROVED` and remains an explicit real adapter.

## 4. Finite tree packet

### Certificate 4.1 — recurrent tree rows

For each terminal class, let \(\tau_{j,r}\) be the sum of weights of directed
spanning trees oriented toward root \(r\). Define

\[
(\sigma_j)_r=
\frac{\tau_{j,r}}{\sum_{q\in C_j}\tau_{j,q}}.
\]

Required conclusions:

```text
sigma_j >= 0
sum sigma_j = 1
sigma_j M_j(p0) = sigma_j
sigma_j(r) > 0 for every r
```

The empty tree handles a singleton class.

### Certificate 4.2 — transient cemetery tree

For the reference block \(Q=Q(p^0)\), put

\[
\ell_i=1-\sum_{k\in T}Q_{ik}.
\]

Every transient state reaches a positive-leak state. Adjoin a cemetery vertex.
The directed cofactor identity gives

\[
\det(I-Q)=
\sum_{\mathcal T\to\dagger}\operatorname{wt}(\mathcal T)>0.
\]

Hence \(I-Q\) is invertible.

### Certificate 4.3 — occupation row

There is a unique nonnegative row \(x\) satisfying

\[
x=\xi_T+xQ.
\]

The signed solution exists by invertibility. Its negative part is a
nonnegative subinvariant row; the positive-leak obstruction forces it to zero.
The same obstruction applied to differences proves uniqueness.

### Definition 4.4 — packet

\[
\beta_j=\xi(C_j)+xR_j(p^0)\mathbf1,
\qquad
\pi=(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c).
\]

Then \(\beta_j\ge0\) and \(\sum_j\beta_j=1\).

### Evidence map

| Item | Status |
|---|---|
| Rational finite-list sums and positive-leak obstruction | `KERNEL_VERIFIED` in exact G4/D5 receipts |
| Directed cofactor identity over actual real matrices | `WRITTEN_PROVED` |
| Ordered-field positivity and complete real packet | `WRITTEN_PROVED` |
| Lazy-minorization alternative on the protected segment | `WRITTEN_PROVED`; rational Doeblin subinterface `KERNEL_VERIFIED` |

## 5. Affine packet chart

Choose a representative \(r_j\in C_j\) and one omitted terminal class
\(C_c\). Define symbol features

\[
F_k(a)=\sum_{i\in T}x_iK_a(i,k),
\quad k\in T,
\]

\[
G_j(a)=\sum_{i\in T}\sum_{k\in C_j}x_iK_a(i,k),
\quad j<c,
\]

\[
H_{j,k}(a)=\sum_{i\in C_j}(\sigma_j)_iK_a(i,k),
\quad k\ne r_j.
\]

Their displayed number is

\[
|T|+(c-1)+\sum_j(|C_j|-1)=s-1.
\]

### Theorem interface 5.1 — chart preservation

If a strictly positive input law has the same expectations of all displayed
features as \(p^0\), then the same \(x,\beta_j,\sigma_j\) form its packet.

Proof obligations:

1. `F` preserves every occupation coordinate.
2. `G` preserves the first \(c-1\) fluxes.
3. Row conservation plus the occupation equation preserves the final flux.
4. `H` preserves every nonrepresentative stationary coordinate.
5. Stochastic row sums preserve the representative coordinate.
6. Positivity preserves the support decomposition and makes the preserved rows
   actual, not merely candidate, packet rows.

### Evidence map

`AffineKernelChart.lean` and `OccupationChart.lean` are
`CANDIDATE_UNCHECKED`. The real theorem is `WRITTEN_PROVED`.

## 6. Fixed-atom rank and sparse endpoint

Use

\[
p^0=(1-w,wu_N),
\qquad
p=(1-w,w\rho).
\]

After subtracting the first atom and dividing by \(w>0\), let
\(z_a\in\mathbb R^{s-1}\) be the feature column of tail symbol \(a\). Define

\[
r=\dim\operatorname{aff}\{z_a:a\in[N]\}.
\]

Then \(0\le r\le\min(N-1,s-1)\).

### Theorem interface 6.1 — rank-refined support elimination

There is a tail probability row \(\rho_*\) such that

\[
\sum_a(\rho_*)_az_a=\frac1N\sum_az_a,
\qquad
|\operatorname{supp}\rho_*|\le r+1.
\]

The constructive proof repeatedly follows a supported affine dependence until
one positive coordinate vanishes.

### Definition 6.2 — positive protected segment

\[
\rho_\lambda=(1-\lambda)\rho_*+\lambda u_N,
\qquad
p^\lambda=(1-w,w\rho_\lambda),
\quad 0<\lambda<1.
\]

Every \(p^\lambda\) is strictly positive and belongs to the same chart. No
state law at \(\lambda=0\) is used.

### Evidence map

`SparseFiber.lean` and `SparseFiberDimension.lean` are
`CANDIDATE_UNCHECKED`; the real rank-refined theorem is `WRITTEN_PROVED`.

## 7. Entropy separation

### Lemma 7.1 — fixed-atom entropy

\[
H(1-w,w\rho)=h_2(w)+wH(\rho).
\]

### Lemma 7.2 — selector upper bound

\[
H(\rho_\lambda)
\le h_2(\lambda)+(1-\lambda)H(\rho_*)
                  +\lambda\log_2N.
\]

### Lemma 7.3 — support entropy

If \(|\operatorname{supp}\rho_*|=m\), then

\[
H(\rho_*)\le\log_2m.
\]

### Lemma 7.4 — dyadic strict choice

For \(\lambda=2^{-k}\),

\[
h_2(\lambda)\le(k+2)2^{-k}.
\]

If \(m<N2^{-\varepsilon/w}\), choose a finite \(k\) with

\[
2^{-k}\left(\log_2\frac Nm+k+2\right)
<\log_2\frac Nm-\frac\varepsilon w.
\]

Then \(H(p^\lambda)<\alpha\log_2n-\varepsilon\).

All four lemmas are `WRITTEN_PROVED`. No complete real-entropy kernel receipt
is claimed.

## 8. Harmonic packet and Poisson gauge

### Definition 8.1 — harmonic reader values

\[
a_j=\sigma_jg_j,
\qquad
a|_{C_j}=a_j\mathbf1,
\]

\[
(I-Q)a_T=\sum_jR_j(a_j\mathbf1).
\]

Then \(Pa=a\) and

\[
\xi a=\sum_j\beta_ja_j=:\Pi_g.
\]

The scalar \(\Pi_g\) is common throughout the positive packet chart even when
the harmonic column itself varies.

### Lemma 8.2 — class Poisson solvability

For every class,

\[
(I-M_j)h_j=g_j-a_j\mathbf1
\]

is solvable because the right side has zero \(\sigma_j\)-mean. Fix the
representative gauge

\[
(h_j)_{r_j}=0.
\]

This gives a unique class solution. Then

\[
(I-Q)h_T=g_T-a_T+\sum_jR_jh_j
\]

gives a unique transient column and one definite global certificate \(h\).

### Lemma 8.3 — harmonic gauge space

The complete set of solutions of \((I-P)h=g-a\) is

\[
h+\ker(I-P).
\]

Moreover,

\[
\ker(I-P)\cong\mathbb R^c.
\]

The isomorphism assigns terminal constants \((d_1,\ldots,d_c)\), sets
\(q|_{C_j}=d_j\mathbf1\), and solves

\[
(I-Q)q_T=\sum_jR_j(d_j\mathbf1).
\]

The global constants are only the diagonal one-dimensional subspace. This
corrects the superseded claim that all solutions differ by one constant.

### Definition 8.4 — grounded span

For the representative-normalized certificate define

\[
\Omega_{\mathbf r}(P,g)=
\max_i h_i-\min_i h_i.
\]

It is finite for every fixed positive law. It is not asserted to be invariant
under all harmonic gauges.

### Lemma 8.5 — gauge invariance of the endpoint term

If \(Pq=q\), then

\[
(\xi-\xi P^H)q=0.
\]

Thus the exact boundary identity is independent of the chosen Poisson gauge.

### Evidence map

| Item | Status |
|---|---|
| Finite rational pairing and scaled boundary from supplied certificates | `KERNEL_VERIFIED` in `FinitePacketRatPoissonDoeblin.lean` |
| Real harmonic construction and classwise solvability | `WRITTEN_PROVED` |
| Harmonic gauge dimension and grounded certificate | `WRITTEN_PROVED`; no checked real module |
| Explicit protected-segment Doeblin span | `WRITTEN_PROVED`; rational contraction subinterface `KERNEL_VERIFIED` |

### Supplementary interface 8.6 — quotient-optimal Poisson span

`WRITTEN_PROVED` in
`research_programs/constructive_resource_elimination/harmonic_poisson_quotient_certificate.md`.
This supplement does not change the exact theorem target pinned at the start of
this specification.

Let

\[
\mathcal P(P,g,a)=\{h:(I-P)h=g-a\},
\qquad
\mathcal H(P)=\ker(I-P).
\]

Define the gauge-independent quantity

\[
\Omega_{\rm q}(P,g,a)
=\min_{h\in\mathcal P(P,g,a)}\operatorname{osc}(h)
=\min_{q\in\mathcal H(P)}\operatorname{osc}(h_0+q).
\]

The minimum exists.  After shifting by a global constant, impose
\(h(i_*)=0\); then
\(\|h\|_\infty\le\operatorname{osc}(h)\), so every bounded sublevel is
compact on the finite carrier.

For the terminal-class absorption basis \(q^{(j)}\),

\[
q^{(j)}|_{C_k}=\mathbf1_{\{j=k\}}\mathbf1,
\qquad
(I-Q)q_T^{(j)}=R_j\mathbf1,
\]

one has

\[
\mathcal H(P)=\operatorname{span}\{q^{(1)},\ldots,q^{(c)}\},
\qquad
\sum_jq^{(j)}=\mathbf1.
\]

Thus \(\Omega_{\rm q}\) is the value of the finite LP

```text
minimize    upper - lower
variables   d_1,...,d_{c-1}, lower, upper
subject to  lower <= h0(i) + sum_{j<c} d_j q^(j)(i) <= upper
            for every state i
```

where the final class coefficient is fixed to zero because equal shifts of all
class coefficients add a global constant.  The resulting finite boundary is

\[
|b_Hg-\Pi_g|
\le
\frac{d_{\rm TV}(\xi,\mu_H)}H\Omega_{\rm q}(P,g,a)
\le
\frac{\Omega_{\rm q}(P,g,a)}H
\le
\frac{\Omega_{\mathbf r}(P,g)}H.
\]

The first inequality uses the finite zero-mass dual estimate

\[
|\nu v|\le\frac12\|\nu\|_1\operatorname{osc}(v)
\qquad(\nu\mathbf1=0).
\]

No Lean source or receipt is claimed for this supplementary quotient
optimization.

### Supplementary interface 8.7 — dual quotient certificate

`WRITTEN_PROVED` in
`research_programs/constructive_resource_elimination/harmonic_poisson_dual_certificate.md`.
For any Poisson solution \(h_0\),

\[
\Omega_{\rm q}
=\max\left\{|\nu h_0|:
\nu q=0\ \forall q\in\ker(I-P),\ \|\nu\|_1\le2\right\}.
\]

Equivalently, using finite-dimensional row-space duality,

\[
\Omega_{\rm q}
=\max\left\{|z(g-a)|:\|z(I-P)\|_1\le2\right\}.
\]

If \(q^{(j)}\) is the terminal-class absorption basis and
\(A(\rho)=(\rho q^{(1)},\ldots,\rho q^{(c)})\), then

\[
\Omega_{\rm q}
=\max\left\{|\rho h_0-\sigma h_0|:
\rho,\sigma\text{ probability rows},\ A(\rho)=A(\sigma)\right\}.
\]

Thus \(\Omega_{\rm q}\) is the exact Poisson-potential diameter of a common
terminal-absorption fibre.  A primal Poisson column and a feasible dual row give
finite upper and lower certificates; matching values certify the exact constant.
No kernel receipt is claimed for the finite-dimensional norm-duality or
row-space adapters.

## 9. Finite boundary and ordinary-time contradiction

### Definition 9.1 — Cesàro row

\[
b_H(p)=\frac1H\sum_{t=0}^{H-1}\mu_t(p),
\qquad H\ge1.
\]

### Lemma 9.2 — exact harmonic–Poisson boundary

\[
b_Hg-\Pi_g
=\frac{(\xi-\mu_H)h}{H}.
\]

Hence

\[
|b_Hg-\Pi_g|
\le\frac{\Omega_{\mathbf r}(P,g)}H.
\]

The optional quotient refinement of Interface 8.6 gives the stronger canonical
bound

\[
|b_Hg-\Pi_g|
\le\frac{d_{\rm TV}(\xi,\mu_H)}H\Omega_{\rm q}(P,g,a)
\le\frac{\Omega_{\rm q}(P,g,a)}H.
\]

### Lemma 9.3 — fixed-law cutoffs

Put

\[
\zeta=\frac{1-2\delta}{4}.
\]

For the null \(p^0\) and the constructed alternative \(p^\lambda\), the
limsup hypotheses give finite cutoffs \(T_0,T_1\) with

\[
\mu_t(p^0)g\ge1-\delta-\zeta\quad(t\ge T_0),
\]

\[
\mu_t(p^\lambda)g\le\delta+\zeta\quad(t\ge T_1).
\]

### Lemma 9.4 — averaged lower gap

\[
b_H(p^0)g-b_H(p^\lambda)g
\ge1-2\delta-2\zeta-\frac{T_0+T_1}{H}.
\]

### Theorem 9.5 — contradiction

Let \(\Omega_i\) be the grounded spans for the two fixed laws. Any integer

\[
H\ge\max(1,T_0,T_1),
\qquad
H>\frac{2(T_0+T_1+\Omega_0+\Omega_1)}{1-2\delta}
\]

makes the harmonic–Poisson upper gap and the risk lower gap incompatible.

Therefore

\[
r+1\ge N2^{-\varepsilon/w},
\qquad
S\ge N2^{-\varepsilon/w}.
\]

The scalar algebra is `WRITTEN_PROVED`. A rational supplied-certificate form is
`KERNEL_VERIFIED`; the real limsup composition is an `OPEN_OBLIGATION` for
kernel verification.

## 10. Universal affine-feature sharpness

### Structure 10.1 — hub–leaf witness

For \(s\ge2\), put \(d=s-1\), states \(\{0,1,\ldots,d\}\), and initial state
zero. Choose \(c_i>0\) with \(\sum_i c_i<1\). From the hub, move to leaf \(i\)
with probability \(c_i\). From leaf \(i\), return to the hub exactly on active
input symbol \(i\).

On the positive fixed-atom slice

\[
\mathcal D_w=\{p_i>0:\sum_i p_i<w\},
\]

the chain is irreducible and aperiodic.

### Lemma 10.2 — packet formula

For reader \(g=\mathbf1_{\{0\}}\),

\[
\Pi_g(p)=
\left(1+\sum_i\frac{c_i}{p_i}\right)^{-1}.
\]

### Lemma 10.3 — reciprocal midpoint gap

For positive \(x,y\),

\[
\frac12\left(\frac1x+\frac1y\right)-\frac2{x+y}
=\frac{(x-y)^2}{2xy(x+y)}.
\]

Hence \(F(p)=\sum_i c_i/p_i\) is strictly midpoint convex.

### Theorem 10.4 — exact affine sharpness

No affine fibre through an interior point of \(\mathcal D_w\), defined by fewer
than \(d=s-1\) scalar affine feature equations, can have constant \(\Pi_g\).

The proof uses a nonzero common kernel direction and a short symmetric interior
segment. It concerns exact affine fibres; it does not exclude nonlinear level
sets or machine-specific lower-rank charts.

`AffineFeatureSharpness.lean` is `CANDIDATE_UNCHECKED`. It currently isolates
the reciprocal identity and packet formula; rank–nullity, interiority, and the
final sharpness theorem remain unimplemented.

## 11. Matching upper compiler

The C5 single-tree Shannon machine, run at estimation accuracy
\(\varepsilon/3\), uses a fixed state decision threshold

\[
\alpha\log_2n-\frac\varepsilon2.
\]

On a successful estimate, the equality promise lies strictly above the
threshold and the lower promise strictly below it. The state inventory and
expected completion bounds are \(O(n)\) at fixed parameters.

More precisely, with

\[
u=\min(1,\varepsilon/3),
\quad
R=\lceil\log_2n\rceil,
\quad
\ell=\lceil\log_2(1/\delta)\rceil,
\quad
d_0=2^{\lceil\log_2(128/u)\rceil},
\]

the exact C5 written allocation satisfies

\[
S_{\rm up}
\le88\cdot16384\,n d_0^6(\ell+3)^2+Rd_0+1,
\]

and

\[
T_*\le640\,n d_0^3(\ell+3).
\]

Every deterministic time \(t\ge2T_*/\delta\) has estimation error at most
\(\delta\). These are the C5 constants; the different, looser 20261209
Cartesian inventory is retained only as historical evidence.

The exact C5 receipt verifies finite trace normalization, ranked composition,
literal coding, scaled ordinary-time risk, and the compiler in its recorded
scope. The real entropy coin, concentration inequalities, and complete analytic
schedule remain `WRITTEN_PROVED`, not end-to-end `KERNEL_VERIFIED`.

## 12. Dependency graph

```text
ReferenceRoot
    |
BOSMachine -> PositiveSupport -> TerminalDecomposition
                                  |             |
                                  v             v
                            CemeteryTree   RecurrentTrees
                                  \             /
                                   TreePacket
                                       |
                                  AffineChart
                                       |
                                  EffectiveRank
                                       |
                                  SparseEndpoint
                                       |
                                  EntropyGap
                                       |
TreePacket -> HarmonicPacket -> GroundedPoisson -> BoundaryIdentity
                                      |
                                      v
                             QuotientPoissonLP
                                                     |
RiskLimsup ------------------------------------------+
                                                     |
                                                LowerBound

C5Trace + C5LiteralCode + AnalyticSchedule -> MatchingUpper

HubLeafPacket + StrictMidpoint + RankNullity -> AffineSharpness
```

## 13. Exact module correspondence

| Specification node | Existing module or source | State |
|---|---|---|
| Positive support paths | `FiniteReachability.lean` | `KERNEL_VERIFIED` in exact receipt |
| Terminal classes | `FiniteTerminalClassEnumeration.lean` | `KERNEL_VERIFIED` in exact receipt |
| Finite packet boundary | `FinitePacketBoundary.lean` | `KERNEL_VERIFIED` abstract finite interface |
| Positive-leak obstruction | `FinitePacketOccupationRatCore.lean` | `KERNEL_VERIFIED` rational finite interface |
| Real directed trees | `finite_tree_realization_for_csp0028.md` | `WRITTEN_PROVED` |
| Lazy real adapter | `lazy_minorized_csp0028_completion.md` | `WRITTEN_PROVED` |
| Affine packet chart | `AffineKernelChart.lean` | `CANDIDATE_UNCHECKED` |
| Sparse support pivot | `SparseFiber.lean` | `CANDIDATE_UNCHECKED` |
| Rank bridge | `SparseFiberDimension.lean` | `CANDIDATE_UNCHECKED` |
| Poisson/Doeblin finite algebra | `FinitePacketRatPoissonDoeblin.lean` | `KERNEL_VERIFIED` exact rational scope |
| Global real harmonic boundary | `harmonic_poisson_reader_certificate.md` | `WRITTEN_PROVED`, corrected gauge statement |
| Gauge-optimal quotient span and LP | `harmonic_poisson_quotient_certificate.md` | `WRITTEN_PROVED` supplement; no receipt |
| Dual quotient / absorption-fibre certificate | `harmonic_poisson_dual_certificate.md` | `WRITTEN_PROVED` supplement; no receipt |
| Scalar decision gap | `FiniteLaw.lean`, `FinitePacketAlgebra.lean` | `CANDIDATE_UNCHECKED` |
| Affine sharpness algebra | `AffineFeatureSharpness.lean` | `CANDIDATE_UNCHECKED` |
| C5 finite traces | `FiniteTraceKernel.lean` | `KERNEL_VERIFIED` exact receipt |
| C5 literal BOS code | `LiteralStateBOS.lean` | `KERNEL_VERIFIED` exact receipt |
| Complete theorem | canonical end-to-end manuscript | `WRITTEN_PROVED`; no end-to-end receipt |

## 14. Remaining formal obligations

The following are sufficient for an end-to-end checked theorem and remain open:

1. A real finite-probability carrier and mixed-kernel adapter for the BOS
   machine.
2. A checked directed-tree or lazy-minorization construction of actual real
   packet rows.
3. A checked affine chart with omitted-coordinate conservation.
4. A checked real rank-refined sparse endpoint.
5. Real entropy definitions, selector inequality, support entropy, and dyadic
   strict-gap selection.
6. The real harmonic space theorem, representative grounding, Poisson
   solvability, gauge-invariant endpoint identity, and optional quotient-span
   optimization.
7. An exact abstraction of pointwise limsup sufficient for the two fixed-law
   cutoffs and finite-prefix average bound.
8. The hub–leaf stochastic adapter, strict midpoint convexity, rank–nullity,
   and the final affine sharpness theorem.
9. Composition with the exact C5 analytic schedule and threshold transfer.

No absence of a local Lean run changes the written status of these obligations.
Conversely, no source file without a successful exact receipt is counted as
kernel verification.

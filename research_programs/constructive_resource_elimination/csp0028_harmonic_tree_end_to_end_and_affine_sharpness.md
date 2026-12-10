# End-to-end harmonic--tree proof and the sharp affine-feature boundary for CSP-0028

10 December 2026.

Status: **WORKING_PROOF**. This note gives one canonical written composition of
the finite-tree packet, the sparse fixed-atom fibre, the real entropy gap, the
global harmonic--Poisson boundary identity, and the original ordinary-time BOS
contract. It also settles a separate question left open by the preceding G5
notes: the universal `s - 1` affine-feature budget is sharp in the worst case,
even for a single binary reader and an irreducible aperiodic machine.

The lower theorem, the feature sharpness theorem, and the structured reductions
below are mathematical statements. They are not represented as an end-to-end
Lean verification, an exhaustive priority certification, or an externally
accepted solution. The canonical problem status remains `OPEN_SUPPORTED`.

This revision corrects two post-publication issues in the source merged by PR
#29. First, global Poisson solutions for a chain with several terminal classes
differ by the full harmonic space, rather than only by global constants; the
proof now fixes one representative gauge per class and proves gauge invariance
of the boundary term. Second, the displayed upper constants now come from the
exact C5 literal allocation instead of the looser 20261209 inventory. Neither
correction changes the theorem statement or any maturity status. The exact
formal specification is
[`CSP0028EndToEndSpecification.md`](../../formalizations/Scientific/Inference/CSP0028EndToEndSpecification.md).

The provenance of the ingredients is kept separate:

* the directed-tree stationary and cemetery-tree occupation bridge is the D5
  contribution in
  [`finite_tree_realization_for_csp0028.md`](finite_tree_realization_for_csp0028.md);
* the protected-segment lazy composition and rational Poisson--Doeblin
  interface are the D5 contribution in
  [`lazy_minorized_csp0028_completion.md`](lazy_minorized_csp0028_completion.md);
* the global harmonic--Poisson boundary identity is the B5 contribution in
  [`harmonic_poisson_reader_certificate.md`](harmonic_poisson_reader_certificate.md);
* the literal complete-trial and ordinary-clock upper interfaces are the C5
  contribution in
  [`finite_trace_semantics_and_bos_bridge.md`](../../papers/reverse_hierarchical_entropy/finite_trace_semantics_and_bos_bridge.md);
* the exact affine-feature obstruction and the canonical synthesis in this
  note are new in this G5 continuation.

## 1. Exact contract and theorem

Fix

\[
  n\ge 2,\qquad 0<\alpha<1,\qquad \varepsilon>0,
  \qquad 0<\delta<\frac12,
\]

and put \(N=n-1\). A machine consists of:

1. a finite allocated state set \(\mathcal S\), with \(|\mathcal S|=S\);
2. a predetermined initial state \(s_0\);
3. for every input letter \(a\in[n]\), a row-stochastic matrix
   \(K_a\) on \(\mathcal S\), incorporating all fresh private randomization;
4. one iid input letter consumed at every ordinary update; and
5. a fixed binary decision \(g:\mathcal S\to\{0,1\}\), where \(g=1\)
   declares the equality-entropy hypothesis.

For an input law \(p\), the ordinary state transition matrix and state law are

\[
  P(p)=\sum_{a=1}^n p_aK_a,
  \qquad \mu_t(p)=\delta_{s_0}P(p)^t.                 \tag{1.1}
\]

The promised risk is

\[
\begin{aligned}
 \sup_{H(p)=\alpha\log_2 n}
   \limsup_{t\to\infty}\bigl(1-\mu_t(p)g\bigr)&\le\delta,\\
 \sup_{H(p)\le\alpha\log_2 n-\varepsilon}
   \limsup_{t\to\infty}\mu_t(p)g&\le\delta.          \tag{1.2}
\end{aligned}
\]

No common finite cutoff over all laws is assumed. The proof chooses two fixed
laws first and then uses the two individual cutoffs supplied by (1.2).

Let \(h_2\) be binary entropy in bits. There is a unique

\[
  w=w_n\in\left(0,\frac{N}{N+1}\right)               \tag{1.3}
\]

such that

\[
  h_2(w)+w\log_2N=\alpha\log_2n.                     \tag{1.4}
\]

For \(N=1\), the logarithmic term is zero. The uniqueness proof appears in
Section 3.

### Theorem 1.1 -- end-to-end lower bound

Every machine satisfying (1.2) has

\[
  \boxed{
  S\ge N\,2^{-\varepsilon/w}.}                       \tag{1.5}
\]

For fixed \(\alpha,\varepsilon,\delta\), one has \(w_n\to\alpha\), so
(1.5) is \(\Omega(n)\). The separately attributed reverse-hierarchical
construction gives \(O(n)\) states and a uniform \(O(n)\) sufficient ordinary
sample count at fixed parameters. Thus the current written order is
\(\Theta(n)\).

The lower implication does not assume irreducibility, aperiodicity, a spectral
gap, a uniform mixing time, rational transitions, equality of individual-time
state laws, or evaluation of a state law at a sparse boundary input.

## 2. Reachable support and finite tree packet

Fix the strictly positive reference input

\[
  p^0=\left(1-w,\frac wN,\ldots,\frac wN\right).       \tag{2.1}
\]

For every strictly positive input \(p\),

\[
 P(p)_{ij}>0
 \quad\Longleftrightarrow\quad
 K_a(i,j)>0\text{ for at least one }a,                \tag{2.2}
\]

because all summands are nonnegative and every \(p_a\) is positive. Restrict
to the states reachable from \(s_0\) in this common graph. Denote the resulting
set by \(U\), and write

\[
  s=|U|\le S.                                         \tag{2.3}
\]

The restriction is closed under every \(K_a\), so it preserves every actual
state law. Split the common graph into its transient vertices \(T\) and terminal
communicating classes \(C_1,\ldots,C_c\). Here \(c\ge1\); classes may be
periodic or singleton. In the corresponding ordering,

\[
P(p)=
\begin{pmatrix}
Q(p)&R_1(p)&\cdots&R_c(p)\\
0&M_1(p)&&0\\
\vdots&&\ddots&\\
0&0&&M_c(p)
\end{pmatrix}.                                        \tag{2.4}
\]

At \(p^0\), the directed-tree construction gives a strictly positive
stationary probability row \(\sigma_j\) on every \(C_j\). Explicitly, if
\(\tau_{j,r}\) is the sum of the weights of all directed spanning trees of
\(M_j(p^0)\) oriented toward root \(r\), then

\[
  (\sigma_j)_r=\frac{\tau_{j,r}}{\sum_{q\in C_j}\tau_{j,q}}.             \tag{2.5}
\]

Strong connectivity supplies at least one positive tree toward every root.
For a singleton class, the empty tree has weight one.

For the transient block, put

\[
  \ell_i=1-\sum_{k\in T}Q(p^0)_{ik}.                  \tag{2.6}
\]

Every transient vertex reaches a vertex with positive leak. After adjoining a
cemetery state, the directed matrix--tree identity gives

\[
  \det(I-Q(p^0))
  =\sum_{\mathcal T\to\dagger}\operatorname{wt}(\mathcal T)>0.          \tag{2.7}
\]

Consequently \(I-Q(p^0)\) is invertible. There is a unique nonnegative row
\(x\) satisfying

\[
  x=\xi_T+xQ(p^0),                                    \tag{2.8}
\]

where \(\xi=\delta_{s_0}\). Nonnegativity and uniqueness can be proved by the
positive-leak subinvariance obstruction, without assuming that
\((I-Q)^{-1}\) is entrywise positive. If \(T=\varnothing\), \(x\) is the
unique empty row.

Define

\[
  \beta_j=\xi(C_j)+xR_j(p^0)\mathbf1,
  \qquad
  \pi=(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c).      \tag{2.9}
\]

Multiplying (2.8) by \(\mathbf1\) and using row conservation proves

\[
  \sum_{j=1}^c\beta_j=1.                              \tag{2.10}
\]

This is the finite reference packet. No limiting state law is needed to form
it.

## 3. Reference entropy and degenerate promise regimes

Let

\[
  f_N(u)=h_2(u)+u\log_2N,
  \qquad 0\le u\le\frac{N}{N+1}.                      \tag{3.1}
\]

Then \(f_N(0)=0\), \(f_N(N/(N+1))=\log_2(N+1)\), and in the open interval

\[
  f_N'(u)=\log_2\frac{N(1-u)}u>0.                     \tag{3.2}
\]

Hence (1.3)--(1.4) have a unique solution, including \(N=1\), where the
interval is \([0,1/2]\).

Two degenerate regimes require no sparse construction.

* If \(n=2\), then \(N=1\) and the right side of (1.5) is strictly less than
  one. Since every machine has at least one state, (1.5) is automatic.
* If \(\varepsilon>\alpha\log_2n\), then the alternative promise is empty. If
  \(\varepsilon=\alpha\log_2n\), it consists exactly of the zero-entropy point
  masses. In either case, since
  \(w\log_2N\le\alpha\log_2n\), one has
  \(N2^{-\varepsilon/w}\le1\), and again (1.5) follows from \(S\ge1\).

Thus the nontrivial contradiction may assume

\[
  N\ge2,
  \qquad S<N2^{-\varepsilon/w},                       \tag{3.3}
\]

which in particular implies that the lower promise is nonempty.

## 4. The common affine packet and its actual rank

Choose one representative \(r_j\in C_j\) in every terminal class and designate
one class \(C_c\). For every input symbol \(a\), form the following real
features from the reference rows \(x,\sigma_j\):

\[
 F_k(a)=\sum_{i\in T}x_iK_a(i,k)
 \quad(k\in T),                                       \tag{4.1}
\]

\[
 G_j(a)=\sum_{i\in T}\sum_{k\in C_j}x_iK_a(i,k)
 \quad(1\le j<c),                                     \tag{4.2}
\]

and

\[
 H_{j,k}(a)=\sum_{i\in C_j}(\sigma_j)_iK_a(i,k)
 \quad(k\in C_j\setminus\{r_j\}).                   \tag{4.3}
\]

Their displayed number is exactly

\[
 |T|+(c-1)+\sum_j(|C_j|-1)=s-1.                       \tag{4.4}
\]

Let \(\mathcal F\) be the normalized nonnegative input fibre on which the
expectation of every displayed feature agrees with its expectation at \(p^0\).
At every strictly positive \(p\in\mathcal F\):

1. the support graph and block partition are the same;
2. (4.1) gives \(x=\xi_T+xQ(p)\), and the positive-leak theorem makes this
   the unique nonnegative occupation row;
3. (4.2) preserves the first \(c-1\) class fluxes, while the last follows from
   total transient conservation;
4. (4.3) preserves all nonrepresentative stationary coordinates, while the
   representative coordinate follows from row stochasticity; and
5. the same \(x,\beta_j,\sigma_j,\pi\) is a finite packet for \(P(p)\).

The list length \(s-1\) is only a universal upper bound. On the fixed-atom
slice

\[
  p=(1-w,w\rho),\qquad \rho\in\Delta_N,               \tag{4.5}
\]

subtract the contribution of the first atom and divide by \(w\). Let
\(z_a\in\mathbb R^{s-1}\) be the resulting feature column of tail symbol
\(a\in[N]\), and define

\[
  r=\dim\operatorname{aff}\{z_a:a\in[N]\}.            \tag{4.6}
\]

Then

\[
  0\le r\le\min(N-1,s-1).                             \tag{4.7}
\]

This actual affine rank, rather than the raw list length, controls the sparse
endpoint.

## 5. Sparse endpoint with the rank-refined support bound

The uniform tail \(u_N\) represents its feature expectation as the barycenter
of the columns \(z_a\). Caratheodory elimination in their affine hull produces
a probability row \(\rho_*\) such that

\[
 \sum_a(\rho_*)_az_a=\frac1N\sum_az_a,
 \qquad
 m:=|\operatorname{supp}\rho_*|\le r+1\le s\le S.      \tag{5.1}
\]

An elementary proof repeatedly uses a nonzero affine dependence on the current
positive support and moves until one coefficient vanishes. Normalization forces
the direction to have both signs, and old zero coordinates remain zero.

For \(0<\lambda<1\), define

\[
 \rho_\lambda=(1-\lambda)\rho_*+\lambda u_N,
 \qquad
 p^\lambda=(1-w,w\rho_\lambda).                       \tag{5.2}
\]

Every \(p^\lambda\) is strictly positive and belongs to the same affine fibre.
The sparse boundary law \((1-w,w\rho_*)\) is used only to form the segment; no
state law, graph decomposition, or continuity assertion is evaluated at that
boundary.

The rank-refined conclusion is already useful independently of the worst-case
bound:

### Corollary 5.1 -- effective chart-rank lower bound

For every correct machine, the actual fixed-atom chart rank satisfies

\[
  r+1\ge N2^{-\varepsilon/w}.                          \tag{5.3}
\]

Indeed, the proof below uses only \(m\le r+1\). Since \(r+1\le s\le S\),
(5.3) implies (1.5).

## 6. Strict real entropy separation

For every tail law \(\rho\),

\[
 H(1-w,w\rho)=h_2(w)+wH(\rho).                        \tag{6.1}
\]

Introduce a Bernoulli selector solely for the entropy calculation in (5.2).
The chain rule and nonnegativity of conditional entropy give

\[
 H(\rho_\lambda)
 \le h_2(\lambda)+(1-\lambda)H(\rho_*)
                   +\lambda\log_2N.                  \tag{6.2}
\]

Because \(\rho_*\) has support at most \(m\), Jensen's inequality gives
\(H(\rho_*)\le\log_2m\). Combining this with (1.4) and (6.1)--(6.2),

\[
 H(p^0)-H(p^\lambda)
 \ge w\left((1-\lambda)\log_2\frac Nm-h_2(\lambda)\right).             \tag{6.3}
\]

Assume the negation of (5.3), and set

\[
  L=\log_2\frac{N}{r+1}>\frac\varepsilon w.           \tag{6.4}
\]

For \(\lambda=2^{-k}\), \(k\ge1\),

\[
 h_2(\lambda)\le(k+2)2^{-k}.                          \tag{6.5}
\]

This follows from
\(-(1-\lambda)\ln(1-\lambda)\le\lambda\),
\(-\lambda\ln\lambda=k\lambda\ln2\), and
\(1/\ln2<2\). Since \(2^{-k}(L+k+2)\to0\), choose a finite integer \(k\)
such that

\[
 2^{-k}(L+k+2)<L-\frac\varepsilon w.                  \tag{6.6}
\]

Then (6.3)--(6.6), together with \(m\le r+1\), imply

\[
 H(p^\lambda)<\alpha\log_2n-\varepsilon.              \tag{6.7}
\]

Thus \(p^0\) belongs to the equality promise and the strictly positive
\(p^\lambda\) belongs to the lower promise, while both preserve the same
finite packet.

## 7. Harmonic packet and one global Poisson column

Fix any strictly positive \(p\in\mathcal F\), abbreviate \(P=P(p)\), and keep
the block form (2.4). On every terminal class put

\[
 a_j=\sigma_jg_j.                                      \tag{7.1}
\]

Define a column \(a\) by

\[
 a|_{C_j}=a_j\mathbf1,
 \qquad
 (I-Q)a_T=\sum_jR_j(a_j\mathbf1).                      \tag{7.2}
\]

The cemetery-tree argument makes \(I-Q\) invertible for every positive point
of the chart, so (7.2) is well-defined and

\[
  Pa=a.                                                \tag{7.3}
\]

Using the common occupation row and class masses,

\[
\begin{aligned}
 \xi a
 &=\xi_T(I-Q)^{-1}\sum_jR_j(a_j\mathbf1)
   +\sum_j\xi(C_j)a_j\\
 &=\sum_j\beta_ja_j
 =:\Pi_g.                                             \tag{7.4}
\end{aligned}
\]

Although the harmonic columns for \(p^0\) and \(p^\lambda\) may differ, the
scalar \(\Pi_g\) is common because \(\beta_j,\sigma_j\), and \(g\) are common.

For every class choose a solution

\[
 (I-M_j)h_j=g_j-a_j\mathbf1.                          \tag{7.5}
\]

The right side has zero \(\sigma_j\)-mean, and uniqueness of invariant signed
rows up to scale gives finite-dimensional solvability. The class solutions are
not unique: they differ by constants on their respective classes. Use the
representatives \(r_j\) already chosen in Section 4 and impose the gauges

\[
 (h_j)_{r_j}=0\qquad(1\le j\le c).                    \tag{7.5a}
\]

There is exactly one class solution satisfying (7.5)--(7.5a). Define the
transient coordinates by

\[
 (I-Q)h_T=g_T-a_T+\sum_jR_jh_j.                       \tag{7.6}
\]

Then

\[
  (I-P)h=g-a.                                         \tag{7.7}
\]

This representative-normalized construction selects one definite global
solution. The complete solution set of (7.7) is

\[
 h+\ker(I-P),                                         \tag{7.7a}
\]

not merely \(h+\mathbb R\mathbf1\) when there is more than one terminal
class. Indeed, assigning arbitrary constants \(d_j\) on the terminal classes
and extending them through

\[
 (I-Q)q_T=\sum_jR_j(d_j\mathbf1)                      \tag{7.7b}
\]

produces every harmonic column \(q\) with \(Pq=q\). The harmonic space has
dimension \(c\); the global constants form only its one-dimensional diagonal
subspace. For the representative-normalized solution define the finite
certificate size

\[
  \Omega_{\mathbf r}(P,g)=\operatorname{osc}(h)
  =\max_{i\in U}h_i-\min_{i\in U}h_i.                 \tag{7.8}
\]

No uniform bound on \(\Omega_{\mathbf r}(P,g)\) over the whole positive simplex
is needed. Only its finiteness at the two fixed laws matters. A different
choice of class gauges changes \(h\) by a harmonic column and can change its
oscillation, but it does not change the exact boundary identity below: for
every harmonic \(q\),

\[
 (\xi-\mu_H)q=\xi q-\xi P^Hq=0.                       \tag{7.9}
\]

Thus the identity is gauge invariant, while the displayed numerical constant
belongs to the stated representative gauge. The protected-segment Doeblin
construction in the D5 note supplies a separate explicit uniformly bounded
choice of gauges; the tree route used here needs only the finiteness of the two
fixed certificates.

## 8. Exact finite-horizon boundary and contradiction

For \(H\ge1\), write

\[
 b_H(p)=\frac1H\sum_{t=0}^{H-1}\mu_t(p).              \tag{8.1}
\]

Since \(Pa=a\), every ordinary-time law has harmonic expectation
\(\mu_ta=\xi a=\Pi_g\). The exact telescoping identity

\[
 b_HP-b_H=\frac{\mu_H-\xi}{H}                         \tag{8.2}
\]

and (7.7) give

\[
 \boxed{
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}.}                  \tag{8.3}
\]

Both \(\xi h\) and \(\mu_Hh\) are convex combinations of the coordinates of
\(h\). Therefore

\[
 \boxed{
 |b_Hg-\Pi_g|\le\frac{\Omega_{\mathbf r}(P,g)}H.}     \tag{8.4}
\]

Apply this separately to \(p^0\) and \(p^\lambda\), and put

\[
 \Omega_0=\Omega_{\mathbf r}(P(p^0),g),
 \qquad
 \Omega_1=\Omega_{\mathbf r}(P(p^\lambda),g).        \tag{8.5}
\]

The common scalar packet gives

\[
 |b_H(p^0)g-b_H(p^\lambda)g|
 \le\frac{\Omega_0+\Omega_1}{H}.                     \tag{8.6}
\]

Set

\[
 \zeta=\frac{1-2\delta}{4}>0.                        \tag{8.7}
\]

From the two pointwise limsup assertions in (1.2), there are finite integers
\(T_0,T_1\) such that for every \(t\ge T_0\),

\[
 \mu_t(p^0)g\ge1-\delta-\zeta,                        \tag{8.8}
\]

and for every \(t\ge T_1\),

\[
 \mu_t(p^\lambda)g\le\delta+\zeta.                   \tag{8.9}
\]

The first \(T_i\) terms cost at most \(T_i/H\), so

\[
 b_H(p^0)g-b_H(p^\lambda)g
 \ge1-2\delta-2\zeta-\frac{T_0+T_1}{H}.              \tag{8.10}
\]

Choose an integer \(H\) satisfying

\[
 H\ge\max(1,T_0,T_1),
 \qquad
 H>\frac{2(T_0+T_1+\Omega_0+\Omega_1)}{1-2\delta}.    \tag{8.11}
\]

The Archimedean property supplies such an integer. Equations (8.6) and (8.10)
are then incompatible. This contradiction proves (5.3), hence (1.5).

Notice what the temporal proof does and does not use. It uses neither the
complete packet row \(\pi\) nor a total-variation estimate for \(b_H-\pi\).
It uses only the common scalar \(\Pi_g\), one finite global Poisson column for
each law, and the original two individual limsup cutoffs.

## 9. Matching upper construction and explicit dependence

Use the C5 literal Shannon reverse-hierarchy machine with estimation accuracy
\(\varepsilon/3\) and confidence parameter \(\delta\). Let

\[
 u=\min(1,\varepsilon/3),
 \qquad
 R=\left\lceil\log_2 n\right\rceil,
 \qquad
 \ell=\left\lceil\log_2(1/\delta)\right\rceil,         \tag{9.1}
\]

and choose the power of two

\[
 d_0=2^{\lceil\log_2(128/u)\rceil},
 \qquad
 \frac{u}{256}<\frac1{d_0}\le\frac{u}{128}.           \tag{9.2}
\]

The exact C5 allocation and its written estimate give

\[
 S_{\rm up}
 \le88\cdot16384\,n d_0^6(\ell+3)^2+Rd_0+1,          \tag{9.3}
\]

and expected completion time

\[
 T_*\le640\,n d_0^3(\ell+3).                         \tag{9.4}
\]

At every deterministic ordinary time

\[
 t\ge\frac{2T_*}{\delta},                             \tag{9.5}
\]

the entropy estimate has error at most \(\varepsilon/3\) with probability at
least \(1-\delta\). Assign the equality decision exactly when the fixed state
estimate exceeds

\[
 \alpha\log_2n-\frac\varepsilon2.                    \tag{9.6}
\]

On the successful-estimation event, the null estimate is at least
\(\alpha\log_2n-\varepsilon/3\), while every alternative estimate is at most
\(\alpha\log_2n-2\varepsilon/3\). Thus (9.6) is strictly separated on both
promises. No state or transition is added. At fixed parameters, (9.3)--(9.4)
are \(O(n)\).

The earlier 20261209 manuscript used a different, looser Cartesian inventory;
its constants are not substituted for (9.3)--(9.4). The C5 kernel receipt
verifies finite complete-trial normalization, ranked
concatenation, literal finite-state coding, scaled ordinary-time risk, and the
BOS-shaped compiler in its exact recorded scope. It does not promote the real
entropy coin, Hoeffding, Markov, or the complete schedule beyond the written
proof boundary stated in that receipt.

## 10. The universal affine-feature question

The global boundary identity proves that preserving one scalar packet
\(\Pi_g\) is sufficient for the reader contradiction. It does not follow that
one can preserve that scalar on a universally large affine fibre. The next
theorem shows that no universal exact improvement below \(s-1\) is possible
under the original machine hypotheses.

### Theorem 10.1 -- sharpness of the universal `s - 1` budget

For every integer \(s\ge2\), there is an \(s\)-state homogeneous randomized
machine, a fixed binary reader, a fixed-atom positive input slice of affine
dimension \(s-1\), and an interior reference input such that the following
holds:

> If an affine fibre through the reference is defined by fewer than \(s-1\)
> scalar affine feature equations, then the scalar harmonic reader packet is
> not constant on that fibre.

The machine is irreducible and aperiodic at every positive input in the slice.
Consequently, the existing universal \(s-1\) feature count is worst-case
optimal even when only one binary reader packet, rather than the full stationary
row, must be preserved.

**Construction.** Put \(d=s-1\). Use states

\[
 U=\{0,1,\ldots,d\},                                   \tag{10.1}
\]

where state \(0\) is a hub and is the predetermined initial state. The input
alphabet consists of one distinguished fixed atom, active tail symbols
\(1,\ldots,d\), and one slack tail symbol.
Fix a tail mass \(0<w<1\), and parameterize the positive fixed-atom slice by

\[
 \mathcal D_w=
 \left\{p=(p_1,\ldots,p_d):p_i>0,
          \ \sum_{i=1}^dp_i<w\right\}.                 \tag{10.2}
\]

The slack probability is \(w-\sum_i p_i\), and the distinguished atom has
probability \(1-w\). Thus \(\mathcal D_w\) is an open convex set of dimension
\(d=s-1\).

Choose constants

\[
 c_i>0,
 \qquad C:=\sum_{i=1}^dc_i<1.                         \tag{10.3}
\]

At the hub, independently of the observed symbol, move to leaf \(i\) with
probability \(c_i\) and remain at the hub with probability \(1-C\). At leaf
\(i\), return to the hub exactly when the observed symbol is active symbol
\(i\); otherwise remain at leaf \(i\). Every update still consumes exactly one
iid symbol. The private hub randomization is part of the fixed transition row.

For every \(p\in\mathcal D_w\), the chain is irreducible because every leaf
returns to the hub with positive probability \(p_i\), and the hub reaches every
leaf with positive probability \(c_i\). It is aperiodic because the hub has the
positive self-loop \(1-C\).

Let

\[
 g=\mathbf1_{\{0\}}.                                  \tag{10.4}
\]

If \(\pi(p)\) is the unique stationary row, the leaf balance equations are

\[
 \pi_i(p)p_i=\pi_0(p)c_i.                             \tag{10.5}
\]

Normalization therefore gives the exact scalar packet

\[
 \Pi_g(p)=\pi_0(p)
 =\frac{1}{1+\displaystyle\sum_{i=1}^d c_i/p_i}.       \tag{10.6}
\]

Define

\[
 F(p)=\sum_{i=1}^d\frac{c_i}{p_i}.                    \tag{10.7}
\]

For positive \(x,y\), the exact midpoint identity is

\[
 \frac12\left(\frac1x+\frac1y\right)
 -\frac{2}{x+y}
 =\frac{(x-y)^2}{2xy(x+y)}.                           \tag{10.8}
\]

It is strictly positive when \(x\ne y\). Multiplying by \(c_i>0\) and summing
proves that \(F\) is strictly midpoint convex on \(\mathcal D_w\). Since
\(\Pi_g=(1+F)^{-1}\), no nontrivial affine line segment in \(\mathcal D_w\)
can lie in a level set of \(\Pi_g\).

Now take any interior reference \(p^0\in\mathcal D_w\) and any \(r<d\)
scalar affine features. Their homogeneous coefficient map has a nonzero kernel
direction \(v\), by rank--nullity. For sufficiently small \(t>0\), both
\(p^0+tv\) and \(p^0-tv\) belong to \(\mathcal D_w\) and have exactly the same
feature values as \(p^0\). If the fibre preserved \(\Pi_g\), all three packet
values would agree, contradicting strict midpoint convexity. Hence
\(r\ge d=s-1\). \(\square\)

This obstruction is exact and nonlinear. At one reference point, a single
gradient equation preserves the packet only to first order. Curvature destroys
exact constancy along the resulting affine tangent directions. Thus a tangent
or differential rank argument cannot replace the exact fibre theorem.

## 11. Structured reductions that remain valid

The sharpness theorem rules out a universal improvement. It does not prevent
substantial machine-specific reductions.

### 11.1 Actual feature rank

The rank refinement (4.6)--(5.3) always applies. Redundant packet equations may
be deleted, and the endpoint support is \(r+1\), not automatically \(s\).
This is the strongest unconditional affine reduction supplied by the existing
packet chart.

### 11.2 Decision-homogeneous terminal classes

Suppose the binary reader is constant on every terminal class. Write that
constant as \(a_j\in\{0,1\}\). The class stationary means then do not depend on
the candidate transition probabilities. Form the reference harmonic extension
\(a^0\). It is enough to impose the \(|T|\) affine equations

\[
 (P(p)a^0)_i=a_i^0\qquad(i\in T).                     \tag{11.1}
\]

On every terminal class, harmonicity is automatic because \(a^0\) is constant
there. Thus \(P(p)a^0=a^0\) globally and \(\xi a^0\) is the common scalar
packet. The terminal Poisson right side vanishes, and the transient Poisson
equation is solved through \(I-Q(p)\). Therefore a sparse endpoint exists with

\[
 |\operatorname{supp}\rho_*|
 \le r_T+1\le |T|+1.                                  \tag{11.2}
\]

In this subclass, a correct tester must satisfy the stronger machine-specific
bound

\[
 |T|+1\ge N2^{-\varepsilon/w}.                        \tag{11.3}
\]

Large recurrent classes whose decisions are internally constant do not improve
the lower route.

### 11.3 Fixed harmonic--Poisson certificate rank

At the reference, choose columns \(a^0,h^0\) satisfying

\[
 P(p^0)a^0=a^0,
 \qquad
 (I-P(p^0))h^0=g-a^0.                                 \tag{11.4}
\]

For a candidate input, the same certificates remain valid if

\[
 P(p)a^0=P(p^0)a^0,
 \qquad
 P(p)h^0=P(p^0)h^0.                                   \tag{11.5}
\]

These are affine equations in \(p\). Let \(r_{HP}\) be the affine rank of
their tail symbol columns after normalization and the fixed atom are removed.
Then the same finite-horizon identity holds throughout the resulting positive
fibre, with common \(\Pi_g=\xi a^0\), and support elimination gives

\[
 |\operatorname{supp}\rho_*|\le r_{HP}+1.             \tag{11.6}
\]

This can be smaller than \(s\) for a particular machine, but it can also be
larger than the packet-chart rank. The usable bound is

\[
 1+\min(r,r_{HP}).                                     \tag{11.7}
\]

The star-chain obstruction shows that no universal estimate
\(r_{HP}<s-1\) is possible.

## 12. Source alignment and priority boundary

The external problem source fixes a predetermined initial state, a possibly
randomized time-invariant update driven by one iid observation, and a fixed
state estimate. Its Section VII explicitly asks for the binary test

\[
 H(p)=\alpha\log n
 \quad\text{versus}\quad
 H(p)\le\alpha\log n-\varepsilon,
 \qquad 0<\alpha<1.                                   \tag{12.1}
\]

The lower proof above uses exactly that model and pointwise ordinary-time
limsup risk. It neither replaces the clock by stopping-time output nor assumes
a uniform finite sample bound for the lower machine.

The nearest established antecedents include finite-memory uniformity testing,
finite-state bias estimation, constant-word streaming entropy estimators,
finite Markov-chain decomposition, the directed matrix--tree theorem,
Caratheodory support elimination, Doeblin contraction, Poisson equations, and
Shannon's chain rule. The targeted comparison found no later primary theorem
stating the same intermediate-level finite-state result under the exact BOS
contract. That negative result is not exhaustive novelty evidence.

The scoped candidate contribution is the precise composition of:

* the finite real packet and exact affine chart;
* the fixed-atom rank-refined sparse endpoint;
* a strictly positive entropy-separated alternative;
* the global harmonic--Poisson boundary identity under the original clock;
* the explicit matching finite-state upper compiler; and
* the exact worst-case sharpness theorem for the affine feature budget.

No priority claim is made for the classical ingredients separately.

## 13. Formalization and review boundary

The following components have exact successful bounded receipts in their stated
scopes:

1. finite support paths, terminal enumeration, finite packet boundaries, and
   rational positive-leak algebra inherited from G4/D5;
2. the rational Poisson pairing, scaled global harmonic boundary, and supplied
   Doeblin contraction in
   `FinitePacketRatPoissonDoeblin.lean`; and
3. C5 complete-trial normalization, ranked concatenation, literal state coding,
   scaled ordinary-time risk, and the BOS-shaped compiler.

Those receipts do not certify the complete real theorem. The remaining main
formal obligations are:

* the directed-tree or lazy real construction specialized to the actual
  symbol-mixture matrices;
* the real affine chart and rank-refined Caratheodory step;
* the entropy identities and strict dyadic selection;
* the real harmonic--Poisson existence adapter, including the \(c\)-dimensional
  harmonic gauge space and a representative-normalized Poisson certificate;
* the limsup cutoff composition; and
* the affine-feature sharpness theorem, including the star-chain stationary
  formula and strict midpoint identity.

The D5 integrated note has an author self-audit; the finite-tree layer has a
scoped cross-identity B review; and the upper compiler has its own exact receipt
and source/provenance note. A fresh review of this exact canonical composition,
including the new sharpness theorem, remains required before any resolution or
maturity promotion. The accompanying review packet and formal coverage map pin
that obligation without representing it as already discharged.

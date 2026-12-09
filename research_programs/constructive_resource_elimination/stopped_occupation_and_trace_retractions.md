# Stopped occupation, trace retractions, and finite-state limit laws

9 December 2026.

Status: **WORKING_PROOF**. The finite algebra has a companion working Lean
module. The stopping-time instantiation, external-source port, independent
review, kernel verification, and complete priority assessment remain open.
No problem-status change is asserted.

## 1. One balance identity

Let \(X\) be a finite state set and let \(P\) be a row-stochastic transition
kernel on \(X\). For each episode type \(i\) in a finite set \(I\), run a
time-homogeneous Markov chain \((Z_t)_{t\ge 0}\) with initial law \(A_i\).
Let \(\tau_i\ge 1\) be an integrable stopping time. Define the expected
pre-exit occupation row and the exit-state row by
\[
 V_i(x)=\mathbb E_i\sum_{0\le t<\tau_i}{\bf1}_{\{Z_t=x\}},
 \qquad
 B_i(x)=\Pr_i\{Z_{\tau_i}=x\}.
\]

**Theorem 1 (stopped occupation balance).** For every \(i\),
\[
                     V_iP=V_i-A_i+B_i.                 \tag{1}
\]
The identity does not require the episode duration to be independent of its
exit state or of any reward accumulated during the episode.

**Proof.** Fix an episode type and put
\[
 a_t(x)=\Pr\{t<\tau,\ Z_t=x\},\qquad
 b_t(x)=\Pr\{\tau=t+1,\ Z_{t+1}=x\}.
\]
Because \(\tau\) is a stopping time, \(\{t<\tau\}\) is measurable before the
transition at time \(t\). The Markov property therefore gives
\[
                  a_tP=a_{t+1}+b_t.                    \tag{2}
\]
For
\(V^{(N)}=\sum_{t=0}^{N-1}a_t\) and
\(B^{(N)}=\sum_{t=0}^{N-1}b_t\), summing (2) yields the finite identity
\[
 V^{(N)}P=V^{(N)}-A+a_N+B^{(N)}.                       \tag{3}
\]
Integrability gives \(V^{(N)}\to V\) coordinatewise and
\(\sum_xa_N(x)=\Pr(\tau>N)\to0\). Almost-sure finiteness gives
\(B^{(N)}\to B\). The state set is finite, so passage to the limit in (3)
is coordinatewise and proves (1). \(\square\)

This proof separates the two obligations that are often conflated. The
probabilistic obligation is only (2), obtained from measurability before the
fresh transition. The rest is finite nonnegative summation and telescoping.
The declaration `WalkRestart.after_stopping` recovered in the source-intelligence
record supplies a stronger product-law freshness theorem for stopped iid
streams; it is not necessary to re-prove that product factorization separately
inside every estimator.

### Embedded exits and the exact defect

Suppose each exit starts a new episode. Let \(Q\) be the transition kernel of
the episode labels and suppose the exit-state rows satisfy
\[
                         B=QA.                         \tag{4}
\]
For deterministic entry states \(e_i\), this simply says
\(A_i=\delta_{e_i}\) and
\(Q(i,j)=\Pr_i\{Z_{\tau_i}=e_j\}\). Combining (1) and (4) gives
\[
                         VP=V-A+QA.                    \tag{5}
\]

For any signed row \(\rho\) on \(I\), define its occupation lift
\(L\rho=\rho V\). Multiplying (5) by \(\rho\) gives the exact factorization
\[
          (L\rho)P-L\rho=(\rho Q-\rho)A.               \tag{6}
\]
Thus every invariant measure of the embedded chain lifts to an invariant
measure of the ordinary chain. This is stronger and more informative than a
stationarity calculation performed only after imposing \(\rho Q=\rho\): the
whole defect is identified.

If \(\rho\) is a stationary probability row for \(Q\), then
\[
 h=\rho V{\bf1}=\sum_i\rho_i\,\mathbb E_i\tau_i>0,
 \qquad
 \mu=\frac{\rho V}{h}                                  \tag{7}
\]
is stationary for \(P\). For every bounded state reward \(f\),
\[
             \mu f=
       \frac{\sum_i\rho_i\,\mathbb E_i
              \sum_{t<\tau_i}f(Z_t)}
            {\sum_i\rho_i\,\mathbb E_i\tau_i}.        \tag{8}
\]
Equation (8) is the finite renewal-reward formula, proved here directly from
(1). It does not condition on an exit and does not assume that a holding time
is independent of that exit.

## 2. A positive trace retraction

The one-way lift above becomes an exact correspondence for a genuine trace
chain. Partition the finite state set into a nonempty entry set \(E\) and a
transient complement \(T\), and write the ordinary kernel in blocks
\[
 P=\begin{pmatrix}D&C\\ H&Q\end{pmatrix}.              \tag{9}
\]
The letter \(H\) denotes the transient-to-entry block. This corrects the
earlier overloading of \(B\), which already denotes the stopped exit-state row
in Section 1.
Assume every state in \(T\) reaches \(E\) almost surely. Equivalently, in the
finite setting, the nonnegative fundamental matrix
\[
 N=(I-Q)^{-1}=\sum_{k\ge0}Q^k                         \tag{10}
\]
exists. In particular
\[
              N=I+NQ=I+QN.                            \tag{11}
\]

Start an episode at \(e\in E\) and stop at the first positive return to
\(E\). Its expected occupation and exit kernel are
\[
                   V=(I,\ CN),\qquad
                   K=D+CNH.                            \tag{12}
\]
The \(I\) block records the initial entry visit. The \(CN\) block records all
visits to \(T\), and \(K\) is the first-return trace kernel.

**Theorem 2 (trace--occupation retraction).** Let
\(L\pi=\pi V=(\pi,\pi CN)\) and let
\(R(\mu_E,\mu_T)=\mu_E\) be restriction to the entry coordinates. Then:

1. \(VP=V-A+KA\), where \(A=(I,0)\) is the entry embedding.
2. \(RL=I\).
3. \(\pi K=\pi\) if and only if \((L\pi)P=L\pi\).
4. Every invariant ordinary row \(\mu\) satisfies
   \[
          \mu_T=\mu_ECN,\qquad \mu_EK=\mu_E,
          \qquad \mu=L(R\mu).                         \tag{13}
   \]

Consequently \(L\) and \(R\) are inverse positive linear maps between the
cones of invariant measures of \(K\) and \(P\). They are inverse linear maps
on the full invariant row spaces as well.

**Proof.** On the entry block,
\[
 (VP)_E=D+CNH=K=(V-A+KA)_E.
\]
On the transient block, the first identity in (11) gives
\[
 (VP)_T=C+CNQ=CN=(V-A+KA)_T.
\]
This proves item 1; item 2 follows from the entry block of \(V\). Item 3 is
the defect factorization (6). It can also be read blockwise:
\[
 (\pi V)P=(\pi D+\pi CNH,\ \pi C+\pi CNQ)
          =(\pi K,\pi CN).
\]

For the converse, write the transient stationarity equation as
\[
                      \mu_T=\mu_EC+\mu_TQ.             \tag{14}
\]
Right-multiply by \(N\) and use \((I-Q)N=I\), the second equality in
(11), to obtain \(\mu_T=\mu_ECN\). The entry stationarity equation then gives
\[
 \mu_E=\mu_ED+\mu_TH
      =\mu_E(D+CNH)=\mu_EK.
\]
This proves (13) and all remaining assertions. \(\square\)

The theorem gives a literal retraction, rather than a comparison of ranks or
an analogy between two chains. Positivity is inherited from \(C,N,H\). The
kernel \(K\) is stochastic: this follows either from its first-return
interpretation or by applying the balance identity to the all-ones column.

For normalized laws the holding-time factor is unavoidable. If \(\pi\) is a
stationary probability row for \(K\), the associated stationary probability
row for \(P\) is
\[
             \frac{L\pi}{L\pi{\bf1}}.                 \tag{15}
\]
Conversely, if \(\mu\) is a stationary probability row for \(P\), then
\(\eta=R\mu\ne0\), \(\pi=\eta/(\eta{\bf1})\) is stationary for \(K\), and
(15) recovers \(\mu\). The restriction cannot vanish because (13) would then
force \(\mu=0\).

## 3. Transient entrance and the Cesaro endpoint

The trace theorem controls recurrent episodes. The direct lower-bound chart
for finite-state inference also needs the one-time transient prefix from a
fixed initial law. The same occupation identity supplies it without an
auxiliary reset.

Let the reachable states decompose into a transient set \(T\) and closed
irreducible classes \(C_1,\ldots,C_c\). In block form,
\[
 P=\begin{pmatrix}
       Q&R_1&\cdots&R_c\\
       0&M_1&&0\\
       \vdots&&\ddots&\\
       0&0&&M_c
    \end{pmatrix},                                     \tag{16}
\]
where \(Q\) is transient. Write the initial row as
\(\xi=(a,b_1,\ldots,b_c)\), put
\[
       N=(I-Q)^{-1},\qquad x=aN,
       \qquad
       \beta_j=b_j{\bf1}+xR_j{\bf1}.                  \tag{17}
\]
Let \(\sigma_j\) be the unique stationary probability row of \(M_j\).

**Theorem 3 (entrance packet and limiting law).** The row \(x\) is the unique
finite solution of
\[
                           x=a+xQ.                     \tag{18}
\]
The number \(\beta_j\) is the total probability eventually carried by class
\(C_j\), and \(\sum_j\beta_j=\xi{\bf1}\). Moreover
\[
  \frac1m\sum_{t=0}^{m-1}\xi P^t
       \longrightarrow
       (0,\ \beta_1\sigma_1,\ldots,\beta_c\sigma_c).  \tag{19}
\]
No aperiodicity hypothesis is required.

**Proof.** Equation (18) follows from \(N=I+NQ\), and uniqueness follows by
right-multiplying the difference of two solutions by \(I-Q\). The transient
law at time \(t\) is \(aQ^t\). Therefore the total influx into class \(j\)
is
\[
 \sum_{t\ge0}aQ^tR_j{\bf1}=aNR_j{\bf1}=xR_j{\bf1},
\]
which proves the interpretation of \(\beta_j\). Summing (18) against the
all-ones column and using
\(Q{\bf1}+\sum_jR_j{\bf1}={\bf1}\) gives
\(\sum_jxR_j{\bf1}=a{\bf1}\), hence conservation of total mass.

Because \(Q\) is transient, \(Q^t\to0\), and the cumulative transient
occupation is \(x\). Thus the transient coordinates of the Cesaro average
are bounded coordinatewise by \(x/m\) and tend to zero. The mass in class
\(j\) at time \(t\) is
\[
 b_j{\bf1}+\sum_{0\le k<t}aQ^kR_j{\bf1},
\]
so both this sequence and its Cesaro average converge to \(\beta_j\).

Finally, for \(\mu_t=\xi P^t\) and
\(\bar\mu_m=m^{-1}\sum_{t<m}\mu_t\),
\[
                 \bar\mu_mP-\bar\mu_m
                    =\frac{\mu_m-\xi}{m}\longrightarrow0.             \tag{20}
\]
Every subsequential limit of \(\bar\mu_m\) is therefore stationary, has no
transient mass, and has class masses \(\beta_j\). On an irreducible closed
class the stationary probability row is unique, even when the class is
periodic. Hence every subsequential limit is the row in (19), proving full
convergence. \(\square\)

**Corollary 4 (direct chart transfer).** Consider two finite kernels with the
same transient/closed-class support decomposition and the same initial law.
If they have the same transient occupation row \(x\), the same class masses
\(\beta_j\), and the same normalized class stationary rows \(\sigma_j\),
then their limiting Cesaro laws are identical.

This is the exact transfer statement needed by the direct
occupation--absorption chart. It identifies the sufficient data and proves
that no reset-limit construction is needed. It also explains the
\(s-1\) equation budget. The transient occupation contributes \(|T|\)
equations, all but one of the \(c\) class masses contribute \(c-1\), and all
but one stationary coordinate in each class contribute
\(\sum_j(|C_j|-1)\). Their sum is
\[
 |T|+(c-1)+\sum_j(|C_j|-1)=s-1.                       \tag{21}
\]
The omitted equations follow from the two conservation identities already
formalized in `OccupationChart.lean`.

The later finite-prefix extension of that module is complementary rather
than duplicative. `Occupation.occupation_prefix_eq` bounds every finite visit
sum by a supplied nonnegative occupation certificate, while
`Occupation.occupation_eq_of_dominated_solution` proves uniqueness from
positive paths to exits. Those declarations replace candidate-point matrix
inversion in the direct chart. Theorem 3 supplies the remaining ordinary
mathematical passage from the resulting occupation and class data to the full
Cesaro endpoint. `Scientific.Inference.SparseFiber` then performs the exact
support elimination inside the certified affine fiber.

## 4. Consequences for the two entropy programmes

### 4.1 CSP-0008: conditional acquisition and recurrent readout

The absorbing reverse-hierarchy estimator still needs its own binomial bias,
concentration, state-count, and ordinary-time arguments. The present theorem
removes two repeated stochastic obligations:

1. At every completed conditional-rejection trial, stopped-iid freshness
   supplies the correct future product law. Equation (3) is the common finite
   occupation identity for the resulting episode; no separate independence
   assertion about its duration and output is required.
2. The optional recurrent reset version is an immediate one-type instance of
   Theorem 1.

For the second point, let an absorbing algorithm have transition kernel
\(P_0\), fixed initial law \(\xi\), completion time \(T\), expected completion
time at most \(D\), and terminal bad probability at most \(\beta\). Independently
reset to \(\xi\) with probability \(\lambda\) per step, so the recurrent
kernel is
\(P_\lambda=(1-\lambda)P_0+\lambda{\bf1}\xi\). A reset-to-reset
episode has geometric survival, so its occupation row is
\[
              V=\sum_{t\ge0}(1-\lambda)^t\xi P_0^t,
              \qquad V{\bf1}=1/\lambda.
\]
Theorem 1 gives the exact stationary law
\[
              \mu_\lambda=
              \lambda\sum_{t\ge0}(1-\lambda)^t\xi P_0^t.              \tag{22}
\]
At ordinary time \(t\), a bad state implies either a bad terminal outcome or
\(T>t\). Therefore
\[
 \mu_\lambda(\mathrm{bad})
 \le \beta+\lambda\sum_{t\ge0}(1-\lambda)^t\Pr(T>t)
 \le \beta+\lambda\mathbb ET
 \le \beta+\lambda D.                                  \tag{23}
\]
This proves the recurrent readout bound without assuming that \(T\) is
independent of the terminal estimate. The main absorbing theorem continues
to use the simpler deterministic-time bound
\(\beta+D/t\).

### 4.2 CSP-0028: the sparse direct chart

For a strictly positive input law, the reachable support graph of a finite
homogeneous machine is fixed. The direct chart preserves the row \(x\) in
(18), all but one class flux, and all but one coordinate of each class
stationarity equation. The conservation declarations in
`OccupationChart.lean` recover the omitted equations. Theorem 3 then proves
that every positive point of the chart has the same limiting Cesaro state
law as the reference input. The sparse affine endpoint and entropy deficit
arguments can therefore consume a finite linear certificate directly.

The reset parameter, tree-formula uniform limit, and rational-function
elimination in the earlier Abel route are unnecessary for this lower proof.
The subsequent complete written argument forms the graph and reference packet,
and the quantitative residual calculation controls every finite Cesaro row
without aperiodicity or a uniform mixing assumption.  B's finite packet
refinement then takes the decision contradiction at one sufficiently large
finite horizon, so a candidate-input limit is no longer required.  The
remaining obligations at this revision are formal linkage of the finite
formation and residual statements, sparse/entropy declarations and the
source-model instantiation. Candidate-point
matrix inversion is not among them. These obligations are not hidden inside
the occupation theorem.

## 5. Formal coverage and proof economy

The companion module
[`Scientific.Inference.StoppedOccupation`](../../formalizations/Scientific/Inference/StoppedOccupation.lean)
contains working declarations for:

- the finite-horizon identity (3) from the survival/exit recurrence (2);
- reward and total-mass evaluation of an occupation lift;
- the defect factorization (6) and stationary occupation lift;
- the right-resolvent transient trace balance;
- the left-resolvent solution of \(z=w+zQ\);
- the forward and converse trace stationary calculations.

The declarations are scalar-generic over a commutative ring; no order or
division hypothesis is used, and they are no longer restricted to rational
rows. The trace block uses \(H:T\to E\), matching the
notation correction in Section 2. The companion
[`CesaroBridge`](../../formalizations/Scientific/Inference/CesaroBridge.lean)
adds the exact finite trajectory-prefix identity used before real compactness
and convergence enter.  The later
[`StationaryResidual`](../../formalizations/Scientific/Inference/StationaryResidual.lean)
isolates the exact recursive backward amplification of a one-sided residual
along a supplied reverse path under a common positive lower bound on its
weights.  It needs neither a spectral-gap premise nor irreducibility as a named
hypothesis; those are replaced by the actual path certificate consumed by the
proof.  The sharper variable-weight formula remains at manuscript level.

The module deliberately stops before measure-theoretic stopping-time
semantics and ordered-field packet formation. The recovered `WalkRestart.after_stopping`
theorem is the preferred source for future freshness; the historical
`regenerative_occupation_balance` declaration is the downstream algebraic
special case of (6). The new module exposes the finite bridge between them
instead of duplicating either source.

| Shared obligation | Reusable result | Still required in an end-to-end proof |
|---|---|---|
| stopped fresh future | recovered `WalkRestart.after_stopping` | port and instantiate the actual finite input/history types |
| finite stopped balance | Theorem 1 and `truncated_balance` | prove the survival/exit recurrence and integrable limit |
| recurrent ordinary-time readout | (6)--(8), (22)--(23) | discharge the estimator-specific reward and mean-time bounds |
| direct reducible packet law | Theorem 3 and Corollary 4, composed with `Occupation.occupation_prefix_eq`, `Occupation.occupation_eq_of_dominated_solution`, `FinitePacketAlgebra`, checked `FiniteReachability.ListedPath.propagate_bound`, `CesaroBridge.trajectoryPrefix_balance`, and `StationaryResidual.deviation_le_of_listedPath` | formalize finite-dimensional packet formation, the reverse kernel, ordered-field scalar specialization and actual source-model event bound |
| sparse endpoint | `Scientific.Inference.SparseFiber` | connect the chart matrix, protected atom and entropy deficit to the actual input law |
| redundant chart equations | `Occupation.total_exit`, `exit_chart_complete`, `stationary_chart_complete` | connect chart coefficients to the actual input-dependent blocks |

The proof compression is structural. One telescoping identity supplies the
regenerative stationary law, the trace-chain correspondence, the transient
absorption packet, and the exact data preserved by the sparse chart. It does
not turn these downstream consequences into separate problem resolutions.

The full composition with the canonical feature-count bridge, stopped-product
acquisition interface, reverse-hierarchy arithmetic, and both entropy consequences is given in
[Direct finite-state entropy bounds from occupation charts and stopped acquisition](finite_state_entropy_end_to_end.md).
The later [finite packet refinement](finite_horizon_packet_separation.md) and
[concrete closure](concrete_entropy_and_positive_forest_closure.md) supply the
finite-horizon decision route, explicit first-hit/trial mathematics, sharp
pathwise residual constant, entropy mixture and maximum-forest structural
consequences.

## 6. Sources and limits

The stopped occupation formula, trace chains, finite fundamental matrices,
renewal reward, and Cesaro convergence of finite Markov chains are classical.
The immediate local antecedents are the reverse-hierarchy and protected
positive-interface manuscripts, the direct occupation--absorption chart, the
historical `RegenerativeOccupation.lean` algebra, and the source-intelligence
records identifying the stopped-iid and finite-chain formal foundations.

No claim is made for infinite state spaces, nonintegrable occupation rewards,
changing input laws, a trace set missed by a recurrent class, or a coupled
uncertainty family in which rows cannot be selected under the stated kernel.
For signed rewards, absolute integrability is required before exchanging sums
and expectations. A finite algebraic certificate does not by itself form the
support graph, prove transience, or certify an entropy estimator. No new
kernel check, independent review, priority certification, or certified
resolution is asserted here.

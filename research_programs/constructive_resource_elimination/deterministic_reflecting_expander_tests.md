# Deterministic reflecting expander tests: explicit formation and linear inverse-collision-gap state bound

9 December 2026.
Maturity: WORKING_PROOF. Independent review, formal verification and complete priority assessment pending.

The construction builds on the [permutation-expander collision contrast](../../papers/deterministic_expander_uniformity/working_proof.md), which supplies a fixed-tolerance deterministic linear-state and linear-sample upper bound. Here the expander is formed explicitly for every alphabet size and a reflecting birth--death chain replaces the absorbing integer-weight drift test. Fair choices are generated from the observations themselves, with their actual memory and acquisition costs charged. No externally randomized transition or stopping signal is required.

## 1. Original testing contract and theorem

Let \(n\ge2\), \(0<\delta<1/2\), and \(\Delta>0\). A deterministic time-homogeneous finite-state machine starts in a predetermined state, reads one iid symbol from an unknown p on [n] per transition, and assigns a fixed binary decision to every state. Test
\[
 H_0:p=u_n,\qquad H_1:Q(p)>(1+\Delta)/n,\qquad Q(p)=\sum_i p_i^2 .
\]
This is the collision variant of Berg--Ordentlich--Shayevitz (COLT 2022). The alternative is empty for some parameters, in which case a constant accept state suffices.

**Theorem.** There is an explicitly formed deterministic machine with
\[
 S=O\left(n(1+\Delta^{-1})\,\delta^{-1}(1+\log(1/\delta))\right)
\]
states. For every p in the alternative its type-II error is at most \(\delta/4\) at EVERY ordinary deterministic time, including the initial time. Under the null its type-I error is at most delta at every
\[
 t\ge O\big(n H(H+1)\delta^{-2}\big),
 \qquad H=O((1+\Delta^{-1})\delta^{-1}(1+\log(1/\delta))).
\]
Here H is a formed integer level count specified below. The constant in the sample bound is absolute. In particular at fixed tolerance and confidence this is O(n) states and uniform sufficient O(n) samples in the exact original homogeneous deterministic model; at fixed confidence the state dependence is \(O(n(1+\Delta^{-1}))\), improving the exponent two in the earlier signed drift contrast.

The TV alternative \(\mathrm{TV}(p,u_n)>\varepsilon\) implies \(Q(p)>(1+4\varepsilon^2)/n\) by Cauchy--Schwarz, so it admits \(O(n/\varepsilon^2)\) deterministic states at fixed confidence for \(0<\varepsilon<1\). This need not beat the published \(O(n\log(n)/\varepsilon)\) upper bound at every joint parameter value; taking the better of the two is valid. The prior B randomized likelihood-power construction gives \(O(n/\varepsilon)\) at fixed confidence, but cannot be identified with the present deterministic theorem. The joint n,epsilon optimal order is still open.

## 2. Explicit fixed-degree expander on every alphabet size

Let m be the least positive integer with \(m^2\ge n\). For n>=2, \(n\le m^2\le2n\): using n> (m-1)^2, the latter follows from \((m-2)^2\ge0\). Use the established Margulis--Gabber--Galil graph on \(\mathbb Z_m^2\), defined by the four maps
\[
 (x,y)\mapsto(x+2y,y),\ (x+2y+1,y),\
 (x,y+2x),\ (x,y+2x+1)
\]
modulo m and their inverses. Count all eight outgoing labelled arcs, including loops and multiplicities. Its symmetric adjacency G has row sum eight and, on vectors orthogonal to constants, its quadratic form is bounded above by \(5\sqrt2\) times squared Euclidean norm (Gabber--Galil; exact statement in Hoory--Linial--Wigderson, 2006, Construction 8.1 and Theorem 8.2, p.503).

Partition the m^2 vertices in lexicographic order into n nonempty labelled groups \(D_i\) of size one or two. Set \(M_{ij}\) equal to the number of directed arcs from \(D_i\) to \(D_j\), and add \(16-8|D_i|\) to \(M_{ii}\). The integer symmetric matrix M has every row sum sixteen. Let \(A=M/16\). For a real mean-zero vector x on [n], lift x to the constant-on-groups vector \(\widetilde x\) and denote its mean on the full square graph by b. The Laplacian energy identity gives
\[
 \begin{split}
 x^\top(16I-M)x
 &=\widetilde x^\top(8I-G)\widetilde x\\
 &\ge(8-5\sqrt2)\sum_i|D_i|(x_i-b)^2\\
 &\ge(8-5\sqrt2)\sum_i x_i^2.
 \end{split}
\]
The first equality holds because both sides equal the same half-sum of squared differences over original directed arcs, and added loops contribute zero. The last inequality uses \(|D_i|\ge1\) and \(\sum_i x_i=0\). Consequently
\[
 p^\top A p\le Q(p)-\gamma(Q(p)-1/n)
\]
with the explicit rational \(\gamma=1/32<(8-5\sqrt2)/16\). This is the earlier collision contrast with an efficiently formed graph rather than an exhaustive existence search. The graph has exactly sixteen labelled outgoing positions per symbol, formed by listing the at most sixteen original arcs of its one or two vertices and filling unused positions with loops. It takes O(n) modular arithmetic operations on O(log n)-bit integers and O(n) adjacency records, including the grouping. No eigenvalue computation or search for permutations is required. The construction is an application of an established expander theorem, not a new expansion theorem.

## 3. Exact deterministic simulation of a constant-bit macro step

Select the fixed subset \(U=\{1,\ldots,\lfloor n/2\rfloor\}\) and write \(\alpha=p(U)\). For \(0<\alpha<1\) produce a fair bit by reading disjoint pairs of fresh membership bits \(1_{\{X\in U\}}\). Ignore equal pairs, return zero on (0,1) and one on (1,0). A single pair succeeds with probability \(s=2\alpha(1-\alpha)>0\). If R is the number of pairs until success and B the returned bit, then for every integer r>=1
\[
 \Pr(R=r,B=b)=(1-s)^{r-1}\alpha(1-\alpha)
              =\Pr(R=r)/2,\qquad b\in\{0,1\}.
\]
Thus B is fair, R is geometric, and crucially R and B are independent. The expected number of actual observations per fair bit is \(2/s=1/[\alpha(1-\alpha)]\). Only a first/second phase and the previous membership bit are stored. No accepted-length counter is retained. The next fresh input after the stopping time has the original iid law, independent of the past. Repeating the procedure yields independent pairs (duration, returned bit), independent also of all subsequent fresh samples used by the macro step.

At each macro step, always generate five such bits: the first chooses the collision or graph branch equally; the remaining four choose one of the sixteen outgoing positions uniformly, even if the collision branch ignores it. Then read two new ordinary samples X,Y. In the collision branch the increment is +1 if X=Y and zero otherwise. In the graph branch it is -1 if Y is the chosen neighbour of X in the explicit adjacency list, and zero otherwise. The increment \(J\in\{-1,0,1\}\) has law
\[
 u:=\Pr(J=1)=Q(p)/2,\qquad
 v:=\Pr(J=-1)=p^\top A p/2 .
\]
The duration \(D\) of a macro step is the sum of the five extraction durations plus two ordinary observations. The argument above proves independence of D and J, not merely equality of their means. Repeated macro steps have iid pairs (D,J), and the entire duration sequence is independent of the increment sequence. This remains true when the current level affects the subsequent clamping of J, because the step generation itself does not depend on level.

This independence is a reusable deterministic simulation principle: a macro transition which uses a FIXED finite number of extracted fair bits and fresh iid observations can preserve its fixed-time outer-state distribution as a mixture over the number of completed macro steps, provided all internal states decode the old outer state and the same number of extractions/samples is consumed for every outcome. The simulation charges its actual internal phase states and buffers. Unequal conditional waiting times or output-dependent numbers of extracted bits do not automatically satisfy this principle.

## 4. Reflecting path and exact asymptotic risks

Set \(c=\gamma\Delta/(1+\Delta)\in(0,1)\). Take any positive integer L with \((1-c)^L\le\delta/4\), for example the least L satisfying \(cL\ge 4/\delta\) is unnecessarily large; instead use \(L=\lceil \log(4/\delta)/c\rceil\). For rational input parameters one may take \(L=\lceil\lceil\log_2(4/\delta)\rceil/c\rceil\) using only integer/rational comparisons. Put \(H+1=\lceil2L/\delta\rceil\). The level space is \(\{0,\ldots,H\}\), initially H. After each macro step update the level to
\[
 \ell'=\min(H,\max(0,\ell+J)).
\]
At every internal phase of a macro step output reject iff the current stored level is at least \(H-L+1\). The resulting homogeneous state machine stores the level, the current extraction phase, at most five completed fair bits, and (only when reading the final pair) its first symbol. There are O(n(H+1)) allocated states, with a universal absolute constant. All transitions are fixed deterministic functions of the stored data and the next observation. In particular the externally described macro clock is not stored.

If \(\alpha=0\) or 1, every membership pair is equal. The very first extraction never ends, and because its stored level is H the output is always reject. The null has \(0<\alpha<1\), so this case is correct on the promised alternative.

For \(0<\alpha<1\), the embedded level chain has reflecting nearest-neighbour transitions with probabilities u,v. If v=0, starting H it stays H, so reject is always correct. Otherwise u,v>0 and its unique stationary law has weights \(r^i,\ 0\le i\le H,\ r=u/v\), as follows from detailed balance at each adjacent edge. Under the null \(r=1\), so its stationary reject probability is \(L/(H+1)\le\delta/2\).

Under the alternative, the explicit expander contrast gives \(v\le(1-c)u\), so \(r\ge1/(1-c)>1\). The stationary acceptance probability is
\[
 \frac{\sum_{i=0}^{H-L}r^i}{\sum_{i=0}^H r^i}
 \le r^{-L}\le(1-c)^L\le\delta/4,
\]
because shifting the numerator indices up by L gives a subset of denominator terms multiplied by \(r^L\).

The update map \(i\mapsto\min(H,\max(0,i+J))\) is nondecreasing. Couple the initial level H and a stationary initial level by the same iid increments. The former remains at least the latter at every macro time; its acceptance probability is at most the stationary acceptance bound. At ordinary deterministic sample time t, the number of completed macro steps is determined solely by the independent duration sequence. It is independent of the increment sequence. As all internal states decode the current pre-update level, the law of this level is a mixture of the embedded laws at these completed-step counts. Thus the same type-II bound holds at every ordinary time t, with no lower bound on \(\alpha(1-\alpha)\) needed for that conclusion. No claim about uniform mixing of the entire expanded state chain near the zero-mass boundary is made.

## 5. Uniform sufficient ordinary sample count under both promises

It remains to control the null from the predetermined reject initial state. Under the null \(u=v=a=1/(2n)\). Couple three embedded reflecting walks by common increments, starting at levels 0,H and an arbitrary stationary level respectively. Monotonicity sandwiches the stationary walk. As soon as the bottom-started walk hits H, all three agree and remain coupled.

Let T be its first hitting time of H. The finite chain has finite expected hitting time because H consecutive up increments have positive probability from any state. Write \(t_i=\mathbb E_i T\), \(t_H=0\). The first-step equations are \(a(t_0-t_1)=1\) and \(a(2t_i-t_{i-1}-t_{i+1})=1\) for 0<i<H. Thus \(t_i-t_{i+1}=(i+1)/a\), and
\[
 \mathbb E_0 T=\frac{H(H+1)}{2a}=nH(H+1).
\]
Consequently after \(k=\lceil4nH(H+1)/\delta\rceil\) completed macro steps, the level distribution from H is within delta/4 in total variation of the stationary law, and the same holds after every larger number of steps. This is a coupling upper bound, not a claimed sharp mixing time.

Under the null \(\alpha=\lfloor n/2\rfloor/n\in[1/3,1/2]\), so the expected macro duration is \(5/[\alpha(1-\alpha)]+2\le25\). By Markov's inequality, for \(t\ge\lceil100 k/\delta\rceil\) the chance of fewer than k completed macro steps is at most delta/4. Conditioning on the duration sequence does not change the embedded law, by Section 3. The type-I error at such t is therefore at most
\[
 \delta/2+\delta/4+\delta/4=\delta.
\]
Together with the alternative's time-uniform bound this proves the ordinary sample guarantee stated in Section 1. It implies the weaker Cesaro-average criterion of BOS with the same fixed initial state. The proof makes no assumption that the observer can detect completion of a macro step, and there is no final absorption requirement.

## 6. Formation, comparison and scientific boundary

With rational \(\Delta,\delta\), all needed constants can be selected by exact rational arithmetic and binary powers; no logarithm of the unknown distribution is computed. The graph listing costs O(n) records, and the state phase schema has a fixed number of types plus the n-symbol buffer. An explicitly materialized state-by-input transition table contains O(Sn) entries, and all their index bit lengths are charged. A compact formula uses the graph adjacency list and the integer clamps. There is no model execution, search or numerical benchmark in this proof. The state/time bounds depend on inverse numerical tolerances; they are not claims of logarithmic precision cost or sample optimality. For n=1 the alternative is empty.

The original 2022 problem concerns the JOINT n and TV accuracy order, with deterministic finite-state updates as its displayed model and a randomized lower bound. The permutation-expander manuscript establishes O(n Delta^-2) states at fixed confidence through an integer signed walk, and its elementary nonuniform graph existence proof is mathematically valid. The new constructive graph, reflecting path, fixed-bit exact extraction and duration-independence argument eliminate that graph search and improve the inverse-collision-gap state exponent. This is a refinement and transfer within the same source-defined problem, not another independent resolution of the fixed-tolerance n-order case.

Established antecedents: T. Berg, O. Ordentlich, O. Shayevitz, *On The Memory Complexity of Uniformity Testing*, COLT 2022, PMLR 178:3506--3523, equations (1)--(4), Theorems 1--2, collision discussion immediately after Theorem 2 (actual PDF printed pp.2--3 checked in text and page images). O. Gabber, Z. Galil, *Explicit constructions of linear-sized superconcentrators*, JCSS 22 (1981), 407--420, DOI 10.1016/0022-0000(81)90040-4; S. Hoory, N. Linial, A. Wigderson, *Expander graphs and their applications*, Bull. AMS 43 (2006), 439--561, Construction 8.1 and Theorem 8.2 (published p.503 inspected). Classical von Neumann fair-coin extraction and elementary reflecting birth--death chains are used and credited. The particular combination, exact timing transfer and parameter/resource guarantee here remain subject to a full priority assessment. Review should check independence of duration and output, all zero-mass cases, group quotient spectral energy, rejection-band tail, ordinary-time coupling and the explicit state inventory. No independent review of this new construction, kernel verification, certified resolution or measured scientific acceleration is asserted.

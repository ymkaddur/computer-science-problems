# Finite trace semantics and a direct BOS bridge for the Shannon reverse hierarchy

**Date:** 10 December 2026
**Status:** complete written proof for the single-tree Shannon machine; independent mathematical review and end-to-end kernel formalization remain pending. This note does not change the canonical status of CSP-0008 or establish the broader signed-partition theorem stated in an earlier working edition.

## 1. Result and scope

This note closes four mathematical interfaces for the reverse-hierarchical Shannon estimator without using a probability-mass-function library, a `Fintype` cardinality library, a Lebesgue-space construction, or an imported formalization of the Berg--Ordentlich--Shayevitz model:

1. the joint law of one complete trial, including the selecting observation, every rejected observation, all accepted child bits, and the terminal randomized output;
2. finite concatenation of the actual trials across layer boundaries;
3. the exact finite cardinality of the allocated machine state and the no-wrap invariant on every reachable state; and
4. the deterministic ordinary-time risk bound and direct alignment with the original finite-state entropy-estimation contract.

The proof is for Shannon entropy on one fixed complete padded binary tree. It does not imply an upper theorem for arbitrary signed families of conditional entropies. The latter requires a different state type and transition table.

Throughout, logarithms in entropy are base two. A randomized transition may use fixed real probabilities. This is the convention in the original finite-state model; the probabilities below never depend on the unknown input law.

### Theorem 1.1 -- closed Shannon machine

For every \(n\ge2\), \(\varepsilon>0\), and \(0<\delta<1\), the schedule in Section 5 defines a finite homogeneous randomized machine with predetermined initial state, one iid input per transition, and a fixed decoder such that:

1. one complete layer trial has the normalized joint trace law (3.4), output parameter (3.6), and exact expected ordinary duration (3.7);
2. all scheduled trial outputs have the finite product law (4.2), so the outputs in each layer are iid Bernoulli;
3. its allocated state cardinality is exactly (5.5), every reachable transition stays inside that allocation, and the bound (5.15) is \(O(n)\) at fixed tolerances;
4. its terminal entropy estimate is \(\varepsilon\)-accurate with failure probability at most \(\delta/2\), uniformly over all input laws;
5. its absorption time satisfies \(\sup_p\mathbb E_pT\le T_*\), with the explicit bound (7.2); and
6. at every deterministic ordinary time \(t\ge1\),
   \[
   \sup_p\Pr_p\{|d(M_t)-H(p)|>\varepsilon\}
   \le\frac\delta2+\frac{T_*}{t}.
   \]

Consequently the machine satisfies the original BOS asymptotic criterion. Together with the published BOS lower bound, it gives \(S^*(n,0.1,0.1)=\Theta(n)\) at written-proof level.

## 2. Minimal randomized-machine semantics

Let `X` be a finite input alphabet and `S` a finite state set. A homogeneous randomized machine is specified by

\[
 s_0\in S,\qquad Q_x(s,s')\in[0,1]
 \quad(x\in X,\ s,s'\in S),
\]

with \(\sum_{s'}Q_x(s,s')=1\), and by a fixed decoder \(d:S\to\mathbb R\). If the input letters are iid with law \(p\), the induced state transition matrix is

\[
 P_p(s,s')=\sum_{x\in X}p(x)Q_x(s,s').
 \tag{2.1}
\]

For a finite input/state path, its weight is the product of the relevant input probabilities and transition probabilities. Finite path probabilities are obtained by finite summation. Countable families of terminating paths are handled by nonnegative series; rearrangement is justified because every term is nonnegative. This elementary path semantics is all that is needed below.

The reverse-hierarchy transition has only one randomized case. On the last accepted observation of a trial, if the accepted one-count is \(k\), it completes the trial with output one with fixed probability

\[
 \eta_k=h(k/m),
 \qquad
 h(q)=-q\log_2q-(1-q)\log_2(1-q),
 \tag{2.2}
\]

and with output zero with probability \(1-\eta_k\). Every other transition is deterministic. Thus every row of every \(Q_x\) has support at most two.

## 3. One complete trial

Fix a finite partition \(\mathcal U\) of `X`. Each parent \(U\in\mathcal U\) is itself split into disjoint children \(U_0,U_1\) with \(U_0\cup U_1=U\). Empty children and zero-mass parents are allowed. Let

\[
 a_U=p(U),\qquad a_{U,b}=p(U_b),\qquad
 q_U=\frac{a_{U,1}}{a_U}\quad(a_U>0).
 \tag{3.1}
\]

Fix an integer \(m\ge1\). A trial starts in a selection-boundary state.

* The first ordinary observation selects its unique parent \(U\).
* The machine retains \(U\). Every later observation outside \(U\) is a rejection self-loop and still consumes one ordinary time step.
* The first \(m\) later observations in \(U\) are accepted. Their child labels form a word \(w\in\{0,1\}^m\).
* On the last accepted observation, the machine uses (2.2), with \(k=|w|\), and applies its deterministic finish map to the resulting bit.

No stopping signal or external clock is part of the state.

### 3.1 Coarse complete traces

For a selected parent \(U\), let

\[
 g=(g_0,\ldots,g_{m-1})\in\mathbb N^m
\]

record the numbers of rejected observations before the successive accepted observations. Let \(c\in\{0,1\}\) be the terminal output and define

\[
 \gamma_{k,1}=h(k/m),\qquad
 \gamma_{k,0}=1-h(k/m).
 \tag{3.2}
\]

The coarse complete trace \(\lambda=(U,g,w,c)\) has ordinary duration

\[
 \tau(\lambda)=1+\sum_{j=0}^{m-1}(g_j+1)
 \tag{3.3}
\]

and weight

\[
 W_p(U,g,w,c)
 =a_U\prod_{j=0}^{m-1}
   (1-a_U)^{g_j}a_{U,w_j}\,\gamma_{|w|,c}.
 \tag{3.4}
\]

Here \(0^0=1\). Formula (3.4) is the sum of the fine path weights over all actual symbols compatible with the indicated parent/child classes. It contains every ordinary observation: each rejected symbol contributes \(1-a_U\), and each accepted child symbol contributes \(a_{U,w_j}\). The terminal transition contributes the last factor.

### Theorem 3.1 -- complete-trial realization, normalization, output law and duration

For every input law \(p\):

1. every trace \((U,g,w,c)\) follows the actual homogeneous transition and ends in the actual finish state for output \(c\);
2. distinct labels describe disjoint, prefix-free complete path classes;
3. the complete-trace weights normalize,
   \[
   \sum_{U,g,w,c}W_p(U,g,w,c)=1;
   \tag{3.5}
   \]
4. the output is Bernoulli with parameter
   \[
   \boxed{
   \theta(p)=
   \sum_{U:a_U>0}a_U
   \sum_{k=0}^{m}\binom{m}{k}
      q_U^k(1-q_U)^{m-k}h(k/m)};
   \tag{3.6}
   \]
5. the trial terminates almost surely and its exact expected ordinary duration is
   \[
   \mathbb E_p\tau
   =1+m\,|\{U\in\mathcal U:a_U>0\}|
   \le 1+m|\mathcal U|.
   \tag{3.7}
   \]

#### Proof

After the selecting observation, induction over the segments proves the path statement. Rejections leave the retained parent and both counters unchanged. After the first \(j\) accepted observations, the accepted counter is \(j\) and the one-counter is the Hamming weight of the length-\(j\) prefix of \(w\). On the \(m\)-th accepted observation the transition uses \(h(|w|/m)\) and applies the finish map. The number of consumed observations is exactly (3.3).

Conversely, every finite terminating path has a unique selecting parent, a unique finite rejection count before each of its \(m\) accepted observations, a unique accepted child word, and a unique terminal bit. Hence the displayed labels exhaust all finite terminating paths.

The path classes are disjoint. Different parents require the selecting symbol to lie in disjoint sets. With the parent fixed, at the first differing gap one label requires an observation outside \(U\) while the other has already required the next observation inside \(U\). With the gaps fixed, the first differing accepted bit requires disjoint children. With parent, gaps and accepted word fixed, different terminal bits are disjoint outcomes of the last randomized transition. A complete label ends at that transition, so no complete class is a strict prefix of another.

Fix a parent with \(a_U>0\). Summing first over the terminal bit removes the last factor because

\[
 \gamma_{k,0}+\gamma_{k,1}=1.
\]

For either child,

\[
 \sum_{g\ge0}(1-a_U)^g a_{U,b}
 =\frac{a_{U,b}}{a_U}.
 \tag{3.8}
\]

The kernel-checked finite form keeps the rejection tail explicit. For every integer \(L\ge0\),

\[
 \sum_{g=0}^{L-1}(1-a_U)^g a_U+(1-a_U)^L=1.
 \tag{3.8a}
\]

This finite polynomial identity is enough to isolate the only analytic limit in (3.8). If \(0<a_U\le1\), then

\[
 (1-a_U)^L\le\frac{1}{1+La_U}.
 \tag{3.8b}
\]

Indeed, \(1/(1-a_U)\ge1+a_U\), while Bernoulli's inequality gives \((1+a_U)^L\ge1+La_U\); inversion preserves the displayed order because all terms are positive. Given any \(\eta>0\), choosing \(L\) with \(1+La_U\ge1/\eta\) makes the tail at most \(\eta\). Thus the finite identity implies the countable geometric normalization for every positive selected parent, while a zero-mass parent is never selected. No uniform lower bound on \(a_U\) is used.

Therefore the total mass of all traces with selected parent \(U\) is

\[
 a_U\sum_{w\in\{0,1\}^m}
 \prod_{j=0}^{m-1}\frac{a_{U,w_j}}{a_U}
 =a_U.
\]

Zero-mass parents contribute zero, and \(\sum_Ua_U=1\), proving (3.5). The missing mass of finite terminating traces is therefore zero, which proves almost-sure termination.

Keeping the terminal bit fixed, (3.8) gives

\[
 \Pr(C=c,U)=a_U
 \sum_{w\in\{0,1\}^m}
   q_U^{|w|}(1-q_U)^{m-|w|}\gamma_{|w|,c}.
\]

Grouping the words by Hamming weight gives (3.6) for \(c=1\); normalization gives its complement for \(c=0\).

Conditionally on selecting a positive-mass parent, one segment has distribution

\[
 \Pr(G=g,B=b\mid U)=(1-a_U)^g a_{U,b}.
\]

It is normalized by (3.8), and

\[
 \sum_{g\ge0}\sum_{b=0}^1
 (g+1)(1-a_U)^g a_{U,b}
 =a_U\sum_{g\ge0}(g+1)(1-a_U)^g
 =\frac1{a_U}.
 \tag{3.9}
\]

Thus \(\mathbb E[\tau\mid U]=1+m/a_U\). Multiplying by the selection mass \(a_U\) and summing positive parents gives

\[
 \sum_{U:a_U>0}a_U\left(1+\frac m{a_U}\right)
 =1+m|\{U:a_U>0\}|,
\]

which proves (3.7). \(\square\)

The cancellation in (3.7) is the uniform acquisition bound. No uniform conditional bound exists for a rare parent; the selecting mass cancels its geometric waiting time.

## 4. Finite concatenation without an abstract stopping-time import

The complete estimator executes finitely many trials. Its boundary state also contains a layer, a completed-trial counter and a shared register. The register changes with previous output bits, but the trace law of the next trial depends only on the active layer.

The following finite lemma replaces a general stopped-IID or marked-kernel theorem.

### Lemma 4.1 -- finite trace concatenation

Let `B` be a set of valid trial-boundary states and let

\[
 \operatorname{rem}:B\cup O\to\{0,1,\ldots,L\}
\]

be a remaining-trial rank, with `O` the output states. Suppose that for every \(b\in B\) with positive rank there is a countable complete-trace family \(\Lambda_b\) such that:

1. \(W_b(\lambda)\ge0\) and \(\sum_{\lambda\in\Lambda_b}W_b(\lambda)=1\);
2. each trace has an output \(c(\lambda)\in\{0,1\}\) and next boundary/output state \(F(b,c(\lambda))\);
3. \(\operatorname{rem}(F(b,c))=\operatorname{rem}(b)-1\) for both bits;
4. at remaining rank \(j\), the active trial type \(r(j)\) is determined by \(j\), and
   \[
   \sum_{\lambda:c(\lambda)=1}W_b(\lambda)=\theta_{r(j)}
   \tag{4.1}
   \]
   for every valid boundary state of rank \(j\).

Then the concatenated complete traces have total mass one. Moreover, if the successive scheduled layer types are \(r_1,\ldots,r_L\), their output word satisfies

\[
 \Pr(C_1=c_1,\ldots,C_L=c_L)
 =\prod_{j=1}^L
   \theta_{r_j}^{c_j}(1-\theta_{r_j})^{1-c_j}.
 \tag{4.2}
\]

In particular, outputs belonging to one layer are iid Bernoulli with that layer's parameter, even though trial durations and register values can depend on previous outputs.

#### Proof

Induct on the remaining rank. At rank zero there is one empty continuation of mass one. At positive rank, sum first over the next trace and then over its continuation. The induction hypothesis makes every continuation mass one, so normalization reduces to assumption 1. For a fixed output word, split the first sum by its first bit. Assumption 4 supplies the first Bernoulli factor, and assumptions 2--3 put the continuation at the next deterministic rank. Applying the induction hypothesis yields the remaining factors. Every series is nonnegative, so the order of summation is harmless. \(\square\)

### 4.1 The exact rank for the reverse hierarchy

Let the layers be \(r=0,\ldots,R-1\), with \(N_r\ge1\) trials in layer \(r\). At a selection boundary in layer \(r\), let \(t\in\{0,\ldots,N_r-1\}\) be the number of trials already completed there. Define

\[
 \operatorname{rem}(r,t)
 =(N_r-t)+\sum_{s=r+1}^{R-1}N_s.
 \tag{4.3}
\]

If \(t+1<N_r\), the finish map enters \((r,t+1)\), and (4.3) decreases by one. If \(t=N_r-1\) and \(r+1<R\), it enters \((r+1,0)\), and

\[
 \operatorname{rem}(r,N_r-1)
 =1+\sum_{s=r+1}^{R-1}N_s,
 \qquad
 \operatorname{rem}(r+1,0)
 =\sum_{s=r+1}^{R-1}N_s.
\]

On the last trial of the last layer it enters an output state of rank zero. Since all \(N_r\) are positive, the intervals

\[
 \left(\sum_{s=r+1}^{R-1}N_s,
       \sum_{s=r}^{R-1}N_s\right]
\]

are disjoint. Hence the remaining rank uniquely determines the active layer. Theorem 3.1 and Lemma 4.1 now prove the exact finite-horizon word law of the actual hierarchy. No assertion about an infinite stopping-time sigma algebra is needed.

## 5. Exact finite cardinality and no-wrap closure

Fix \(n\ge2\), accuracy \(\varepsilon>0\), and \(0<\delta<1\). Let

\[
 R=\lceil\log_2 n\rceil,
 \qquad u=\min(1,\varepsilon),
\]

Fix an enumeration of the \(n\) symbols, place them in the first \(n\) leaves of a complete binary tree with \(2^R\) leaves, and treat the remaining leaves as empty sets. Reverse-depth layer \(r\) consists of the \(2^{R-r-1}\) parents whose children are the corresponding consecutive leaf blocks. After intersecting with the actual alphabet, those parents still form a partition of the input alphabet; empty padded parents are allocated but never selected.

Choose the power of two

\[
 d_0=2^{\lceil\log_2(128/u)\rceil}.
 \tag{5.1}
\]

Then \(u/256<1/d_0\le u/128\). Put

\[
 d_r=d_0\,2^{\lfloor r/16\rfloor},
 \quad \alpha_r=d_r^{-1},
 \quad \ell=\lceil\log_2(1/\delta)\rceil,
\]

\[
 m_r=4d_r,
 \qquad
 N_r=2d_r^2(\ell+r+3),
 \qquad
 P_r=2^{R-r-1}.
 \tag{5.2}
\]

Here \(P_r\) is the number of allocated parents in reverse-depth layer \(r\) of the complete padded tree. Define the register and output-grid sizes

\[
 B_r=(r+1)N_r+1,
 \qquad
 K=Rd_0+1.
 \tag{5.3}
\]

The local accepted/one counter is the triangular set

\[
 \mathcal T_m=\{(v,k):0\le v<m,\ 0\le k\le v\}.
\]

Its cardinality is the elementary finite sum

\[
 |\mathcal T_m|=\sum_{v=0}^{m-1}(v+1)=\frac{m(m+1)}2.
 \tag{5.4}
\]

For every layer \(r\), allocate independently:

* a trial index in \(\{0,\ldots,N_r-1\}\);
* a register in \(\{0,\ldots,B_r-1\}\); and
* either one selection phase or a collection phase in
  \(\{1,\ldots,P_r\}\times\mathcal T_{m_r}\).

Finally allocate \(K\) absorbing output states. Therefore the exact allocated cardinality is

\[
 \boxed{
 S(n,\varepsilon,\delta)
 =K+\sum_{r=0}^{R-1}
 N_rB_r\left(1+P_r\frac{m_r(m_r+1)}2\right).}
 \tag{5.5}
\]

This is a literal count of the full Cartesian allocation. It does not discard unreachable counter/register combinations.

Writing \([q]=\{0,\ldots,q-1\}\), the allocated state set itself is

\[
 \mathcal S=
 \left(\bigsqcup_{r=0}^{R-1}
 [N_r]\times[B_r]\times
 \bigl(\{\mathsf{select}\}\sqcup
       ([P_r]\times\mathcal T_{m_r})\bigr)\right)
 \sqcup[K].
 \tag{5.6}
\]

Let \(U_r(x)\) be the unique layer-\(r\) parent containing input \(x\), and let \(b_U(x)\in\{0,1\}\) be its child label. On the reachable part of (5.6), the rows \(Q_x\) are the following:

\[
 (r,t,A,\mathsf{select})
 \longmapsto
 (r,t,A,U_r(x),0,0);
 \tag{5.7}
\]

\[
 (r,t,A,U,v,k)
 \longmapsto
 (r,t,A,U,v,k)
 \quad\text{when }x\notin U;
 \tag{5.8}
\]

\[
 (r,t,A,U,v,k)
 \longmapsto
 (r,t,A,U,v+1,k+b_U(x))
 \tag{5.9}
\]

when \(x\in U\) and \(v+1<m_r\). When \(x\in U\) and \(v+1=m_r\), put \(k'=k+b_U(x)\). The row has two possible next states,

\[
 F_{r,t,A}(1)\quad\text{with probability }h(k'/m_r),
 \qquad
 F_{r,t,A}(0)\quad\text{with probability }1-h(k'/m_r),
 \tag{5.10}
\]

where \(F\) is the deterministic finish map: it increments \((t,A)\) to \((t+1,A+c)\) inside a layer, uses (5.12)--(5.13) below at a layer boundary, and uses the final output index at the last boundary. Every output state self-loops for every input. These formulas define one transition per ordinary observation; (5.10) uses the same last accepted observation and does not add a clock tick.

### Lemma 5.1 -- every reachable transition stays inside (5.5)

At a valid boundary in layer \(r\) after \(t\) completed trials, the shared register has the form

\[
 A=N_ra_r+s,
\tag{5.11}
\]

where \(0\le a_r\le r\), \(0\le s\le t<N_r\), and \(N_ra_r\) is an integer. A completed trial with bit \(c\) has \(A+c\le(r+1)N_r\). If the trial is not the last in the layer, replacing \((t,A)\) by \((t+1,A+c)\) stays in the same trial/register allocation.

On the last trial define

\[
 j=\left\lfloor\frac{d_r(A+c)}{N_r}\right\rfloor,
 \qquad a_{r+1}=\frac{j}{d_r}.
\tag{5.12}
\]

Then \(0\le j\le(r+1)d_r\). Moreover \(d_r\mid N_{r+1}\), so the next-layer register

\[
 A'=\frac{N_{r+1}j}{d_r}
\tag{5.13}
\]

is an integer satisfying

\[
 A'\le(r+1)N_{r+1}<(r+2)N_{r+1}+1=B_{r+1}.
\]

At the final layer, the output index

\[
 o=\left\lfloor\frac{d_0j}{d_{R-1}}\right\rfloor
\]

satisfies \(0\le o\le Rd_0<K\). Collection transitions also stay in the triangular allocation: a rejection changes no counter; a nonfinal accepted bit sends \((v,k)\) to \((v+1,k+b)\) with \(k+b\le v+1\); the final accepted bit exits the collection phase.

#### Proof

Initially (5.11) holds with \(r=t=A=s=a_0=0\). Empirical layer means lie in \([0,1]\), and downward rounding in (5.12) gives \(a_{r+1}\le a_r+1\), hence \(a_r\le r\) by induction. The success count among \(t\) completed trials is at most \(t\), proving the register bound before and after a nonfinal completion.

The definition (5.2) gives \(d_r\mid N_r\). Since

\[
 \lfloor(r+1)/16\rfloor-\lfloor r/16\rfloor\in\{0,1\},
\]

we also have \(d_r\mid d_{r+1}\), hence \(d_r\mid N_{r+1}\). Inequality \(A+c\le(r+1)N_r\) implies the bound on \(j\), which proves (5.13) and the next-register bound. The output bound follows in the same way. The triangular-counter assertions are immediate from \(k\le v\). \(\square\)

All allocated states outside this reachable invariant may be assigned any fixed total transition, for example a self-loop. Thus (5.5), together with the prescribed transition on valid states, defines a total finite homogeneous machine.

### 5.1 Explicit linear-in-\(n\) state bound

Because \(d_r\ge1\), \(P_r\ge1\), and \(N_r\ge1\),

\[
 B_r\le2(r+1)N_r,
 \qquad
 1+P_r\frac{m_r(m_r+1)}2\le11P_rd_r^2.
\]

Consequently

\[
 S_r\le88P_r(r+1)d_r^6(\ell+r+3)^2.
 \tag{5.14}
\]

Also \(P_r\le n2^{-r}\), and

\[
 \sum_{r\ge0}(r+1)^3\,2^{-r+6\lfloor r/16\rfloor}<16384.
\]

For completeness, write \(r=16k+j\), \(0\le j<16\). Then

\[
 (r+1)^3\le16^3(k+1)^3,
 \qquad
 2^{-r+6\lfloor r/16\rfloor}=2^{-10k-j}.
\]

Using \(k+1\le2^k\) and \(\sum_{j=0}^{15}2^{-j}<2\) gives a bound smaller than

\[
 2\cdot16^3\sum_{k\ge0}2^{-7k}<16384.
\]

Thus

\[
 S\le88\cdot16384\,n d_0^6(\ell+3)^2+Rd_0+1.
 \tag{5.15}
\]

For fixed \(\varepsilon,\delta\), this is \(O(n)\).

## 6. Terminal risk

For layer \(r\), let

\[
 z_r(p)=\sum_{U\text{ in layer }r}
 p(U)h\!\left(\frac{p(U_1)}{p(U)}\right),
 \tag{6.1}
\]

with a zero contribution when \(p(U)=0\). For \(p(U)>0\), the binary-tree identity

\[
 p(U)h\!\left(\frac{p(U_1)}{p(U)}\right)
 =-\sum_{b=0}^1p(U_b)\log_2p(U_b)+p(U)\log_2p(U)
\]

telescopes over the padded tree, so

\[
 H(p)=\sum_{r=0}^{R-1}z_r(p).
 \tag{6.2}
\]

### Lemma 6.1 -- uniform plug-in bias

If \(K\sim\operatorname{Bin}(m,q)\), then

\[
 0\le h(q)-\mathbb Eh(K/m)\le\frac1{m\ln2}.
 \tag{6.3}
\]

#### Proof

The endpoints are immediate. For \(0<q<1\), put \(V=K/m\). Linearity of the cross-entropy terms gives

\[
 (\ln2)\bigl(h(q)-\mathbb Eh(V)\bigr)
 =\mathbb E D_{\mathrm{nat}}(\operatorname{Bern}(V)\|
                                      \operatorname{Bern}(q)).
\]

Nonnegativity gives the left inequality. Applying \(\ln x\le x-1\) to both terms of the divergence gives

\[
 D_{\mathrm{nat}}(\operatorname{Bern}(V)\|
                   \operatorname{Bern}(q))
 \le\frac{(V-q)^2}{q(1-q)}.
\]

Now use \(\operatorname{Var}(V)=q(1-q)/m\). \(\square\)

Combining Theorem 3.1 with (6.3), the trial parameter \(\theta_r(p)\) satisfies

\[
 0\le z_r(p)-\theta_r(p)
 \le\frac1{m_r\ln2}\le\frac{\alpha_r}{2}.
 \tag{6.4}
\]

By Lemma 4.1, the \(N_r\) outputs in layer \(r\) are iid Bernoulli with parameter \(\theta_r(p)\). Let \(\widehat z_r\) be their mean. Hoeffding's inequality and (6.4) give

\[
 \Pr_p\{|\widehat z_r-z_r(p)|>\alpha_r\}
 \le2\exp(-N_r\alpha_r^2/2).
 \tag{6.5}
\]

With (5.2),

\[
 2\exp(-N_r\alpha_r^2/2)
 =2e^{-(\ell+r+3)}
 \le\delta\,2^{-r-2}=:\beta_r.
 \tag{6.6}
\]

The last inequality uses \(2^{-\ell}\le\delta\) and \(e^{-x}\le2^{-x}\) for \(x\ge0\). Hence

\[
 \sum_{r=0}^{R-1}\beta_r\le\frac\delta2.
 \tag{6.7}
\]

The shared-register update implements

\[
 a_{r+1}=\alpha_r
 \left\lfloor\frac{a_r+\widehat z_r}{\alpha_r}\right\rfloor.
 \tag{6.8}
\]

After the last layer it rounds down once more to the \(\alpha_0\) grid and clips to \([0,\log_2n]\). On the event that every layer deviation in (6.5) is at most \(\alpha_r\), induction in (6.8) gives

\[
 |\widehat H_{\mathrm{term}}-H(p)|
 \le2\sum_{r\ge0}\alpha_r+\alpha_0
 =65\alpha_0<\varepsilon.
 \tag{6.9}
\]

Indeed, each block of sixteen consecutive layers has the same \(\alpha_r\), so \(\sum_{r\ge0}\alpha_r=32\alpha_0\). Clipping cannot increase the error because the true entropy lies in the clipping interval. The union bound and (6.7) therefore prove the uniform terminal guarantee

\[
 \sup_p\Pr_p\{|
 \widehat H_{\mathrm{term}}-H(p)|>\varepsilon\}
 \le\frac\delta2.
 \tag{6.10}
\]

## 7. Expected ordinary time and deterministic-time risk

Theorem 3.1 gives the exact expected duration of a layer-\(r\) trial. Since there are exactly \(N_r\) such trials, finite concatenation and linearity of expectation give

\[
 \mathbb E_pT
 =\sum_{r=0}^{R-1}N_r
   \bigl(1+m_rP_r^+(p)\bigr)
 \le T_*:=\sum_{r=0}^{R-1}N_r(1+m_rP_r),
 \tag{7.1}
\]

where \(P_r^+(p)\) is the number of positive-mass parents in the layer. The bound is uniform over all input laws, including laws with arbitrarily rare parents.

Using (5.2), \(P_r\le n2^{-r}\), and the same block grouping as in the state count,

\[
 T_*\le640\,n d_0^3(\ell+3).
 \tag{7.2}
\]

Indeed, \(1+m_rP_r\le5d_rP_r\), and hence

\[
 N_r(1+m_rP_r)
 \le10n d_0^3(\ell+3)
       (r+1)2^{-r+3\lfloor r/16\rfloor}.
\]

Writing again \(r=16k+j\), the remaining series is smaller than

\[
 2\cdot16\sum_{k\ge0}2^{-12k}<64,
\]

which proves (7.2).

Let \(T\) be the absorption time and let \(M_t\) be the machine state after \(t\) ordinary observations. The output states are absorbing. Therefore, on \(\{T\le t\}\), the fixed decoder at time \(t\) equals the terminal estimate. For every deterministic ordinary time \(t\ge1\),

\[
 \{|d(M_t)-H(p)|>\varepsilon\}
 \subseteq
 \{|\widehat H_{\mathrm{term}}-H(p)|>\varepsilon\}
 \cup\{T>t\}.
 \tag{7.3}
\]

Markov's inequality, (6.10), and (7.1) yield the uniform all-times bound

\[
 \boxed{
 \sup_p\Pr_p\{|d(M_t)-H(p)|>\varepsilon\}
 \le\frac\delta2+\frac{T_*}{t}.}
 \tag{7.4}
\]

In particular, every deterministic time

\[
 t\ge\frac{2T_*}{\delta}
 \tag{7.5}
\]

has error probability at most \(\delta\). This is an ordinary-input-time statement; it is not restricted to unobserved trial boundaries.

## 8. Direct bridge to the Berg--Ordentlich--Shayevitz contract

The entropy-estimation model of Berg, Ordentlich and Shayevitz has a predetermined initial state, a finite state set, a time-invariant randomized update using one iid observation at each step, a fixed decoder on every state, and criterion

\[
 \sup_p\limsup_{t\to\infty}
 \Pr_p\{|d(M_t)-H(p)|>\varepsilon\}\le\delta.
 \tag{8.1}
\]

The construction above is an instance of this model directly:

* the state set is the explicit finite set counted by (5.5);
* the initial state is the layer-zero, trial-zero, register-zero selection state;
* selection, rejection, nonterminal acceptance, layer advancement and absorption are deterministic rows of \(Q_x\);
* the last accepted observation has the two-point row with fixed probabilities \(h(k/m_r)\) and \(1-h(k/m_r)\);
* every update consumes exactly one ordinary input, including a rejection self-loop;
* all transition rows are independent of \(p\) and of time; and
* the decoder is fixed: zero on active states and the clipped output-grid value on absorbing states.

Thus (2.1) is exactly the state evolution under an iid law \(p\); no compiler theorem or imported model adapter is required. Taking the limsup in (7.4) gives the stronger bound

\[
 \sup_p\limsup_{t\to\infty}
 \Pr_p\{|d(M_t)-H(p)|>\varepsilon\}
 \le\frac\delta2\le\delta,
 \tag{8.2}
\]

which proves (8.1).

For fixed \(0<\varepsilon<1/(4\ln2)\) and \(0<\delta<1/2\), the upper state bound (5.15) is \(O(n)\). Theorem 2, equation (7), of Berg--Ordentlich--Shayevitz gives

\[
 S^*(n,\varepsilon,\delta)
 \ge n\bigl(1-2\sqrt{\varepsilon\ln2}\bigr),
\]

so the written upper and published lower bounds give \(S^*(n,\varepsilon,\delta)=\Theta(n)\) at every such fixed pair of tolerances. In particular this holds at \(\varepsilon=\delta=0.1\).

## 9. What this proof removes and what remains

The mathematical closure above does not rely on:

* importing a PMF construction or converting a PMF to a measure;
* augmenting observations by a Lebesgue-uniform seed;
* importing a general stopped-process theorem;
* importing `Fintype.card`; or
* importing a formal copy of the BOS estimator definition.

The complete-trial law follows from the trace weights (3.4), finite concatenation from Lemma 4.1, state finiteness from the explicit disjoint allocation (5.5), and the BOS bridge from the transition rows themselves.

### 9.1 Init-only kernel coverage

Four accompanying Lean 4.33.1 modules now kernel-check the finite and concrete-machine core without importing Mathlib probability, `Fintype.card`, a measure library, or the external BOS formalization:

1. `FiniteTraceKernel.lean` checks the deterministic execution of complete selected-parent traces, including every rejection self-loop, the accepted/one counter invariant, the terminal private bit and exact ordinary trace length. It also checks a generic normalized finite-law calculus after the written first-hit reduction, finite ranked product factorization, the exact remaining-trial decrement, and scaled terminal-plus-tail risk inequalities.
2. `LiteralStateBOS.lean` checks an explicit list code with decode-after-encode, the triangular count
   \[
   |\mathcal T_m|=m(m+1)/2,
   \]
   the literal heterogeneous hierarchy slot count, compilation to `Fin S`, and exact simulation of a semantic binary-private-coin transition and fixed decoder on the compiled carrier.
3. `ConcreteScheduleRisk.lean` instantiates the actual schedules (d_r,m_r,N_r,P_r,B_r), proves their literal hierarchy cardinality, defines the real same-layer/next-layer/final-output finish operation, and proves the shared-register no-wrap invariant. It also checks the exact remaining-trial decrement on all boundary cases, the finite first-hit identity
   \[
   \sum_{g=0}^{L-1} r^g(1-r)+r^L=1,
   \]
   in abstract nonnegative-weight form, and a single all-laws deterministic threshold for terminal risk plus unfinished mass.
4. `ShannonIntegratedBridge.lean` defines the actual quotient-and-remainder parent and child maps, proves total and unique selection, specializes complete deterministic traces to those maps, pushes a normalized finite input law to the padded parents, and normalizes the full finite parent/accepted-word/terminal-bit law. It then defines the complete homogeneous semantic machine with a fixed coin table and decoder, compiles it to the literal `Fin S` carrier, proves exact state-count and transition simulation, and composes separately stated terminal and tail certificates into one law-independent ordinary-time threshold.

The bounded receipts `G5-C5-CSP0008-KERNEL-0001` through
`G5-C5-CSP0008-KERNEL-0004` record exit code zero under one thread, 768 MiB
internal and cgroup memory limits, no swap, 27 seconds CPU and 28 seconds wall
time.  The fourth receipt checks the machine-specific analytic adapter after
the integrated source changed; it is not a replay of an already accredited
hash.  None of the checked declarations depends on `sorryAx`.  The exact
declaration-to-proof maps and axiom lists are preserved in the edition's
formalization-scope record and receipts.

This is integrated finite-machine verification, not an end-to-end formal certificate of Theorem 1.1. The kernel now contains the concrete schedule, register finish map, literal schedule cardinality, finite first-hit prefix with its exact rejection tail, padded symbol-to-parent and child maps, the complete semantic machine, the actual input-law pushforward, normalized finite trial law, exact `Fin S` compilation, and the uniform eventual risk quantifier. It does not yet instantiate Lean nonnegative reals and the entropy coin `h(k/m)`, prove the real tail limit, plug-in bias or Hoeffding/Markov inequalities as probability theorems, or express the final topological supremum-limsup. Those analytic links are proved in Section 10 and remain explicit certification debts.

The remaining obligations are therefore separated as follows:

- **written mathematics:** Theorem 1.1 and its Shannon-only proof chain are complete at the stated scope;
- **kernel code:** the finite structural core, concrete schedule/register transition, padded machine, normalized finite trial law, exact finite compiler and uniform risk quantifier are checked, while the real-probability tail limit and analytic probability adapters remain unencoded;
- **certification:** independent mathematical/model review, a comprehensive priority assessment, a matching typeset PDF/build receipt and canonical adjudication remain pending.

The earlier broad signed-partition statement remains a separate open theorem.

## 10. Integrated Shannon-only closure

This section records the complete bridge between the checked finite semantics,
the concrete padded machine, and the real-probability theorem.  It is included
to make every hypothesis and dependency visible and to rule out circular uses
of the desired BOS conclusion.

### 10.1 Exact theorem and parameter formation

Fix an alphabet size \(n\ge2\), additive accuracy \(\varepsilon>0\), and
confidence parameter \(0<\delta<1\).  Let

\[
 R=\lceil\log_2 n\rceil,
 \qquad u=\min\{1,\varepsilon\},
 \tag{10.1}
\]

and choose the power of two \(d_0\) so that

\[
 \frac{u}{256}<\alpha_0:=\frac1{d_0}\le\frac{u}{128}.
 \tag{10.2}
\]

For \(0\le r<R\), define

\[
 d_r=d_0\,2^{\lfloor r/16\rfloor},
 \quad \alpha_r=d_r^{-1},
 \quad m_r=4d_r,
 \quad \ell=\lceil\log_2(1/\delta)\rceil,
 \quad N_r=2d_r^2(\ell+r+3).
 \tag{10.3}
\]

All these quantities are fixed before the input law is chosen.  In particular,
the state set, transition table, coin probabilities and decoder do not depend
on the unknown law \(p\).

The result proved below is the following stronger finite-time statement:

\[
 \exists S,T_*<\infty\;
 \forall p\in\Delta_n\;
 \forall t\ge1,
 \qquad
 \Pr_p\{|d(M_t)-H(p)|>\varepsilon\}
 \le \frac\delta2+\frac{T_*}{t},
 \tag{10.4}
\]

where \(S\) is the literal state count in (5.5) and \(T_*\) is independent of
\(p\).  Consequently one threshold, for example

\[
 t_0=\left\lceil\frac{2T_*}{\delta}\right\rceil,
 \tag{10.5}
\]

works simultaneously for every input law.  This quantifier order is stronger
than the pointwise order \(\forall p\,\exists t_p\) and is exactly what permits
the final supremum over \(p\).

### 10.2 The real nonnegative-weight instance

Instantiate the abstract weight algebra of `FiniteTraceKernel` with
nonnegative real weights: zero and one are the ordinary real constants, and
addition and multiplication are the ordinary operations.  Every weight used
below lies in \([0,1]\), although the normalization argument itself needs only
the semiring identities.

For a fixed law \(p\) on the actual symbols \(\{0,\ldots,n-1\}\), the input
law is the finite list

\[
 \bigl[(x,p(x)):0\le x<n\bigr],
 \qquad \sum_xp(x)=1.
 \tag{10.6}
\]

At reverse layer \(r\), symbol \(x\) is sent to

\[
 U_r(x)=\left\lfloor\frac{x}{2^{r+1}}\right\rfloor,
 \qquad
 B_r(x)=
 \left(\left\lfloor\frac{x}{2^r}\right\rfloormod2\right).
 \tag{10.7}
\]

Because \(x<n\le2^R\), the parent index lies in
\(\{0,\ldots,2^{R-r-1}-1\}\).  Thus every real input symbol selects exactly one
allocated parent and exactly one child.  The padded parents containing no real
symbol remain allocated states but have probability zero and are unreachable
from a selection state.  The kernel declarations
`paddedParentIndexNat_lt`, `paddedAccepts_selected` and
`paddedParent_unique` check these facts for the concrete maps.

Push the input law forward through \(U_r\).  Duplicate atoms with the same
parent may remain in the finite list; their weights still sum to one.  This is
the checked `paddedParentLaw` construction and avoids any hidden quotient or
choice of representatives.

For a parent \(U\), write

\[
 a_U=p(U),
 \qquad a_{U,b}=p(U_b).
 \tag{10.8}
\]

If \(a_U>0\), define its child law by

\[
 q_U(0)=\frac{a_{U,0}}{a_U},
 \qquad
 q_U(1)=\frac{a_{U,1}}{a_U}.
 \tag{10.9}
\]

The two weights are nonnegative and sum to one.  If \(a_U=0\), use any fixed
normalized fallback, for example \((1,0)\).  This choice cannot affect any
unconditional law because the parent itself has selection weight zero.  It is
therefore a total definition, rather than an implicit division by zero.

For \(0\le k\le m_r\), the terminal law is

\[
 \Pr(C=1\mid k)=h(k/m_r),
 \qquad
 \Pr(C=0\mid k)=1-h(k/m_r).
 \tag{10.10}
\]

Binary entropy satisfies \(0\le h(q)\le1\) on \([0,1]\), so these are valid
probabilities and sum to one.  At \(k=0\) and \(k=m_r\), the success
probability is zero.  Each number in (10.10) is a fixed real program constant:
it depends only on the preselected integer \(m_r\) and counter value \(k\),
never on \(p\).  The BOS randomized-transition model permits such fixed real
probabilities; no random-bit or finite-precision cost is silently removed from
the persistent state count.  A rational-coin implementation would require a
separate approximation allowance and is not used in this theorem.

With these definitions, `paddedCompleteTrialLaw` is the actual finite law of
the selected parent, the \(m_r\) accepted child bits and the terminal output,
after first-hit reduction.  Its normalization is kernel checked by
`paddedCompleteTrialLaw_normalized`.

### 10.3 Countable rejection gaps and the complete trial law

The finite law in the preceding subsection is the marginal after summing each
rejection gap.  Here is the missing real-probability adapter.

Condition on a positive-mass selected parent \(U\).  One segment consists of
\(g\ge0\) rejected observations followed by an accepted child \(b\).  Its
probability is

\[
 (1-a_U)^g a_{U,b}.
 \tag{10.11}
\]

For a finite cutoff \(L\), the checked identity

\[
 \sum_{g=0}^{L-1}(1-a_U)^g a_U+(1-a_U)^L=1
 \tag{10.12}
\]

is `firstHitPrefix_with_rejection_tail`.  Since
\((1-a_U)(1+a_U)=1-a_U^2\le1\), raising both nonnegative sides to the
\(L\)-th power and then using Bernoulli's inequality gives

\[
 (1-a_U)^L
 \le \frac{1}{(1+a_U)^L}
 \le \frac{1}{1+La_U}
 \longrightarrow0.
 \tag{10.13}
\]

Therefore

\[
 \sum_{g\ge0}(1-a_U)^g a_{U,b}
 =\frac{a_{U,b}}{a_U}.
 \tag{10.14}
\]

This proves both almost-sure first-hit termination and the conditional child
law (10.9).  No lower bound uniform in \(U\) is asserted or needed.  Parents
with \(a_U=0\) are never selected, so (10.13) is invoked only when its positive
mass hypothesis holds.

For \(m_r\) segments, apply Tonelli successively to the finite iterated family
of countable geometric sums.  This gives the complete trace weight (3.4).
All terms are nonnegative, so no conditional convergence or rearrangement
issue arises; no infinite product is being invoked.
The deterministic path corresponding to each finite trace is checked by
`paddedSelectedSegments_complete`: every rejection consumes one ordinary
transition, every accepted symbol updates the triangular counter, and the last
accepted symbol uses the terminal bit without an extra time step.

Summing the complete traces yields

\[
 \theta_r(p)=
 \sum_{U:a_U>0}a_U
 \sum_{k=0}^{m_r}\binom{m_r}{k}
 q_U^k(1-q_U)^{m_r-k}h(k/m_r),
 \tag{10.15}
\]

and its complement.  This is the law of the actual output bit, not merely the
law of one accepted child.

### 10.4 Dependence and finite concatenation

The input coordinates are iid and all private terminal coins are independent
of the input and of each other.  A complete trial consumes a finite random
prefix almost surely.  For any completed finite history \(A\) ending at time
\(s\), and any finite future cylinder \(D\), ordinary product independence
gives

\[
 \Pr(A\cap\{(X_{s+1},\ldots,X_{s+j})\in D\})
 =\Pr(A)\Pr((X_1,\ldots,X_j)\in D).
 \tag{10.16}
\]

Partitioning an almost-surely finite completion event by its possible finite
history and summing (10.16) proves freshness after the trial.  This is a finite
history argument; it does not assume the estimator theorem or an unproved
strong Markov property.

Induct over the finite remaining-trial rank (4.3).  At every boundary state in
one layer, the next trial uses the same parent partition, the same accepted
count and the same terminal table.  Its law is therefore (10.15), regardless
of the accumulated register and previous output bits.  The checked rank
decreases by exactly one under the concrete finish transition.  Hence all
trial outputs have the product law (4.2); within layer \(r\), they are iid
Bernoulli\((\theta_r(p))\).

Trial durations need not be independent of their outputs.  They may also be
correlated with the selected parent.  Neither Hoeffding nor the time argument
uses duration/output independence: Hoeffding is applied only to the output
word after (4.2), while expected ordinary time is computed separately from
the trace durations.

### 10.5 Bias and concentration

The true layer contribution is

\[
 z_r(p)=\sum_U a_U h(q_U),
 \tag{10.17}
\]

with a zero contribution at \(a_U=0\).  If
\(K\sim\operatorname{Bin}(m,q)\), the cross-entropy identity gives

\[
 (\ln2)\bigl(h(q)-\mathbb Eh(K/m)\bigr)
 =\mathbb E D_{\rm nat}
   (\operatorname{Bern}(K/m)\|\operatorname{Bern}(q)).
 \tag{10.18}
\]

At \(q=0\) or \(q=1\), both sides are zero.  For \(0<q<1\), applying
\(\ln x\le x-1\) to the two divergence terms gives

\[
 D_{\rm nat}(\operatorname{Bern}(v)\|
             \operatorname{Bern}(q))
 \le\frac{(v-q)^2}{q(1-q)}.
 \tag{10.19}
\]

Since \(\operatorname{Var}(K/m)=q(1-q)/m\),

\[
 0\le h(q)-\mathbb Eh(K/m)\le\frac1{m\ln2}.
 \tag{10.20}
\]

Multiply (10.20) by \(a_U\) and sum over positive parents.  Their masses sum
to one, so

\[
 0\le z_r(p)-\theta_r(p)
 \le\frac1{m_r\ln2}
 \le\frac{\alpha_r}{2},
 \tag{10.21}
\]

where \(m_r=4/\alpha_r\) and \(\ln2>1/2\).

Let \(\widehat z_r\) be the mean of the \(N_r\) iid trial outputs in layer
\(r\).  If \(|\widehat z_r-z_r|>\alpha_r\), then (10.21) implies
\(|\widehat z_r-\theta_r|>\alpha_r/2\).  Hoeffding's inequality therefore
gives

\[
 \Pr_p\{|
 \widehat z_r-z_r|>\alpha_r\}
 \le2\exp(-N_r\alpha_r^2/2)
 =2e^{-(\ell+r+3)}
 \le\delta2^{-r-2}=:\beta_r.
 \tag{10.22}
\]

The last step uses \(2^{-\ell}\le\delta\) and \(e^{-x}\le2^{-x}\).
Consequently \(\sum_r\beta_r\le\delta/2\).

### 10.6 Chain rule, register and terminal error

For every internal padded-tree parent,

\[
 a_U h(q_U)
 =-\sum_{b=0}^1a_{U,b}\log_2a_{U,b}
   +a_U\log_2a_U,
 \tag{10.23}
\]

with \(0\log0=0\).  Summing (10.23) over the complete padded tree cancels all
internal masses and leaves the leaf entropy.  Padded leaves have mass zero, so

\[
 H(p)=\sum_{r=0}^{R-1}z_r(p).
 \tag{10.24}
\]

The shared register stores exactly \(N_ra_r+s\), where \(s\) is the number of
successful completed trials in the current layer.  Because
\(N_r\alpha_r=2d_r(\ell+r+3)\) is an integer, the rounded update is

\[
 a_{r+1}=\alpha_r
 \left\lfloor\frac{a_r+\widehat z_r}{\alpha_r}\right\rfloor.
 \tag{10.25}
\]

The checked divisibility \(d_r\mid N_{r+1}\) makes the next register integral;
the checked reachable invariant prevents every `Fin` wrap.  The direct
hierarchy code has exactly

\[
 S=Rd_0+1+
 \sum_{r=0}^{R-1}
 N_r\bigl((r+1)N_r+1\bigr)
 \left(1+2^{R-r-1}\frac{m_r(m_r+1)}2\right)
 \tag{10.26}
\]

slots.  This count includes all allocated Cartesian combinations, even those
unreachable for a particular law.

On the simultaneous good event in (10.22), downward rounding contributes less
than \(\alpha_r\) at layer \(r\).  Iterating (10.25) and applying one final
\(\alpha_0\)-grid rounding gives

\[
 |\widehat H_{\rm term}-H(p)|
 \le2\sum_{r\ge0}\alpha_r+\alpha_0
 =65\alpha_0<\varepsilon.
 \tag{10.27}
\]

Indeed, each block of sixteen layers has one tolerance, so
\(\sum_r\alpha_r=32\alpha_0\); (10.2) then gives the strict final inequality
both when \(\varepsilon\le1\) and when \(\varepsilon>1\).  The union bound and
\(\sum_r\beta_r\le\delta/2\) yield

\[
 \sup_p\Pr_p\{|
 \widehat H_{\rm term}-H(p)|>\varepsilon\}
 \le\delta/2.
 \tag{10.28}
\]

### 10.7 Almost-sure absorption and ordinary time

Conditionally on selecting a positive parent \(U\), one accepted observation
has geometric waiting mean \(1/a_U\).  Hence one complete layer-\(r\) trial has

\[
 \mathbb E_p[\tau_r\mid U]=1+\frac{m_r}{a_U}.
 \tag{10.29}
\]

Multiplying by the selection mass and summing positive parents gives the exact
unconditional mean

\[
 \mathbb E_p\tau_r
 =1+m_rP_r^+(p)
 \le1+m_rP_r,
 \tag{10.30}
\]

where \(P_r^+(p)\) is the number of positive-mass parents.  This is the
selection/waiting cancellation; no uniform bound on \(1/a_U\) is asserted.

There are finitely many scheduled trials.  Each finishes almost surely, so
their finite sum \(T\) is finite almost surely.  Linearity of expectation does
not require independent durations and gives

\[
 \sup_p\mathbb E_pT
 \le T_*:=\sum_{r=0}^{R-1}N_r(1+m_rP_r)
 \le640\,n d_0^3(\ell+3).
 \tag{10.31}
\]

Every output state is absorbing.  Thus, on \(\{T\le t\}\), the decoder at
ordinary time \(t\) equals the terminal decoder.  Therefore

\[
 \{|d(M_t)-H(p)|>\varepsilon\}
 \subseteq
 \{|\widehat H_{\rm term}-H(p)|>\varepsilon\}
 \cup\{T>t\}.
 \tag{10.32}
\]

Markov's inequality and (10.28)--(10.31) prove (10.4).  This conversion is from
the actual number of input symbols consumed, not the number of accepted
observations or completed trials.

### 10.8 The concrete finite machine and BOS

`ShannonIntegratedBridge.lean` now defines the complete semantic machine:

* the actual input type is `Fin n`;
* `paddedParentIndex` and `paddedChildOne` implement (10.7);
* selection, rejection and accepted-child updates act on the direct triangular
  state;
* the last accepted input uses the supplied `entropyCoinOne` table;
* the terminal branches use exactly the same integer formulas as the checked
  `finishTrial` operation, which advances the trial, layer or output and whose
  reachable-state theorem supplies the no-wrap invariant;
* the decoder is zero on active states and a fixed table on outputs; and
* `directHierarchyCode` compiles this exact semantic state into `Fin S`.

Theorems `directShannonBOS_stateCount`, `directShannonBOS_initial`,
`directShannonBOS_next` and `directShannonBOS_decoder` show that the compiled
finite carrier has the literal count (10.26) and exactly simulates the semantic
transition and decoder on encoded states.  Invalid duplicate encoding slots, if
any, are unreachable extras and do not reduce the charged state count.

The machine therefore has precisely the ingredients in BOS equations (1)--(3):
a predetermined initial state, a finite state set, a time-invariant randomized
transition depending on the current state and one fresh iid input symbol, and
a fixed estimate on every state.  The private coin is part of the transition,
not persistent state or an extra observation.  No irreducibility, stationarity
or reset is used.

From (10.4),

\[
 \forall p,\qquad
 \limsup_{t\to\infty}
 \Pr_p\{|d(M_t)-H(p)|>\varepsilon\}
 \le\delta/2.
 \tag{10.33}
\]

Taking the supremum preserves the bound:

\[
 \sup_p\limsup_{t\to\infty}
 \Pr_p\{|d(M_t)-H(p)|>\varepsilon\}
 \le\delta/2\le\delta.
 \tag{10.34}
\]

This is the original inherited criterion, with the same order `sup_p limsup_t`.
It is not a stopping-time-only guarantee and does not replace the ordinary
clock by a trial counter.

For fixed \(\varepsilon,\delta\), (10.26) and the geometric layer sum give
\(S=O(n)\).  If additionally
\(0<\varepsilon<1/(4\ln2)\) and \(0<\delta<1/2\), BOS Theorem 2, equation (7),
gives

\[
 S^*(n,\varepsilon,\delta)
 \ge n(1-2\sqrt{\varepsilon\ln2}).
 \tag{10.35}
\]

The coefficient is positive in this regime.  At the registered parameters
\(\varepsilon=\delta=0.1\), the upper and lower bounds therefore give exactly

\[
 S^*(n,0.1,0.1)=\Theta(n).
 \tag{10.36}
\]

### 10.9 Degenerate cases

The proof covers all degeneracies relevant to the protected statement.

1. **One-symbol alphabet.** If \(n=1\), entropy is identically zero and a
   one-state constant decoder suffices.  The nontrivial construction is stated
   for \(n\ge2\).
2. **Padding.** Empty padded leaves and parents have mass zero.  They remain in
   the literal allocation but are never selected.
3. **Zero-mass parent.** Its conditional law is assigned an arbitrary
   normalized fallback.  Its selection weight is zero, so the complete law and
   all expectations are unchanged.
4. **Deterministic child.** At \(q_U=0\) or \(q_U=1\), the accepted word is
   deterministic and the plug-in bias is exactly zero.
5. **Terminal endpoints.** At \(k=0\) or \(k=m_r\), \(h(k/m_r)=0\), so the
   terminal output is deterministically zero.
6. **Rare parent.** Its conditional waiting mean may be arbitrarily large, but
   (10.30) remains uniform after multiplying by the selecting mass.
7. **Large accuracy.** The choice \(u=\min\{1,\varepsilon\}\) keeps all
   tolerances in their stated range and still makes (10.27) strict.
8. **Confidence near one or zero.** For every \(0<\delta<1\), \(\ell\) is
   finite and (10.22) holds.  No asymptotic assumption on \(\delta\) is used in
   the upper construction.

### 10.10 Dependency and no-circularity audit

The proof order is acyclic:

1. The public alphabet enumeration fixes the padded geometry.
2. The unknown law supplies only real weights on that fixed geometry.
3. The geometric first-hit calculation gives the accepted child law and
   almost-sure trial completion.
4. The terminal table gives the complete output law.
5. Fresh iid coordinates give the finite product law of trial outputs.
6. The plug-in inequality compares that output mean with the deterministic
   layer target.
7. Hoeffding and a union bound give terminal accuracy.
8. The state inventory and register arithmetic are independent finite
   combinatorics.
9. The trace duration gives a uniform expectation bound.
10. Only after terminal accuracy and expected time are established is Markov
    used to obtain deterministic ordinary-time risk.
11. Only after the upper machine satisfies the BOS criterion is the published
    lower bound invoked to identify the order \(\Theta(n)\).

No step assumes the desired state-complexity conclusion.  The lower bound is
not used to construct or analyze the upper machine.  Hoeffding is not used to
prove independence; independence is established first from finite histories.
Markov is not used to prove terminal accuracy; it controls only unfinished
mass.  The state count does not depend on \(p\), observed stopping times, or a
free clock.  The exact transition probabilities depend only on finite program
indices.  Thus the construction introduces no extra hypothesis beyond the
original iid randomized finite-state model and the stated positive
\(\varepsilon,\delta\) parameters.

### 10.11 Exact correspondence with CSP-0008

The registered problem asks for the asymptotic state order at
\(\varepsilon=\delta=0.1\) in the following model.  Each clause is matched by
an object already constructed above:

| Registered clause | Object in the construction |
|---|---|
| iid observations from an arbitrary law on \([n]\) | the law \(p\) in (10.6), used one coordinate at a time |
| a finite persistent state set of size \(S\) | the literal allocation (10.26) and `directHierarchyCode` |
| a predetermined initial state | `directInitialState`, independent of \(p\) |
| a randomized time-homogeneous update | `directHierarchyStep` plus the fixed `entropyCoinOne` table |
| exactly one new observation per update | selection, rejection self-loops and accepted updates all consume one symbol |
| a fixed real estimate on every state | zero on active states and the fixed output table on absorbing states |
| risk \(\sup_p\limsup_t\) in ordinary time | (10.32)--(10.34), with one law-independent threshold |

No irreducibility, aperiodicity, stationary initialization, reset mechanism,
positive lower bound on symbol or parent masses, external clock, stopping
signal, or uncounted persistent register is assumed.  Private randomness is a
fresh transition coin, exactly as permitted by the inherited randomized
update rule.  Therefore (10.36) answers the registered fixed-parameter question
rather than a stopping-time, trial-time, word-memory, or recurrent variant.

### 10.12 Formal certification boundary after integration

The new module `ShannonIntegratedBridge.lean` kernel-checks:

* the quotient-and-remainder padded parent and child maps;
* total and unique parent selection for every real input symbol;
* specialization of complete deterministic traces to those maps;
* pushforward of any normalized finite input law to the padded parents;
* normalization of the complete finite parent/word/terminal law;
* a direct triangular state code with its exact cardinality;
* the complete semantic hierarchy transition, fixed coin table and decoder;
* compilation of that machine to the literal `Fin S` carrier; and
* non-circular composition of separately stated terminal and tail certificates
  to one uniform ordinary-time threshold.

The machine-specific adapter `DirectShannonAnalyticAdapter` attaches those
analytic quantities to `directShannonBOS params program` itself, rather than to
an unrelated abstract automaton.  The kernel derives both the exact state count
and one law-independent ordinary-time threshold for that same compiled machine;
the final contract is a conclusion and is not stored as a certificate field.

The remaining kernel gap is analytic rather than structural: an actual Lean
real-number/probability instance proving (10.13), (10.18)--(10.22), Markov's
inequality and the topological passage from (10.4) to (10.34).  Those statements
are proved in ordinary mathematics above.  They are not represented as checked
declarations, and the formal `UniformOrdinaryTimeContract` is explicitly a
stronger finite-threshold interface rather than a falsely named topological
limsup theorem.

Nothing in this section applies the machine to arbitrary signed families of
partitions.  That extension requires additional persistent tags, inactive
selection outcomes, coefficient-selection probabilities and signed output
logic, and remains separate.

## References

1. Tomer Berg, Or Ordentlich, and Ofer Shayevitz, “Memory Complexity of Estimating Entropy and Mutual Information,” *IEEE Transactions on Information Theory* 71(5), 3334--3349 (2025), DOI 10.1109/TIT.2025.3547871; arXiv:2406.06312v3. The relevant model is equations (1)--(3), and the linear lower bound is Theorem 2, equation (7).
2. Wassily Hoeffding, “Probability Inequalities for Sums of Bounded Random Variables,” *Journal of the American Statistical Association* 58(301), 13--30 (1963).

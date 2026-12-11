# Progressive reduction of finite-state asymptotic risk, with consequences for entropy and mutual-information estimation

**Date:** 10 December 2026

**Maturity.** Manuscript type: RESEARCH_NOTE. Proof state: WORKING_PROOF (complete written proofs; no independent review of the new results yet). Lean: NONE (Section 7 isolates an algebraic core suitable for a light kernel check). Independent mathematical review: REQUESTED. Prior art: PARTIAL (Section 8). PDF: NOT_STARTED; this Markdown file is the only source.

This note does not change the canonical status of any registered problem.

## 0. Summary

We work in the finite-state estimation model of Berg, Ordentlich and Shayevitz (BOS) [1]. A randomized, time-invariant machine with \(S\) states reads one i.i.d. sample per step from an unknown law \(p\), every state carries a fixed estimate, and the figure of merit is

\[
\mathsf{Pe}=\sup_p\limsup_{t\to\infty}\Pr_p\{|\widehat H(M_t)-H(p)|>\varepsilon\}.
\tag{0.1}
\]

The contributions are the following.

1. **Theorem A (progressive reduction).** Suppose that on the states reachable from the initial state every transition that is not a self-loop strictly decreases an integer rank, and every non-absorbing reachable state leaves itself with positive probability. Then the probability of any set of absorbing states at ordinary time \(t\) converges to the absorption probability of a *finite acyclic randomized program*, the jump program obtained by deleting self-loops and renormalizing. The proof gives the two-sided bound \(h_t\le g\le h_t+u_t\) and the tail bound \(u_t\le\Pr[\mathrm{Bin}(t,1-\lambda)<\rho]\). It uses only finite sums, induction and one elementary limit. It needs no measure on infinite sample paths, no stopping times, no countable path families, no geometric series and no expected durations.
2. **Corollary B (exact asymptotic risk).** For such machines the limit in (0.1) exists for every \(p\). It equals the error probability of the jump program. Hence expected-time and Markov-inequality arguments are unnecessary for the BOS criterion, and the asymptotic risk is not merely bounded by the terminal risk but equal to it.
3. **Section 3. Application to the reverse-hierarchical Shannon machine** of the trace-semantics note [5]. We independently re-derive its whole-trial law and finite product law through the jump program. We prove a second-moment (Chebyshev) closure that uses no exponential inequality and no per-layer union bound. For every \(\varepsilon>0\) and every \(\delta\ge2^{-15}\), the unchanged machine has asymptotic risk at most \(3.83\cdot10^{-4}/(\lceil\log_2(1/\delta)\rceil+3)\le\delta\). At \(\varepsilon=\delta=0.1\) this is \(\le5.5\cdot10^{-5}\). We also show that dyadic coin probabilities suffice.
4. **Theorem M (mutual information): an explicit-constant instance of a known extension.** For alphabets \([n]\times[m]\) we give a self-contained signed-register construction with \(S^*_{\mathrm{MI}}(n,m,\varepsilon,\delta)=O\bigl(nm\,u^{-6}\log^2(2/\delta)\bigr)\), \(u=\min(1,\varepsilon)\), that is \(O(nm)\) at fixed tolerances. The same machine family estimates \(H(Y\mid X)\) with \(O(nm)\) states. **This order is not new.** The working paper [6] already states the linear upper order in the joint alphabet for \(I(X;Y)\) and \(H(Y\mid X)\), for the same reverse-hierarchical construction. Lower bounds of order \(nm\) at fixed tolerances are in [6, eq. (20)] and [7, Corollary 4]; for example \(S\ge nm\,2^{-2\varepsilon}-n-m+2\) for every \(\varepsilon>0\) and \(\delta<1/2\). Relative to the published bounds of [1, Theorem 3], the fixed-tolerance order \(\Theta(nm)\) is thus already a working result of this repository. Theorem M only adds explicit constants and a proof routed through Theorem A. The first revision of this note (commit `8126107`) omitted [6, 7] and wrongly described \(\Omega(nm)\) as open.
5. **Section 5 (graded decoupling).** We explain, in the explicit accounting of this machine, why the heuristic of [1, Section VII] does not apply. That heuristic expects \(n\,\mathrm{poly}(\log n)\) states because a sample identity and a running estimate must be stored together. The abstract composition principle is [6, Proposition "Reverse size composition"]: geometrically shrinking identity sets against a stage-dependent accumulator grid. We add only the explicit failure analysis of the heuristic and the remark that root-first scheduling costs \(\Omega(n\log n)\) in this design.

The linear upper bound for entropy estimation is due to the construction in [5, 6]. This note supplies an independent review and an alternative proof of its probabilistic core (Sections 2–3). Sections 4–5 add explicit constants and accounting to consequences whose orders and composition principle already appear in [6] and [7] (see Section 8).

## 1. Model

Let \(f\) be a possibly randomized, time-invariant update on \([S]\times[n]\). Write

\[
Q_x(s,s')=\Pr[f(s,x)=s'],\qquad
P_p(s,s')=\sum_{x\in[n]}p(x)\,Q_x(s,s').
\tag{1.1}
\]

With predetermined initial state \(s_0\), the law of \(M_t\) is the row vector \(e_{s_0}P_p^{\,t}\). Every probability at a fixed ordinary time \(t\) used below is therefore a finite sum over the \(t\)-step paths. The estimate function maps \([S]\) to \([0,\log_2 n]\) [1, eqs. (1)–(3)]. All logarithms are base two unless written \(\ln\).

## 2. Progressive machines and the jump program

Fix a stochastic matrix \(P\) on a finite set \(S\) and an initial state \(s_0\). Let \(S'\) be the set of states reachable from \(s_0\) by transitions of positive probability. It is closed: if \(s\in S'\) and \(P(s,s')>0\), then \(s'\in S'\). Let \(O\subseteq S\) be a set of absorbing states, meaning \(P(o,o)=1\).

**Definition 2.1.** \(P\) is *progressive* from \(s_0\) with respect to \(O\) if there is a rank \(\rho:S'\to\mathbb N\) such that every \(s\in S'\setminus O\) satisfies

* **(P1)** \(P(s,s)<1\); and
* **(P2)** \(\rho(s')<\rho(s)\) for every \(s'\ne s\) with \(P(s,s')>0\).

By (P1) every \(s\in S'\setminus O\) has a successor \(s'\ne s\), so \(\rho(s)\ge1\).

**Jump kernel.** For \(s\in S'\setminus O\) put \(J(s,s)=0\) and

\[
J(s,s')=\frac{P(s,s')}{1-P(s,s)}\qquad(s'\ne s).
\tag{2.1}
\]

Each row of \(J\) sums to one.

**Absorption function.** For \(B\subseteq O\), define \(g_B:S'\to\mathbb R\) by \(g_B(o)=\mathbf 1_B(o)\) on \(O\cap S'\) and, by recursion on \(\rho\),

\[
g_B(s)=\sum_{s'\ne s}J(s,s')\,g_B(s')\qquad(s\in S'\setminus O).
\tag{2.2}
\]

The recursion is well founded by (P2). Induction on \(\rho\) gives \(0\le g_B\le1\) and \(g_O\equiv1\). It also gives additivity, \(g_{B\cup B'}=g_B+g_{B'}\) for disjoint \(B,B'\). The value \(g_B(s)\) is the probability that the jump chain from \(s\) enters \(O\) inside \(B\). That chain lowers \(\rho\) at every move, so it is absorbed after at most \(\rho(s)\) moves. Its law is a finite product over finite paths: it is a finite acyclic randomized program.

### Theorem A (progressive reduction)

Assume \(P\) is progressive. For \(s\in S'\), \(t\ge0\) and \(B\subseteq O\), let

\[
h^B_t(s)=\Pr_s\{M_t\in B\}=(P^t\mathbf 1_B)(s),
\qquad
u_t(s)=\Pr_s\{M_t\notin O\}=(P^t\mathbf 1_{S\setminus O})(s).
\]

Let \(\lambda=\max_{s\in S'\setminus O}P(s,s)<1\), with \(\lambda=0\) if \(S'\subseteq O\). Then:

1. \(h^B_t(s)\le g_B(s)\le h^B_t(s)+u_t(s)\) for every \(t\ge0\);
2. \(u_t(s)\le\Pr[\mathrm{Bin}(t,1-\lambda)\le\rho(s)-1]\le\rho(s)\,t^{\rho(s)-1}\lambda^{\,t-\rho(s)+1}\) for \(t\ge\rho(s)\), where the second inequality assumes \(\lambda>0\); if \(\lambda=0\), then \(u_t(s)=0\) for \(t\ge\rho(s)\);
3. consequently \(\lim_{t\to\infty}h^B_t(s)=g_B(s)\) and \(\lim_{t\to\infty}u_t(s)=0\).

#### Proof

Because \(S'\) is closed, \(P\) acts on functions on \(S'\). This action is linear and positive: \(f\le f'\) implies \(Pf\le Pf'\). It also fixes constants. Moreover \(h^B_{t+1}=Ph^B_t\) and \(u_{t+1}=Pu_t\), since \(P^{t+1}=PP^t\).

*Step 1: \(g_B\) is \(P\)-harmonic on \(S'\).* For \(s\in S'\setminus O\), definition (2.2) gives

\[
(Pg_B)(s)=P(s,s)g_B(s)+\sum_{s'\ne s}P(s,s')g_B(s')
=P(s,s)g_B(s)+(1-P(s,s))g_B(s)=g_B(s).
\]

For \(o\in O\), \((Pg_B)(o)=g_B(o)\) because the row of \(o\) is \(\delta_o\).

*Step 2: item 1, by induction on \(t\).* At \(t=0\), \(h^B_0=\mathbf 1_B\) and \(u_0=\mathbf 1_{S\setminus O}\). On \(O\) both sides equal \(\mathbf 1_B\). Off \(O\) the claim reads \(0\le g_B\le1\). If \(h^B_t\le g_B\le h^B_t+u_t\), then positivity, linearity and Step 1 give

\[
h^B_{t+1}=Ph^B_t\le Pg_B=g_B\le P(h^B_t+u_t)=h^B_{t+1}+u_{t+1}.
\]

*Step 3: item 2.* Put \(\beta=1-\lambda\) and \(F_t(k)=\Pr[\mathrm{Bin}(t,\beta)\le k-1]\) for integers \(k\ge0\). Thus \(F_t(0)=0\), \(F_0(k)=1\) for \(k\ge1\), \(F_t\) is nondecreasing in \(k\), and conditioning on the last trial gives

\[
F_{t+1}(k)=\lambda F_t(k)+\beta F_t(k-1)\qquad(k\ge1).
\]

We prove \(u_t\le F_t\circ\rho\) on \(S'\) by induction on \(t\). On \(O\), \(u_t=0\). At \(t=0\) and \(s\notin O\) we have \(u_0(s)=1=F_0(\rho(s))\), because \(\rho(s)\ge1\). For the step, take \(s\in S'\setminus O\) with \(k=\rho(s)\). Every successor \(s'\ne s\) has \(\rho(s')\le k-1\). The induction hypothesis and monotonicity of \(F_t\) give

\[
u_{t+1}(s)=P(s,s)u_t(s)+\sum_{s'\ne s}P(s,s')u_t(s')
\le P(s,s)F_t(k)+(1-P(s,s))F_t(k-1).
\]

The right side is nondecreasing in \(P(s,s)\), since \(F_t(k)\ge F_t(k-1)\), and \(P(s,s)\le\lambda\). Hence it is at most \(\lambda F_t(k)+\beta F_t(k-1)=F_{t+1}(k)\). The explicit bound uses \(\binom tj\le t^{k-1}\), \(\beta^j\le1\) and \(\lambda^{t-j}\le\lambda^{t-k+1}\) for \(j\le k-1\). If \(\lambda=0\), every move off \(O\) lowers \(\rho\), so \(u_t(s)=0\) once \(t\ge\rho(s)\).

*Step 4: item 3.* For fixed \(k\) and \(0<\lambda<1\), \(k\,t^{k-1}\lambda^{t-k+1}\to0\). By item 1, \(|h^B_t(s)-g_B(s)|\le u_t(s)\). \(\square\)

**Remarks.** (a) Steps 1–3 are identities and inequalities between finite sums. They hold verbatim over any ordered field containing the transition probabilities. Only Step 4 uses a limit, and it needs nothing beyond the Archimedean property. (b) The statement is a finite, quantitative form of the classical fact that hitting probabilities of a Markov chain do not change when self-loops are deleted and rows renormalized (the jump chain); see [3, Section 1.3] and [4]. Its role here is to remove infinite-path measure theory from a finite-state estimation proof.

### Corollary B (exact asymptotic risk)

Let \(d:S\to\mathbb R\) be a decoder, \(y\in\mathbb R\), \(\varepsilon>0\), and \(O_{\mathrm{bad}}=\{o\in O:|d(o)-y|>\varepsilon\}\). If \(P\) is progressive from \(s_0\), then

\[
\lim_{t\to\infty}\Pr_{s_0}\{|d(M_t)-y|>\varepsilon\}
\ \text{ exists and equals }\ g_{O_{\mathrm{bad}}}(s_0).
\tag{2.3}
\]

*Proof.* The event at time \(t\) is the disjoint union of \(\{M_t\in O_{\mathrm{bad}}\}\) and a subset of \(\{M_t\notin O\}\). Its probability therefore lies between \(h^{O_{\mathrm{bad}}}_t(s_0)\) and \(h^{O_{\mathrm{bad}}}_t(s_0)+u_t(s_0)\). Apply Theorem A. \(\square\)

For a family \((P_p)_p\) of progressive machines,

\[
\mathsf{Pe}=\sup_p g^{(p)}_{O_{\mathrm{bad}}(p)}(s_0),
\tag{2.4}
\]

where \(g^{(p)}\) is computed from the jump kernel of \(P_p\). The convergence rate in Theorem A depends on \(p\) through \(\lambda\). This is harmless: in (0.1) the limsup is taken separately for each \(p\) before the supremum.

## 3. The reverse-hierarchical Shannon machine

We use the construction, notation and parameters of [5]: state set (5.6), rows (5.7)–(5.10), schedule (5.1)–(5.3), register update (6.8), output grid and clipping. Recall \(R=\lceil\log_2 n\rceil\), \(d_r=d_0 2^{\lfloor r/16\rfloor}\), \(\alpha_r=1/d_r\), \(m_r=4d_r\), \(N_r=2d_r^2(\ell+r+3)\) and \(P_r=2^{R-r-1}\). Write \(q_U=p(U_1)/p(U)\) when \(p(U)>0\), and put \(\gamma_{k,1}=h(k/m)\), \(\gamma_{k,0}=1-h(k/m)\).

### Lemma 3.1 (progressivity)

For every input law \(p\), the matrix \(P_p\) is progressive from the initial state with respect to the output states. A rank is \(\rho=0\) on output states and

\[
\rho(r,t,A,\mathsf{select})=(N_r-t)(m_r+1)+\Sigma_{>r},
\qquad
\rho(r,t,A,U,v,k)=(m_r-v)+(N_r-t-1)(m_r+1)+\Sigma_{>r},
\]

where \(\Sigma_{>r}=\sum_{s>r}N_s(m_s+1)\).

*Proof.* A selection row (5.7) always moves to a collection state of the same trial, so its self-loop probability is \(0\) and \(\rho\) drops by one. In a collection state with parent \(U\), an input outside \(U\) is the self-loop (5.8), which has probability \(1-p(U)\). An input in \(U\) moves to \((v+1,k+b)\), or at \(v+1=m_r\) to \(F(0)\) or \(F(1)\) by (5.10). Each of these lowers \(\rho\) by one, including at layer boundaries and at the last boundary. A collection state with parent \(U\) can only be entered through a selection transition of probability \(p(U)\). Hence every reachable collection state has \(p(U)>0\), and (P1) holds. Reachable states satisfy the invariant of [5, Lemma 5.1], so they lie inside the allocation. \(\square\)

### Lemma 3.2 (the jump program)

Deleting the self-loops and renormalizing gives the following finite program. From a selection boundary of layer \(r\), it draws a parent \(U\) with probability \(p(U)\). It then draws \(m_r\) child labels, each equal to \(1\) with probability \(q_U\), independently. Writing \(K\) for their number of ones, it outputs \(c\) with probability \(\gamma_{K,c}\) and moves to \(F(c)\).

The probability that a trial started from any valid boundary of layer \(r\) outputs \(c\) is \(\theta_r^c(1-\theta_r)^{1-c}\), with

\[
\theta_r(p)=\sum_{U:\,p(U)>0}p(U)\sum_{k=0}^{m_r}\binom{m_r}{k}q_U^k(1-q_U)^{m_r-k}h(k/m_r).
\tag{3.1}
\]

*Proof.* By (2.1), the selection row is unchanged and a collection row with \(p(U)>0\) becomes \(J((v,k),(v+1,k+b))=p(U_b)/p(U)\). At the last acceptance, the two terminal weights are summed against \(\gamma\). Expanding the resulting finite product over the \(2^{m_r}\) label words and grouping by Hamming weight gives (3.1). \(\square\)

Equivalently, \(\Pr(c=1\mid U)=f_U(0,0)\), where \(f_U(m_r,k)=h(k/m_r)\) and \(f_U(v,k)=q_Uf_U(v+1,k+1)+(1-q_U)f_U(v+1,k)\). This is a finite backward recursion. It replaces the rejection-gap series [5, (3.8)] by the algebraic cancellation of the self-loop factor in (2.1).

### Lemma 3.3 (finite product law)

Let \(L=\sum_rN_r\) and let \(r_1,\dots,r_L\) be the scheduled layers of the successive trials. The jump program's trial outputs satisfy

\[
\Pr(C_1=c_1,\dots,C_L=c_L)=\prod_{j=1}^L\theta_{r_j}^{c_j}(1-\theta_{r_j})^{1-c_j}.
\tag{3.2}
\]

*Proof.* Induct on the number of remaining trials. The jump weights of the next trial depend only on its layer, which is determined by the remaining rank [5, Section 4.1], and not on the trial index or register. Summing the next trial's internal choices with its output fixed gives the factor of Lemma 3.2. The continuation starts at the deterministic state \(F(c)\). All sums are finite. \(\square\)

This is the content of [5, Lemma 4.1 and Theorem 3.1(1)–(4)]. Here it is obtained over finite jump paths instead of countable families of complete traces.

### Lemma 3.4 (rounding sandwich)

Let \(\widehat z_r\) be the mean of the \(N_r\) outputs of layer \(r\), let \(a_R\) be the final register of (6.8) in [5], and let \(o=\lfloor a_R/\alpha_0\rfloor\). Then, on every path,

\[
\sum_r\widehat z_r-\sum_r\alpha_r-\alpha_0<\alpha_0o\le\sum_r\widehat z_r.
\tag{3.3}
\]

*Proof.* Each \(a_r\) lies on the \(\alpha_{r-1}\)-grid, and \(d_{r-1}\mid d_r\). Hence \(a_{r+1}=\alpha_r\lfloor(a_r+\widehat z_r)/\alpha_r\rfloor\in(a_r+\widehat z_r-\alpha_r,\ a_r+\widehat z_r]\). Summing from \(a_0=0\) and applying the final floor gives (3.3). \(\square\)

### Proposition 3.5 (second-moment closure)

For every input law \(p\), every \(\varepsilon>0\) and every \(\delta\in(0,1)\), the clipped terminal estimate \(\widehat H\) of the jump program satisfies

\[
\Pr_p\{|\widehat H-H(p)|>\varepsilon\}\le\frac{3.83\cdot10^{-4}}{\ell+3},
\qquad \ell=\lceil\log_2(1/\delta)\rceil.
\tag{3.4}
\]

The right side is at most \(\delta\) whenever \(\delta\ge2^{-15}\). At \(\varepsilon=\delta=0.1\) it is at most \(5.5\cdot10^{-5}\).

*Proof.* Let \(z_r(p)\) be the layer conditional entropy [5, (6.1)], so \(H(p)=\sum_rz_r(p)\) [5, (6.2)]. Let \(b=\sum_r(z_r-\theta_r)\) and \(F=\sum_r(\widehat z_r-\theta_r)\).

*Bias.* By the plug-in bias lemma [5, Lemma 6.1], whose proof we rechecked through \(D(\mathrm{Bern}(V)\|\mathrm{Bern}(q))\le\chi^2\) and \(\operatorname{Var}V=q(1-q)/m\),

\[
0\le b\le\sum_r\frac1{m_r\ln2}=\sum_r\frac{\alpha_r}{4\ln2}\le\frac{8\alpha_0}{\ln2}<11.55\,\alpha_0 .
\]

*Deterministic error.* By (3.3), \(\alpha_0o-H(p)\in(F-b-33\alpha_0,\ F-b]\), using \(\sum_r\alpha_r\le32\alpha_0\). Clipping to \([0,\log_2n]\) cannot increase the error, because \(H(p)\) lies in that interval. Hence \(|\widehat H-H(p)|>\varepsilon\) forces \(|F|\ge\eta:=\varepsilon-44.55\,\alpha_0\).

*Size of \(\eta\).* Since \(\alpha_0\le u/128\) and \(u\le\varepsilon\), we have \(\varepsilon\ge128\,\alpha_0\). Hence \(\eta\ge(128-44.55)\,\alpha_0=83.45\,\alpha_0\), and also \(\eta\ge0.652\,\varepsilon\).

*Variance.* By (3.2), the \(L\) outputs are independent Bernoulli variables. Hence \(\mathbb EF=0\) and, by the finite expansion of \(\mathbb EF^2\),

\[
\operatorname{Var}F=\sum_r\frac{\theta_r(1-\theta_r)}{N_r}
\le\sum_r\frac1{8d_r^2(\ell+r+3)}
\le\frac{1}{8(\ell+3)d_0^2}\sum_r4^{-\lfloor r/16\rfloor}
\le\frac{8}{3(\ell+3)d_0^2}.
\]

*Chebyshev.* \(\Pr\{|F|\ge\eta\}\le\operatorname{Var}F/\eta^2\le 8/(3(\ell+3)\cdot83.45^2)<3.83\cdot10^{-4}/(\ell+3)\), since \(3\cdot83.45^2>20891\).

*Range of \(\delta\).* If \(\delta\ge1.28\cdot10^{-4}\), then \(3\delta\) already exceeds the numerator. If \(2^{-15}\le\delta<1.28\cdot10^{-4}\), then \(\ell\ge13\) and \(\delta(\ell+3)\ge16\cdot2^{-15}>3.83\cdot10^{-4}\). At \(\delta=0.1\), \(\ell=4\) and the bound is \(<5.5\cdot10^{-5}\). \(\square\)

### Theorem 3.6 (independent re-derivation of the asymptotic guarantee)

For every \(n\ge2\), \(\varepsilon>0\) and \(\delta\in(0,1)\), the machine of [5] satisfies

\[
\mathsf{Pe}=\sup_p\lim_{t\to\infty}\Pr_p\{|\widehat H(M_t)-H(p)|>\varepsilon\}
=\sup_p\Pr^{\mathrm{jump}}_p\{|\widehat H-H(p)|>\varepsilon\}\le\frac\delta2 .
\]

The limit exists for every \(p\). The bound \(\delta/2\) follows from the Hoeffding argument [5, (6.5)–(6.10)], applied to the jump program through (3.2). For \(\delta\ge2^{-15}\), Proposition 3.5 gives the alternative bound \(3.83\cdot10^{-4}/(\ell+3)\), which uses only second moments.

*Proof.* Lemma 3.1 and Corollary B give (2.4). The decoder is \(0\) on active states, so it maps into \([0,\log_2n]\) as [1, Section I] requires. Lemmas 3.2–3.3 identify the jump program's output law. \(\square\)

Combined with [1, Theorem 2, eq. (7)], this re-derives \(S^*(n,\varepsilon,\delta)=\Theta(n)\) for every fixed \(\varepsilon<1/(4\ln2)\) and \(\delta\in(0,1/2)\), with the state count of [5, (5.5)].

**What the reduction removes.** It removes the countable trace families and rejection-gap series [5, (3.4)–(3.9)], the countable form of [5, Lemma 4.1], the expected duration and its uniform bound [5, (3.7), (7.1)–(7.2)], and the Markov-inequality conversion [5, (7.3)–(7.5)]. The δ/2 time budget is also unnecessary. The all-times bound [5, (7.4)] remains a valid and stronger quantitative statement, but it is not needed for (0.1).

### Remark 3.7 (dyadic coins suffice)

Replace \(h(k/m_r)\) by \(\eta_k=2^{-q}\lfloor2^qh(k/m_r)\rfloor\) with \(q=\lceil\log_2(2m_r)\rceil\). Then

\[
0\le z_r-\theta_r\le\frac1{m_r\ln2}+\frac1{2m_r}\le0.486\,\alpha_r<\frac{\alpha_r}2,
\]

so [5, (6.4)] and its Hoeffding chain hold verbatim. In Proposition 3.5 the constants become \(48.6\,\alpha_0\) and \(4.3\cdot10^{-4}/(\ell+3)\). Every transition probability is now a dyadic rational, and the state set is unchanged.

## 4. Mutual information and conditional entropy

Let \((X,Y)\) take values in \([n]\times[m]\) with unknown joint law \(p\), \(n,m\ge2\). The machine reads one i.i.d. pair per step and estimates \(I(X;Y)\) under the analogue of (0.1). Its estimates take values in \([0,\min(\log_2n,\log_2m)]\).

Fix the padded binary tree on \([m]\) with \(R_Y=\lceil\log_2m\rceil\) and reverse-depth layers \(r=0,\dots,R_Y-1\), as in [5, Section 5]. Let \(U_r(y)\) be the layer-\(r\) parent containing \(y\), with children \(U_0,U_1\). Put \(P^Y_r=2^{R_Y-r-1}\le m2^{-r}\), and

\[
z^Y_r=\sum_Up(Y\in U)\,h\!\Bigl(\tfrac{p(Y\in U_1)}{p(Y\in U)}\Bigr),
\qquad
z^{Y|X}_r=\sum_{x,U}p(X=x,Y\in U)\,h\!\Bigl(\tfrac{p(X=x,Y\in U_1)}{p(X=x,Y\in U)}\Bigr),
\]

with zero terms for zero-mass parents.

**Lemma 4.1 (layer chain rule).**

\[
I(X;Y)=\sum_{r=0}^{R_Y-1}\bigl(z^Y_r-z^{Y|X}_r\bigr),
\qquad
H(Y\mid X)=\sum_{r=0}^{R_Y-1}z^{Y|X}_r .
\]

Each summand of the first sum equals \(I(X;B_r\mid U_r(Y))\in[0,1]\), where \(B_r\) is the child label of \(Y\) at layer \(r\).

*Proof.* The tree telescoping [5, (6.2)], applied to \(p_Y\), gives \(H(Y)=\sum_rz^Y_r\). Applied to each \(p(\cdot\mid X=x)\) and averaged over \(x\), it gives \(H(Y\mid X)=\sum_rz^{Y|X}_r\). Subtract. \(\square\)

### Theorem M

For every \(n,m\ge2\), \(\varepsilon>0\) and \(\delta\in(0,1)\), let \(u,d_0,\ell\) be as in [5, (5.1)–(5.2)]. There is a BOS-type machine with

\[
S\le 2.2\cdot10^{6}\,(n+1)\,m\,d_0^6(\ell+4)^2+3R_Yd_0+2
\]

states. It satisfies \(\sup_p\lim_{t\to\infty}\Pr_p\{|\widehat I(M_t)-I(X;Y)|>\varepsilon\}\le\delta/2\). Since \(d_0<256/u\), this gives \(S^*_{\mathrm{MI}}(n,m,\varepsilon,\delta)=O(nm\,u^{-6}\log^2(2/\delta))\). Deleting the marginal sub-phase and the sign gives the same bound for \(H(Y\mid X)\).

#### Construction

Use the schedule of [5, (5.1)–(5.2)] with \(N_r=2d_r^2(\ell+r+4)\). Layers are processed leaves first, \(r=0,1,\dots,R_Y-1\). Layer \(r\) runs \(2N_r\) trials, indexed by \(t\in[2N_r]\).

* *Trials \(t<N_r\) (marginal, sign \(+\)).* The first observation selects \(U=U_r(Y)\). Later observations with \(Y\in U\) are accepted, and the others are self-loops. After \(m_r\) acceptances, the output bit has probability \(h(K/m_r)\), as in (5.10) of [5].
* *Trials \(t\ge N_r\) (conditional, sign \(-\)).* The first observation \((x,y)\) selects the parent \((x,U_r(y))\). Later observations are accepted exactly when \(X=x\) and \(Y\in U\). The output is the same as before.

The signed register is \(A=N_ra_r+s_+-s_-\), where \(s_\pm\) count the successes of the two sub-phases. At the end of the layer, \(a_{r+1}=\alpha_r\lfloor A/(N_r\alpha_r)\rfloor\) and \(A\leftarrow N_{r+1}a_{r+1}\). After the last layer, the output index is \(o=\lfloor a_{R_Y}/\alpha_0\rfloor\). The decoder is \(\operatorname{clip}(\alpha_0o,[0,\min(\log_2n,\log_2m)])\) on output states and \(0\) on active states.

#### Proof

*Allocation.* On every path, each layer changes \(a\) by \(\widehat z^+_r-\widehat z^-_r\in[-1,1]\) minus a rounding loss in \([0,\alpha_r)\). Hence \(a_r\in(-2r,r]\) and \(A\in[-(2r+1)N_r,(r+1)N_r]\). We allocate \(B_r=(3r+2)N_r+1\le3(r+1)N_r\) register values. Integrality of \(N_ra_r\) and of the next register follows from \(d_r\mid N_r\) and \(d_r\mid N_{r+1}\), exactly as in [5, Lemma 5.1]. The output index lies in \([-2R_Yd_0-1,R_Yd_0]\), which needs \(3R_Yd_0+2\) output states.

*State count.* The layer-\(r\) phase set is \(\{\mathsf{select}\}\sqcup([P^Y_r]\times\mathcal T_{m_r})\sqcup([n]\times[P^Y_r]\times\mathcal T_{m_r})\). Hence

\[
S_r=2N_r\,B_r\Bigl(1+(n+1)P^Y_r\tfrac{m_r(m_r+1)}2\Bigr)
\le66\,(r+1)(n+1)P^Y_rd_r^2N_r^2
\le264\,(r+1)^3(n+1)\,m\,2^{-r}d_r^6(\ell+4)^2 .
\]

Here we used \(m_r(m_r+1)/2\le10d_r^2\) and \(\ell+r+4\le(\ell+4)(r+1)\). Summing with \(\sum_{r\ge0}(r+1)^32^{-r+6\lfloor r/16\rfloor}<8257\) (block the sum as in [5, Section 5.1]) gives the stated bound.

*Risk.* Every reachable collection state has positive parent mass, and the rank of Lemma 3.1, adapted to \(2N_r\) trials per layer, decreases on every move that is not a self-loop. Theorem A and Corollary B therefore apply, and the jump program's outputs are independent Bernoulli variables, exactly as in (3.2).

Write \(\theta^\pm_r\) for the two Bernoulli means. Their biases \(z^Y_r-\theta^+_r\) and \(z^{Y|X}_r-\theta^-_r\) both lie in \([0,1/(m_r\ln2)]\). Consider the event that every sub-phase mean is within \(\alpha_r/2\) of its own mean \(\theta^\pm_r\). On this event, each layer contributes error at most \(\alpha_r(1+1/(4\ln2))\le1.37\,\alpha_r\), plus a rounding loss of less than \(\alpha_r\). With \(\sum_r\alpha_r\le32\alpha_0\), the total error is below \(76.6\,\alpha_0\le0.6\,u<\varepsilon\). Clipping cannot increase it.

By Hoeffding's inequality, this event fails with probability at most

\[
\sum_r4e^{-N_r\alpha_r^2/2}=\sum_r4e^{-(\ell+r+4)}\le\sum_r2^{-\ell}2^{-r-2}\le\frac\delta2 .
\]

\(\square\)

**Comparison.** [1, Theorem 3] gives \(S^*_{\mathrm{MI}}\le nm\bigl(288(c\log nm+2)^6/(\beta^2\delta)+16(c\log nm+2)^4\bigr)\) for \(\varepsilon\) above an explicit floor (about \(3\cdot10^{-5}\)). It gives \(S^*_{\mathrm{MI}}=\Omega(nm/(\log^3n\log^3m))\) for \(\varepsilon<1/(12\ln2)\) under mild balance conditions. Theorem M has no accuracy floor, removes the polylogarithmic factor from the upper bound and makes the dependence on \(\delta\) polylogarithmic. The price is a worse accuracy dependence, \(u^{-6}\) against \(\beta^{-2}\). Against [1] alone, the remaining fixed-tolerance gap would lie in the lower bound. This repository, however, already contains affine-fibre lower bounds of order \(nm\). [6, eq. (20)] gives \(S\ge1+(n-1)(m-1)-2\varepsilon nm\). [7, Corollary 4] gives \(S\ge nm\,2^{-2\varepsilon}-n-m+2\) for every \(\varepsilon>0\) and \(\delta<1/2\). I re-derived the latter independently before locating it, and found no error. The ingredients are: the uniform reference; both marginals fixed; the affine chart of [7, Theorem 2], of rank at most \(s-1\); a Carathéodory vertex with support at most \(S+n+m-2\), hence mutual information at least \(\log_2\frac{nm}{S+n+m-2}\); and a strictly positive mixture with the reference. With those working results the fixed-tolerance order is \(\Theta(nm)\), as [6] already states. No external review of this order exists.

## 5. Graded decoupling

[1, Section VII] expects the true dependence on \(n\) to be \(n\,\mathrm{poly}(\log n)\). Its reason is that \(n\) states are needed to store one sample, and the running entropy estimate must be stored as well. That heuristic charges a full sample identity and a full-range accumulator *simultaneously*. The reverse hierarchy never pays both at once. At layer \(r\) it stores:

* a parent identity, with at most \(n2^{-r}\) values;
* an accumulator, with \(O((r+1)N_r)\) values, because only layers below \(r\) have been added; and
* a trial counter and acceptance counters, with \(O(d_r^4(\ell+r))\) values.

The total is \(\sum_rn2^{-r}\,O\bigl((r+1)^3d_r^6(\ell+3)^2\bigr)\), which is \(O(n)\) whenever \(d_r\) grows more slowly than \(2^{r/6}\). Meanwhile \(\sum_r\alpha_r\) stays bounded, which keeps the accumulated bias and rounding error bounded.

**The leaves-first order is essential for this design.** Processing the root layer first lets the accumulator reach \(\Theta(\log n)\) while the finest parent identities (\(n/2\) of them) are stored. The leaf layer alone then costs \(\Omega(n\log n)\) configurations. The general principle is stated abstractly in [6, Proposition "Reverse size composition"], with its limitations: comparable layer sizes, unbounded retained precision or non-fresh inputs defeat it. When a computation must couple an identity space of size \(n\) with an accumulator of range \(\log n\), it suffices to schedule a geometric refinement of the identity against a linear growth of the accumulator. Lemma 4.1 exhibits mutual information and conditional entropy in this form, as [6] already notes for its partition-pair theorem.

## 6. Dependency map for formal verification

| Link | Previous route [5] | Route of this note | Analytic content left |
|---|---|---|---|
| machine to finite trial law | countable traces, geometric series | Lemma 3.1, (2.1), Lemma 3.2 | none (finite algebra) |
| independence of trials | countable Lemma 4.1 | Lemma 3.3 (finite induction) | none |
| asymptotic criterion | expected time, Markov, limsup | Theorem A, Corollary B | one limit \(t^k\lambda^t\to0\) |
| concentration | Hoeffding plus union bound | Chebyshev, Proposition 3.5 (for \(\delta\ge2^{-15}\)) | finite variance identity |
| bias | \(\chi^2\) bound | unchanged | \(\ln x\le x-1\), binomial variance |
| entropy identity | tree telescoping | unchanged | logarithm algebra |

The finite structural components already kernel-checked for [5] are the deterministic trial execution, finite normalized-law calculus, ranked concatenation and literal state coding. They match the finite steps of this route. The premise they took from the written first-hit geometric reduction is now supplied by the jump-kernel definition (2.1) and Theorem A, Steps 1–3.

## 7. Suggested kernel statements (not checked)

The following statements are stated, not checked. They need only a linearly ordered field and finite sums.

1. *Sandwich.* If \(P\ge0\) has unit row sums on a closed finite set, \(O\) is absorbing, \(Pg=g\), \(g=\mathbf 1_B\) on \(O\) and \(0\le g\le1\), then \(P^t\mathbf 1_B\le g\le P^t\mathbf 1_B+P^t\mathbf 1_{S\setminus O}\) for all \(t\) (Theorem A, Step 2).
2. *Harmonicity of the jump recursion* (Step 1). This is pure algebra, given \(P(s,s)\ne1\).
3. *Binomial tail recursion* (Step 3). The function \(F_t\) can be defined by the recursion itself, so no binomial coefficients are needed.

No formal receipt exists for these statements.

## 8. Prior art, scope and limitations

* The jump-chain invariance of hitting probabilities is classical [3, 4]. We claim novelty neither for it nor for Hoeffding's or Chebyshev's inequality. Our use of the finite sandwich and tail bound is a dependency elimination, not a new probabilistic principle.
* The linear-state entropy estimator is the construction of [5]. This note is an independent reconstruction and an alternative proof of its probabilistic core, with an independent recheck of every constant (Section 3).
* Theorem M is a consequence of that construction and Lemma 4.1. For the same construction, the same linear order for \(I(X;Y)\) and \(H(Y\mid X)\) is already stated in [6]. Lower bounds of order \(nm\) are in [6, eq. (20)] and [7, Corollary 4]. Theorem M is therefore claimed only as an explicit-constant written instance, not as a new order result. The first revision of this note (commit `8126107`) checked prior art only against [1] and wrongly called \(\Omega(nm)\) open. This revision corrects that omission. No exhaustive external search was made.
* The accuracy dependence \(u^{-6}\) is far from the lower bounds \(n(1-2\sqrt{\varepsilon\ln2})\) and \((\log n)/(2\varepsilon)\) of [1]. Optimal dependence on \(\varepsilon\), on \(\delta\), on deterministic transitions and on random-bit cost is open.
* The linear entropy bound of [5, 6] contradicts the expectation stated in [1, Section VII]. That calls for independent review of [5, 6] and of this note before any claim of resolution.

## References

1. T. Berg, O. Ordentlich and O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Transactions on Information Theory 71(5), 3334–3349 (2025), DOI 10.1109/TIT.2025.3547871; arXiv:2406.06312v3 (23 April 2025). Read for this note: Section I (eqs. (1)–(10), Theorems 1–3), the opening and Algorithm 4 of Section VI, and Section VII.
2. W. Hoeffding, *Probability Inequalities for Sums of Bounded Random Variables*, Journal of the American Statistical Association 58(301), 13–30 (1963).
3. J. R. Norris, *Markov Chains*, Cambridge University Press (1997), Section 1.3.
4. J. G. Kemeny and J. L. Snell, *Finite Markov Chains*, Van Nostrand (1960).
5. *Finite trace semantics and a direct BOS bridge for the Shannon reverse hierarchy*, working note in this repository, commit `f0fd8ed48f2527a712de1f61f1383c59fb987fb2`, file `papers/reverse_hierarchical_entropy/finite_trace_semantics_and_bos_bridge.md` (Git blob `a98f1552135b08e788692d5aa44d065850c6575b`); draft pull request https://github.com/ymkaddur/computer-science-problems/pull/21.
6. *Linear-state estimation of entropy and conditional information by reverse hierarchical composition*, working paper in this repository, file `papers/reverse_hierarchical_entropy/main.tex` (Git blob `90f337f280583d89e81ce02a6367e22706ac3879`, identical at commits `9e3a2ec` and `a4430a9`). Read for this revision: Theorem "Uniform reverse hierarchical estimator"; the conditional-information paragraph after its entropy corollary; Lemma "An affine indistinguishability fiber" with eq. (20); Proposition "Reverse size composition" and the limitation paragraph after it.
7. *Sparse indistinguishability of finite-state experiments: entropy, threshold testing, and shared lower certificates*, working note in this repository, file `research_programs/constructive_resource_elimination/sparse_indistinguishability_and_entropy_thresholds.md` (Git blob `d0b0f5f78e41ff9e0349952b5cdae96b87d4c3f6`). Read for this revision: Theorem 2 and Corollaries 1, 3 and 4.

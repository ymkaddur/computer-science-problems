# Componentwise forest/path information bounds for CSP-0028

11 December 2026. **Written working proof; independent review, formal verification and priority assessment pending.** Extends the stopped-path and one-terminal-tree comparison in [the previous supplement](ordinary_time_face_continuity_and_stopped_path_information.md), using the factored directed-forest representation and sparse domination from the earlier work credited there. No new problem or resolution certification is asserted.

## 1. Local exit forests for a transient strongly connected component

Use the original positive-input simplex and finite homogeneous symbol kernels K_a. On the reachable graph of P(p)=sum_a p_a K_a, let U range over transient strongly connected components (SCCs), and C_j over closed classes. All these blocks and positive edges are unchanged by a finite logarithmic tilt. Let u=|U|. From each entry v in U, exit occurs almost surely. Include as exit vertices all outside destinations y of positive outgoing edges from U; keep their actual destination identity (or aggregate edges only if their subsequent law is identical).

A local forest F chooses one non-self outgoing edge from every vertex of U, either within U or to an exit vertex. Forbid cycles within U. Thus every path in F terminates at an exit. Put weight w_p(F)=product_{e in F}P_e(p). There is at least one such forest, since every vertex can reach an exit and a decreasing-distance choice is acyclic. The normalized weights define a distribution on F independent of the entry vertex v.

**Exit-law identity.** Starting at v under P(p), the exit destination is distributed as the root reached by following the sampled forest from v.

Proof: on U plus the exit vertices form a finite auxiliary chain whose U-rows are the original rows, and whose exit vertices return deterministically to v. This chain is irreducible since U is strongly connected and every exit is reachable from it. Its stationary row on U, with exit total mass c>0, is c e_v(I-P_UU)^(-1), by the stationarity equations. The stationary mass at exit y divided by c is consequently e_v(I-P_UU)^(-1)P_Uy, the first-exit probability (expand the transient geometric series). In the directed matrix-tree formula for the stationary mass at y, every other exit has its forced return edge to v and every vertex of U has one outgoing edge. Deleting the forced return edges bijects the y-rooted spanning trees with precisely the admissible forests whose path from v terminates at y. Conversely restore all the other return edges: every vertex reaches y, so the resulting directed graph is a spanning tree rooted at y. The deleted edges have weight one. Summing over y gives the normalizer of the forest law. This proves the identity. It also covers u=1, including a holding loop; that loop is not a forest edge. The auxiliary chain is used only for the proof, not for modifying the tested machine. QED.

## 2. Componentwise change-of-measure theorem

For a fixed reference input p>0, choose a real vector h=(h_a), and set q_a=p_a exp(h_a)/sum_b p_b exp(h_b). Write osc(h)=max h_a-min h_a. For a terminal class C_j put d_j=|C_j|-1 when its reader is nonconstant and d_j=0 otherwise. Let beta_j(p) be the original probability of reaching C_j.

Let rho_U(v;p) be the probability of entering U for the first time at v, and let L_U(v;p) be the expected number of non-self jumps before exiting U when starting at v. Both are defined for the original kernel (conditional on entry), the exit jump is counted once, and L_U is finite at a fixed positive p. The condensation graph of transient SCCs is a DAG; each SCC is entered at most once.

**Theorem.** For the initial-state Cesaro binary reader R,

    D_KL(Bern(R(p)) || Bern(R(q))) <= osc(h)^2/8 * M_SCC(p),
    M_SCC(p) = sum_U sum_{v in U} rho_U(v;p) min(L_U(v;p), |U|^2)
                + sum_j beta_j(p) d_j^2.                         (1)

Proof: generate a marked random path on the condensation graph, starting at the fixed initial state. At an entry into U, choose deterministically, using p and v, which of two exact ways to reveal the exit to use. The choice is fixed for the comparison with q.

(i) Reveal the sequence of non-self destinations and their generating symbols up to the exit. At each internal vertex x the marked next-jump law is lambda_x(a,z)=p_a K_a(x,z)/sum_b p_b(1-K_b(x,x)), z != x. Under q it is the exponential tilt by h_a; its log-moment KL cost is log E exp(h_a)-E h_a <=osc(h)^2/8 by the bounded-variable log-partition second derivative (variance <=osc(h)^2/4). The stopped likelihood is integrable since its terms have absolute value <=osc(h), and the expected jump count at p is finite. Thus conditional KL is <=L_U(v;p) osc(h)^2/8.

(ii) Draw one local exit forest. Conditional on its edges, independently mark each edge by a with probability p_a K_a(e)/P_e(p). The resulting finite marked law is proportional to the product of p_a K_a(e). Every forest has exactly |U| edges, so under q the normalization factor from sum p exp(h) cancels; the exponential tilt is the sum of h_a over its |U| marked edges. Its range has length at most |U| osc(h). The same variance inequality gives conditional KL <=|U|^2 osc(h)^2/8. The exit-law identity proves that projecting to its selected exit yields precisely the original exit distribution from v.

Choose the smaller bound at each (U,v). Both representations have common support under p and q. Once the exit vertex is read, continue from that actual vertex. The entry distributions and terminal hitting probabilities are therefore exactly those of the original chain under each law, irrespective of how an earlier exit was revealed. There can be only finitely many block visits. Conditional on reaching a mixed closed class C_j, reveal one marked spanning tree rooted at a randomly selected state with its ordinary tree weight. Its law tilts by the sum of h_a over its d_j edges, giving KL <=d_j^2 osc(h)^2/8. If the class reader is constant no reveal is necessary. Its root readout has the stationary reader law in the selected class by the matrix-tree theorem; periodic classes need only their Cesaro law. Consequently the final binary readout is Bern(R(p)) and Bern(R(q)) respectively. Apply the chain rule for the entire revelation experiment with weights under p (not q) and then data processing. This proves (1). QED.

No hidden independence across blocks is assumed, and there is no product over unvisited closed classes. The earlier global jump bound follows by always choosing (i); the forest route remains bounded when loops make the expected jump count enormous.

## 3. A state-only necessary structural condition

Define t=sum_U |U| and d=t+sum_j d_j as in the previous class-sensitive bound. Let b be the maximum of the transient SCC sizes and the mixed-class costs d_j; if there are no such blocks use b=0. Since the entry probability of any given transient component is at most one,

    M_SCC(p) <= sum_U |U|^2 + sum_j beta_j(p) d_j^2 <= b d.       (2)

The bound is uniform over the positive simplex and over transition probabilities, however small. If b=0 the reader is constant and cannot solve separated promises. The simpler all-transient forest cost would be t^2, whereas (2) depends on the maximum block cost, not the total number of transients squared. In particular the acyclic case with constant terminal readers has b=1, recovering the previous linear information budget.

Fix alpha in (0,1), epsilon>0, delta in (0,1/2) for CSP-0028 and n sufficiently large. Use the notation of the preceding supplement: N=n-1, natural entropy h_2^e(w)=-w ln w-(1-w)ln(1-w), w solves h_2^e(w)+w ln N=alpha ln n on the increasing branch, E=epsilon ln 2, B=N exp(-E/w), and J_delta=(1-2delta)ln((1-delta)/delta)>0. The previously proved sparse domination and entropy argument gives d>=B and positive witnesses with tail-support precursor k=min(d,N), reader at least 1-delta and arbitrarily small positive floor. Apply (1)–(2) with the head tilt h_a=tau 1_{a=i}. For tau<tau_*=sqrt(8 J_delta/(b d)), the reader cannot fall to delta. As in the preceding supplement, choose a sufficiently small floor for each fixed tau so that a strict alternative would contradict this fact. Passing to the scalar limit tau↑tau_* gives the finite necessary inequality

    h_2^e(v_*)+v_* ln min(d,N) >= h_2^e(w)+w ln B,
    v_* = w/[w+(1-w) exp(tau_*)].                              (3)

This uses the original exact null entropy through the attributed sparse-domination witness, not a continuity transfer from rational exact-level laws.

**Corollary (block-sensitive additive bound).** For any sequence of correct testers, with b_n>=1,

    liminf_n (d_n-B_n)/(sqrt(n/b_n) ln n)
        >= (1-alpha) sqrt(8 J_delta exp(-E/alpha)).             (4)

Proof: it suffices to consider subsequences with bounded ratio on the left. Because b_n>=1, their d_n-B_n=O(sqrt(n)ln n)=o(n), hence d_n/B_n→1 and d_n/n→b_0=exp(-E/alpha)>0. Also w→alpha, tau_*=O(1/sqrt(b_n n))→0. Replacing min(d,N) by d only weakens (3). Write Δ=w-v_*=w(1-w)tau_*+O(tau_*^2). Taylor expansion at w, uniformly bounded away from 0 and 1, gives

    w ln(d/B) >= Δ(ln d+(h_2^e)'(w)) + O(Δ^2).

Multiplication by B/w yields d-B >= B(1-w)tau_* ln d + o(sqrt(n/b_n)ln n); the quadratic error in ln(d/B) is O((d-B)^2/B)=O(ln^2 n/b_n), which is o(sqrt(n/b_n)ln n) since b_n n→infinity. Divide by the stated normalization, use d/n→b_0 and ln d/ln n→1. The right-hand limit is (1-alpha)sqrt(8 J_delta b_0), proving (4). QED.

In particular, if d_n=B_n+O(ln n), then b_n=Omega(n). Thus even permitting arbitrarily long ordinary trajectories and arbitrarily small positive transition probabilities, a near-minimal correct tester must contain a linearly large transient SCC or a linearly large mixed terminal class. The earlier expected-jump obstruction only forced long paths or a large mixed class; the componentwise forest route rules out explaining that long work with many small recurrent-in-the-transient-block traps alone. This is a structural necessity, not a universal leading-constant improvement for arbitrary machines.

## 4. Further coefficient budget for disjoint groups

The same exact revelation admits a useful finite common-reference bound. Partition the input symbols into disjoint nonempty groups G_l and tilt just G_l by tau, calling the law q^(l). Fix at (U,v) either the path or the forest revelation, once for all groups. Define phi(x)=exp(x)-1-x. For a single marked next-jump label and a group of reference probability a_l, its KL cost is at most a_l phi(tau) by ln(1+x)<=x. Summing over groups removes a_l. For a marked forest with m edges, let X_l be the number of labels in G_l. The chord of exp(tau x) on [0,m] gives E exp(tau X_l)<=1+(E X_l/m)(exp(tau m)-1), so its KL cost is <=(E X_l/m)phi(tau m). Since sum_l X_l=m, the summed cost is <=phi(tau m). The same proof applies to a selected mixed terminal tree. The chain rule and data processing give

    sum_l D_KL(Bern(R(p)) || Bern(R(q^(l))))
      <= sum_U sum_v rho_U(v;p) min{L_U(v;p) phi(tau), phi(tau |U|)}
          + sum_j beta_j(p) phi(tau d_j).                       (5)

Choose the minimizing revelation at the reference for the given common tau before comparing any group. Formula (5) holds for either sign of tau, with the usual zero-cost constant-class convention. It constrains simultaneous reader sensitivity at a common reference. Distinct sparse dominating witnesses for different head symbols need not coincide, so summing their inequalities as though they shared p would be invalid; (5) does not give a new universal n^3 jump lower bound.

## 5. Adversarial checks, limitations, and verification scope

A two-transient-state SCC alternating until a rare exit can have L_U(v;p) arbitrarily large, while the local forest reveals exactly two edges; (1) remains bounded by four times osc(h)^2/8. This falsifies any replacement of the true expected jump count by |U| without a forest argument. In a DAG each SCC is a singleton, and the next non-self jump is already its exit; both proofs agree. If the initial state is terminal, no transient component is visited. If a reader is constant on every reachable closed class, their costs are zero; variation can still occur through class absorption. If all readers are the same constant, the entire divergence is zero. When q changes support by taking an infinite tilt, the argument does not assert common marked support; all inequalities here use finite tilts. The factor rho must be taken at p and the reveal choice fixed in both experiments. The matrix-tree identity charges forest vertices, not a computational implementation of the tree distribution.

Formal dependency chain: fixed reachable graph -> condensation DAG -> local exit forest bijection and stationary balance -> exact marked laws -> integrable conditional KL -> data processing -> sparse entropy witness -> asymptotic expansion. This proof relies on the classical finite directed matrix-tree theorem, previously used in the attributed work. The local componentwise revelation and hybrid min bound are new written deductions here; no exhaustive novelty claim, no kernel run, no mathematical compute, and no certified resolution. Request fresh conflict-declared review of the exact source, especially the local forest bijection, conditional chain rule and uniformity of (4).

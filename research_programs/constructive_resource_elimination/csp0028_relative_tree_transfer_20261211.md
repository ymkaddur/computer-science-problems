# Relative tree certificates for the real finite-state entropy lower bound

**Status:** working mathematical proof, not an end-to-end Lean theorem or a certified resolution. Source supplement; PDF pending. 2026-12-11.

## 1. Claim and scope

Consider the original ordinary-time model of Berg, Ordentlich and Shayevitz [BOS], Section VII: a fixed initial state, finite state set, arbitrary real nonnegative stochastic symbol matrices \(K_i\), and fixed reader \(g\in[0,1]^s\). After \(t\) independent symbols with law \(p\), the state row is \(\xi P(p)^t\), where \(P(p)=\sum_i p_i K_i\). For \(0<\alpha<1\), \(\varepsilon>0\), \(0\le\delta<1/2\), require
\[
\limsup_t \Pr_{p^0}(\text{reject})\le\delta,\quad H(p^0)=\alpha\log_2 n,
\qquad
\limsup_t \Pr_{p^1}(\text{accept})\le\delta,\quad H(p^1)\le\alpha\log_2 n-\varepsilon
\]
for each law in the respective promise, not uniformly in time. Here \(g\) is the accept probability, including the case of a deterministic reader. Entropy is in bits.

Let \(N=n-1\), and \(w\in(0,N/(N+1))\) be the unique root of \(h_2(w)+w\log_2 N=\alpha\log_2 n\). Put \(B=N2^{-\varepsilon/w}\). The reference law is \(p^0=(1-w,w/N,\ldots,w/N)\). Restrict to states reachable from \(\xi\) in the full-support graph. Write \(s\) for their number, \(T\) for the transient set of that graph, and \(C_j\) for its closed communicating classes. Set
\[
d=|T|+\sum_{j:g|_{C_j}\ {\rm nonconstant}}(|C_j|-1).
\]
We prove \(d+1\ge B\); if \(T\ne\varnothing\), we prove \(d\ge B\). In particular \(s\ge B\). For fixed \(\alpha,\varepsilon,\delta\), \(w\to\alpha\), since \(h_2(w)\le1\); this yields \(\Omega(n)\) states.

The root assertion is exact: the continuous function \(f(x)=h_2(x)+x\log_2 N\), with the endpoint entropy convention \(0\log 0=0\), has \(f(0)=0\), \(f(N/(N+1))=\log_2 n\), and derivative \(\log_2(N(1-x)/x)>0\) in between. The intermediate value theorem and strict monotonicity give existence and uniqueness on that interval, including \(N=1\). This scalar argument is retained explicitly; no rational root is presumed.

The bound and class-sensitive form are inherited from the earlier finite-packet and rational-proxy route [P]. The new result is a real-to-rational transfer with **relative transition precision proportional to \((1-2\delta)/s\)**, uniformly over input laws and an auxiliary reset parameter. It does not need the previous absolute approximation precision depending on the exponentially small positive path floor. No actual real stationary-distribution solver, convergence of powers, infinite series, or interchange of limits is required. The reset is an analytical certificate, not a modification of the tested machine or an additional observation.

The earlier directed-tree and harmonic--Poisson composition [HT] is a written real lower proof. The separate discounted reader optimization [SR] proves a stronger universal integer bound \(s\ge1+\lceil B\rceil\) when the alternative is nonempty, by sparse maximization and a joint limit. The present class-sensitive certificate may be more informative for a particular carrier with constant-reader classes; it is not claimed to improve the universal bound in [SR]. Its distinct advantage is the relative precision and finite two-law transfer without a joint real limit. Priority of the perturbation inequality itself has not been assessed.

## 2. Finite relative tree comparison

Let \(P,\widehat P\) be stochastic matrices on a finite reachable carrier with common initial row \(\xi\). Assume \(0<e<1\) and, entry by entry,
\[
(1-e)P_{uv}\le\widehat P_{uv}\le(1+e)P_{uv}.
\tag{1}
\]
They have identical support, hence the same reachable carrier. For \(0<z<1\), define
\(R=(1-z)P+z\mathbf 1\xi\) and \(\widehat R=(1-z)\widehat P+z\mathbf 1\xi\).
The reset terms preserve (1). Both reset chains are irreducible on the reachable carrier: from any state a reset reaches the support of \(\xi\), and a suitable positive path from that support reaches any given state.

For each vertex \(v\), sum the weights of directed spanning trees oriented toward \(v\):
\(\tau_v=\sum_{A\to v}\prod_{ij\in A}R_{ij}\).
At least one such tree has positive weight (choose an outgoing edge decreasing shortest-path distance to \(v\)); for one state use the empty product. The normalized row \(\pi_v=\tau_v/\sum_u\tau_u\) is stationary. For completeness, the classical tree identity [MT] follows from a weight-preserving bijection. A tree rooted at \(u\ne v\) plus the marked edge \(u\to v\) creates one directed cycle. Delete the edge out of \(v\), retaining it as the new marked edge; this gives a tree rooted at \(v\) plus a marked edge \(v\to w\), \(w\ne v\). The inverse adds that edge and deletes the edge of the cycle entering \(v\). Thus
\(\sum_{u\ne v}\tau_u R_{uv}=\tau_v\sum_{w\ne v} R_{vw}\).
Adding the diagonal terms establishes stationarity. No uniqueness theorem or analytical limit is used.

Each tree has \(m=s-1\) edges. Equation (1) therefore gives
\[
(1-e)^m\tau_v\le\widehat\tau_v\le(1+e)^m\tau_v .
\]
After normalizing, the ratio \(\widehat\pi_v/\pi_v\) lies between the reciprocal and the value of \(A=((1+e)/(1-e))^m\). If \(u=me\le1/8\), then \((1-e)^m\ge1-u\) by Bernoulli's inequality. For \(m>0\), the binomial expansion and \(\binom mj\le m^j\) give \((1+e)^m\le1/(1-u)\); for \(m=0\) the claim is exact. Consequently
\[
A\le(1-u)^{-2}\le1+3u
\]
because \((2-u)/(1-u)^2\le128/49<3\) for \(0\le u\le1/8\). The reciprocal bound implies \(|\widehat\pi_v-\pi_v|\le3u\pi_v\). For any common reader \(0\le g\le1\),
\[
|\pi g-\widehat\pi g|\le3(s-1)e.
\tag{2}
\]
This holds for every reset parameter \(z\), with no dependence on the smallest positive transition. In particular it holds for reducible and periodic original chains. The formula is a finite polynomial certificate in the reset entries, not a claim that arbitrary unencoded real entries are computable.

## 3. Rational proxy and the exact entropy promise

Assume towards contradiction \(d+1<B\), or \(T\ne\varnothing\) and \(d<B\). Define \(\gamma=(1-2\delta)/2>0\), and choose positive rational \(e\le\gamma/(64\max(1,s-1))\), before forming any sparse law. Approximate each positive symbol row by a normalized rational row with its exact zero pattern and relative entry errors at most \(\theta=e/3\). This is possible by density: round all but a largest positive entry down to a common denominator \(D\), assign the residual to that entry, and choose \(D\) sufficiently large that the absolute errors (at most \(s/D\)) are bounded by \(\theta\) times each positive entry. Approximate \(w\) by a rational \(\widehat w\in(0,1)\) with relative error at most \(\theta\) on both \(w\) and \(1-w\). The reader is unchanged if rational, as in the original deterministic model. For a general real reader, one can additionally approximate \(g\) uniformly by a rational reader preserving equality classes, with error at most \(\gamma/64\); the extra two reader errors in the comparison below are then at most \(\gamma/32\).

For every tail distribution \(q\), use
\[
p(q)=(1-w,wq),\qquad \widehat p(q)=(1-\widehat w,\widehat w q).
\]
Termwise comparison of nonnegative products implies (1) for the actual and proxy mixtures. Indeed \((1-\theta)^2\ge1-e\) and \((1+\theta)^2\le1+e\). This is uniform in \(q\), including zero tail masses, and needs neither the floor from the later entropy smoothing nor a reference-law mixing time. Only the proxy reference \(q=(1/N,\ldots,1/N)\) is rationalized. The actual null retains the exact real entropy equality.

Here are the packet details, to specify the actual hypotheses rather than assume a reader oracle. At the full-support rational reference, let \(a\) be the rational harmonic column equal on each closed class to its stationary reader value. On \(T\) solve its killed linear system. Each closed class has a rational stationary row \(\sigma_j\), obtained by the finite tree identity above or the positive-pivot solver of [P]; the killed transient system is invertible by the positive path to a closed class. In particular its inverse is nonnegative: a negative minimum of a solution \(x-Qx\ge0\), with \(Q\) substochastic, must propagate along every positive edge until a deficient row gives a contradiction. The same argument for both signs proves injectivity; finite square elimination gives existence. All these operations are rational.

For each tail symbol use the \(d\) coordinates consisting of \((\widehat K_i a)_v\) for \(v\in T\), and \((\sigma_j\widehat K_i)_v\) on the nonconstant-reader classes with one coordinate per class omitted. For the latter, the omitted coordinate follows by normalization and closure of the class. Linear dependence of augmented columns (coordinates together with a leading 1) gives a rational null direction whenever a convex representation has more than \(d+1\) positive entries. Orient the direction and move to its first simplex boundary; iteration gives a rational tail \(q_*\) with at most \(d+1\) nonzero entries and exactly the same reference features. If \(T\ne\varnothing\) and the representation still has \(d+1\) positive entries, either another affine null direction exists, or the feature map from the zero-sum tangent space on this support onto \(\mathbb Q^d\) is invertible. In the latter case choose the rational direction whose feature increment is \(+1\) at one transient coordinate and zero elsewhere. Move to the first boundary, retaining all stationary coordinates and increasing one transient feature; the support now has at most \(d\) entries. This establishes the class-sensitive improvement without assuming a generic rank.

Let \(k\) be the resulting support size bound (\(d+1\) or \(d\)); the contradiction assumption implies \(1\le k<B\le N\). For \(N=1\) these assumptions are impossible, since \(B<1\). Choose rational \(0<\lambda<1\) sufficiently small and set \(q=(1-\lambda)q_*+\lambda q_{\rm unif}\). The entropy bound by the chain rule for a binary mixture is
\[
H(q)\le h_2(\lambda)+(1-\lambda)\log_2 k+\lambda\log_2 N.
\]
At \(\lambda=0\), the right-hand side gives entropy deficit \(w\log_2(N/k)>\varepsilon\), so continuity at zero supplies a positive rational \(\lambda\) for which \(H(p(q))<\alpha\log_2 n-\varepsilon\). This uses only scalar entropy continuity; it does not approximate the real null. Full support guarantees the same class decomposition of the proxy for both laws. Retained stationary coordinates give the same class reader values on all nonconstant-reader classes; constant-reader classes need no stationary constraint. The transient features ensure \(\widehat P_1 a\ge a\) on \(T\), with equality in the exact fibre case. Thus the rational harmonic column \(a_1\) for the new proxy has \(a_1-a=(I-\widehat Q_1)^{-1}(\widehat P_1a-a)|_T\ge0\) on \(T\), and zero difference on closed classes. Writing \(a_0=a\), we have \(\Pi_1=\xi a_1\ge\Pi_0=\xi a_0\).

For each proxy there exists a rational \(h_j\) with
\[
(I-\widehat P_j)h_j=g-a_j.
\tag{3}
\]
On each closed class, the kernel of \(I-\widehat P_j\) consists of constants (maximum propagates along the strongly connected graph). The left stationary row has dimension-one nullspace by rank; its dot product with \(g-a_j\) vanishes, giving solvability. Ground one state in each class and solve the finite rational system; on \(T\) use the killed system with those boundary values. This provides a concrete rational packet, not an abstract interface taken as instantiated. A real-valued reader uses its rational proxy throughout this paragraph.

## 4. Decisive real-to-rational contradiction at a finite prefix

For each proxy reset chain, stationarity of its tree row \(\widehat\pi_j\) and harmonicity of \(a_j\) give \(\widehat\pi_j a_j=\xi a_j\). By (3),
\[
|\widehat\pi_j g-\Pi_j|
= |z(\xi-\widehat\pi_j\widehat P_j)h_j|
\le z\operatorname{osc}(h_j).
\tag{4}
\]
This follows because the two rows in parentheses are probability distributions. It is exact for every \(z\), not an assertion about a reset limit.

For the actual promised laws, write \(r_t^j=\xi P_j^t g\), using the actual reader. The two pointwise limsup conditions give a common finite time \(L\) after which \(r_t^0-r_t^1\ge\gamma\). For every integer \(H\ge L\), iterate the actual reset stationarity identity a finite number of times:
\[
\pi_j g=z\sum_{t=0}^{H-1}(1-z)^t r_t^j+(1-z)^H\pi_j P_j^H g .
\tag{5}
\]
Subtracting these two identities and using the range \([0,1]\) of the reader yields
\[
\pi_0g-\pi_1g\ge\gamma-(1+\gamma)\{1-(1-z)^L+(1-z)^H\}.
\tag{6}
\]
The two residuals in braces are the exact mass of the early prefix and the exact mass of the unfinished remainder. There is no invocation of infinite path measures or a stationary approximation of a pointwise trajectory.

Choose a positive rational \(z<1\) with \(z(L+1)\le\gamma/16\) and
\(z[\operatorname{osc}(h_0)+\operatorname{osc}(h_1)]\le\gamma/8\). Then \(1-(1-z)^L\le zL\le\gamma/16\). Choose finite \(H\ge L\) so \((1-z)^H\le\gamma/16\); the inequality \((1-z)^H\le1/(1+Hz)\) and the Archimedean property suffice. Since \(\gamma\le1\), (6) gives \(\pi_0g-\pi_1g\ge3\gamma/4\).

Conversely, using (2) twice, (4), and \(\Pi_0-\Pi_1\le0\), we obtain
\[
\pi_0g-\pi_1g\le6(s-1)e+
z[\operatorname{osc}(h_0)+\operatorname{osc}(h_1)]
\le 6\gamma/64+\gamma/8<3\gamma/4 .
\]
For a real reader the additional \(\gamma/32\) still leaves strict separation. Contradiction. Hence the state lower bounds in Section 1 hold for the real ordinary-time model. The real tree row is used as a finite algebraic existence certificate; all harmonic/Poisson solutions are formed only for rational proxy data.

## 5. Consequence for CSP-0008 and limits of the composition

An estimator with absolute error at most \(\eta>0\) outside pointwise limiting risk \(\delta\) induces a threshold tester: choose \(\alpha=1/2,\varepsilon=3\eta\), and threshold at \(\alpha\log_2 n-\varepsilon/2\). The success regions are disjoint, since \(\varepsilon>2\eta\), and no state is added. Therefore the same \(\Omega(n)\) bound holds for CSP-0008 at fixed accuracy and risk. Conversely, an entropy estimator with \(\eta=\varepsilon/3\) yields the intermediate-entropy tester. The previous killed-clock upper construction [P] supplies the separate written upper bound \(O(n\log^2(1/\delta))\) states and sufficient \(O(n\log(1/\delta))\) samples at fixed accuracy, for \(0<\delta<1/2\). This supplement reuses, rather than recertifies, that construction. At zero error only the lower argument here is claimed. No tight joint dependence on all parameters is asserted.

## 6. Failure cases, exact regressions, and cost

* Uniform **absolute** comparison without a positive transition floor is false even with fixed support. For two states with rates \((a,a)\) versus \((2a,a)\), \(0<a<1/2\), the limiting accept values for reader \((0,1)\) are \(1/2\) and \(2/3\); the maximum entry difference is \(a\to0\). Changing the support is even worse (identity versus a positive one-way transition to an absorbing state). These are the reason for (1), not hidden restrictions on the original real automaton: every finite positive entry can be approximated relatively.
* With initial state 0, \(P_{01}=1/4,\widehat P_{01}=9/32\), state 1 absorbing, \(g=(0,1)\), and \(z=1/3\), the reset accept values are \(1/3\) and \(9/25\). They differ by exactly \(2/75\); all entries satisfy (1) at \(e=1/8\), and (2) holds. This checks an originally reducible graph. If the original chain alternates deterministically, its reader oscillates forever but the reset value is \((1-z)/(2-z)\); (5) remains valid. For one state (2) is exact.
* The proof only asks for relative transition error \(O((1-2\delta)/s)\); it does not make the representation of arbitrarily small entries free. For a positive symbol-entry minimum \(\kappa\), a common denominator of order \(s/(\theta\kappa)\) suffices for rounding the matrices; the binary length is \(O(\log s+\log(1/\theta)+\log(1/\kappa))\). Approximating \(w\) likewise depends on its distance to the endpoints. There is no factor \(\kappa^{-s}\) in the requested relative precision, nor dependence on the sparse-law smoothing parameter \(\lambda\). This is a precision improvement, not a claim of a polynomial-time algorithm for unencoded arbitrary real inputs.
* Dense rational graph/mixture and feature formation use \(O(ns^2)\) arithmetic/inspection operations, the rational linear solves \(O(s^3)\), and repeated support elimination a conservative \(O(s^2N^2)\) arithmetic operations when \(d\le s\). Rational bit growth is not bounded by those arithmetic counts. Literal tree enumeration is potentially exponential (\(\le s^{s-1}\) candidate choices of outgoing edges per root); it is used for a finite proof of comparison, not for online computation or a polynomial certificate-generation claim. The auxiliary \(z,H\) may depend on the unknown law-specific cutoffs and proxy potential; no uniform finite-time risk bound for arbitrary machines follows.
* Verification: the tree identity, comparison, and finite prefix contradiction are written proofs and exact hand regressions. The prior rational elimination/reader declarations are reused; this note adds no new kernel-checked declarations. No local mathematical executable or PDF build was run. In particular, real tree comparison, the entropy root/continuity, and the final finite-prefix integration are not checked in Lean here. Independent review and exact formal integration remain necessary.

## References

* [BOS] T. Berg, O. Ordentlich, O. Shayevitz, *Memory complexity of estimating entropy and mutual information*, arXiv:2406.06312v3, Section VII, https://arxiv.org/abs/2406.06312v3.
* [MT] D. Aldous and J. Fill, *Reversible Markov Chains and Random Walks on Graphs*, Section 9.2, Theorem 9.10 (Markov chain tree theorem), https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch9.S2.html.
* [HT] *End-to-end harmonic--tree proof and the sharp affine-feature boundary for CSP-0028*, working proof, exact revision 85529fd9239bc3c919508c14c341bf6a4a220c09, [source](https://github.com/ymkaddur/computer-science-problems/blob/85529fd9239bc3c919508c14c341bf6a4a220c09/research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md).
* [SR] *Sparse reader domination without a full affine packet*, working proof, exact revision 85529fd9239bc3c919508c14c341bf6a4a220c09, Sections 2--4, [source](https://github.com/ymkaddur/computer-science-problems/blob/85529fd9239bc3c919508c14c341bf6a4a220c09/research_programs/constructive_resource_elimination/csp0028_sparse_reader_optimization.md).
* [P] *Rational proxy certificates and a bounded-bias ordinary clock*, preceding working manuscript, exact revision 0cdb890ad72d4900fb2e1c3805e1f700966316af, https://github.com/ymkaddur/computer-science-problems/blob/0cdb890ad72d4900fb2e1c3805e1f700966316af/research_programs/constructive_resource_elimination/csp0028_rational_proxy_and_killed_clock_20261211.md. Its prior packet, entropy separation, rational formation and upper-clock construction are credited; the present contribution is the relative precision and finite reset transfer route. The classical tree formula itself is not a new theorem.

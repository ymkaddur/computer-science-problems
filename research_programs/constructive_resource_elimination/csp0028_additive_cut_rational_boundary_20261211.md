# Additive cut expansion and rational boundary reduction for real finite-memory testing

**Working proof, 11 December 2026.** Continuation of the [finite cut certificate](https://github.com/ymkaddur/computer-science-problems/blob/9f5353543d722bdf5900278d7267ad3e5390fce8/research_programs/constructive_resource_elimination/csp0028_finite_cut_closure_20261211.md) and [algebraic boundary construction](https://github.com/ymkaddur/computer-science-problems/blob/d4beb02f25e6b19f5284e56dceee8502c1e74d59/research_programs/constructive_resource_elimination/sparse_reader_algebraic_boundary_and_functional_lower_bounds_20261211.md). It preserves the exact real ordinary-time model of Berg--Ordentlich--Shayevitz. The new route uses additive finite cut expansion, a rational bisection and a final linear pivot. It removes sorting, algebraic root isolation, global maximization, and the finite grid of alternative laws from the principal lower proof. In the irreducible case even the auxiliary reset and Poisson certificate are unnecessary. No new kernel receipt, independent review or priority certification is claimed.

## 1. Finite additive cut expansion

Let \(P,Q\) be stochastic matrices on a finite set \(V\) of size \(s\ge2\). Suppose \(Q\) has a positive stationary probability row \(\sigma\) and its graph is irreducible. Let \(b\) be any probability row, not necessarily positive or stationary. Suppose for all off-diagonal entries
\[
  \ell Q_{ij}\le P_{ij}\le uQ_{ij},\qquad 0<\ell\le u.
\]
Write \(F(C)=\sum_{i\in C,j\notin C}\sigma_i Q_{ij}\). For every nonempty proper cut \(C\), \(F(C)>0\); a path from inside to outside crosses a positive edge. Set \(f=\min\{\sigma_iQ_{ij}:i\ne j,\ Q_{ij}>0\}>0\), so \(F(C)\ge f\). Suppose the one-sided cut defect satisfies
\[
  (bP-b)(C)\le\rho\quad(C\subseteq V),\qquad \rho\ge0.
\]
For a scalar \(\tau>0\) assume
\[
  (s-1)\tau\le1,\qquad
  \ell\tau>2(u-\ell)+\rho/f.                 \tag{1}
\]
Then the following *coordinatewise* and bounded-reader inequalities hold:
\[
 b_i\le [1+(s-1)\tau]\sigma_i\quad(i\in V),
 \qquad |bg-\sigma g|\le(s-1)\tau
 \quad(0\le g_i\le1).                       \tag{2}
\]
For \(s=1\) two probability rows coincide without any flow condition.

**Proof.** For \(j=0,\ldots,s-1\) use the threshold \(x_j=1+j\tau\) and the set
\(C_j=\{i:b_i\le x_j\sigma_i\}\). The initial set is nonempty: otherwise summing \(b_i>\sigma_i\) would contradict normalization. The sets are nested, since \(\sigma_i\ge0\). If \(C_j\) is nonempty proper and \(C_{j+1}=C_j\), every outside coordinate satisfies \(b_i>x_{j+1}\sigma_i\). Sum over the cut, using only row sums and the stationary balance of the reference:
\[
 (bP-b)(C_j)=\Phi_{b,P}(C_j^c,C_j)-\Phi_{b,P}(C_j,C_j^c).
\]
Here \(\Phi_{b,P}(A,B)=\sum_{i\in A,j\in B}b_iP_{ij}\). The reference incoming and outgoing flows are equal to \(F(C_j)\). The actual incoming flow is at least \(\ell x_{j+1} F(C_j)\); the actual outgoing flow is at most \(u x_j F(C_j)\). Thus
\[
 \rho\ge [\ell\tau-(u-\ell)x_j]F(C_j)
 \ge [\ell\tau-2(u-\ell)] f>\rho,
\]
because \(x_j\le2\). This contradiction proves that each step adds a state unless the entire carrier has already been covered. Starting with at least one state and using at most \(s-1\) steps covers \(V\), proving the coordinate bound. Pairing it with a nonnegative reader gives \(bg-\sigma g\le(s-1)\tau\,\sigma g\le(s-1)\tau\). Pairing it with \(1-g\) and using both probability normalizations proves the opposite inequality. No coordinate ratios, sorted permutation, logarithms, powers of comparison constants, or choice of a minimum ratio appear. Only positivity of finite cut flow and elementary cardinal growth are needed. \(\square\)

The previously derived multiplicative comparison has better constants in some regimes; (2) is not advertised as a sharper universal total variation bound. Its advantage is the simpler proof dependency and an adjustable finite margin. In particular, if
\[
 (1-e)P\le Q\le(1+e)P,\quad 0<e\le\tau/16,\quad
 0<\tau\le 1/s,\quad \rho\le\ell\tau f/4,
 \quad \ell=(1+e)^{-1},\ u=(1-e)^{-1},
\]
then (1) holds: \(2(u-\ell)/\ell=4e/(1-e)\le6e\le3\tau/8\). Thus the relative precision remains proportional to the desired reader margin divided by the state count. There is no lower positive-entry scale in this precision requirement.

Two finite rows provide the required defect without convergence. First, for the actual ordinary law \(\mu_t=\xi P^t\) and integers \(L\ge0,H\ge1\),
\[
 b=H^{-1}\sum_{t=L}^{L+H-1}\mu_t,\qquad
 bP-b=(\mu_{L+H}-\mu_L)/H .
\tag{3}
\]
The cut defect is at most \(1/H\) in absolute value. Second, for \(0<z<1,\ c=1-z\), use \(R=cP+z\mathbf1\xi\) and \(b_H=z\sum_{t<H}c^t\mu_t+c^H\mu_H\). Direct finite cancellation gives
\[
 b_HR-b_H=c^{H+1}(\mu_{H+1}-\mu_H).           \tag{4}
\]
The cut defect is at most \(c^{H+1}\). The coefficients of each row sum to one. The second construction is analytical, not a change to the tested automaton. Choosing \(H\) large enough for a prescribed defect is finite: \(c^{H+1}\le(1+(H+1)z)^{-1}\) follows from the integer Bernoulli inequality applied to \(1/c\). For (3) simply choose the required integer \(H\). There is no uniform sample-complexity claim about the original arbitrary machine.

## 2. Rational boundary reduction, without a polynomial-root oracle

Let \(M_i\), \(1\le i\le N\), be rational stochastic matrices with the same irreducible positive-entry graph, on \(s\ge2\) states. Let \(q^0\) be a rational probability vector and \(M(q)=\sum_i q_i M_i\). Its rational stationary reference row \(\sigma^0\) exists and is positive by the earlier finite grounded solver: choose an anchor, solve on its killed complement, use normalization and the omitted mass equation. Irreducibility propagates positivity to every state. For any rational nonzero row \(v\) with \(v\mathbf1=0\) and any rational \(0<\zeta\le1\), there is a rational \(q'\) of support at most \(\min(N,s-1)\), and a rational \(t\ge0\), such that
\[
 \left|\sigma(q')g-(\sigma^0+t v)g\right|\le\zeta
 \quad\text{for every }g\in[0,1]^s,          \tag{5}
\]
where \(\sigma^0+t v\) is a nonnegative normalized row and \(\sigma(q')\) is the actual rational stationary row of \(M(q')\). In particular choose \(v=e_j-e_i\) with \(g_j\ge g_i\), to obtain \(\sigma(q')g\ge\sigma^0g-\zeta\). With several rational observations \(G\) and \(\operatorname{rank}[\mathbf1,G]<s\), choose \(v\) in the joint annihilator: the same mixture preserves every normalized bounded column of \(G\) up to \(\zeta\). The algebraic predecessor proves an exact version; the present rational approximation is sufficient for a risk margin and has a substantially simpler formation procedure.

**Initial linear support reduction.** Put \(y_i(t)=(\sigma^0+t v)(M_i-I)\), a zero-sum row. With \(\sigma^0\) fixed, preserve \(\sum q_i y_i(0)=0,\ \sum q_i=1\), deleting positive weights along a rational dependence of the augmented columns consisting of \(1\) and the first \(s-1\) entries of \(y_i(0)\). A nonzero dependence has both signs, and movement to the first zero retains all equations. If at most \(s-1\) remain, return the exact witness with \(t=0\). Otherwise the surviving set \(J\) has size \(s\) and its augmented columns are independent; if not, do another deletion. The \(s\times s\) rational matrix \(A(t)\) on these columns has first row ones and all other rows affine in \(t\). Put \(c_0=(1,0,\ldots,0)^\top\).

Let
\[
 T=\min_{v_i<0}\frac{\sigma^0_i}{-v_i}>0 .
\]
Then \(\sigma(t)=\sigma^0+t v\) is a probability row on \([0,T]\) and at \(T\) has a zero coordinate. Call a rational parameter **good** when \(A(t)\) is invertible and \(A(t)^{-1}c_0\) has all weights strictly positive. If invertible with a nonnegative solution having a zero coordinate, we are done exactly. Call all other parameters **bad**, including singular ones; singularity need not imply infeasibility. Zero is good. \(T\) is bad: if it were invertible with a nonnegative solution, that mixture would have a stationary probability row with a zero coordinate, impossible under irreducibility. The same observation also excludes an exact feasible boundary at \(T\).

**Finite rational bracket.** Start \((a,b)=(0,T)\), with \(a\) good and \(b\) bad. Test the rational midpoint by exact elimination; either return an exact sparse witness, replace \(a\) by a good midpoint, or replace \(b\) by a bad midpoint. No monotonicity of feasibility is assumed. After \(K\) tests the bracket has length \(T2^{-K}\). Let \(q_a\) be its exact positive rational solution at \(a\), and evaluate its stationarity residual at \(b\):
\[
 r=\sigma(b)(M(q_a)-I)=(b-a)v(M(q_a)-I),\qquad
 \|r\|_1\le2(b-a)\|v\|_1\le4\,2^{-K}.        \tag{6}
\]
The last step uses \(T\|v\|_1=\|\sigma(T)-\sigma^0\|_1\le2\); contraction of signed rows under a stochastic matrix follows by the row triangle inequality. Here \(b\) is a parameter, not the row denoted \(b\) in Section 1.

**Final rational pivot.** If \(A(b)\) is singular, choose a nonzero rational kernel vector \(h\) and move \(q_a\) along it to the first simplex boundary. This preserves the entire residual (including its omitted last coordinate, by zero sum) and normalization. If \(A(b)\) is invertible, its unique solution \(q^\dagger=A(b)^{-1}c_0\) has a negative coordinate. On the segment from \(q_a\) to \(q^\dagger\), the first zero occurs at a rational \(\theta\in(0,1)\); take \(q'=q_a+\theta(q^\dagger-q_a)\). This row of weights is nonnegative, normalized, sparse, and its residual at \(\sigma(b)\) is \((1-\theta)r\). Thus in either case the absolute cut defect of \(\sigma(b)\) for \(M(q')\) is at most \(4\,2^{-K}\). No division by a determinant at a singular parameter occurs.

**From residual to the actual reader.** Define the rational positive number \(\beta\) as the minimum of all positive entries of the vertex matrices. Every positive transition of any mixture is at least \(\beta\) since their graphs coincide. For any stationary probability row of any mixture some coordinate is at least \(1/s\); along a positive simple path of length at most \(s-1\) stationarity gives each next mass at least \(\beta\) times the previous mass. Hence every stationary coordinate is at least \(\beta^{s-1}/s\) and the minimum positive off-diagonal stationary flow is at least \(f_0=\beta^s/s\). Choose rational \(\tau_b=\zeta/s>0\) and an integer \(K\) with \(4\,2^{-K}<\tau_b f_0\). Such an integer exists; the bound on \(K\) is \(O(s\log(1/\beta)+\log(s/\tau_b)+1)\). Apply (1)--(2) with the two matrices both \(M(q')\), reference \(\sigma(q')\), row \(\sigma(b)\), \(\ell=u=1\). This yields (5), with \(t=b\). The choice of precision concerns the *rational* boundary construction, not the relative approximation of the original real transition matrices.

**Formation and costs.** The initial reference solve costs \(O(s^3)\) exact arithmetic operations; forming all \(N\) feature rows costs \(O(Ns^2)\). Each support deletion can use at most \(s+1\) columns for a dependence, costing \(O(s^3)\), with at most \(N\) deletions. The final \(K\) square systems, including ranks and signs, and the final pivot cost \(O((K+1)s^3)\) operations. Formation of \(\beta\) reads at most \(Ns^2\) entries. All subsequent arithmetic is rational. For binary rational input there is also a polynomial bit-size implementation: clear denominators of the *fixed* initial feature matrix, choose integer null vectors by minors, with bit lengths bounded by the usual determinant bound \(O(s(B+\log s))\) for integer entries of bit length at most \(B\). If the weights have common denominator \(D\), a first-boundary step using such an integer null vector multiplies \(D\) by at most the absolute value of its selected nonzero coordinate. Thus after at most \(N\) deletions denominator bit growth is additive in \(N\) times the minor bound, not an uncontrolled iterated rational expansion. Stationary reference formation, affine coefficients and the square solves admit fraction-free Gaussian elimination; determinant/minor bounds give polynomial bit lengths in the cleared input size and \(K\). The bisection parameters have a common denominator dividing the denominator of \(T\) times \(2^K\); all final residual and witness coordinates have polynomial bit lengths by the same minor and pivot bounds. Since \(\log(1/\beta)\) is at most the binary size of a positive rational entry, the displayed construction is polynomial in explicit rational input length, including the encoding of \(v,\zeta\). This is not a polynomial acquisition algorithm for unencoded arbitrary real transition entries, nor an efficient numerical conditioning assertion. A candidate witness is checked by normalization, support, rational residual, and the positive-flow bound; no history of bisection or root isolation is required for verification.

## 3. Complete real lower transfer without a finite alternative grid

The model is exactly the original homogeneous randomized automaton: finite allocated state count \(S\), fixed deterministic start \(\xi\), real stochastic symbol rows, fixed reader \(g\) with values in \([0,1]\), one iid symbol per ordinary step. Suppose positive input laws \(p_i\), \(1\le i\le N\), on a finite alphabet define an affine family \(p(q)=\sum q_i p_i\). A rational reference coefficient vector \(q^0\) gives the *exact real* null law \(p(q^0)\). Every precursor of support at most \(k\ge1\) belongs to the alternative. The two promised risk classes are disjoint and nonempty. If the eventual pointwise limsup error on every promised law is at most \(\delta<1/2\), then
\[
                           S\ge k+2.          \tag{7}
\]
The positive vertex laws can have arbitrary real entries.

**Fix all witnesses before the time cutoff.** Assume \(s\le k+1\) on the reachable carrier, and put \(\gamma=(1-2\delta)/2>0\). A constant reader cannot meet the two nonempty risk promises, so \(s\ge2\) and \(g\) is nonconstant. In the original binary model \(g\) is rational; for a real randomized reader one may approximate its finitely many distinct values by distinct rationals preserving their equality classes, with uniform error at most \(\gamma/64\), and charge that error twice below. For clarity write the proof for the binary reader.

Let \(P_i\) be the actual real symbol mixtures at \(p_i\). Because the input vertex laws are strictly positive, every \(P_i\) has the same union graph, and its restriction to the reachable carrier is closed. Choose a rational \(0<\tau\le\gamma/(8s)\) and rational \(0<e\le\tau/16\). For each \(P_i\) choose a normalized rational proxy \(\widehat P_i\) with exactly the same zero entries and relative entry error at most \(e\). Existence is elementary: for each row round all but a largest positive coordinate down to multiples of \(1/D\) and assign the residual to that coordinate. For a finite positive-entry minimum \(\kappa\) one may take \(D>s/(e\kappa)\), increasing it if needed; the actual relative error in each entry is at most \(e\). This is finite rational density with charged input precision, not a computation on arbitrary real oracles. By nonnegative sums the comparison \((1-e)P(q)\le\widehat P(q)\le(1+e)P(q)\) holds simultaneously for all \(q\), even on boundary precursors. No null input law has been rounded.

Let \(T\) be the transient set of the union graph and let \(C_1,\ldots,C_c\) be its closed communicating classes, obtained by finite reachability and condensation into an acyclic directed graph. All transients reach a closed class. There are two cases.

*If the reachable graph is irreducible*, apply Section 2 to the rational proxy family with \(\zeta\le\gamma/8\). This fixes a rational \(q^1\) of support at most \(s-1\) with \(\sigma^1g\ge\sigma^0g-\zeta\) for the actual proxy stationary rows.

*Otherwise*, construct the rational grounded reader packet of the preceding D6 and finite cut proofs. Here are the needed formation and support details. On each closed class solve for its stationary row \(\sigma_j\) by grounding one anchor; accessible positive killing on its complement gives an invertible substochastic system with nonnegative inverse. Normalize the resulting row and obtain the omitted anchor equation by mass conservation. Propagate its positive anchor mass to all class coordinates. Define a harmonic column \(a_0\) with value \(\sigma_jg\) on each closed class and extend on \(T\) by the killed solve. This is formed at the rational reference. For every vertex matrix use the \(d\) feature coordinates
\[
 d=|T|+\sum_{j:g|_{C_j}\ {\rm nonconstant}}(|C_j|-1):
 \qquad (\widehat P_i a_0)_v\ (v\in T),
 \quad (\sigma_j\widehat P_i)_v\ (v\in C_j\setminus\{r_j\}).
\]
The latter features are only for nonconstant-reader classes; each row is extended by zero off its own class. A class with constant reader needs no stationary preservation. The omitted row coordinate is forced by total mass and class closure. Pivot in the augmented linear feature matrix to preserve the reference average and normalization with support at most \(d+1\), by the rational dependence argument above. If \(T\ne\varnothing\) and exactly \(d+1\) weights remain, a rank deficiency removes another. In the full-rank case, the zero-sum tangent map to the \(d\) feature coordinates is invertible. Choose the rational direction that increases one transient feature and leaves all others unchanged; move to the first boundary, retaining nonnegativity and all class features. The support is now at most \(d\). At the resulting rational mixture, the closed-class reader values are unchanged and \(\widehat P(q^1)a_0\ge a_0\) on \(T\). The new harmonic column \(a_1\) therefore satisfies \(a_1\ge a_0\) by the nonnegative inverse of the killed transient system. Indeed their difference on \(T\) solves \((I-Q_T)(a_1-a_0)=(\widehat P(q^1)a_0-a_0)|_T\) with zero class boundary. Thus \(\Pi_1=\xi a_1\ge\Pi_0=\xi a_0\). When \(T\ne\varnothing\), \(d\le s-c\le s-1\). When \(T=\varnothing\) in the reducible case there are at least two closed classes, and \(d+1\le s-c+1\le s-1\). With a deterministic start and a reachable carrier that latter case is actually unnecessary, but it is valid also for a fixed rational initial distribution. For each of the two proxy mixtures form \(h_j\) solving \((I-\widehat P(q^j))h_j=g-a_j\). Ground one anchor in each closed class and solve on the nonanchors, all of which reach an anchor. The anchor residual vanishes after pairing with the class stationary row (stationary term cancels, \(g-a_j\) has zero class mean, and the anchor mass is positive). This supplies the full equation. All such solves are rational applications of the existing finite positive-elimination theorem, not stationary or Poisson oracles. The feature argument also proves the class-sensitive bounds from the preceding manuscript without a new real-rank or analytic stationary problem.

In both cases the rational \(q^1\) is chosen before any risk cutoff, observation horizon or discount. Its support is at most \(s-1\le k\), so the **actual real** law \(p(q^1)\) belongs to the alternative. Apply the promised limsup inequalities at these two fixed laws. With slack \((1-2\delta)/4\), the definition of the pointwise limsup supplies one finite common cutoff \(L\) after which the actual null-minus-alternative acceptance gap is at least \(\gamma\). No uniformity over a moving family of laws is needed.

**Irreducible contradiction using only an ordinary window.** For the two actual matrices form the rows (3) after \(L\). The actual reader gap is at least \(\gamma\) on every observation in that window. Compare each row to the corresponding rational proxy stationary probability using Section 1 with \(\ell=(1+e)^{-1}, u=(1-e)^{-1}\), \(\rho=1/H\), and the already fixed \(\tau\). Both reference minimum flows are positive. Choose a finite integer \(H\) such that \(\rho\le\ell\tau f_j/4\) for both. Then the actual gap is at most \(2(s-1)\tau+\zeta\le3\gamma/8\), contradiction. No reset, Poisson equation, stationary distribution of a real matrix, or Markov limit is needed in this case.

**Reducible contradiction using rational reset certificates.** Choose rational \(0<z<1\) after \(L,h_0,h_1\), with \(z(L+1)\le\gamma/16\) and \(z(\operatorname{osc}h_0+\operatorname{osc}h_1)\le\gamma/8\). With \(c'=1-z\), the two proxy reset rows are solutions of \(\sigma_z(I-c'\widehat P)=z\xi\); every state has positive killing \(z\), so the earlier finite solver applies. Their normalization follows by summing, their positivity follows by propagation along reachable paths, and their reset graphs are irreducible. The relative error comparison survives the identical reset term. Pairing with \(a_j,h_j\) gives
\[
 \sigma_z^j a_j=\Pi_j,\qquad
 |\sigma_z^j g-\Pi_j|\le z\operatorname{osc}h_j .
\]
Use the actual padded rows (4), with a finite \(H\ge L\) chosen to make \((c')^{H+1}\le\ell\tau f_j/4\) for the two fixed rational reset minimum flows. The early prefix mass is at most \(zL\), and the terminal padding is at a time already past \(L\); the actual padded reader gap is at least \(\gamma-(1+\gamma)zL\ge7\gamma/8\). Section 1 bounds the same gap from above by \(2(s-1)\tau+z(\operatorname{osc}h_0+\operatorname{osc}h_1)\le3\gamma/8\). This contradiction proves (7). The reader approximation extension adds at most \(2\gamma/64\) to the upper error comparisons (and can use the same class-equality pattern and rational directions), still leaving strict separation.

The former algebraic boundary proof used a finite grid of sparse alternatives fixed before discount, in order to avoid a moving-law limit. The present fixed rational witness is obtained with no such grid: rational bisection suffices on the irreducible branch, while the earlier rational class features suffice on every other branch. In particular the proof never needs a compact simplex maximum, the algebraic closure of the rationals, a multivariate stationary equation over the reals, or the real tree identity. All actual input laws and finite actual trajectory rows are real throughout the argument. Finite sums, scalar order, and the pointwise risk cutoff remain essential.

### A smaller formal bridge: run the finite cut comparison entirely over rationals

The comparison above was written directly over the reals. For a lower-dependency formal route, choose the first proxy precision \(e\le\tau/64\) instead of \(\tau/16\). Keep the first rational proxies, the sparse rational witness, the two actual promised laws, the common cutoff \(L\), and (if needed) the discount \(z\) in exactly the same order. Fix the finite horizon \(H\) using only the two first rational reference minimum flows, now with
\[
 \ell'=(1-e)/(1+e),\qquad u'=(1+e)/(1-e).
\]
The scalar margin still holds: \(2(u'-\ell')/\ell'=8e/(1-e)^2\le\tau/2\) for \(0<e\le\tau/64,\ \tau\le1/s\). Choose the residual at most \(\ell'\tau f/4\) for both rational reference flows. This horizon is chosen before the second approximation, without any real stationary data.

At each of the two fixed real kernels \(P_j\), choose a *second*, rational stochastic approximation \(\widetilde P_j\) with the same support, relative error at most \(e\), and largest row \(\ell^1\) difference from \(P_j\) at most \(\omega>0\). Both bounds are achieved simultaneously by the same normalized rational rounding with a sufficiently fine denominator. The first and second rational approximations satisfy
\[
 \ell'\widehat P_j\le\widetilde P_j\le u'\widehat P_j .
\]
The same is true after adding the identical rational reset term. Every stationary comparator, cut flow, padded row, inequality and rational bisection in the comparison can therefore be expressed over \(\mathbb Q\), using the rational prefix of \(\widetilde P_j\) in place of the real prefix of \(P_j\). The cut proof uses no limiting property of \(\widetilde P_j\); in particular we do **not** apply the promised risk to a rationalized null or assume that either proxy is a correct tester.

To transfer its finite reader back to the real machine, use only the finite estimate
\[
 \|\xi P_j^t-\xi\widetilde P_j^t\|_1\le t\omega .
\tag{8}
\]
Indeed subtract the one-step recurrences, add and subtract \((\xi\widetilde P_j^t)P_j\), and use contraction of the \(\ell^1\)-norm of a signed row under \(P_j\) and the probability normalization of \(\xi\widetilde P_j^t\). Induction gives (8) from zero initial difference. The contraction is the finite inequality \(\sum_v|\sum_u x_u P_{uv}|\le\sum_u |x_u|\sum_v P_{uv}\), not a coupling theorem. A reader in \([0,1]\) has expectation difference at most the row norm. The ordinary average over \([L,L+H-1]\) has error at most \((L+H)\omega\); the reset-padded convex combination has error at most \(H\omega\). Choose \(\omega\le\gamma/[16(1+L+H)]\) only now. Thus the rational cut comparison and the first reference packet imply that the two actual finite readers differ by at most \(3\gamma/8+2\gamma/16=\gamma/2\), still contradicting the original lower gap \(\gamma\) or \(7\gamma/8\).

This bridge is genuinely finite: all cut and stationary theorems can be proved over the rational numbers, while the real obligations reduce to normalized rational density with two explicit precision requirements, finite polynomial trajectories or (8), the scalar entropy inequalities and the risk cutoff. The price is an additional proof-only rational approximation whose bit length can depend on \(L,H\); it is not asserted independent of the horizon and it is not part of the tested machine. This is an alternative to, not a purported kernel verification of, the concrete real threshold adapter. For a real bounded reader one first fixes a rational approximation of its entries with a separately charged small uniform error.

## 4. CSP-0028 and CSP-0008 with the exact real entropy contract

Let \(n\ge2\), \(N=n-1\), \(0<\alpha<1\), \(\varepsilon>0\). Let \(w\in(0,N/(N+1))\) be the unique exact real root of \(h_2(w)+w\log_2N=\alpha\log_2n\). The scalar function is continuous, with endpoint values 0 and \(\log_2 n\), and derivative \(\log_2[N(1-w)/w]>0\) in the open interval. These are the only root existence facts needed; \(w\) is never replaced by a rational approximation in the null law. For the nonempty lower promise suppose \(s-1=m<N2^{-\varepsilon/w}\). Necessarily \(s\ge2\) by nonconstancy. Use the actual positive vertex laws
\[
 p_i=(1-w,\ w[(1-\lambda)e_i+\lambda u_N]),\qquad q^0=u_N ,
\]
where \(u_N\) is uniform and \(\lambda>0\) is a rational dyadic number small enough that
\[
 w\{(1-\lambda)\log_2(N/m)-h_2(\lambda)\}>\varepsilon .
\]
This choice can be made without invoking a probabilistic limit: for \(\lambda=2^{-j}\le1/2\), the log inequality gives \(h_2(\lambda)\le\lambda(j+2)\), and \(2^j\ge j(j-1)/2\) for \(j\ge2\) gives an explicit finite vanishing error bound. The strict initial gap determines a finite \(j\). The binary mixture entropy bound follows by the finite joint-law chain rule and the entropy bound on support size. Hence every \(m\)-supported precursor belongs to the strict lower alternative, while \(p(q^0)=(1-w,wu_N)\) has exactly the required real null entropy. Equation (7) with \(k=m\) gives \(s\ge m+2\), contradiction. Thus
\[
 S\ge1+\left\lceil(n-1)2^{-\varepsilon/w}\right\rceil
\]
when the alternative is nonempty. The earlier unconditional weaker bound \(S\ge(n-1)2^{-\varepsilon/w}\) also follows, because an empty alternative requires \(\varepsilon>\alpha\log_2 n\), implying \(N2^{-\varepsilon/w}<1\) by the defining equation. The class-sensitive bounds follow by the same argument with the actual feature support budgets in Section 3; no change in their hypotheses. For fixed \(\alpha,\varepsilon\), \(w\to\alpha\) follows directly from \(0\le h_2(w)\le1\), yielding a linear lower order. No zero-error upper is asserted.

For Shannon estimation at tolerance \(\eta>0\), risk \(\delta<1/2\), with \(\log_2n>2\eta\), suppose \(m=s-1<n2^{-2\eta}\). Use \(n\) actual vertices \(p_i=(1-\lambda)e_i+\lambda u_n\) and null \(u_n\). Choose \(2\eta<\varepsilon'<\log_2(n/m)\); choose positive dyadic \(\lambda\) so every \(m\)-supported precursor has entropy strictly below \(\log_2n-\varepsilon'\), by the same finite entropy bound. The fixed decoder threshold \(\log_2n-\varepsilon'/2\) converts the estimator to (7), with the original risk and no extra states. The one-state case is excluded by disjoint success intervals at the uniform and point-mass laws. This recovers \(S\ge1+\lceil n2^{-2\eta}\rceil\). The Rényi, min-entropy, total variation and reverse-KL transfers of the preceding algebraic boundary manuscript now follow using the same fixed rational witness rather than the alternative grid. Their original hypotheses and the failure for order-zero entropy are unchanged. Conversely, an entropy estimator with tolerance below \(\varepsilon/2\) supplies a CSP-0028 tester with threshold \(\alpha\log_2n-\varepsilon/2\); event containment holds at every ordinary time. The separately attributed finite-state entropy upper construction (and its finite scalar/computational refinements) therefore yields the original \(\Theta(n)\) order at fixed positive tolerances and \(0<\delta<1/2\).

## 5. Exact checks and boundaries

* With \(P=Q\) the two-state all-rows-uniform matrix, \(\sigma=(1/2,1/2)\), \(b=(51/100,49/100)\), take \(\rho=1/100\), \(f=1/4\), \(\tau=1/20\). Then (1) holds since \(1/20>1/25\). The set at threshold 1 contains the second coordinate; threshold \(21/20\) covers both. The reader error for \((1,0)\) is \(1/100\), below \(1/20\). Without a reference flow lower bound, a tiny residual is insufficient: use equal transition rates \(a>0\), reference uniform, and \(b=(1,0)\); defect \(a\to0\) but TV error \(1/2\).
* For a full-rank bad boundary, let the two vertex matrices have every row \((4/5,1/5)\) and \((2/5,3/5)\) respectively. Use uniform weights and \(v=(-1,1)\). At \(a=0\) the row is \((3/5,2/5)\); midpoint \(b=3/10\) is bad, with target \((3/10,7/10)\), unique signed weights \((-1/4,5/4)\). The segment from \((1/2,1/2)\) reaches \((0,1)\) at \(\theta=2/3\), shrinking the residual from \((3/10,-3/10)\) to \((1/10,-1/10)\). Further bracket refinements are not needed for this particular dominating reader.
* For a singular bad boundary with positive limiting weights, let \(s=N=3\), \(u_0=(1/3,1/3,1/3)\), \(x=(1,-1,0)^\top\), \(r=(1,-1,0)\), \(h=(1,1,-2)\), \(v=-r\). Set \(M_i=\mathbf1u_0+a_i\mathbf1 r+b_i xh+2t_0b_i\mathbf1h\), with \(a=(1/24,-1/24,0)\), \(b=(1/48,1/48,-1/24)\), \(t_0=1/48\). Every row is normalized and strictly positive (the absolute perturbation is at most \(1/24+2/24+4t_0/24<1/3\)). At target \(u_0+t v\) the balance equations away from \(t_0\) give \(q_3=1/3,\ q_1=1/3-12t,\ q_2=1/3+12t\). At \(t_0\) the second balance constraint disappears; the matrix is singular despite the positive weights \((1/12,7/12,1/3)\). The original bracket has \(T=1/3\); bisection can encounter this bad singular point at the fourth midpoint. For good \(a=t_0-\Delta\) in this bracket, the kernel pivot \((1,1,-2)\) produces \(q'=(1/4+12\Delta,3/4-12\Delta,0)\). Its residual at the target is exactly \(\Delta r\), as predicted. This example tests the rule of treating a feasible singular parameter as bad; no invertibility assumption at the endpoint and no division by a vanishing determinant.
* Keeping the entire stationary row exactly may require \(s\) mixture vertices: the earlier row-independent family \(M_i=\mathbf1[(1-\lambda)e_i+\lambda u_s]\) at the uniform stationary reference gives the obstruction. For a single nonconstant reader we choose a direction increasing it; for several readers exact annihilation needs rank slack. Do not equate approximate equality of a reader with preservation of a full stationary law.
* **Formal scope.** The principal proof consists of finite field operations, cut flow cancellation, finite cardinal growth, the existing rational grounded solver, rational linear elimination and rank, a finite bracket induction, scalar entropy inequalities and the risk cutoff. The relative comparison does not require trees or sorting; the rational bracket requires no real polynomial-root library. Section 3 gives both a direct real cut comparison and a rational-only comparison with a finite real shell (8). The explicit minimum-flow estimate and all boundary/singularity cases are part of the mathematical proof. The 29 earlier bounded declarations cover the predecessor's generic ordered-field solver, grounded packet, temporal and mixture comparisons at their recorded statements; they do not prove this entire new route. The [source-only candidate supplement](supplements/csp0028_additive_cut_20261211/README.md) composes the actual padded law, cut crossings from positive paths, finite Boolean threshold growth and the bounded-reader comparison. Its real field instance, rational reference cast and all new declarations remain NOT_RUN; the smaller rational-only route is written, not kernel-certified. No local mathematical job or PDF build was executed; publication and self-audit do not certify the result.

## References

* T. Berg, O. Ordentlich, O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Trans. Inf. Theory 71(5), 3334--3349 (2025), DOI 10.1109/TIT.2025.3547871, [arXiv:2406.06312v3](https://arxiv.org/html/2406.06312v3), especially Sections I, V and VII.
* D. Aldous and J. Fill, *Reversible Markov Chains and Random Walks on Graphs*, [Chapter 9](https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch9.S2.html). Stationary tree methods are classical; no priority claimed for relative perturbation theory. E. Thiede, B. Van Koten, J. Weare, *Sharp Entrywise Perturbation Bounds for Markov Chains*, [arXiv:1410.1431](https://arxiv.org/abs/1410.1431).
* *Rational proxy certificates and a bounded-bias ordinary clock*, [predecessor 0cdb890a](https://github.com/ymkaddur/computer-science-problems/blob/0cdb890ad72d4900fb2e1c3805e1f700966316af/research_programs/constructive_resource_elimination/csp0028_rational_proxy_and_killed_clock_20261211.md), finite positive elimination, grounded reader and exact rational feature pivot.
* *Sparse reader domination without a full affine packet*, [previous reference 85529fd](https://github.com/ymkaddur/computer-science-problems/blob/85529fd9239bc3c919508c14c341bf6a4a220c09/research_programs/constructive_resource_elimination/csp0028_sparse_reader_optimization.md). The universal sparse domination theorem is an antecedent; the current result is an alternative constructive approximate proof with rational bisection and direct composition.
* *Absorption-weighted perturbations and a rational block proof for finite-state Shannon entropy estimation*, [C7 weighted transfer, canonical revision 99a4a8a](https://github.com/ymkaddur/computer-science-problems/blob/99a4a8a4139eef88ea3a9736ccef950139c842e1/papers/reverse_hierarchical_entropy/editions/20261211_weighted_transfer/main.tex), for the attributed written upper bound and ordinary-time convention.

# Approximate auxiliary-cardinality compression for the Ingleton lower envelope

11 December 2026 — written transfer from posterior-profile compression, for CSP-0163 (partial result only). No Lean or independent review claim.

Primary question: L. Csirmaz and E. P. Csirmaz, [On the Structure and Geometry of the Ingleton Region for Pairs of Random Variables](https://arxiv.org/html/2612.04559v1), Definition 2, equations (7)–(8), §5 and §8. The exact uniform cardinality question is still open. The following gives an explicit accuracy-dependent bound and a uniform approximation of the lower envelope away from the zero-coordinate axes.

## Result

Let \(X=(A,B)\) have fixed finite support of size \(m\ge2\), and use base-two entropies. Write \(r=I(A;B)\) and, for \(x,y\in[0,r]\),
\[
 z(x,y)=\inf\{I(C;D): I(A;B\mid C)\le x,\ I(A;B\mid D)\le y\},
\]
over finite jointly distributed auxiliaries with the prescribed marginal of \(X\). Let \(z_M\) use the additional constraint \(|\mathcal C|,|\mathcal D|\le M\).

For every \(0<e<1\), put
\[
 h=\sqrt{\frac{e\ln 2}{2(m^2-1)}},\qquad
 M=m(\lfloor 1/h\rfloor+1)^{m-1}.
\]
Then every finite extension \((A,B,C,D)\) admits deterministic coarsenings \(C'=f(C),D'=g(D)\), each with at most \(M\) values, such that
\[
 |I(A;B\mid C')-I(A;B\mid C)|\le e,\qquad
 |I(A;B\mid D')-I(A;B\mid D)|\le e,\qquad
 I(C';D')\le I(C;D).
\]
In particular, \(M=O_m(e^{-(m-1)/2})\) and
\[
 z_M(\min(r,x+e),\min(r,y+e))\le z(x,y).
\]
For \(x,y\ge\eta>0\), exact constraints can be restored using at most \(M+m\) values for each auxiliary:
\[
 0\le z_{M+m}(x,y)-z(x,y)
 \le e\log_2 m\left(\frac1{x+e}+\frac1{y+e}\right)
 \le\frac{2e\log_2 m}{\eta}.
\]
Consequently a finite, explicit cardinality suffices for arbitrary additive accuracy on every interior strip \(x,y\ge\eta\). The approximation does not establish exact cardinality for any fixed tolerance zero or uniform convergence on the axes.

## Proof

Given \(C=c\) of positive probability, write \(p(c)=P(X=\cdot\mid C=c)\) and \(s(c)=(\sqrt{p_1(c)},\ldots,\sqrt{p_m(c)})\). Thus \(\|s\|_2=1\) and all coordinates are nonnegative. Assign the least index \(j\) maximizing \(s_j\), and store the integers \(\lfloor s_i/h\rfloor\) for the other \(m-1\) coordinates. This is \(C'\); ignore zero-probability values of \(C\). The number of codes is at most \(M\).

Within one cell, any two square-root vectors \(s,t\) have \(|s_i-t_i|\le h\) for \(i\ne j\), and \(s_j,t_j\ge1/\sqrt m\). Since both have unit norm,
\[
 |s_j-t_j|
 \le\frac{\|s_{-j}-t_{-j}\|_2\|s_{-j}+t_{-j}\|_2}{s_j+t_j}
 \le\sqrt{m(m-1)}h.
\]
Let \(h_i=h\) for \(i\ne j\), \(h_j=\sqrt{m(m-1)}h\); the sum of their squares is \((m^2-1)h^2\).

Condition on a positive-probability cell. Let \(P,Q\) be independent copies of the random posterior \(p(C)\) conditioned on that cell, and let \(\mu_i=E[P_i]\). For each coordinate,
\[
 \operatorname{Var}(P_i)=\tfrac12 E[(P_i-Q_i)^2]
 \le\tfrac12 h_i^2 E[(\sqrt{P_i}+\sqrt{Q_i})^2]
 \le 2h_i^2\mu_i.
\]
If \(\mu_i=0\), the coordinate is zero almost surely and contributes zero. Otherwise the elementary logarithm bound \(\ln t\le t-1\) implies
\[
 E[D_{\rm KL}(P\|\mu)]\le
 \frac1{\ln2}\sum_{\mu_i>0}\frac{\operatorname{Var}(P_i)}{\mu_i}
 \le\frac{2(m^2-1)h^2}{\ln 2}=e.
\]
Here \(D_{\rm KL}\) is measured in bits. This is the conditional information lost by merging the posteriors. Averaging over cells yields \(I(X;C\mid C')\le e\); in particular no positive lower bound on posterior coordinates or marginal probabilities is needed.

Because \(C'\) is a function of \(C\),
\[
 I(A;B\mid C')-I(A;B\mid C)
 =I(A;C\mid C')+I(B;C\mid C')-I(X;C\mid C').
\]
Both first terms lie between zero and the last term by the chain rule, so the absolute difference is at most \(e\). Independently apply the same procedure to \(D\). Deterministic data processing gives \(I(C';D')\le I(C;D)\). Taking the infimum establishes the slack inequality whenever both relaxed coordinates are at most \(r\); if one exceeds \(r\), the corresponding clipped constraint has value \(r\) and the envelope is zero (choose that auxiliary constant and the other equal to \(A\)). These choices need at most \(m\) labels.

For exact positive constraints, take a near-optimal extension for \(z(x,y)\) and its coarsenings. Independently of everything, with probability \(t_x=e/(x+e)\) replace \(C'\) by a tagged copy of \(A\); otherwise retain \(C'\) with its other tag. Call this new variable \(C''\). Then
\[
 I(A;B\mid C'')=(1-t_x)I(A;B\mid C')\le x.
\]
With \(D'\) unchanged the information cost is
\[
 I(C'';D')=(1-t_x)I(C';D')+t_x I(A;D')
 \le I(C';D')+t_x\log_2 m.
\]
Next use an independent flag with \(t_y=e/(y+e)\) to replace \(D'\) by a tagged \(A\), producing \(D''\). The other conditional constraint is now at most \(y\), and the additional mutual-information cost is at most \(t_y\log_2 m\), also for \(C''\). Neither tagged operation changes the prescribed source marginal. Each alphabet has size at most \(M+m\). Let the near-optimality gap decrease to zero; this does not assume an attained infinite-alphabet optimum.

At fixed cardinalities the joint-probability simplex with prescribed marginal is compact, and the conditional-information constraints and objective are continuous. Therefore the bounded optimization has a minimum (feasible e.g. with both auxiliaries equal to \(A\)). This argument is an explicit approximation theorem, not an efficient global optimization algorithm. The source's exact cardinality/continuity questions on the axes and unrestricted exact envelope remain unresolved.

Prior art: the exponent for the single-channel mutual-information loss is already established in channel degrading; see A. Kartowsky and I. Tal, [Greedy-Merge Degrading has Optimal Power-Law](https://arxiv.org/abs/1703.04923), IEEE Transactions on Information Theory 65(2), 917–934 (2019), DOI 10.1109/TIT.2018.2879802. O. Ordentlich and I. Tal's [upgrading result](https://arxiv.org/abs/2004.00869) concerns the inverse channel order. The proof here provides a direct square-root-grid bound and applies degrading independently to two auxiliaries, with an explicit repair of the two positive conditional-information constraints. The degrading exponent itself is not claimed new, and novelty of this transfer has not been exhaustively audited.

## Boundary checks and scope

- \(m=1\) gives the trivial zero region; the bound was stated for \(m\ge2\).
- A bin can touch a face of the simplex. The zero-coordinate convention above removes the only division by zero.
- Conditional mutual information can increase under a coarsening; its change is bounded, not assumed monotone.
- Separate deterministic coarsenings cannot increase the mutual information between the auxiliaries. The extra reveal step is randomized and its information increase is explicitly charged.
- The result is not the fixed exact cardinality of CSP-0163, nor the sharp formula of CSP-0161/0162. It also does not commute a limit \(e\downarrow0\) with a zero-axis exact constraint.

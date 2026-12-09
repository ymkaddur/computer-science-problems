# Exact optimality boundary for binomial common-factor minimax experiments

9 December 2026. **Provisional mathematical proof.** This result builds on the positive-circuit moment theorem and the [repeated-binomial-factor analysis](https://github.com/ymkaddur/computer-science-problems/blob/ccb873ef15c9cdae76ed009ce72fcf8cf68a864f/papers/joint_hinge_and_simplicial_interfaces/tensor_cone_and_binomial_factor_supplement.md). Independent review, formal verification and full priority assessment pending. This is a complete optimality classification of a specified static benchmark, not an unrestricted solution of the dynamic affine stochastic minimax problem.

## 1. Exact contract and result

Fix integers m>=0 and k>=1, put n=m+k, and prescribe
$$
q(y)=(1+y)^m,\qquad Z(y)=(1+y)^n,\qquad A(y)=y(1+y)^{n-1}.
$$
An admissible experiment consists of finitely many nonnegative-coefficient real polynomials T_i of degree at most n, divisible by q, and fixed decoders h_i in [0,1], satisfying sum_i T_i=Z and sum_i h_i T_i=A. At y>0 its label probabilities are T_i(y)/Z(y), its exact required decoder mean is x=y/(1+y), and its risk is
$$
R(y)=\sum_i h_i^2 T_i(y)/Z(y)-x^2.
$$
We minimize sup_{y>0} R(y) over this static coefficient experiment. There is no bound on the number of labels and no Markov transition-realizability condition in this contract. The exact factor and both polynomial identities must remain unchanged.

The binomial experiment has labels j=0,...,k, with
$$
T_j=q\binom{k}{j}y^j,\qquad h_j=j/k.
$$
Its risk is x(1-x)/k and its supremum is 1/(4k).

**Theorem 1 (complete benchmark boundary).** The binomial experiment is minimax-optimal if and only if at least one of the following holds:
- m<=3;
- k<=2;
- m=4 and k=3.

In the other cases, namely m>=4,k>=4 or m>=5,k=3, there exists an admissible experiment with strictly smaller supremum risk than 1/(4k). In particular higher repeated-root multiplicity cannot in general be treated as deletion of precisely m independent Bernoulli degrees of freedom. The theorem decides when the binomial benchmark is exact. It does NOT give the exact improved minimax value in the strict cases.

We prove the classification using a reusable signed-coefficient supporting certificate, not a numerical optimization of the moment cone.

## 2. A supporting certificate and a strict improvement mechanism

Let q be a fixed nonzero polynomial with nonnegative coefficients and positive constant and leading coefficients. More generally suppose Z=q P, A=q Q, where P=sum_{j=0}^k p_j y^j with p_j>0, Q=sum_{j=0}^k p_j d_j y^j and 0<=d_j<=1. Thus the coordinate experiment q p_j y^j with decoder d_j is feasible. A general label polynomial can be written uniquely T=q U, with U=sum_j u_j y^j of degree <=k, possibly SIGNED coefficients. We require T to have nonnegative coefficients. For a nonzero label with decoder h, define
$$
D_y(U,h)=\sum_{j=0}^k u_j y^j(d_j-h)^2.
$$
At every index where d_j=0 or 1, assume all admissible experiments force u_j(h-d_j)=0 for each label, or explicitly restrict to labels satisfying this condition. In the binomial problem only j=0,k are boundary decoder indices, and Section 3 proves this condition from nonnegativity and the two polynomial identities. It cannot be imposed on arbitrary signed quotients without proof.

For any admissible experiment, polynomial division gives sum_i u_{ij}=p_j and sum_i h_i u_{ij}=p_j d_j. Expanding the square therefore gives the exact identity
$$
R(y)-R_0(y)=\frac{1}{P(y)}\sum_i D_y(U_i,h_i). \tag{1}
$$
where R_0 is the risk of the coordinate experiment. Thus, if D_{y_*} is nonnegative on every allowable label, and y_* maximizes R_0, the coordinate experiment is minimax-optimal.

Conversely, if a single allowable nonzero pair (U,h) satisfies D_{y_*}(U,h)<0 and R_0 has a unique strict maximum at y_*, one can construct a better uniform experiment in the binomial setting. Use the extra label epsilon q U with decoder h. Replace each coordinate label j by
$$
q(p_j-\epsilon u_j)y^j,\qquad
d_j(\epsilon)=\frac{p_jd_j-\epsilon h u_j}{p_j-\epsilon u_j}. \tag{2}
$$
For sufficiently small positive epsilon every coordinate coefficient is positive, and d_j(epsilon) remains in [0,1]: for interior d_j this follows by continuity, and at endpoint indices the stated compatibility makes the decoder exactly unchanged. The new label is nonnegative coefficientwise by hypothesis. The sum and first-moment identities hold coefficientwise, without weakening the prescribed factor.

The derivative at epsilon=0 of the risk difference equals D_y(U,h)/P(y). For the coordinate labels, differentiate (p_jd_j-epsilon h u_j)^2/(p_j-epsilon u_j); the derivative is u_j(d_j^2-2h d_j). Adding the extra label contributes h^2 U(y), proving the claim. In our binomial setting transform y to x in [0,1]. Each quotient term divided by (1+y)^k becomes u_j x^j(1-x)^{k-j}, and the first derivatives in epsilon are continuous jointly on a compact rectangle for sufficiently small |epsilon| (positive coordinate denominators). At x=1/2 the derivative is strictly negative. Choose a closed neighborhood of 1/2 and a small epsilon interval on which this derivative stays uniformly negative. On that neighborhood the perturbed risk is strictly below the old maximum. On its compact complement the baseline risk has a strictly positive margin below its maximum; uniform continuity gives a small positive epsilon preserving that margin. Hence the new supremum is strictly less than 1/(4k). The same proof applies to other compact parameter contracts with a continuous risk derivative and a unique maximizing point. No interchange of an infimum and a supremum is used.

Equations (1) and (2) give an exact alternative to optimizing the entire static moment cone when deciding optimality of this benchmark: certify one signed-coefficient inequality for all allowed labels, or exhibit a single violating allowed label. This is a theorem for the specified coordinate baseline and endpoint compatibility, not a universal optimality criterion for arbitrary non-coordinate optima.

## 3. Endpoint restrictions and all short residual degrees

In the binomial problem p_j=binom(k,j), d_j=j/k. Because q has constant and leading coefficient one, u_{i0} and u_{ik} equal the constant and degree-n coefficients of T_i, and are nonnegative. The prescribed mean identities give
$$
\sum_i h_i u_{i0}=0,\qquad \sum_i(1-h_i)u_{ik}=0.
$$
Thus h_i>0 forces u_{i0}=0, and h_i<1 forces u_{ik}=0. This verifies the actual endpoint compatibility needed in (2). Any nonzero U has positive first and last nonzero coefficients, since multiplication by q preserves their signs.

If k<=2, every allowed quotient U is coefficientwise nonnegative. Indeed, for h in (0,1) both endpoint coefficients vanish and at most one coefficient remains; for h=0 or h=1 one endpoint vanishes, leaving at most two consecutive coefficient positions. The first and last nonzero coefficients are positive. Therefore D_1(U,h)>=0 for every label, and (1) proves optimality at y=1 for all m.

If k=3 and m<=4, an interior decoder again forces the support to the two consecutive internal indices, so its quotient is nonnegative. For h=0 we have u_3=0 and u_0,u_2>=0 (if u_2=0 the same argument applies to the actual last nonzero coefficient). The coefficient of y^{m+1} in qU is u_1+m u_2, which must be nonnegative; at m=0 this assertion simply says u_1>=0. Hence
$$
9D_1(U,0)=u_1+4u_2 \ge (4-m)u_2 \ge 0.
$$
For h=1 use the reflected quotient y^3 U(1/y): nonnegativity of qU is preserved by reflection of the degree-n coefficient list, and the same inequality applies to 1-h. This proves the short-degree positive cases, including m=4,k=3 beyond the earlier variance proof.

## 4. Multiplicities at most three: independent reconstruction of the variance certificate

For completeness the remaining positive cases follow from the parity-moment argument in the [repeated-binomial-factor analysis](https://github.com/ymkaddur/computer-science-problems/blob/ccb873ef15c9cdae76ed009ce72fcf8cf68a864f/papers/joint_hinge_and_simplicial_interfaces/tensor_cone_and_binomial_factor_supplement.md). At y=1 the marginal hidden exponent K is Bin(n,1/2). Each positive-mass label's conditional law has generating polynomial divisible by q. If m>=1, vanishing at -1 gives equal mass on the two parities. For m>=2 their conditional means agree, and for m>=3 their second moments agree, by the first m derivatives or equivalent falling-factorial moments. For m=0 simply use the trivial conditional variance lower bound zero.

At m=1, let E,O be independent draws from the conditional even and odd laws of one label. Their difference is an odd integer, so v_e+v_o+(mu_e-mu_o)^2>=1. The mixture variance (v_e+v_o)/2+(mu_e-mu_o)^2/4 is at least 1/4.

For m>=2 the means are common. Up to integer translation, parity interchange and reflection, take their common mean t in [0,1] between neighboring even and odd integers. A random variable on a spacing-two lattice with mean between consecutive lattice points a,b has variance at least (mean-a)(b-mean), by taking expectations in (K-a)(K-b)>=0. Thus the two variances are at least t(2-t) and 1-t^2. Their average is at least 1/2, proving the m=2 case. At m>=3 they coincide and each is at least max(t(2-t),1-t^2)>=3/4. The equality case requires t=1/2 and each parity supported on its neighboring pair. For m<=3 we have proved conditional variance >=m/4.

The required mean equation gives Cov(h_I,K)=1/4 at y=1: differentiate E[h_I]=y/(1+y) with respect to log y. This is exact for the finite polynomial family. By total variance,
$$
\operatorname{Var}(\mathbb E[K\mid I])\le (n-m)/4.
$$
Cov(h_I,K)=Cov(h_I,E[K|I]), so Cauchy–Schwarz gives midpoint risk Var(h_I)>=1/(4(n-m)) for m=0,1,2,3. The formed binomial experiment attains this uniform bound. This is the previously established parity-moment case.

**Corollary (uniqueness).** In every optimal case of Theorem 1, every minimizing finite experiment is the binomial experiment up to splitting labels with identical decoder and proportional label polynomials. Zero-polynomial labels are ignored.

For m<=3, uniform optimality forces equality at y=1 in both the conditional variance bound and Cauchy–Schwarz. For m=0 a zero conditional variance forces a point mass. For m=1, equality forces both parity variances to vanish and their means to differ by one. For m=2 the common mean is an integer (equality in the average of the two lattice bounds), with one parity deterministic and the other supported on its two adjacent neighbors of equal weight. For m=3 the common mean is a half-integer and both lattice bounds are equalities. These are precisely translates of Bin(m,1/2), including m=0. Equality in total variance gives Var(E[K|I])=k/4, and equality in Cauchy–Schwarz with the positive covariance gives h_I=1/2+(E[K|I]-n/2)/k. A translate by j therefore has h_I=j/k, with j in {0,...,k}, and T_I is a positive multiple of q y^j. The normalizer identity uniquely determines the aggregate coefficients as binom(k,j).

For k<=2 the nonnegative quotient argument and (1) force every nonzero label quotient to be a monomial at an index j with h=j/k, since each squared term must vanish. The sole remaining optimal case is m=4,k=3. Every interior-decoder quotient is again nonnegative, so equality forces a monomial with its coordinate decoder. Aggregate the h=0 quotients as u_0-4t y+t y^2, t>=0, and the h=1 quotients by reflection as s y-4s y^2+v_3 y^3, s>=0; their form follows from equality in (1) and Section 3. Let w be the aggregate monomial coefficient at y for interior decoders (all have h=1/3 there). The normalizer and first-moment coefficients at y give w-4t+s=3 and w/3+s=1. Hence 4t+2s=0 and t=s=0. Since every contributing endpoint coefficient t or s was nonnegative, every endpoint label is a monomial too. The same normalizer argument fixes all aggregate weights. This proves uniqueness throughout the positive region. The proof uses the equality structure of the existing nonnegative certificates; no search over experiments is required.

## 5. Explicit violating labels and complete negative cases

For m>=4 and k>=4 take
$$
U=y(10-4y+y^2),\qquad h=\frac{5}{7k}.
$$
The identity
$$
(1+y)^4(10-4y+y^2)=10+36y+45y^2+20y^3+y^6. \tag{3}
$$
shows that qU is coefficientwise nonnegative for every m>=4 (multiply by the extra nonnegative factor and by y). Its degree is m+3<=n, and u_0=u_k=0, so its strictly interior decoder respects both endpoint restrictions. The three nonzero quotient coefficients are (10,-4,1) at indices (1,2,3). Their sum, first and second index moments are 7,5,3. Therefore
$$
D_1(U,h)=\frac{3-25/7}{k^2}=-\frac{4}{7k^2}<0. \tag{4}
$$
Equations (2) and the uniform strict-improvement argument apply.

For k=3 and m>=5 take
$$
U=5m-5y+y^2,\qquad h=0.
$$
For 0<=j<=m the coefficient of qU is nonnegative because
$$
5m\binom{m}{j}\ge 5\binom{m}{j-1},
$$
with missing binomial entries zero; the ratio of adjacent entries is j/(m-j+1)<=m. The remaining positive-degree coefficients at m+1 and m+2 are m-5>=0 and 1. Thus qU is nonnegative coefficientwise, has degree m+2<n, and endpoint u_3=0. The decoder h=0 is allowed by its nonzero constant coefficient. Now D_1(U,0)=(-5+4)/9=-1/9. The same strict uniform improvement applies. All cases outside Sections 3–4 are covered. This proves Theorem 1.

### Explicit rational uniform witness

The strict improvement can be formed with no line search, conic solve or root isolation. Let $L=\sum_j |u_j|>0$, $\gamma=-D_1(U,h)/2^k>0$, and set
$$
 \eta=\frac{\gamma}{4kL},\qquad
 e=\min\left\{\frac1{4kL},\frac{\gamma}{8L^2},\frac{\eta^2}{4kL}\right\}>0.
$$
Use epsilon=e in (2). The adjusted coordinate masses are positive since $p_j\ge1$ and $eL\le1/4$. For interior j the change of decoder is at most $2eL\le1/(2k)$, so it remains in [0,1]; the two endpoint decoders do not change. The new label is admissible by (3) or the second explicit construction.

Writing $x=y/(1+y)$, exact expansion of (2) gives
$$
 R_e(x)-R_0(x)
 = e\sum_j u_j(d_j-h)^2\frac{p_j}{p_j-eu_j}
                 x^j(1-x)^{k-j}.
$$
Let $D(x)=\sum_j u_j(d_j-h)^2 x^j(1-x)^{k-j}$. Since $D(1/2)=-\gamma$, and every basis polynomial here has absolute derivative at most k on [0,1], $|D'|\le kL$. For $|x-1/2|\le\eta$, $D(x)\le-3\gamma/4$. Also
$$
 |R_e-R_0-eD|\le2e^2L^2\le e\gamma/4.
$$
Thus on this neighborhood the risk is at most $1/(4k)-e\gamma/2$. On its complement, $R_0(x)=1/(4k)-(x-1/2)^2/k$, and the absolute risk change is at most $2eL\le\eta^2/(2k)$. Combining the two regions gives the entirely rational certificate
$$
 \sup_{y>0}R_e(y)\le\frac1{4k}-
           \min\left\{\frac{e\gamma}{2},\frac{\eta^2}{2k}\right\}
       <\frac1{4k}.
$$
The perturbation uses at most k+2 labels. For the explicit rational U,h in both negative cases, all constants, binomial coefficients and adjusted decoders have polynomial bit length in the explicit degree n and its encoding. The bound can be very small; it is not an asymptotically sharp improvement claim. No claim is made that the improved optimum is rational or that arbitrary minimax conic optimization is polynomial-bit exact.

## 6. Sharp limitation of the local variance method

There is a stronger structural obstruction to extending the m/4 argument. Among all finite nonnegative integer-supported probability laws whose generating polynomial is divisible by (1+y)^m, the infimum of variance is min(m,3)/4 for each fixed m>=1, even without an upper bound on the integer support. For m<=3 consecutive binomial laws attain it. For m>=4 the infimum is 3/4 but is not attained.

Proof. The preceding parity argument gives the lower bound. Equality for m>=3 requires t=1/2 and equality in both spacing-two lattice inequalities. Thus the two parity laws each have support on the two neighboring lattice points with uniquely prescribed mean; the total law is a translate of Bin(3,1/2) (and reflection is the same distribution up to translation). Its nonzero generating polynomial is a monomial times (1+y)^3. It cannot have root multiplicity at least four.

To show sharpness for every larger fixed multiplicity, take distinct increasing nonnegative integer nodes x_0,...,x_r whose parities alternate. Put positive unnormalized weights
$$
w_i=\frac1{\prod_{j\ne i}|x_i-x_j|}.
$$
The signed weights (-1)^i w_i annihilate all polynomials of degree <r: this is the leading-coefficient identity in Lagrange interpolation on r+1 nodes, with a constant overall sign. Since the parities alternate, this is precisely the parity moment constraint for root multiplicity >=r. Normalize by the sum of weights. The nodes 0,1,2,3 give the binomial distribution for r=3. Given such a fixed node list at r>=3, append a very large integer L of the required opposite parity. The old unnormalized weights become w_i/(L-x_i), and the new weight is 1/prod_{i=0}^r (L-x_i). The normalized old weights converge to the old normalized weights as L tends to infinity. The new normalized weight is O(L^{-r}); its contribution to second moment is O(L^{2-r}), tending to zero. Consequently the new law's variance converges to the old variance. Inductively choose one sufficiently large L at each step, with arbitrarily small cumulative variance increase, to produce multiplicity m and variance arbitrarily close to 3/4. Each step is an existence argument with explicit rational weights and no enumeration of supports. For fixed m a constructive choice of a sufficiently large L follows from the displayed rational functions and their limit; a bound uniform in m or in a prescribed degree cap is not asserted.

In particular the first counterexample already arises from (3): normalized coefficients (10,36,45,20,1) at nodes (0,1,2,3,6) have mean 12/7 and variance 45/49<1. The positive-circuit viewpoint predicts these coefficients from the alternating-parity Vandermonde dependence. The general infimum above concerns INDIVIDUAL conditional laws, with no prescribed marginal Bin(n,1/2). It cannot by itself prove a global minimax gap for a fixed prior. Sections 2 and 5 supply the separate, exact compatibility-preserving global perturbation that the variance counterexample alone lacks.

## 7. Cost, precedents, scope and review

The classification depends only on m and k, with explicit symbolic identities. In the strict cases it forms one polynomial quotient with at most three nonzero coefficients plus the coordinate experiment and its perturbed decoders; all identities and the two endpoint restrictions are exact. A full expanded polynomial list costs at least its output size, and forming binomial coefficients has its standard polynomial bit cost in the explicit degree n; no uniform poly(log n) expansion claim is made. The strict improvement has the explicit rational certificate in Section 5, with no numerical grid. We do not claim a specific optimal value, asymptotically sharp rate of improvement, rational optimal decoder, or efficient exact solution of the general fixed-factor conic program. The input factor is prescribed; changing it or imposing dynamic transition constraints changes the theorem. No inference to neural execution or actual sample-state performance is made.

Antecedents: The [repeated-binomial-factor analysis](https://github.com/ymkaddur/computer-science-problems/blob/ccb873ef15c9cdae76ed009ce72fcf8cf68a864f/papers/joint_hinge_and_simplicial_interfaces/tensor_cone_and_binomial_factor_supplement.md), Sections 2–3, proves the actual m=1,2,3 minimax theorem and a weaker higher-multiplicity lower bound. [Exact moment interfaces for coupled invisible coefficient constraints](positive_circuit_moment_interfaces.md) gives exact positive circuit representations with all three moments preserved. Classical Lagrange interpolation, divided differences, conditional variance, moment constraints and Cauchy–Schwarz supply the mathematical ingredients. The new claims are the signed-quotient optimality/strict-improvement mechanism, exact benchmark classification beyond m=3, and the sharp limitation on local variance from arbitrarily supported high-multiplicity parity-matched distributions. Priority of these deductions remains subject to primary-source investigation. The known positive cases are credited and not counted as new solutions. The corresponding dynamic finite-state minimax question remains open.

Points requiring further verification: Check the actual coefficient and mean contract, compare the variance-lower proof and inspect the uniform improvement; Check the signed quotient certificate and rational witness formation; Check the exact identities and the distinction between local moment infimum and global fixed-prior risk. No solver run, numerical experiment, full formal verification, or independent acceptance is claimed. No new independently posed open problem is counted as resolved.

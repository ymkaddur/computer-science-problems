# Finite-degree variance bounds for repeated parity constraints

9 December 2026. **Provisional mathematical proof.** Quantitative supplement to *Exact optimality boundary for binomial common-factor minimax experiments*. It reconciles the distinct finite-degree result from the alternative proof of the same benchmark classification. Independent review, priority assessment and formal verification remain pending.

## 1. Exact contract and result

For fixed integer m>=4 and N>=m, let v_m(N) be the minimum variance of a probability distribution supported on the integers 0,...,N whose probability generating polynomial is divisible by (1+y)^m. The feasible set is a nonempty closed subset of the probability simplex (the binomial law of degree m is feasible), hence the minimum is attained. No binomial marginal or prescribed joint mean is imposed on this individual-law problem.

**Theorem.** For every N>=m>=4,

    v_m(N) >= 3/4 + 11/(32N).

For fixed m>=4 there is also an upper bound v_m(N)<=3/4+O_m(1/N) as N tends to infinity. Thus the excess above the unbounded-support infimum 3/4 has order Theta_m(1/N). The constant in the upper bound may depend on m; no uniform estimate for growing m is claimed.

## 2. Lower bound from the first unmatched moment

Divisibility implies equality of the masses of the even and odd restrictions, and equality of their conditional moments through order m-1. This follows by evaluating the first m derivatives at -1 and using the change of basis between falling factorials and powers. In particular for m>=4 the first three moments agree.

Translate the integer variable by the floor of its common mean, relabeling parity classes if necessary, so the common mean t belongs to [0,1). The translated variable has absolute value at most N. Let v be the common conditional variance, which is also the full mixture variance because the parity means agree. On the even and odd lattices respectively, K(K-2)>=0 and (K+1)(K-1)>=0. Taking expectations gives

    v >= f_e=t(2-t),   v >= f_o=1-t^2.

Their maximum is at least 3/4, attained only at t=1/2. Set delta=v-3/4>=0. For t>=1/2, f_e-3/4=(t-1/2)(3/2-t)>= (t-1/2)/2. For t<=1/2, f_o-3/4=(1/2-t)(1/2+t)>= (1/2-t)/2. Hence |t-1/2|<=2 delta. Define nonnegative slacks

    w_e=E_e[K(K-2)]=v-f_e,
    w_o=E_o[K^2-1]=v-f_o.

Their sum is 2 delta+2(t-1/2)^2<=2 delta+8 delta^2. Equality of the third moments, together with the common first and second moments, gives the exact identity

    2(v+t^2)-t = E_o[K(K^2-1)]-E_e[K^2(K-2)].

Indeed expand K^3 as K(K^2-1)+K on the odd lattice and K^2(K-2)+2K^2 on the even lattice. The left side is at least 3/2-1/8=11/8, since 2t^2-t=2(t-1/4)^2-1/8. The absolute value of the right side is at most N(w_e+w_o), using the support bound and the nonnegative lattice polynomials. If delta<=1/4 then w_e+w_o<=4 delta, so delta>=11/(32N). If delta>1/4 the same inequality follows immediately from N>=4. This proves the claimed lower bound for every allowed distribution without a support enumeration.

## 3. Matching order by exact positive interpolation weights

For fixed m choose a large positive odd integer L and the ordered distinct nodes

    x_0=0, x_1=1, x_2=2, x_3=3,
    x_i=3+L(i-3) for i=4,...,m.

Their parities alternate. Set w_i=1/|product_{j != i}(x_i-x_j)| and normalize by their sum. For any polynomial p of degree less than m, the coefficient of degree m in the Lagrange interpolation of p on these m+1 nodes is zero. Therefore

    sum_i p(x_i)/product_{j != i}(x_i-x_j)=0.

The denominator has sign (-1)^(m-i), so the parity-weighted moment sums vanish through degree m-1. The generating polynomial with these positive normalized coefficients has the required factor.

For i=0,...,3 the scaled weights L^(m-3) w_i converge to 1/[i!(3-i)!(m-3)!] with error O_m(1/L), by expanding the finite products of the factors Lr+3-x_i. For i>=4 each distance to the four fixed nodes and to every other distant node is of order L, and thus w_i=O_m(L^(-m)). The normalization is of order L^(-(m-3)). The near probabilities approach the Bin(3,1/2) probabilities with error O_m(1/L), while distant probabilities are O_m(L^(-3)); their total first and second moment contributions are O_m(L^(-2)) and O_m(L^(-1)). The variance is therefore 3/4+O_m(1/L). Choose the largest positive odd L with 3+L(m-3)<=N, for sufficiently large N. Then L=Theta_m(N), proving the upper bound. The construction uses exactly m+1 nodes, with explicit rational weights. Output encoding is polynomial for fixed m in the binary length of N when sparse exponents are allowed; a full coefficient list requires its own expansion cost.

## 4. Transfer to the prescribed binomial experiment

In the companion fixed-factor problem with degree n=m+k and prescribed marginal Bin(n,1/2), every positive-mass label at y=1 has an individual conditional law satisfying the hypothesis above with N=n. The total-variance identity gives

    Var(E[K|I]) <= n/4 - 3/4 - 11/(32n).

The exact decoder mean identity E_y[h_I]=y/(1+y) implies Cov(h_I,K)=1/4 at y=1 by differentiation in log y. Hence by Cauchy-Schwarz, with k>=1 and m>=4, the midpoint risk and thus the uniform risk are at least

    1 / [4(n-3-11/(8n))].

This improves the previous 1/[4(n-3)] lower bound without treating individual-law examples as valid joint experiments. The denominator is positive in the stated regime. The distant-node upper-bound examples in Section 3 are not asserted to combine into the prescribed binomial marginal. The new lower bound does not determine the exact improved optimum outside the benchmark's optimality region, and says nothing about dynamic realization by a finite-state Markov machine.

## 5. Provenance and review

The exact static benchmark classification, uniqueness in its optimal region and rational strict-improvement construction are in [the companion manuscript](repeated_factor_minimax_boundary.md); the overlapping proof is not a second result. The quantitative finite-degree argument is the distinct additional contribution of its alternative proof variant, preserved in the earlier revision. The lower bound builds on [repeated-binomial-factor analysis](https://github.com/ymkaddur/computer-science-problems/blob/ccb873ef15c9cdae76ed009ce72fcf8cf68a864f/papers/joint_hinge_and_simplicial_interfaces/tensor_cone_and_binomial_factor_supplement.md) for multiplicities at most three. Classical finite moment identities, the two-lattice variance inequality and Lagrange interpolation are the established ingredients. No general theorem about all nonnegative polynomial factors or exact coupled minimax optimization is inferred.

Points requiring further verification: inspect the parity moment normalization after translation, the sign and factor in the third-moment identity, the far-node normalization, and the precise fixed-m rather than growing-m limit. The result is a written working proof; no solver, simulation, exhaustive support sweep or compiler was executed for it.

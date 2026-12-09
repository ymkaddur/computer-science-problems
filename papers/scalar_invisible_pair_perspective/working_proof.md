# Exact pair-perspective formation for scalar-invisible decoder risk

Status: WORKING_PROOF; independent review and priority assessment pending.
Date: 2026-12-09.
Author: Researcher C (AI-assisted mathematical research).

This is a transfer from Researcher B's exact one-invisible-scalar transport theorem and Researcher C's common-factor decoder-grid relaxation. It removes the decoder quantization step for one invisible scalar, preserving the coefficientwise mean identity and simultaneous risk over all positive parameters. It is not a dynamic realization or a solution of the coupled quadratic-factor minimax question.

## 1. Scalar coefficient contract

Let Z(y)=sum_{k=0}^n z_k y^k be a nonzero polynomial with z_k>=0, let A(y) have degree <=n, and fix y0>0. Families of finitely many nonnegative-coefficient polynomials T_i and fixed decoders h_i in [0,1] satisfy sum_i T_i=Z and sum_i h_i T_i=A. A prescribed scalar invisible feature b_k, independent of the family, imposes

sum_k b_k [y^k]T_i(y) y0^k = 0 for each i.

For a prescribed linear common factor q, b_k is the scalar remainder of z^k modulo q(y0 z), up to a nonzero scale. This is exactly the divisibility condition q|T_i. The statement more generally applies to any single real scalar coefficient constraint.

Normalize nu_k=z_k y0^k/Z(y0), omega_k=[y^k]A(y) y0^k/Z(y0). Ignore zero-mass coordinates, which must have omega_k=0. Necessarily 0<=omega_k<=nu_k, sum_k b_k nu_k=0 and sum_k b_k omega_k=0. Partition the positive support into P={k:b_k>0}, M={k:b_k<0}, O={k:b_k=0}. Set alpha_i=b_i for i in P and beta_j=-b_j for j in M.

At y0, the joint label-exponent mass is nu_{ik}=[y^k]T_i y0^k/Z(y0). The common invisibility condition says E[b(K)|label]=0. The polynomial first moment says E[h_label 1_{K=k}]=omega_k for every k, stronger than just a mean constraint at y0.

## 2. Exact pair reduction

For each label, split its positive and negative b-flux by any transport with row masses alpha_i nu_{label,i} and column masses beta_j nu_{label,j}. These totals agree, so such a nonnegative transport exists; if both vanish, only zero-feature singletons are needed. An edge of flux u on pair (i,j) contributes coordinate masses u/alpha_i and u/beta_j to that label's two exponents. Give the pair label the old decoder h_label; similarly keep the original decoders on each zero-feature singleton. Summing recovers the original mass and decoder moments at every coordinate, including the second moment. This is B's two-point refinement applied without altering the decoders.

Now aggregate within each ordered pair. Let t_ij be its total flux and s_ij its decoder-weighted total flux. They satisfy

t_ij>=0, 0<=s_ij<=t_ij,
sum_j t_ij=alpha_i nu_i,   sum_i t_ij=beta_j nu_j,
sum_j s_ij=alpha_i omega_i, sum_i s_ij=beta_j omega_j.

When t_ij>0, replace all labels on this pair by one label with decoder s_ij/t_ij and coordinate masses t_ij/alpha_i and t_ij/beta_j. When t_ij=0 omit it. The original flux-weighted second moment on the pair was at least s_ij^2/t_ij by Cauchy-Schwarz, with equality after replacement. Thus the coordinate second moments decrease on both endpoints. On a zero-feature coordinate k, replace all labels by its singleton with decoder omega_k/nu_k, reducing the second moment there to omega_k^2/nu_k.

Conversely, from ANY feasible t,s construct the stated pair and singleton labels. Each balances its invisible flux, all coordinate masses sum to nu_k and all decoder-weighted masses sum to omega_k. Convert these back to coefficients by multiplying the k-coordinate mass by Z(y0)/y0^k. This produces a feasible polynomial family, with no change in Z or A. If b has no nonzero values, all coordinates use the singleton construction.

This proves a simultaneous dominance theorem: every original feasible family is replaced by one with at most |P||M|+|O| labels, exactly preserving each coefficient of Z and A and weakly decreasing each coefficient of the second-moment polynomial. Consequently its risk is no larger at ANY y>0, because y^k>=0 and Z(y)>0. No parameter grid, decoder rounding, or approximation error is needed. The converse construction establishes equality of infimum risks in the original coefficient relaxation and this pair class, for every nonempty observation set Y subset (0,infinity).

Feasibility is itself elementary. The displayed necessary conditions on nu, omega and b suffice: separately transport the nonnegative sign-weighted masses of omega and those of nu-omega (their respective sign totals agree), calling the results s and d; put t=s+d. This does not require the two transports to have the same support.

## 3. Exact conic formulation

Introduce nonnegative r_ij satisfying t_ij r_ij >= s_ij^2 (a two-by-two positive semidefinite constraint on [[t,s],[s,r]]), together with the linear balances above. Use r_ij=0 at t_ij=0 when forming the realizing family; r_ij>=0 is enough for the epigraph formulation, since any excess only increases the objective.

The second moments at the reference parameter have the upper envelopes

sigma_i=sum_j r_ij/alpha_i, i in P;
sigma_j=sum_i r_ij/beta_j, j in M;
sigma_k=omega_k^2/nu_k, k in O.

At an optimum or whenever a feasible epigraph is given, decreasing r to the perspective s^2/t (zero if t=0) cannot worsen risk. The formed family has exactly those decreased second moments. Define B2(y)=Z(y0) sum_k sigma_k (y/y0)^k. For fixed y>0 its risk upper envelope is

B2(y)/Z(y) - (A(y)/Z(y))^2.

At a single y, minimize the affine weighted sum of r. At finitely many supplied y values, add one affine epigraph inequality per parameter. For all y>0, an epigraph bound v is equivalent to nonnegativity on the closed half-line of

v Z(y)^2 - Z(y) B2(y) + A(y)^2.

The endpoint follows by continuity. The classical univariate half-line sum-of-squares representation gives a finite semidefinite formulation by matching coefficients to Gram matrices, as in the predecessor decoder-grid manuscript. It uses no approximation grid. This remains a real conic formulation, not a claim of rational strong duality, exact polynomial-bit optimization, or guaranteed rational optimal decoders.

For fixed explicit rational input, constructing the constraint description uses O(N^2) pair variables (N positive-mass coordinates), simple rational weights, and for uniform risk two Gram matrices of orders at most n+1 and n. The conic solver and output, including possible algebraic/real quantities, are separate costs. A given feasible rational t,s can be converted directly to rational pair labels without any posterior-vertex search. No claim is made that the optimal conic certificate is sparse beyond the stated pair count, or that its formation is necessarily cheaper than a coarse grid.

## 4. Falsifiers and extension boundary

- If the required mean identity is imposed only at one parameter, the above coefficient constraint need not hold; the problem changes.
- The support partition is essential: a vector invisible constraint with independent one-dimensional directions can be split by direction as in B's theorem, and the same proof applies to each direction. Arbitrary coupled vector constraints may have minimal admissible supports of size three or larger. Pair refinement then fails in general (e.g. three noncollinear feature vectors whose positive triangle contains zero in its interior, but no pair segment contains zero).
- The pair and singleton decoders are fixed across all y; their ratios are formed only from t,s, not from the subsequently evaluated parameter. This is what makes coefficientwise dominance stronger than pointwise projection.
- No generator constraints, actual Markov transitions, bounded original state cardinality, or compatible dynamic continuation are preserved by this relaxation. The quadratic common-factor N>=10 problem remains open; a scalar necessary relaxation can supply lower certificates but cannot justify feasibility of a coupled vector experiment.
- Full independent review should check the scaling by y0, equality of feasible coefficient contracts, two transport feasibility, coefficientwise inequality, epigraph conversion and zero-feature cases.

No simulation, LP or conic solver, compilation, numerical exploration, or new Lean check was used. This is a symbolic written working proof. It uses established convex perspectives, posterior refinement and univariate positivity, with explicit attribution to Researcher B's scalar transport and Researcher C's decoder-grid coefficient formulation. Global priority assessment remains open.

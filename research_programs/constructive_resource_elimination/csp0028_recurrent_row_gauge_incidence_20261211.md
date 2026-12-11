# Recurrent row gauges and a general symbol-incidence obstruction

11 December 2026 — B7. WORKING_PROOF, source-only. Continuation of [input-sensitive dimension and incidence](csp0028_input_sensitive_dimension_and_incidence_20261211.md), [reset-free sparse domination and cut transport](reset_free_sparse_domination_and_cut_transport_20261211.md), and G6's [row-gauge and path-coverage work](csp0028_pairwise_tilts_row_gauge_and_path_coverage.md). The model is the fixed-reader, ordinary-time, pointwise-limsup BOS tester of an intermediate entropy level, not a random-stopping tester. The new consequence removes the earlier constant-terminal-reader restriction from the near-minimal incidence obstruction. It does not assert a quadratic state lower bound or an unrestricted improvement in the leading constant. Independent review, priority review, and kernel verification are outstanding.

## 1. Conditional information cost of a recurrent class

Use the positive input simplex, trim unreachable states in its common support graph, and put P=sum_a p_a K_a. The finite irreducible terminal classes C and transient SCCs U are independent of positive p. A terminal class is free when the fixed binary reader is constant on it or all symbol kernels on it have a common positive invariant probability row. Write d_C=0 for free classes and |C|-1 otherwise. For transient rows, let I be the nonneutral rows, i.e. those whose nonzero symbol off-diagonal vectors are not all proportional. Put d_eff=|I|+sum_C d_C. For every symbol i, extend I_i to **all states**: x belongs to I_i if the non-self vector v_i(x) is nonzero and some nonzero v_a(x) is not proportional to it. A singleton closed class has no such rows.

For the head tilt q_i=e^tau p_i/Z, q_a=p_a/Z for a!=i, all positive edge ratios lie in [1/Z,e^tau/Z] (tau>=0). In row x their off-diagonal minimum is c_x and log span w_x. Outside I_i the ratio is constant across the positive off-diagonal support: either v_i=0 or all the nonzero symbol vectors are positive multiples of v_i. Consequently w_x=0 there and w_x<=tau everywhere.

For an irreducible closed class, let mu and nu denote its positive stationary probability rows at p and q. Order r_x=c_x nu_x/mu_x. Across each initial-segment cut L, reference stationarity gives a strictly positive balanced flow F in both directions. The q-flow leaving L is at most max_(x in L)(r_x e^w_x) F; the reverse q-flow is at least min_(y outside L)r_y F. Hence r_(j+1)<=max_(k<=j) r_(k)e^w_(k). Induction gives osc log r <= sum_x w_x; undoing the gauge adds at most osc log c<=tau. The ordinary uniform-ratio cut bound separately gives (|C|-1)tau. Together,

    osc log(nu/mu) <= min(|C|-1, 1+|C intersect I_i|) tau.

Projection to the binary reader cannot increase this span because each projected likelihood ratio is a conditional weighted mean. In a free class the projected reader law is identical and its cost is zero. Define

    a_i(U)=|U intersect I_i|,
    a_i(C)=0 if C is free, min(d_C,1+|C intersect I_i|) otherwise,
    b_i=max_B a_i(B),    M_i=sum_B a_i(B)^2,

where B ranges over all transient SCCs and terminal classes. The earlier exit-folding theorem gives the transient exit-destination span at most a_i(U)tau without any additional waiting-rate term. For a common-support pair of probability laws with log likelihood span z, KL is at most K(z)<=z^2/8, in natural units, by the sharp span lemma in the predecessor. Expose successive component entrances and exits until a closed class is reached, then expose its stationary reader. Each component is visited at most once in this condensation-DAG experiment. Conditional chain rule followed by data processing yields

    KL(Bern(R(p)) || Bern(R(q))) <= tau^2 M_i/8.              (1)

The tighter version weights a_i(U)^2 by entrance probabilities and a_i(C)^2 by the terminal hitting probabilities at p. Since I_i intersect T is contained in I and a_i(C)<=d_C,

    sum_B a_i(B)<=d_eff,   M_i<=b_i d_eff.

No independence of exit laws, bound on mixing time, or summation over different sparse witnesses is needed.

## 2. Finite entropy obstruction

Fix 0<alpha<1, epsilon>0 and 0<delta<1/2. For sufficiently large n let N=n-1, and w on the increasing branch solve h_2(w)+w log_2 N=alpha log_2 n. Write E=epsilon ln 2, B=N exp(-E/w), J=(1-2delta)ln((1-delta)/delta), m=d_eff+1 and k=min(N,m). By the effective sparse-domination theorem, m>=B. The ordinary-time promises imply the corresponding Cesaro binary promises on each individual law.

For any head i and positive floor lambda, the sparse theorem applied to the N positive head-fixed vertices with smoothed tails gives a law p with R(p)>=1-delta, head mass 1-w, and precursor supported on at most k tail symbols. Tilt the head by tau. Its tail mass becomes v=w/(w+(1-w)e^tau) and the tail conditional distribution is unchanged. For k<N the exact entropy upper envelope in natural units is

    h(v)+v[h(u)+u ln k+(1-u)ln(N-k)],
    u=1-lambda+lambda k/N,

where h(x)=-x ln x-(1-x)ln(1-x). For k=N replace the bracket by ln N. This is the two-group maximum-entropy bound, not a mixture-label penalty.

If M_i=0, (1) makes R invariant under all finite head tilts. Applying this to the actual exact null head-uniform law and taking a sufficiently large finite tilt into the strict alternative is a contradiction when alpha log_2 n>epsilon. Thus M_i>=1. For tau<sqrt(8J/M_i), the output divergence is strictly smaller than J, whereas R(p)>=1-delta and R(q)<=delta would imply divergence at least J (binary KL monotonicity on the separated intervals). The tilted law cannot be a strict alternative. Since lambda may be chosen arbitrarily small *before each pair of laws is fixed*, taking the scalar envelope limit lambda down to zero and then tau up to its endpoint yields

    h(v_i)+v_i ln k >= h(w)+w ln B,
    v_i=w/(w+(1-w)exp(sqrt(8J/M_i))).                       (2)

The same inequality holds with tau=sqrt(8J/(b_i m)): this follows by applying the strict-divergence argument at every smaller tau. Only scalar continuous bounds are taken to endpoints; no continuity or common reference of the machine's reader at the unsmoothed boundary is assumed. The finite-floor variant is also necessary at every lambda and strict admissible tau.

## 3. Consequence without a constant-terminal-reader hypothesis

For any sequence of correct testers and chosen head indices i_n,

    liminf (m_n-B_n)/(sqrt(n/b_(i_n)) ln n)
        >= (1-alpha) sqrt(8J exp(-E/alpha)).                (3)

Proof: restrict to subsequences on which the nonnegative normalized excess is bounded. Since b_i>=1, m-B=O(sqrt(n)ln n)=o(n), w tends to alpha and m/n tends to b0=exp(-E/alpha). In (2) use tau=sqrt(8J/(b_i m)) and weaken k to m. Then tau tends to zero and

    w ln(m/B) >= (w-v)(ln m+h'(w))+O((w-v)^2),
    w-v=w(1-w)tau+O(tau^2).

The derivatives of h are uniformly bounded on a compact neighborhood of alpha. Use ln(m/B)<=(m-B)/B and multiply by B/w. Divide by sqrt(n/b_i)ln n; the second-order term tends to zero uniformly since b_i>=1, and the term containing h'(w) loses a factor ln n. The surviving coefficient is (1-alpha)sqrt(8J b0), giving (3).

If m_n=B_n+O(ln n), apply (3) to heads minimizing b_i. The positive lower limit forces min_i b_i=Omega(n). In the component attaining b_i, at least b_i-1 rows belong to I_i, even if the component is recurrent. In particular

    sum_(i=1)^n |I_i| = Omega(n^2).

The conclusion also holds if the number of allocated states S_n=B_n+O(ln n), since m_n<=S_n (at least one terminal class is present). This extends the predecessor's incidence conclusion to arbitrary terminal readers. It distinguishes machines with a linearly large component but only a few sensitive rows from genuinely incidence-dense near-minimal testers.

## 4. A weaker unconditional local consequence and limitations

For each head, use the actual null law (no sparse witness needed) and tau=c/ln n for a fixed c>E/[alpha(1-alpha)]. The exact entropy drop is (w-v)ln N+h(w)-h(v), tending to alpha(1-alpha)c>E. Thus at all sufficiently large n the pair is promised-separated. Equation (1) implies M_i >= (8J/c^2)(ln n)^2 for every head. This is a local information-budget constraint without the near-minimal dimension assumption; it alone does not force quadratic symbol-row incidence in the mixed-terminal case.

The extra +1 in the recurrent bound cannot simply be erased. On two states, take K_1 with rates (1/4,1/2) for the two off-diagonal entries and K_2 with rates (1/2,1/4). All nonzero off-diagonal vectors in each row are proportional, hence I_1=I_2=empty, but the stationary probability of state 1 changes under a head tilt. The stationary reader sees relative holding rates; the embedded exit reader does not. This falsifies a naive extension charging only I_i in a recurrent class. Conversely if all rows of a recurrent class are scaled by a common scalar the invariant row is unchanged. The row-gauge proof accounts for both facts.

No claim of a quadratic state-space, transition-table-description, or formation-time lower bound is made. Dense symbol-row incidence may be generated by a short transition rule. The near-minimal premise is conditional, and m may differ from the physical size. There is no new catalogued resolution; all comparisons are exact written mathematics, with independent review and formal integration pending.

## 4I / 4E checkpoint

I1 recovered the previous transient-only budget and G6 row-gauge construction. I2 tested the failure of recurrent waiting deletion with the explicit two-state counterexample. I3 retained both uniform and gauge-sensitive spans and composed them with the effective affine budget. I4 derived the finite separated-pair condition and checked the asymptotic normalization; the unconditional consequence is stated separately. E1–E4: explicit hypotheses and derivation above, adversarial boundary test, no computation or kernel replay, written source candidate only. This is a completed scoped mathematical pass, not completion of the full historical corpus or formal verification.

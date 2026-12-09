# Two fixed quadratic readers detect every failure of posterior universality

9 December 2026. **Provisional mathematical proof.** This result builds on the [objective-free posterior experiment theorem](https://github.com/ymkaddur/computer-science-problems/blob/9e73fbd68d2aeb4ad229ed6087701a67fb179ac1/research_programs/constructive_resource_elimination/objective_free_posterior_cone_formation.md) and [quadratic universality and regret theorem](https://github.com/ymkaddur/computer-science-problems/blob/9e73fbd68d2aeb4ad229ed6087701a67fb179ac1/research_programs/constructive_resource_elimination/quadratic_universality_and_regret_witnesses.md). This extends the earlier candidate-dependent quadratic obstruction to a fixed pair with an explicit positive regret floor. It requires one exact scalar optimization, whose formation cost is not eliminated. Independent review, priority assessment and formal verification pending.

## 1. Protected contract and theorem

Let K be an explicitly rational polyhedral cone of nonnegative joint coordinate vectors in Q^N's real extension: it is specified by rational equality constraints and homogeneous inequality constraints including coordinate nonnegativity. Fix a rational probability prior nu in K. Restrict to its minimal face C=K_nu; this is exactly the admissible label cone at nu, since every active nonnegative inequality at nu must vanish on all its summands. Let S=span C, d=dim S. An admissible experiment E is a finite list z_l in C summing to nu, with nonzero label mass p_l=1^T z_l and normalized posterior x_l=z_l/p_l. For an ambient rational score g define its quadratic objective

    J_g(E)=sum_l p_l (g^T x_l)^2.

Its explained-variance objective subtracts the fixed value (g^T nu)^2. There are no additional ex ante constraints linking labels, dynamic realization requirements or prescribed cardinality restrictions. All experiments may be real, not just rational.

**Theorem 1.** If C is nonsimplicial, there are two FIXED rational scores g_1,g_2, two admissible rational comparator experiments E_1,E_2 and a positive rational rho such that every admissible experiment E satisfies

    max( J_g1(E_1)-J_g1(E), J_g2(E_2)-J_g2(E) ) >= rho.        (1)

Both scores can be bounded coordinatewise in absolute value by one. Their descriptions and the comparator descriptions and regret floor have polynomial bit length in the explicit original rational input. They can be formed with polynomial bit work apart from ONE exact scalar quadratic optimization over admissible experiments, required to return an optimal rational extreme-posterior experiment of at most d labels. In particular with an explicit complete list of normalized extreme rays, one rational LP suffices, with polynomial bit cost in that list's description. We do not claim a polynomial-bit solver for that optimization from only the original inequalities. Its discovery and global optimality verification must be charged.

In the simplicial case the canonical experiment simultaneously maximizes all convex posterior objectives, so no pair with (1) exists. Thus two fixed squared readers suffice to distinguish the nonsimplicial case existentially, not merely an unbounded or candidate-dependent family of directions. This is stronger than the previous candidate-dependent quadratic obstruction and is a quantitative counterpart of the earlier optimization-free two-hinge result. It is not a replacement for the latter's cheaper formation.

## 2. A rational height bound without listing all rays

Let P=C intersect {x: 1^T x=1}. It is a nonempty compact rational polytope inside the probability simplex. Its distinct vertices x_e are the normalized extreme rays of C. Their existence, rationality and finite number are standard polyhedral facts. For a finite experiment, refining each posterior into these vertices preserves the prior and weakly increases every convex objective, by Jensen. In particular it simultaneously increases all squared readers. The complete vertex list is used here as a mathematical device, not formed merely to construct the first score.

Consider the polytope of extreme-posterior weights

    W={w_e>=0 : sum_e w_e x_e=nu}.

The normalization of every x_e implies sum_e w_e=1. It is nonempty and compact. Its vertices have linearly independent positive-support columns x_e, so at most d positive weights. Indeed a linear dependence among positive-support columns has coefficients summing to zero and gives a two-sided perturbation of the weights; it contradicts extremality. Define the extreme-posterior second-moment polytope

    M={sum_e w_e x_e x_e^T : w in W}.

Every vertex of M is the image of a vertex of W, by the finite convex-hull description of a polytope and linearity. All its matrix entries lie in [0,1]. It is important that M represents extreme-ray refinements, not automatically the full set of attainable moment matrices of arbitrary labels; the required relation is the simultaneous Jensen domination.

Here is an explicit computable height bound H. Let H_0>=1 bound the binary lengths of numerators and positive denominators of the input constraints and prior. Include the active rows defining the minimal face, the sum-one row, and coordinate nonnegativity; all their coefficient heights are covered by increasing H_0 to at least two. Set

    F_N(h)=2+ceil(log_2(N!))+N(N+2)h,
    H_r=F_N(H_0),
    H_w=F_N(max(H_r,H_0)),
    H=max(H_r,N(H_w+2H_r)+2).

The factorial logarithm can be replaced by N ceil(log_2(N+1)) to compute an integer upper bound with elementary small-integer operations. A vertex of P solves an independent subsystem of N equations drawn from equality and active inequality rows and the sum-one condition; such a subsystem exists by extremality, even when P is lower-dimensional. Clearing all denominators in a row including its right side gives integer entries of magnitude at most 2^((N+2)H_0). The determinant expansion has absolute value at most N! times that bound to the Nth power. Cramer's rule proves the bound H_r for coordinate numerator and denominator bits. A vertex of W has at most N positive weights; choose that many independent coordinate equations and apply the same bound to the corresponding x_e and nu entries. This gives H_w. A matrix entry of its image is a sum of at most N products w_e (x_e)_i (x_e)_j; their common denominator can be the product of the term denominators, at most 2^(N(H_w+2H_r)). Since the entry is in [0,1], the numerator also satisfies that bound. Thus H bounds all coordinates of the normalized extreme rays and all matrix entries of every vertex of M. H is polynomial in the explicit input, and is formed without any vertex enumeration. This is a conservative bit bound, not a bound on the number of vertices.

## 3. One universal rational perturbation separates every relevant vertex

Index the ambient coordinates i=0,...,N-1. Set

    e_i=i+2N i^2,
    C_0=2H+ceil(log_2(4N^2+4))+2,
    t=2^(-C_0),       g_i=t^(e_i).

Call this first score g. The unordered pair sums e_i+e_j, i<=j, are all distinct: equality of two pair sums implies the difference of the corresponding i+j is a multiple of 2N, but its absolute value is less than 2N. Therefore the sums i+j agree and so do the sums of squares; this determines the unordered pair. The individual exponents are also distinct. Their maximum is O(N^3). Hence all score coordinates have explicit polynomial bit length and lie in (0,1].

For distinct normalized extreme rays x_e,x_f, the difference g^T(x_e-x_f) is a nonzero polynomial in t with distinct exponents. Each nonzero coefficient has absolute value at least 2^(-2H), since a difference of bounded-height rationals has denominator at most 2^(2H), and every coefficient is bounded by one. Its least nonzero exponent dominates the tail: after dividing by that power of t, every other term contains a positive power, and the total remaining absolute value is at most N t < 2^(-2H). Thus all normalized extreme rays have distinct g scores.

For distinct vertices M,M' of the symmetric matrix polytope M, the difference

    g^T(M-M')g

is a polynomial whose coefficient at exponent 2e_i is the corresponding diagonal difference, and at e_i+e_j with i<j is twice the off-diagonal difference. Distinct unordered pair exponents ensure the polynomial is nonzero. Its first nonzero coefficient has magnitude at least 2^(-2H); the other coefficients have magnitude at most two and number at most N(N+1)/2. The tail after dividing by the first nonzero power has magnitude at most 2N^2 t, strictly smaller. Hence the linear functional M -> g^T M g takes distinct values on all vertices. It has a unique maximizing vertex M_* of M, since a maximum on a polytope is achieved at a vertex and any other maximizing point must be a mixture of maximizing vertices.

In addition the optimum over ALL admissible experiments can be attained by an extreme-posterior experiment, by refinement. If an experiment is optimal for g, then every nonzero label must already have an extreme posterior. Otherwise any convex decomposition of a nonextreme posterior into distinct vertices has strictly different g-values and strict Jensen improvement for the square, a contradiction. Thus every g-optimal experiment has the same second-moment matrix M_*. The prior and reader are unchanged.

This is a deterministic single-score perturbation, not a genericity assumption or an exhaustive perturbation search. It is selected from a polynomial upper bound on rational height, regardless of how many vertices the original constraints define. The very small rational values are represented in binary; their numerical conditioning is not assumed favorable.

## 4. A fixed second reader and quantitative regret

Use ONE exact optimization of J_g to select an optimal rational extreme-posterior experiment E_1 with at most d nonzero weights (a vertex of W). With an explicit full ray list, maximize the linear objective sum_e w_e (g^T x_e)^2 over W and select an optimal basic feasible solution, by standard rational LP. It has polynomial bit height by Section 2; tie handling among weights is harmless because the moment matrix M_* is unique. An exact oracle for the original inequality description is sufficient if it returns such a rational optimal experiment with certified optimality and charged formation cost.

Since C is nonsimplicial, Theorem 2 of the [quadratic universality and regret theorem](https://github.com/ymkaddur/computer-science-problems/blob/9e73fbd68d2aeb4ad229ed6087701a67fb179ac1/research_programs/constructive_resource_elimination/quadratic_universality_and_regret_witnesses.md), gives a rational score g_2 and admissible rational alternative E_2 strictly improving E_1 for J_g2, with polynomial bit linear algebra and scans. This theorem's proof uses either a missing direction of the selected posterior span or a signed mass perturbation in a selected basis of posteriors. For clarity, in the spanning case select d independent normalized posteriors x_i, let h_i be their inverse basis coordinate functionals, and find an index i for which no original nonzero inequality row vanishes on every other basis posterior. Such an index must exist, else the cone is exactly the simplicial cone generated by the selected basis. Their mean away from i is strictly inside all retained inequality rows. A sufficiently small rational perturbation r=(1+gamma)*mean-gamma*x_i is still a normalized feasible posterior and has h_i(r)=-gamma. Redistribute a positive rational amount epsilon of the basis label weights with these signed basis coefficients to add r, preserving the original prior. The gain for the squared reader h_i is epsilon(gamma^2+gamma)>0. If the span is proper, a rational reader annihilating the span and a small feasible symmetric perturbation of nu gives the strict gain. This is the argument of the cited quadratic universality theorem. All feasibility and bit-height claims are those of its explicit original-row construction.

Rescale the second score by a positive rational bound on its ambient absolute coordinate values to obtain |(g_2)_i|<=1. Keep the same comparator E_2 and put

    eta=J_g2(E_2)-J_g2(E_1)>0.

To get a certified lower bound on the first reader's vertex gap, let Emax=max_i e_i, Q_g=2^(C_0 Emax), and

    delta = 2^(-(2 C_0 Emax + 2 H N^2 + 2)).

Every vertex entry has denominator at most 2^H and g coordinates have common denominator Q_g. For any two different vertices the nonzero difference of their g objectives is a rational with a denominator bounded by Q_g^2 times the product of at most N^2 pairwise denominator bounds 2^(2H). Its absolute value is at least delta. This remains a valid bound when M has just one vertex (there are no nonmaximal vertices to check). It is not necessary to compute any actual second-best vertex. Set

    rho=eta delta/(1+delta)>0.                                (2)

Now take an arbitrary admissible experiment E, possibly real. Refine it into extreme-posterior experiment E' by convexly decomposing each posterior; this preserves the original prior and improves both squared readers weakly. Its moment matrix M' lies in M and is a convex combination of vertices. Denote by theta the total weight of vertices other than M_* in any such combination. Put

    D=J_g(E_1)-J_g(E)>=0.

The refined g deficit is at most D, and at least theta delta by the gap bound. Hence theta<=D/delta. Since the normalized second score satisfies |g_2^T x|<=1 on the probability simplex, its objective on any extreme-posterior moment matrix lies in [0,1]. Therefore

    J_g2(E) <= J_g2(E') <= J_g2(E_1)+theta
                          <= J_g2(E_1)+D/delta.

If D>=rho, the first reader detects the failure. Otherwise the deficit against E_2 is at least eta-D/delta>eta-rho/delta=rho. This proves (1), with g_1=g, and with fixed scores and comparators independent of the experiment being tested. The regret floor is rational and has polynomial bit length in the explicit data and E_1 (whose bit length is already bounded by Section 2). The proof also covers explained variance, because both comparisons preserve nu and the subtracted squared means cancel.

When M has only one vertex, the above argument would give J_g2(E)<=J_g2(E_1) for every E, contradicting the explicit B improvement on a nonsimplicial C. Hence nonsimpliciality in fact forces more than one refined moment vertex. No separate proof or assumption of that fact is needed.

## 5. Formation, verification and limits

The initial perturbation g and universal gap bound are constructed in polynomial bit time directly from the original inequality encoding and prior. They do not require enumeration of posterior vertices, a generic numerical test, or a call to a scalar solver for each reader. The exact initial optimization is still needed. If a complete ray list is the supplied representation, its rational LP and basic-solution formation cost are polynomial in the list and input length. If the ray list is not supplied, its potentially exponential formation or a proved pricing/optimization oracle must be charged. We do not turn one scalar objective into a free operation or infer uniform polynomial-bit optimization over general polyhedral posterior cones. The original optimization-free binary and hinge obstruction remains preferable when that is the required reader contract.

To certify the first comparator's global optimality, one can use the primal-dual LP certificate on the full ray representation or a justified exact separation oracle with its own charged proof. The second comparator, score and positive gain have direct feasibility and arithmetic certificates as in the cited quadratic universality theorem. The height bound and perturbation provide a universal gap certificate without checking a numerical list of all covariance gaps. The regret floor may be exponentially small in input length; no input-independent quantitative regret bound is claimed. Exact rational bit size is not a guarantee of stable floating-point separation.

This is one implication of the structural posterior cone programme: a fixed two-reader obstruction for quadratic universality, using a single generic rational separating score to reduce the otherwise repeated discovery of an adversarial reader. It is not a new independent resolution count, and it does not imply a gap for every fixed pair of reader directions, signed decoder losses, dynamic realizations or additional cardinality restrictions.

Established antecedents: finite polyhedral vertex and basic-solution theory, rational minor height bounds, convex refinement/Jensen and elementary lexicographic perturbation via separated exponents. The original-row nonsimpliciality witness, objective-free universality, fixed two-hinge regret and candidate-dependent quadratic witness are immediate dependencies of the cited posterior experiment and quadratic universality results. The finite rational perturbation and positive regret deduction are proposed extensions, pending full comparison with polyhedral multiobjective optimization, Blackwell comparison and universal covariance order. No numerical experiment, LP execution, expensive enumeration, Lean execution, independent review or measured scientific acceleration has been performed.

Points requiring further verification: Inspect the refinement versus actual covariance distinction, fixed-score uniqueness, and whether additional structural hypotheses reduce the cost of the initial optimization. Check the exact height, pair-sum separation and positive-gap certificates. Do not equate polynomial description length with the charged complexity of forming a scalar optimum.

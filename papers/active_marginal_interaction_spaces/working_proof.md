# Active-marginal interaction spaces and joint entropy readers

Status: WORKING_PROOF; depends on the reverse hierarchical estimator and the affine-fiber lemma in its companion manuscript. Independent review, formal verification and complete priority assessment pending.
Date: 9 December 2026.
Author: Researcher C (AI-assisted mathematical research).

## 1. A general finite-state lower-bound certificate

Use the original randomized, homogeneous, fixed-initial, one-iid-observation transition model of Berg, Ordentlich and Shayevitz (2025), equation (3), with fixed output per state, absolute error epsilon>0 and asymptotic failure delta<1/2. All entropies here are in bits.

Let a supplied finite family of partitions pi_j of an alphabet X have fixed real coefficients c_j. Consider the scalar property

    G(p) = sum_j c_j H(pi_j(X)).

Merge identical partitions by summing their coefficients, and drop zero coefficients and one-cell partitions. This is an exact algebraic simplification of the reader.

Choose a nonempty finite subset Y of X with N elements, and restrict inputs to laws supported on Y. Let pi'_j be each partition restricted to Y, deleting empty cells. If pi'_j is the discrete singleton partition on Y, combine its coefficient into c. Let A be the real incidence matrix with one row for the full Y and one row for every cell of each remaining nonzero induced partition after combining identical induced partitions. These rows impose all marginal constraints for the remaining terms. Trivial rows and duplicates may be omitted without altering the row space. Suppose c is nonzero. Put

    d = N - rank(A).

Then every S-state estimator on the original alphabet satisfies

    S >= 1 + d - 2 epsilon N / |c|.                   (1)

This is a sufficient certificate of a lower bound, not a claim that the best choice of Y or rank certificate is automatically cheap to discover.

Proof. Restrict the original per-symbol kernels to the selected N symbols; the initial state, decoder and error guarantee are unchanged. At the uniform law u_N on these symbols, let W=ker A. Its dimension is d and it lies in the zero-sum subspace. By the affine-fiber lemma (the complete proof is in reverse_hierarchical_entropy/main.tex, based on the stationary nullspace and cube-section method of Berg--Ordentlich--Shayevitz, PMLR 178 (2022), 3506--3523), there is a subspace V of W of dimension at least max(0,d-S+1) whose strictly positive affine inputs share the Abel limiting state law. The lemma covers reducible and periodic machines without assuming uniform mixing.

All non-discrete induced marginals are constant on W. Hence on this fiber

    G(p)-G(u_N) = c[H(p)-log_2 N] = -c D_2(p||u_N).

For any 0<a<1, intersect the relative perturbation subspace with [-a,a]^N. A vertex saturates at least dim V coordinates, since otherwise a nonzero subspace direction vanishing on those coordinates permits opposite feasible perturbations. Both signs of that vertex produce positive laws p^+,p^- in the same fiber. Convexity of x log x gives

    (D_2(p^+||u_N)+D_2(p^-||u_N))/2
       >= (dim V/N)[1-h_2((1+a)/2)].

Under the common limiting state law the two accuracy intervals for u_N and either perturbed law cannot be disjoint, because each has probability at least 1-delta>1/2. The inherited Abel-limit argument transfers the asymptotic criterion to this law. Therefore |c| times the displayed divergence lower bound cannot exceed 2 epsilon. Let a increase to 1 without taking any boundary-state-law limit. Rearrangement gives (1). When d-S+1<=0 the inequality already holds. QED.

The upper construction is the reverse hierarchical theorem, specialized to a coarse partition of one cell for each marginal. With F the sum of the cell counts of the active partitions and C=sum |c_j|, it supplies O_{epsilon,delta,C}(F) states and uniform O_{epsilon,delta,C}(F) sufficient sample time. These two statements retain the original one-sample and ordinary-time contract.

The lower certificate is meaningful when d is a positive fraction of N and |c| is bounded below. It can fail if other marginals already determine the full selected law, or if the discrete coefficients cancel. Rank computation for supplied Y and explicit membership tables is ordinary exact rational linear algebra on a 0/1 matrix; finding Y is a separate formation problem. A rank bound may instead be proved symbolically via a known kernel subspace, without forming a matrix. N cannot exceed the number of input symbols. This is not a reduction from the dimension of an arbitrary feature space to bit-time complexity.

## 2. A closed interaction-space formula for product alphabets

Fix d_0>=1 variables with alphabets X_i of cardinalities n_i>=2. Their joint sample is iid, with arbitrary unknown joint law on the full product. For a fixed finite family of subsets T of [d_0], let X_T denote the corresponding marginal tuple. Merge repeated subsets and drop the empty subset, whose entropy is zero. Set

    G(p) = sum_{T nonempty} c_T H(X_T),   with not all c_T zero,
    N_T = product_{i in T} n_i,
    N_* = max_{T:c_T != 0} N_T,
    F = sum_{T:c_T != 0} N_T.

The upper construction gives O_{epsilon,delta,C}(F) states and sufficient samples. For any inclusion-maximal active S (c_S !=0, with no active strict superset), restrict the variables outside S to fixed values. On this subalphabet Y=product_{i in S} X_i, the induced discrete coefficient is exactly c_S: a set T contains S precisely when T intersect S = S, and only S itself is active with this property. Other induced marginals correspond to proper intersections T intersect S, with induced coefficients

    a_V = sum_{T:T intersect S = V} c_T,   V proper subset of S.

Discard zero a_V and the empty V, but always retain the normalization constraint. Define the downward-closed family

    D_S = {empty set} union {U subset of V : V proper subset of S, a_V != 0}.

For each i in S, decompose the real functions on X_i into constants and its zero-sum subspace E_i, with dim E_i=n_i-1. Under the uniform product inner product, the full function space decomposes into the mutually orthogonal direct sum of interaction spaces

    E_U = tensor_{i in U} E_i tensor_{i in S\U} span(1),
    U subset of S.

A perturbation has zero V-marginal if and only if its orthogonal projection onto functions depending only on V vanishes; that subspace is the direct sum of E_U for U subset of V. Indeed, summing over coordinates outside V kills precisely the terms with a zero-sum factor outside V, while the other terms are scaled by the number of summed coordinates. The normalization constraint is the constant interaction U=empty. Consequently the marginal-fixed perturbation dimension is exactly

    Ddim(S) = sum_{U subset of S, U not in D_S} product_{i in U}(n_i-1).       (2)

In particular S itself is outside D_S, giving Ddim(S)>=product_{i in S}(n_i-1). Applying (1) gives

    S_machine >= 1+Ddim(S)-2 epsilon N_S/|c_S|.           (3)

One can take the maximum over every inclusion-maximal active S. Formula (2) is exact even when different induced coefficients cancel: these constraints are omitted only after exact coefficient aggregation. Computing (2) by enumerating the subsets of S costs O(2^|S|) terms, which is not a polynomial-in-|S| assertion. For fixed d_0 the cost is constant in the alphabet sizes; the pure-interaction bound requires only the product of |S| explicit factors and no subset enumeration. Full coefficient-input cost and arithmetic bit lengths are charged separately. No assumed interaction-independence of the unknown distribution is used.

### Uniform order theorem for fixed Shannon-linear families

Let d_0 and the nonzero coefficient pattern and values be fixed, independent of the alphabet sizes. Let c_min=min{|c_T|:c_T!=0}>0 and fix

    0 < epsilon < c_min / 2^(d_0+1),   0 < delta < 1/2.

Then in the original finite-state criterion,

    S^*(G; n_1,...,n_d0,epsilon,delta) = Theta(N_*),       (4)

uniformly over all n_i>=2. Moreover there is an estimator achieving this order with a uniform O(N_*) sufficient sample count.

Proof. Every n_i>=2, so any active strict superset has strictly larger alphabet product. An S attaining N_* is therefore inclusion-maximal. By (2), Ddim(S)>=N_* product_{i in S}(1-1/n_i)>=2^(-d_0) N_*. Thus (3) gives a positive constant times N_* under the stated epsilon. The number of active subsets is fixed, so F<=J N_*, and the reverse hierarchy upper bound proves the other direction with sample bound. QED.

This is a single theorem for every fixed nonzero Shannon-linear marginal reader. Entropy, conditional entropy, mutual information, conditional mutual information, total correlation, dual total correlation, co-information and fixed linear combinations of them are instances once their coefficient patterns are specified. The criterion requires joint iid sample access; access to marginals separately is not equivalent. These examples are consequences of the theorem, not automatically separate open problems or independently established resolutions. In the case of two principal variables and one tuple-valued conditioning variable, the earlier row/column fiber bound is recovered by (2), which may allow larger epsilon than the uniform worst-case 2^(-d_0-1) threshold in (4).

If d_0 or the coefficients vary with the alphabet sizes, (1)--(3) remain valid but the constants in (4) need not be uniform. If c_min tends to zero, a small term may lie below the required accuracy and must not be used to claim a constant-fraction lower bound. If a coordinate is restricted to a deterministic copy or other smaller support, the full-product lower argument need not apply. This explicitly excludes a hidden full-product assumption for constrained laws.

## 3. Simultaneous readers and exact linear quotient

The scalar composition proof extends to a fixed number q of bounded scalar outputs, with a precise cost. Suppose for each layer r=0,...,R-1 and coordinate j=1,...,q there is a one-sample homogeneous randomized subroutine, using only fresh iid inputs, which stops almost surely with a fixed terminal decoder estimating z_{rj} in [0,1]. Uniform error alpha with failure at most beta requires at most

    A d_r alpha^(-a) (1+ln(1/beta))^b states,
    D d_r alpha^(-c) (1+ln(1/beta))^e expected samples,

where a,b,c,e>=0 and 1<=d_r<=d_0' 2^(-r). The target vector has coordinates sum_r z_{rj}. All q, constants and exponents are fixed, not growing silently.

Choose an integer k>max(a+q,c,1), and choose positive alpha_0<=1 sufficiently small that (4k+1)alpha_0<=eta. Set alpha_r=alpha_0 2^(-floor(r/k)), and beta_{rj}=delta 2^(-r-2)/q. Process all q coordinates of each layer in order, retaining the q rounded accumulated values and the current subroutine state. Each coordinate is rounded down to its current alpha_r grid when updated after a terminal output clipped to [0,1]. At any stage, each accumulated coordinate is between zero and r+1, on its old or new grid (with alpha_r nonincreasing), so the total number of accumulator tuples is at most (2(r+2)/alpha_r)^q. The component and layer labels belong to disjoint state sets. Redirect terminal transitions to the next subroutine without retaining its old state; if an initial state is already terminal, add one sample-ignoring transition. Initial accumulator is zero. The allocated states are bounded by the sum of

    q A d_r alpha_r^(-a) (1+ln(1/beta_rj))^b (2(r+2)/alpha_r)^q

plus the final grid and boundary overhead. At fixed q and tolerances this is O(d_0'): the summand divided by d_0' is at most a fixed constant times (r+2)^(q+b) 2^(-r[1-(a+q)/k]), a summable sequence. The terminal grid after rounding each coordinate to alpha_0 has at most (1+R/alpha_0)^q states, O(d_0') since R<=1+log_2 d_0' and q is fixed. Time is summed, not multiplied, over the subroutines, giving O(d_0') because k>c. The union of all bad subroutine events has probability <=delta/2, by the fresh input property at each stopping time. On its complement each coordinate's error, including rounding, is <=2 sum_r alpha_r+alpha_0 <=eta. Markov's inequality for the uniform expected completion time gives an ordinary-time uniform success guarantee at every sufficiently large deterministic time, just as in the scalar proof. Absorption, or the rare-reset recurrent variant, requires no additional states beyond these bounds.

For supplied partition entropies H=(H(pi_1(X)),...,H(pi_J(X))), let a fixed finite real coefficient matrix W define a family of readers G=W H. Use an exact row-space basis U of W with rank q, and form a decoder L with W=L U. For q=0 the target is identically zero. Otherwise set amplification K=max(1,max_i sum_j |L_ij|), so that ||L v||_infinity<=K ||v||_infinity. Each basis row is a signed sum of marginal entropies and has the bounded normalized binary layers of the reverse hierarchy. Use the same layer decomposition for all basis rows and the total size envelope F2^(-r), discarding inactive partition columns. Estimate the q basis values to eta=epsilon/K, with the normalization constants of the basis rows charged (take a common upper bound on their absolute coefficient sums). Decode the final estimate by L. The preceding vector theorem shows that for fixed q, coefficient/decoder bounds and tolerances, a single homogeneous machine gives simultaneous sup-norm accuracy epsilon with O(F) states and sufficient samples. Its persistent representation never needs all J individual marginal estimates. For rational W, exact rank, basis and L can be formed by rational Gaussian elimination in polynomial bit complexity in the explicit matrix encoding; coefficient conditioning and decoder output expansion are separate, necessary costs. This is a linear reader quotient for the final-output contract, not a theorem about reconstructing all input distributions or preserving arbitrary future queries.

For a fixed family of product-marginal readers, the matching scalar lower bound applies to each coordinate. In particular with fixed d_0, fixed W nonzero and sufficiently small fixed epsilon as in (4), the simultaneous state order is Theta(max N_T over columns of W with at least one nonzero entry), by choosing a coordinate attaining that maximal active marginal. The order follows from an actual scalar restriction of the simultaneous contract.

### Contrast-reader consequence

Suppose a finite family of entropy-linear scores g_v is indexed by vertices of an undirected graph, and the required readers are oriented edge contrasts g_v-g_u. Let the graph have k connected components on d vertices, including isolated vertices. The exact kernel of its edge-incidence map is the space of vectors constant on each component: equality along all edges implies equality along every finite path, and the converse is immediate. Its rank is therefore d-k. Taking one root in each component, the d-k anchor contrasts g_v-g_root are sufficient for every edge contrast, since an edge difference is the difference of the two anchor contrasts (the root contrast is zero). The sup-norm error amplification is at most 2, regardless of component diameter. The anchor contrasts are themselves Shannon-linear readers, formed by subtracting the supplied score coefficient rows; no unknown entropy estimate is needed to form this program.

With fixed d-k, bounded score coefficients and fixed tolerances, the joint reader theorem applies to these anchor contrasts at epsilon/2; the original contrast contract is preserved with the same O(F) order. This does not claim that d-k is the minimum sufficient dimension on a restricted attainable entropy-score set, nor does it avoid emitting all requested edge answers if they must be materialized. It is an exact ambient linear quotient; rank or output packing must be evaluated separately for a growing family. The construction is consistent with the classical cancellation of common components in pairwise contrasts; no new priority is asserted for the graph rank identity.

## 4. An information-theoretic obstruction to unbounded reader reuse

The fixed-q condition cannot be dropped. On d independent binary coordinates, consider the d outputs H(X_i), and the class of product laws with each marginal either deterministic or a fair bit. All 2^d entropy vectors in {0,1}^d occur. For epsilon<1/2 their closed sup-norm accuracy boxes are disjoint. With deterministic fixed state decoders and any delta<1, every such box must contain at least one output of an allocated state; otherwise the error probability is one at all times on its law. Thus any simultaneous estimator has at least 2^d states, even though each reader separately has a two-symbol alphabet and the total fine-cell count is only 2d. This is an output-packing lower bound and does not depend on acquisition time or dynamic mixing.

More generally, for a randomized fixed decoder at each state and any finite family of Q mutually disjoint success sets, the same argument gives S >= (1-delta)Q. For each target box at least one state's output distribution has success probability >=1-delta (otherwise the maximum over finitely many states is smaller). Assign that box to such a state. Summing over the distinct boxes assigned to a state gives at most one by disjointness. This proves the claimed lower bound. A short exact reader basis, bounded decoder amplification, and the number of distinct required output boxes must be accounted for before promising multiplicative transfer.

## 5. Proof reuse contract and verification debt

The lower proof has three reusable independent interfaces: (i) the fixed-initial Abel fiber under the exact one-sample transition model; (ii) an affine restriction in which all nuisance marginal readers stay constant and a nonzero coefficient times the entropy deficit remains; (iii) a certified dimension bound on that restriction. The upper proof has a separate interface: bounded binary conditional layers, geometric parent-label count, explicit finite-state subroutines with polynomial precision cost, and fresh input at their stopping times. The linear reader quotient adds a formed factorization W=L U with explicit amplification. Each interface is checked per application; failure of any one invalidates that application of the corresponding theorem.

This is a mathematically reusable proof mechanism, not a proof of a universal 1,000-fold acceleration of scientific work. A target having an entropy-like name, a large state dimension or a common formula is insufficient. Every independently proposed problem still requires its exact source statement, model alignment, prior-art assessment, independent review, required formal verification and publication. Reused dependencies should be cited by exact version and not counted as new independent discoveries.

Primary comparator: Berg, Ordentlich and Shayevitz, Memory Complexity of Estimating Entropy and Mutual Information, IEEE TIT 71(5), 3334--3349 (2025), DOI 10.1109/TIT.2025.3547871, arXiv:2406.06312v3, equations (1)--(3), Theorems 1--3, Section VII; actual primary HTML checked. The companion reverse hierarchical manuscript contains its state upper proof and the predecessor affine-fiber proof, including classical uniformity-testing antecedent arXiv:2206.09395. The tensor direct sum above is elementary linear algebra (the standard product-space interaction decomposition); no priority is claimed for that decomposition, rank factorization, packing or the entropy chain rule. Their combination with the finite-state upper and lower mechanisms is the working contribution. Targeted searches did not establish complete novelty. No new distinct problem admissions or resolutions are asserted.

No numerical search, simulation, model execution, new Lean check, solver, or intensive computation was used. This note is a complete written conditional transfer proof with explicit dependencies, pending independent review and formal verification. The companion entropy candidate is not yet a certified solution.

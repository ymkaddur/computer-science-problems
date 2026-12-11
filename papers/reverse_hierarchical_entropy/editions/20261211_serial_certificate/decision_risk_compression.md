# Finite-state compression of every bounded binary decision risk

11 December 2026. Working mathematical proof, separate from the principal CSP-0008 theorem. No kernel certificate or independent review of this new theorem is claimed. This extends the posterior-profile construction at commit fb675d145bd33dedbf6bd2b262ffeb6b4bf907ba. The representation of binary decision risks by cost-sensitive testing functions is classical (Reid–Williamson, JMLR 12 (2011), 731–817); the metric entropy of bounded Lipschitz convex functions is also classical (Bronshtein 1976; Gao–Wellner, Constr. Approx. 46 (2017), 565–592, DOI 10.1007/s00365-017-9387-1). The contribution examined here is an explicit ordinary-time finite-state estimator, including its **intermediate** memory, polynomial expected work, output validity, and matching memory-bit order in the specified regime. No claim of exhaustive priority is made.

## 1. Protected model and result

The input is one iid labeled sample (L,X) in {0,1}×[n] at each ordinary update, of masses p_i/2,q_i/2 for the two labels, for unknown probability vectors p,q. Initialization is fixed; transitions are deterministic and homogeneous in time (the lower bound allows randomized transitions). All state memory and all persistent counters are charged. Every state has a fixed probability-law reader on [0,1] of mean 1/2. The target posterior law is

$$\nu=\sum_{i:m_i>0} m_i\delta_{z_i},\quad m_i=(p_i+q_i)/2,\quad z_i=q_i/(p_i+q_i).$$

For a nonempty finite action set with losses \ell(0,a),\ell(1,a) in [0,1], let f_\ell(z)=min_a[(1-z)\ell(0,a)+z\ell(1,a)]. Its optimal value is R_\ell(\nu)=\int f_\ell\,d\nu. Define the decision discrepancy d_B(\nu,\mu)=sup_\ell |R_\ell(\nu)-R_\ell(\mu)| over all such finite action sets and bounded losses. Infinite nonempty action sets give the same supremum: partition the square of loss pairs into finitely many cells of diameter tending to zero and choose one existing action from each occupied cell. Their finite lower envelopes converge uniformly to the infimum, for both laws.

Let S_B^*(n,\varepsilon,\delta) be the least number of states for risk sup_{p,q} limsup_{t→∞} Pr(d_B(\nu,\hat\nu_t)>\varepsilon)≤\delta in this model with possibly randomized updates and fixed readers. This is a different accuracy contract from estimation in Wasserstein distance in the preceding supplement.

**Theorem.** For 0<\varepsilon,\delta<1, there is a deterministic estimator with

$$S\le n\,2^{O(\varepsilon^{-1/2})}\operatorname{poly}(\varepsilon^{-1},\delta^{-1}),\qquad
T=O(n\varepsilon^{-6}\delta^{-1})$$

and uniform ordinary-time failure at most \delta/2+T/t for every integer t≥1. Here T bounds the expected ordinary absorption time. Every reader is a finite rational posterior law of mean 1/2, not merely an unconstrained list of risk estimates. If \delta∈(0,1/2) is fixed, \varepsilon is sufficiently small, and n≥4 floor(1/(16 sqrt(\varepsilon))), then

$$\log_2 S_B^*(n,\varepsilon,\delta)=\Theta(\log_2 n+\varepsilon^{-1/2}).$$

Thus for *all* bounded binary decision values, reconstructing the full posterior law to the same Wasserstein tolerance is unnecessary: the precision-dependent bit order drops from \Theta(1/\varepsilon) in the preceding stronger metric to \Theta(1/\sqrt\varepsilon) in this metric. No improvement of the joint accuracy exponents of the scalar Shannon estimator is implied by this theorem.

## 2. A complete sufficient representation

For any finite posterior law define the convex call function C_\nu(u)=\int(z-u)_+ d\nu(z), 0≤u≤1. It is nonincreasing, 1-Lipschitz and has endpoints C(0)=1/2,C(1)=0. For finite actions, f_\ell is a piecewise-linear concave function whose slopes lie in [-1,1]. Listing its interior breakpoints v_j gives the exact identity

$$f_\ell(z)=a+bz-\sum_j c_j(z-v_j)_+,\qquad c_j\ge0,\quad\sum_jc_j\le2.$$

Indeed b is the first slope and c_j are the downward slope jumps. For laws with common mean 1/2 the affine terms cancel. Conversely the two-action loss f_u(z)=min((1-u)z,u(1-z))=(1-u)z-(z-u)_+ is allowed: the action loss pairs are (0,1-u) and (u,0). Consequently

$$\|C_\nu-C_\mu\|_\infty\le d_B(\nu,\mu)\le 2\|C_\nu-C_\mu\|_\infty.$$

The upper comparison holds for arbitrary finite action sets and, by the finite approximation argument, also for infinite sets. This does not claim that every bounded Lipschitz score is determined stably with the same error. In particular the Wasserstein reader and its lower bound are for a stronger family.

## 3. Estimate a single call value in ordinary time

Set M to the least power of two ≥64/\varepsilon, h=1/M, R=log_2 M, k=16 M², Q=M, N=ceil(8 Q M²/\delta). All queried dyadic midpoints have denominators dividing M, so ku is integral.

A trial selects a category from one ordinary labeled observation and remembers only its category. Collect k further observations of that category, counting the ones J and rejecting all other symbols by self-loops. Its emitted integer is max(J-ku,0), in [0,k]. For a selected category of positive mass, the conditional count is binomial(k,z_i). The conditional remaining ordinary work for each accepted observation is 1/m_i. This follows by the finite marked-row equations: rejection has weight 1-m_i and leaves a harmonic reader unchanged, while accepted work has unit drift before scaling by 1/m_i. The root selects with probability m_i, so the mean ordinary work is 1+k times the number of positive categories, precisely 1+k|{i:m_i>0}|≤1+nk. Zero parents cannot be selected with positive probability.

At a fixed query u, repeat N fresh trials and divide their integer sum by Nk. The ideal finite independent trial experiment is derived by extending terminal readers backwards through the finite accepted-label recursions, with selection and rejection as above. The corresponding normalized scores lie in [0,1]. Their population mean differs from C_\nu(u) by ≤E|J/k-z_i| averaged over i, hence ≤1/(2 sqrt(k))=h/8. This uses only binomial variance and the 1-Lipschitz hinge. The empirical average has variance ≤1/(4N). By the squared-indicator inequality, its deviation by more than h/4 has probability ≤4M²/N≤\delta/(2Q). Round the average to the nearest multiple of h (fixed tie convention). Except with this probability its error from C_\nu(u) is at most h/8+h/4+h/2<h.

The same estimate holds conditional on every earlier ideal history that selects u, because the next finite product uses the same law, with fresh trials. The query algorithm below makes at most Q queries. A union bound over query positions (conditional on the histories at which they exist) gives total failure probability at most \delta/2. The good event means that every *actually queried* rounded value is within h of its true value, including before any cap/fallback decision. No independence of ordinary waiting times and no external elapsed-time register are assumed.

## 4. Adaptive chords and bounded intermediate code

Start with the exact endpoints (0,1/2),(1,0). Process a binary dyadic interval tree in a fixed order (e.g. the first pending leaf in preorder). At a leaf interval I=[a,b] of depth r<R, query its midpoint m. The rounded endpoint and midpoint values are q_a,q_b,q_m, all integer multiples of h. Define the integer residual

$$e_I=(q_a+q_b-2q_m)/h.$$

Split the interval precisely when e_I>8, retaining q_m as its new vertex; otherwise mark it final, discarding the midpoint value. At depth R mark final without a query. There are at most M-1 queries on every path before any early cap, since this is the number of internal intervals in the full binary tree. Every node and every action is determined by the stored tree, its rational values and the current sample counters.

Write \Delta_I=(C(a)+C(b))/2-C(m)≥0 for true midpoint chord error. For a hinge (z-u)_+ considered as a function of u, the error is zero if z is outside (a,b), and is ≤(b-a)/4 inside. This follows by evaluating the three hinge values; the maximum occurs at z=m. Thus over pairwise disjoint intervals at depth r,

$$\sum_I\Delta_I\le 2^{-r}/4.$$

On the good event |h e_I-2\Delta_I|≤4h. On a nonsplit leaf the midpoint error is ≤6h. The nonnegative concave chord-error function on that leaf is zero at the endpoints; its maximum is at most twice its midpoint value. To verify the last assertion, express the midpoint as a convex combination of a maximizer and the farther endpoint, with coefficient at least one half on the maximizer. Therefore the exact chord interpolation has uniform error at most 12h there. A depth-R leaf has length h and error at most h by Lipschitzness. The true chord interpolant C^* on the final leaf vertices is convex, satisfies all slope bounds, and 0≤C^*-C≤12h.

The essential intermediate-memory bound uses the residuals, not a histogram or an array of all queried values. At depth r let m_r be the number of split nodes already processed and s_r=sum_{I split} e_I. On every prefix of the good event, e_I≥9, so

$$s_r\le M2^{-r}/2+4m_r,\qquad 4m_r\le (4/9)s_r,\qquad s_r\le M2^{-r}.$$

In particular m_r≤2^r and m_r≤s_r. These bounds hold on every partial tree because intervals of the same depth are disjoint.

Encode the rooted binary tree including each leaf status (pending/final) and each split flag using two bits per node in preorder. Encode the positive split residuals in preorder with the binary prefix code that writes floor(log_2 e) zeroes followed by the binary representation of e. Its length is 2 floor(log_2 e)+1. Reconstruction is unique: starting from exact integer endpoint heights M/2 and 0, each split midpoint's integer height is (q_a/h+q_b/h-e_I)/2. Thus we do not store the midpoint coordinates or heights individually; they are recovered from the tree and residuals. Malformed strings or nonintegral reconstructed heights are assigned default transitions.

Put r_0=floor(log_2 M/2). At depth r≤r_0, the total residual-code length is at most

$$2m_r\log_2(1+s_r/m_r)+m_r\le 2^r[7+4(r_0-r)],$$

with the zero-node case interpreted as zero. The first step follows from concavity of log, and m log(1+s/m) is nondecreasing in m for fixed s (differentiate, or use concavity with a zero term). The second uses s_r≤M2^{-r}, m_r≤2^r, and log_2 M≤2r_0+1. The sum of this bound is ≤22·2^{r_0}≤22 sqrt(M), since sum_{j≥0}2^{-j}=sum_{j≥0}j2^{-j}=2. At r>r_0, use log_2(1+e)≤e for integer e≥1; the total length at that depth is ≤3s_r. Its sum is ≤3 M2^{-r_0}≤6 sqrt(M). Likewise the total number of split nodes is at most sum_{r≤r_0}2^r+sum_{r>r_0} M2^{-r}≤4 sqrt(M). A full binary tree with K splits has 2K+1 nodes; its flag cost is at most 16 sqrt(M)+2. The combined code fits B=128 ceil(sqrt(M)) bits, on *every prefix*, not only at termination.

The machine enforces this cap: any update that would exceed B bits goes directly to an absorbing default posterior law of mean 1/2. On the good event the proved bound ensures this cannot happen. This cap is essential; a statistical approximation theorem for terminal outputs alone would not bound the number of intermediate states on erroneous histories. At depth R no new split is allowed. The next queried midpoint is recoverable from the current tree. No stored search stack, external adaptive oracle or variable-length uncharged workspace is used: the finite set of codes of length at most B is part of the allocated carrier, and all code transitions are fixed program data.

## 5. Produce a valid posterior law, not an inconsistent vector

On termination take the sorted leaf vertices t_i and their stored values q_i. Use heights u_i=q_i+h for interior vertices, and the exact endpoints at 0 and 1. Let g be the greatest convex polygonal minorant of the finite points (t_i,u_i), obtained by the lower convex hull: scan in order, and delete an intermediate vertex whenever its left slope exceeds its right slope. Each deletion lowers the previous polygon on the two replaced segments, so preserves the condition of lying below all removed points. At termination the remaining polygon is convex and below every upper point. Conversely any convex function below the original points lies below its chords between remaining vertices, hence below this polygon. The algorithm is rational and has polynomial arithmetic cost in the number of vertices and bit lengths.

On a good history C^*≤g≤C^*+2h. The lower inequality holds because C^* is convex and below all the upper points; the upper follows at original vertices and then by convexity between them. The hull includes the exact endpoints. Since g≥C^*≥1/2-u and g≥0, its first slope is at least -1 and its last slope at most 0. Convexity ensures all intermediate slopes belong to [-1,0]. Thus

$$\|g-C_\nu\|_\infty\le14h.$$

A polygonal convex function with these slopes and endpoints is an exact call function of a rational finite law. If its ordered slopes are s_0,...,s_{v-1}, assign mass 1+s_0 at 0, masses s_i-s_{i-1} at the interior knots, and -s_{v-1} at 1. They are nonnegative, sum to one, and their call function has precisely the given slopes and endpoint at 1, so equals g. Its mean is g(0)=1/2. For every terminal code, check these conditions during table formation and use the fixed default law if invalid. Active readers may also be the default. Thus all readers satisfy the protected output contract even off the good event. The decision discrepancy on the good event is ≤28h<\varepsilon.

## 6. State, work, formation and fixed-time guarantee

The tree-code carrier has fewer than 2^{B+1} possibilities. The current query and its position are determined by the tree; even explicitly allocating a factor M+1 for the dyadic location is harmless. Within a query allocate trial count 0,...,N-1, integer sum 0,...,Nk, and the primitive root or category/accepted-count/ones-count slot. The primitive has 1+n k(k+1)/2 slots; before the next accepted step the ones count is between zero and the accepted count. At the final accepted observation the arithmetic finish map updates the sum, increments a counter, or completes a query and updates the tree. If the tree has no pending query or the cap is exceeded, enter the corresponding absorbing output. These are fixed deterministic maps on the charged carrier, not separate computation using persistent state. Including the output codes and a default output gives at most

$$2^{B+1}(M+1)N(Nk+1)(1+nk(k+1)/2)+2^{B+1}+1$$

allocated states. Unreachable malformed code/phase combinations can go to the default output. This proves the claimed state order. The integers in the maps and rational hull readers have polynomial bit length in M,N,n. Explicit formation can enumerate all state codes and symbol-conditioned transitions, decode each tree, compute its next deterministic map, and form its rational output hull; the work is polynomial in the explicitly allocated table size and the polynomial factors M,N,n (the exponential number of codes is charged). No claim of polynomial formation in 1/\varepsilon without the state-output factor is made. The output law has O(sqrt(M)) knots on good paths and at most O(B) stored vertices for any valid code.

The ideal finite adaptive experiment has at most QN trials. Extend any terminal indicator backwards through the bounded query decision tree and the accepted-label recursions, with each selected-parent harmonic reader. This constructs a [0,1]-valued harmonic reader in the actual ordinary machine, including the cap/fallback outputs. Its starting expectation is the ideal terminal event probability. For ordinary work, the same backward recursion assigns the remaining conditional mean work from future queries, and adds residual accepted work divided by the positive selected mass. The two possible finish branches can have different future costs: extend their respective future-cost values harmonically through the primitive, then add its nonnegative residual-work term. At selection take one plus the average of these values. The marked-row equations give unit ordinary drift on each reachable active state, zero on outputs. Starting work is at most QN(1+nk), since every ideal path has at most QN trials and conditional mean work of each trial is bounded by 1+nk uniformly in its history. One can equivalently prove this by induction on the remaining maximal trial budget. No zero-parent division is made on positive-mass histories.

Let u_t be the actual active mass. Finite prefix telescoping gives sum_{j<t}u_j≤T with T=QN(1+nk); u_t is nonincreasing by absorption, hence u_t≤T/t. Harmonic conservation bounds the probability of the actual ordinary bad event by its ideal terminal bad-event mass plus u_t. The finite adaptive concentration bound above gives \delta/2 for the terminal mass. This proves the stated risk at all t. With Q=M,k=16M²,N=O(M³/\delta), the mean work is O(n M^6/\delta). The construction is deterministic, uses one actual labeled symbol per update, and does not rely on an infinite-time adaptive stopping contract.

## 7. Lower bound: a family of indistinguishable-as-representations targets

For the precision bound take m=floor(1/(16 sqrt(\varepsilon)))≥4, n≥4m. Partition [0,1/2] into m intervals of length 1/(2m) with centers c_i. In each interval choose independently one of two distributions of mass w=1/(2m): either a single atom at c_i, or two equal atoms at c_i±1/(8m). Reflect the chosen configuration in 1/2 to obtain the other half. All 2^m resulting laws have mass one, mean 1/2, and at most 4m atoms. They are realizable as labeled mixtures: for atoms of mass a_i and coordinate z_i set p_i=2a_i(1-z_i), q_i=2a_i z_i, padding zeros. The common mean verifies both probability normalizations.

For two different words choose an interval on which they differ and evaluate the call function at u=c_i. Contributions from all other intervals and reflections agree, because each interval preserves its total mass and first moment and the hinge is affine or zero throughout that interval. The local call difference is w/(16m)=1/(32m²)≥8\varepsilon. The allowed two-action loss f_{c_i} gives the same absolute risk separation. Thus the 2^m target profiles have pairwise d_B distance greater than 2\varepsilon. Any fixed-state reader achieving asymptotic failure below one needs at least one successful output for each law, and no output can be successful for two such laws (triangle inequality). This proves S≥2^m even for randomized transitions and arbitrary fixed output profiles.

For the alphabet bound take q uniform on [n]. From iid p samples, a fixed stochastic row simulates a labeled mixture sample: with probability 1/2 use (0,X), otherwise (1,Y) for uniform Y chosen by private randomness. This consumes one ordinary input per update without extra persistent memory. The binary 0–1 classification Bayes risk is (1-TV(p,q))/2. A reader accurate to \varepsilon≤1/32 thus estimates TV to 2\varepsilon≤1/16; a fixed decision threshold 1/8 distinguishes uniform p from TV(p,q)>1/4 on the good event. The randomized finite-memory uniformity-testing lower bound of Berg–Ordentlich–Shayevitz (COLT 2022) gives Ω(n) states at fixed separation 1/4 and fixed \delta<1/2. The limsup ordinary-time guarantee implies their weaker asymptotic average criterion as well. Hence log_2 S≥Ω(log n) and Ω(1/sqrt(\varepsilon)); their maximum is Ω(log n+1/sqrt(\varepsilon)) up to a constant. The upper bound and fixed \delta prove the claimed order.

## 8. Adversarial scope

* A uniform midpoint grid with spacing sqrt(\varepsilon) cannot control a kink at an arbitrary location: a single unit mass at the interval midpoint has chord error equal to a quarter of its interval length. The adaptive curvature budget, not an assumed smooth second derivative, supplies the improvement.
* Quantized midpoint tests can spuriously split a truly affine interval; the split threshold 8 and per-query error ≤h prevent this on the good event. The hard code cap handles bad histories. A proof that counts only final good outputs would not justify an allocated-state bound.
* Finitely many cost-sensitive testing values approximate all bounded decision risks via the concave slope-jump representation, not via a free oracle for arbitrary score functions. A general Lipschitz score need not be concave and may have large alternating slope variation. Hence the previous Wasserstein packing is not contradicted.
* A convex hull built from noisy midpoint heights alone could have slopes outside [-1,0], or lose the fixed mean. The shifted upper heights and exact endpoints give a valid law on the good event; off it the validity test and default output apply.
* The lower bounds are on memory **bits** in the stated n/accuracy regime, not a product lower bound n·2^{Ω(1/sqrt(\varepsilon))}. Confidence dependence and very small alphabets remain open for this formulation. The label must be observed; unlabeled mixtures do not identify their underlying decision experiment.

## References and evidence boundary

1. T. Berg, O. Ordentlich, O. Shayevitz, [On The Memory Complexity of Uniformity Testing](https://proceedings.mlr.press/v178/berg22a.html), COLT 2022, PMLR 178:3506–3523. Fixed positive separation lower bound. Original abstract and model statement checked in this intervention; exact lower proof attributed.
2. M. D. Reid, R. C. Williamson, Information, Divergence and Risk for Binary Experiments, JMLR 12 (2011), 731–817, [author overview](https://mark.reid.name/blog/information-divergence-and-risk.html). Integral cost-sensitive representation is prior art; the finite slope proof above is supplied independently.
3. F. Gao, J. A. Wellner, [Entropy of Convex Functions on R^d](https://pmc.ncbi.nlm.nih.gov/articles/PMC5894528/), Constr. Approx. 46 (2017), 565–592, §2.2, discussing Bronshtein's classical uniform Lipschitz convex metric entropy. The exponent alone is not claimed new: it concerns possible representations, whereas a finite-state estimator must also acquire and maintain the representation with charged intermediate states. The proof here provides such a constructive code and polynomial ordinary mean work.
4. Earlier C7 posterior-profile and finite harmonic/work proofs at fb675d1, preserved verbatim.

The written theorem and resource analysis await independent review and precise priority comparison. No catalogued problem is declared closed by this supplement.

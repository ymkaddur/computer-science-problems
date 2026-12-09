# Sparse indistinguishability of finite-state experiments: entropy, threshold testing, and shared lower certificates

9 December 2026.
Status: WORKING_PROOF. The independent mathematical review of the specific reverse-hierarchy manuscript is identified separately below. No kernel verification, external priority certification, or canonical problem-status change is asserted.

## 1. Original source and independent audit of CSP-0008

The primary problem is Berg, Ordentlich and Shayevitz (BOS), *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Transactions on Information Theory 71(5), 3334–3349 (2025), DOI 10.1109/TIT.2025.3547871; arXiv:2406.06312v3 (23 April 2025). The actual HTML source, Section I equations (1)–(3), Theorems 1–3, Section II's space-word comparisons, Section V.A's lower-bound argument, and Section VII's explicitly posed further questions were inspected. The model fixes an initial state, a homogeneous possibly randomized update on one iid symbol, and an estimate in [0,log_2 n] attached to each state. The loss is sup_p limsup_t Pr(|estimate(M_t)-H(p)|>epsilon). It imposes no irreducibility condition and no requirement of perpetual adaptation to a changing law. Section VII asks to close the polylogarithmic gap in n and separately asks for the binary test between H(p)=alpha log_2 n and H(p)<=alpha log_2 n-epsilon, 0<alpha<1. The original upper method uses a held symbol, approximate logarithm counters and a separate expectation estimator, with a product of their state counts. The earlier constant-space papers 1911.07976 and 2205.09804 operate in a word/bit model; linear sample dependence at fixed tolerances is not new by itself. Their exact state-count and priority comparison is still to be completed.

The registered CSP-0008 statement fixes epsilon=delta=0.1 and asks for the state order under precisely this model. The independent mathematical review checked the actual 368-line reverse_hierarchical_entropy/main.tex, pinned SHA256 A7B0CFF49D78939C4786CD14EB2C375BE645ADED328AD8647040334B51C3697D. Reviewer identity is preserved in [the provenance record](../../PROVENANCE.md). Favorable scoped review of its main theorem and entropy consequence:

* The conditional binomial plug-in bias follows from expected binary KL divergence and the chi-square upper bound on KL. Endpoint probabilities give zero bias; no hidden positive lower bound on child mass is used.
* Each selecting observation chooses a parent with probability equal to its mass. Accepted fresh observations within a selected positive parent are iid from its conditional law. The expected m/p(U) rejection duration is charged at the actual sample level; its selection-weighted mean is at most m times the number of parents. Zero-mass parents are never selected. Strong Markov freshness at successive stopping times is sufficient even when episode length and output are dependent.
* The complete binary tree for b fine children has height ceil(log_2 b). At reverse layer r the number of allocated parents is 2^(height-r-1)<=b 2^-r, including padding. Within a tagged partition layer these parents are disjoint. The chain rule sums the actual weighted binary entropies; the signed mixture with complement has the stated offset C_- and normalizer C.
* The layer coin bias is at most alpha_r/2; N_r=2 alpha_r^-2(ell+r+3) yields the stated Hoeffding tail. All trials terminate almost surely. The output remains fixed after absorption, and summing the geometric accuracy schedule gives error at most 65 C alpha_0, within epsilon. In the entropy case clipping every state's decoder to the original range preserves the loss guarantee.
* The disjoint union of stage-specific state products counts accumulator indices, the completed-trial and success counts, the tagged parent and both inner counts. It needs no stored independent elapsed time. The O(F alpha_r^-7 P_r/F times polynomial in r,ell) layer estimate and the sum over P_r<=F2^-r give O(F) states at fixed tolerances. The finite terminal expected time is O(F), and Markov's inequality at an arbitrary deterministic ordinary input time gives the required sup/limsup guarantee. The optional fixed reset modification is also mathematically consistent: the geometric-age mixture bounds the bad mass by terminal error plus lambda E T, and the shared reset gives coupling. No reset modification is needed to meet BOS (3).
* The explicit transition rules use only current allocated state, one fresh symbol and fixed random choices. Rational approximations to binary entropy are allowed fixed program constants. The potentially large literal transition-table size, random bits and implementation work remain distinct from the original number of states; the claim is not a hardware performance theorem.

Combining this upper with BOS Theorem 2 at epsilon=delta=0.1 gives Theta(n) in the exact registered order problem. The independent proof below supplies an alternative, stronger state lower bound, removing dependence on the uniformity-testing reduction. In particular the 2025 paper's suggested polylogarithmic necessity in n does not hold for this protected fixed-tolerance contract if the reverse-hierarchy upper bound is accepted. The scoped review found no mathematical obstruction in the main written proof at this exact revision. This is a favorable independent **mathematical** review, not a second distinct formal alignment review, a complete priority audit or promotion to resolution. Exceptional-result publication requirements remain in force.

The harmonic_disagreement_supplement.md (126 lines) was also read. Its rational tail-1/k disagreement representation is exact in natural-entropy units before truncation, and its clipped tail gives the stated uniform bias. The expected acquisition argument cancels the rare-parent mass; shared integer N_r a_r+s is exact because the dyadic grid divides N_r. The allocated trial counter, shared integer, first child bit and hazard counter give the stated exponent-five state upper; the sample bound retains the harmonic logarithm. This supplements rather than changes the original candidate resolution. The separate parity quadrature construction replaces the hazard-length counter by finitely many geometric phases and a parity bit, and replaces the separate trial count by absorbing threshold tests; it trades improved state precision dependence for additional logarithmic sample factors. Neither precision refinement is counted as another entropy-order resolution.

## 2. A general sparse-input indistinguishability theorem

Let there be J finite-state randomized homogeneous machines receiving iid symbols in [n], each with a fixed initial law (a fixed initial state is included) and fixed decoder. For machine j let s_j be the number of states reachable from its initial support using the union of symbol-conditioned transition graphs; s_j<=S_j, the allocated state count. Let p0 have strictly positive coordinates. Fix r additional independent real affine constraints on p, written A p=A p0, besides normalization. Equivalently r can be an upper bound on the rank of the constraint rows modulo the all-ones row. All input laws belong to the probability simplex.

**Theorem 1 (sparse limiting indistinguishability).** There is a probability vector q with
\[
 A q=A p_0,\qquad
 |\operatorname{supp}q|\le k:=\min\left(n,1+r+\sum_{j=1}^J(s_j-1)\right)
\]
such that for every 0<=u<1 the strictly positive input p_u=(1-u)p0+u q has exactly the same fixed-initial Abel limiting state law as p0, for every one of the J machines. Equality is asserted on the positive segment, not at its potentially reducible boundary q. In particular every continuous scalar or vector reader of the input law can be subjected to the same sparse-endpoint obstruction without rederiving the machine-specific lower-bound mechanism.

Proof. For machine j write \(P^{(j)}(p)=\sum_i p_i P^{(j)}_i\). Restrict to its reachable s_j states, which are the same for all positive p. For 0<lambda<1 introduce a proof-only reset with probability lambda to its prescribed initial law xi_j:
\[
 Q^{(j)}_\lambda(p)=(1-\lambda)P^{(j)}(p)+\lambda{\bf1}\xi_j.
\]
It is irreducible on these states for positive p, since every reachable state has a positive path from an initial state and every state can reset. Its unique stationary row vector is
\[
 \pi^{(j)}_\lambda(p)=\lambda\sum_{t\ge0}(1-\lambda)^t\,\xi_j(P^{(j)}(p))^t.
\]
This follows either by multiplying the geometric series or by the fixed reset stationarity equation. The reset is a proof device; no state or clock is added to the original machine.

At fixed lambda, define \(v^{(j)}_i=\pi^{(j)}_\lambda(p_0)P^{(j)}_i\). These vectors lie in the s_j-state probability simplex. The affine list
\[
 b_i=(A_{\cdot i}, v^{(1)}_i,\ldots,v^{(J)}_i)
\]
has affine dimension at most r+sum_j(s_j-1); redundant rows of A can be omitted. Its weighted barycenter using p0 is also represented by some probability q_lambda using at most k input columns. This is the elementary affine dependence elimination/Caratheodory theorem: if more than k positive coefficients remain, choose a nonzero dependence with coefficient sum zero, move until one weight vanishes while keeping all nonnegative, and repeat. Thus A q_lambda=A p0 and all the stationarity expectations \(\sum_i(q_\lambda)_i v_i^{(j)}\) agree with those under p0.

For u<1 the vector p_{\lambda,u}=(1-u)p0+u q_lambda is positive. The reset stationary law at p0 satisfies the exact stationarity equation at p_{\lambda,u}, and uniqueness gives equality of the reset laws. It is not necessary for q_lambda itself to preserve the reachable graph.

Choose a sequence lambda decreasing to zero with q_lambda converging to q. The set of distributions supported on at most k coordinates is closed (a finite union of coordinate faces). Thus the support and affine constraints survive the limit. To justify passage of the reset laws when their input varies, use the Markov chain tree theorem. Each root weight is a finite sum of terms with nonnegative coefficients of the form lambda^a(1-lambda)^(s_j-1-a) times a polynomial in p with nonnegative coefficients. For positive p, the least a with a nonzero total polynomial is independent of p. After division by lambda^a the denominator of the normalized root weights has a strictly positive limit, uniformly bounded away from zero on each compact subset of the positive simplex. The root laws therefore converge uniformly on each such compact subset to their Abel limiting law pi_*^{(j)}(p), which is continuous there. For fixed u<1 the sequence p_{\lambda,u} and its limit p_u stay in one such compact subset because p_{\lambda,u}>=(1-u)p0. Hence pi_*^{(j)}(p_u)=pi_*^{(j)}(p0), simultaneously for all j and every fixed u<1. The same convergent subsequence works for all u because its construction was independent of u. This proves the theorem.

**Interpretation of the asymptotic guarantee.** For any fixed input satisfying a limsup fixed-time failure bound delta, its Abel limiting law has failure probability <=delta: the finite early terms of the geometric sum have vanishing total weight and the sufficiently late terms have failure <=delta+gamma for arbitrary gamma>0. A Cesaro-average criterion implies the same conclusion by elementary Abel summation. Thus for an estimator with failure delta<1/2, two inputs sharing the Abel law cannot have disjoint epsilon-success sets. For a scalar continuous functional F, along the above segment |F(p_u)-F(p0)|<=2 epsilon; taking u to 1 in the functional (not in the state law) gives |F(q)-F(p0)|<=2 epsilon. For binary testing, a strict separation of the two hypothesis sets at q transfers to positive p_u for u sufficiently close to 1. Two different correct decisions would each have common-law probability at least 1-delta>1/2, a contradiction.

The multi-machine statement preserves individual Abel marginals. It does NOT assert equality of their joint law when run in parallel on a shared input. If a joint state reader is protected, treat the joint machine with its actual state count or prove an additional factorization.

## 3. Exact formation of a sparse endpoint for rational machine descriptions

The theorem's limit witness can also be formed without numerical extrapolation when every P_i, xi_j, p0 and A is explicitly rational. (The existence theorem above covers unrestricted real transition probabilities.) Work over rational functions in a formal parameter lambda with the order determined by sign for sufficiently small positive lambda. Compute the rational vectors pi_lambda(p0) by the linear stationary system with normalization, or \(\lambda\xi(I-(1-\lambda)P(p_0))^{-1}\). The inverse exists for 0<lambda<1. Cramer's rule gives rational polynomial numerators and denominators of degrees O(s_j) and polynomial coefficient bit lengths. Determinants can be formed by exact polynomial linear algebra; finite-degree rational sign comparisons use the first nonzero Taylor coefficient at zero.

Construct the equality matrix for sum p_i=1, A p=A p0, and the stationary feature expectations from section 2. Clear the rational-function denominators by polynomial row scalings, which are nonzero in the ordered field. Starting from p0, perform affine-dependence elimination over that field: choose a nonzero kernel vector supported on the current positive coordinates, using an independent column subset and determinants to give polynomial entries of polynomial degree and height in the fixed original matrix. The sum row forces both signs. Move by the minimum ratio p_i/(-h_i) over negative entries h_i. All signs and comparisons are eventual signs near zero, not tests at arbitrary numerical lambda. At least one coordinate becomes exactly zero and no new positive coordinate outside the support appears. Terminate within n eliminations with support at most k.

Bit accounting is essential: maintain one polynomial common denominator for the current coordinates. At each step the denominator is multiplied by one nonzero entry of the polynomial kernel vector (with positive sign chosen near zero); the numerators are updated by the corresponding two products and one subtraction. Since each direction is computed from minors of the fixed cleared input matrix, its degree and coefficient bit lengths have a uniform polynomial bound independent of previous pivots. Degrees add and coefficient log-heights add with the polynomial convolution factor, so after at most n steps all degrees and bit heights remain polynomial. This avoids an uncharged symbolic LP or a growing-precision search. All output coordinates are between zero and one near zero, so their limits are rational and can be found from numerator/denominator leading nonzero coefficients (or zero when the numerator vanishes to higher order). This q is the required endpoint by the same uniform convergence proof. A formed rational-function nonnegative weight vector with the stationary equality identities and a support bound is an exact algebraic witness. Verification checks these polynomial identities and leading-coefficient signs; the general Abel theorem is reused. Explicit transition input may already cost O(n sum_j S_j^2) records; this is a polynomial-bit witness-formation result in that actual encoding, not an efficient recovery algorithm from black-box state observations or a claim that a real-valued kernel is rational.

There is a separate finite-time consequence with more constraints: preserving the entire symbol-averaged transition matrices rather than their stationary expectations requires at most 1+r+sum_j s_j(s_j-1) input support (cap at n), by applying the same affine dependence elimination to the transition entries directly. This preserves the complete state-process law for each machine, with no reset or limit, even at the boundary. The smaller asymptotic support bound does not imply this stronger transient equivalence.

## 4. Consequences for independently posed entropy questions

All logarithms in this section are base two. A distribution supported on at most k points has entropy at most log_2 k, by Jensen (or relative entropy from the uniform distribution on its support).

**Corollary 1 (direct entropy state lower bound, all fixed positive accuracies).** For the BOS entropy-estimation model with delta<1/2,
\[
 S^*(n,\epsilon,\delta)\ \ge\ n\,2^{-2\epsilon}.
\]
Indeed use p0 uniform, J=1 and r=0 in Theorem 1. The endpoint q has support at most S. If S<n 2^-2epsilon, its entropy is strictly less than log_2 n-2epsilon; by continuity a positive p_u has disjoint success intervals from the uniform law, despite identical Abel state law. This lower bound remains meaningful beyond the small-epsilon restriction of the original TV reduction; combine it with the original output-range covering lower bound log_2 n/(2epsilon) when delta<1. The latter follows since the S closed intervals of radius epsilon must cover the continuous entropy range [0,log_2 n]. For every fixed finite epsilon>0 and delta in (0,1/2), the independently reviewed reverse hierarchy gives the matching O(n) upper (and sufficient O(n) samples at fixed tolerances). Thus the registered fixed-tolerance case is included in a stronger working theorem. Joint dependence on epsilon and delta and sample-optimality are separate problems.

**Corollary 2 (BOS Section VII entropy-level hypothesis test).** Fix 0<alpha<1, epsilon>0 and delta<1/2. Test H(p)=alpha log_2 n versus H(p)<=alpha log_2 n-epsilon in the original fixed-initial homogeneous randomized model, requiring asymptotic error at most delta on each promise class. The state complexity is Theta(n) as n grows, with constants depending on the fixed parameters. More precisely, for n>=2 choose the unique w in (0,(n-1)/n) satisfying
\[
 h_2(w)+w\log_2(n-1)=\alpha\log_2 n.
\]
Existence and uniqueness follow from continuity and strict monotonicity on this interval (its derivative is log_2((n-1)(1-w)/w)). Let p0=(1-w,w/(n-1),...,w/(n-1)). It is a strictly positive input in the null hypothesis. In Theorem 1 add the single affine constraint fixing the first mass 1-w. The sparse endpoint has at most S+1 support, one coordinate is necessarily the first, and the remaining normalized conditional distribution has at most S support. Therefore
\[
 H(p_0)-H(q)\ge w\log_2((n-1)/S).
\]
If \(S<(n-1)2^{-\epsilon/w}\), the endpoint gap is strictly larger than epsilon. A sufficiently close positive point on the segment is in the alternative and has the same Abel state law as p0, contradiction. Thus S>=(n-1)2^-epsilon/w. Since 0<=h_2(w)<=1, the defining equality implies w tends to alpha as n grows, proving Omega(n) for every fixed epsilon (not just tiny relative to alpha). The alternative is nonempty for sufficiently large n. For the upper, take the reverse-hierarchy entropy estimator at accuracy epsilon/3 and failure delta and assign each state its fixed decision by threshold alpha log_2 n-epsilon/2. This changes neither update nor state count; success of the original estimate implies success of the promised test. Its uniform ordinary-time sufficient sample bound is O(n) at the fixed parameters. A Cesaro-average testing guarantee is also implied by the fixed-time guarantee. This is a candidate answer to the **separate explicit question in BOS Section VII**, not just a renamed entropy estimator. It needs its own source/novelty and independent verification/admission before counting. The lower proof does not need to construct w rational; the original problem permits arbitrary real input laws, and only the upper's decision threshold is program data.

**Corollary 3 (fixed-tolerance uniformity testing transfer).** For the randomized homogeneous uniformity test of BOS, COLT 2022, distinguish uniform p from TV(p,u)>eta, fixed 0<eta<1 and delta<1/2. Theorem 1 with uniform p0 yields S>=n(1-eta) because a k-support q has TV(q,u)>=1-k/n and a strict gap persists along the positive segment. Conversely Pinsker's inequality gives H(u)-H(p)>2eta^2/ln 2 under the alternative; threshold the reverse-hierarchy entropy estimator at sufficiently small fixed accuracy, for example eta^2/(2 ln 2), to obtain O(n) states and sufficient O(n) samples. This closes the fixed-eta n-order gap of the 2022 randomized model; it does not resolve its full joint n,eta dependence or the deterministic-transition version. Source 2022 uses Cesaro-average testing loss, so the upper's fixed-time limsup suffices and the lower's Abel argument applies. The paper's own lower method is an antecedent, not claimed new.

**Corollary 4 (conditional and mutual information).** For the same finite-state input contract on an n by m joint alphabet, uniform at p0, preserve X marginal for conditional entropy (r=n-1), both X,Y marginals for mutual information (r=n+m-2), or both conditional margins within each of b slices of Z for conditional mutual information (r=b(n+m-1)-1 including the actual fixed slice masses). The reference distributions are uniform on the full joint alphabet of size N. The entropy chain rule gives the relevant absolute functional gap exactly log_2 N-H(q) on these affine slices: for H(Y|X) it is a decrease, for I(X;Y) and I(X;Y|Z) an increase. Consequently
\[
 \begin{split}
 S_{H(Y|X)}&\ge nm\,2^{-2\epsilon}-n+1,\\
 S_{I(X;Y)}&\ge nm\,2^{-2\epsilon}-n-m+2,\\
 S_{I(X;Y|Z)}&\ge bnm\,2^{-2\epsilon}-b(n+m-1)+1 .
 \end{split}
\]
Use the positive segment argument exactly as before. The stated ranks follow by counting independent marginal constraints, including one normalization row before subtracting it; equivalently the free dimension with both margins fixed in each slice is b(n-1)(m-1). For n,m>=2, the first two lower bounds are a positive uniform multiple of nm at epsilon=0.1, and the third is a positive uniform multiple of bnm (since (n+m-1)/(nm)<=3/4). The signed nested-partition upper matches at fixed tolerances and gives the ordinary sample bound. This strengthens the BOS mutual-information lower-bound regime without using an unproved composition of separate marginal machines. These are concrete consequences of the same sparsity theorem. Their status as independently posed questions must be checked individually; no automatic resolution count is assigned.

## 5. Scope, attribution, and research economy

The linear stationary-expectation kernel is established antecedent: BOS, *On The Memory Complexity of Uniformity Testing*, COLT 2022, PMLR 178:3506–3523, Sections 5.2–5.3 (actual PDF text and pages 10–11 visually checked). The earlier method uses a cube-section perturbation and a reducible-chain reduction. The prior affine-fiber lemma in its 2026 working manuscript uses proof-only Abel resets and compactness of kernels; it is credited explicitly. The new deduction replaces the symmetric cube with a sparse simplex-fiber endpoint, preserves arbitrary supplied affine constraints and multiple individual machines, provides a rational-function formation procedure, and transfers the endpoint to strictly positive indistinguishable alternatives without assuming continuity at a reducible boundary. Classical Caratheodory and Markov chain tree theorems are indispensable known ingredients.

Priority investigation: inspected the above BOS primary passages, published DOI record and targeted searches for later linear-state entropy/threshold/uniformity results. No directly matching later theorem was recovered in that targeted search. That is not exhaustive novelty evidence. The 2019/2022 constant-word estimators and later memory-testing literature require continued precise comparison. Candidate threshold test and fixed-tolerance uniformity test must be checked against the entire existing registry and later primary sources before stable IDs are assigned. The universal theorem is not a discovery-time lower bound for general algorithms: the state constraint and iid fixed-initial homogeneous model are essential. No claim follows for time-dependent procedures, free access to past samples, or joint laws of separately run machines unless the actual joint state is charged. No finite-time equality follows from the Abel result alone. No experiments, heavy checks or new formal verification were run.

## 6. Direct occupation–absorption charts without an auxiliary reset

The sparse-endpoint theorem in Section 2 admits a simpler constructive proof. It avoids the reset parameter, uniform convergence over positive compact subsets, and rational-function elimination. The result is a strengthening of the formation method and an alternative proof of the same lower-bound principle, not another resolution of its entropy applications.

**Theorem 2.** In the model of Theorem 1, for a strictly positive reference input \(p^0\), there is an explicitly formable affine chart of normalized nonnegative input laws containing \(p^0\), of codimension at most \(r+\sum_j(s_j-1)\) within the probability simplex. Every strictly positive point of the chart has the same limiting Cesàro state law as the reference for each specified observer. Moreover the expected visits to each transient state, the absorption masses of all closed communicating classes, and their normalized stationary distributions are individually preserved. For explicit rational data the chart, a sparse endpoint and their certificates are obtained in polynomial binary-input time using ordinary finite linear systems and affine-dependence elimination. No parameter-dependent limiting search is required.

**Proof.** For one observer let \(P(p)=\sum_i p_iP_i\) and let \(\xi\) be its fixed initial row distribution. Restrict to the states reachable from its initial support in the union of the symbol-conditioned support graphs. For every positive p this directed graph is the same. Write \(T\) for the transient set and \(C_1,\ldots,C_c\) for the closed communicating classes; their sizes are \(s_j\), and the reachable total is \(s=|T|+\sum_j s_j\). Write \(Q(p)=P(p)_{T,T}\), \(R_j(p)=P(p)_{T,C_j}\), and \(M_j(p)=P(p)_{C_j,C_j}\). Each transient state has a finite positive-probability path into a closed class. At any fixed positive p a common finite power of Q therefore has row sums uniformly below one, proving convergence of its geometric series and invertibility of \(I-Q(p)\). No uniform-in-p bound near the boundary is needed.

Compute
\[
x^0=\xi_T(I-Q(p^0))^{-1},\qquad
\sigma_j^0 M_j(p^0)=\sigma_j^0,\quad \sigma_j^0\mathbf1=1.
\]
Use the empty transient row if T is empty. The normalized stationary vector of each closed irreducible class is unique, including periodic classes. For an input p impose, in addition to nonnegative normalization, the affine constraints
\[
\begin{split}
x^0Q(p)&=x^0-\xi_T,\\
x^0 R_j(p)\mathbf1&=x^0R_j(p^0)\mathbf1\quad(1\le j<c),\\
(\sigma_j^0 M_j(p))_\ell&=(\sigma_j^0)_\ell
\quad(1\le \ell<s_j,\ 1\le j\le c).
\end{split}
\]
The omitted final stationarity coordinate follows by summing each stochastic block's row equations. The omitted last absorption flux follows from
\[
\sum_{j=1}^c x^0R_j(p)\mathbf1
=x^0(\mathbf1-Q(p)\mathbf1)=\xi_T\mathbf1.
\]
Thus the number of constraints besides normalization is at most \(|T|+(c-1)+\sum_j(s_j-1)=s-1\). All are linear in the actual unknown common input law p; the coefficients are formed from the explicit symbol-conditioned matrices at the reference. For every strictly positive p satisfying them, the transient occupation vector is \(x^0\) by invertibility, and the total mass eventually absorbed into class \(j\) is
\[
\beta_j(p)=\xi(C_j)+\sum_{k\ge0}\xi_T Q(p)^kR_j(p)\mathbf1
=\xi(C_j)+x^0R_j(p)\mathbf1=\beta_j(p^0).
\]
The sum counts disjoint exit events, including the initial mass already in that class. The within-class stationary law is exactly \(\sigma_j^0\).

For completeness the limiting law needed by the decision lower bound is obtained directly. With \(\mu_t=\xi P(p)^t\), the Cesàro averages \(\bar\mu_t=t^{-1}\sum_{k<t}\mu_k\) satisfy
\(\bar\mu_tP-\bar\mu_t=(\mu_t-\xi)/t\).
Their transient mass tends to zero and their class masses tend to \(\beta_j(p)\), since the latter masses accumulate exits. Every subsequential limit is stationary and has those same class masses. Stationary uniqueness on each irreducible class forces its coordinates to be \(\beta_j(p)\sigma_j^0\), hence all subsequential limits coincide. This proves convergence and equality of the entire limiting state law. The argument does not assert equality at each ordinary time or equality of the transient process.

For multiple independently specified observers take the intersection of their charts and the extra supplied affine equations \(Ap=Ap^0\). Including normalization, the row rank is at most \(k=\min(n,1+r+\sum_j(s_j-1))\), where here \(s_j\) denotes the total reachable size of observer j. This compact nonnegative equality fiber contains \(p^0\). If its current point has more than k positive entries, choose a nonzero null vector supported on them. Its sum is zero, so it has both signs. Move along it until the first coordinate vanishes while all stay nonnegative. At most n moves give a probability q in the chart supported on at most k entries. Every \((1-u)p^0+uq\) with \(0\le u<1\) is positive and has the reference limiting state laws. No state-graph continuity at q is used. By continuity of the input reader alone, every sparse-endpoint consequence in Section 4 follows. A fixed-time limsup failure bound implies the same bound on limiting Cesàro failure by averaging its eventually bounded tail. The original Cesàro test criterion gives this directly.

For rational formation, the reference systems and chart coefficients have polynomial bit lengths by determinant bounds after clearing input denominators. Reachability and strongly connected components are formed by scanning the actual support matrices. Clear the fixed chart matrix once, and choose integer null directions from minors of its restricted column sets, with uniformly polynomial binary lengths. If the current point has common denominator D, the step at a disappearing coordinate with nonzero direction coordinate h replaces D by at most \(D|h|\); all coordinates remain in [0,1]. At most n steps give polynomial numerator and denominator lengths. Thus both formation and checking use ordinary exact rational linear algebra. The explicit input, including all actual transition entries, is charged. A verifier checks the reachable partition, reference linear equations and normalizations, the formed affine constraints and the sparse endpoint. It need not reconstruct a symbolic reset-limit computation.

The chart is sufficient, not necessarily the entire fiber of identical limiting state laws, and it can have redundant constraints. The worst-case affine dimension bound cannot be improved universally: a machine that stores the group of the most recent symbol for a partition into s nonempty groups has state law equal to the s group masses. Its exact equal-law fiber has codimension s-1. Several machines preserve their individual limiting marginals; a joint decoder requires charging the actual joint state or an additional theorem.

**Antecedents and scope.** Berg–Ordentlich–Shayevitz, *On The Memory Complexity of Uniformity Testing*, COLT 2022, Sections 5.2–5.3, equations (27)–(40), use stationary linear equations for irreducible chains and a reset reduction for reducible machines. The original printed pages 11–13 were checked, including the page images of 11–12. Finite Markov decomposition, occupation fundamental matrices and absorption formulas are classical. The scoped new deduction is the direct combined \(s-1\) constraint budget and rational sparse endpoint for reducible observers; complete priority review is pending. It eliminates the rational-function/reset convergence obligations from this proof of the entropy lower bounds, while retaining the graph decomposition, uniqueness, sparse formation and entropy deficit obligations. See the [finite-state dependency map](../../formalizations/finite_state_dependencies.md) and [finite-law module](../../formalizations/Scientific/Inference/FiniteLaw.lean). Neither the external BOS formalization nor these new candidate statements kernel-certifies this theorem.

## 7. A finite occupation certificate suffices

The inverse argument in Section 6 can be replaced at every candidate input by a direct, reusable certificate. Let \(Q\) be a finite nonnegative substochastic matrix on \(T\), let \(r_i=1-\sum_jQ_{ij}\), and suppose each state in \(T\) has a path of positive \(Q\)-entries to some row with \(r_i>0\). The path may have length zero. Let \(\xi_T\ge0\), and suppose a finite vector \(x\ge0\) satisfies \(x=\xi_T+xQ\). Then
\[
x=\sum_{t=0}^{\infty}\xi_T Q^t.
\]
This assertion includes an empty transient set, for which the sums are empty.

**Proof.** Induction gives the finite identity
\[
v_N+xQ^N=x,\qquad v_N=\sum_{t=0}^{N-1}\xi_T Q^t.
\]
All terms are nonnegative, so \(v_N\) increases coordinatewise and is bounded above by \(x\). Its coordinatewise limit \(y\le x\) satisfies \(y=\xi_T+yQ\), by the finite recurrence \(v_{N+1}=\xi_T+v_NQ\). Put \(d=x-y\). Then \(d\ge0\), \(d=dQ\), and
\[
0=\sum_i d_i-\sum_j(dQ)_j=\sum_i d_i r_i.
\]
Every summand is nonnegative. If \(d_i>0\) and \(Q_{ij}>0\), stationarity gives \(d_j\ge d_iQ_{ij}>0\). Thus positive mass propagates along the specified path to a row with positive leak, contradicting the zero sum. Consequently \(d=0\). The certificate is exact. The same proof identifies \(y\) with the actual expected number of visits before exit, by the nonnegative sum of the time-indexed transient probabilities. No inverse, spectral argument or convergence of all powers of \(Q\) is needed in this verification. The path hypothesis is essential: \(Q=[1]\), \(\xi_T=0\), \(x=[1]\) satisfies the algebraic equation but is not an occupation vector.

**Application to the affine chart.** At the reference, \(x^0\) exists by the finite transient-chain theorem used in Section 6. At every strictly positive candidate \(p\), the graph, including positive exits, is unchanged. The chart supplies \(x^0=\xi_T+x^0Q(p)\) with the same nonnegative \(x^0\); the preceding certificate therefore establishes its occupation identity at once. Class fluxes, fixed stationary distributions and the Cesàro conclusion follow as in Section 6. In particular no continuity of an inverse, kernel or limiting state law at the sparse boundary is required.

For clarity, if the normalized affine constraints on \(n\) probabilities have rank at most \(k\), and a point has support of cardinality \(m>k\), the restriction to those \(m\) columns has a nonzero null vector \(h\) by rank-nullity. The normalization row forces \(\sum_i h_i=0\), so a nonzero \(h\) has both signs. The step \(t=\min_{h_i<0}p_i/(-h_i)>0\) preserves the equations and nonnegativity, creates at least one zero, and leaves previous zero coordinates zero. Repeating decreases the integer support size until it is at most \(k\). The line segment excluding the endpoint is strictly positive and stays in the chart. These statements hold over the reals; for rational data the polynomial bit accounting of Section 6 still applies. No bit-complexity claim about the transcendental entropy-level reference is needed for the real lower bound.

The finite identities, positive-path obstruction and dominated-solution uniqueness are expressed as working Lean declarations in [OccupationChart.lean](../../formalizations/Scientific/Inference/OccupationChart.lean); the support-decreasing pivot, its iteration conditional on the null-direction interface, and positive-segment closure are expressed in [SparseFiber.lean](../../formalizations/Scientific/Inference/SparseFiber.lean). The finite algebra is generic over ordered fields, rather than restricted to rational transition data. These are unverified candidates; real monotone convergence, reference existence, the graph and stationary-law instantiation, rank-to-direction and the entropy estimate still require formal linkage. Classical substochastic-chain and support-reduction arguments are antecedents, not a claim of independent priority. This extension has not received an independent review.

## 8. Feature-count sparsification and explicit positive entropy alternatives

The dependence step in Section 7 need not be developed again in a separate linear algebra library. For a finite alphabet \(I\) and a list \(J\) of features, form the column \(a_i=(1,(A_{ji})_{j\in J})\) in the function space on \(\{\ast\}\sqcup J\). Its dimension is \(|J|+1\). If the positive support \(S\) of a probability vector has more than \(|J|+1\) elements, the indexed family \((a_i)_{i\in S}\) is linearly dependent, even when some columns coincide. Extend a nonzero dependence by zero outside \(S\), and change its sign if necessary so one coefficient is negative. The normalization coordinate gives zero sum, and the other coordinates give zero feature changes. Thus the support-decreasing pivot applies, and induction gives an endpoint of support at most \(|J|+1\). This is the usual Carathéodory argument, specialized to a fixed indexed alphabet and the actual chart equations.

The working module [SparseFiberDimension.lean](../../formalizations/Scientific/Inference/SparseFiberDimension.lean) connects this argument to the exact pinned Mathlib declarations LinearIndependent.fintype_card_le_finrank, Module.finrank_pi, and Fintype.not_linearIndependent_iff, reusing the existing pivot and positive-segment proof. The separate [Carathéodory source](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Analysis/Convex/Caratheodory.lean) supplies the established geometric counterpart; it is not counted as new mathematics. The local candidate proves the row-count version, sufficient for the explicit \(s-1\) chart of Section 6, rather than a stronger bound in terms of its actual rank. Neither local sparse-fiber module has been kernel-checked.

For the intermediate-level promise, the distinguished atom can also be fixed before forming the sparse law. Let \(N=n-1\), let \(w\in(0,1)\) be the unique tail mass on the increasing branch in Corollary 2, and use the reference law \(p^0=(1-w,w u_N)\), where \(u_N\) is uniform. In the actual observer chart, normalization is separate and at most \(s-1\) features are required. On the fixed-atom slice \(p=(1-w,w\rho)\), each chart equation is exactly the corresponding affine equation in the conditional tail law \(\rho\) (subtract the fixed atom's contribution and divide by \(w\)). Apply the feature-count theorem directly on the \(N\) tail symbols to obtain \(\rho_*\) with \(1\le m=|\operatorname{supp}\rho_*|\le s\). This avoids adding a distinguished-atom row and subsequently subtracting its support contribution. The resulting total support is still at most \(s+1\), not a new improvement in its worst-case size.

To exhibit an actual strictly positive alternative without invoking entropy continuity on a zero-coordinate face, take
\[
 \rho_\lambda=(1-\lambda)\rho_*+\lambda u_N,\qquad
 p_\lambda=(1-w,w\rho_\lambda),\qquad 0<\lambda<1.
\]
The law \(p_\lambda\) stays in the chart and has every coordinate positive. Introduce the Bernoulli selector of the mixture solely as an entropy proof variable, not a machine state. The chain rule and nonnegative conditional entropy give
\[
 H(\rho_\lambda)\le h_2(\lambda)
                +(1-\lambda)\log_2 m+\lambda\log_2 N,
\]
where \(h_2\) is binary entropy, with \(-0\log 0=0\). Using \(H(p^0)=h_2(w)+w\log_2 N=\alpha\log_2 n\), we obtain
\[
 H(p^0)-H(p_\lambda)\ge
 w\left((1-\lambda)\log_2(N/m)-h_2(\lambda)\right).
\]
If \(s<N2^{-\varepsilon/w}\), then \(L=\log_2(N/s)\) satisfies \(L>\varepsilon/w\). For \(\lambda=2^{-k}\), \(k\ge1\), the elementary inequality \(-(1-\lambda)\ln(1-\lambda)\le\lambda\) gives \(h_2(\lambda)\le (k+2)2^{-k}\). Choose any integer \(k\ge1\) such that
\[
 2^{-k}(L+k+2)<L-\varepsilon/w.
\]
Such an integer exists by exponential decay. This gives a fully positive \(p_\lambda\) with entropy strictly below \(\alpha\log_2 n-\varepsilon\), and identical limiting Cesàro state law to the reference. In particular the strict separation is derived on the protected input domain without evaluating the state law at the sparse boundary. A fixed decision event would have probability at least \(1-\delta\) at the reference and at most \(\delta\) at the alternative under the very same limiting law. The ordinary-time limsup bound implies these Cesàro bounds by averaging a finite prefix and an eventually bounded tail. They contradict \(\delta<1/2\).

This proves the same finite-\(n\) lower bound of Corollary 2 with explicit positive alternatives and a shorter set of analytic dependencies. Neither the construction of the real reference weight nor the displayed choice of \(k\) is a claimed polynomial-bit algorithm on arbitrary transcendental input data. The separate upper bound is the reverse hierarchical estimator at error \(\varepsilon/3\), thresholded by a fixed state decision. Full kernel linkage of the reference entropy, finite mixture inequality, actual chart and original asymptotic decision contract remains open. This section is a proof refinement, not a new certified problem or priority claim.

## 9. Complete written proof of the intermediate-level state bound

The following gives the end-to-end mathematical argument for CSP-0028 in the source model, including its finite graph and real-limit steps. It incorporates Sections 6–8, the stopped-occupation/trace manuscript's entrance law, and the separately attributed reverse-hierarchical estimator. This is a working mathematical proof, not a completed independent certification or an end-to-end Lean result.

**Theorem 3.** Fix \(0<\alpha<1\), \(\varepsilon>0\), \(0<\delta<1/2\), and \(n\ge2\). Let \(S^*(n;\alpha,\varepsilon,\delta)\) be the least allocated state count of a fixed-initial, homogeneous randomized finite-state machine, using one fresh iid input symbol per transition, with a fixed binary state decision. Require error at most \(\delta\) in the pointwise ordinary-time limsup on each law in the two promises
\[
 H(p)=\alpha\log_2 n,\qquad H(p)\le\alpha\log_2 n-\varepsilon.
\]
Then, with \(w\in(0,(n-1)/n)\) the solution of \(h_2(w)+w\log_2(n-1)=\alpha\log_2 n\),
\[
 S^*(n;\alpha,\varepsilon,\delta)\ge(n-1)2^{-\varepsilon/w}.
\]
For fixed \(\alpha,\varepsilon,\delta\), the order is \(\Theta(n)\) as \(n\to\infty\). The lower bound also holds for the weaker limiting Cesàro error contract. The upper construction below has a uniform \(O(n)\) sufficient ordinary sample count at those fixed tolerances.

### A. Actual reachable graph and a finite reference packet

Write \(K_a(i,j)\) for the conditional probability of a transition \(i\to j\) on symbol \(a\). Private randomization is included in these row-stochastic matrices and no additional random seed is kept without being counted as state. Independence of the next iid symbol and the fresh transition randomness gives the ordinary state transition matrix \(P(p)=\sum_a p_a K_a\). The initial law \(\xi\) is the point mass at the predetermined initial state. For positive \(p\),
\[
 P(p)_{ij}>0\quad\Longleftrightarrow\quad
       K_a(i,j)>0\text{ for some }a.
\]
The forward implication follows because a finite sum of nonnegative terms can be positive only when some term is positive, and the reverse because every \(p_a>0\). Restrict to the set \(U\) reachable from the initial state by these edges, including the initial state. Every outgoing edge from \(U\) stays in \(U\), so this restriction preserves the stochastic rows and every actual ordinary state law. Its size \(s\) satisfies \(1\le s\le S\). It is the same restriction for every positive \(p\).

On \(U\) use the reflexive transitive path relation. Mutual reachability is an equivalence relation, since paths concatenate. Call a vertex terminal when every vertex reachable from it can return to it. This property is constant on mutual-reachability classes and a terminal class is closed under every outgoing edge. To see that each vertex reaches a terminal class, list all vertices of \(U\) once. Begin at the vertex in question; for each listed vertex that is reachable from the current vertex, move to it, and otherwise retain the current vertex. Each move follows reachability, so the final vertex is reachable from the start. If a previously examined vertex \(b\) is reachable from the final vertex, it was reachable at the time it was examined (the final vertex is reachable from the then-current one). At that time the scan moved to \(b\); consequently \(b\) reaches the final vertex. Thus the final vertex is terminal. This proves existence without any numerical transition calculation. A path from a nonterminal vertex to a terminal one has a first edge into a terminal class, and its preceding part stays nonterminal. In particular every nonterminal vertex can reach a row with a positive exit.

Let \(T\) be the nonterminal vertices and \(C_1,\ldots,C_c\) the terminal classes, with \(c\ge1\). There are no edges from a class to any other part of the partition. All internal class paths stay in that class by closure. Hence the block form \(Q,R_j,M_j\) of Section 6 holds for the *actual* restricted matrix, and each \(M_j\) is a stochastic irreducible matrix. The purely graph-theoretic assertions above are proved in the kernel-checked, Init-only [FiniteReachability.lean](../../formalizations/Scientific/Inference/FiniteReachability.lean): its covering-list theorem does not assume strong connectivity or exclude isolated vertices. The ordered-field mixture and numerical positive-path instantiation are separate formal steps.

Choose any positive reference \(p^0\). If \(T\) is nonempty, choose one finite exit path for each \(i\in T\), let \(L\ge1\) be the maximum of their lengths, and let \(b>0\) be the minimum product of the edge probabilities on those paths at \(p^0\). Such products are positive and at most one. Following the selected path forces exit within \(L\) steps with probability at least \(b\); because the destination class is closed, no later return to \(T\) is possible. Equivalently each row sum of \(Q(p^0)^L\) is at most \(1-b\). For any nonnegative row \(v\) on \(T\), its mass is nonincreasing under multiplication by \(Q\); successive blocks of \(L\) steps multiply that mass by at most \(1-b\). Thus the series \(x^0=\sum_{t\ge0}\xi_T Q(p^0)^t\) converges componentwise, with total at most \(L/b\). Finite sums commute with its limit, giving \(x^0=\xi_T+x^0 Q(p^0)\). For \(T=\varnothing\) take the empty vector, with total zero. This supplies a finite nonnegative reference certificate without forming a matrix inverse.

For each class \(C_j\), a stationary probability row exists: take any probability row supported on the class and Cesàro-average its successive products by \(M_j(p^0)\). These averages lie in a compact finite-dimensional simplex. Their stationarity defect is the difference of two probability rows divided by the number of terms, so every convergent subsequence has a stationary probability limit. Denote one by \(\sigma_j^0\). Some coordinate is positive by normalization. For any stationary nonnegative row \(v\), a positive coordinate \(v_i\) implies \(v_\ell\ge v_i M_{i\ell}>0\) at each positive outgoing edge \(i\to\ell\). Following the internal paths shows that \(\sigma_j^0\) is strictly positive.

### B. The chart and its quantitative ordinary-time law

Choose a representative in each \(C_j\) and designate one class \(C_c\). Use one feature for every transient coordinate \(\ell\), with symbol value \(\sum_{i\in T} x_i^0 K_a(i,\ell)\); one feature for each class \(j<c\), with symbol value \(\sum_{i\in T,\,\ell\in C_j}x_i^0 K_a(i,\ell)\); and one feature for each nonrepresentative class coordinate \(\ell\in C_j\), with symbol value \(\sum_{i\in C_j}(\sigma_j^0)_i K_a(i,\ell)\). The number of features is exactly
\[
 |T|+(c-1)+\sum_j(|C_j|-1)=s-1.
\]
Impose equality of their expectations at \(p\) and \(p^0\) and normalization of \(p\). This is an actual affine constraint matrix in the input probabilities. Its transient equations give \(x^0=\xi_T+x^0Q(p)\). Conservation in Section 7 gives equality of the last class flux, and row stochasticity gives equality of every omitted class stationarity coordinate. These conclusions also hold for empty \(T\), one class, or singleton classes. In particular all \(\sigma_j^0\) remain strictly positive stationary rows of the corresponding blocks at every positive point of the chart.

For such \(p\), write \(v_t=\sum_{k<t}\xi_TQ(p)^k\). The finite certificate identity \(v_t+x^0Q(p)^t=x^0\) bounds all \(v_t\) by \(x^0\), and the sequence increases componentwise. Completeness of the real numbers gives a limit \(y\le x^0\); the identity \(v_{t+1}=\xi_T+v_t Q(p)\) gives \(y=\xi_T+yQ(p)\). The nonnegative difference \(d=x^0-y\) satisfies \(d=dQ(p)\). Conservation yields \(\sum_i d_i(1-\sum_\ell Q_{i\ell})=0\). If \(d_i>0\), stationarity propagates positivity along the transient path to an exit row proved in part A. That exit contributes a strictly positive summand, a contradiction. Thus \(v_t\to x^0\). This is precisely the occupation-certificate argument; it never requires inverting the candidate block.

The absorption mass of \(C_j\) is
\[
 \beta_j=\xi(C_j)+x^0R_j(p)\mathbf 1 .
\]
Indeed at time \(t\) the class mass is the initial class mass plus \(v_t R_j(p)\mathbf1\), since an exit into a closed class cannot leave it. The limit is \(\beta_j\), and conservation gives \(\sum_j\beta_j=1\). The chart fixes these masses, including the last one. Let \(X=x^0\mathbf1\). With \(\mu_t=\xi P(p)^t\) and \(\bar\mu_H=H^{-1}\sum_{t<H}\mu_t\), the average transient mass is at most \(X/H\), and
\[
 \sum_j\bigl(\beta_j-\bar\mu_H(C_j)\bigr)=\bar\mu_H(T)\le X/H .
\]
All summands on the left are nonnegative.

**Quantitative stationary residual lemma.** For a stochastic irreducible block \(M\) on a nonempty finite class \(C\), let \(\sigma\) be a strictly positive stationary probability row. Put \(l=|C|-1\), \(\sigma_{\min}=\min_i\sigma_i>0\) and
\[
 W_{ji}=\sigma_i M_{ij}/\sigma_j,\qquad
 \gamma=\min\{W_{ji}:W_{ji}>0\}.
\]
Every row of \(W\) sums to one, so \(\gamma\in(0,1]\). For an arbitrary signed real row \(v\) on \(C\), let \(r=v-vM\) and \(\eta=\max_j |r_j|/\sigma_j\). Write \(f_i=v_i/\sigma_i\), \(A=\max_i f_i\), \(d_i=A-f_i\). Then \(d_i\ge0\), some \(d_j=0\), and
\[
 \sum_iW_{ji}d_i=d_j+r_j/\sigma_j\le d_j+\eta.
\]
For an edge \(i\to j\), this gives \(d_i\le(d_j+\eta)/\gamma\). Every vertex has a path of length at most \(l\) to a maximum-ratio vertex, since loops in a path can be erased. Induction backwards along that path bounds each \(d_i\) by \(\eta\sum_{k=1}^l\gamma^{-k}\le\eta l\gamma^{-l}\). A singleton class has \(l=0\) and zero deviation. The number \(v\mathbf1=\sum_i\sigma_i f_i\) is a convex combination of the \(f_i\), so
\[
 \|v-(v\mathbf1)\sigma\|_1
 \le l\gamma^{-l}\eta
 \le \frac{l\gamma^{-l}}{\sigma_{\min}}\max_j |r_j|.
\]
For \(r=0\) this also proves uniqueness of the normalized stationary law, and even that every signed invariant row is its scalar multiple.

Apply the lemma to \(v=\bar\mu_H|_{C_j}\). The finite telescoping identity \(\bar\mu_HP-\bar\mu_H=(\mu_H-\xi)/H\) gives
\[
 r=\bar\mu_H|_T R_j(p)+(\xi|_{C_j}-\mu_H|_{C_j})/H,
 \qquad \max_\ell|r_\ell|\le(X+1)/H.
\]
The preceding estimate and the class mass bounds imply
\[
 \left\|\bar\mu_H-(0,\beta_1\sigma_1^0,\ldots,\beta_c\sigma_c^0)\right\|_1
 \le \frac{2X+(X+1)\sum_j l_j\gamma_j^{-l_j}/(\sigma_j^0)_{\min}}{H}.
\]
All constants are finite for the particular positive \(p\). They may be arbitrarily large as \(p\) approaches a boundary; this is neither a uniform mixing bound nor a sample-efficient tester guarantee. The calculation proves the required real convergence without a further compactness argument for each candidate and without an aperiodicity assumption. Most importantly, the vector on the left is the same limiting state law at every positive point of the chart. The quantitative residual lemma also applies to other approximately invariant rows; its proof uses only positivity, finite maxima and paths, not a spectral gap.

### C. The protected entropy promises

Take \(N=n-1\) and the reference \(p^0=(1-w,w/N,\ldots,w/N)\). The function \(h_2(w)+w\log_2 N\) is continuous on \([0,N/n]\), equals zero at zero and \(\log_2 n\) at \(N/n\), and has strictly positive derivative \(\log_2(N(1-w)/w)\) in the interior. This proves existence and uniqueness of the stated \(w\). Fix the first mass; the remaining conditional tail is a probability vector. Its \(s-1\) feature expectations have the same form after subtracting the first contribution and dividing by \(w>0\). The feature-count argument in Section 8, with normalization included once, provides a tail \(\rho_*\) supported on \(1\le m\le s\) symbols with exactly the reference feature expectations. All points \(\rho_\lambda=(1-\lambda)\rho_*+\lambda u_N\) for \(0<\lambda<1\) remain in the fiber and are strictly positive. Thus their full laws \(p_\lambda=(1-w,w\rho_\lambda)\) have the common limiting state law proved in part B.

For completeness the entropy bound on the positive tail follows by considering the joint law of a binary mixture selector \(Z\) and tail symbol \(Y\): \(H(Y)\le H(Y,Z)=h_2(\lambda)+(1-\lambda)H(\rho_*)+\lambda H(u_N)\). Both the chain rule and the inequality hold at zero joint probabilities by the convention \(0\log 0=0\); nonnegativity of conditional entropy proves the inequality. On a support of size \(m\), Jensen for the logarithm gives \(H(\rho_*)\le\log_2 m\). The distinguished atom yields \(H(p_\lambda)=h_2(w)+wH(\rho_\lambda)\). This gives exactly the deficit in Section 8. If \(S<N2^{-\varepsilon/w}\), then \(m\le s\le S\), so \(D=\log_2(N/S)>\varepsilon/w\). For \(\lambda=2^{-k}\), \(h_2(\lambda)\le(k+2)2^{-k}\) since \(-(1-\lambda)\ln(1-\lambda)\le\lambda\) and \(1/\ln2<2\). Exponential decay lets us choose an integer \(k\ge1\) with \(2^{-k}(D+k+2)<D-\varepsilon/w\). Hence \(H(p_\lambda)<\alpha\log_2 n-\varepsilon\), a genuine alternative with full support.

Let \(A\subseteq U\) be the set of states declaring the equality hypothesis. Under the null, \(\limsup_t(1-\mu_t(A))\le\delta\); under the alternative, \(\limsup_t\mu_t(A)\le\delta\). For a bounded real sequence with limsup at most \(\delta\), given any \(\zeta>0\) all sufficiently late terms are at most \(\delta+\zeta\); its finite prefix contributes a vanishing fraction to its averages. Therefore the respective limiting Cesàro probabilities of \(A\) are at least \(1-\delta\) and at most \(\delta\). Part B says these probabilities are equal. Since \(\delta<1/2\), this is impossible. The lower bound follows. It covers the case of an empty alternative automatically (the strict sparsity inequality would then be impossible for \(S\ge1\)). From \(h_2(w)\in[0,1]\) and its defining equality, \(w\to\alpha\) as \(n\to\infty\); hence for fixed parameters the lower bound is linear. The proof uses the real reference distribution only as an existential adversary; it neither requires a rational representation of its entropy nor changes the unknown-law contract.

### D. Matching upper bound and review boundary

Use the reverse hierarchical entropy estimator of the [exact published source](../../papers/reverse_hierarchical_entropy/editions/20261209/main.tex), Theorem 1, with the whole alphabet as the coarse cell and the \(n\) input symbols as fine cells. Its accuracy parameter is \(\varepsilon/3\), coefficient sum is one and confidence parameter is \(\delta\). Its proof uses a padded binary hierarchy with at most \(n2^{-r}\) allocated parent labels at reversed layer \(r\); a single fresh input selects the parent, and a fixed count of subsequent accepted samples supplies iid conditional child bits. The selection-weighted waiting bound is uniform even at rare parents, since a selected parent of mass \(a>0\) costs mean \(m/a\) after selection with probability \(a\), and a zero-mass parent is never selected. Trials use fresh iid observations and private coins after their finite stopping times. The plug-in binary entropy bias is at most \(1/(m\ln2)\); a dyadic output coin approximates it, and Hoeffding controls the fixed trial average. This creates a bounded layer estimate with the accuracy and failure budgets of equations (10)–(11).

The allocated selection and collection states keep the layer, the rounded previous accumulator, trial/success counters, and in a collection state the parent and accepted/child-one counters. No uncharged time counter or parent memory survives a layer. In the exact source's schedule \(\alpha_r=\alpha_0 2^{-\lfloor r/16\rfloor}\), the total rounding and layer-error bound is \(65\alpha_0\le65\min(1,\varepsilon/3)/128<\varepsilon/3\). Summing the allocated state bounds gives a constant (at fixed accuracy and confidence) times \(n\), because the series \(\sum_r(r+1)^3 2^{-r+7\lfloor r/16\rfloor}\) converges. The expected total ordinary sample count is also \(O(n)\), using \(\sum_r(r+1)2^{-r+3\lfloor r/16\rfloor}\); this charges the full rejection waits. Absorption gives a fixed decoder in every state and terminal failure probability at most \(\delta/2\). At every deterministic ordinary time \(t\ge 2T_*/\delta\), where \(T_*\) is the uniform expected completion bound, the error is at most \(\delta/2+T_*/t\le\delta\). There is no algorithmic need to know when absorption has occurred from outside the machine.

Define the test's fixed binary state decision to declare the null exactly when the estimator's stored output exceeds \(\alpha\log_2 n-\varepsilon/2\). On a successful estimate (absolute error at most \(\varepsilon/3\)), its value at a null is at least \(\alpha\log_2 n-\varepsilon/3\), strictly above the threshold; on an alternative it is at most \(\alpha\log_2 n-2\varepsilon/3\), strictly below. Thus all promised inputs satisfy the required risk without adding any states or altering the update. The fixed-tolerance bound follows. Arbitrary real fixed constants are allowed by the mathematical machine model; if a finite rational program representation is desired, a rational threshold inside the strict margin suffices. No uniform bit-complexity claim about arbitrary real tolerance inputs is needed.

The primary statement is Berg–Ordentlich–Shayevitz, [arXiv:2406.06312v3](https://arxiv.org/html/2406.06312v3), equations (1)–(3) and Section VII. The paper explicitly proposes the intermediate-level two-hypothesis test, not only uniformity. This proof retains its ordinary-time asymptotic model. A scoped independent review of the upper source, including the state inventory and zero-mass stopping cases, is [recorded separately](../../peer_review/reverse_hierarchy_threshold_transfer.md). The present author cannot independently review the new lower argument. Earlier reviews concern earlier proof versions, and the new quantitative residual lemma, actual chart and complete assembly need fresh adversarial review. The verified graph theorem is one substantive dependency; the ordered-field and real-analytic instantiation, actual source-law semantics, sparse-fiber kernel, entropy identities and complete decision theorem are not yet locally kernel-verified. No new distinct certified resolution or exhaustive priority claim is asserted.

# Positive interfaces for statistical acquisition and constrained moments

9 December 2026.

The following statements separate state simulation, ordinary-time occupation, and the lift of a constrained experiment. They are exact under their respective hypotheses; none identifies the general cost of discovering an admissible representation with the cost of checking one.

## 1. Active-source and labeled-passive state equivalence

Let there be d finite-alphabet sources with arbitrary unknown laws p^a. A homogeneous randomized S-state active machine in state i chooses source a with fixed probabilities alpha_i(a), obtains one iid observation from that source, and updates by a fixed source-conditioned transition. All persistent data are included in its states. A passive machine receives iid observations (A,X), where A has a supplied strictly positive law lambda and X conditional on A=a has law p^a. Both have a fixed initial state and fixed output decoder. Use the same target and pointwise limsup error criterion, with a supremum over input laws.

**Theorem 1.** Their minimum state counts coincide. If P is the averaged active transition matrix, the passive simulation on the same states has matrix Q=(1-lambda_min)I+lambda_min P, where lambda_min=min_a lambda_a.

Proof. In state i choose a independently according to alpha_i. On passive observation (A,X), update by the active rule only if A=a and a fixed coin of probability lambda_min/lambda_a passes; otherwise hold. Each accepted source has probability alpha_i(a)lambda_min per ordinary transition. Thus acceptance probability is constant, independent of the current state and unknown laws, and the conditional source law of an accepted transition is exactly alpha_i. This proves Q. Its t-th power is the binomial mixture of P^k, with k distributed as Bin(t,lambda_min). For every fixed collection of source laws, mass on any finite set of early k tends to zero, so the active limsup error bound transfers unchanged. Conversely the active machine can select a according to lambda and reproduce the passive kernel exactly. No state was added. This proves equality of the minimax state counts.

For an active absorption algorithm with uniform expected sample bound D, the passive expected absorption time is at most D/lambda_min, by summing conditional geometric waiting means over the next-step-needed events. Terminal error is unchanged. For an active guarantee at every deterministic time k>=T, the passive error is at most that bound plus Pr(Bin(t,lambda_min)<T), so a binomial tail gives sufficient t=O((T+ln(1/eta))/lambda_min) for additional failure eta. This is not equality of sample complexity. The source count and smallest prior are charged.

Apply this to the existing labeled posterior-score estimators. For two equal-prior sources, total variation, squared Hellinger, Jensen--Shannon divergence, half triangular discrimination, and bounded nonaffine convex f-divergences satisfying the stated endpoint conditions retain their matching linear state order at sufficiently small fixed tolerance and uniform sufficient linear observations in the randomized active model. The same transfer applies to a fixed finite number of sources and fixed positive prior under the corresponding positive Jensen-gap hypotheses. An arbitrary bounded continuous score retains its previously proved upper only. Unknown source priors, correlated acquisitions, deterministic action constraints, side information from the act of sampling, and protected joint histories are not covered. The proof is row-wise positive kernel simulation, not an inference from linear rank.

## 2. Temporal sufficiency: the exit kernel and occupation data

Let a finite macro-state set I have entry states e_i in a finite microstate machine. Starting at e_i invokes a subroutine using one ordinary observation per transition, and at its exit reaches e_j. Charge all actual microstates and return-routing labels. A shared phase is allowed only if its return rule is unambiguous without uncounted caller data. Write T_i>=1 for the episode duration, P_ij for the exit probability to j, m_i=E T_i, and

U_i(x)=E sum_{0<=t<T_i} 1{microstate at time t=x}.

The exit itself counts as the next episode's entry. At a fixed input law assume all m_i finite, the embedded matrix P irreducible, and every reachable microstate can exit to an entry almost surely.

**Theorem 2.** With embedded stationary law pi, the ordinary-time stationary distribution is

mu(x)=(sum_i pi_i U_i(x))/(sum_i pi_i m_i).

For bounded payoff f, the exact stationary readout is the same ratio with U_i replaced in the numerator by E sum_{t<T_i} f(x_t). These are also the Abel readouts, including periodic chains.

Proof. Sum the expected one-step change of any test function f over a complete episode. The next-step-needed indicator is determined before the fresh transition; summation is absolutely integrable since f is bounded and m_i finite. The sum telescopes to E[f(e_j)-f(e_i)]. Weight by pi_i. Stationarity pi P=pi cancels the entry and exit contributions, so the displayed normalized occupation measure is stationary for the ordinary microstate kernel. Irreducibility on the actual reachable states follows by concatenating paths to entries and between embedded entries. The finite-chain stationary and Abel theorem completes the proof.

Thus equal exit kernels, holding means, and the occupation rewards of the protected readers suffice for equal ordinary-time stationary readings. Equal exit kernels alone do not suffice: two alternating macro states, one good for one input and one bad for M inputs, have embedded bad share 1/2 but ordinary bad share M/(M+1). The actual finite deterministic cycle ignoring observations realizes this example.

For absorption rather than recurrence, let u_i be the expected number of entries to i before absorption. Conditional expected duration at each requested entry gives E T_total=sum_i u_i m_i. A uniform bound D and terminal error beta give ordinary-time error at most beta+D/t. If the total mean is not uniform, a proof-only abort at a rare phase gives the same inequality plus its abort probability, using the expected truncated duration. No independence of a duration from its own exit is assumed. The downward fractional hierarchy uses this exact device for rare gates and parents.

If all durations are iid and their entire sequence is independent of the embedded transition randomness, with every internal state decoding the old macro state, the stronger deterministic-time mixture over the number of completed episodes is valid by conditioning on the durations. This is the special case used by the fixed-count extraction reflecting-expander test. It fails in general for adaptive rejection lengths or outcome-dependent numbers of extracted bits.

## 3. Constrained moments: a positive-section certificate

Let L=ker B on the actual support face, K=L intersect the nonnegative orthant, and nu,omega,nu-omega in K. Normalize sum nu_i=1. A feasible experiment has finitely many labels (z_l,h_l), z_l in K, 0<=h_l<=1, with sum z_l=nu and sum h_l z_l=omega. The balance constraint is imposed on every label. Let Q:L->R^m be a supplied linear positive reader, Q(K) contained in the nonnegative orthant, and put C=Q(K). The protected losses are sum_l (Qz_l)_j phi_j(h_l). A projected experiment uses y_l in C and the projected moment equations, with the same decoder values.

**Theorem 3.** If a linear section R:span C->L has R(C) subset K, QR=identity, RQnu=nu, and RQomega=omega, every projected experiment lifts labelwise by z_l=R y_l, preserving all protected losses for arbitrary payoff functions. If C is the full nonnegative orthant on the active projected coordinates, these conditions are also necessary for the stronger property that every projected labeled experiment lifts with exactly the same label list and decoders.

Proof. The linear identities recover both original moments and the reader at each label, and positivity gives actual feasibility. The reverse projection is immediate. For necessity on an orthant let t=Qnu>0 on active coordinates and s=Qomega. The feasible projected ray law consists of labeled vectors t_j e_j at decoder s_j/t_j, retaining separate labels even when decoders coincide. A labelwise lift z_j gives section columns z_j/t_j, satisfying precisely the displayed equations. If a projected prior coordinate vanishes all feasible labels vanish there; restrict to the active face. If no protected mass remains, the loss is identically zero, not a nontrivial lift problem. In rational ray/orthant coordinates a section is formed by a finite rational LP with explicit positivity, right-inverse and anchor constraints; this charges the actual input encoding and LP cost.

If C is supplied simplicial and a section exists, unique ray coordinates give its canonical conditional-mean experiment. Splitting each projected label along its rays and merging each ray at its mean preserves both moments and reduces all convex losses with nonnegative reader weights by Jensen. The section lifts the resulting actual optimum. This is the same positive-ray mechanism as in the scalar invisible-pair perspective, now with an exact criterion for when a protected projection is harmless. It does not claim that every projection has a positive section.

Counterexample: B=(1,1,-1,-1), nu=(1,1,1,1)/4, omega=(1/16,3/16,1/8,1/8), Qz=(z_3,z_4). The image is the two-dimensional nonnegative orthant. The projected Jensen law has both visible means 1/2. Every nonzero original balanced label has positive total visible mass, so exact visible Jensen equality forces its decoder to be 1/2. That would imply omega=nu/2, a contradiction. A simplicial image and preservation of two projected moments are insufficient for an original feasible optimizer. The actual original endpoint experiment is feasible.

## 4. Mean-adapted grid certificates without a minimum separation assumption

Let the protected row weights a_j be positive and put t_j=(Qnu)_j, s_j=(Qomega)_j, ell_j=s_j/t_j for active t_j>0. Drop zero-mass rows. Define

Delta(E)=sum_{l,j} a_j (Qz_l)_j (h_l-ell_j)^2,
W=sum_j a_j t_j.

This is the weighted quadratic excess above the protected coordinate Jensen bound; W=0 is trivial. Use a finite grid G containing 0,1 and every distinct ell_j, with maximum adjacent gap d_G. Let V_G be the optimal value of the LP

minimize sum_{g in G,j} a_j (Qz_g)_j (g-ell_j)^2
subject to z_g in K, sum_g z_g=nu, sum_g g z_g=omega.

This compact polytope is nonempty by the original endpoint law. For rational explicit data this is a finite rational LP with O(N|G|) primal mass variables and the original balance/moment rows.

**Theorem 4.** For the unrestricted finite-experiment infimum Delta_*,

Delta_* <= V_G <= Delta_* + min(W d_G^2/4, d_G sqrt(W Delta_*)).

In particular V_G=0 if and only if exact protected Jensen equality is attainable by an original feasible experiment. The grid of the means and endpoints alone has at most m+2 points and already gives this exact zero test. No minimum gap between distinct means or positivity of every individual label's protected mass is required.

Proof. Restriction to grid decoders gives the lower inequality. Replace each original label at h between adjacent grid points l<u by the two barycentric masses (u-h)z/(u-l), (h-l)z/(u-l), with decoders l,u. Labels at grid points are unchanged. This preserves the exact original vector moments and individual cone constraints. In each protected row the increase of squared-distance loss is its mass times (h-l)(u-h), independent of ell_j. This is at most d_G^2/4. Because ell_j is a grid point, min(h-l,u-h)<=|h-ell_j|. The other factor is <=d_G. Sum the increases and apply Cauchy--Schwarz to the nonnegative masses a_j(Qz)_j to obtain the alternative bound d_G sqrt(W Delta(E)). Merging equal-grid labels preserves feasibility. Pass to the infimum. If Delta_*=0 the grid LP has zero value and compactness supplies a genuinely feasible finite attaining law. Invisible labels can be split too; they cost zero and preserve their original first moments. Conversely zero grid value is an actual feasible Jensen law.

Consequently, a positive rational LP certificate V_G gives the nonzero lower bound

Delta_* >= max(0, V_G-W d_G^2/4, min(V_G/2,V_G^2/(4d_G^2 W))).

For the last term either Delta_*>=V_G/2 or the square-root term in the upper bound is at least V_G/2. Any certified lower value of V_G may replace V_G in the lower formula. The grid optimum gives the upper bracket. Refinement decreases the additive error quadratically while retaining the exact Jensen-feasibility test. This is not a polynomial-in-log-precision solution of general continuous nonlinear optimization. It avoids enumeration of all decoder values only for the stated certificate, and formation of an LP optimum is separately charged.

In the counterexample of Section 3 with unit visible weights, the actual minimum visible excess is 1/32. The original left and right total second moments agree by balance; the left Jensen sum is 5/32, the visible right Jensen sum is 1/8. Two labels (1/4,0,1/8,1/8) at 1/4 and (0,1/4,1/8,1/8) at 3/4 attain the lower bound. The mean grid {0,1/2,1} cannot attain zero; linear interpolation of the square on this grid forces total left second moment >=3/16, attained by splitting those two labels. Its visible excess is 1/16. W=1/2 and d_G=1/2, so the elementary grid bracket is exact in this example. This checks the scope against the actual coupled cone, not a different prior or an unconstrained transport model.

## 5. Formal interfaces and proof economy

The finite relative-product propagation is expressed in the accompanying PositiveProductCertificate.lean. Clearing positive denominators converts rational edge factors into natural numerators, with the product of denominators supplying the common path scale. The certificate recurrence

(T,E) maps to (tT, eT+tE)

when a new true factor t and error cap e are prepended. One reverse pass computes the true product and the single-factor error sum; it needs O(k) exact multiplications/additions for k factors, not enumeration of 2^k error monomials. The integer bit lengths and rational scaling remain charged. This is the algebraic core of the downward path error proof, not a mechanization of the unknown real probability law, fractional Stieltjes approximation, stopping-time independence or the entire entropy estimator.

### A shared path-sum certificate

Let a finite directed acyclic graph have nonnegative exact edge weights t_e, approximations a_e, and error caps d_e satisfying 0<=a_e<=t_e<=a_e+d_e. Terminal vertices have supplied nonnegative exact rewards. At each nonterminal vertex v form the following three numbers by one reverse topological pass:

T_v=sum_{e:v->w} t_e T_w,
A_v=sum_{e:v->w} a_e A_w,
E_v=sum_{e:v->w} (d_e T_w+t_e E_w).

At a terminal of reward r initialize (T,A,E)=(r,r,0). By induction, A_v<=T_v<=A_v+E_v. Indeed for each edge, t_e T_w<=a_e A_w+d_e T_w+a_e E_w<=a_e A_w+d_e T_w+t_e E_w, and a_e A_w<=t_e T_w. Sum the nonnegative inequalities. T_v and A_v are the exact and approximate weighted sums over every directed continuation path to a terminal. E_v is a valid joint error bound. This proof includes zero edge weights and exact zero terminals. The accompanying PositiveTreeCertificate.lean factors the finite binary tree case through the same product certificate and a sum rule. It is an uncompiled candidate, as are the new algebraic source and its stochastic bridge.

The graph form evaluates and checks the certificate using O(V+E) exact arithmetic operations on the supplied graph and edge weights, without unfolding shared suffixes. Its correctness follows by the same reverse topological induction, not by verifying each expanded path. Rational input is handled either directly or by clearing a common positive denominator for each layer (pad shorter paths with identity edges). A common denominator formed by a product of the finitely many original edge denominators has bit length bounded by the sum of their bit lengths; terminal denominators and path-length products must also be charged. In the simple layered case of h levels, at most two nodes per level, two outgoing edges per node, and b-bit nonnegative integer edge numerators, all T,A,E have O(h(b+1)+log(h+1)) bits for bounded terminal weights, by the explicit bound on path counts and products. Computing a common rational certificate may need larger bit lengths, but the stated input-based denominator bounds do not assume unit-cost infinite-precision arithmetic.

For example a layered graph with two nodes at every next layer and both possible edges from each current node has 2^h paths and O(h) vertices and edges. An explicit path-by-path certificate needs at least 2^h path entries, whereas the above common suffix certificate needs only O(h) node summaries. This is an exponential reduction in the number of arithmetic records for this specified representation and proof task, not a lower bound against all competing proof systems, nor a measured speedup of scientific discovery. Construction of the node summaries and checking the local edge hypotheses are different costs. Sharing is valid only when the vertices actually have the same continuation weights and terminal contract; differing retained parameters or correlations cannot be identified merely by equal dimensions. Cyclic graphs, signed-error cancellation and arbitrary history-dependent edges are outside this finite positive DAG argument.

The inherited PhaseComposition and ConditionalTreeInformation modules supply checked special finite identities; the general occupation identity still requires the actual stochastic stopping-time bridge. For constrained moments the section constraints are finite positive linear identities; the grid splitting proof is a direct scalar quadratic identity plus a weighted sum and Cauchy--Schwarz, separate from LP formation. These are candidate shared interfaces for later kernel verification, not asserted checked components of the new principal theorems. Exact stochastic, analytic and combinatorial hypotheses remain part of the proof obligations.

Sources and scope: the classical finite-chain occupation argument, constant thinning, positive linear sections and Jensen, the earlier scalar invisible-pair and coupled hinge certificates, and the prior posterior-functional and deterministic hierarchy proofs. The exact active/passive state equivalence and mean-adapted grid bound are the additional consequences proved here. Current primary work on succinct unsatisfiability certificates (G. Katz, arXiv:2612.12743v1, 8 December 2026, Sections 1, 4--5 and 7.2) illustrates the distinction between certificate checking and construction: a short cryptographic argument can require much greater prover work and additional soundness assumptions. Its cryptographic mechanism is not used as a substitute for kernel verification here. No claim is made of general proof-search elimination, universal sufficient rank, independently certified resolution, or measured research acceleration.

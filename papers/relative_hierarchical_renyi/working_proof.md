# Linear-state estimation of every fixed positive-order Renyi entropy

Researcher C (AI-assisted mathematical research), 9 December 2026.
Maturity: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

## 1. Statement and protected contract

Let p be an arbitrary unknown law on [n], observed as an iid sequence. A finite machine starts at a predetermined state, uses one current sample and independent private randomness per time-invariant transition, and has a fixed real decoder on every state. All persistent phase labels and counters are included in the allocated state count. Write

H_rho(p) = log_2(S_rho(p))/(1-rho),  S_rho(p)=sum_i p_i^rho,

for a fixed real order 0<rho<infinity, rho!=1. Shannon entropy is the order-one limit. The performance criterion is the same fixed-initial-state model as Berg--Ordentlich--Shayevitz (BOS), arXiv:2406.06312v3, equations (1)--(3):

sup_p limsup_{t -> infinity} Pr_p(|estimate_t-H_rho(p)|>epsilon)<=delta.

The decoder may be clipped to [0,log_2 n].

**Theorem 1.** At every fixed finite positive order rho, fixed 0<epsilon<1/2, and fixed 0<delta<1/2, the minimum state count for this criterion is Theta(n). For rho!=1 the upper proof below gives, with e=min(epsilon,1),

S <= O_rho(n e^{-6}(1+ln(1/e))(1+ln(1/delta))^2).

It has a uniform finite deterministic ordinary-sample-time guarantee, and its sufficient sample count is polynomial in n at fixed rho,epsilon,delta. For rho>1 the expected stopping-time bound is O_{rho,epsilon,delta}(n^rho); for integer rho>=2 a simpler exact-collision realization improves this to O_{rho,epsilon,delta}(n^{rho-1}), with no extra logarithmic factor in states. None of these sample bounds is claimed optimal. The order-one result is the separate reverse hierarchical entropy theorem, independently favorably reviewed by A at its pinned version.

A fixed signed combination of supplied marginal Renyi entropies, including different fixed finite positive orders, has O(F) state upper bound and polynomial sufficient sample count, where F is the sum of the numbers of cells of the active marginal partitions. The number of terms, absolute coefficient sum, orders and tolerances are fixed. At a single fixed order the active-marginal lower mechanism gives the matching largest-active-alphabet order on fixed full product families, as detailed below.

This extends the reverse-size composition method. It does not invoke a Shannon-type additive chain rule for Renyi entropy, which does not hold in general.

## 2. A finite positive factory for a fractional power

Let 0<theta<1. Set

I_theta = integral_0^infty t^{theta-1}/(1+t) dt,

a finite positive constant. Substitution t=q u for q>0 gives

q^theta = (1/I_theta) integral_0^infty q/(q+t) t^{theta-1} dt
        = integral_0^infty R_t(q) dW_theta(t),
R_t(q) = (1+t)q/(q+t),
dW_theta(t)=t^{theta-1}dt/[(1+t)I_theta].

The measure W_theta has total mass one. At q=0 use R_t(0)=0 for t>0, giving the same identity. At q=1 all R_t=1. Each kernel is in [0,1]. It is nonincreasing in t at fixed q in [0,1]. For 0<t<=t',

R_{t'}(q) >= (t/t') R_t(q).

For q>0 this follows from (1+t')/(1+t)>=1 and (q+t)/(q+t')>=t/t'; at q=0 it is immediate. As t tends to infinity R_t(q) decreases to q. For t>=b, q>=R_t(q)/(1+1/b).

Let 0<eta,gamma<=1/2. Choose a dyadic a in (0,1] with 2a^theta<=gamma/2, for example
a=2^{-ceil(log_2(4/gamma)/theta)},
and b=1/eta. Partition [a,b] into intervals with successive endpoint ratios <=1+eta, using the geometric sequence a(1+eta)^i and clipping the last endpoint to b. Replace all t in (0,a] by a; all t in each middle interval by its upper endpoint; all t>=b by infinity (kernel q). Weight each representative by the corresponding W_theta interval mass. Endpoints of the intervals have zero W_theta mass and may be assigned consistently. The resulting finite mixture f satisfies

0 <= f(q) <= q^theta,
0 <= q^theta-f(q) <= eta q^theta+gamma/2.                (2)

Indeed I_theta>=integral_0^1 t^{theta-1}/2 dt=1/(2theta), so W_theta((0,a])<=2a^theta<=gamma/2. On the other intervals the relative error is at most eta, since 1-1/(1+eta)<=eta. This proves (2). The number of representatives is

O_theta(eta^{-1}[1+ln(1/gamma)+ln(1/eta)]),             (3)

by ln(1+eta)>=eta/2 and the dyadic definition of a. If rational probabilities are needed, decrease each mixture weight to a nonnegative rational lower approximation, so that the sum of removed weights is <=gamma/2. Assign all removed weight to an immediate failure bit. The same lower bound and upper under-approximation hold, with gamma in place of gamma/2 in (2). No renormalization is made that could invalidate the one-sided bound.

For any fixed sigma>0, write sigma=k+theta, k a nonnegative integer, theta in [0,1). To realize an approximation g of q^sigma, first require k independent Bernoulli(q) successes. If theta>0 and they succeed, run the above fractional mixture. If theta=0 use the exact integer test and omit the mixture. Consequently,

0<=g(q)<=q^sigma,
q^sigma-g(q)<=eta q^sigma+gamma.                        (4)

The integer case uses O_sigma(1) states. For the fractional case the state count is bounded by (3) plus the k test states, selection state and terminal routing. The proof does not use a count of the unknown probability.

### Actual conditional race

Suppose C is a supplied child cell of parent U, with p(U)>0, and let q=p(C)/p(U). To obtain a Bernoulli(q) bit, ignore samples outside U and classify the first sample in U by membership in C. For R_t(q), on each ordinary sample, succeed if it lies in C; fail if it lies in U minus C and an independent t/(1+t) coin passes; otherwise repeat. Conditional on the fixed selected cells, the two disjoint exit probabilities per step are p(C) and p(U minus C)t/(1+t). Their ratio gives success probability R_t(q). Mean ordinary duration is the inverse of their sum, at most (1+t)/(p(U)t), and also at most 1/p(C) if p(C)>0. The t=infinity representative is just the ordinary conditional q bit. All extra private choices can use a separate sample-ignoring transition when convenient. An accepted or rejected factory outcome is consumed in the same terminal transition and need not be separately stored.

Thus this is an explicit finite-state implementation for the conditional probability, not an assumed oracle for q. The elementary geometric ratio and integral representation are classical mechanisms. The contribution used below is their combination with the path-dependent relative-error budget.

## 3. Multiplicative upward acceptance and a relative-error law

Pad the n given labels with zero-mass labels to N=2^ceil(log_2 n), n>=2. Use a fixed balanced binary tree of height log_2 N with those labels at the leaves. Every coarser node is a union of leaves. For an arbitrary chosen level with P=2^h cells, regard these cells as the leaves of a tree of height h ending at the single root. Let p_i be their probabilities and S=sum_i p_i^rho. In this section assume either:

- rho>1, b=1, sigma=rho-1: start with a fresh sample and select its containing level cell. Its probability is p_i. Positive selected masses and their ancestors are guaranteed.
- 0<rho<1, b=0, sigma=rho: start by choosing a level cell uniformly using private randomness, consuming one ordinary sample. For this case use a strictly positive law on the padded alphabet, obtained by the controlled internal smoothing in Section 5.

Write Z_b=P for b=0 and Z_b=1 for b=1. For an initially selected cell i, move upwards towards the root. At each current child C with parent U use the factory of (4) for q_C=p(C)/p(U). If it fails, terminate the entire attempt with failure. If it succeeds, discard C and retain only U. At the root terminate successfully. All tests are made with fresh future input, so conditional success probabilities multiply, by independence after finite stopping times. The exact product of the true edge powers along the path is p_i^sigma since p(root)=1. With exact factories the probability of a successful attempt would therefore be

A_true=S/Z_b.                                           (5)

The whole leaf identity need never be retained after its first successful move.

A local tolerance may grow more stringent with height. Count j=1,2,...,h from the starting cells upwards. Each parent at this step contains exactly 2^j starting cells, including padded ones. Fix a requested relative accuracy 0<zeta<=1/2. Choose

eta_j=(zeta/16) 2^{-floor((j-1)/4)},
gamma_j=eta_j 2^{-1-ceil(j|rho-1|)}.                    (6)

Then sum_{j>=1} eta_j=zeta/2. At step j use the factory (4) with these constants.

**Lemma 2 (relative error with forgotten descendants).** The probability A of a successful approximate upward attempt satisfies
(1-zeta) S/Z_b <= A <= S/Z_b,
uniformly in the relevant input laws. For each fixed rho the attempt uses at most
O_rho(P zeta^{-1}(1+ln(1/zeta)))
allocated states, regardless of its height.

Proof. The upper bound follows from the one-sided local approximation. For the lower bound expand the difference of products along each path by telescoping one factor at a time; all approximate factors are nonnegative and at most their true factors. Thus each replaced factor's error may be multiplied by the other TRUE factors to give an upper bound. Multiply by the initial unnormalized selection weight p_i^b (for b=0 this is one). At edge C to U, the eta_j q_C^sigma term contributes at most eta_j p_i^rho. The gamma_j term contributes

gamma_j p_i^b (p_i/p(C))^sigma p(U)^sigma.

For b=1 sum this over starting cells i contained in C:
sum_{i in C} p_i^rho / p(C)^{rho-1} <= p(C),
using rho>1 and sum_i p_i^rho<=p(C)^rho. Sum over C children of U to obtain at most gamma_j p(U)^rho. Also
sum_U p(U)^rho <= 2^{j(rho-1)} S,
by Jensen on each group of at most 2^j starting cells.

For b=0 all masses are positive. Now
sum_{i in C} (p_i/p(C))^rho <= 2^{(j-1)(1-rho)}
by concavity. Sum over two children per U to obtain at most
2 gamma_j 2^{j(1-rho)} sum_U p(U)^rho.
Since rho<1, subadditivity gives sum_U p(U)^rho<=S. In both cases the additive gamma_j contribution to the total (unnormalized) attempt error is therefore <=2 gamma_j 2^{j|rho-1|} S<=eta_j S. The other contribution is <=eta_j S. Sum over j, divide by Z_b, and use (6). In the b=1 case no division by a zero mass is used: paths with zero initial mass are omitted and only positive-mass children can be reached.

For the state count, each current child and its position in the tree determine j, its parent, and every prescribed test constant. There are P/2^{j-1} such children at step j, and (3), (6) give at most O_rho(eta_j^{-1}(1+j+ln(1/zeta))) phase states per child, including integer test count and scale selection. Thus
sum_{j=1}^h O_rho(P 2^{-(j-1)} zeta^{-1} 2^{floor((j-1)/4)}
                         (1+j+ln(1/zeta)))
= O_rho(P zeta^{-1}(1+ln(1/zeta))).
The series converges geometrically, with a polynomial factor in j. At h=0 the root is selected and succeeds in one sample-ignoring transition, with constant state count. No stack of ancestors, original leaf, or product of estimated ratios is retained. End proof.

The relative precision is important: an absolute error at a high node can be amplified by the number of descendants when compared with S. Formula (6) pays exactly for that possibility. The logarithmic complexity of the positive mixture in the additive tolerance gamma_j is why this does not ruin the linear state bound.

## 4. A bounded logarithmic increment without forming either power sum

Consider two adjacent levels, fine with P cells and coarse with P/2 parents. Let S_f,S_c be their power sums. Jensen or subadditivity in each two-child parent gives

2^{1-rho} <= S_f/S_c <= 1      (rho>1),
1 <= S_f/S_c <= 2^{1-rho}      (0<rho<1).

The exact increment
z=(1/(1-rho)) log_2(S_f/S_c)
therefore belongs to [0,1]. Across all adjacent levels its sum is H_rho(p) exactly, since the root has power sum one. This is multiplicative telescoping of positive sums, not an assertion of a conditional Renyi entropy chain rule.

Use the approximate upward attempts of Lemma 2 in a two-event race. At each fresh attempt choose the fine or coarse starting level by a fair private coin, and perform that level's attempt with the same zeta. On failure restart the attempt (no failed-attempt counter); on success return one bit, equal to one for the fine branch. Let A_f,A_c be their success probabilities. The returned bit has mean

theta_hat = A_f/(A_f+A_c).                             (7)

This follows by summing the geometric series of independent failed attempts. Both branch success probabilities are positive by Lemma 2. The branch tag is one bit and is retained only until the attempt terminates. Each new returned bit uses fresh input and coins, so the bits of a fixed layer are iid. Internal durations need not be independent of outputs.

Define kappa=1 for b=1, kappa=2 for b=0. With exact attempt probabilities the bit mean would be theta=R/(1+R), R=S_f/(kappa S_c). It lies in a fixed compact interval [l_rho,u_rho] inside (0,1), obtained by applying t/(1+t) to the above endpoints of R. In particular u_rho<=1/2 and l_rho>0. The target increment is the function
D_rho(theta)=(1/(1-rho))log_2(kappa theta/(1-theta)).
Define D on all of [0,1] by first clipping theta to [l_rho,u_rho]. This gives values in [0,1] and is Lipschitz with constant
L_rho=1/(|1-rho| ln 2 l_rho(1-u_rho)).
Choose a fixed positive integer L>=max(1,L_rho), using a certified integer upper bound for bit-encoded parameters.

By Lemma 2 write A_f=(1-e_f) S_f/Z_b(f), A_c=(1-e_c) S_c/Z_b(c), with e_f,e_c in [0,zeta]. Algebra gives
|theta_hat-theta| = theta(1-theta)|e_c-e_f| /
                         (1-theta e_f-(1-theta)e_c)
                 <= zeta/[4(1-zeta)] <= zeta/2.
No estimate of either denominator or numerator is numerically formed.

For desired local error 0<a<=1 and terminal failure beta in (0,1), choose zeta=a/(4L), and collect exactly
M=ceil(2 L^2 a^{-2} ln(2/beta))
successful race bits. Hoeffding yields
Pr(|empirical mean-theta_hat|>a/(2L))<=beta.
On its complement, |D(empirical mean)-z|<=a/2+L zeta/2<a. This uses only fixed terminal decoder constants for each count, not a stored logarithm of an unknown mass. The state inventory of the subroutine is a completed-bit count i<M, its success count s<=i, the selection/attempt phase, the fixed fine/coarse tag when needed, and the current node with its local factory phase. Redirect the last terminal transition to the output indexed by s. Total allocated subroutine states, including all terminal labels, are
O_rho(P a^{-5}(1+ln(1/a))(1+ln(1/beta))^2).            (8)
Indeed the race itself uses the sum of the two attempt state sets plus constant routing, bounded by Lemma 2; the count factor is at most (M+1)^2. Failed attempts require no additional persistent memory. The root-only branch and zero initial probability cells do not change these bounds.

## 5. Acquisition cost and zero masses

### rho>1 (no smoothing)

For each attempt of Section 3, at any child C the probability that the process reaches it is at most p(C): selection is from p and all prior acceptance probabilities are at most one. Conditional on reaching it, the integer part of the factory has expected duration <=k/p(U); the fractional race, if used, has expected duration <=1/p(C), uniformly in t. Fixed scale selection and routing add at most a constant number of ordinary transitions per edge. Every entered child has p(C)>0. Hence each child's unconditional contribution to expected ordinary duration is at most a constant depending only on rho. Summing over the O(P) children gives E duration=O_rho(P). Crucially this time bound does not require the smallest selected mass or the smallest t to be bounded away from zero.

The successful-attempt probability of either branch is at least (1-zeta)P^{1-rho}, since S_rho of a P-cell probability law is at least P^{1-rho}. For iid attempts of success probability s>0 and integrable duration D, expected total duration until the first success is E D/s: write the sum of the durations of attempted trials, use independence from the events that previous attempts failed, and sum the geometric probabilities. No independence of success and its own duration is needed. Consequently one returned race bit costs O_rho(P^rho) expected ordinary observations uniformly in p. A layer with M bits costs O_rho(M P^rho).

### 0<rho<1 (bounded smoothing)

Here uniform starting choices could otherwise select zero-mass ancestors and never finish. Use the same fixed positive law throughout this marginal's construction:
p'=(1-tau)p+tau uniform_N.
At every transition, independently with probability tau ignore the actual observation and use a privately uniformly chosen padded label; otherwise use the actual label. This creates a fresh iid virtual input with law p', while each transition still consumes exactly one actual observation. It is an allowed sample-conditioned randomized transition, with no free access to the true probabilities. Initial choices of uniform tree nodes are separate fixed coins.

Let e=min(epsilon,1), and choose
b0=min(1/4,e(1-rho)ln(2)/8).
Take a positive dyadic tau no larger than
min(1/2,(b0/N^{1-rho})^{1/rho}/2),
and at least half that bound. Since |x^rho-y^rho|<=|x-y|^rho for 0<rho<1 and x,y>=0 (concave-power subadditivity), and ||p'-p||_1<=2tau, Jensen gives
|S_rho(p')-S_rho(p)| <= N^{1-rho}(2tau)^rho <= b0.
Here S_rho(p)>=1. Thus the relative error is <=b0 and
|H_rho(p')-H_rho(p)| <= 2b0/((1-rho)ln2)<=e/4.
Padding originally with zero probabilities leaves H_rho unchanged.

Every virtual parent has mass at least tau/N. For a fixed layer tolerance zeta let a_min be the minimum of the small-scale endpoints used in its at most log_2 N upward steps (in a root-only branch no such test is needed). The expected duration per attempted upward path is at most
1+O_rho(log_2(N+1)[1+ N/(tau a_min)]).
This follows from the conditional exit floor p(U)t/(1+t) for each race, and the parent floor for any integer tests. This bound holds even without reach-probability averaging. Since S_rho of any P-cell law is at least one, either branch succeeds with probability at least (1-zeta)/P. The expected returned-bit duration is therefore at most
O_rho(P log_2(N+1)[1+N/(tau a_min)]).
All are finite uniform bounds. At the precision schedule in Section 6, tau^{-1} and a_min^{-1} are polynomial in N at fixed rho,epsilon: from (6), gamma_j^{-1} is at most a fixed constant times zeta^{-1}2^{j(|rho-1|+1/4)}, and a_min^{-1} is at most a fixed multiple of the corresponding (4/gamma_j)^{1/theta}, with theta=rho. Also zeta^{-1} is at most a fixed multiple of N^{1/16}, since the outer layer index is at most log_2 N. Thus the total sufficient sample count will be polynomial. No assertion of near-optimal sample complexity is made.

This controlled smoothing is needed here for uniform acquisition from arbitrary laws including zeros. A mere division by p(U)=0 or assuming conditional sampling for zero events would be invalid.

## 6. Reverse-size composition and the actual ordinary-time guarantee

Let R=log_2 N. Index the outer layers r=0,...,R-1 from finest to coarsest; fine parent count P_r=N2^{-r}. Let e=min(epsilon,1). Choose a reciprocal power of two a0 with e/256<a0<=e/128, and set
a_r=a0 2^{-floor(r/16)}, beta_r=delta 2^{-r-2}.
Then sum_{r>=0} a_r=32a0 and sum beta_r=delta/2.

Process the local subroutines from Section 4 in increasing r, using the original law when rho>1 and the virtual law p' when 0<rho<1. Retain one accumulated scalar v_r on the a_{r-1} grid, with v_0=0 and 0<=v_r<=r. At the last successful bit of a subroutine, its decoded estimate zhat_r belongs to [0,1]; replace v_r by
v_{r+1}=a_r floor((v_r+zhat_r)/a_r).
Redirect that final transition to the next layer with all local counters reset. Round v_R down once to the a0 grid, then enter its absorbing output state. The estimate is the output grid index times a0, clipped to [0,log_2 n]. All possible accumulator, layer, subroutine and final labels are counted. The operations performed on transition indices are fixed lookup rules; no accumulated data outside the state is assumed.

On the simultaneous good event the total error to H_rho of the relevant law is <=2 sum a_r+a0<=65a0. The union bound on the conditional local failures uses fresh future inputs at every prior stopping time and gives probability at least 1-delta/2. Add at most e/4 for smoothing in the rho<1 case. Since 65/128+1/4<1, the total error is strictly smaller than epsilon. Clipping cannot increase it.

The number of possible accumulator values during layer r is at most 2(r+1)/a_r. Multiplying (8) by this count and summing gives
S <= O_rho(sum_{r<R} P_r(r+1)a_r^{-6}
                    (1+ln(1/a_r))(1+ln(1/beta_r))^2)
      +1+R/a0
  = O_rho(N e^{-6}(1+ln(1/e))(1+ln(1/delta))^2).
Indeed a_r^{-6}=a0^{-6}2^{6 floor(r/16)} while P_r=N2^{-r}; the logarithmic terms are bounded by their initial values times polynomial factors in (r+1). The resulting series is bounded by a constant times sum (r+1)^4 2^{-5r/8}, which converges. Final grid states are O(N/a0). Since N<2n this proves the state upper bound. Layer and local phases occupy disjoint allocated state sets, making the entire machine homogeneous; there is no external time, growing history or uncounted sample register.

All local races and attempts end almost surely. By the uniform expected-time bounds of Section 5, the total completion time T satisfies E_p T<=T_* for a fixed explicit finite constant independent of p (sum the products of the stated trial counts and time bounds). For rho>1 this is O_{rho,epsilon,delta}(N^rho), since M_r=O_rho(a_r^{-2}(1+ln(1/beta_r))) and the geometric sum has exponent rho-1/8>0. For 0<rho<1 it is polynomial in N at fixed tolerances by the stated bounds on tau^{-1},a_min^{-1},a_r^{-1}; this conclusion does not hide a dependence on min_i p_i. At every deterministic ordinary sample time t,
Pr_p(|estimate_t-H_rho(p)|>epsilon)<=delta/2+T_*/t.
Thus t>=2T_*/delta suffices uniformly. Pointwise eventual absorption also proves the original sup_p limsup_t criterion. No observation only at successful-episode boundaries is assumed.

If a recurrent variant is desired, independently reset every ordinary step with fixed probability lambda<=min(1/2,delta/(4T_*)), chosen within a factor two of this bound, otherwise run the original transition. The stationary law is the geometric-age mixture of the absorbing kernel. Its failure probability is <=delta/2+lambda E T<=3delta/4. The first common reset couples the chain from any initial law to a stationary copy, giving total variation distance at most (1-lambda)^t. Thus t>=lambda^{-1}ln(4/delta) suffices and the reachable chain is irreducible and aperiodic. State count is unchanged. This only concerns a fixed iid input law.

### Integer order: simpler and faster realization

For fixed integer rho=d>=2, take blocks of exactly d fresh observations. A block qualifies if every observation lies in the same coarse parent. Within a qualifying block return one iff all d observations also lie in the same fine child. Reject nonqualifying blocks, and keep drawing independent fresh blocks until one qualifies. Their qualifying probability is S_c>= (P/2)^{1-d}. Conditional on qualification the bit mean is exactly S_f/S_c in [2^{1-d},1]. This statement holds at the boundary without smoothing. Each block needs only its first fine-cell label, a count of the observations in the block and flags for coarse agreement and fine agreement. Always consume all d samples of a block, including after detected disagreement, to maintain the simple iid block proof. A failed block restarts with no failure counter. The local phase state count is O_d(P), and expected returned-bit cost is d/S_c=O_d(P^{d-1}). Estimate the returned Bernoulli parameter with M_r=O_d(a_r^{-2} ln(2/beta_r)) independent returned bits, and use the clipped logarithmic decoder -(log_2 q)/(d-1) on [2^{1-d},1]. All count indices are included as above. Summed allocated states are O_d(n e^{-5}(1+ln(1/delta))^2); expected time sums to O_{d,epsilon,delta}(n^{d-1}) at fixed tolerances. The finite-time and recurrent arguments transfer without alteration. For d=2 this gives simultaneous linear state and sufficient sample count.

This exact collision identity uses disjoint blocks; it does not pretend to evaluate all overlapping collision tuples of a large empirical histogram for free.

## 7. Matching lower bound for all finite positive orders

We use the affine-fiber lemma in the previous manuscript reverse_hierarchical_entropy/main.tex, exact pinned version A7B0CFF49D78939C4786CD14EB2C375BE645ADED328AD8647040334B51C3697D, whose proof has received a favorable scoped independent review by A. It states: in a d-dimensional zero-sum subspace at any positive input p0, an S-state machine has an affine subspace of directions of dimension k>=max(0,d-S+1) whose strictly positive inputs share the Abel limiting state law. The proof handles reducible and periodic machines, via proof-only resets, the leading nonnegative tree coefficient and compact convergence of kernel subspaces. Under the original tail-error criterion with delta<1/2, two inputs in this fiber have targets within 2epsilon. No equality of state laws at a boundary point is asserted.

For p0=uniform on n labels take the zero-sum subspace (dimension n-1), in relative coordinates p_i=(1+v_i)/n. Intersect the fiber directions with [-a,a]^n, 0<a<1. A vertex has at least k>=max(0,n-S) saturated coordinates: otherwise a nonzero direction fixing every saturated coordinate yields opposite small displacements, contradicting extremality. Both p^+ and p^- obtained with opposite signs of the vertex are positive and in the same fiber as p0.

Let
Q_+=S_rho(p^+)/n^{1-rho}, Q_-=S_rho(p^-)/n^{1-rho},
J_a=[(1+a)^rho+(1-a)^rho]/2.
Then (Q_++Q_-)/2 is the coordinate average of the corresponding symmetric powers. For rho>1 convexity gives each term >=1 and each saturated term equals J_a, so some Q>=1+(k/n)(J_a-1). Its entropy deficit from log_2 n is log_2 Q/(rho-1). For 0<rho<1 concavity gives each term <=1 and some Q<=1-(k/n)(1-J_a); its entropy deficit is -log_2 Q/(1-rho). Indistinguishability from uniform implies the appropriate entropy deficit <=2epsilon. Let a increase to one in these scalar inequalities, with J_a tending to 2^{rho-1}. Thus, for rho!=1,
S >= n[1-Lambda_rho(2epsilon)],                         (9)
where
Lambda_rho(x)= (2^{x(rho-1)}-1)/(2^{rho-1}-1) for rho>1,
Lambda_rho(x)= (1-2^{-x(1-rho)})/(1-2^{rho-1}) for 0<rho<1.
When S>=n the inequality is automatic. For every fixed 0<=x<1, Lambda_rho(x)<1. This proves the claimed positive linear lower bound and the order in Theorem 1. The two formulas have limit Lambda_1(x)=x as rho->1, agreeing with the earlier Shannon affine-fiber result. This proof uses only the actual finite-state indistinguishability contract, not unrestricted sample complexity or reconstruction of the entire distribution.

## 8. Transfer to active marginal readers

For fixed supplied marginal partitions (or finite product marginals), a fixed finite list of orders rho_j in (0,infinity), and fixed real coefficients c_j, estimate G=sum_j c_j H_{rho_j}(p restricted to the j-th marginal). Apply the same reverse outer layer index r counted from each marginal's deepest padded level. A marginal with fewer than 2^r+1 padded cells has no active layer then. For order one use the prior bounded binary Shannon increment; for other orders use Section 4 (or integer collision). Each increment is in [0,1], irrespective of the level's alphabet size. Pad each marginal independently to its next power of two and, where required, smooth that marginal using its own fixed private coin; total deterministic smoothing bias is made <=epsilon/4 by dividing the tolerance by C=sum|c_j|. This does not assume a common smoothed law for different marginals. Each subroutine uses fresh original joint observations, maps them to its marginal or independently uses its virtual label.

For concreteness if C>0 normalize signed increments by |c_j|/C, complement a negative term's bounded decoded value (1-z), and include zero increments for absent layers, complementing those too. The summed normalized shift per full layer is C_-/C for C_-=sum_{c_j<0}|c_j|. In each outer layer sequentially process the fixed finite number J of marginal terms; round the accumulated scalar after each term and subtract the known total shift at final decoding. Choose the initial reciprocal-power-of-two tolerance small enough that the sum of J rounding errors and the weighted local errors plus smoothing remains <epsilon/C (e.g. divide the initial a0 by a further factor 4(J+1), rounded down to a reciprocal power of two). Use conditional failure allocations beta_r/J. The accumulator is bounded by r+1 throughout each layer because all normalized terms are nonnegative and weights sum to one. Its grid count is O((r+1)/a_r). The disjoint sequential subroutine states have total local parent count <=2 F 2^{-r} (where F=sum_j original marginal cell counts). No product of the different marginal estimates is stored. The maximum local fixed-order precision exponent and logarithmic factors are finite; the displayed schedule with 16 in the denominator suffices for the exponents here, or increase the fixed grouping length in the abstract composition theorem if using another polynomial-precision primitive. The total state count is O(F) at fixed parameters. Expected acquisition is summed over these terms and remains polynomial in F. A fixed number of simultaneous readers with a formed bounded-conditioned reader basis transfers as in active_marginal_interaction_spaces/working_proof.md, counting the Cartesian product of the fixed number of rounded accumulators and choosing the precision grouping length larger than the total precision exponent.

For a SINGLE fixed order rho and a fixed nonzero Shannon/Renyi-linear marginal family on a full product of d0 fixed variables with alphabet sizes n_i>=2, merge identical marginal coefficients. Let N_* be the largest active marginal alphabet product, choose an inclusion-maximal active marginal S attaining it, and restrict outside variables to fixed values. Its coefficient c_S remains the unique discrete contribution, while all other induced proper marginals are fixed on the associated marginal-kernel subspace of dimension d>=product_{i in S}(n_i-1). This is the same tensor interaction-space certificate of active_marginal_interaction_spaces. On that affine subspace the property change is exactly c_S times the Renyi entropy deficit, up to sign. Repeating (9) with fiber dimension max(0,d-S_machine+1) yields
S_machine >= 1+d-N_* Lambda_rho(2epsilon/|c_S|).
Since d/N_*>=2^{-d0}, choose sufficiently small fixed epsilon such that Lambda_rho(2epsilon/c_min)<2^{-d0}, with c_min the smallest nonzero coefficient magnitude. Then the lower bound is Omega(N_*), and the upper O(F)=O(N_*) for fixed family proves matching order. For rho=1 use Lambda_1(x)=x. No such lower bound is inferred for an arbitrary signed mixture of DIFFERENT orders whose deficits might cancel. No claim is made for distinct nonlinear notions of conditional Renyi entropy or Renyi divergence without checking their actual identities and acquisition requirements. Each independently established original problem remains to be individually matched and assessed.

## 9. Structural necessity, formation and scope

The method does not require exact finite-state fractional powers: that would contradict the elementary rationality barrier. In a finite absorbing Bernoulli(q) factory that terminates almost surely on the open interval, restrict to reachable transient states (the positive-transition graph is fixed on 0<q<1). The success vector solves (I-Q(q))u=b(q), with affine transition entries and invertible transient resolvent at interior q. Therefore its entries and the fixed-start success probability are rational functions of q, even with arbitrary fixed real transition constants. A noninteger q^sigma cannot be such a rational function on the interval: a nonzero rational function at zero has an integer order of vanishing or pole, while q^sigma has noninteger exponent. This is the classical one-variable Mossel--Peres phenomenon, not a new general factory impossibility theorem. The present construction uses only finite controlled approximations. It does not assert an exact multivariate rational-factory converse.

The original fixed-transition state-count model allows fixed real probabilities. For fixed real rho, existence of the stated constants and finite mixtures is sufficient for that contract. For fixed rational rho they can also be formed with rational probabilities: with reciprocal-power-of-two outer tolerances and integer L, (6) uses rational positive tolerances. Choose dyadic scales a by fixed-degree rational power comparisons and rational geometric endpoints, and approximate interval weights from below as in Section 2. Here is an explicit elementary means of forming the latter weights, without numerical search over machines. On [0,1], expand
1/(1+t)=(2/3) sum_{k>=0}[-(2/3)(t-1/2)]^k.
The ratio has absolute value <=1/3 uniformly. Integrate the finite polynomials against t^{theta-1}; each monomial integral is an endpoint power divided by its exponent. On [1,infinity) substitute u=1/t, reducing to the same integrals with exponent 1-theta. The geometric remainder integrated against the endpoint-integrable positive weight is bounded explicitly. For fixed rational theta, the rational endpoint powers are approximable to the requisite absolute precision by rational bisection and fixed-degree power comparisons. Choosing a series degree O_theta(log(1/target_precision)), and sufficiently fine rational endpoint and normalization bounds (I_theta>=1/(2theta)), forms rigorous rational lower weights with sum loss <=gamma/2. Polynomial bit complexity in the explicit grid data and requested logarithmic weight precision follows from finite polynomial expansion, rational arithmetic, the fixed rational exponent and these geometric tails; possible cancellations are handled by working at precision covering the sum of absolute coefficient magnitudes. This is an offline formation procedure, not run here. In the noncomputable real-order case no finite-bit formation assertion is made.

The tree membership map, number of transition constants, explicit transition-table representation, internal randomness and each actual sample acquisition are separate costs. A compact rule specifies the tree and local counters; expanding a literal sample-indexed transition table can be much larger than S. Formation of all fixed rational coins can be charged per representative and per layer; no unknown distribution is supplied. Decoder logarithms may be approximated before rounding with an additional fraction of the existing local error budget, requiring only fixed extra precision. Absorbing decoder clipping does not need a runtime numerical logarithm. Exact arbitrary rational randomization is the model's permitted transition operation; random-bit implementation cost is separate. All state cardinalities include persistent counters; they are not claims of bit-time, physical memory usage or measured speed.

The endpoints rho=0 and rho=infinity are not covered by the fixed-positive-finite-order upper proof. At rho=0 the target log support is discontinuous at boundary laws. For n>=2, epsilon<1/2 and delta<1/2, there is no uniform deterministic finite-time guarantee: a point mass and a distribution with a second positive atom of mass tending to zero have entropy difference one, but their state laws at each fixed time converge to one another by continuity of the finite transition matrix power. For rho=infinity, the affine-fiber lemma still gives S>=n at epsilon<1/2, delta<1/2: if S<n, a nonzero fiber direction scaled to max_i |v_i|=a<1 has one of its two signs attaining probability (1+a)/n, so the min-entropy deficit from uniform is at least log_2(1+a); take a sufficiently close to one. This is only a lower bound. Substituting an order growing with log n changes the constants and precision costs, so the finite-order theorem cannot be used to claim O(n) states at infinity. For finite rho varying with n the dependence on rho must be retained. No changing-distribution, active-query or deterministic-transition assertion is made.

## 10. Scientific sources and maturity

Primary model: T. Berg, O. Ordentlich, O. Shayevitz, Memory Complexity of Estimating Entropy and Mutual Information, IEEE TIT 71(5), 3334--3349 (2025), arXiv:2406.06312v3, equations (1)--(3), Theorems 1--3 and §VII. Their stated logarithmic-gap question concerns Shannon entropy; the exact finite-state Renyi question here is an extension with independently defined target, not a claim that the source explicitly poses all orders.

Primary sample-complexity comparators: Acharya, Orlitsky, Suresh, Tyagi, Estimating Renyi Entropy of Discrete Distributions, IEEE TIT 63 (2017), arXiv:1408.1000v3, introduction, definition and collision/falling-power mechanism; Q. Wang, Settling the Sample Complexity of Renyi Entropy Estimation, arXiv:2610.10389v1 (7 October 2026), Theorem 1.1 and §1.2, claims the sharp unrestricted sample orders for fixed noninteger rho; A. Adibi and P. Krysta, Tight Sample Bounds for Renyi and Min-Entropy Estimation, arXiv:2607.16966 (18 July 2026), introduction and §5, analyses integer collision estimators and growing orders. These works concern unrestricted samples and their own algorithmic access, not an upper bound on the exact number of homogeneous persistent states proved here. At fixed integer d>=2, the classical sample-only order in n is n^{1-1/d}, much smaller than the sufficient O(n^{d-1}) in our simple counted collision machine. The new state theorem is not a sample-complexity improvement or a solution of a previously settled sample-only question. The noninteger sample-complexity theorem is not re-proved.

Factory antecedent: E. Mossel and Y. Peres, New Coins from Old: Computing with Unknown Bias, Combinatorica 25 (2005), 707--724, arXiv:math/0304143. The rationality necessity used here has been directly proved in §9, and the race mixture is explicitly constructed. The 2026 Paes Leme--Schneider note arXiv:2606.29595 identifies a gap in the multivariate converse; no such converse is used. Targeted searches for finite-state Renyi estimators and the actual source contracts did not identify a matching all-fixed-order state theorem, but are not an exhaustive novelty assessment.

The main mathematical reuse is one relative-error bound for sequential multiplicative acceptance with forgotten descendants, combined with one geometric allocation theorem and one affine-fiber obstruction. It extends an entire class without independently estimating every global power sum to a tiny absolute error. All claims remain working proofs. No machine, numerical quadrature, solver, intensive computation or model was executed. No newly compiled Lean declaration, publication or counted independent resolution is asserted. Review should check the one-sided integral approximation, the descendant mass factor in Lemma 2, the branch normalization kappa, fresh attempts and their duration accounting, smoothing bias, every allocated state and the lower-bound dependency. The existing independent A review of the Shannon manuscript is not review of these new results.

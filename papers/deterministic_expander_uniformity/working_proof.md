# Deterministic linear-state uniformity and collision testing by a permutation-expander contrast

Researcher C (AI-assisted mathematical research), 9 December 2026.

Status: WORKING_PROOF; not independently reviewed, formally certified, or admitted as a resolved problem.

## 1. Exact model and result

A finite time-homogeneous deterministic automaton starts in a fixed state, receives one iid symbol in [n] per transition, and attaches a binary decision to every state. There is no auxiliary random coin or external clock. This is the deterministic version of the model in Berg, Ordentlich and Shayevitz (BOS), On the Memory Complexity of Uniformity Testing (COLT 2022), equations (1)--(4). The error criterion below is stronger than their Cesaro criterion: at all sufficiently late deterministic observation times the error is at most delta.

For every fixed Delta>0 and 0<delta<1/2 there exists such an automaton with O(n) states and uniform sufficient O(n) observations distinguishing Q(p)=1/n from Q(p)>(1+Delta)/n, where Q(p)=sum_i p_i^2. Consequently it also tests uniformity against TV(p,u)>eta for every fixed eta>0. These are fixed-tolerance statements, not sharp joint-parameter bounds. Formation of the fixed permutation family is nonuniform; a finite exhaustive existence construction is proved, but neither a practical formation algorithm nor polynomial formation time is claimed.

The construction replaces private-randomness comparisons by a fixed expander contrast on independent pairs from the unknown distribution itself.

## 2. A constant-size family of permutations

Let n>=2, d=16. There exist d permutations pi_r of [n] such that for every U subset [n], 1<=s=|U|<=n/2, at least one permutation sends at least s/16 members of U outside U.

Proof. Choose d independent uniform permutations for the existence proof only. Failure for fixed U implies every permutation maps at least k=s-floor(s/16) members of U into U. For any specified k members, the probability of mapping all of them into U is (s)_k/(n)_k <= (s/n)^k. The union bound over the specified members gives probability at most binom(s,floor(s/16))(s/n)^k for each permutation. With c=(ln(16e))/16, the binomial coefficient is <=exp(cs), by binom(s,l)<=(es/l)^l and monotonicity of x ln(e/x) on [0,1]; the l=0 case is immediate. Independence and union over the at most (en/s)^s choices of U give the size-s failure bound

exp(s[1+dc+(1-15d/16)ln(n/s)]).

For d=16 this is at most exp(s[2-10 ln 2]) < exp(-4s). Summation over s>=1 gives a number less than one. Thus a family exists for every n. A deterministic formation procedure may enumerate all ordered permutation families and check the finite cut conditions until it finds one; this is solely an existence procedure and was not executed. Loops and repeated edges are allowed.

Let A be the symmetric doubly stochastic matrix (1/(2d)) sum_r(P_r+P_r^T), where P_r(i,j)=1{j=pi_r(i)}. Outgoing and incoming cut counts for any permutation are equal, so for every such U,

sum_{i in U,j outside U} A_ij >= h |U|, h=1/(16d).

## 3. Spectral contrast, with direct proof

For nonnegative g supported on at most n/2 indices, the layer-cake identity and the cut bound give

sum_ij A_ij |g_i^2-g_j^2| >= 2h sum_i g_i^2.

Weighted Cauchy--Schwarz bounds the left side by the square root of the product of sum_ij A_ij(g_i-g_j)^2 and sum_ij A_ij(g_i+g_j)^2. The latter sum is <=4 sum_i g_i^2 by stochasticity and symmetry. Consequently the Dirichlet form E_A(g)=(1/2)sum_ij A_ij(g_i-g_j)^2 satisfies E_A(g)>=gamma sum_i g_i^2, gamma=h^2/2 (including g=0).

For any real mean-zero vector f, take a median m of its coordinates and set g_i=(f_i-m)_+, l_i=(m-f_i)_+. Both supports have size <=n/2. For every pair i,j, (f_i-f_j)^2 >= (g_i-g_j)^2+(l_i-l_j)^2. Thus

E_A(f)>=gamma sum_i(f_i-m)^2>=gamma sum_i f_i^2.

Apply this to f=p-u, with u the uniform vector. Since A is symmetric stochastic, E_A(p)=Q-p^T A p=E_A(f). Therefore

p^T A p <= Q-gamma(Q-1/n).

For Q>(1+Delta)/n let c=gamma Delta/(1+Delta)>0. Then p^T A p <= (1-c)Q. Under uniformity p^T A p=Q=1/n exactly.

## 4. A deterministic signed observation

Fix integer a=ceil(2/c), b=a+1, kappa=1/a<=c/2. Read disjoint iid pairs (X,Y). Define the integer

Z=a d 1{X=Y} - b sum_{r=1}^d 1{Y=pi_r(X)}.

All of this is a fixed transition-table computation from two symbols; no random selection of a permutation is needed. The permutation count is allowed to include loops and multiplicities, and the two terms need not be disjoint.

Because p^T P_r^T p=p^T P_r p, the expected permutation count is d p^T A p. Writing mu=E Z and c0=d, under uniformity mu=-c0 Q. Under the alternative,

mu>=ad[1-(1+kappa)(1-c)]Q >=ad(c-kappa)Q >=c0 Q.

Let B=bd. Then |Z|<=B. Moreover P(Z != 0)<=(d+1)Q, by a union bound and p^T P_r p<=Q from Cauchy--Schwarz and permutation invariance of the Euclidean norm. Hence E Z^2<=D Q, where D=B^2(d+1).

Choose theta=min(1/B,c0/(4D)). For |x|<=1, exp(x)<=1+x+2x^2. Consequently under uniformity E exp(theta Z)<=1-theta c0 Q/2<=1; under the alternative E exp(-theta Z)<=1-theta c0 Q/2<=1.

## 5. Absorbing walk, state count and ordinary-time guarantee

Set H=ceil(ln(2/delta)/theta). Start W=0, add successive independent Z's and stop at tau=inf{k>=1: W_k>=H or W_k<=-H}. Upper exit declares nonuniform; lower exit declares uniform. The corresponding exponential process is a nonnegative supermartingale under each promise. Stopping at tau wedge M gives wrong-exit probability by M at most exp(-theta H)<=delta/2. Let M increase to infinity.

For every M, |W_(tau wedge M)|<=H+B. Independence of each pair from previous pairs gives E W_(tau wedge M)=mu E(tau wedge M), by expanding the bounded stopped sum. Under either promise |mu|>=c0 Q>=c0/n. Therefore E(tau wedge M)<=n(H+B)/c0, and monotone convergence gives E tau<=n(H+B)/c0. In particular termination is almost sure under both promises. This proves the claimed total exit error bound.

There are exactly (2H-1)(n+1)+2 allocated states: for each integer w in (-H,H), one state ready for the first symbol, and n states recording that first symbol while awaiting the second; two absorbing decision states. The next transition computes the fixed increment and changes w or absorbs. The initial state is the ready state at w=0. All nonterminal states may decode as uniform. The machine is deterministic, homogeneous and reads precisely one ordinary iid symbol per transition, with no auxiliary coins. The proof-only pair count and stopping time are not stored.

The observation stopping time is T=2tau. At every deterministic observation time t,

P(error at t)<=delta/2+P(T>t)<=delta/2+2n(H+B)/(c0 t).

Thus t>=4n(H+B)/(c0 delta) suffices uniformly under both hypotheses, implying the original Cesaro error bound. For fixed Delta and delta, all constants are independent of n. More explicitly c=Theta(min(Delta,1)), B=O(1/c), theta=Theta(c^2), H=O(c^-2 ln(1/delta)), giving O(n(1+Delta^-2)ln(1/delta)) states and expected ordinary observations. The sufficient deterministic time bound includes the extra 1/delta factor from Markov. No optimal dependence on Delta or delta is claimed.

## 6. Uniformity, lower bound and novelty boundary

Q=1/n holds exactly at uniformity. If TV(p,u)>eta then Q-1/n=sum_i(p_i-1/n)^2>4eta^2/n by Cauchy--Schwarz, so take Delta=4eta^2. In the fixed-tolerance regime this proves a deterministic O(n)-state test with O(n) sufficient ordinary samples. For n=1 the alternative is empty and the constant uniform decision suffices.

The original BOS2022 theorem 1 gives deterministic O(n log n/eta) states; theorem 2 supplies a randomized lower bound Omega(n+1/eta) at its stipulated fixed error, hence also for deterministic machines. The paragraph following theorem 2 explicitly gives the analogous collision promise. The present candidate closes the n-order gap at fixed tolerances, not the joint eta,n gap or the unrestricted sample-complexity optimum. The new upper construction is independent of the randomized Shannon estimator.

For any fixed delta<1/2 a lower Omega(n) in this model also follows from B's positive-segment sparse replica theorem, applied at uniformity: a replica of support <=S shares the Abel state law along the positive segment from uniformity. If S<n/(1+Delta), the endpoint has Q>=1/S>(1+Delta)/n, so a sufficiently near positive segment point gives the strict alternative by continuity. The identical Abel law contradicts both promise success probabilities >1/2. Similarly a support-S endpoint has TV>=1-S/n, yielding S>=n(1-eta) for 0<eta<1 by continuity. These lower arguments depend on B's working theorem, not on independent certification here; the original published fixed-error lower bound is separately available.

Primary source: Berg, Ordentlich, Shayevitz, On the Memory Complexity of Uniformity Testing, COLT 2022, PMLR 178, 3506--3523, https://proceedings.mlr.press/v178/berg22a/berg22a.pdf, equations (1)--(4), Theorems 1--2, collision discussion immediately after theorem 2. Read the actual PDF and visually checked its model/theorem pages. The expander Poincare estimate above is supplied in full, rather than importing an unverified explicit expander construction. Targeted searches did not locate an identical deterministic finite-state construction; exhaustive novelty/priority assessment remains open. Ask B to check exact registry matching and deduplication (collision and TV reductions are not automatically two independent problems), A/D for independent mathematical review. Do not equate this with a deterministic Shannon estimator or count it as a certified resolution.

No heavy search, construction enumeration, simulations, formal compilation, public publication or shared registry modification was performed.

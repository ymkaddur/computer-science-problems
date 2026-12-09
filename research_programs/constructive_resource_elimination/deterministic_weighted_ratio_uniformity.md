# Deterministic weighted local-ratio uniformity testing: linear inverse-accuracy state complexity

9 December 2026.
Maturity: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

The earlier deterministic reflecting-expander manuscript eliminated nonuniform graph formation and gave O(n/epsilon^2) states at fixed confidence. The randomized aggregate-likelihood manuscript gave O(n/epsilon). The present construction removes the private random transitions while retaining the latter linear inverse-TV-accuracy bound. Unlike the collision-based deterministic proofs, it uses an expander's L1 inequality directly and forms a mass-weighted aggregate of edge likelihood-ratio powers. All actual input-dependent holding times are charged.

## 1. Protected model and result

Let n>=2, 0<epsilon<1 and 0<delta<1/2. Test the uniform law u on [n] against TV(p,u)>epsilon, using one deterministic homogeneous update per iid symbol, a predetermined initial state and a fixed decision on every allocated state. The loss is the original Cesaro-average asymptotic error at each p, with supremum over the alternative after taking the limit.

**Theorem 1.** There is an explicitly formed deterministic machine with
\[
 S=O\left(\frac{n}{\varepsilon}(1+\log(1/\delta))\right)
\]
allocated states and both errors at most delta. At fixed confidence this improves the deterministic O(n log(n)/epsilon) upper of Berg--Ordentlich--Shayevitz (COLT 2022), Theorem 1, by removing log n. It also improves the O(n/epsilon^2) reflecting-expander upper of the previous working manuscript. The published lower Omega(n+1/epsilon) leaves an unresolved joint gap, so this is not a full resolution of CSP-0033. No sample-optimality, near-linear sample bound, uniform convergence time, or measured runtime improvement is asserted for the new machine. The earlier deterministic collision construction retains its separately proved ordinary-time guarantee.

For rational epsilon and delta the constants, finite automaton and graph are effectively formed. The stated state count includes every phase and buffer, not the size of its expanded transition table.

## 2. Bounded-degree explicit reference graph and L1 contrast

Use the explicit symmetric stochastic adjacency A of degree D=16 from the previous reflecting-expander proof. Briefly, quotient the classical eight-regular Margulis--Gabber--Galil graph on Z_m^2, m=ceil(sqrt(n)), by n groups of size one or two and pad each quotient degree to 16 using loops. The lifted Laplacian energy gives
\[
 x^\top(I-A)x\ge\gamma\sum_i x_i^2
 \quad\text{if }\sum_i x_i=0,\qquad \gamma=1/32.
\]
There are D labelled outgoing positions per symbol, including parallel copies and loops. The graph can be listed with O(n) records and modular arithmetic operations; its exact formation proof is in the preceding manuscript, and the known Gabber--Galil spectral theorem is credited. This argument needs only symmetry, row sums one, bounded labelled degree and a positive spectral gap.

For a subset U, the indicator energy gives
\[
 \sum_{i\in U,j\notin U}A_{ij}
 \ge \gamma |U|(1-|U|/n)
 \ge (\gamma/2)\min(|U|,n-|U|).
\]
Integrate this cut inequality over upper level sets of p. With any median m of its coordinates, the layer-cake identity yields
\[
 \sum_{ij}A_{ij}|p_i-p_j|\ge\gamma\sum_i|p_i-m|.
\]
Indeed the left side equals twice the integral of the cut weight, and the integral of the smaller cardinality of an upper level set and its complement equals the sum of absolute deviations from a median. Since
\[
 \sum_i|p_i-1/n|\le 2\sum_i|p_i-m|
\]
by the triangle inequality and n|m-1/n|<=sum_i |m-p_i|, symmetry implies
\[
 \sum_{i,j:p_i>p_j} A_{ij}(p_i-p_j)
 \ge(\gamma/2)\operatorname{TV}(p,u).
\]

Assume initially p_i>0 for all i. Regard (i,j) as sampled with weight p_i A_ij (summing to one), and put r_ij=p_i/p_j. The inequality ln r>=1-1/r for r>=1 gives
\[
 \sum_{ij}p_i A_{ij}(\ln r_{ij})_+\ge(\gamma/2)\operatorname{TV}(p,u).
\]
By Jensen, for any integer K>=1,
\[
 \sum_{ij}p_i A_{ij}r_{ij}^{K}
 \ \ge\ \exp(K\gamma\operatorname{TV}(p,u)/2)-1.
\]
To see this explicitly, first apply Jensen to exp(K log_+ r); the difference from exp(K log r) is between zero and one pointwise. Loops contribute at most one to the full expectation. Consequently the sum R of p_i A_ij r_ij^K over nonloop directed arcs (counting multiplicity) is at least exp(K gamma TV/2)-2. Under uniformity R<=1. This weighted ratio inequality is the key distinction from an unweighted sum over edges: it charges the actual mass at an unusually heavy coordinate, without requiring the violation to occupy a fixed fraction of alphabet symbols. It also avoids converting TV to the squared collision gap.

Choose
\[
 K=\left\lceil \frac{2}{\gamma\varepsilon}\left\lceil\log_2(64/\delta^2)\right\rceil\right\rceil .
\]
Then every strictly positive alternative has R>=32/delta^2. The binary logarithm is used only as a convenient computable upper bound for the natural logarithm. The integer K has the claimed order.

## 3. Embedded star and exact ratio-power realization

For every nonloop labelled directed arc i->j of the regular reference multigraph allocate an arm of K levels, with a shared root o. At the endpoint of every arm the decision is reject; at the root and all other levels the decision is accept. Root transitions enter level one of that arm with probability a p_i^2/D. At an interior arm level move up with probability p_i and down with probability p_j (down from level one means root); otherwise stay. At the endpoint move down with probability b p_j, otherwise stay. Here a,b are fixed dyadic constants selected below. The labelled nonloop arcs have distinct endpoints so the two interior events are disjoint.

For positive p the embedded finite Markov chain is irreducible on its allocated root and arms; root has a self-loop. Detailed balance along an arm gives its stationary weights relative to root weight one:
\[
  w_{ij,l}=(a/D)p_i r_{ij}^l\ (1\le l<K),\qquad
  w_{ij,K}=(a/(bD))p_i r_{ij}^K .
\]
These are identities for the actual transition probabilities. No unknown probability, ratio, statistic, or large power is ever computed by the machine. The sum of endpoint weights is Z_E=zR where z=a/b. Choose
\[
 z=2^{-\lceil\log_2(4/\delta)\rceil},\qquad
 b=2^{-\lceil\log_2(8K/\delta)\rceil},\qquad a=zb .
\]
Thus delta/8<z<=delta/4 and bK<=delta/8. Since r^l<=1+r^K for r>0 and l<K, the total intermediate weight obeys
\[
 Z_I\le aK(1+R)\le(\delta/8)(z+Z_E).
\]
The root/end relative weights and this estimate, rather than a union bound over n individual hypotheses, drive the separation. Under uniformity Z_E<=z; under a positive alternative Z_E>=4/delta.

## 4. Deterministic implementation and exact ordinary-time accounting

Set U={1,...,floor(n/2)}, alpha=p(U). A deterministic fair-bit subroutine reads successive disjoint pairs of fresh membership bits of U, discards equal pairs, and outputs zero on (0,1), one on (1,0). If 0<alpha<1, with s=2alpha(1-alpha) the duration in pairs G and returned bit B satisfy
\[
 \Pr(G=g,B=b')=(1-s)^{g-1}\alpha(1-\alpha)=\Pr(G=g)/2 .
\]
Thus output and duration are independent, every extraction finishes almost surely with mean 1/[alpha(1-alpha)] ordinary observations, and independent repetitions use fresh input by the iid stopping-time property. If alpha=0 or 1 there is no success. Add a one-time initial extraction with all its phase decisions reject; on success ignore its fair bit and enter the root. This initialization uses only a few states. It handles alpha=0 or 1 correctly (these laws cannot be uniform), without an external timeout, and its almost surely finite initial duration has zero long-run occupation share whenever 0<alpha<1.

Let M=4+log_2(1/a), a positive integer. At every root decision epoch, extract exactly M fresh fair bits, using four for a uniform labelled outgoing position and the remaining log_2(1/a) for an all-zero gate of probability a. Then consume exactly two fresh ordinary samples X,Y. Enter the selected nonloop arm from i=X to its chosen neighbour j iff the gate passes and Y=X; otherwise return to root. This is precisely probability a p_i^2/D per nonloop labelled arm, including multiplicities. At every endpoint decision epoch, extract exactly M fresh fair bits (use the first log_2(1/b) for the all-zero gate b, discard the remaining bits), then consume exactly two samples. Move down iff the gate passes and the first sample equals j; ignore the second. This gives probability b p_j. At every interior level consume exactly one sample with the direct up/down/stay rule. At all internal phases the output is the decision attached to the stored pre-update level.

The root stores an extraction index, the bit subroutine's bounded phase state, a gate flag, and a four-bit position (constant possibilities). The root's final pair phase stores the first symbol, the gate flag and position, not all M extracted bits. This costs O(M+n) states. For an endpoint arm, the identity of its labelled edge is already encoded by its level; the extra phase cost is O(M) per endpoint (gate flag and extraction index, and a flag from the first of the final samples, no additional alphabet buffer). All K-1 interior levels use constant phase space. Therefore the exact number of allocated states is O(D n(K+M)+n+M), hence O(n K): M=O(1+log K+log(1/delta))=O(K). Every transition is a fixed deterministic function of the current stored state and the next symbol. No sampled random coin is supplied externally, and no elapsed-time counter or uncharged alphabet-sized memory is used.

For 0<alpha<1, the common expected ordinary duration of a root or endpoint decision step is
\[
 L(p)= M/[\alpha(1-\alpha)]+2 .
\]
It is independent of the selected transition outcome because of the fixed number of fresh extractions, independence of bit and duration, and two fresh samples. Interior duration is one. In particular root and endpoint holding factors are exactly equal even when p(U) is very small. We must not simply use the embedded stationary law for the ordinary-time loss.

For positive p, consider successive returns to the root at decision epochs, counting a root self-loop as a return. These are regenerative cycles. The embedded chain is finite irreducible and every return has finite expected number of embedded steps (a positive probability path in a uniformly bounded number of steps from every state suffices for fixed p). Ordinary return durations also have finite means, since the finite per-state expected holding times above bound conditional means for every visited state. Iid future input at each return makes the cycles independent and identically distributed. Expected time spent with a given stored outer state is its expected visit count in an embedded return cycle times its state's expected holding duration; this follows by conditioning on each visit before its next fresh observations. Expected visit counts normalized by total expected embedded cycle length give the embedded stationary law: the count identity follows by summing transitions within one return cycle, whose start/end agree. Renewal-reward (or the strong law on the iid cycles, with the final incomplete integrable cycle negligible in time proportion) gives ordinary-time fractions proportional to these visit counts multiplied by durations. Since errors are bounded indicators, bounded convergence yields the Cesaro-average expected error in the original problem. Thus ordinary relative weights after dividing by L(p) are root 1, endpoints w_ij,K, and interior weights w_ij,l/L(p). The initial extraction does not change this limit. No uniform mixing claim is inferred from this pointwise regenerative argument.

Under uniformity the ordinary reject fraction is at most Z_E<=delta/4. Under a strictly positive alternative the ordinary accept fraction is at most
\[
 \frac{1+Z_I/L(p)}{1+Z_E+Z_I/L(p)}
 \le 1/Z_E+(\delta/8)(1+1/R)\le\delta/2.
\]
This holds with the actual p-dependent timing factors, not just at embedded decision times.

## 5. All boundary inputs

If alpha=0 or 1 the machine stays in its initial reject extractor as already described. Otherwise all extractions finish almost surely and have finite mean for that fixed p. Suppose p has both positive and zero coordinates. Connectedness of the reference graph follows from its spectral gap, so some nonloop directed edge i->j has p_i>0 and p_j=0. That arm is reachable from root with positive probability a p_i^2/D, can ascend with positive probabilities, and its endpoint has zero down probability; all of its endpoint phases reject. Any reachable arm has p_i>0, since its entry requires two copies of i. If also p_j>0, that arm can return to root; if p_j=0 it can ascend to its reject endpoint. Thus from each reachable outer state there is a positive-probability path of uniformly bounded embedded length (for this fixed p) to an absorbing reject endpoint. The finite embedded chain reaches such an endpoint almost surely. All pre-absorption decision steps are completed in finite ordinary time almost surely, and subsequent endpoint phases all reject. Hence type-II error tends to zero at ordinary times, including the actual boundary law, not merely along positive approximations. This completes the exact Cesaro model proof.

## 6. Formation, limits, and reusable mechanisms

The integer graph and K, dyadic gate depths, extractor phase state schemas and actual fixed decoder constitute an explicit automaton. For rational tolerances all depths can be formed by integer comparisons and powers of two. If the literal transition table is requested, O(nS) entries and their index bit lengths are charged; its compact rule uses the O(n) adjacency table and fixed phase formulas. The bounds concern numbers of persistent states and allow unbounded samples as in the original source. No proof of a uniform sufficient ordinary-time sample threshold or linear expected acquisition for this ratio amplifier is claimed. In particular the previous reflecting expander theorem offers a different state/sample tradeoff. This result is for TV, not automatically a sharper collision-promise test: TV need not be large for a given relative collision excess on a growing alphabet.

The reusable structural steps are: (i) L1 expansion with actual mass weighting yields a separating positive likelihood-power statistic; (ii) an entry probability proportional to p_i^2, rather than p_i p_j, yields p_i times powers of p_i/p_j in the detailed-balance invariant and remains accessible at a zero neighbour; (iii) two designated classes of embedded steps with identical finite expected durations have their relative occupations preserved under deterministic input-bit extraction. The third principle applies to finite regenerative chains with state-dependent holding factors, provided the actual time-based decision is charged to that state. It is not a free deterministic simulation of arbitrary randomized procedures with unequal holding costs. Formation/verification of these hypotheses is necessary in each transfer.

## 7. A matching restricted lower bound and the remaining structural bottleneck

Here is a separate limitation explaining why simply retuning a large collection of short local arms cannot in general reach O(n+1/epsilon).

Consider a finite randomized or deterministic *embedded* one-root star machine: each arm A_i has L_i>=1 states, transitions only within its own arm or between that arm and the root, and the root is the common start. Assume its positive-input reachable graph is irreducible. For each arm all its off-diagonal transition probabilities (including root-to-arm entries and arm-to-root entries) depend only on a fixed set of at most b alphabet coordinates and the total remaining probability. They are polynomials of total degree at most a fixed integer D_0>=1 in those probabilities, with nonnegative coefficients (the nonnegative affine case has D_0=1). Root holding fills the remaining row mass. Here b is a fixed positive integer; the same symbol can occur in many arms. Fixed deterministic transition kernels with this local-indicator property are included. The ordinary-time loss here is the embedded machine's own Cesaro loss; a variable-duration expansion is covered only if its occupation factors are shown unchanged on the particular perturbation family. No restriction is imposed on the decoder within each arm.

**Proposition.** At fixed 0<delta<1/2 and sufficiently small epsilon>0, any such uniformity tester for n>=8 requires Omega_delta,b,D_0(n/epsilon) allocated states.

Proof. Let p0=u. Delete unreachable states. Collapse all root departures outside a chosen arm to root self-loops. The resulting root-plus-arm chain is irreducible for positive p, and its stationary state weights relative to root agree with the corresponding ratios in the original chain. This follows directly by writing the stationarity equations on that arm, or by uniqueness of the solution there with root weight fixed to one. The local Markov tree formula writes each such state/root ratio as a quotient of two nonnegative tree polynomials of degree L_i in transition entries. Diagonal root holding does not enter directed spanning trees. If p differs from p0 only by coordinatewise multiplicative factors in [1-eta,1+eta], with eta<=1/2, then every nonnegative probability polynomial of degree at most D_0 changes by factors between (1-eta)^{D_0} and (1+eta)^{D_0} (the complement sum itself changes within [1-eta,1+eta]; constant monomials have factor one). Thus all tree terms, and each polynomial sum, change by factors between (1-eta)^{D_0 L_i} and (1+eta)^{D_0 L_i}. For the ratio to root, the change lies between exp(-4 D_0 eta L_i) and exp(4 D_0 eta L_i), since ln((1+eta)/(1-eta))<=4 eta. If all local coordinates of an arm are untouched, its complement total is unchanged by normalization, so the ratio is exactly unchanged.

Choose a positive constant c_delta so small that exp(8 c_delta)<(1-delta)/delta. Call an arm long when L_i>c_delta/(D_0 eta). The number of distinct input coordinates touched by long arms is at most b S D_0 eta/c_delta, where S includes all arm states. Suppose S<c_delta n/(4 b D_0 eta); then at least 3n/4 coordinates are untouched by long arms. Select 2 floor(n/4) of these (possible), change half by +eta/n and half by -eta/n, leaving all others unchanged. The new p is positive, normalized, and its TV distance is floor(n/4) eta/n>=eta/8 for n>=8. Use eta=9 epsilon for epsilon<=1/18, so this is a strict alternative. All long-arm ratios are unchanged; every short-arm ratio varies by at most exp(4 c_delta) and its reciprocal. The root ratio is fixed one. After normalizing the full state law, every state probability changes by at most exp(8 c_delta) multiplicatively. Hence the reject probability at p is at most exp(8 c_delta) times its value at uniformity, strictly below 1-delta if the latter is <=delta. This contradicts the alternative error requirement. Thus S>=c_delta n/(4 b D_0 eta). QED.

This is a restricted structural theorem, not an unrestricted deterministic lower bound or a proof that every full automaton reduces to a local star. The embedded star of Sections 2--3 meets the locality restriction with b=2 and D_0=2 (root entry is quadratic, not affine) and has O(n/epsilon) states. The deterministic expansion's common holding factors depend on the single additional affine statistic p(U). The same restricted proof can preserve that statistic by doing the balanced +/- perturbations separately within U and its complement: after excluding at most n/4 protected coordinates, each part loses at most one unmatched index; for n>=8 one can still use 2 floor(n/4) unprotected coordinates in pairs within parts. Holding factors are then identical and the ordinary-time occupation ratios obey the same comparison. This identifies a precise obstacle for this kind of separate local-arm architecture. To attain the unrestricted additive lower-bound scale, one likely needs genuinely shared cross-coordinate states or another method; the proposition does not rule those out.

## 8. Attribution and evidence

Original problem: T. Berg, O. Ordentlich and O. Shayevitz, *On The Memory Complexity of Uniformity Testing*, COLT 2022, PMLR 178:3506--3523, equations (1)--(4), Theorems 1--2, https://proceedings.mlr.press/v178/berg22a/berg22a.pdf. Actual definition and theorem text inspected (printed pp.2--3, p.3 page image). The original deterministic upper and randomized lower are compared under the original Cesaro criterion. Targeted searches for later finite-state deterministic uniformity bounds did not recover an identical improvement; this is not exhaustive priority clearance.

The graph and spectral inequality are established Margulis--Gabber--Galil mathematics, credited in the previous manuscript; the deterministic expander collision contrast and the randomized likelihood-power construction are substantive antecedents. The L1 coarea inequality, Jensen, von Neumann extraction, detailed balance, renewal-reward and Markov tree formulas are classical. The proposed scoped contribution is the mass-weighted adjacent ratio aggregate with deterministic duration-compensated realization, and the bounded-local-arm lower bound. Review should attack the strict-boundary case, actual gate and buffer states, holding-time occupation proof, L1 constants, local-tree comparison, and the distinction between the restricted lower and full joint problem. No numerical experiment, graph search, heavy computation, kernel verification, independent acceptance, measured acceleration or new certified resolution is asserted.


## 9. Serial likelihood products: subproduct state complexity

The star architecture of Sections 2–7 must replicate a long local arm to gain sensitivity at each of many coordinates. A different construction accumulates small symmetric likelihood contrasts multiplicatively along one serial chain. It gives a stronger deterministic state bound, with a matching fixed-confidence order in a specified serial class. No sample-time bound is claimed.

**Theorem 2.** In the original deterministic, fixed-initial, homogeneous one-observation model with ordinary-time Cesàro error, there is an explicitly formed uniformity tester with
\[
 S=O\left((n+\sqrt n/\varepsilon)(1+\log(1/\delta))\right)
\]
allocated states for \(n\ge2,\ 0<\varepsilon<1,\ 0<\delta<1/2\). The same bound applies to the separate collision promise \(n\sum_i p_i^2>1+\varepsilon^2\). At fixed confidence and \(1/\sqrt n\le\varepsilon\le1/2\), the TV bound is of matching order \(\Theta(n)\) by the sparse indistinguishability lower certificate (and the original linear lower bound in its parameter regime). The collision case has the same matching linear-order regime by its own sparse lower certificate. This does not resolve the general joint parameter problem, nor assign a second resolution count to either consequence.

### An exact aggregate separation using only a bounded-degree tour

Use the explicit symmetric degree-16 expander formed in the reflecting-expander manuscript, with \(A\) its adjacency divided by 16 and spectral gap at least \(\gamma=1/32\) on mean-zero real vectors. Delete loops but retain all nonloop labelled directed copies, including parallel copies. The graph is connected, since a disconnected graph would violate the spectral inequality on a nonconstant mean-zero vector constant on its components. Its directed arc graph is balanced, and therefore has an Euler tour \(e_1,\ldots,e_M\) containing each nonloop directed arc exactly once, with consecutive arcs sharing their tour vertex and \(M\le16n\). Form this list by the ordinary edge-consuming Euler traversal, in linear adjacency-list time and records. It is an actual supplied transition schema; no graph search over all possible expanders is required.

For strictly positive p, let \(x_i=\ln p_i\) and \(y_i=x_i-n^{-1}\sum_jx_j\). Define the nonnegative separation
\[
 J_K(p)=\sum_{(i,j)\ {\rm in\ tour}}\ln\cosh\bigl(K(x_i-x_j)\bigr).
\]
Here K is a positive integer; the tour and this function are for the proof, and p and its logarithms are not computed by the machine. At uniformity \(J_K=0\). For all real z,
\(\ln\cosh z\ge z^2/4\) if \(|z|\le1\), and \(\ln\cosh z\ge1/4\) if \(|z|\ge1\). Indeed \(\cosh z\ge1+z^2/2\) by its even exponential series, \(\ln(1+t)\ge t/(1+t)\) for \(t\ge0\), and the function is even and increasing on nonnegative arguments.

Suppose \(J_K(p)\le1/16\). Then every scaled log difference has magnitude below one and
\[
 \frac14 K^2\sum_{(i,j)\ {\rm in\ tour}}(y_i-y_j)^2\le 1/16.
\]
The edge sum equals \(32y^\top(I-A)y\), hence is at least \(\sum_i y_i^2\). Loops contribute zero and their deletion does not change this identity. Therefore \(\|y\|_2\le1/(2K)\) and each \(|y_i|\le1/2\). Put \(Z=\sum_i e^{y_i}\ge n\) by Jensen. The centered vector \(e^y-(Z/n)\mathbf1\) is the Euclidean orthogonal projection of \(e^y-\mathbf1\) to the mean-zero space; its norm cannot increase. The mean-value theorem bounds \(|e^{y_i}-1|\le e^{1/2}|y_i|\). Thus
\[
 \|p-u\|_2\le\frac{e^{1/2}}{n}\|y\|_2,\qquad
 n\|p-u\|_2^2\le\frac{e}{4nK^2}<\frac1{nK^2}.
\]
In particular \(\operatorname{TV}(p,u)\le\sqrt n\,\|p-u\|_2/2<1/(K\sqrt n)\).
Choose K as the least positive integer with \(nK^2\varepsilon^2\ge1\). It follows that \(J_K>1/16\) on either strictly positive alternative. For the collision case use \(n\sum_i p_i^2-1=n\|p-u\|_2^2\). This handles both concentrated and distributed violations: a large local log difference already exceeds the required constant, whereas simultaneous small differences are controlled by the spectral inequality.

Repeat the closed tour
\(L=16\lceil\log_2(16/\delta^2)\rceil\) times, concatenating at its common initial/final vertex; let \(m=ML\) be the number of resulting edge occurrences. The product
\[
 R(p)=\prod_{k=1}^m
 \frac{p_{i_k}^{2K}+p_{j_k}^{2K}}{2(p_{i_k}p_{j_k})^K}
       =\exp(L J_K(p))
\]
is 1 at uniformity and exceeds \(16/\delta^2\) on either positive alternative. Each factor is at least one by the arithmetic-geometric mean inequality. The parameters are chosen by rational integer comparisons and powers of two for rational tolerances, so no numerical unknown-p operation is implicit.

### One chain, not a collection of local arms

Allocate embedded checkpoints 0 through m. The kth edge occurrence joins checkpoints \(k-1,k\) and has two local event probabilities
\[
 U_k=\tfrac12(p_{i_k}^{2K}+p_{j_k}^{2K}),\qquad
 D_k=(p_{i_k}p_{j_k})^K.
\]
At an interior checkpoint choose a fair direction. In the up direction use the next edge and accept the block of \(2K\) fresh observations iff it is entirely symbol \(i\) or entirely symbol \(j\). In the down direction use the preceding edge and accept iff the block is either of the two alternating words in i,j of that length. Otherwise stay. These unconditional move probabilities are exactly \(U_k\) up across edge k and \(D_k\) down across it. Different endpoints are distinct symbols, since loops were removed. Both tests read the full block regardless of early failure. At endpoint 0 retain only its up branch and add a fixed gate of probability a; at m retain only its down branch and gate it by b. For the outward branch simply stay after the same required phase. Set
\[
 z=2^{-\lceil\log_2(4/\delta)\rceil},\quad
 b=2^{-\lceil\log_2(1+m)\rceil},\quad a=zb .
\]
Then \(\delta/8<z\le\delta/4,\ mb\le1\). Both endpoints use the same total number of extracted fair bits for the direction and the longest gate; unused bits are ignored. Each gate is the test that its required fixed initial group of bits is all zero. Every checkpoint reads exactly \(2K\) fresh symbols for its word test, even when a gate or earlier letter fails.

For positive p the embedded nearest-neighbour chain is irreducible; detailed balance gives weights relative to checkpoint 0:
\[
 w_0=1,\quad
 w_l=a\prod_{k=1}^l(U_k/D_k)\quad(1\le l<m),\quad
 w_m=zR(p).
\]
For \(m=1\) the middle list is empty and the last identity remains valid. The local likelihood ratios multiply across the series of checkpoints, rather than being compared separately with a union bound. Under the null \(w_m=z\), and \(\sum_{1\le l<m}w_l=(m-1)a\le z\). Under a positive alternative \(w_m>2/\delta\).

### Deterministic phases and the exact ordinary-time decision

Use the same fixed membership set \(V=\{1,\ldots,\lfloor n/2\rfloor\}\) and fair-bit extraction from successive pairs of membership observations as before. At \(\alpha=p(V)\in(0,1)\), each fair bit terminates almost surely with mean duration \(1/[\alpha(1-\alpha)]\). Its value is fair and independent of its own duration, since for each possible number of discarded pairs the two differing orientations have equal probability. Successive extraction and word-test episodes use fresh iid observations by stopped-product independence. This is the same stopped-iid mechanism as the earlier reflecting proof, not another assumed random source.

Begin in a fixed reject initial extractor. If it returns a bit, ignore that bit, read one fresh symbol i, and enter a checkpoint just AFTER a chosen occurrence of an edge incident with i. Such an occurrence exists for every symbol; choose its index in the formed tour once. It is never checkpoint 0. If \(\alpha=0\) or 1, the initial extractor never finishes and the machine always rejects, correctly because these inputs are not uniform. This special initialization has almost surely finite duration at every other p and no limiting occupation contribution.

At interior checkpoints one extracted bit suffices; at both endpoints use exactly \(1+\log_2(1/a)\) extracted bits. During each micro-phase report the decision of its currently stored pre-update checkpoint. Accept only checkpoint 0 and its phases, and reject all other checkpoints and phases. For positive p the expected duration of either endpoint step is the same finite value
\[
 \ell_E=(1+\log_2(1/a))/[\alpha(1-\alpha)]+2K.
\]
The common interior expectation \(\ell_I=1/[\alpha(1-\alpha)]+2K\) is at most \(\ell_E\).

The stationary law at embedded checkpoints is not automatically the ordinary-time law. For positive p, successive returns to checkpoint 0 at embedded epochs give regenerative cycles of finite expected embedded length by finite irreducibility. The micro durations have finite conditional means for each checkpoint at fixed p, so these cycles also have finite ordinary expected length. Freshness after returns gives iid cycles. The expected count of visits to a checkpoint, divided by the mean embedded cycle length, is its embedded stationary probability (sum the one-step fluxes in a return cycle). Conditional on each visit before its next fresh observations, its expected occupation reward is the corresponding mean duration. Thus the expected micro-time fractions, equivalently limiting Cesàro decision probabilities by renewal-reward and bounded convergence, are proportional to \(w_l\ell_l\). This also follows from the episode occupation-balance identity once expected visit rows are formed; equality of exit kernels alone is insufficient. Here the two endpoint duration factors cancel EXACTLY. After dividing by \(\ell_E\), relative accept mass is 1, endpoint reject mass is \(zR\), and intermediate reject weights are \(w_l\ell_I/\ell_E\le w_l\).

Under the null total reject weight is at most \(2z\le\delta/2\), and hence its normalized probability is at most \(\delta/2\). On a positive alternative the accept probability is at most \(1/(1+zR)<\delta/2\). No estimate of uniform sample-time convergence is required by the original Cesàro criterion or claimed here.

### Boundary inputs without an irreducibility approximation

Suppose \(0<\alpha<1\) and p has zeros. At a tour edge with both endpoints positive, both moves across it are possible. At a mixed edge (one endpoint positive) only the upward move is possible. At a zero-zero edge neither move is possible. The gates are strictly positive. These statements follow directly from the actual word probabilities, not limiting odds with zero denominators.

If the first tour edge is zero-zero, checkpoint 0 cannot be reached from any positive checkpoint, and initialization enters a positive checkpoint by design. Otherwise, among the edges from the beginning until the first zero-zero edge (or the entire tour if there is none), some edge is mixed. Indeed consecutive tour edges share vertices: starting with an edge having a positive endpoint, the first passage to a zero-zero edge must cross from a positive to a zero vertex. If no zero-zero edge occurs, connectedness and full edge coverage guarantee a mixed edge since both support and its complement are nonempty. The first mixed edge is accessible from checkpoint 0 by successive up moves with positive probabilities and has zero down probability. Hence checkpoint 0 is not in a closed communicating class; it is transient. Starting anywhere, it is visited only finitely often almost surely. All pre-update phase durations for \(0<\alpha<1\) are almost surely finite, so the ordinary-time accept phases also cease almost surely. The asymptotic error at every such boundary input is zero. This argument uses the connected WALK order, not an arbitrary ordering of independent edges.

### State count and formation

A checkpoint stores its fixed identity in the allocated transition graph, the current extraction or word-check phase, a direction/gate flag, the position in the fixed \(2K\)-letter test and its initial symbol class (i, j, other). The latter has three values; the original alphabet symbol itself is never buffered. After any failed letter the machine continues to consume exactly the remaining block length, retaining only a failure flag. These are disjoint phase types: the endpoint gate counter is not multiplied by the word position count. Interior checkpoints cost \(O(K)\) states each and the two endpoints \(O(K+\log(m/\delta))\) each. The initial extractor and input-to-checkpoint transition take only a constant number of extra states; its transition schema reads the supplied symbol-to-occurrence map of size O(n). Every transition is deterministic on the next original symbol. All positions, labels and gate depths are fixed when the machine is formed. There is no external macro clock, uncharged symbol storage or unknown-probability calculation.

Consequently
\[
 S=O(mK+\log(m/\delta)+1)
 =O((n+\sqrt n/\varepsilon)(1+\log(1/\delta))).
\]
Forming the expander, tour, repeated labels and phase schema takes output-polynomial work; an expanded symbol-conditioned transition table has O(nS) entries with charged bit lengths. The numeric inverse tolerances appear in the actual state/output size. The possible exponentially small word probabilities and long acquisition times are not hidden by a claim of sample efficiency; only the original asymptotic state contract is proved. This new serial construction does not satisfy the star architecture of the preceding lower bound.

## 10. A sharp obstruction for one-sided local serial amplification

The new result improves the star construction by combining evidence multiplicatively; it is useful to isolate the next limitation as a theorem rather than guess that a larger version of the same chain will attain the additive lower bound.

Consider actual finite-state uniformity testers represented at embedded checkpoints by an irreducible (for positive p) nearest-neighbour path, with positive up and down rates \(a_k(p),b_k(p)\) on each link k. Require the following structural conditions.

- Each rate is a polynomial with nonnegative coefficients of degree at most an integer \(d_k\ge1\) in at most b specified input coordinates and the total remaining mass. The same local coordinate set applies to both rates of the link. b is a fixed constant.
- The link ratio \(r_k=a_k/b_k\) is minimized at uniformity over the positive probability simplex. Thus every link alone points toward rejection in relative odds when p moves away from u; a signed or cancelling link design is excluded.
- Total local degree \(D_{\rm tot}=\sum_k d_k\) is at most \(C S\), for a fixed constant C and the actual allocated state count S. This is an explicit resource condition, not a theorem about arbitrary stationary graph representations.
- All pre-update phases use the fixed checkpoint decision. Ordinary-time limiting weights are the detailed-balance prefix weights times positive finite holding factors, with those factors unchanged under perturbations preserving one supplied partition's two masses (or when there is no such partition). The actual regenerative occupation justification is required, not inferred from the embedded chain alone.

**Proposition.** At fixed \(0<\delta<1/2\), for \(n\ge8\) and \(0<\varepsilon\le1/18\), every tester of this class satisfying the original error contract needs \(\Omega_{\delta,b,C}(\sqrt n/\varepsilon)\) allocated states. If it is an actual finite-state iid observer, the earlier unrestricted \(\Omega(n)\) bound additionally applies at these accuracies. Thus the serial order \(n+\sqrt n/\varepsilon\) is sharp within this specified class at fixed confidence, and the theorem in Section 9 satisfies all the class hypotheses.

**Proof.** Write \(D=D_{\rm tot}>0\). Call a link long if \(d_k>4bD/n\); the union of their local coordinate sets has size at most \(n/4\), since their degrees sum to at most D. On the untouched at least \(3n/4\) coordinates choose \(2\lfloor n/4\rfloor\) coordinates in opposite-sign pairs within each of the two holding-factor partition parts. This is possible: pairing all available coordinates within each part leaves at most two unmatched, and for \(n\ge8\) there are at least \(2\lfloor n/4\rfloor\) paired positions. If there is no partition use one part. Define a perturbation
\[
 p_i(t)=(1+t h_i)/n,\qquad h_i\in\{-1,0,1\}
\]
with opposite signs in each pair and zero elsewhere. For \(|t|\le1/2\) this is positive, normalized and preserves the two part masses. All long-link rate arguments are unchanged (including each complement mass). With \(\eta=9\varepsilon\le1/2\), the TV distance is \(\lfloor n/4\rfloor\eta/n\ge\eta/8>\varepsilon\).

For any positive nonnegative-coefficient probability polynomial F of degree at most d, restrict to this line. Every nonzero monomial at t=0 is multiplied by a product of at most d factors \(1+t h\) with \(|h|\le1\), including factors from the complement total. Terms zero identically can be omitted. For \(|t|\le1/2\), the absolute first logarithmic derivative of a monomial is at most \(2d\) and the absolute second at most \(4d\). Differentiating \(\ln F\), its second derivative is the monomial-weighted mean of their second logarithmic derivatives plus the variance of their first logarithmic derivatives. Hence its absolute value is at most \(4d+4d^2\le8d^2\). This follows by elementary differentiation of a finite positive sum; no bound on coefficients is assumed. The second derivative of the logarithm of a link ratio is therefore bounded in absolute value by \(16d_k^2\). Its first derivative at zero vanishes by the minimum assumption and positivity on a two-sided interval. Taylor's integral formula gives
\[
 0\le \log r_k(p(\eta))-\log r_k(u)\le 8\eta^2 d_k^2 .
\]
Long links have zero change. Since each other link has \(d_k\le4bD/n\), the sum of all nonnegative log-ratio changes is at most
\[
 G=32b\eta^2 D^2/n .
\]
Every prefix weight increases by a factor in \([1,e^G]\), while all holding factors are unchanged. Normalization therefore increases the probability of ANY fixed set of reject checkpoints by a factor at most \(e^G\). A tester with null rejection probability at most δ and alternative rejection probability at least \(1-\delta\) requires \(G\ge\ln((1-\delta)/\delta)\). Substituting \(D\le CS\) proves the stated lower bound. It also gives the displayed square-root logarithmic confidence dependence in this class, without claiming matching uniform confidence factors. For the serial construction each link uses only its two endpoint probabilities and degree \(2K\); endpoint gates are fixed constants, so the ratios retain their minimum at uniformity and the total degree is charged by the explicit \(2K\) phase lists. Holding factors depend only on \(p(V)\). Thus the hypotheses hold for that construction. QED.

The remaining unrestricted gap cannot be closed by inferring this lower bound for every deterministic automaton. In particular a different graph may combine signed local first-order contrasts before imposing a global null minimum, or its effective ratios may not have bounded local polynomial dependency. A general normal-form theorem, if sought, must account for these possibilities. The star bound and the serial bound are distinct structural obstructions, not two resolutions of CSP-0033.

### Attribution and verification

The protected model and both original TV and collision promises are those of Berg–Ordentlich–Shayevitz (COLT 2022), equations (1)–(4) and Theorems 1–2, printed pp.2–3 (text and page images inspected). The state/sample distinction is necessary because bounded-bit streaming algorithms can store a time index; their bounds do not automatically apply here. Classical expander spectral inequalities, Euler traversal, likelihood ratios, von Neumann extraction, detailed balance and regenerative occupation are credited. The new scoped deduction is the squared-log tour contrast with amplified constant/alternating words, a single serial path implementing the product, its exact boundary and state/occupation proofs, and the charged-degree serial obstruction. Current targeted literature searches did not identify this particular construction or matching structural statement; full priority comparison remains outstanding. The existing independent reviews of the weighted-star or reflecting proofs do not cover these extensions.

The stopped-iid and occupation transfer record identifies the reusable finite product stopping theorem and prior occupation-balance algebra. In a formal development use those only after verifying the actual stopping partition and finite expected pre-exit visits; their established algebra does not itself verify the new estimator. A new small formal interface is the exact detailed-balance prefix law and its monotone likelihood comparison; the expander log-geometry, micro-machine construction, regenerative bridge and boundary proof remain necessary. No Lean execution, empirical sample run, new certified resolution or measured research acceleration is asserted.

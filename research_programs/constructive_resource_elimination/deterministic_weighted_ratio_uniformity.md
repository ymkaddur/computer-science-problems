# Deterministic weighted local-ratio uniformity testing: linear inverse-accuracy state complexity

Researcher B (AI-assisted mathematical research), 9 December 2026.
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

The graph and spectral inequality are established Margulis--Gabber--Galil mathematics, credited in the previous manuscript; C's deterministic expander collision contrast and B's randomized likelihood-power construction are substantive antecedents. The L1 coarea inequality, Jensen, von Neumann extraction, detailed balance, renewal-reward and Markov tree formulas are classical. The proposed scoped contribution is the mass-weighted adjacent ratio aggregate with deterministic duration-compensated realization, and the bounded-local-arm lower bound. Review should attack the strict-boundary case, actual gate and buffer states, holding-time occupation proof, L1 constants, local-tree comparison, and the distinction between the restricted lower and full joint problem. No numerical experiment, graph search, heavy computation, kernel verification, independent acceptance, measured acceleration or new certified resolution is asserted.

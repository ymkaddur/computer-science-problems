# Universal degree-histogram realization by two-duration time permutations

11 December 2026. Working proof in characteristic zero (the graph construction itself is combinatorial). Independent review and comprehensive priority assessment pending.

## 1. From one extremal problem to a universal realization principle

For a maximal d-degenerate simple graph G, d>=1, n>=d+1, define its increment histogram p_G on the nonnegative integers by

    p_G(j) = #{v : deg_G(v)-d=j}/n.

Every vertex has degree at least d and the graph has dn-d(d+1)/2 edges, hence

    sum_j j p_G(j) = d-d(d+1)/n <= d.

These are the conventions of Caro--Zarb, [arXiv:2612.16300v1](https://arxiv.org/html/2612.16300v1), Sections 2--5. Their degree-spread question (Problem 35) was addressed by the [cyclic reflection construction](cyclic_slot_reflections_degree_spread_20261211.md), which gives a particular packed distribution and a uniform additive 5d bound. The present theorem asks a stronger but differently quantified question: can ALL degree-histogram objectives be transferred asymptotically from maximal d-degenerate graphs to d-trees, without a case-specific degree-sequence search?

A d-tree starts with K_d and repeatedly adds a vertex adjacent to the vertices of a d-clique. For probability distributions p,q on nonnegative integers use TV(p,q)=(1/2)sum_j|p(j)-q(j)|.

**Theorem A (finite realization).** Let p be any probability distribution of finite support size s on the nonnegative integers, with mean at most d. For every n>=d+1 there exists an explicitly constructible d-tree G on n vertices such that

    TV(p_G,p) <= [(2d+3)s+2d]/(2n).                       (1)

For rational p, the construction is deterministic and polynomial-bit in its explicit rational input and the graph output size. It uses no search over graphs, realizable degree sequences, or compatible cyclic slot words.

**Theorem B (universal limit set).** For fixed d, the probability distributions arising as limits in TV of degree-increment histograms of d-trees, as n tends to infinity, are exactly all distributions on the nonnegative integers with mean at most d. This is also the limit set for maximal d-degenerate graphs.

More quantitatively, for every maximal d-degenerate graph G on n vertices and every integer M>=0 there is a d-tree H on n vertices satisfying

    TV(p_H,p_G) <= d/(M+1)+[(2d+3)(M+1)+2d]/(2n).          (2)

The transfer is uniform over G, including graphs with unbounded maximum degree. For example take M=floor(sqrt(n)); the upper bound is O((d+1)/sqrt(n)) with absolute constants. The finite bound in the earlier reflection proof for the special degree-window optimum is stronger than what follows by applying (2), and is not superseded by this general TV result.

## 2. A two-duration permutation of time

The key construction needs only two possible nonzero holding durations, and permits one of them to be zero. Let 0<=a<d<b be integers. We want an event at each integer time with nominal holding duration a or b, where duration zero means an idle vertex. Let L=b-a and r=d-a, so 0<r<L. Define, for every integer t,

    q(t)=floor((t+1)r/L)-floor(t r/L).

Then q(t) is zero or one, has period L, and has exactly r ones per period. On every consecutive N positions its number of ones differs from N r/L by less than one, by telescoping the floors. Set g(t)=a if q(t)=0, and g(t)=b if q(t)=1. Define the map

    F(t)=t+g(t),  t in Z.

**Lemma.** F is a bijection of Z. On removing its fixed points (if a=0), its directed components are exactly d doubly infinite chains, each strictly increasing in time. At each cut between consecutive integers precisely d arcs from these chains cross the cut.

Proof. The only possible predecessors of t are t-a and t-b. They are distinct, and q(t-a)=q(t-b) because b-a is the period. If this common value is zero then t-a is the unique predecessor; otherwise t-b is the unique predecessor. This proves bijectivity. If a=0, a zero-duration point is fixed and its preimage is itself, so no nonfixed edge meets it. Every other edge moves forward by a positive bounded gap, and the same is true backward in the reverse direction. Thus each nonfixed component is a doubly infinite chain extending without bound in both time directions, and crosses every cut exactly once.

The number of crossing arcs is finite (g(t)<=b). It is constant from cut to cut: the nonfixed graph has exactly one incoming and one outgoing arc at each nonfixed vertex and none at a fixed vertex after its removal. Its average over a period of L consecutive cuts equals the mean g(t), by counting each periodic outgoing arc once for each cut that it crosses. More explicitly, on the cylinder of residues mod L, an arc of positive length g(t) contributes g(t) cut crossings with multiplicity; each of the L cut positions has the same number of crossings. Therefore that constant is a+(b-a)r/L=d. Each chain crosses once, so their number is d. QED.

The event histogram is precisely

    p(a)=(b-d)/(b-a),  p(b)=(d-a)/(b-a),

with finite consecutive-interval count discrepancy less than one for each of the two values. In particular no need to find a Skolem word or enumerate a period of length b-a: the floor formula is an explicit balanced word.

If 0<=j<=d, a point-mass target at j is also realizable as a nominal schedule. For j>0 use F(t)=t+j, giving j chains, and keep d-j additional slots permanently occupied. For j=0 all times are idle and every slot is permanent. This is important: the mean may be strictly below d because a small number of long-lived vertices carry the missing degree mass.

## 3. Every admissible finite histogram decomposes into these schedules

Let p have finite support. Its mean at most d says

    sum_{a<d} (d-a)p(a) >= sum_{b>d} (b-d)p(b).

Match the surplus amounts on the right to the deficit amounts on the left by a greedy transportation: whenever both a low and high amount remain, consume their smaller residual amount x. This consumes mass x/(d-a) at a and x/(b-d) at b. Their normalized two-point distribution is precisely the distribution of Section 2; its total mixture weight is x/(d-a)+x/(b-d). After all high amounts have been matched, any remaining low mass and any mass at d are point masses of the permitted type.

This proves that p is a convex combination of at most s such schedules. For the count, every positive transportation step exhausts at least one remaining low or high support value. At termination, each unmatched support value contributes at most one point-mass component. Counting exhausted support values (charge one to each step) plus unexhausted values and the possible value d gives at most s. It is an explicit construction, not a generic convexity assertion that overlooks the needed time permutation.

For rational p all matching amounts and weights use rational additions, comparisons and divisions by positive integers bounded by the input durations and d. The matching amounts can be stored over a common denominator of the original p, of bit length at most the sum of the input denominator bit lengths. The further denominators are products of at most two duration differences per matched component. Thus the rational descriptions have polynomial bit size; no exponential search or hidden integer programming problem occurs.

## 4. Realize the mixture on a d-tree at every finite order

Write m=n-d and let the s'<=s schedule weights be w_1,...,w_(s'). Choose nonnegative integer block lengths m_i summing to m with |m_i-m w_i|<1 (use integer parts followed by distributing the remaining units among largest fractional remainders; exact integer weights need no adjustment). Zero-length blocks can be omitted.

Start with K_d and regard its vertices as holders of d slots. Use the schedule of Section 2 for the first block, then the next schedule for the next block, retaining the current clique between blocks. At a block start assign its active chains to distinct current holders and assign any extra permanent slots to the remaining holders. At each time add a vertex adjacent to every current holder, then, if it is an event, replace the slot associated with the chain passing through that time by the new vertex. At an idle point make no replacement. Since replacement happens after the new d edges have been added, the current holders always form a d-clique, so this is a d-tree.

For a new event vertex, its degree is initially d. If its next same-chain replacement occurs within its own block, its forward-neighbor count is exactly the scheduled positive gap: the vertex is adjacent to each of the intervening new vertices, including the vertex replacing it, and to no later vertex. Its actual increment thus equals its nominal gap. Idle vertices never become holders and have increment zero. Only event vertices still held at the end of their birth block can disagree with their nominal gaps; there are at most d such vertices per block, regardless of subsequent schedule changes. The d initial holders are also exceptional. We have not assumed any compatibility of the slot phases across blocks.

The nominal histogram of the m new vertices differs in L1 count norm from m p by at most 3s. Indeed block-length rounding contributes at most sum_i |m_i-m w_i|<=s, and the balanced two-duration schedule contributes less than two to the L1 count discrepancy in each block (point-mass schedules have none). Correcting the at most d s new-holder exceptions changes the L1 counts by at most 2d s. Adding the actual initial holders instead of d p adds at most 2d to the L1 discrepancy. Thus the L1 count norm of the actual n-vertex histogram relative to n p is at most 3s+2ds+2d. Divide by 2n to prove (1).

The slot schedule can be formed without enumerating its potentially huge period or all times before the block. Store a dictionary of the next replacement time of each chain already encountered in the block. At a positive event t, if an entry exists, it tells which slot to replace. Otherwise t is the first event of that chain in the block, because its predecessor, if inside the block, would already have scheduled it. Assign an unused initial slot. At most d such assignments occur by the chain lemma. Replace the holder, compute t+g(t), and insert that next time if it is within the block. Bijectivity prevents collisions. If all slots are permanent, simply add idle vertices. Integer multiplication/division for the floor formula uses polynomial-bit inputs, even if a or b is very large. The dictionary has at most d entries. The graph requires O(nd) edge-output operations and O(d) current-holder indices; dictionary and integer overhead are polynomial in the indicated bit lengths. This is a construction with output cost charged, not a measured runtime.

## 5. Proof of the universal limit set and uniform transfer

Necessity for a TV limit p of histograms follows from the mean identity and nonnegativity: for every fixed cutoff M, the expectation of the bounded truncated increment min(j,M) converges under TV and is at most d. Monotone convergence gives the full mean at most d.

Conversely, for any distribution p with mean at most d, truncate at M by moving all probability mass at j>M to zero. The resulting finite histogram has mean at most d and TV distance exactly its tail probability, at most d/(M+1) by Markov's inequality. Its support has size at most M+1. Apply (1) with n and M, and use the triangle inequality. Taking M=floor(sqrt(n)) proves sufficiency and the asserted uniform rate. For arbitrary real p this is an existence construction (rational approximations or real mixture weights suffice); no algorithm for reading noncomputable real probabilities is asserted. For a maximal d-degenerate graph G, its empirical p_G is rational and has mean at most d. Applying precisely the same truncation and construction yields (2) as an actual deterministic polynomial-bit graph transformation. Since d-trees are maximal d-degenerate graphs, both limit sets coincide. QED.

If p has finite support and mean exactly d, the decomposition can use only two-duration distributions with mean d and the point mass at d; no unmatched low mass remains. For sufficiently long positive-weight blocks, every active chain is visited, with gap bounded by the largest duration M. Every holder crossing one block boundary is replaced within M steps on the new side, and its remaining duration on the old side is at most M. Hence all degrees of the resulting graphs are bounded by d+2M (initial clique degrees also satisfy this). Thus every finite-support exact-mean distribution is approximable by bounded-degree d-trees. This cannot generally hold for mean strictly below d, as convergence on a common bounded support would preserve the mean. The unrestricted limit theorem deliberately allows degree mass to escape through a vanishing fraction of long-lived vertices.

## 6. Consequences for whole families of extremal objectives

**Uniform histogram transfer.** Let F be any real functional of the increment distribution which is uniformly continuous in TV, with modulus omega. For fixed d, denote by alpha_MD(n), alpha_MT(n) the minima of F over maximal d-degenerate graphs and over d-trees, respectively (similarly for maxima). From (2) and inclusion of the classes,

    0 <= alpha_MT(n)-alpha_MD(n) <= omega(e_n),

where e_n is the right hand side of (2) at any M, truncated to one if necessary. Thus all such extremal objectives have the same asymptotic infimum, and similarly the same asymptotic supremum, whenever the values are defined. In fact their limits equal the infimum/supremum over ALL probability distributions with mean at most d: use Theorem B for the reverse approximations, and the mean bound for every finite graph. This applies simultaneously to bounded weighted degree windows, their maxima, and arbitrary fixed finite collections of such windows combined by uniformly continuous functions. The classical k-spread normalized by n is 1-Lipschitz in TV because it is the supremum of probabilities of degree intervals of length k+1. The earlier uniform additive 5d theorem addresses this particular functional more sharply in finite order.

**No graph realization search for linear bounded objectives.** For a bounded real sequence f(j), the infimum or supremum of E_p f(j) over mean<=d distributions equals the infimum or supremum over

    f(j), 0<=j<=d,
    [(b-d)f(a)+(d-a)f(b)]/(b-a), 0<=a<d<b.

This follows from the transportation decomposition for finite distributions, and from truncating arbitrary distributions in TV (boundedness of f ensures continuity). Every listed one- or two-point distribution is realized asymptotically by the explicit slot construction. This eliminates the graph search for the full family of bounded additive degree objectives. It does not assert an effective finite search over b for arbitrary supplied black-box f: computing the remaining scalar extremum has its own cost. For f supported on or constant beyond a given finite range, that remaining optimization reduces to finitely many candidate durations and their limits.

Neither theorem claims that every unbounded-degree functional is continuous in TV. For instance the mean itself distinguishes the limit from the approximants when mass escapes, and the maximum degree is even more sensitive. The quantifiers and metric are essential.

## 7. Exact finite falsifiers and relation to existing results

A maximal 2-degenerate graph on five vertices with degrees (3,3,3,3,2) is obtained from a triangle abc by adding d adjacent to a,b and e adjacent to c,d. It has seven edges, is 2-degenerate by its construction, and has the maximum possible edge count 2n-3. It cannot be a 2-tree degree sequence: every 2-tree on at least four vertices has two nonadjacent degree-two vertices. For four vertices this is the diamond; at each subsequent attachment at most one of the two nonadjacent degree-two vertices can belong to the attachment edge, so at least one survives and the new degree-two vertex is nonadjacent to it. This disproves exact histogram equivalence at finite n, even when a histogram is genuinely realizable by a maximal d-degenerate graph. Our error term and asymptotic metric cannot simply be omitted.

The d-tree formed by attaching every new vertex to the original K_d has increment histogram tending to the point mass at zero, even though its finite mean tends to d. It is the exact counterexample to replacing the limit-set mean inequality by equality. Our permanent-slot schedules incorporate this phenomenon rather than mistakenly imposing uniform integrability.

The older reflection argument for a degree spread optimum is different from the present time-permutation theorem. It delivers an O(d) error independent of the number of degree levels by exploiting the particular packed histogram. The general mixture construction instead provides a universal admissible histogram limit set and quantitative uniform transfer; the error scales with the support size before truncation. No improvement of the previous 5d constant is claimed.

## 8. Sources and review

The definitions, exact MD lower bound, slot-holder construction (Lemma 30), and open comparison of d-tree and maximal d-degenerate degree-spread minima are credited to Caro--Zarb, arXiv:2612.16300v1, submitted 10 December 2026. Their references include Borowiecki--Ivanco--Mihok--Semanisin, *Sequences realizable by maximal k-degenerate graphs*, and Lotker--Majumdar--Narayanaswamy--Weber, *Sequences characterizing k-trees*, COCOON 2006; see also Bickle's 2024 survey and Bose et al., *A characterization of the degree sequences of 2-trees*, JGT 2008. These concern exact degree-sequence realizability, not automatically the universal limiting statement here. A full priority comparison with these and related degree-distribution constructions remains required. Balanced mechanical words are classical; no novelty is claimed for the floor-word device. The new proposed contribution is the two-duration time permutation, chain count and arbitrary histogram transfer, with the finite discrepancy, formation and bounded-degree cases proved above. The exact source problem 35 is already the subject of the separately published working proof, not another resolution count.

Review targets: the predecessor bijection and cut count including duration zero; mixture with mean deficit; boundary exception count; rational formation and the absence of period enumeration; TV truncation and functional quantifiers; exact finite counterexample. No formal check, model, solver, script, compiler, graph enumeration or experimental calculation was executed. This is written mathematics pending independent review and comprehensive prior-art assessment.

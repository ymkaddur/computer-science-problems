# A macroscopic defect gap for balanced rainbow disjoint triangles

10 December 2026. Written mathematical research note under human research direction, AI-assisted. Independent review, formal verification and priority assessment are pending. This proves an exclusion in the small-defect regime of CSP-0081, not the unrestricted Erdős–Tuza conjecture.

## 1. Statement

Let an exact balanced six-colouring of K_n, n=6t+1 and t positive even, have exactly t edges of each colour at every vertex. The target is two vertex-disjoint rainbow triangles with complementary palettes (three distinct colours each).

For a pair xy of colour c, let r_a(x,y) count their common neighbours in colour a. Define

    D_xy = sum_(a != c) r_a(x,y),
    e_xy = t-1-r_c(x,y),
    Q_xy = e_xy D_xy + (2/5)D_xy(5t-D_xy)
             + (1/2)sum_(a != c)(r_a(x,y)-D_xy/5)^2.

All terms are nonnegative. This defect and its connection to the exact wedge counts and quadratic incidence inequality were introduced in [the preceding note](rainbow_robust_palette_reduction_20261210.md), Section 5. The previous note excluded the exact zero set and described its weighted twin quotient.

**Theorem.** There exist absolute constants gamma>0 and t_0 such that every exact balanced six-colouring with even t>=t_0 and no vertex-disjoint complementary rainbow triangles satisfies

    sum_(x<y) Q_xy >= gamma n^4.                                (10)

Equivalently, no sequence of counterexamples with t tending to infinity has total defect o(n^4). The constants are nonquantitative. The proof uses the classical edge-coloured induced removal theorem, a finite weighted-clique classification, and an exact degree contradiction after classifying the possible incidence profiles of *all* vertices. No defect bound for an arbitrary host is presumed, and (10) does not exclude the positive-defect regime.

We credit the original problem to Erdős and Tuza (1993, p. 81, DOI 10.1016/S0167-5060(08)70377-7), and use Cinna Davis's [palette-partition theorem and cut examples](https://itsdavis.com/solved-conjectures/docs/research-results/erdos-tuza-rainbow-triangles/) (page revision c553157 displayed at the 10 December read). Davis's theorem states that every partition of the six colours into three nonempty groups has a triangle transversal to those groups in an exact balanced host. Its proof uses classical Gallai decomposition. See also the robust version in the preceding note. The new proof below concerns the defect, not authorship of these antecedents.

## 2. Small defect gives a bounded weighted template

Suppose, for contradiction, there is a sequence of counterexamples with t tending to infinity and sum Q=o(n^4). Throughout, asymptotic statements refer to this sequence or a subsequence.

Let m_xy count the third vertices z for which the colours of xz and yz differ. Directly,

    m_xy = 5t-D_xy+e_xy,
    D_xy m_xy <= (5/2)Q_xy.

Consider a forbidden four-vertex pattern with distinct x,y,w,z: xw and yw have the same colour, different from xy, while xz and yz have different colours. The number of ordered instances is exactly 2 sum_(x<y) D_xy m_xy=o(n^4). Indeed the common-colour and differing-colour middle vertices cannot coincide.

By the edge-coloured induced removal theorem (Yufei Zhao, [Graph Theory and Additive Combinatorics, Ch. 2](https://yufeizhao.com/gtacbook/2.pdf), Theorem 2.8.13, printed p. 83), recolouring o(n^2) edges eliminates every member of this fixed finite forbidden family on four vertices. In the repaired colouring, the endpoints of the singleton edge of every bicoloured triangle have identical colours to every third vertex. Call such vertices twins, whether or not they occur in a bicoloured triangle. Twinning is an equivalence relation: for two consecutive twin pairs on three distinct vertices, the three internal edges have the same colour and their incidences to every fourth vertex agree. Consequently, each nonsingleton twin class has one internal colour, and cross-class edges have one colour per pair of classes.

Delete the o(n) vertices incident to more than o(n) edited edges, choosing a threshold tending to zero slowly enough relative to the fraction of edited edges (e.g. n times its square root, plus 1). In the repaired induced colouring every vertex has colour degrees n/6+o(n), uniformly. The forbidden pattern is still absent. Quotient by the full twin classes; there is no bicoloured triangle on three different classes, since the endpoints of its singleton edge would be twins. Hence each colour in the quotient is a disjoint union of cliques, counting isolated vertices as cliques. Each clique has total original vertex weight at least the minimum colour degree plus one, hence greater than one seventh of the remaining order for all sufficiently large n. There are at most six cliques in each colour. Two cliques of different colours intersect in at most one quotient class, since any pair in their intersection would have two colours. Taking any two clique partitions bounds the number of quotient classes by 36.

Pass to a subsequence with a fixed labelled quotient and fixed internal colours (arbitrary labels for singleton classes), and converging normalized class weights. Discard classes of zero limiting weight. Their total number of original vertices is o(n). The positive limiting weights sum to one, and the weighted template has exactly normalized degree 1/6 in every colour, counting the internal weight of each class in its internal colour. Every colour-clique remains a clique and the no-bicoloured-triple property on distinct classes remains true.

This limiting template cannot contain complementary rainbow palettes. Any such pair on positive-weight quotient vertices, even if the two quotient triangles share one class, yields Omega(n^6) vertex-disjoint lifts before edits. A changed edge spoils O(n^4) lifts and a deleted vertex O(n^5). The total change is o(n^6), so some lift would remain in the original host. This contradiction proves that the positive template has a complementary-free palette family.

## 3. Classification of the weighted templates

Write d=1/6. A member of weight w in a clique of its internal colour requires the clique's total weight to be d; in a clique of any noninternal colour it requires total weight d+w. Thus a noninternal clique at a vertex of weight w contains only vertices of that weight, none internally coloured with that clique colour. All vertices of different weight must be joined to it by its internal colour. Their combined weight is at most d-w. Its entire weight group has mass at least 1-d+w>1/2; two different weight groups cannot both satisfy this. All weights are therefore 1/q.

Put h=q/6. For every vertex, its five noninternal colours have quotient degree h, so h is a positive integer and q=6h. Colour a has degree h-1 at the vertices internally coloured a and h elsewhere. Thus its clique partition consists of r_a cliques of size h (all internally coloured a) and cliques of size h+1 (none internally coloured a). Counting vertices gives

    sum_a r_a=6,  0<=r_a<=6,  r_a congruent to 6 modulo h+1.

Since q<=36, h<=6. For h=6 every r_a=6, impossible; for h=3 each r_a>=2, impossible. If h=5 exactly one r_a=6 and the others vanish. Two of those other colours each partition 30 vertices into five cliques of size six, impossible because a six-clique of the first must meet each of the five cliques of the second in at most one vertex. The possibilities left are h=1,2,4.

For h=4 all r_a=1. Each colour has one clique of size four and four of size five. Given distinct colours a,b,c choose a vertex internally coloured neither a nor b. Its a- and b-cliques have size five and thus meet all five c-cliques once. Choose a c-clique not through that vertex. Its two intersections give a rainbow triangle of palette {a,b,c}. All palettes occur, contradiction.

For h=2 the positive r_a are either (6) or (3,3). Each colour with r_a=0 partitions the twelve vertices into four cliques of size three. Any palette of three such colours occurs: the first two cliques through a vertex meet three blocks each of the third partition, hence share one of those blocks besides the one through the vertex. If just one colour a has r_a>0, all ten palettes avoiding a occur. An a-edge and any vertex outside its clique form a rainbow triangle, by the no-bicoloured-triple property. Its complement therefore occurs. If two colours a,b have r_a=r_b=3, a two-edge wedge of a,b exists at every vertex (both degrees are positive); it closes in a third colour. Its complementary palette consists of three of the other four colours and thus occurs. Both cases contradict complementary-freeness.

Therefore h=1 and q=6. Each quotient colour is a matching and each vertex misses exactly one colour, its internal colour. The positive missed-colour multiplicities are even, giving (6), (4,2) or (2,2,2).

### (6): a five-colour 1-factorization

One colour is missed everywhere; the other five form a 1-factorization of K6. Every one of their ten three-colour palettes occurs exactly twice. Indeed the count of triangles containing a fixed pair of colours is six by the wedge count. Index the ten palette counts by their complementary pairs in the five-set. The equation for a pair ij is that the sum of the three counts on pairs disjoint from ij equals six. Summing all equations gives total 20; summing the equations incident with i gives sum 8 on the four pairs incident with i (twice the sum of the counts avoiding i equals 24). Subtracting the two incident sums from the total and adding back the count ij yields six, so that count is two.

### (4,2): impossible

The two nonperfect matchings, one edge of colour a and two of colour b, combine into a perfect matching. Merge a,b, giving a 1-factorization with four other colours. For any three-colour palette of the merged graph its two triangles use different edges of each colour. Otherwise two triangles sharing an edge would force an alternating 4-cycle in the other two perfect matchings (the remaining colours on edges from their common endpoints must switch). The union of two distinct perfect matchings of K6 is a single 6-cycle, because it has no 2-cycle or isolated vertex. An a-edge is in a triangle with two of the other four colours, say c,d; its complement is b,e,f. In the merged graph the palette with e,f occurs twice on distinct merged edges, so at least one uses b. Contradiction.

### (2,2,2): two triangle blocks or a periodic cycle

Call the missed colours A,B,C and the other three X,Y,Z. The ABC union is a spanning 2-factor of K6: either two triangles or a 6-cycle. In the two-triangle case both are ABC triangles; the cross edges are a proper three-colouring of K3,3 with X,Y,Z. For an edge in one of the ABC triangles, its two endpoints' cross colours are bijections on the three vertices of the other triangle and differ by a fixed-point-free permutation on three symbols. The three cross-neighbours thus give every unordered pair of X,Y,Z exactly once. The palette family contains ABC and all nine choices of one ABC colour and two XYZ colours.

In the 6-cycle case label the classes by i modulo six and write a_i for the colour on edge i,i+1. Here adjacent a_i differ, with each of A,B,C used twice. The XYZ graph consists of the two parity triangles and the three opposite edges. Each parity triangle has all three XYZ colours. The opposite edge colour p_i at vertex i is the third XYZ colour missing there in its parity triangle; p_(i+3)=p_i, and p_0,p_1,p_2 are distinct. The edge i,i+2 has colour p_(i+1).

A consecutive triangle i,i+1,i+2 has palette {a_i,a_(i+1),p_(i+1)}. A cycle edge j,j+1 lies in two triangles whose other edges are XYZ, with XYZ pairs {p_j,p_(j+2)} and {p_(j+1),p_(j+2)} (use third vertices j+3,j+4). These miss p_(j+1) and p_j respectively. If the third ABC colour missing from the consecutive triangle occurs at edge j, absence of the complementary palette requires j=i+2 modulo three. Each ABC colour is missing from some consecutive pair of distinct cycle edges: the four edges of the other two colours cannot be an independent four-set on the 6-cycle. Hence both occurrences of each ABC colour occupy opposite positions. Thus a_(i+3)=a_i, with a_0,a_1,a_2 distinct. The internal colour at i is a_(i+1).

Rename a_0,a_1,a_2 as A,B,C and p_0,p_1,p_2 as X,Y,Z. The resulting exact template has cross colours

    i,i+1: a_i;    i,i+2: p_(i+1);    i,i+3: p_i,

with colour indices modulo three and vertex indices modulo six. Its palette family is

    F={ABY,BCZ,CAX, AXZ,AYZ,BXY,BXZ,CYZ,CXY, XYZ}.           (11)

The six consecutive triples, twelve triangles with one ABC and two XYZ edges, and two parity triangles exhaust all 20 triples of quotient vertices. Their palettes give (11), which has exactly one member of each complementary pair.

## 4. Exact balance excludes the first two limits

Every palette present in the positive template occurs Omega(n^3) times in the original host (o(n^2) edits and o(n) deleted vertices affect only o(n^3) triangles). A fixed triangle meets at most 9t^2 triangles of any particular palette: at any fixed vertex choose its two incident colours in three ways and their endpoints in at most t^2 ways. Hence in a counterexample *no* complementary palette to any such dense palette occurs.

In the five-colour template all ten palettes avoiding the missed colour occur densely, so a triangle involving that colour in a rainbow palette is impossible. The exact transversal theorem, with that colour as a singleton group, contradicts this. For the two-triangle template, every palette of two ABC colours and one XYZ colour is forbidden as the complement of a dense palette. The partition {A},{B,C},{X,Y,Z} contradicts this by the same theorem. Only the periodic-cycle template survives.

Because F in (11) is maximal complementary-free and all its palettes are dense, every rainbow triangle in the exact host has its palette in F. There are disjoint core classes C_0,...,C_5 of sizes t+o(t) covering all but o(t) vertices, whose prescribed internal and cross-colours disagree with the actual graph on o(t^2) edges. No restriction is imposed yet on the remaining vertices.

## 5. Eight possible incidence profiles: no exception is discarded

For any vertex v, form its 6-by-6 matrix of counts of neighbours in C_i of colour c, divided by t (omit v itself). The row sums are 1+o(1), uniformly; the column sums are 1+o(1), uniformly by exact balance and the o(t) vertices outside the core. Any subsequential limit of such matrices, including matrices of exceptional vertices, is doubly stochastic.

If two positive entries (i,c),(j,c') of a limit have i!=j, the triple of colours c,c' and the prescribed template cross-colour between i,j cannot be a forbidden rainbow palette. To see this, for sufficiently large hosts the two corresponding neighbour sets of v each have size at least a fixed positive multiple of t. They span Omega(t^2) edges, whereas the total number of core discrepancies is o(t^2). At least one edge therefore has the template colour, giving the asserted triangle.

Every doubly stochastic matrix is a convex combination of permutation matrices supported on its positive entries. For clarity, Hall's theorem gives a perfect matching of positive entries because the total mass of a set of rows equals its size and cannot exceed the number of its neighbouring columns. Subtract the smallest positive entry on the matching and repeat with equal residual row and column sums. At each step an entry becomes zero, so a finite decomposition results. Every permutation in this decomposition must itself satisfy the above pairwise palette constraint.

**Lemma (permutation classification).** There are exactly eight permissible permutations of the six colours on the six core classes: the six template row vectors R_i, and

    P=(B,Y,A,X,C,Z),    Q=(X,C,Z,B,Y,A).                       (12)

We give the analytic check, not an enumeration of 720 permutations. For a permutation, let S be the three classes assigned ABC colours. Up to simultaneous cyclic rotation of classes and colour indices, S is one of {0,1,2}, {0,2,4}, {0,1,3}, {0,1,4}. This exhausts the patterns: three consecutive, alternating, or exactly one adjacent pair. If both assigned colours are ABC and their cross-edge is XYZ, their allowed pair is uniquely determined by that cross-colour (AB for Y, BC for Z, CA for X). On a cycle edge with both assigned colours ABC, the edge colour must repeat one of the two, since ABC is forbidden. A mixed ABC/XYZ pair on a cycle edge must satisfy the same permitted two-ABC rule whenever its ABC colour differs from the edge.

For {0,1,2}, edge 02 has Y, so positions 0 and 2 have A,B and position 1 has C. Edge 01 is A, forcing position 0=A and 2=B. Edges 23 and 50 then force positions 3=Z and 5=X; position 4=Y. This is row R_1. Rotations give all six row vectors.

For {0,2,4}, edges 02=Y and 24=X force position 2=A, 0=B and 4=C; edge 40=Z is consistent. Cycle edges force positions 1=Y, 3=X, 5=Z, giving P. Rotating gives Q. These vectors actually satisfy the palette constraints: the three even-even pairs of P produce ABY,CAX,BCZ; its odd-odd pairs use XYZ; the opposite pairs repeat a colour; the six cycle pairs produce the same three allowed two-ABC palettes. Q follows by rotation.

For {0,1,3}, edges 03=X and 13=Z force position 3=C, 0=A, 1=B. Mixed edges 34=A and 50=C both force X at different positions (4 and 5), impossible. For {0,1,4}, edges 04=Z and 14=Y force 4=B,0=C,1=A; mixed edges 12=B and 34=A both force Y (at 2 and 3), again impossible. This completes the classification. The row vectors are permissible because they are incidence profiles of the template itself.

**Lemma (no mixed profile).** No two distinct permissible permutations can belong to the support of the same limit matrix. In fact their union of positive entries creates a forbidden palette using two distinct core classes. The following table suffices by simultaneous cyclic rotation, and exchange of the two permutations as needed. Each entry picks a colour from the first permutation at class i and the second at class j.

| Permutations | i,j | Colours at i,j | Template cross-colour | Forbidden palette |
|---|---|---|---|---|
| R_0,R_1 | 0,1 | B,C | A | ABC |
| R_0,R_2 | 0,3 | B,C | X | BCX |
| R_0,R_3 | 0,2 | B,C | Y | BCY |
| R_0,P | 1,4 | A,C | Y | ACY |
| R_0,Q | 0,1 | B,C | A | ABC |
| P,Q | 0,1 | B,C | A | ABC |

For checking the entries, the row vectors in order 0 through 5 are

    R_0=(B,A,Y,X,Z,C), R_1=(A,C,B,Z,Y,X),
    R_2=(Y,B,A,C,X,Z), R_3=(X,Z,C,B,A,Y),
    R_4=(Z,Y,X,A,C,B), R_5=(C,X,Z,Y,B,A).

Rotations send P to Q alternately and fix each up to a two-step rotation. The three unordered cyclic distances exhaust row-row pairs. All six forbidden palettes in the table are outside F. Thus two permutations cannot both have positive coefficient in the decomposition, since each selected entry would then be positive in the matrix. Every limit matrix is a single permissible permutation.

It follows uniformly over all vertices of the original host that their actual incidence matrices are o(1) from one of these eight permutation matrices. Otherwise choose a sequence of vertices a fixed distance away, pass to a limit in the compact set of bounded matrices, and obtain the contradiction just proved. Assign each vertex to its nearest permissible profile (any fixed tie rule). It has o(t) wrongly coloured incidences to the core relative to this profile, uniformly. Every row type R_i has t+o(t) vertices: all but o(t) vertices in the original C_i have o(t) discrepant incidences by the global edit bound, hence are assigned that row, which is separated from each other profile by a fixed positive normalized distance. This does not require the exceptional vertices to be few enough for a square-root deletion bound.

## 6. Exact degree contradiction

Let V_i be the full set assigned row R_i, and U,W those assigned P,Q respectively. All vertices of the graph are assigned; these eight sets partition its 6t+1 vertices. Let w_i=|V_i|, u=|U|, v=|W|. Each w_i is positive for sufficiently large hosts.

For two vertices of specified types, a candidate colour c for their edge is prohibited whenever some core class k has two distinct prescribed incidences from their profiles, both distinct from c, giving a palette outside F. There is an actual witness in C_k: each endpoint has only o(t) wrong incidences, C_k has size t+o(t), and we avoid the endpoints themselves. Therefore this finite profile test applies to *all* pairs of vertices, not only to a cleaned core.

First, the following table checks all the needed prohibitions between row types. Rotations give the other class pairs. The column k is a witness core class; the two prescribed colours are read from R_0 and R_j.

| Row types | Actual edge colour prohibited | k | Forbidden palette |
|---|---|---|---|
| 0,1 | B | 4 | BYZ |
| 0,1 | C | 2 | BCY |
| 0,1 | X | 0 | ABX |
| 0,1 | Y | 1 | ACY |
| 0,1 | Z | 2 | BYZ |
| 0,2 | A | 5 | ACZ |
| 0,2 | B | 3 | BCX |
| 0,2 | C | 1 | ABC |
| 0,2 | X | 1 | ABX |
| 0,2 | Z | 1 | ABZ |
| 0,3 | A | 2 | ACY |
| 0,3 | B | 1 | ABZ |
| 0,3 | C | 1 | ACZ |

Hence V_i,V_(i+1) are joined entirely in colour a_i, V_i,V_(i+2) entirely in p_(i+1), and opposite classes entirely in XYZ. This implies w_i<=t by the degree of any vertex in a neighbouring row class.

Next, between R_0 and Q the pairs of profile colours at core positions 0 and 1 are respectively {B,X} and {A,C}. The first permits only actual colours {B,X,Y,Z}, since ABX and BCX are forbidden. The second permits only {A,C,X}, since ABC, ACY and ACZ are forbidden. Their intersection is {X}. By rotation, between V_i and the alternating profile opposite its parity (Q for even i, P for odd i) the actual colour must be XYZ. No restriction on edges within a type, or between a row and the alternating type of its own parity, is needed for the degree bound.

Put d_i=t-w_i>=0. As the eight classes partition the whole graph,

    u+v=1+sum_i d_i.                                         (13)

Every vertex in V_i has 3t incident ABC edges. Its possible ABC neighbours are confined to its own V_i (excluding itself), the two adjacent row classes, and the alternating class of its own parity. Thus for every even i,

    u >= 1+d_(i-1)+d_i+d_(i+1),

and for every odd i the same inequality holds with v. Sum the three even inequalities and the three odd inequalities:

    3u >= 3+sum_even d_i+2 sum_odd d_i,
    3v >= 3+sum_odd d_i+2 sum_even d_i.

Adding yields u+v>=2+sum_i d_i, contradicting (13). This exact one-vertex discrepancy proves that the periodic-cycle limit cannot occur in a sequence of balanced counterexamples.

All possible small-defect limits have now been excluded. If no constants gamma,t_0 in (10) existed, we could choose a counterexample with t>=k and normalized defect <1/k for every k, yielding the excluded sequence. This proves the theorem.

## 7. Audited limits and implications

The alternative profile P in (12) is not a template row: it assigns ABC to alternating positions rather than three consecutive ones. This is an explicit falsifier of naive unique extension of the six-class template. It must not be discarded. The eight-type argument handles these profiles without assuming that vertices are exactly twins, and its degree count would be false if a vertex were simply removed from the order constraint. In particular approximate balance, even at one unit of degree error, does not imply the theorem's forcing consequence (see the five-colour blow-up in the preceding note).

The result is a nonquantitative positive normalized gap, not an explicit epsilon or a proof that every host with positive defect contains the target. For a putative counterexample sequence, the quadratic incidence inequality (4a) in the preceding note now retains a genuinely macroscopic subtraction: its term 2nt sum Q is at least 2gamma n^5 t. After dividing by (nt^2)^2, the subtraction is at least 2gamma (n/t)^3. Finding a sufficient explicit lower bound, or an incompatible upper bound on this defect in *all* counterexamples, remains a mathematical obligation. One cannot infer either from (10) alone. The result also does not imply positive density of rainbow 2K3 under balance: Davis's cut construction gives a different regime with vanishing density of the target.

The new derivation uses no search over colourings. Its only non-elementary invoked combinatorial tools are the cited coloured induced removal theorem and Hall's matching theorem, together with the prior exact palette-partition theorem used to exclude the first two limits. The finite permutation and witness classifications are explicit above. Recolouring existence is nonconstructive here; no useful edit rate, formation algorithm for a small template, or bit-complexity improvement is claimed. Given an explicit six-class partition, the incidence matrix and profile checks require reading its actual edge input, of quadratic size in the worst case; the final contradiction uses only the eight class counts.

Attribution: the original question, Gallai-based exact transversal theorem, prior palette classification by Davis, and induced removal are known antecedents. The local-defect bridge, weighted-template classification in this regime, eight-profile rigidity and exact degree contradiction are written deductions of this research note, subject to independent review and priority search. No Lean, solver, external model, certificate replay, or mathematical executable was used; no canonical status or claim of full conjecture resolution is changed.

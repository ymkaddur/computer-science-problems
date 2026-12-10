# A macroscopic defect gap for balanced rainbow disjoint triangles

10 December 2026. Written mathematical derivation under human research direction, AI-assisted. Independent review, priority assessment and formal verification pending. No computation, search over colourings or certificate execution. This is a new sufficient condition and a necessary structural obstruction for CSP-0081, not a resolution of the full Erdős–Tuza question.

## 1. Statement

Let an exact balanced six-colouring of K_n, n=6t+1, have degree t in every colour at every vertex, with t positive and even. A rainbow 2K3 is a pair of vertex-disjoint triangles whose palettes are complementary. Use the notation of [Robust palette reduction and quadratic incidence slack](rainbow_robust_palette_reduction_20261210.md): for an unordered pair xy of colour c, let r_a(x,y) count common neighbours joined to both endpoints in colour a, and put

    D_xy = sum_(a!=c) r_a(x,y),
    e_xy = t-1-r_c(x,y),
    Q_xy = e_xy D_xy + (2/5)D_xy(5t-D_xy)
             + (1/2)sum_(a!=c)(r_a(x,y)-D_xy/5)^2.

All these terms are nonnegative. The earlier note classifies the exact zero set and derives the stronger incidence inequality (4a). Our result excludes not just that zero set, but a full normalized neighborhood of it.

**Theorem A (macroscopic gap).** There exist absolute constants c>0 and t_0 such that every exact balanced six-colouring with even t>=t_0 and no rainbow 2K3 satisfies

    sum_(x<y) Q_xy >= c n^4.

Equivalently, for sufficiently large hosts, sufficiently small normalized defect forces a rainbow 2K3. The proof gives existence, not an explicit useful value, of c or t_0. Its first step uses the classical edge-coloured removal lemma; its final step is finite and quantitative. It cannot be used to exclude the remaining macroscopic-defect regime.

The same asymptotic gap is proved in the [companion compactness argument](rainbow_defect_gap_20261210.md), which was also added to this branch during the research block. The two notes are alternative proofs of one theorem, not two distinct results. The quantitative addition here is Theorem B: the explicit edit radius, the unique large matching and the finite majority estimate. We first prove that finite step, then derive the global small-defect implication.

## 2. A six-class template and an explicit exclusion radius

Write the six colours as a_0=A,a_1=B,a_2=C and p_0=X,p_1=Y,p_2=Z. Indices on colour names are modulo three; class indices are modulo six. In the periodic template the class i has internal colour a_(i+1). The edge between classes i,i+1 has colour a_i; between i,i+2 it has colour p_(i+1); between i,i+3 it has colour p_i. All such pairs of classes are monochromatic. Its rainbow palette family is

    F={ABY,BCZ,CAX, AXZ,AYZ,BXY,BXZ,CYZ,CXY, XYZ}.          (1)

To verify the list, split the twenty triples of class indices into six consecutive triples, twelve triples with exactly one cycle edge, and the two parity triples. Consecutive triples have two ABC colours and the prescribed XYZ colour. For the edge j,j+1 the two choices of third vertex giving precisely one cycle edge are j+3,j+4; their two XYZ colours are respectively {p_j,p_(j+2)} and {p_(j+1),p_(j+2)}. The parity triples have palette XYZ. Triangles using fewer than three classes cannot be rainbow. Thus every palette in (1) occurs, and exactly one member of each complementary pair is listed.

**Theorem B (finite edit exclusion).** Suppose t>=100 and the original vertex set is partitioned into six classes U_0,...,U_5, each of size between 99t/100 and 101t/100. If fewer than t^2/10000 unordered edges differ in colour from the above periodic template on this partition, then an exact balanced host contains a rainbow 2K3.

*Proof.* Suppose the conclusion fails. Each palette in F has at least (99t/100)^3 triangles before edits, by taking a realizing quotient triple. Each edited edge destroys at most n-2 triangles. Hence every such palette has more than

    (99/100)^3 t^3 - (t^2/10000)(6t-1) > (96/100)t^3 > 9t^2

triangles in the actual colouring. A fixed triangle meets at most 9t^2 triangles of any specified palette: at one vertex, choose the two incident colours in three ways and their endpoints in at most t^2 ways. Therefore no palette complementary to F can occur in the actual host, or there would be a disjoint pair. Every rainbow triangle in the host has its palette in F.

### 2.1 Classification of permutation profiles

For a vertex v, a permutation profile is a choice of one distinct incident colour for each of the six template classes, covering all six colours. A permutation is called admissible when every triple made from its two chosen colours at distinct class indices and the template edge colour between those classes is either nonrainbow or belongs to F.

There are exactly eight admissible permutations. In order of class indices 0,...,5 they are the following six template rows and two additional rows:

| Type | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| R0 | B | A | Y | X | Z | C |
| R1 | A | C | B | Z | Y | X |
| R2 | Y | B | A | C | X | Z |
| R3 | X | Z | C | B | A | Y |
| R4 | Z | Y | X | A | C | B |
| R5 | C | X | Z | Y | B | A |
| U | B | Y | A | X | C | Z |
| V | X | C | Z | B | Y | A |

Here row R_i is exactly the colour row of template class i, including its internal colour. Cyclic rotation of class indices accompanied by a_i -> a_(i+1), p_i -> p_(i+1) preserves F and the template. It cycles the six R_i and exchanges U,V.

For completeness classify the three positions assigned ABC colours. The only possible position triples, up to cyclic rotation, are consecutive, alternating, {0,1,3}, and {0,1,4}. This exhausts 6+2+6+6=20 triples. Two distinct ABC incident colours on an XYZ template edge must make ABY, BCZ or CAX; hence the edge colour fixes the third, missing ABC colour. On an ABC template edge, the incident ABC colours cannot together with that edge be three distinct colours, because ABC is forbidden.

For consecutive positions {5,0,1}, the edge 51 has colour X, fixing B at 0. The ABC edges 50=C and 01=A then force C at 5 and A at 1 (the other assignment makes ABC). The boundary edges 12=B and 45=B force Y at 2 and Z at 4, leaving X at 3. This is R0. For alternating positions {0,2,4}, the edges 02=Y,24=X,40=Z force B,A,C respectively at 0,2,4. The boundary edges force Y,X,Z at 1,3,5, giving U; the other parity gives V by rotation. For {0,1,3}, edges 03=X and 13=Z force A,B,C at 0,1,3. Edges 34=A and 50=C then both force X at 4 and 5, contradicting distinctness. For {0,1,4}, edges 04=Z and 14=Y force C,A,B at 0,1,4. Edges 12=B and 34=A both force Y at 2 and 3, again impossible. This proves that only the eight listed profiles can occur. The six template rows are admissible because their triples are template triples or repeated-colour triples. For U, its ABC entries at 0,2,4 give ABY,CAX,BCZ on their pair edges. Its XYZ entries at 1,3,5 give only XYZ or repeats. On the six cycle edges the palettes are ABY,CAX,BCZ, each twice; on the three opposite edges there is a repeat. Hence U is admissible and so is V by rotation.

Moreover two distinct admissible permutations cannot be supported simultaneously by a set of allowed colour incidences with all distinct-class pairs compatible. The following table gives one incompatible choice (a colour from the first permutation at i and one from the second at j):

| First | Second | i,j | Chosen colours | Template edge | Forbidden palette |
|---|---|---|---|---|---|
| R0 | R1 | 0,1 | B,C | A | ABC |
| R0 | R2 | 0,3 | B,C | X | BCX |
| R0 | R3 | 0,1 | B,Z | A | ABZ |
| R0 | U | 1,4 | A,C | Y | ACY |
| R0 | V | 0,1 | B,C | A | ABC |
| U | V | 0,1 | B,C | A | ABC |

Rotation and exchanging the two permutations cover all unordered distinct pairs of the eight types. Notice that U and V are genuine extra profiles, so treating the template as uniquely extendible by its original six rows would be false.

### 2.2 Every vertex has a unique, dominant profile

For an arbitrary vertex v of the actual graph define the six-by-six matrix M_(i,c) counting neighbours of v in class U_i of colour c. Each column sums to t by exact balance, and each row sums to |U_i|-1_(v in U_i), at least 99t/100-1 and at most 101t/100. Call an entry large if it is at least t/100.

The bipartite graph of large entries has a perfect matching. Indeed if k rows had large neighbours in at most k-1 colours, their entire count would be at most (k-1)t+6k t/100. Their actual count is at least k(99t/100-1)>=98kt/100. The two bounds contradict each other for 1<=k<=6. Hall's theorem proves existence.

Any two large entries in different rows are compatible: their two sets of neighbours have size at least t/100, lie in distinct classes, and exclude v. There are at least t^2/10000 pairs between the sets, more than the entire number of edited edges. One has the template cross colour, giving a real triangle with v. If the three colours are distinct its palette must be in F. Consequently every large-entry perfect matching is an admissible permutation. By the incompatibility table there is exactly one such matching, denoted pi_v.

We need a dominant profile, not merely a selected perfect matching. To prove dominance, relabel the columns by the unique matching so it is diagonal. Form the directed graph on the six rows having edge i -> j for a large off-diagonal entry in row i and matched column j. A directed cycle would give a second large perfect matching by shifting along the cycle. Therefore this graph is acyclic. Order the rows topologically. For a prefix S of this order, the sum of entries leaving S minus the sum entering S equals the sum of its row totals minus the sum of its matched column totals. The latter is at most 6t/100. Every entering entry is small because no large off-diagonal edge points backwards. At most |S|(6-|S|)<=9 entries can enter, so the total leaving S is at most 15t/100.

For any row i, take the prefix ending at i. The sum of that row's entries in later columns is at most 15t/100, and its entries in earlier columns sum to at most 5t/100. The matched entry is therefore at least

    79t/100 - 1.                                           (2)

This is strictly more than half of the largest class size. Assign v to its unique type among the eight. Every R_i type is nonempty: otherwise every vertex of original U_i differs from the template row on at least 79t/100-1 incident edges (one mismatching matched column suffices), implying at least |U_i|(79t/100-1)/2 edited edges, contrary to the edit bound. No assumption that the original partition was regular at each vertex was used.

### 2.3 Exact constraints between types

For any two vertices with types P,Q, in each original class there is a common neighbour where they realize their respective matched colours: by (2), the two sets have intersection of size at least (158/100)t-2-(101/100)t>0. Both sets exclude the vertex whose neighbours they describe; the intersection thus excludes both endpoints. If the two matched colours at some column differ, the edge between the endpoints must either be one of those two colours or complete them to a palette in F. Intersect these constraints over all columns.

The following table supplies the restrictions needed for the degree argument. Each entry in the middle column is a set of possible edge colours from one witness column, obtained directly from (1). The listed restrictions follow by intersecting them; further restrictions are unnecessary.

| Pair of types | Witness column and allowed colours | Resulting edge restriction |
|---|---|---|
| R0,R1 | 0:{A,B,Y}; 1:{A,C,X} | A |
| R0,R2 | 1:{A,B,Y}; 3:{A,C,X,Y}; 5:{B,C,Y,Z} | Y |
| R0,R3 | 0:{B,X,Y,Z}; 1:{A,X,Y,Z} | X,Y,Z |
| R0,V | 0:{B,X,Y,Z}; 1:{A,C,X} | X |
| U,V | 0:{B,X,Y,Z}; 1:{C,X,Y,Z}; 2:{A,X,Y,Z} | X,Y,Z |

By rotation, adjacent R_i types are joined in a_i, distance-two R_i types in p_(i+1), and opposite R_i types only in XYZ. Every odd R_i is joined to U only in XYZ, and every even R_i is joined to V only in XYZ. Edges between U and V are likewise in XYZ. Edges within a type need not be monochromatic; the proof makes no such assumption.

### 2.4 Exact degree contradiction

Let w_i be the number of vertices of type R_i, u the number of type U and v the number of type V. Each w_i is positive and at most t because a neighbouring type is nonempty and its vertex sees all w_i neighbours in one colour. Set d_i=t-w_i>=0. From the order of the host,

    sum_i d_i = u+v-1.                                    (3)

If both U and V are nonempty, a vertex of type U can have ABC-coloured neighbours only in its own type or the three even R_i types. Its full ABC degree is 3t. Thus

    3t <= u-1+sum_(i even)w_i,
    u >= 1+sum_(i even)d_i.

Similarly v>=1+sum_(i odd)d_i. Adding contradicts (3). If V is empty, choose a vertex of any odd R_i type. Its ABC neighbours can lie only in its own type or the two adjacent R types, giving degree at most w_(i-1)+w_i+w_(i+1)-1<=3t-1, impossible. If U is empty the corresponding even argument applies. All cases contradict exact balance. QED.

The explicit radius is intentionally conservative. The proof uses all individual colour degree constraints and the extra vertex in 6t+1. The periodic template itself has balanced colour *densities* with six equal classes, but this proof forbids rounding it into a sufficiently close counterexample at the exact order. Neither a graphon argument alone nor mere palette admissibility alone implies this.

## 3. Small defect forces proximity to a finite weighted template

Suppose, for contradiction to Theorem A, there is a sequence of counterexamples with t tending to infinity and sum Q=o(n^4). For a pair xy of colour c let m_xy be the number of third vertices z for which the colours of xz,yz differ. Then

    m_xy = 5t-D_xy+e_xy,
    D_xy m_xy <= (5/2)Q_xy.                               (4)

The identity follows by subtracting r_c+D from 6t-1; the inequality follows by expanding the nonnegative terms of Q.

Consider a four-vertex pattern with distinguished distinct x,y,w,z, where xw and yw share a colour different from xy, but xz and yz have different colours. The number of ordered occurrences is exactly 2 sum_(x<y)D_xy m_xy, since w and z cannot coincide. By (4) it is o(n^4). Apply the classical edge-coloured graph removal lemma to the finite family of complete four-vertex colourings admitting this pattern. The precise theorem used is Theorem 2.8.13, printed page 83, of Yufei Zhao, [Graph Theory and Additive Combinatorics, Chapter 2](https://yufeizhao.com/gtacbook/2.pdf). It gives a repaired colouring after o(n^2) edge recolourings in which no such pattern occurs. This is the only nonquantitative removal step of the argument.

In the repaired colouring, the endpoints of the singleton-colour edge of every bicoloured triangle have identical colours to every third vertex: any disagreement would give the forbidden four-vertex pattern. Call vertices with such identical incidences twins (with equality of vertices included). This is an equivalence relation, since for three consecutively twin vertices all three mutual edges have the same colour and their incidences to every fourth vertex agree. Each nonsingleton twin class has one internal colour, and edges between classes have one colour. There is no bicoloured triangle on three distinct classes, because the endpoints of its singleton edge would be twins. Thus in the quotient each colour graph is a union of cliques (a length-two path of one colour must close in that colour).

Remove the o(n) vertices incident to more than o(n) recoloured edges, choosing a threshold tending to zero slowly enough relative to the fraction of recoloured edges, for example n times the square root of that fraction, plus one. The property is hereditary; take the twin quotient of the surviving repaired colouring. Every surviving vertex has all six colour degrees n/6+o(n) uniformly, because both the removed-vertex count and its incident edit count are o(n). Each quotient colour-clique has total weight at least the minimum colour degree plus one, hence greater than one seventh of the remaining order for sufficiently large n. There are at most six cliques in each colour partition, and a clique in one colour meets a clique of a different colour in at most one quotient class (otherwise a cross edge has two colours). Taking two partitions bounds the number of classes by 36. Pass to a subsequence so their finite coloured quotient and internal colours are fixed (assign any internal colour to singleton classes); normalized class weights converge. Discard classes of zero limiting weight, with total order o(n). The positive limiting weights sum to one, and their template has normalized degree exactly 1/6 in every colour at every positive class, including the contribution from its internal colour. Its quotient has no bicoloured triangle.

There cannot be both complementary palettes in that positive-weight quotient: if there were, they have order n^6 vertex-disjoint lifts in the repaired colouring, even when their triangles use a common class (choose distinct vertices in that class). Any edited edge or removed vertex destroys at most order n^4 or n^5 of these lifts respectively. The total perturbation destroys only o(n^6), so the original host would contain a rainbow 2K3.

## 4. Classification of the positive-weight templates

Put d=1/6. In a colour-clique, a member of weight w with that internal colour requires total clique weight d; any other member requires total weight d+w. This is the normalized degree identity. In a clique of a noninternal colour at a class of weight w, all classes consequently have that same weight and none has that internal colour. Every class of a different weight must be joined to it by its internal colour, so the total weight of differently weighted classes is at most d-w. Its own weight group has mass at least 1-d+w>1/2. Two distinct weights are impossible. Thus all positive classes have one weight 1/q.

Put h=q/6. A noninternal colour has degree h on quotient vertices, hence h is a positive integer and q=6h. For colour a, vertices with internal colour a form cliques of size h; others form cliques of size h+1. Write r_a for the number of its size-h cliques. Then

    sum_a r_a=6,  0<=r_a<=6,  h+1 divides (6-r_a).        (5)

The last identity follows since (6-r_a)h vertices are partitioned into (h+1)-cliques. If h>=6, (5) requires every r_a=6, impossible; if h=3 each is at least two, impossible. If h=5 exactly one r_a=6 and the other five vanish. But a size-six clique of one of those five colours would have to meet at most five cliques of another, each in at most one vertex. This is impossible. The remaining possibilities are h=1,2,4.

For h=4 each r_a=1. Each colour has one clique of size four and four of size five. Given three colours a,b,c, select a vertex internally coloured neither a nor b; its a- and b-cliques each have size five and thus meet all five c-cliques once. Choose a c-clique not containing that vertex. Its two intersections give a rainbow triangle of the prescribed palette (the intersections are distinct, since the first two cliques intersect only at the selected vertex). Every palette occurs, excluding this case.

For h=2 the positive r_a are either (6) or (3,3). Each colour with r_a=0 partitions twelve quotient vertices into four cliques of size three. Any palette of three such colours occurs: the first two cliques through a vertex each meet three blocks of the third partition, so at least two blocks meet both, and one does not contain the vertex. If just one colour a has r_a>0, all ten palettes avoiding a occur. An a-edge belongs to a rainbow triangle, since a has degree at least one, all a-cliques have size two, and a third vertex outside that clique cannot form a bicoloured triangle. This gives a complementary palette pair. If a,b have r_a=r_b=3, a two-edge wedge of a,b exists at every vertex and must close in one of the four other colours; its complementary palette is among those four. Again impossible.

Therefore h=1 and q=6. Each quotient colour is a matching, and every vertex misses exactly one colour, namely its internal colour. By parity the possible multiplicities r_a of missed colours are (6), (4,2) and (2,2,2).

(i) In the (6) case all vertices miss one colour a. The other five colours form a 1-factorization of K6. Every one of their ten three-colour palettes occurs exactly twice: each pair of colours consumes six heterochromatic wedges. Index palette counts by complementary pairs in the five-set. The equation for pair ij is that the sum of counts on the three pairs disjoint from ij equals six. Summing all equations gives total 20; summing the equations incident to i shows the four counts incident to i sum to 8. Inclusion-exclusion of the two incident sums in the total gives 20-8-8+x_ij=6, hence x_ij=2.

(ii) In the (4,2) case colour a has one edge and b has two; they partition a perfect matching, since every vertex misses exactly one of a,b. Merging them gives a 1-factorization with four other colours. For any palette of three colours in that merged graph, its two triangles use different edges of each colour. If they shared an edge, the other two perfect matchings would have a four-cycle. Their union on six vertices is instead a single six-cycle (there are no two-cycles, and no isolated vertices). Take an a-edge triangle with other colours c,d; its complement is b,e,f, where e,f are the remaining other colours. The merged palette with e,f occurs twice on different edges of the merged matching, so at least one uses b. Contradiction.

(iii) In the (2,2,2) case denote the three missed colours by A,B,C, the remaining three by X,Y,Z. The ABC union is a spanning 2-factor of K6, hence two triangles or a six-cycle. If it is two triangles, each has palette ABC and the cross edges form a proper three-colouring of K3,3. For an edge in one triangle, the three cross-neighbours give every unordered pair of X,Y,Z exactly once (the bijections of its two endpoints' cross colours differ by a fixed-point-free permutation on three symbols). Consequently the palette family consists of ABC and all nine choices of one ABC colour and two XYZ colours.

If the ABC union is a six-cycle, label its edges cyclically by a_i (indices temporarily modulo six), with adjacent distinct and each of A,B,C used twice. The XYZ graph consists of the parity triangles and the three opposite edges. Each parity triangle has all three XYZ colours. The opposite edge colour p_i at vertex i is the third XYZ colour missing there in its parity triangle, and p_(i+3)=p_i. Thus p_0,p_1,p_2 are distinct; the distance-two edge i,i+2 has colour p_(i+1).

A consecutive triangle i,i+1,i+2 has palette {a_i,a_(i+1),p_(i+1)}. A cycle edge j,j+1 is in precisely two triangles whose other edges are XYZ: their XYZ pairs are {p_j,p_(j+2)} and {p_(j+1),p_(j+2)}. If the ABC colour missing from a_i,a_(i+1) occurs at edge j, absence of the complementary palette forces j=i+2 modulo three; otherwise one of the two triangles has the required complementary XYZ pair. Each ABC colour is missing from some consecutive pair of distinct cycle edges: the four edges of the other two colours cannot form an independent four-set in a cycle of six edges, and neighbours have different colours. Both occurrences of each ABC colour must therefore occupy opposite positions. Hence a_(i+3)=a_i and a_0,a_1,a_2 are distinct. At i the missing internal colour is a_(i+1), so this is precisely the periodic template of Section 2 after relabelling. Its palette family is (1).

This completes the classification needed for the small-defect sequence: the only normalized positive-weight templates with no complementary palettes are the five-outer-colour case (i), the two-triangle case (iii), and the periodic-cycle case (iii).

## 5. Excluding all three limiting cases and proving Theorem A

Every palette present in the limiting template has order n^3 triangles in the actual host (positive limiting weights; o(n^2) edits and o(n) vertex deletions affect only o(n^3) triangles). A fixed triangle meets at most 9t^2 triangles of any palette. Hence in a counterexample no palette complementary to a template palette can occur.

Use the full-host transversal theorem in [Davis, Erdős–Tuza's rainbow disjoint-triangles problem](https://itsdavis.com/solved-conjectures/docs/research-results/erdos-tuza-rainbow-triangles/) (section "Every partition of the palette into three classes occurs on a triangle", accessed 10 December 2026), proved by the classical Gallai decomposition: every partition of the six colours into three nonempty groups has a transversal triangle in the exactly balanced host. This prior theorem is also a consequence of the finite robust transversal proof in the [preceding note](rainbow_robust_palette_reduction_20261210.md). We do not claim the full-host transversal result as new.

In case (i), any rainbow palette containing the missed colour is forbidden as the complement of an outer-colour palette. A partition having that missed colour as a singleton contradicts the transversal theorem. In the two-triangle case (iii), every palette of two ABC colours and one XYZ colour is forbidden as the complement of a dense palette. Partition into {A},{B,C},{X,Y,Z}; the transversal theorem contradicts this. The remaining periodic case is excluded by Theorem B: after absorbing the o(n) removed or zero-weight vertices into the six classes arbitrarily, their sizes are t+o(t) and the edge edit distance is o(t^2). For sufficiently large t these meet the explicit radius in Theorem B.

Thus no unbounded sequence of counterexamples can have sum Q/n^4 tending to zero. If no constants c,t_0 as in Theorem A existed, for each positive integer j we could choose an even t>=j and a counterexample with sum Q/n^4<1/j, giving just such a sequence. This contradiction proves the theorem. QED.

## 6. Consequence for the incidence inequality and scope

With B and the triangle counts as in the earlier note, the necessary inequality is

    3 sum_T x_T^2 + 4 sum_(a!=b) B_(aab)^2
      <= 15 n^2 t^3 + 2nt(3t-1) B - 2nt sum_(x<y) Q_xy.

In a putative counterexample at large t, the last term is now bounded away from zero at the same order as the other leading terms. Writing b=B/(nt^2), and using the ten-pair palette reduction from that note, its normalized necessary inequality becomes

    (3/10)(5-(2/3)b-3/n)^2 + (2/15)b^2
       <= (6-2/t)b + 15/t - 2 sum Q/(nt^3).

Theorem A implies sum Q/(nt^3)>=c n^3/t^3>=216c for sufficiently large t. In particular any accumulation point b of a counterexample sequence satisfies (4/15)b^2-8b+15/2<=-432c. This strictly strengthens the earlier asymptotic necessary slack condition. The constant c is not quantified by the argument, and this inequality does not establish an impossibility over the entire remaining range of b. A proof for macroscopic defect, or a stronger inequality that excludes it, is still needed.

The finite edit theorem is exact and does not rely on a probabilistic sample or on selecting vertices with good individual edit degrees. Its large-entry Hall argument and unique-matching acyclicity show why arbitrary mixtures of the eight admissible profiles are insufficient: a matching alone is not the protected majority-profile reader. Checking an explicitly supplied template partition and all incidence counts costs O(n^2) input inspections and O(n) constant-size profile tables; finding such a partition or a useful removal bound is not charged away. The removal lemma is invoked existentially and yields no claimed efficient formation algorithm.

Antecedents: the original Erdős–Tuza problem and the prior palette constructions are cited in the preceding note; the full-host transversal theorem and cut constructions belong to Davis; the edge-coloured removal lemma and Hall's theorem are established results. The eight-profile classification, normalized template classification and macroscopic defect theorem are shared with the companion proof; the explicit finite edit exclusion and majority estimate strengthen that argument. The two extra profiles, the absence of a general bound on edit-distance formation, and the remaining large-defect regime are explicit limitations. No independent review, formal verification, exhaustive priority assessment or full conjecture resolution is claimed.

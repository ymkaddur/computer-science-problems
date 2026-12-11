# Robust palette reduction and quadratic incidence slack for balanced rainbow triangles

10 December 2026. Written mathematical research note, AI-assisted under human research direction. Independent review, priority assessment and formal verification pending. No PDF built. This is a partial result on CSP-0081 (the Erdős–Tuza test case 2K3); the full forcing/classification problem is not resolved.

## 1. Contract and prior results

Let V have n=6t+1 vertices, t a positive even integer. Each of six edge colours occurs exactly t times at each vertex. Write x_T for the number of rainbow triangles with palette T (a three-subset of the six colours); complementary palettes are T and T^c. We seek vertex-disjoint complementary triangles. In their absence every pair of triangles of complementary palettes meets in exactly one vertex: two shared vertices would give a shared edge with a colour in both palettes.

For bicoloured triangles let B_{aab} count those with repeated colour a and singleton b, a!=b. Let B_{ab}=B_{aab}+B_{bba} for unordered colour pairs, B=sum B_{ab}, and M be the number of monochromatic triangles. Let R=sum x_T. By counting wedges,

    B+3M=3nt(t-1),
    3R+2B=15nt^2,
    sum_{T containing {a,b}} x_T = nt^2-2B_{ab}.             (1)

These identities, the aggregate fractional obstruction, saturation rigidity and exact complementary cross-intersection were recovered from an [earlier mathematical note](https://github.com/ymkaddur/computer-science-problems/blob/c111e2055d7002ee63a071dcd8b80f9aecafe4d5/research_programs/rainbow_complementary_type_lp_obstruction_20261210.md) and [the first structural note in this branch](eulerian_rainbow_structural_certificates_20261210.md). Davis's independent [Erdős–Tuza working dossier](https://itsdavis.com/solved-conjectures/docs/research-results/erdos-tuza-rainbow-triangles/) (accessed 10 December 2026) proves that in an exact balanced six-colouring every partition of the palette into three nonempty groups has a transversal triangle; it classifies intersecting palette families by finite enumeration and reports a four-vertex certificate excluding one class. The earlier [July 2026 working report, Lemma E](https://www.erdosproblemaday.com/report/811) proves the lexicographic amplification criterion for intersecting palette families. We credit these results to their sources. The new goal is to transfer palette restrictions to an arbitrary putative 2K3-free host, even when complementary palettes occur, and to use finite degree balance rather than asymptotic graphon density alone.

## 2. Finite deficit certificate

**Lemma 1 (block deficit).** Delete a set S of s>=1 vertices of a graph on md+1 vertices that is regular of degree d. Suppose its remaining edges are confined to m nonempty blocks of sizes b_i=d+z_i. Then

    (m-1)d <= s-1+sum_i z_i^2.                              (2)

The graph may be a union of several colours. Edges inside the blocks need not be complete.

*Proof.* There are at most sd edges from S to its complement. At every vertex in block i, at most b_i-1 of its d neighbours lie outside S. Hence the number of such edges is at least sum_i b_i(d+1-b_i). Even if some summand is negative, this is a valid lower bound. Now sum z_i=1-s, so the latter sum equals (m+s-1)d+1-s-sum z_i^2. Comparison gives (2). QED.

The term of order d comes from the exact order md+1, the prohibition of loops, and the degree budget of the deleted vertices. It cannot be recovered by replacing all degrees with their limiting normalized values.

## 3. Every palette partition survives deletion of order square root of t

**Theorem 2 (robust transversal).** Let s>=1, put r=s-1, and suppose t>max(6r,r^2+r/5). After deleting any set S of at most s vertices from the exact balanced six-colouring, for every partition of the six colours into three nonempty groups there is still a triangle using one colour from each group.

*Proof.* It suffices to delete exactly s vertices (a smaller deletion can be extended). Merge each group into one colour. Write U=V minus S, N=6t+1-s. A merged colour of size k has original degree kt and in U its degree is between kt-s and kt. These lower bounds use the total number s of deleted neighbours, not s per original colour.

Suppose the induced three-colouring has no tricoloured triangle. We use the classical Gallai decomposition (Gyárfás and Simonyi, Theorem A): partition U into at least two blocks so that every pair of blocks is joined in a single merged colour and at most two merged colours appear between blocks. At least one colour is omitted between blocks. Every block contains all its surviving neighbours of any omitted colour, and a block is bounded above in size by the full degree of any colour joining it to another block.

**Case (2,2,2).** All merged colours have degree 2t. An omitted colour requires every block size at least 2t-s+1, while every block size is at most 2t. Consequently there are exactly three blocks: two have total at most 4t<N, and four have total at least 4(2t-s+1)>N. Among the three interblock edges of a quotient with at most two colours, two incident edges have equal colour. The vertex in that block sees at least 2(2t-s+1)>2t neighbours in that colour, contradiction.

**Case (1,2,3).** Call the merged colours small, medium and large, of degrees t,2t,3t. If medium or large is omitted between blocks, every block has size at least 2t-s+1>t, so small cannot occur between blocks either. If large is omitted, only medium can occur between blocks, implying block size at most 2t, although the combined small and large degree within each block is at least 4t-s, impossible. If medium is omitted, only large occurs between blocks. In that case the union of small and medium is confined to the blocks, and each block has size between 3t-s+1 and 3t. There are exactly two blocks. Apply (2) to their union colour graph (degree 3t, m=2): the deviations from 3t are nonpositive and sum 1-s, so sum z_i^2<=(s-1)^2. This would give 3t<=s(s-1), impossible.

It remains to consider the partition with small omitted and medium/large between blocks. Every block has size at least t-s+1. The medium quotient graph has maximum degree two (three other blocks would have total more than 2t). The large quotient has maximum degree three. Thus the number of blocks m is at most six.

If the medium quotient is disconnected, coalesce each of its components into a block. Between these new blocks only large occurs, so the union of small and medium is confined to the new blocks. Each such block has size between 3t-s+1 and 3t, by the combined degree bound and a vertex in another block. This is the same two-block contradiction.

If the medium quotient is connected, it is a path or a cycle. For m=2, both blocks have size at most 2t, contradiction. For m=3, a path forces the two end blocks to have total at most 2t and its central block size at most 2t; a triangle forces total at most 3t by summing the three constraints. Both contradict N. For m=4 or 5, every vertex of a connected path or cycle is adjacent to a degree-two vertex. Its block size is therefore at most 2t-(t-s+1)=t+s-1. Thus the total is at most 5(t+s-1)<N. Finally, for m=6, the large quotient degree bound three forces every medium degree to be at least two, hence exactly two. Each block size lies between t-s+1 and t+s-1. Small is confined to these six blocks, so apply (2) with d=t,m=6. The deviations z_i lie in [-r,r] and sum to -r. Their squared sum is at most 5r^2: if r>0, the convex function sum z_i^2 attains a maximum at a vertex of this bounded slice, where at most one coordinate is strictly between the endpoints (two interior coordinates can be perturbed in opposite directions). Five endpoint coordinates have sum an odd multiple of r; the remaining coordinate must therefore be zero. All six endpoints are impossible by parity. If r=0 the bound is immediate. Consequently (2) gives 5t<=r+5r^2, again impossible.

**Case (1,1,4).** Call the two singleton colours A,B, and the remaining group C. Let H be the union graph of A and B on U. Each of its connected components has order h>=2t-s+1. Consider the Gallai partition within such a component; all surviving A/B neighbours of its vertices lie within the component. If one of A,B is omitted across blocks, each block has size at least t-s+1. H-connectivity requires the other singleton colour to connect the quotient blocks. A vertex cannot see two other blocks in that colour, since 2(t-s+1)>t. Thus the quotient graph of that colour is connected of maximum degree one, so there are exactly two blocks, each of size at most t. Hence h<=2t.

If both A,B appear across blocks, C does not. Each block has size at most t, and each vertex sees at most 2t vertices outside its block (all those edges are in A/B). Thus every block has size at least h-2t and h<=3t. In either case h<=3t. Since N>3t and four components of minimum order 2t-s+1 would exceed N, there are two or three components of H.

If two, each has size h>=3t+1-s>2t. In its Gallai partition we must be in the second case. Every block has size in [t+1-s,t]. The component has exactly three blocks (two are too small; four too large). Their interblock edges use just A and B, and two incident equal-colour edges force a degree greater than t, contradiction.

If three, write their sizes h_i=2t+z_i. Each z_i>=1-s and sum z_i=1-s, hence also z_i<=s-1. Apply (2) with d=2t,m=3 to the graph of A/B on the full host, whose surviving edges are confined to these components. It yields 4t<=s-1+3(s-1)^2, contradiction.

These are all unordered partitions by group sizes. The linear comparisons follow from t>6r (N=6t-r and each lower block bound is its original degree minus r). The other quadratic contradictions, 3t<=r+r^2 and 4t<=r+3r^2, follow from t>r^2+r/5 for integer r>=1; for r=0 they contradict t>0 directly. QED.

The proof is robust because the degree discrepancies are supported on the deleted vertices of an exact balanced graph. Arbitrarily assigning each remaining vertex an error of one in each colour is not an equivalent hypothesis (see Section 6). No positive fraction of the full order is asserted for the deletion guarantee. The result strengthens the full-host transversal theorem of Davis and uses the same classical Gallai tool.

## 4. At most one complementary palette pair can occur

A family of palettes is called intersecting if it contains no complementary pair. For any palette family P hitting every three-group partition, the link of each colour c is a connected graph on the five other colours: every nontrivial cut A|B of those five is hit by an edge of the link, since {c},A,B is a partition. Thus every colour belongs to at least four palettes.

**Lemma 3 (analytical maximal-family reduction).** An intersecting palette family P with all six links connected has at least nine triples. If it has nine, it is a 2-(6,3,2) design with one triple deleted. If it has ten, up to colour relabeling it is one of the following: the star, that design, that design with one triple replaced by its complement, or the family F with degree sequence (8,6,4,4,4,4).

*Proof.* Extend P to a maximal intersecting family by choosing one member of each unfilled complementary pair. Its size is ten. For such a maximal family let d_c be its colour degree and e_{cd} the number of triples containing both c,d. Among the ten complementary pairs, four have a member containing both c,d and a member containing neither; the other six split c,d. Therefore

    d_c+d_d=6+2e_{cd}.                                    (3)

All degrees have the same parity. The connected links require degrees at least four; the sum is thirty. If they are odd they all equal five. If even, the possibilities, sorted, are (10,4,4,4,4,4), (8,6,4,4,4,4), and (6,6,6,4,4,4).

A maximal family is determined by the link of any one colour: triples not containing that colour are exactly the complements of the unchosen triples containing it. In the all-five case (3) makes the link a 2-regular graph on five vertices, hence C5. This gives a unique design up to labels, with every pair in exactly two triples. In the (6,6,6,4,4,4) case take a degree-four colour: its link is connected, with degree sequence (2,2,2,1,1), hence a path P5. Removing an edge from the C5 link of a design by flipping one containing triple produces exactly this link; thus the class is unique. In the (8,6,4,4,4,4) case take the degree-eight colour: the complement of its link is a matching on the four degree-four colours, with the degree-six colour isolated, again specifying a unique class F. Degree ten is the star.

For nonmaximal P, connected links give 3|P|>=24, so |P|>=8. If |P|=8, all degrees are four. Choose any one triple from each of the two unfilled complementary pairs. The resulting maximal family must have all degrees of the same parity, which requires the two added triples to be identical (all degree increments even) or complementary (all odd). Both are impossible since they belong to distinct complementary pairs. If |P|=9, its two maximal extensions differ by one complementary swap, reversing parity of every degree. Exactly one extension has odd degrees and hence is the all-five design. This proves the assertions without enumerating the 1,024 possible maximal families. QED.

Davis's reported enumeration and certificate already identified the design and its one-flip neighbour, and the third class F. Lemma 3 provides an independent elementary derivation of the classification before excluding F, including the nine-palette minimum; it does not claim the earlier classification as new.

**Theorem 4 (full-host reduction).** Assume t>1232 (equivalently t>=1234 for even t). If the balanced host contains no rainbow 2K3, at most one complementary pair has both members present. If exactly one such pair T,T^c occurs, then the full palette family is precisely D union {T^c}, for a 2-(6,3,2) design D containing T, and the other nine palettes form D minus {T}. Each of T,T^c has at most 9t^2 triangles. Each of the nine other palettes survives deletion of any additional set of at most 30 vertices after deletion of the two ambiguous types by at most six vertices.

*Proof.* For every complementary pair with both members present, choose one triangle of one member. All triangles of the opposite member meet it; deletion of its three vertices kills the opposite palette. If at least two pairs are present, choose both triangles in two of those pairs and one triangle in all other such pairs. At most 12+3(10-2)=36 vertices are deleted. The resulting family is intersecting and missing both choices in at least two pairs, so has at most eight palettes. Theorem 2 with s=36 ensures all its links are connected, contradicting Lemma 3.

If there is exactly one pair, choosing both triangles kills both ambiguous palettes with at most six vertices; all other pairs have at most one member present in the full host. The remainder is intersecting with at most nine palettes, so it has exactly nine, by Theorem 2 and Lemma 3, and must be D minus T. Hence all nine were already present and no further palettes are possible outside D union {T^c}. A fixed triangle of either ambiguous type meets every triangle of the other type. At each vertex, at most 3t^2 triangles of any given palette can occur: choose the two incident colours in three ways and their endpoints in at most t^2 ways. This bounds both ambiguous counts by 9t^2. Further deletion of at most 30 vertices preserves the nine-palette lower bound, while no new palette can appear. QED.

In the zero-ambiguity case Lemma 3 applies directly to the full host, and the star is impossible: (1) gives R>=3nt^2+2nt, whereas 2 sum_{T containing a}x_T<=5nt^2 by the pair capacities. The class F is excluded conditionally on the pointwise certificate in Davis's dossier (see below). The remaining design, one-flip, nine-palette and ambiguous cases have not been excluded. Thus the theorem is a reduction of the original existence problem, not an assertion that the conjecture holds.

### Robust transfer of the four-vertex certificate

Davis's [four-vertex certificate](https://github.com/1337isnot1337/solved-conjectures/blob/main/docs/research-results/erdos-tuza-rainbow-triangles/four-vertex-weights.json) and [verification source](https://github.com/1337isnot1337/solved-conjectures/blob/main/docs/research-results/erdos-tuza-rainbow-triangles/four_vertex.py) assign integer weights W(T,r,c) to a rooted coloured triangle T and a test colour c, extended equivariantly. The source reports that the score

    F_4 = sum_w sum_{r!=w} sum_c W(T_w,r,c)(6 1_{colour(rw)=c}-1)

is at least 12 on every four-vertex pattern with all rainbow palettes in F. We inspected the weights (maximum absolute listed entry 124) and the finite-verifier logic statically, but did not replay the 6^6 patterns. The following transfer is conditional on that pointwise inequality.

In the induced U after deleting s vertices from the exact balanced host, sample four distinct ordered vertices uniformly. Conditional on T_w (the other three vertices), the conditional test-colour probabilities at r are (t-h_c-e_c)/(N-3), where h_c counts its neighbours of that colour in the deletion set and e_c counts its two incident edges within T_w. Both are nonnegative and sum_c(h_c+e_c)=s+2. The conditional score for (w,r) is bounded in absolute value by

    Wmax/(N-3) sum_c |(s+2)-6(h_c+e_c)|
      <= 10 Wmax (s+2)/(N-3).

The last inequality follows by convexity over the simplex of six nonnegative entries with sum s+2, maximized at a vertex. There are twelve choices (w,r), so |E F_4|<=120 Wmax(s+2)/(N-3). If N-3>10 Wmax(s+2), this contradicts the reported pointwise minimum 12. This removes the need to pass to infinite lexicographic strings for a large host with a small deletion. The finite inequality and its error bound are our written deduction; the underlying certificate, its weights and its reported exhaustive test belong to Davis. This transfer does not verify that test.

## 5. A quadratic incidence inequality incorporating positive slack

**Theorem 5.** Every exact balanced six-colouring satisfies

    3 sum_T x_T^2 + 4 sum_{a!=b} B_{aab}^2
       <= 15 n^2 t^3 + 2nt(3t-1) B.                      (4)

*Proof.* Fix distinct colours a,b and ordered vertices u,v. Let p_uv be the number of w with colours uw=a and vw=b, so p_uu=0. Then sum_{u,v}p_uv=nt^2. For each closing colour c let L_{ab,c}=sum_{u,v: colour(uv)=c}p_uv. There are exactly nt ordered edges of each colour. Cauchy–Schwarz gives

    sum_{u,v} p_uv^2 >= (1/(nt)) sum_c L_{ab,c}^2.

For c not a,b, the mass L_{ab,c} is x_{abc}: the ordered a,b path through a rainbow triangle is unique. For c=a it is 2B_{aab}; for c=b it is 2B_{bba}, because there are two choices of the repeated edge on the path.

For an unordered vertex pair {x,y}, let r_a(x,y) count their common neighbours in colour a. Double-counting the two distinct common middle vertices of a,b paths gives the exact identity

    sum_{u,v} binom(p_uv,2)=sum_{x<y} r_a(x,y) r_b(x,y).

Indeed the endpoints u and v may be chosen independently from the disjoint sets of common a-neighbours and common b-neighbours of x,y. Now let c be the colour of xy, and D_xy=sum_{a!=c} r_a(x,y). Then r_c<=t-1 and r_a<=t for all other colours. Summing over the fifteen unordered colour pairs,

    sum_{a<b} r_a r_b
      = r_c D_xy + (1/2) sum_{a!=c} r_a sum_{b!=a,c} r_b
      <= (3t-1)D_xy.

Finally sum_{x<y} D_xy=B, because every bicoloured triangle is counted exactly once at the edge of its singleton colour. Combining sum p_uv^2=nt^2+2 sum binom(p_uv,2) with the Cauchy–Schwarz bound and summing over a<b gives (4). Each rainbow palette contributes to exactly three colour-pair sums, and each bicoloured type to exactly one. QED.

**Corollary 6 (necessary macroscopic slack).** Let b=B/(nt^2) and assume the no-2K3 condition and t>1232. Since at most one complementary pair has both members, its smaller count is at most 3t^2. Indeed the earlier codegree star theorem in [the first structural note](eulerian_rainbow_structural_certificates_20261210.md) gives either a smaller count at most 18t, or both families through a common vertex (each has at most 3t^2 triangles). Hence the sum of the ten larger counts, one per pair, is at least R-3t^2. Cauchy–Schwarz and (1), (4) yield

    (3/10)(5-(2/3)b-3/n)^2 + (2/15)b^2
       <= (6-2/t)b + 15/t.                               (5)

Here R>=3nt^2+2nt makes the quantity squared on the left positive; the 30 ordered bicoloured counts have sum B. In particular along any unbounded sequence of counterexamples,

    liminf b >= 15-(15/4)sqrt(14) > 0.96.

To see this, take a converging subsequence of b in [0,3], then (5) gives (4/15)b^2-8b+15/2<=0, with the smaller root as stated. This is a stronger necessary slack than excluding just the fully saturated geometry. Even without Theorem 4, every complementary pair with both members present has counts at most 9t^2, so the weaker 90/n in (5) gives the same limiting bound. The upper bound b<=3-3/t from (1) is still compatible with (5). The inequality alone does not close the problem.

The Cauchy–Schwarz step can be retained pair by pair (rather than summed) to produce additional constraints on each ordered bicoloured type. No lower bound is inferred from a failed sufficiency condition.

### Exact defect and its zero set

For each vertex pair xy of colour c, define e_xy=t-1-r_c(x,y), D_xy as above, and

    Q_xy = e_xy D_xy + (2/5) D_xy (5t-D_xy)
             + (1/2) sum_(a!=c) (r_a(x,y)-D_xy/5)^2.

All terms are nonnegative. Expanding the quadratic gives the exact identity

    sum_(a<b) r_a r_b = (3t-1)D_xy - Q_xy.

Consequently (4) strengthens to

    3 sum_T x_T^2 + 4 sum_(a!=b) B_{aab}^2
       <= 15 n^2 t^3 + 2nt(3t-1) B - 2nt sum_(x<y) Q_xy.      (4a)

The two local defect totals satisfy sum D_xy=B and sum e_xy=B, the second by summing t-1 over all 3nt unordered edges and subtracting the 3M monochromatic edge-triangle incidences in (1). Thus Q retains correlations between the two descriptions of bicoloured slack that the scalar B discards. Its zero set is particularly rigid.

**Theorem 6a (classification at zero local defect).** If Q_xy=0 for every pair, equivalently D_xy belongs to {0,5t} for every pair, the balanced colouring is a resolvable 2-(25,5,1) design or a specific blow-up of such a design. In either case it contains a rainbow 2K3.

*Proof.* Call x,y twins if their edges to every third vertex have identical colours. This is an equivalence relation: for three vertices related by consecutive twin pairs all three internal edges have the same colour, and their incidences to every fourth vertex agree. Each nonsingleton twin class therefore has a single internal colour and all cross-class edges have a single colour. If D_xy=5t, all five other-colour common-neighbor counts are t. Their neighbour sets coincide outside x,y and the remaining neighbours have colour c, so x,y are twins and e_xy=0. Conversely twins have D_xy=5t and Q_xy=0. If D_xy=0 then all five other common-neighbor counts vanish, and Q_xy=0. The equivalence follows also from the nonnegative middle term of Q.

Quotient by the full twin classes. There is no bicoloured triangle on three distinct classes: its singleton-colour edge would have a positive D, so its endpoints would be twins. Hence for each colour the corresponding quotient graph is a disjoint union of cliques (a length-two path of that colour can only close in the same colour). Let the class weights be their sizes. Every colour-clique in the quotient has the following exact total-weight rule for any member class of size w: the total is t+1 if the member is nonsingleton with that internal colour, and t+w otherwise. This is just the original degree t, counting within-class neighbours only for its internal colour.

If all classes are singletons then D=0 for all pairs. Each colour graph is a union of cliques of size t+1, and t+1 divides 6t+1=6(t+1)-5. Since t>0, t=4. The six clique partitions form a resolvable 2-(25,5,1) design.

Otherwise fix any nonsingleton class of size w. For each colour different from its internal colour its quotient clique must contain only classes of that same size: a singleton or an internally coloured member would require weight t+1 instead of t+w, while a noninternally coloured member of another size would require a different weight. Consequently w divides t and all vertices in different-sized classes must be joined to it by its internal colour. Their total number is at most t-w+1. If two different nonsingleton sizes existed, each would occupy more than half of all vertices (at least n-t+w-1), an impossibility. Thus all nonsingletons have one size w>=2. Let s be the number of singleton classes and q the number of size-w classes. As w divides t, n=6t+1=s+qw implies s congruent to 1 modulo w, so s>0; also s<=t-w+1<t+1.

Write q_a for the number of nonsingleton classes with internal colour a. Every singleton is joined to each nonsingleton in the latter's internal colour. If q_a=0, a singleton would have at most s-1<t neighbours of colour a, impossible. Thus q_a>0 for each a. All singleton classes and all q_a nonsingletons of internal colour a lie in one a-clique, because each singleton is joined in a to all those nonsingletons and the quotient a-graph is a union of cliques. The weight rule gives s+w q_a=t+1. Summing over six colours and using n=s+wq gives 6t+1=6(t+1)-5s, hence s=1 and q_a=t/w=:h. Now every other a-clique contains h+1 nonsingleton classes, all noninternally coloured a. Therefore h+1 divides q-q_a=5h. It divides five, and h>=1 forces h=4. There are exactly 25 quotient vertices: one singleton and 24 size-w classes. Each colour partitions them into five cliques of order five, one clique containing the singleton and four classes whose internal colour is that colour. Every pair of quotient vertices belongs to exactly one clique over all six partitions. This is a resolvable 2-(25,5,1) design. The preceding argument also specifies the entire blow-up: t=4w, the singleton stays of size one, and each other class has size w and internal colour of its edge to the singleton.

For completeness the 25-vertex quotient forces the target directly. A block of any colour meets each block of any other colour in exactly one vertex: intersections have size at most one by uniqueness of the pair colour, and the five blocks partition its five vertices. Fix a palette of three colours and a vertex v. For each of the three choices of its two incident colours, choose a neighbour x in the first of them (four choices). The blocks of the second colour through v and the remaining colour through x meet in a unique y, distinct from v,x. This gives exactly twelve triangles of the palette through v and exactly 100 in total. Fix one of them; at most 36 triangles of the complementary palette meet its three vertices. A disjoint complementary triangle exists. Choosing one original vertex from each of the six distinct quotient classes lifts this witness. QED.

Conversely the described blow-up of any such design is exactly balanced: a nonsingleton has w-1 internal neighbours, three other large classes and the singleton in its internal colour, and four large classes in every other colour. The singleton has four large classes per colour. A bicoloured triangle can only have its singleton edge inside a twin class. Thus D_xy is always zero or 5t and every Q_xy vanishes. This supplies nontrivial positive-slack instances of the extreme identity, not hypothetical feasible count vectors. Every actual counterexample must have a pair with 1<=D_xy<=5t-1; in particular its summed defect in (4a) is strictly positive, at least (2/5)(5t-1). This does not yet bound that defect at the macroscopic scale. The earlier saturation case is the w=1 member; the all-size-one case was already known. The new characterization includes positive B and rules out the entire zero-defect family.

### Spectral forcing condition from one colour

**Theorem 6b.** Write A_a for the symmetric zero-diagonal adjacency matrix of colour a, P=11^T/n, and lambda_a=||A_a-tP||_op. If for even t>9 there is any colour a with

    lambda_a < t(t-9)/(n-t),

then there is a rainbow 2K3.

*Proof.* Put X_a=A_a-tP. Exact regularity gives X_a P=P X_a=0, and ||X_a||_F^2=nt-t^2=t(n-t). For distinct a,b,c, the trace tr(A_a A_b A_c) counts each triangle of palette {a,b,c} exactly once: the order of the three edge colours fixes its oriented traversal and starting vertex. Expand using P to obtain x_{abc}=t^3+tr(X_a X_b X_c). Cauchy–Schwarz for the Frobenius product and the operator-norm inequality for multiplication give

    |tr(X_a X_b X_c)| <= lambda_a ||X_b||_F ||X_c||_F
                        = lambda_a t(n-t).

Thus every palette containing a has more than 9t^2 triangles. There is at least one triangle of a palette not containing a: by (1), R>=3nt^2+2nt while 2 sum_(T containing a)x_T<=5nt^2, since each such triangle consumes two pair capacities at a. Fix that triangle. Of the triangles of its complementary palette, at most 9t^2 meet it by the per-vertex palette bound, so a disjoint one exists. QED.

The proof uses the norm of only one colour, with no simultaneous diagonalization hypothesis. The spectral condition is sufficient rather than necessary. Every putative counterexample must violate it in all six colours. For the zero-defect blow-ups above it is not the reason for forcing: those graphs can have large nontrivial eigenvalues. The exact quotient and the spectral condition are two different usable routes.

### Exact reader on a twin quotient, even away from zero defect

For any complete six-colouring, quotient by the full twin equivalence just defined, with q classes of sizes w_i. No hypothesis on Q is needed. A rainbow triangle necessarily uses three distinct classes, since two vertices in one class have equal colours to the third. Consequently its palette counts are exactly the sums of w_i w_j w_k over the corresponding triples of distinct quotient classes. A pair of complementary-palette triangles on the quotient lifts to vertex-disjoint original triangles if and only if each common quotient class has weight at least two. There can be at most one common class, because two would give the same coloured cross edge. These two observations characterize the protected existence reader exactly, including singletons. Replacing the weighted quotient by its unweighted palette counts alone would lose the capacity information for a shared class.

There is a complementary matrix explanation. Let U have orthonormal columns equal to the class indicators divided by sqrt(w_i), and let W be the orthogonal complement of its column space. Every colour adjacency matrix preserves both spaces: the cross-class blocks are constant and the within-class blocks are either zero or the all-ones matrix minus the identity. On the zero-sum subspace of a nonsingleton class only its internal colour acts nontrivially, as minus the identity. Thus for three distinct colours the mixed product acts as zero on W, so

    tr(A_a A_b A_c)=tr(M_a M_b M_c),    M_a=U^T A_a U.

The off-diagonal entries of M_a are sqrt(w_i w_j) when the cross edge has colour a, and its diagonal entry is w_i-1 exactly for a class of internal colour a (zero otherwise). Under exact balance, put s=(sqrt(w_i))_i, P_q=ss^T/n and Y_a=M_a-tP_q. Then

    x_{abc}=t^3+tr(Y_a Y_b Y_c),
    ||Y_a||_F^2=nt-t^2-sum_(i with internal colour a)(w_i-1).

This follows by the invariant orthogonal decomposition: the omitted contrast eigenvalues are -1 with the displayed multiplicities. In particular the sufficient spectral test in Theorem 6b can use ||Y_a||_op times the product of the other two reduced Frobenius norms, for every pair of colours b,c. It must still give x_{abc}>9t^2 for all those pairs. The reader reduction is exact, not an assertion of small q in a general host.

Formation is chargeable. For each of six colours c, make the length-n colour row of each vertex, putting c at its own position instead of a loop. Two rows in that family are equal exactly when their vertices are twins joined by colour c. Inserting these rows into a trie with the fixed six-symbol alphabet identifies the equivalence classes deterministically in O(n^2) symbol operations and O(n^2) nodes, including reading the explicit input. No probabilistic hashing is required; the nontrivial classes from different c cannot overlap because a twin class of size at least two has a unique internal colour. Read one representative edge per class pair to form the quotient and retain a vertex list per class. Once supplied, the weighted palette-count reader costs O(q^3) arithmetic operations with counts of O(log n) bits; testing pairs of complementary quotient triangles directly costs O(q^6) in the worst case and uses the weight-at-least-two criterion, or can stop on the first witness. When q=25 and the weights grow as in Theorem 6a, all of these post-formation reader costs are independent of n in arithmetic-operation count. The O(n^2) acquisition/formation work and bit costs have not disappeared.

### Exact five-colour incidence inversion

Fix a colour a. On the other five colours put z_ij=x_{aij}, Z=sum z_ij, and y_ij=x_{[6] minus {a,i,j}}. Let B'=sum_{i<j, i,j!=a} B_ij; write B_i=sum_{j!=i,a} B_ij and z_i=sum_{j!=i,a}z_ij. Then for every pair i,j not a,

    y_ij = nt^2/3 - 2B'/3 - Z/3
           + B_i+B_j-2B_ij + (z_i+z_j)/2-z_ij.           (6)

Indeed put s_ij=nt^2-2B_ij-z_ij. Equation (1) says s_ij is the sum of the three y_kl whose pairs are disjoint from {i,j}. Let Y=sum y and Y_i=sum_{j!=i}y_ij. Summing gives 3Y=sum s and 2(Y-Y_i)=sum_{j!=i}s_ij. Substitution in s_ij=Y-Y_i-Y_j+y_ij yields (6). In particular all these five-colour palette counts are determined by the residual pair capacities, without a linear solve or a realization assumption.

Since B'=B-(5nt^2-2Z)/2<=nt^2/2-3nt+Z, (6) gives y_ij>=2nt-Z; the remaining two bracketed incidence contributions are nonnegative. Every colour occurs on a rainbow triangle by the full-host transversal theorem (choose it as a singleton group). Thus in a no-2K3 host some z_ij>0, and its complementary count y_ij<=9t^2. Necessarily

    Z >= 2nt-9t^2 = 3t^2+2t.                               (7)

If the full palette family is intersecting, y_ij=0 for that pair and Z>=2nt. This links each colour's rainbow incidence to exact balance and pair slack. Alternatively multiply (6) by z_ij and sum; exact cross-intersection gives sum z_ij y_ij<=9t^2 Z. Keeping the additional nonnegative terms can only strengthen the bound. There is no claim that (7) is sharp.

## 6. Falsifier for approximate degree balance and a stability exclusion

Partition 6t+1 vertices into six blocks, one of size t+1 and five of size t. Colour all edges inside a block with colour six. Colour all edges between blocks by a proper five-edge-colouring of K6, which is a 1-factorization (for example vertices infinity and Z/5; colour r matches infinity with r, and the remaining pairs {r-i,r+i} for i=1,2).

Each vertex has every colour degree between t-1 and t+1. Nevertheless every rainbow triangle uses only the first five colours: triangles spanning two blocks repeat a cross-edge colour, and triangles within one block are monochromatic. Thus the target fails with a degree error of at most one, even at the exact order and even t. The graphon with six equal blocks is exactly uniform in normalized colour degree. It follows that degree-density balance alone cannot prove the desired forcing result. Davis's separate cut-based construction also shows that positive limiting density of rainbow 2K3 cannot be required even under exact balance; it has a different mechanism.

Every triple of the five outer colours occurs on exactly two block triangles. To verify this without enumerating K6, every triangle of the properly edge-coloured quotient is rainbow, and each colour pair appears in six wedges. In the notation of the five-colour inversion, the sum of the three disjoint-pair palette counts is six. Summing over all pairs, then over pairs incident with one colour, as in (6), uniquely gives every count equal to two. Hence every outer palette has at least 2t^3 realizing triangles in the blow-up.

If an exact balanced host differs from such a template on e unordered edges, each palette can lose at most e(n-2) realizing triangles. For e(n-2)<2t^3-9t^2, every outer palette retains more than 9t^2 triangles. A rainbow triangle containing colour six exists in the exact balanced host (Theorem 2 for sufficiently large t, or Davis's full-host transversal theorem for all t). Its complementary palette is outer and at most 9t^2 of that palette's triangles can meet it. Thus the host contains a rainbow 2K3. Consequently for t>=6 an exact balanced counterexample is separated from every such near-balanced six-block template by at least (2t^3-9t^2)/(n-2) edge edits. The unbalanced template itself, despite being within one of each target degree, is not a counterexample to the exact problem.

## 7. Sharp order of the robust transversal scale

Davis's updated dossier (live page also inspected at this cut, including its square-root deletion construction) gives a regular graph on 2m+1 vertices which becomes a complete bipartite graph after deletion of s vertices, for the smallest s with s(s-1)>=m, and proves optimality of that deletion number for the complete-cut target. Applying the construction with m=3t and decomposing the graph and its complement into three t-regular colours each yields a balanced six-colouring in which a partition of sizes (1,2,3) has no transversal after deletion of O(sqrt(t)) vertices: the large group is the graph that becomes a cut, and a triangle crosses a cut an even number of times. This is a consequence of the external construction, not a new construction of that graph.

**Theorem 7 (three-clique obstruction for group sizes 1,1,4).** For every positive even t, set d=2t and let s be the smallest integer with s(s-1)>=2d. There is an exact balanced six-colouring of K_(6t+1) and a deletion set S of size s such that the remaining colouring has no triangle transversal to a partition of group sizes (1,1,4).

*Proof.* First form a d-regular graph H on 3d+1 vertices. Partition its vertices into S of size s, two large blocks of size d and a small block of size d-s+1. These sizes are positive: d>=4 and d(d-1)>=2d. Place a clique in each of the three blocks and no edges between blocks. Join every vertex of S to every vertex of the small block. Choose any simple graph J on S with [s(s-1)-2d]/2 edges, an integer between zero and binom(s,2). For each x in S let j_x be its J-degree. Since sum_x(s-1-j_x)=2d, partition the vertices of the two large blocks among the vertices x of S in sets of sizes s-1-j_x, and join each such vertex only to its assigned x in S. Add J inside S.

Each large-block vertex has d-1 clique neighbours and one assigned neighbour. Each small-block vertex has d-s clique neighbours and s neighbours in S. Each x in S has d-s+1 small-block neighbours, s-1-j_x assigned neighbours and j_x neighbours in J. Thus all degrees equal d. The complement is 2d-regular. Every finite even-regular graph is decomposable into spanning 2-factors: orient each Eulerian component so indegree equals outdegree; split each vertex into its outgoing and incoming copy; Hall's theorem decomposes the resulting regular bipartite graph into perfect matchings. Projecting each matching gives a directed cycle cover, hence a spanning undirected 2-factor (opposite orientations of the same original edge cannot both occur). Group these factors in batches of t/2. This partitions H into two t-regular colours, A and B, and its complement into four such colours. After deleting S, H consists of three disjoint cliques; a triangle then has either zero, two or three edges of the merged complement colour C. It never has exactly one. This proves absence of an A,B,C transversal. QED.

Consequently Theorem 2 has the correct order in the worst case over partitions: every deletion of size c sqrt(t) for an absolute c>0 preserves all transversals, but for the two unequal group-size types there are exact examples where a deletion of size O(sqrt(t)) destroys them. This is a sharp order statement, not an optimal constant or a no-2K3 construction. The induced palette family may have many other rainbow triangles. For comparison, the equal group sizes (2,2,2) permit the linear deletion bound reported by Davis, via the monochromatic-star theorem of Gyárfás and Simonyi.

## 8. Next mathematical obligation, cost and attribution

The remaining target is explicit: exclude the design D and its one-flip/missing-triple family under exact balance, or construct a genuine exact balanced realization. For a counterexample with an ambiguous pair, the nine-palette core is robust after deleting up to 36 vertices and the two ambiguous counts are at most 9t^2; (4)-(7) constrain their possible slack. The source-reported four-vertex flag certificate excludes F only subject to its finite pointwise check. Do not silently assume that a near-balanced graphon can be rounded, that any complementary palette pair is disjoint, or that the quadratic relaxation is sufficient.

No search over colourings or certificate execution occurred. The palette classification has a constant-size analytical proof. The data needed for (4) can be accumulated from triangle counts and common-neighbour counts of a supplied complete colouring (direct O(n^3) enumeration, O(n^2) edge storage; counts require O(log n) bits for fixed number of colours). The inequalities do not imply a cheaper way to acquire an unsupplied colouring or to solve its realizability problem. For finding a witness in a supplied host, the proofs of exclusion only certify the structural conditions; a direct search can enumerate all triangles and test complement disjointness. No runtime improvement or external priority is claimed.

Sources and scope: P. Erdős and Zs. Tuza, *Rainbow Subgraphs in Edge-Colorings of Complete Graphs*, 1993, DOI 10.1016/S0167-5060(08)70377-7, original problem; M. Axenovich and F. C. Clemen, [arXiv:2209.13867](https://arxiv.org/abs/2209.13867), lexicographic products for clique avoidance; F. C. Clemen and A. Z. Wagner, [arXiv:2303.15476](https://arxiv.org/abs/2303.15476), balanced rainbow-K4-free constructions. A. Gyárfás and G. Simonyi, [Edge colorings of complete graphs without tricolored triangles](https://www.renyi.hu/~simonyi/galcol.pdf), Theorem A and Lemma A, pp. 2–3 of the 2002 preprint (J. Graph Theory 46, 2004), Gallai decomposition. Cinna Davis's dossier and July 2026 report linked in Section 1. The new contributions are the finite deficit certificate in this use, its robust three-group consequence, the analytical maximal-family derivation and full-host ambiguity reduction, the robust finite flag transfer, incidence bounds (4)-(7) including the exact local defect and its zero-set classification, the single-colour spectral test, the weighted twin-quotient reader with formation accounting, the explicit one-unit degree and stability falsifier, and the three-clique deletion construction. Earlier wedge identities, classical decomposition, design classification by enumeration, lexicographic criterion, the two-block cut deletion construction and source certificates retain their original attribution. Written proof only; independent review and formal verification pending.

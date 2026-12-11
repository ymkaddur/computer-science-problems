# A second macroscopic obstruction: failure of the colour adjacency algebra

11 December 2026. Written mathematical derivation, AI-assisted under human research direction. Independent review, priority assessment and formal verification pending. This attacks a different regime from the earlier small-Q stability proof. No unrestricted resolution of CSP-0081 is claimed.

## 1. Statement

Consider the exact balanced six-colouring of K_n, n=6t+1 with t positive and even. Write A_a for the symmetric zero-diagonal adjacency matrix of colour a, and let L be the real linear span of I,A_1,...,A_6. Let Pi be orthogonal projection for the Frobenius inner product. Define

    P_ab=Pi(A_a A_b),   R_ab=A_a A_b-P_ab,
    V=sum_(a<b) ||R_ab||_F^2.

This is the failure of the six-colour partition to determine the two-step intersection counts. It is not the previous local twin defect Q. In an exact symmetric association scheme with these relations V=0. Conversely V=0 implies closure of all colour products, including squares, because sum_b A_a A_b=tJ-A_a belongs to L.

**Theorem 1 (macroscopic algebra-closure gap).** There exist absolute constants kappa>0 and t_1 such that every exact balanced host with even t>=t_1 and no rainbow 2K3 satisfies

    V >= kappa n^4.                                             (1)

No upper bound on the earlier Q is assumed. The proof classifies the possible zero-closure limits, allowing fractional colours in the limit, then uses exact finite degree balance to exclude them. The constants are nonquantitative. In particular, sufficiently large exactly balanced symmetric association schemes, and sufficiently close approximations in the indicated product norm, force the desired rainbow pair.

The original question is due to Erdős and Tuza (1993, DOI 10.1016/S0167-5060(08)70377-7). The full-host transversal theorem used at the end is due to [Davis, Erdős–Tuza's rainbow disjoint-triangles problem](https://itsdavis.com/solved-conjectures/docs/research-results/erdos-tuza-rainbow-triangles/) (section "Every partition of the palette into three classes occurs on a triangle", accessed 11 December 2026); the earlier [robust transversal note](rainbow_robust_palette_reduction_20261210.md) also proves it for the sufficiently large hosts needed here. We use the theorem with the exact six degrees: every partition of the six colours into three nonempty groups has a triangle transversal to those groups.

## 2. Exact variance identity and local meaning

Use the notation of the earlier [quadratic incidence note](rainbow_robust_palette_reduction_20261210.md). Thus x_T counts rainbow triangles of palette T; B_aab counts bicoloured triangles with repeated colour a and singleton b, B is their total, and Q_xy is the local defect defined there.

For a!=b let p_ab(x,y)=(A_a A_b)_(x,y), the number of ordered a,b paths from x to y. Its diagonal is zero. Since ||A_c||_F^2=nt and the seven matrices defining L are orthogonal, its projection coefficient on A_c is the mean of p_ab over the ordered edges of colour c. The sum of p_ab on those edges is x_{abc} if the three colours are distinct, and 2B_aab or 2B_bba if c=a or b respectively. Consequently R_ab is the exact within-closing-colour residual.

Counting choices of two different middle vertices of an a,b path gives

    sum_(x,y) p_ab(x,y)^2
       = nt^2 + 2 sum_(x<y) r_a(x,y) r_b(x,y),

where r_a counts common a-neighbours. For an edge xy of colour c, write D=sum_(a!=c)r_a and e=t-1-r_c. The identity

    sum_(a<b) r_a r_b=(3t-1)D-Q_xy

follows by expanding the definition of Q. Also sum_(x<y)D=B by counting each bicoloured triangle at its singleton edge. Pythagoras in the projection now gives the *equality*

    3 sum_T x_T^2 + 4 sum_(a!=b) B_aab^2 + nt V
       = 15 n^2 t^3 + 2nt(3t-1)B - 2nt sum_(x<y) Q_xy.        (2)

The preceding inequality discarded V; (2) retains it. In particular high dispersion of path counts, including the antisymmetric part of their product matrices, incurs a real subtraction in the incidence budget. Since Pi(A_a A_b)=Pi(A_b A_a), the commutator satisfies

    ||[A_a,A_b]||_F^2 <= 4 ||R_ab||_F^2.

The converse implication does not hold: commuting colour matrices need not have their products in the seven-dimensional span.

## 3. Passing to the limit without assuming a pure graphon

Suppose a sequence of counterexamples has t tending to infinity and V/n^4 tending to zero. Then ||R_ab||_F^2=o(n^4) for all a,b, including equal indices, by the square relation in Section 1.

Represent the six adjacency matrices as step kernels W_{a,n} on [0,1]^2, with each vertex interval of length 1/n. Put the diagonal vertex cells in an additional dummy colour of density 1/n. Pass to a subsequence for which all finite coloured homomorphism densities converge (a diagonal selection from the countable family of finite coloured graphs). By Lovasz and Szegedy, [Limits of compact decorated graphs, arXiv:1010.5155v1](https://arxiv.org/abs/1010.5155), Theorem 2.5 and Example 2.8, the limit has symmetric measurable kernels W_a>=0 with sum_a W_a=1 almost everywhere; the dummy colour has integral zero. Their degree functions equal 1/6 almost everywhere: the single-edge and two-edge monochromatic star densities give the first and second moments of the degree, 1/6 and 1/36, hence zero variance. This uses the finite-colour probability-distribution limit, not a claim that the individual kernels take only the values zero and one.

For colours a,b, let

    K_ab(x,y)=integral W_a(x,z) W_b(z,y) dz.

In the finite kernels the corresponding product has value p_ab(x,y)/n. For each closing colour c pass to a common subsequence along which the projection coefficient on A_c divided by n tends to k_ab^c. These coefficients lie between zero and t/n. The small projection residual implies

    integral W_c(x,y) [K_ab(x,y)-k_ab^c]^2 dx dy=0.             (3)

Here is a justification that avoids any assumption of strong convergence of the individual colour kernels. The finite version of this integral, with the finite coefficient, is the off-diagonal part of the squared residual on colour c divided by n^4. Expand the square: the term with K_ab^2 is a coloured graph density on four vertices, two paths with common endpoints and the closing c-edge. The linear term is a triangle density and the constant term an edge density. All are covered by the cited decorated homomorphism theorem (nonedges of the pattern can be assigned the constant function 1). The coefficients converge and each integral is bounded. Taking limits gives (3). Thus K_ab=k_ab^c almost everywhere on the set where W_c>0.

Partition the six colours into groups according to equality of their complete signatures (k_ab^c)_(a,b). For each group G put U_G=sum_(a in G)W_a. At almost every pair (x,y) all colours with positive probability belong to exactly one signature group, by (3). Therefore the U_G are zero-one valued, form a partition of [0,1]^2, and each has constant degree |G|/6. They are symmetric. Each product U_G U_H as an integral operator has a kernel which is constant on the support of every U_J, by summing (3). Hence their real span is a finite-dimensional algebra. All products are symmetric, so the operators commute.

This grouping is necessary. A random-like sequence can have tiny V although the individual W_a are fractional. Treating them as pure would invalidate the proof.

## 4. The aggregate algebra forces equal-weight classes and uniform mixing

Each U_G is a compact selfadjoint Hilbert-Schmidt operator. Its positive powers belong to the same finite-dimensional span. A nonzero polynomial in its powers, with no constant term, therefore vanishes. Its nonzero eigenvalues belong to the finite root set of this polynomial and each nonzero eigenspace has finite dimension by compactness. Thus each U_G has finite rank.

The row functions of a finite-rank zero-one kernel lie, outside a null set, in a fixed finite-dimensional subspace of L2. There are only finitely many distinct zero-one row functions in that subspace: intersect it with L-infinity and use its finite-dimensional essential-supremum norm. The unit ball is compact and distinct zero-one functions have distance one. Taking the common partition according to the row type for every group U_G, and discarding null classes, gives finitely many positive-measure classes. By symmetry each U_G is constant on every class pair. This partition is the full simultaneous row quotient.

Pick one class B_i, and let G be its internal group, so U_G=1 on B_i times B_i. For any group H, on B_i times B_i the kernel of U_H^2 is the squared norm of its constant zero-one row, namely d_H=|H|/6. Since U_H^2 is constant on each group support, it has value d_H on the entire support of U_G. For almost every pair in that support, the two U_H rows have squared L2 distance 2d_H-2d_H=0. This holds for every H. Such a pair must belong to one and the same full row class. Therefore group G occurs only within the classes. Its constant positive degree d_G then forces every class to have internal group G and measure d_G. In particular, writing k=|G|, their number is

    q=6/k,   k in {1,2,3,6}.                                   (4)

We also recover the individual colours, rather than only their sums. Since every K_aa is constant on class pairs, for any function f with integral zero in each class,

    ||W_a f||_2^2 = <f,W_a^2 f>=0.

Symmetry implies W_a has image in the subspace of class-constant functions and annihilates its orthogonal complement. Thus its kernel is constant on class pairs. The internal U_G acts as (k/6) times the identity on the class-constant subspace. Hence U_G W_a=(k/6)W_a, but the product is in the span of the aggregate U_H by (3). Since W_a is supported on its own signature group H, it must be a scalar multiple of U_H; its degree gives

    W_a= U_H/|H|     for each a in H.                           (5)

So the possible limits consist of q equally weighted classes, with the same group of k colours inside every class (uniformly mixed), a complete quotient edge-coloured by the remaining groups, and uniform mixing within each of those groups. The group adjacency matrices on the q-vertex quotient are symmetric and commute; their products are in their span together with the identity. A group of s colours has quotient degree s/k, necessarily integral.

## 5. All possible quotient types are incompatible with exact finite balance

Any palette T occurring with positive coloured triangle density in the limit has x_T=Omega(n^3) in the original sequence. Indeed, the coloured triangle with specified distinct colours on its three labelled edges counts one orientation/starting vertex per physical rainbow triangle, so its homomorphism density is x_T/n^3. A fixed triangle meets at most 9t^2 triangles of any specified palette: at a given vertex there are three choices of its two incident colours and at most t^2 choices of neighbours. For sufficiently large n, a counterexample therefore cannot contain even one triangle of the complementary palette of a positive-density limit palette.

The following analysis exhausts (4).

- q=1: by (5) all six colours are uniformly mixed on the whole square, and every palette has positive density. This gives a complementary pair immediately.
- q=2: the three internal colours are mixed on both diagonal blocks, and the other three across them. Every palette with one internal and two distinct cross colours has positive density. Partition the six colours into one internal colour, the other two internal colours, and the three cross colours. An exact balanced host has a transversal triangle to this partition by the full-host theorem. Its complementary palette is one of those with positive density, a contradiction.
- q=3: the internal group has two colours. Remaining groups have sizes divisible by two. They cannot consist of two groups of size two, as each would give a 1-regular graph on three vertices. Thus all four external colours are uniformly mixed on all cross-class pairs. Every triple of external colours has positive density. Partition into the two singleton internal colours and the external four. The forced transversal has a dense complementary palette, contradiction.
- q=6: there is one internal colour c; the other five form the external groups. Two distinct external groups of size one would give disjoint perfect matchings on six vertices. Their union is a six-cycle (each alternating cycle has length at least four), and their product as permutations has order three, not at most two. They cannot commute. Thus the group size lists are exactly among (5),(4,1),(3,2),(2,2,1).

For q=6 with group sizes (5) or (4,1), every triple of external colours has positive density. For (5) this is immediate. For (4,1), the singleton group is a perfect matching; its complement on six quotient vertices contains triangles and also contains both other edges of a triangle on a matching edge. Uniform mixing gives every required triple. A transversal partition having c as a singleton forces a rainbow palette containing c whose complement is external, contradiction.

For (3,2), the degree-two quotient graph is a cycle of length six or two triangles. The former violates product closure: its square takes different values on distance-two and opposite pairs, which are in the same other external group. Thus it is two triangles; the degree-three group is the complete cut between them.

For (2,2,1), if either degree-two graph is not two triangles, it is a six-cycle. The singleton matching commutes with its adjacency matrix, hence is a fixed-point-free involutive automorphism of that cycle. It uses no cycle edge. The only such involution is the half-turn: reflections through opposite vertices have fixed vertices, and reflections through opposite edges use some cycle edges. The remaining degree-two graph is the union of the two parity triangles. This proves that in every such quotient one group of two colours lies within the two triangle blocks, while the other three colours are across their cut, either in one group or in a pair of groups of sizes two and one.

Call the two colours of the triangle group D, and the three cross colours H. Every palette with one colour from D and two distinct colours from H has positive density. If H is one group this is immediate. If H consists of a matching colour and a size-two group, a pair of distinct cross colours in the latter can both be used by choosing the opposite-class vertex not matched to either endpoint of the internal edge; the matching colour and either other colour can be used by choosing the vertex matched to one endpoint. There are three quotient vertices on the opposite side, so both choices are possible. The partition {c},D,H forces a transversal in every exact balanced host, and its complement is one of these dense palettes. Contradiction.

All cases are excluded. This proves (1): otherwise one could select a sequence of counterexamples with increasing t and V/n^4 tending to zero. Notice that approximate colour degrees alone cannot be used in the last step. The transversal theorem is applied to the original, exactly balanced hosts and only positivity of their dense complementary palette is transferred from the limit. The limit itself can be free of rainbow pairs.

## 6. An exact five-comparison identity on the design palette family

The nonquantitative gap above holds for all counterexamples. The following finite identity gives an additional, explicit obstruction on one of the two remaining palette branches (and its rare deviations). Relabel the six colours 0,...,5. Let the allowed 2-(6,3,2) design be

    D={012,013,024,035,045,125,134,145,234,235}.

This design is the one in Davis's palette classification, also analysed in the earlier robust note. Put s_T=x_T/(nt^2), b_uv=2B_uuv/(nt^2) for u!=v. The vector p_ab of projection coefficients on colour adjacencies divided by t is nonnegative, has sum one, and has entries s_abc for distinct colours and b_ab or b_ba at the repeated positions. (The sum follows from the total path count nt^2.) For now assume all palettes outside D are absent.

Define a comparison for four distinct colours by

    C(ab,cd;ad,bc)= [<P_ab,P_cd>-<P_ad,P_bc>]/(nt^3).

For convenience the following table specifies five comparisons, their exact expansion, and nonnegative weights. In each row the difference in the middle column means the indicated two dot products of projection coefficient vectors. All products and differences are finite real identities, not statistical approximations.

| i | Compared pairs | C_i | lambda_i |
|---|---|---|---|
|0|45,01 vs 41,50|s045(b01-b41)+s145(b10-b50)-s134*s035|s024*s125|
|1|02,41 vs 01,24|s024(b41-b01)+s012(b14-b24)-s013*s234|s045*s125|
|2|15,24 vs 14,52|s125(b24-b14)+s145(b42-b52)-s134*s235|s045*s012|
|3|40,52 vs 42,05|s045(b52-b42)+s024(b25-b05)-s234*s035|s012*s145|
|4|21,05 vs 25,10|s012(b05-b25)+s125(b50-b10)-s235*s013|s024*s145|

For example, row 0 uses that the closing-colour support of p45 is contained in {4,5,0,1}, and that of p01 in {0,1,2,3}; their common terms are s045*b01+s145*b10. The common support of p41 and p50 lies in {4,5,3}, producing the two repeated terms and s134*s035. The other four rows follow by the displayed design list; missing design palettes are permitted to have s_T=0.

Multiplying and summing cancels every b_uv term exactly: each consecutive pair of rows has opposite terms with the same product of three s's, including the last and first. Thus

    sum_i lambda_i C_i = -Pi_D,                                (6)

where Pi_D is the sum of the following five nonnegative products:

    s024*s125*s134*s035 + s045*s125*s013*s234
    + s045*s012*s134*s235 + s012*s145*s234*s035
    + s024*s145*s235*s013.

Each monomial consists of four palettes that are the four face palettes of a rainbow K4 in the palette design (pairwise sharing one colour, every colour used twice). This refers only to the palette configuration, not existence of a physical rainbow K4. Each of the ten design palettes occurs in exactly two monomials, as can be checked directly from the five displayed terms. If at least eight of the ten design palette counts are positive, at least one product is positive.

There is an exact trace comparison that controls each C_i by the projection residuals even when the colour matrices do not commute. For any two of the three pair partitions of four distinct colours, order each pair so that the two raw Frobenius products have equal trace by cyclicity. For example,

    <A_a A_b, A_c A_d>_F
      = tr(A_b A_a A_c A_d)
      = <A_c A_a, A_d A_b>_F.

The same applies after renaming colours to the other pair partitions. Projection terms do not depend on these orientations because the projection is symmetric. Cross terms vanish by orthogonality. Consequently, with E=max_(a<b)||R_ab||_F^2/(nt^3), every comparison satisfies |C_i|<=2E by Cauchy-Schwarz, with no commutativity assumption. Since each lambda_i<=1,

    Pi_D <= 2E sum_i lambda_i <= 10E.                         (7)

This proves that exact product closure is impossible for a design-supported host realizing at least eight palettes, even at finite t. If every design palette has normalized count at least mu>0, the weighted average of the negative comparisons in (6) is at most -mu^2, so E>=mu^2/2. More generally, if eight design palettes have normalized count at least mu, (7) gives E>=mu^4/10. These are explicit lower bounds on a specific portion of the macroscopic algebraic defect.

The certificate is robust to palettes outside D. Put epsilon=sum_(T outside D)s_T. Truncate each distinct-pair coefficient vector by removing only the entries corresponding to outside palettes, retaining its repeated terms. Each removed mass is at most epsilon. Each dot product of full vectors exceeds that of the truncated vectors by at most 2epsilon (use their nonnegative entries and total at most one). The difference of two such dot-product errors therefore has absolute value at most 2epsilon. Equation (6) holds for the truncated comparisons with the same weights, and the raw trace bound for the full comparisons gives

    Pi_D <= (2E+2epsilon) sum_i lambda_i <= 10(E+epsilon).      (8)

For the one-flip neighbour that replaces 012 by 345, the same computation is sharper: s012=0, and only row 0 among the positive-weight comparisons acquires an extra term, namely s345*s013 on its left dot product. Thus if the nine other design palettes are present, exact closure would require

    s345 = s134*s035/s013 + s045*s234/s024
           + s145*s235/s125.

This is a necessary equation, not an exclusion of the one-flip case by itself. With nonzero residual the corresponding undivided equality has error bounded by 2E sum_i lambda_i. All divisions in the displayed equation use positive palette counts.

The finite identity (6) is a direct written elimination of the bicoloured slack variables in one cycle; it is separate from the limit theorem. It does not assert that every counterexample has eight dense design palettes or that these lower bounds alone close the unrestricted regime.

## 7. Consequence for the combined macroscopic regime

Divide (2) by n^2 t^4, write b=B/(nt^2), and use the exact wedge identity R=sum_T x_T=5nt^2-(2/3)B. For a no-pair host, the smaller palette count in each complementary pair is at most 9t^2: if both palettes occur, a fixed triangle of either type meets all triangles of its complement. The sum of the larger counts is at least R-90t^2. Cauchy-Schwarz over the ten larger counts and the thirty ordered bicoloured counts therefore gives, for n sufficiently large,

    (3/10)(5-(2/3)b-90/n)^2+(2/15)b^2
       <= (6-2/t)b+15/t - 2 sum Q/(nt^3) - V/(nt^3).          (9)

(The earlier robust palette reduction improves 90/n to 3/n for large t; it is not needed for this derivation.) The [preceding Q gap](rainbow_defect_quantitative_projection_20261210.md) and Theorem 1 are two distinct necessary obstructions. If both gaps are used, every accumulation point of b in a counterexample sequence satisfies

    (4/15)b^2 - 8b + 15/2 <= -432 gamma - 216 kappa,

where gamma is the earlier lower bound on sum Q/n^4. This strengthens the slack constraint but does not force a contradiction for the whole range 0<=b<=3 with the current nonquantitative constants. A proof for hosts with both high Q and high V remains open.

The key boundary of this argument is the distinction between mere commutativity, exact product closure, and approximate product closure in the protected Frobenius norm. Neither a low-rank representation nor the existence of an approximate colour-density limit was assumed to give closure. Conversely a high Q host can have tiny V: the balanced cut construction reported by Davis has all three internal and all three cross colours mixed uniformly in a limiting cut if those subcolourings are chosen random-like. In that limit the products depend only on the two supports, while on a cross edge the joint row mismatches and same-colour common-neighbour counts of its cross colours yield positive Q density. This last assertion describes the fractional limit (with exact normalized degrees), not an unexecuted random finite construction or a no-pair example. For a direct check of positive Q in that limit, any two vertices in one side have identical aggregate profiles; their individual colour rows are fractional, so the finite graphon's path-density interpretation of Q is computed from its two-step moments. For a same-side edge c internal, r_a/n=1/18 for all six colours, D/n=5/18, e/n=1/9, and the middle term of Q/n^2 is (2/5)(5/18)(5/6-5/18)>0. Thus the new gap covers a genuine different limiting regime.

All the algebraic equalities were checked by written expansion, and the limit proof uses only decorated graphon existence, the compact selfadjoint spectral theorem, and the exact transversal theorem (no removal theorem or bound on Q is used in Theorem 1). For explicitly supplied adjacency matrices, the projection is formed by counting means on colour classes; directly forming all two-step counts costs O(n^3) arithmetic operations and O(n^2) working entries for a fixed number of colours, with O(log n)-bit counts and rational means. A small abstract algebra does not imply cheap formation from an unsupplied graph. No solver, model, Lean, enumeration, spectral calculation or numerical experiment was executed. Attribution: the original Erdős–Tuza question, Davis's transversal and palette results, and Lovasz–Szegedy's graphon theorem are antecedents; the exact variance identity, the signature-group quotient proof of (1), and the finite cycle certificate (6)-(8) are written deductions here. Independent review and priority clearance are pending.

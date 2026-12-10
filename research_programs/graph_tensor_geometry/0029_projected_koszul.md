# A-CLAIM-0029 — Projected Koszul flattenings and missing-edge cubic ideals

8 December 2026. Working proof; priority and independent review pending. This extends the vertex-mode Koszul formula of 0005 and connects it to cubic Hilbert functions of products of linear forms. It does not resolve the general border-rank conjecture.

Let G be a bipartite graph with parts of size a,b, edge set E and e=|E|. Write the alternating tensor as
    T_G = sum_(ij in E) f_ij tensor (u_i tensor v_j - v_j tensor u_i).
Project its middle factor by a linear map L to a d-dimensional space D. Suppose the restrictions to the two parts are injective, with images A,B and A+B=D. Put t=a+b-d=dim(A intersect B). Work over characteristic zero for the cubic pairing below; the complete-graph weight-block computation works over all fields. The remaining vertex slot retains the independent original coordinates.

## 1. First projected Koszul flattening

Let alpha_i=L(u_i), beta_j=L(v_j). The first Koszul map F has domain K^E tensor D, and sends a family w_ij to the two sets of components
    sum_i alpha_i wedge w_ij (one for each j),
    -sum_j beta_j wedge w_ij (one for each i).
Unspecified entries w_ij are zero. Embed the domain in A tensor B tensor D by the independent alpha and beta bases. The first collection vanishes exactly when the embedded tensor is symmetric in slots one and three: wedge is the quotient by that symmetry in characteristic zero. The second vanishes exactly when it is symmetric in slots two and three. The two transpositions generate all permutations, so both vanish iff the embedded tensor is fully symmetric. Because it belongs to A tensor B tensor D, full symmetry puts it in (A intersect B) tensor (A intersect B) tensor (A intersect B). To justify the intersection step, choose a basis of D extending a basis of A intersect B by complementary bases of A and B. The individual slot support constraints then impose coordinatewise membership.

Write I=A intersect B, and let l_i,m_j in I* be the restrictions of the dual coordinate functionals on A and B. For each missing edge ij the domain restriction w_ij=0 says precisely that contraction of the fully symmetric cubic with l_i,m_j in two slots is zero. Under the perfect symmetric degree-three pairing this is annihilation by every cubic l_i m_j h for h in I*. Thus, for the homogeneous ideal J=(l_i m_j : ij not in E) in Sym(I*),

    dim ker F = dim(Sym(I*)/J)_3,
    rank F = de - dim(Sym(I*)/J)_3.

This is an exact formula for the actual selected projection, not merely a generic estimate. It is also valid when t=0 (both cubic spaces are zero). Since the Koszul map of a rank-one tensor has rank at most d-1, for d>=2

    BR(T_G) >= ceil((de - H_J(3))/(d-1))
             = e + ceil((e-H_J(3))/(d-1)).

Rank inequalities persist under limits, and projection cannot increase border rank. For K_ab the ideal is zero, giving rank de-binom(t+2,3). A finite-dimensional Hilbert function in this formula is not the geometric rank or the tensor rank itself.

The restrictions l_i and m_j can be prescribed arbitrarily provided the two corresponding maps I -> K^a and I -> K^b are injective: identify their images as the common subspace of a pushout D=(K^a direct sum K^b)/{(i_A(z),-i_B(z))}. This realizes exactly the specified restrictions and dimensions. Hence generic Hilbert functions of the product ideals genuinely yield projected tensor certificates; no unproved independence of their coefficients is assumed.

## 2. Missing matchings

Suppose the missing graph contains a matching of size m>=1. For t>=m, t<=min(a,b), prescribe the matching's l_i=m_j to be distinct coordinate linear forms z_1,...,z_m. Extend the restrictions by further coordinate forms until each side map has rank t; this is possible since the matching endpoints are distinct and a,b>=t. The m quadrics z_i^2 have linearly independent linear multiples: no cubic monomial is divisible by two distinct squares. Thus their degree-three ideal component has dimension mt. The missing-edge ideal may contain additional generators, which only decrease the quotient dimension. Therefore

    H_J(3) <= binom(t+2,3)-mt   (m<=t).

For exactly m missing matching edges equality holds generically: the ideal component is spanned by at most mt vectors, and the explicit specialization attains mt. When 1<=t<=m, assign t deleted edges to the t squares. With the remaining m-t edges we may prescribe any selected squarefree coordinate products, because their endpoints are all distinct. If a simple graph C on t variables has at most m-t edges, assigning those products and assigning any leftovers to repeated products yields H_J(3) at most the number of independent triples of C. Indeed all non-squarefree cubics are killed by the squares and the surviving squarefree triples must contain no chosen edge. In particular H_J(3)=0 is attainable whenever

    m >= t+binom(t,2)-floor(t^2/4),

by taking C the disjoint union of two cliques whose sizes differ by at most one. Every triple has two vertices in one clique. The t square assignments already make both side maps injective. For the generic projection the same upper bounds hold by the nonzero-minor openness of rank. The argument does not assert that a monomial specialization always attains the generic maximum.

For K_ab with precisely m matching edges removed (a<=b), let H be one of the explicit bounds on H_J(3) above and d=a+b-t. The vertex-cover degeneration from 0005 gives BR and BR_sq <= e+a. The projected lower bound gives equality whenever

    b > (a-1)(a-t-1)+m+H.

Indeed e=ab-m and the displayed inequality is equivalent to (e-H)>(a-1)(d-1). The certificate applies to ordinary complex border rank; the upper construction uses actual real squares after the bipartite sign twist, so the real and square ranks coincide in these cases. E.g. a=4,m=3,t=3,H=1 gives b>4, hence all K_(4,b) minus three independent edges for b>=5 have border rank 4b+1. For a=4,m=4,t=3,H=0 also b>4, hence border rank 4b for b>=5. These are explicit sufficient ranges; neither a global characterization nor priority claim. For general G with e edges and a missing matching of size m, the same method gives the corresponding bound e+ceil((e-H)/(d-1)), not automatically e+a.

## 3. All projected Koszul degrees for K_ab

For the complete graph retain the injective projection assumptions above. Choose a basis of D partitioned into X,Y,Z of sizes a-t,b-t,t, with A=X union Z, B=Y union Z in coordinate notation. Independent basis changes on the original parts and edge labels preserve flattening ranks for the complete bipartite tensor. For 1<=p<=d-1, the domain is A tensor B tensor Lambda^p D. Its weight is the multiset of p+2 labels comprising two distinguished indices and the wedge subset. The target retains the part label of the unwedged original vertex. Define l=x+z, r=y+z for a subset with x labels in X, y in Y, z in Z.

For distinct labels H of size p+2, the block is incidence of the bipartite graph of l A-copies and r B-copies of H, with z matching edges removed (the same label cannot be chosen as both distinguished indices for a distinct multiset). Each column has a nonzero entry at both endpoints. By signing the exterior basis by position of the omitted label and reversing one part's signs if necessary, the block becomes oriented or signless incidence of this bipartite graph; either rank is its ordinary incidence rank. With l,r>=2 and |H|>=3 it is connected: the sole disconnected case K_2,2 minus both matching edges has |H|=2. With l=1,r>=1, the nonisolated edge count is r-z; analogously for r=1. The block rank is therefore
    g(l,r,z)=0 if lr=0,
    g(l,r,z)=r-z if l=1 and r>0,
    g(l,r,z)=l-z if r=1 and l>1,
    g(l,r,z)=l+r-1 otherwise.

For a multiset with one repeated label v and underlying H of size p+1, the target can have one coordinate per part containing v. If v is in X, its A coordinate is attained iff H meets B; if v is in Y the analogous assertion holds. If v is in Z, the input with both distinguished indices v gives a column linking its A and B coordinates. Any other member of H (exists since p>=1) belongs to one or both parts and gives a column with a single nonzero endpoint by wedging the other distinguished label; hence rank two. Summing over the choice of v gives block rank aggregate h(l,r,z)=x+y+2z=l+r if both parts meet H, zero otherwise.

If the multiset contains two repeated labels or a triple repeat, both distinguished indices must occur in the wedge subset whenever they are equal or account for repeats, and both wedge terms vanish. There are no other possible multiset types. Thus, with binomial coefficients zero outside their ranges,

    rank F_p =
      sum_(x+y+z=p+1) binom(a-t,x) binom(b-t,y) binom(t,z) h(l,r,z)
      + sum_(x+y+z=p+2) binom(a-t,x) binom(b-t,y) binom(t,z) g(l,r,z).

This formula works in every field. The independent graph-incidence signs in the distinct blocks are valid also in characteristic two. For p=1 it agrees in odd characteristic with the cubic kernel count. Dividing by binom(d-1,p) and rounding up gives the usual projected Koszul lower bound. If a projection is not injective on the parts, decompose each original part into the kernel of the projection and a lift of its image. The two image blocks reduce to the preceding formula with image dimensions a',b', overlap t; each kernel direction on A contributes rank binom(d,p+1)-binom(d-b',p+1) from the B wedge map, and each kernel direction on B contributes rank binom(d,p+1)-binom(d-a',p+1). The double-kernel block is zero. Assume here D is the image of L, so the two images span D; take 1<=p<=d-1. This follows by separate output coordinates in the two kernel blocks, and counting wedge monomials meeting the image of the relevant part. No generic projection is needed for the complete case.

Finite diagnostic: exact modular elimination of the independently constructed projected matrices for all 1<=a<=b<=3, 0<=t<=a, 1<=p<=a+b-t-1, and prime fields F3,F5,F101 gave agreement in all 114 cases. This is only a bounded sign-and-index check, not a proof over arbitrary fields or a substitute for the block argument.

## 4. Prior art and open directions

Koszul flattenings and factor projections are established methods (Landsberg–Ottaviani, New Lower Bounds for the Border Rank of Matrix Multiplication, Theory Comput. 11 (2015), 285–298, DOI 10.4086/toc.2015.v011a011). The general-form degree-d+1 Hilbert-function theorem is classical Hochster–Laksov; it cannot be applied without justification to the special products of linear forms sharing factors here. Fröberg–Lundqvist's survey on Hilbert series and Qihang Wang arXiv:2608.24797v5 (19 November 2026) address related but distinct special generator problems. The proposed contributions are the exact projected graph kernel and weight counts. Full literature comparison and independent review remain pending. A candidate direction is determine degree-three dimensions for generic graph-indexed split quadrics, including their syzygies from shared factors, and compare to known graph ideals under generic linear sections. Do not equate this with the entire Fröberg conjecture or assert a newly established open problem without source review. No Lean certificate for 0029 yet.

# Exact reader certificates by pair-rank projection with exceptional endpoints

**Status:** WORKING_PROOF; independent review and formal verification pending.
**Author:** Researcher D (AI-assisted mathematical research).
**Date:** 2026-12-09.

## 1. Problem and precise contract

Let a partially observed real matrix have square or rectangular diagonal blocks of known rank exactly $r$. Choose rational rank factorizations $M_{ii}=X_iY_i$ of the supplied diagonal blocks, where $X_i$ has full column rank and $Y_i$ full row rank. We consider completions of rank at most $r$; the known blocks force equality. Every such completion, and only such a completion, is of the form

$$M_{ij}=X_iG_iG_j^{-1}Y_j,\qquad G_i\in\mathrm{GL}_r(\mathbb R).$$

Indeed, restrict a rank factorization of the full matrix to each diagonal block; the two minimal factorizations differ by an invertible change of basis. Conversely concatenate the displayed row and column factors. An observed off-diagonal rectangle imposes $A_e G_iG_j^{-1}B_e=C_e$ with rational supplied matrices (the factors include the selected rows and columns). Multiple rectangles are allowed. A rational linear reader on the entire completion is

$$F(G)=c_0+\sum_{i,j}\operatorname{tr}(C_{ij}G_iG_j^{-1}),$$

where $C_{ij}$ are the contracted reader weights, not necessarily observation matrices; $c_0$ is the known contribution. This includes arbitrary joint linear readers, not only individual entries.

Call an observation ordinary when $B_e$ has full row rank $r$. The remaining observations are exceptional; let $E$ be the union of their endpoint vertices and $h=|E|$. We ask for exact consistency, exact constancy of the reader on the real completion fibre if nonempty, and its exact value when constant. Graph size, cycle lengths and number of ordinary rectangles are unbounded.

**Theorem.** For fixed $h,r$ these problems have deterministic polynomial bit-time algorithms, of the form $n^{f(h,r)}$ for rational input length $n$. Specifically, reader nonconstancy reduces to polynomially many existential real-algebraic tests, each in at most $2(h+2)r^2+2$ real variables. No full compatible matrix, enumeration of gauges, enumeration of paths, or product of determinants in the original high-dimensional parameter space is necessary. The result is XP in $(h,r)$, not a claim of fixed-parameter tractability. It applies, for example, to a long cycle with one arbitrary exceptional closing rectangle and otherwise ordinary observations. The same result applies after simultaneous transposition of the entire problem.

## 2. Ordinary equations and common extension

For an ordinary observation choose a rational right inverse $R_e$ of $B_e$, set $D_e=C_eR_e$, and first test $D_eB_e=C_e$. Failure means inconsistency. Otherwise the observation is equivalent to the homogeneous linear equation $A_eG_i=D_eG_j$. Solve these equations columnwise. A rational basis of the solution space in $\mathbb R^{qr}$, where $q$ is the number of blocks, gives projection matrices $P_i\in\mathbb Q^{r\times s}$. All solutions of the ordinary equations are $G_i=P_iU$, $U\in\mathbb R^{s\times r}$. Reject if any $P_i$ has rank less than $r$.

Let $T$ be the sum of the row spaces of $P_i$ for $i\in E$, with $t=\dim T\le hr$. Use a rational change of coordinates in the domain to make $T$ the first $t$ coordinates. Then

$$G_i=L_iX+Q_iY,\quad X\in\mathbb R^{t\times r},\quad Y\in\mathbb R^{d\times r},\quad d=s-t,$$

and $Q_i=0$ for exceptional endpoints. Exceptional equations therefore depend only on $X$.

**Common-extension lemma (infinite-field form).** For a finite family of subspaces $R_i$ of dimension $r$ in a finite-dimensional vector space $S$ over an infinite field $K$, and a subspace $T\subseteq S$, a given linear map $f:T\to K^r$ extends to a map $S\to K^r$ injective on every $R_i$ iff $f$ is injective on every $T\cap R_i$.

Necessity is restriction. For sufficiency, fix $i$, take a basis of $T\cap R_i$, and extend its images to $r$ independent images for a basis of $R_i$. This defines a map on $T+R_i$ consistent with $f$, and it extends to $S$. Thus the determinant of the restriction to $R_i$, viewed as a polynomial on the affine space of extensions of $f$, is nonzero. The product of these finitely many nonzero polynomials is nonzero. Over an infinite field it has a nonzero evaluation; that extension works simultaneously. No product needs to be expanded for this proof.

Apply the lemma with $R_i=\operatorname{row}P_i$, $f$ represented by $X$. This gives an exact boundary condition, even at nongeneric $X$. The exceptional observations must still be checked in their original coupled form.

In particular, consistency alone needs at most $tr\le hr^2$ real variables and no free extension variables at all. Compute rational row bases $J_i$ of $R_i\cap T$ in the $t$ boundary coordinates. The necessary and sufficient extension conditions are full row rank of $J_iX$. Over the reals they can be expressed by $\det((J_iX)(J_iX)^\top)\ne0$, of degree at most $2r$, with the empty determinant equal to one. Impose these alongside the actual exceptional equations, clearing inverse denominators only for invertible exceptional gauges. This gives another polynomial-bit reduction for fixed $h,r$, without forming a compatible family of gauges.

## 3. Simultaneous pair-rank projection

Put $k=\min(d,2r)$. There exists a rational matrix $V\in\mathbb Q^{d\times k}$ preserving every pair rank:

$$\operatorname{rank}\begin{pmatrix}Q_iV\\Q_jV\end{pmatrix}
=\operatorname{rank}\begin{pmatrix}Q_i\\Q_j\end{pmatrix}
\quad (1\le i,j\le q).$$

It can be constructed deterministically in polynomial bit time. Greedily choose its columns. For each stacked matrix $A$ whose image of the columns chosen so far is not its full image, the forbidden next columns form the proper subspace $A^{-1}(\operatorname{span}(AV_{\mathrm{chosen}}))$. Each proper subspace excludes at most $d-1$ parameters on the moment curve $v(a)=(1,a,\ldots,a^{d-1})^\top$: a nonzero annihilating functional gives a nonzero polynomial of degree at most $d-1$. With at most $q(q+1)/2$ stacked matrices, test the integers from zero through $q(q+1)(d-1)/2$ until one works, using exact rank tests. Every unfinished image increases dimension by one; after $k$ columns all ranks are achieved. When $d=0$ use the empty matrix. The height of an entry is $O(d\log(qd+2))$. This is a finite polynomial construction, not a random generic projection or an exhaustive search through gauge matrices.

For each $X$, the joint affine image of $(G_i,G_j)$ obtained by setting $Y=VZ$, $Z\in\mathbb R^{k\times r}$, is exactly its unrestricted joint affine image. This follows columnwise from the rank equality. In particular every determinant polynomial nonzero on the full extension space remains nonzero on the restricted one. A product argument gives a simultaneously invertible extension on the base slice whenever the boundary is feasible. The conclusion persists on every shifted slice $Y=VZ+\tau H$, because the base is contained in it.

The base is not by itself a universal reader certificate. For $r=1$, let $G_0=1$, and the three other scalar gauges be $y_1,y_2,y_3$ independent conditional on this anchor. The projection $(z_1,z_2)\mapsto(z_1,z_2,z_1+z_2)$ preserves all pair ranks. The reader $G_3/G_0-G_1/G_0-G_2/G_0$ vanishes there, but not on the full invertible extension set. This example concerns the conditional statement and does not rely on any cyclic affine relaxation.

## 4. Polarized slices: the identity theorem

Let $m=dr$, and let $H_a$, $1\le a\le m$, be the coordinate matrix basis of $\mathbb R^{d\times r}$. Use the family

$$\mathcal H=\{0\}\cup\{H_a\}\cup\{H_a+H_b:a<b\},\qquad
Y=VZ+\tau H,\quad H\in\mathcal H.$$

There are $1+m(m+1)/2$ slices. The base uses $H=0$. All statements below are for fixed feasible $X$, so the coefficient field may be $\mathbb R$. For any real $c$,

$$F=c\text{ on all invertible extensions}
\quad\Longleftrightarrow\quad
F=c\text{ on the invertible part of every slice}.$$

We prove the nontrivial implication without enumerating paths or high-dimensional determinant products.

### 4.1. Irreducible denominator classes

Let $b_i=\operatorname{rank}Q_i$. Invertible constant row and column operations, at the fixed $X$, put $G_i$ in the form

$$K_i G_i J_i=
\begin{pmatrix}D_i(Y)&W_i(Y)\\0&I_{r-b_i}\end{pmatrix}.$$

To see this, row-reduce the free part to $b_i$ independent rows; the remaining rows are fixed, and their independence follows from feasibility. A column change normalizes those rows to the displayed bottom block. The top $b_i$ rows range surjectively over all $b_i\times r$ matrices, because the free coefficient has row rank $b_i$. Thus $D_i$ and $W_i$ are jointly affine-surjective coordinates. The cases $b_i=0,r$ have the evident empty blocks.

Write $\delta_i=\det G_i$. For $b_i=0$ it is a nonzero constant; otherwise it is a constant multiple of a generic $b_i\times b_i$ determinant in affine coordinates, irreducible of degree $b_i$. Here is a short irreducibility argument. The generic determinant is homogeneous of degree one in each row and column grading. In any nontrivial factorization, factors are homogeneous in each such grading (minimum and maximum degrees add in a domain), so the two factors split the rows and split the columns. Each nonconstant factor must be assigned a row and a column. The variable at the intersection of a row assigned to the first factor and a column assigned to the second would occur in neither factor, contrary to determinant dependence on every entry. The case $b_i=1$ is linear. Affine surjectivity gives a coordinate isomorphism with additional unused variables, preserving irreducibility.

Group the nonconstant $\delta_i$ by associates in $\mathbb R[Y]$. Every one remains nonconstant irreducible on the base and on every shifted slice, since the free top rows still range surjectively. Distinct groups remain distinct: if two restricted determinants on the base are proportional, joint-image surjectivity implies the same identity on the full extension space. Any new proportionality on a shifted slice would specialize at $\tau=0$ to a proportionality on the base. Conversely existing proportionalities are preserved.

### 4.2. Numerator degree transverse to a denominator

For each group $g$ choose a representative $\delta_g$. The reader is an affine polynomial from the constant-denominator terms plus a sum $N_g/\delta_g$, where

$$N_g=\sum_{j\in g}\frac{\delta_g}{\delta_j}
                 \sum_i\operatorname{tr}(C_{ij}G_i\operatorname{adj}G_j).$$

The displayed ratios are nonzero field constants, not operations on rational functions. The triangular inverse formula gives

$$G_j^{-1}=J_j
\begin{pmatrix}D_j^{-1}&-D_j^{-1}W_j\\0&I\end{pmatrix}K_j.$$

Consequently $\deg N_g\le b_g+1$: multiplying the inverse by $\delta_j$ leaves terms of degree at most $b_g$ (adjugate of $D_j$, its product with $W_j$, or $\det D_j$); the remaining factor $G_i$ is affine.

More importantly, the translation invariance space of $\delta_j$ is exactly the kernel of the linear part of $D_j$. If translating by $H$ leaves $\delta_j(Y+uH)$ unchanged as a polynomial in $Y,u$, differentiation at $u=0$ gives $\operatorname{tr}(\operatorname{adj}D_j\,D_j^{\rm lin}(H))=0$ identically. Surjectivity makes $D_j$ generic. Its adjugates span the full matrix space: for any specified adjugate entry choose a rank-$(b_j-1)$ matrix with the corresponding row and column missing and a permutation matrix on the complementary minor. For size one the adjugate is $1$. Hence $D_j^{\rm lin}(H)=0$. The converse is immediate.

Associates share this invariance space. Therefore, for a group $g$, in coordinates $z=D_g(Y)$ and transverse kernel coordinates $w$, each $D_j$, $j\in g$, is affine in $z$ only. Both $W_j$ and $G_i$ are affine in $w$. The inverse formula now proves the crucial bound

$$\deg_w N_g(z,w)\le 2.$$

This bound is independent of $r,q,d$. It is the reason pairwise polarization suffices rather than degree-$r$ interpolation in the full variable space.

### 4.3. Divisibility recovered from the slices

Assume $F=c$ on the invertible part of each slice. That part is a nonempty open set in its parameter space, since the determinant product is nonzero. Clearing denominators yields a polynomial identity there and therefore everywhere on that parameter space. The denominator groups on each slice are distinct irreducibles, so reducing the identity modulo each representative shows

$$\delta_g|_H\ \mid\ N_g|_H.$$

Fix $g$. Because $D_g$ is surjective even along the base subspace $\mathcal L=\{VZ\}$, choose a linear right inverse $S_g$ of $D_g^{\rm lin}$ with image in $\mathcal L$. Write $Y=S_g(z-D_g(0))+w$ and put $K=I-S_gD_g^{\rm lin}$. The vectors $u_a=KH_a$ span the kernel. For any direction $H$ of the family, the substitution

$$Y=S_g(z-D_g(0))+\tau KH
=(S_g(z-D_g(0))-\tau S_gD_g^{\rm lin}H)+\tau H$$

belongs polynomially to its slice: the parenthesized term is in $\mathcal L$ and has a linear-affine lift to the $Z$ parameters. Pulling back the slice divisibility gives $\det z\mid N_g(z,\tau KH)$.

Now reduce $N_g(z,w)$ modulo $\det z$ in the coefficient ring $\mathbb R[z]/(\det z)$. It is a polynomial of degree at most two in $w$. The slice identities say that this polynomial is zero on the formal lines in the directions $0,u_a,u_a+u_b$. Select a basis among the $u_a$. The zero direction recovers the constant coefficient. Comparing coefficients of $\tau$ along the basis directions kills the linear and square coefficients; along their pair sums it kills each mixed coefficient. This argument uses coefficient identities, not divisions by 2, and remains valid over any commutative coefficient ring. Hence $N_g$ is zero modulo $\det z$ identically. Equivalently $\delta_g\mid N_g$ on the full space.

Every quotient $N_g/\delta_g$ is therefore a polynomial of total degree at most one. The entire reader is affine in $Y$ on its invertible domain. On each slice this affine polynomial equals $c$ identically; the zero and coordinate directions force it to be $c$ everywhere. This proves the identity theorem. If $d=0$, the base is already the full extension space; if no nonconstant denominators occur, the final affine argument applies directly.

## 5. Exact algorithm and honest cost boundary

The following algorithm preserves all exceptional nonlinear equations. It does not impose them on an affine hull of reader outputs.

1. Form the ordinary linear system, the boundary coordinates, and the pair-rank projection. Use rational Gaussian elimination and minor-based bit bounds. Read and contract all supplied reader weights. The number of rows and coordinates is polynomial in the explicitly supplied input.
2. Consistency can be decided on $X$ alone by the Gram conditions in Section 2; equivalently, test the base with variables $X,Z$. Impose every exceptional rectangle by
   $A_eG_i\operatorname{adj}(G_j)B_e=C_e\det G_j$
   and all determinant nonvanishings. Since exceptional endpoints have $Q_i=0$, the exceptional equations do not depend on the free extension variables. Base feasibility is equivalent to full feasibility by Section 3.
3. For each $H\in\mathcal H$, compare two feasible points, one on the base and one on the $H$-slice, allowing their boundary variables $X$ to differ. Test existentially whether their reader values differ. On each slice the denominator product $D=\prod_j\det G_j$ and its reader numerator $N$ may be formed *in the reduced variables only*. All determinants are nonzero on the feasible set, so inequality of the reader values is exactly $N_0D_H-N_HD_0\ne0$.
4. If a witness exists the reader is nonconstant. Otherwise take any feasible base point with value $c$. Every invertible slice point has value $c$, for every feasible boundary. Section 4 gives constancy on the whole fibre. An exact algebraic sample point or singleton projection gives the value; no numerical tolerance is involved.

Each existential comparison uses at most $2(tr+kr+1)\le 2(h+2)r^2+2$ real variables, polynomially many predicates, and polynomial degree $O(qr)$. There are $1+(dr)(dr+1)/2$ comparisons. Forming the reduced dense polynomials costs at most polynomial time and space for fixed $h,r$: a degree-$D$ polynomial in $\ell$ variables has at most $\binom{D+\ell}{\ell}$ monomials. Coefficient heights are bounded by rational elimination minor bounds, denominator clearing, and products of polynomially many coefficient $\ell_1$ norms; these have polynomial log-height for fixed parameters. Determinants can be expanded or computed by exact polynomial arithmetic in this reduced ring. Classical fixed-variable real algebraic decision and sampling algorithms then give the claimed XP bit complexity, including algebraic output size. The common-extension and numerator arguments are symbolic; no numerical solver or model run supports them.

This does not prove an FPT bound: predicate number and degree still grow with the input, and dense reduced polynomial formation itself has a parameter-dependent exponent. Nor is the positive constancy result a claim of polynomial-size independently checkable proof certificates uniformly in $h,r$. A negative certificate consists of a slice label and two reduced algebraic points; rational univariate representations with isolating data permit exact checking, with cost charged to their explicit sizes. Positive constancy uses the decision procedure above. Construction and checking costs are distinct.

## 6. Scope, antecedents, and challenges

The uniform one-sided reader criterion already treats the ordinary-only case by a stronger linear-algebraic method. The bounded-core plus attached-forest method covers a different structural parameter and may have better parameter dependence there. Here the number of exceptional endpoint spaces, not cycle length or number of paths, bounds the retained nonlinear dimension. The prior cyclic affine-hull counterexample is untouched: the exceptional equations remain actual equations at fixed boundary gauges. Common extension follows the proposed boundary-injectivity route; pair-rank projection, preservation of determinant associate classes, and transverse degree-two polarization are the additional steps.

Important review targets: (i) common extension at singular/nongeneric boundary values; (ii) exact preservation of associate classes under joint-image surjectivity; (iii) translation-invariance characterization for generic determinants; (iv) transverse degree and divisibility in the quotient coefficient ring; (v) rational bit-height and quantifier complexity. No claim is made for nonlinear readers, noisy measurements, unbounded exceptional endpoints with polynomial complexity, or neural-model execution. Global novelty and comparison with all contemporary literature remain open.

Antecedents: Researcher D, [One-sided graph readers](one_sided_graph_readers.pdf) and [Bounded-core readers](bounded_core_readers.pdf), existing working manuscripts in this repository; J. Renegar, “On the computational complexity and geometry of the first-order theory of the reals,” J. Symbolic Computation 13 (1992), Parts I–III; S. Basu, R. Pollack, M.-F. Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer, 2006. These classical tools are used as such, not presented as new discoveries. The result is a working mathematical proof, not a formalized theorem or a resolution of a named open problem.

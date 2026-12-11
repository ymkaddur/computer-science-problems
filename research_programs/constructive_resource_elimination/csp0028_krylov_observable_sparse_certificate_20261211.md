# Graph-free Krylov packets and observable-dimension lower bounds

**Working proof, 11 December 2026.** A new route for the original real ordinary-time lower theorems CSP-0028 and CSP-0008. It eliminates the need for communicating classes, invariant probability rows, killed-system inversion, relative stationary perturbation, resets, sparse moving-law limits and rationalization of the exact entropy null in the proof of the linear order. Its general two-column state coefficient is weaker than the sharper class-sensitive and one-sided support bounds already established in the laboratory. Its distinct consequence is a lower bound on the dimension of a possibly signed linear realization of the **entire word-dependent reader**, not merely on the allocated stochastic states. All claims below are written mathematics, with independent review, priority assessment and end-to-end kernel verification pending.

## 1. The actual observable quotient

Let \(V=\mathbb R^s\) be the column space of a finite homogeneous stochastic machine. For each symbol \(x\) let \(K_x\) be its real row-stochastic matrix. The initial probability row \(\xi\) and bounded reader \(g\in[0,1]^s\) are fixed. A word \(u=x_1\cdots x_m\) acts by \(K_u=K_{x_1}\cdots K_{x_m}\), with identity for the empty word. Under an iid input law \(p\), the actual ordinary-time mean is \(\xi P(p)^t g\), with \(P(p)=\sum_x p_x K_x\).

Define
\[
 W=\operatorname{span}\{\mathbf1,K_u g:u\text{ a finite word}\},\qquad
 R=\operatorname{span}\{\xi K_u:u\text{ a finite word}\}.
\]
Both spaces are finite-dimensional; \(W\) is invariant under every \(K_x\), and \(R\) is invariant under right multiplication by every \(K_x\). Let \(Z=\{v\in W:rv=0\ \forall r\in R\}\) and \(E=W/Z\), with dimension \(D\le s\). Each \(K_x\) descends to an endomorphism \(\bar K_x\) of \(E\), since for \(v\in Z\) and \(r\in R\), \(rK_xv=0\). The evaluation \(\bar\xi\) is well defined, and \(\bar{\mathbf1}\ne0\) because \(\xi\mathbf1=1\).

This quotient retains the exact scalar word law: \(\bar\xi\bar K_u\bar g=\xi K_u g\) for every finite word. Equivalently, \(D\) is the rank of the bilinear pairing between the row and column spaces just defined. In a finite matrix of word responses, use columns for the continuations \(K_vg\) and one additional normalization column; finite spanning sets of words suffice to attain this rank. Any linear representation of all those word responses and normalization has dimension at least \(D\), by factorization of that matrix through its representation space. The statement concerns the full reader behavior, not a rank obtained by observing one iid input law or only its mean at a single time.

For every fixed column \(v\in W\), the evaluations \(\xi K_u v\) lie between its minimum and maximum coordinates, since all \(\xi K_u\) are probability rows. For every fixed \(r\in R\), write \(r=\sum_{\ell=1}^m c_\ell\xi K_{u_\ell}\). Then for any stochastic mixture \(P\) of the \(K_x\),
\[
 |rP^t v|\le \left(\sum_\ell |c_\ell|\right)\max_j|v_j|
 \quad(t\ge0).
\tag{1}
\]
Thus every quotient functional induced by \(R\) has bounded iterates of each fixed quotient vector. We need neither a positive coordinate system on the quotient nor a stochastic-matrix representation of its endomorphisms. A quotient vector always has an actual finite column representative.

## 2. A two-polynomial packet without a stationary solve

Fix an arbitrary real reference law \(p^0\) and put \(P=P(p^0)\). Denote its induced endomorphism by \(A=\bar P\). If \(\bar g=0\), use \(a=h=0\) below. Otherwise choose the least \(m\ge1\) such that \(\bar g,A\bar g,\ldots,A^m\bar g\) are linearly dependent. Such an \(m\le D\) exists. The first \(m\) vectors are independent, so there is a monic polynomial \(f\) of degree \(m\) with \(f(A)\bar g=0\), and no nonzero polynomial of smaller degree annihilates \(\bar g\).

We claim that the factor \(z-1\) occurs at most once in \(f\). If \(f(z)=(z-1)^2c(z)\), put \(v=c(A)\bar g\) and \(u=(A-I)v\). By minimality \(u\ne0\), while \(Au=u\). Hence \(A^t v=v+tu\) by finite induction. Since \(u\ne0\) in the quotient, some \(r\in R\) detects it, \(ru\ne0\). Evaluating the last identity would violate (1): an integer \(t>(|rv|+M)/|ru|\) suffices for any fixed bound \(M\) on the left. This proves the claim without spectral theory or a limit theorem.

If \(f(1)\ne0\), divide \(f(z)-f(1)\) by \(z-1\) to obtain the polynomial \(b\). Set
\[
 a=0,\qquad h=b(A)\bar g/f(1).
\]
The annihilating relation gives \((I-A)h=\bar g\).

If \(f(1)=0\), write \(f(z)=(z-1)b(z)\). The preceding argument gives \(b(1)\ne0\). Set
\[
 a=b(A)\bar g/b(1),\qquad
 h=c_1(A)\bar g,\qquad
 1-b(z)/b(1)=(1-z)c_1(z).
\]
The division in the last expression is exact polynomial division because its numerator vanishes at one. Then
\[
 Aa=a,\qquad (I-A)h=\bar g-a.
\tag{2}
\]
Both \(a,h\) are obtained using finite polynomial arithmetic and the one linear dependence. One may use the full space \(W=V\) and omit the quotient entirely for the basic state lower theorem. No real stationary distribution, irreducibility condition, real matrix inverse or graph certificate enters (2). The harmonic part is unique: if two decompositions existed, their harmonic difference would be in the image of \(I-A\); the same bounded-iterate argument excludes any nonzero vector in that intersection.

**Shorter formation by rank-nullity.** The polynomial calculation is optional. Put \(B=I-A\). If \(u=Bv\) and \(Bu=0\), then \(A^tv=v-tu\) for every natural \(t\), by finite induction. Equation (1) and a detecting functional force \(u=0\). Thus \(\ker B\cap\operatorname{im}B=\{0\}\). Rank-nullity now gives \(E=\ker B\oplus\operatorname{im}B\): decompose \(\bar g=a+Bh\). This is (2). This proof needs no annihilating polynomial or polynomial division, even at the existence stage; on rational explicit data the decomposition is formed by ordinary exact linear elimination. The polynomial version is retained as a constructive reader-specific certificate on its cyclic subspace.

For any other mixture \(Q\) with induced endomorphism \(\bar Q\) satisfying \(\bar Q a=Aa\) and \(\bar Q h=Ah\), the very same packet works:
\[
 \bar Q a=a,\qquad (I-\bar Q)h=\bar g-a.
\tag{3}
\]
For a finite ordinary window \(L,L+1,\ldots,L+H-1\), (3) and finite telescoping yield
\[
 \frac1H\sum_{t=L}^{L+H-1}\bar\xi\bar Q^t\bar g
 =\bar\xi a+\frac{\bar\xi(\bar Q^L-\bar Q^{L+H})h}{H}.
\tag{4}
\]
If \(h^\sharp\in W\) is any representative of \(h\), the absolute value of the last term is at most \(\operatorname{osc}(h^\sharp)/H\) by stochastic normalization. This follows for every actual mixture even if its support differs from that of the reference. The same estimate holds for \(P\). No Cesàro convergence, stationary mean existence, period, coupling, minimum edge flow, or real-proxy density is used.

### Equivalent shifted-defect construction (smaller formal dependency)

The polynomial division above is not actually necessary. Write \(B_0=I-A\) on the quotient and consider only the columns \(B_0\bar g,B_0^2\bar g,\ldots\). If the first is zero take \(a=\bar g,h=0\). Otherwise choose their shortest monic linear dependence \(\sum_{j=1}^{m+1}c_jB_0^j\bar g=0\), \(c_{m+1}=1\). If \(c_1=0\), the nonzero vector \(u=\sum_{j=2}^{m+1}c_jB_0^{j-1}\bar g\) is both in the image of \(B_0\) and in its kernel. It is nonzero by minimality, and the bounded-iterate argument of this section excludes it. Hence \(c_1\ne0\). Set
\[
 v=\sum_{j=2}^{m+1}c_jB_0^{j-2}\bar g,\qquad
 h=-v/c_1,\qquad a=\bar g-B_0h .
\]
Then \(c_1B_0\bar g+B_0^2v=0\) implies \(B_0a=0\), exactly (2). The defect columns lie in \(\operatorname{im}B_0\), which has dimension at most \(D-1\) since the constant is fixed. This formulation uses only finite dependence and linearity, with a single scalar division, no polynomial factorization or polynomial-division library.

The accompanying source-only [defect packet candidate](supplements/csp0028_krylov_defect_20261211/README.md) represents the finite tail coefficients by a list. It constructs \(a,h\) from the explicit shifted relation, excludes positively detected harmonic defects by the prior generic bounded-descent theorem, and composes the two preserved column actions with that prior actual ordinary-time gap contradiction. A complementary [harmonic-image obstruction candidate](supplements/csp0028_krylov_20261211/README.md) treats both signs of the detected defect and forms the coordinate point-mass test on the actual finite carrier. Neither candidate has been run. Formation of a minimal dependence with nonzero first coefficient, rank-nullity over the concrete real carrier, and the observable quotient itself are not assumed checked.

## 3. Exact sparse domination of the reader

Let \(p_1,\ldots,p_N\) be arbitrary input laws (strict positivity is not required for this algebraic theorem). Let \(p(q)=\sum_i q_i p_i\) for probability coefficients \(q\), and fix \(q^0\), with \(p^0=p(q^0)\). Put \(P_i=P(p_i)\). Form the packet (2) at \(p^0\) once. Define the feature vectors
\[
 F_i=((\bar P_i-A)a,\;(\bar P_i-A)h)\in E\oplus E.
\]
Their \(q^0\)-weighted average is zero. Let \(r\) be their linear span dimension. Their affine span contains zero, hence equals their linear span; in particular \(r\le2D\). If \(a\in\operatorname{span}\{\bar{\mathbf1}\}\), the first feature vanishes and \(r\le D\). More generally if \(m_0=\dim\operatorname{span}\{\bar{\mathbf1},a,h\}\), the feature map depends on the action of \(\bar P_i-A\) on a quotient of this subspace by its invariant constant; hence \(r\le D(m_0-1)\). The bound is on the rank of the **actual** feature columns, not on the number of nominal coordinates or a rank after rounding real inputs.

**Theorem 1 (finite packet compression).** There are probability coefficients \(q^1\) with at most \(r+1\le 2D+1\) nonzero entries, such that (4) holds for both actual kernels \(P(p(q^0))\) and \(P(p(q^1))\) with the same packet. In particular for every \(L,H\), \(H\ge1\), their mean-reader difference on that window has absolute value at most \(2\operatorname{osc}(h^\sharp)/H\).

**Proof.** Whenever a feasible coefficient vector has more than \(r+1\) positive entries, the augmented columns \((1,F_i)\) on that support are dependent. Take a nonzero dependence \(u\), whose entries sum to zero. It has both signs. Move along \(u\) to the first zero weight, preserving nonnegative weights, unit total and zero feature average. This decreases support at least once; repeat at most \(N\) times. Zero feature average is precisely (3). Equation (4) proves the stated comparison. All choices of the reference and the compressed law precede the risk cutoffs and the ordinary horizon. \(\square\)

There is an immediate rank-sensitive version for simultaneous readers \(g_1,\ldots,g_m\). Use one common word-continuation space \(W\) including their columns and form the individual packets. Preserve the two columns per reader; the actual combined feature rank is at most \(D(\dim\operatorname{span}(\bar{\mathbf1},a_1,h_1,\ldots,a_m,h_m)-1)\le2mD\). One fixed sparse input gives all their finite-window comparisons. This is not a claim about estimating every arbitrary score without including its reader in the observation space.

For a single reader on the actual state space there is also a one-sided version requiring no quotient cone. If the span of the centered feature pairs contains a nonzero pair \((0,v)\) with \(v\ge0\) coordinatewise, then the support bound for *domination* is at most \(r\) (for \(r\ge1\)). Reduce the reference to at most \(r+1\) positive coefficients with zero feature average. If exactly \(r+1\) independent augmented columns remain, the zero-sum tangent maps onto the feature span. Move in direction \((0,v)\) until the first zero weight. The new \(Q\) satisfies \(Qa=a\) and \(Qh\ge Ph\), so \(g\ge a+(I-Q)h\). Finite telescoping bounds its window reader from below by \(\xi a-\operatorname{osc}(h)/H\), sufficient for the contradiction. A dependent support already admits the equality pivot. A quotient version holds when the second-coordinate direction has nonnegative evaluation on every reachable probability row, not merely nonnegative coefficients in an arbitrary signed basis. This distinction is essential.

## 4. Original real lower theorem and a dimension obstruction

Suppose the actual positive vertex laws have a reference mixture in the exact null promise, and every mixture of at most \(k\ge1\) vertices is in the disjoint alternative. A homogeneous finite machine with pointwise limiting upper error \(0\le\delta<1/2\) at each promised law must satisfy
\[
 r+1>k,\qquad 2D+1>k.
\tag{5}
\]
Indeed, if \(r+1\le k\), select the fixed sparse law by Theorem 1. For the fixed actual null and alternative, ordinary-time limsup risks give a common finite \(L\) after which the null-minus-alternative acceptance gap is at least \(\gamma=(1-2\delta)/2>0\). For every \(H\) the gap averaged on \([L,L+H-1]\) is at least \(\gamma\). Taking a finite integer \(H>2\operatorname{osc}(h^\sharp)/\gamma\) contradicts (4). This is an ordinary-time finite contradiction, not a Cesàro risk assumption substituted for the source contract. No proxy law is used.

For CSP-0028 take \(n\ge2,\ N=n-1,\ 0<\alpha<1,\ \varepsilon>0\) and the exact real root \(w\in(0,N/(N+1))\) of
\[
 h_2(w)+w\log_2N=\alpha\log_2 n .
\]
The scalar function is continuous, strictly increasing on this interval (its derivative is \(\log_2[N(1-w)/w]\)), and has the displayed endpoints. Define \(B=N2^{-\varepsilon/w}\). The reference law is \(p^0=(1-w,wu_N)\), where \(u_N\) is uniform, with any one symbol distinguished as the head. For a common \(0<\lambda<1\), choose the \(N\) actual vertex laws
\[
 p_i=(1-w,w[(1-\lambda)e_i+\lambda u_N]).
\]
Their uniform coefficient reference is exactly \(p^0\), independently of \(\lambda\). Write \(P_i-P^0=w(1-\lambda)(K_i-\frac1N\sum_{j\ne{\rm head}}K_j)\) on the tail. Hence the feature rank at the reference is independent of \(\lambda\): all feature columns scale by the same positive factor. If \(r+1<B\), choose \(\lambda>0\) sufficiently small that
\[
 h_2(\lambda)+(1-\lambda)\log_2(r+1)+\lambda\log_2 N
 <\log_2N-\varepsilon/w.
\]
The finite entropy mixture bound follows by introducing a binary selector of masses \(1-\lambda,\lambda\), bounding the entropy of its first component by the log of its support size, and discarding the nonnegative conditional entropy of the selector given the outcome. Every mixture supported on at most \(r+1\) vertices is then a strict alternative. Theorem 1 and (5) contradict the real ordinary-time risks. Consequently, for every distinguished head,
\[
 \boxed{r+1\ge B,\qquad D\ge (B-1)/2,\qquad S\ge (B-1)/2.}
\tag{6}
\]
Here \(S\) is the total allocated stochastic state count. If the packet harmonic part is constant in the observable quotient then the stronger bound \(D\ge B-1\) holds. The earlier sharp lower bound \(S\ge1+\lceil B\rceil\) when the alternative is nonempty is retained; the new proof does not claim to improve that coefficient. Its advantage is that the proof of linear order does not require the former graph, stationary, reset, root-isolation, or relative-cut dependencies at all. For fixed \(\alpha,\varepsilon>0\), \(w\to\alpha\) follows directly from the defining equation and \(0\le h_2(w)\le1\); thus \(B=\Theta(n)\).

For CSP-0008 let the fixed decoder estimate entropy to additive tolerance \(\eta>0\) and error \(0\le\delta<1/2\). Assume \(2\eta<\log_2n\). If \(2D+1<n2^{-2\eta}\), use the uniform reference and positive vertices \(p_i=(1-\lambda)e_i+\lambda u_n\). Choose a strict entropy gap \(2\eta<\Delta<\log_2n-\log_2(2D+1)\), and a sufficiently small \(\lambda>0\) using the same finite mixture bound. Threshold the fixed decoder at \(\log_2n-\Delta/2\). On both promises every estimate within tolerance is correctly classified; therefore the reader satisfies the actual limiting risks. Applying (5) gives the contradiction and
\[
 D\ge (n2^{-2\eta}-1)/2 .
\tag{7}
\]
For this estimator application, \(D\) can be taken as the common observable dimension for **all threshold-indicator readers of its fixed decoder**: the above threshold may depend on the dimension bound being tested. The rank of the linear realization of the expected scalar decoder alone is not claimed to obey (7), since the risk is a threshold event, not an expectation. At fixed accuracy, (7) is a linear lower bound even on the smallest normalized linear representation of the entire decoder word law, if such a representation is used in place of its stochastic state list. A quotient basis need not itself be a valid stochastic machine.

The same argument transfers to positive-order Rényi entropy including min-entropy, using continuity of the maximal entropy of a smoothed sparse support, and to the earlier uniformity and reverse-KL alternative families under their exact nonempty-promise hypotheses. For those transfers the independent affine-family entropy separation is the earlier D7 result; no entropy-order-zero separation is asserted after positive smoothing.

## 5. Relation to the stronger rank-sensitive class chart

The sharper state constant is compatible with a different formation route. In B7's input-sensitive dimension proof at canonical merge `0aca46ea2a3329a4d94de328c2445e81199b9c62`, file `csp0028_input_sensitive_dimension_and_incidence_20261211.md`, exact blob `ded40e87ed1811553cb170a96d8c3bab103540cc`, the class feature vector consists of transient harmonic residuals and all but one balance coordinate of each nonfree terminal class. Its nominal dimension is \(d_{\rm eff}\). The same zero-average pivot actually only needs its affine rank \(r_{\rm cl}\le d_{\rm eff}\). Moreover let \(L\) be the linear span of those centered feature vectors. If \(L\) contains a nonzero vector nonnegative on the transient harmonic coordinates and zero on terminal balance coordinates, the support bound improves to \(r_{\rm cl}\) when \(r_{\rm cl}\ge1\). After ordinary elimination to at most \(r_{\rm cl}+1\) points, if exactly that many remain with independent augmented columns, the zero-sum tangent maps onto \(L\). Move in the stated cone direction to the first zero weight. The new input preserves terminal means, makes the old harmonic column subharmonic, and therefore dominates its reference expectation at every ordinary time. The actual alternative's Poisson packet with those terminal means gives the same finite-window contradiction as the earlier class-sensitive proof. If the remaining columns are dependent the ordinary equality pivot already suffices. No inversion of a singular tangent matrix is required. This is a refinement by exact rank and feasible direction, not a universal improvement beyond the sharper \(s-1\) bound in the irreducible case.

The rank can drop because even structurally sensitive rows are invisible to the particular reference harmonic reader, or because several rows' features are linearly dependent. A real feature rank must not be estimated by assuming a rounded rational matrix has the same rank. For the fixed-head law \(p^0\), all centered tail features again have the common factor \(w(1-\lambda)\); choose the smoothing floor only after observing their span. The graph-based rank chart retains its original fixed-positive-support and terminal formation requirements. It is not needed for (6). In particular (6) does not assume the cone condition and works even when support changes.

## 6. The strong observable-dimension bound with a finite alternative grid

The graph-free proof above gives the linear order with an especially short finite-algebraic dependency chain. A separate argument improves its dimension coefficient to the sharp universal sparse-support budget already known for actual states. It uses compactness of a finite-dimensional convex set and auxiliary reset stationarity; these are **additional** dependencies, not requirements of Sections 1--4.

**Theorem 2 (observable sparse separation).** In the setting of Section 3, assume all the vertex input laws \(p_i\) are strictly positive. Suppose the reference \(p(q^0)\) is a null law and all mixtures supported on at most \(k\ge1\) vertices are alternatives, with the original pointwise limiting error \(0\le\delta<1/2\) for both disjoint nonempty promises. Then
\[
                            \boxed{D\ge k+2.} \tag{8}
\]
Here \(D\) is the normalized observable dimension in Section 1. In particular this is a lower bound for exact possibly signed linear representations of the normalized word-response series. It is not a lower bound on the number of bits for approximate low-rank representations, or on a representation of only the expected entropy decoder.

### Formation of the quotient stationary row

Trim states unreachable from the fixed initial support in the common positive-law graph. For \(0<z<1\), put \(c=1-z\) and define
\[
 R_z(q)=c P(p(q))+z\mathbf1\xi .
\]
This is an auxiliary analytical matrix. It is irreducible on the trimmed carrier because each state can reset to the initial support and that support can reach every state. The same row and column spaces \(R,W\) are invariant under these matrices; the reset term sends a row \(r\) to \((r\mathbf1)\xi\) and a column \(v\) to \(\mathbf1(\xi v)\). The annihilator \(Z\) is invariant too, so \(R_z(q)\) descends to an endomorphism \(A_z(q)\) on \(E\).

The unique probability row \(\sigma_z(q)\) satisfying
\[
 \sigma_z(q)(I-cP(p(q)))=z\xi
\]
is formed in the invariant row space \(R\): the linear map \(r\mapsto r(I-cP)\) is injective there, because \(r=crP\) implies \(\sum_i|r_i|\le c\sum_i|r_i|\), hence is onto by dimension. Its solution has mass one by summing the equation. For its negative part \(d_i=\max(0,-\sigma_i)\) the same equation gives \(d\le cdP\), so summing forces \(d=0\). Positivity at each initial-support state and propagation along positive paths give strict positivity at all trimmed states. Hence \(\sigma_z(q)\) is stationary for \(R_z(q)\).

The map \(\pi:R\to E^*\), \(\pi(r)([v])=rv\), is onto, since its image separates the points of the finite-dimensional space \(E\). It sends \(\sigma_z(q)\) to a normalized invariant functional for \(A_z(q)\). This functional is unique even among signed normalized invariant functionals: if \(d\) is the difference of two of them, take a lift \(r\in R\) with \(\pi(r)=d\). Then \(r\mathbf1=d(\bar{\mathbf1})=0\) and \(rR_z(q)^t=c^t rP^t\) by finite induction. If \(d\ne0\), choose a representative column \(v\in W\) with \(d([v])\ne0\). Invariance would imply
\[
 |d([v])|=|c^t rP^t v|\le c^t\left(\sum_i|r_i|\right)\max_j|v_j|
\]
for every integer \(t\), a contradiction for sufficiently large finite \(t\) using \(c^t\le1/(1+tz)\). There is no assumption of a positive coordinate system on \(E\).

Define the compact convex set
\[
 \mathcal C=\pi\bigl(R\cap\Delta_s\bigr)\ \subset\
 \{\ell\in E^*: \ell(\bar{\mathbf1})=1\},
\]
where \(\Delta_s\) is the original stochastic simplex. Every normalized invariant functional just constructed lies in its relative interior in the displayed affine hyperplane. Indeed, the strictly positive lift \(\sigma_z(q)\in R\cap\Delta_s\) can be perturbed by every mass-zero direction in \(R\) with sufficiently small coefficients. A basis of mass-zero directions of the affine hyperplane has such lifts by surjectivity of \(\pi\); a small box of their combinations remains nonnegative. This proves interiority and full relative dimension \(D-1\). This choice of \(\mathcal C\) is essential: the convex hull of just the initial word-response points need not contain its stationary response in its interior.

### Sparsification in the observable dimension

Fix \(z\) and the reference functional \(\ell_0=\pi(\sigma_z(q^0))\). If \(D=1\), all normalized functionals have the same reader and in particular the actual word response is constant; the two risk promises are impossible. Otherwise choose a nonzero direction \(v\in E^*\) with \(v(\bar{\mathbf1})=0\) and \(v(\bar g)\ge0\), changing its sign if necessary. Let \(T>0\) be the largest \(t\) with \(\ell(t)=\ell_0+tv\in\mathcal C\). Compactness, convexity and interiority give \(0<T<\infty\), and \(\ell(T)\) is on the relative boundary.

The set of pairs \((t,q)\in[0,T]\times\Delta_N\) with \(\ell(t)A_z(q)=\ell(t)\) is closed and compact, and includes \((0,q^0)\). Let \(t_*\) be its maximum \(t\). Necessarily \(t_*<T\): every normalized invariant functional has a positive lift as proved above and is interior to \(\mathcal C\). At \(t_*\) reduce support by the affine pivot preserving the vector equation and normalization. The balance residuals \(\ell(t_*)(A_z(e_i)-I)\) lie in the \(D-1\) dimensional space annihilating \(\bar{\mathbf1}\). At most \(D\) positive weights remain. If exactly \(D\) remain with dependent augmented balance columns, the null pivot removes one. If they are independent, their square matrix in a fixed basis (one row for normalization, \(D-1\) for balance) is nonsingular and the current coefficients are positive. As its entries are affine in \(t\), its inverse and solution extend continuously to a small interval to the right of \(t_*\) by finite determinant formulas; the weights remain positive and normalized. Since \(t_*<T\), this contradicts maximality. Thus a mixture \(q_z\) of at most \(D-1\) vertices has \(\pi(\sigma_z(q_z))=\ell(t_*)\), and its reset reader is no smaller than the reference reset reader.

### Fixing an actual alternative before the risk cutoff

The sparse law just constructed can depend on \(z\); applying a pointwise risk guarantee directly to such a moving law would be invalid. Instead assume \(D-1=m\le k\) and fix a finite grid **before** choosing the cutoff or \(z\). Let \(a_*=\min_{i,x}p_i(x)>0\), \(U=\sum_xK_x\), and \(\gamma=(1-2\delta)/2>0\). On the trimmed carrier with \(s\) states every \(P(p(q))\) lies entrywise between \(a_* U\) and \(U\). Choose rational \(0<\tau\le\gamma/(8s)\) and \(0<e\le\tau/16\). Choose an integer \(M\) with \(2m/M\le e a_*\). Every probability vector of support at most \(m\) can be rounded within that support to a probability vector with denominator \(M\), with total absolute coordinate error at most \(2m/M\), by downward rounding all but one coordinate and assigning the residual. Let \(\mathcal G\) be the finite set of all these denominator-\(M\) vectors with support at most \(m\). All its actual laws are alternatives. For a sparse \(q\) and its grid rounding \(q'\),
\[
 |P(p(q'))_{ij}-P(p(q))_{ij}|\le U_{ij}\|q'-q\|_1\le eP(p(q))_{ij}.
\]
The same relative error holds after adding the identical reset term, for every \(z\). Apply the zero-residual case of the [additive cut theorem](csp0028_additive_cut_rational_boundary_20261211.md) to their actual positive stationary rows: with \(\ell=(1+e)^{-1}\), \(u=(1-e)^{-1}\), the scalar condition \(2(u-\ell)<\ell\tau\) holds, and \((s-1)\tau\le1\). It gives reset-reader difference at most \((s-1)\tau\le\gamma/8\). The cut proof does not depend on a lower edge-flow floor when its residual is zero. This argument is valid over the reals; it does not round the transition matrices or a feature rank.

Apply the pointwise risks to the fixed null and the finitely many fixed grid laws, giving a common finite time \(L\) after which the actual null-minus-alternative ordinary reader difference is at least \(\gamma\). Now choose \(z\in(0,1)\) with \(z(L+1)\le\gamma/16\). The exact finite reset equation gives, for each fixed law \(p\),
\[
 \sigma_z(p)g=z\sum_{t=0}^{H-1}c^t\xi P(p)^tg+c^H\sigma_z(p)P(p)^Hg.
\]
Choose a common finite \(H\ge L\) with \(c^H\le\gamma/16\). Subtracting these formulas shows that the null reset reader exceeds every grid alternative reset reader by at least \(\gamma-(1+\gamma)(zL+c^H)\ge3\gamma/4\). But at this very \(z\), the observable sparsification produces \(q_z\) with reader at least the null's; rounding it into \(\mathcal G\) loses at most \(\gamma/8\). This contradicts the preceding gap. Thus \(m>k\), proving (8).

In particular, on the nonempty intermediate-entropy contract with \(B=(n-1)2^{-\varepsilon/w}\), choose \(m=D-1<B\) for a contradiction and use the exact null and the positive smoothed tail vertices of Section 4. The strengthened result is
\[
 D\ge1+\lceil (n-1)2^{-\varepsilon/w}\rceil .
\]
When \(B\le1\) the nonempty two-risk promise already forces \(D\ge2\). The same proof at the uniform null, with the space generated by all decoder threshold indicators, gives \(D\ge1+\lceil n2^{-2\eta}\rceil\) when \(\log_2 n>2\eta\). The ordinary state lower bound follows since \(S\ge D\), but it was already known from the earlier class-sensitive and universal state proofs. The new strengthening concerns the normalized word-response rank, for exact realizations. Without the normalization column the ordinary scalar response Hankel rank can be smaller by at most one.

This stronger argument uses the compact endpoint method of the preceding B7 and D7 sparsification work and the finite-grid idea of the preceding D7 real transfer, now applied on the observable quotient. The new step is formation and interiority of its normalized invariant functional without assuming a stochastic basis for that quotient. Compactness, exact linear rank, and the finite reset comparison remain dependencies of this strengthening; the graph-free two-packet result does not need them. The finite grid can be exponentially large in its parameters; it is a device for an existence proof and a valid order of quantifiers, not an efficient witness search. All original source/model, entropy and formal-certification caveats remain in force.

## 7. Formation, falsifiers and formal boundary

- For explicitly encoded rational vertex matrices, a rational reference and reader, bases of \(W,R\) are obtained by repeated linear span enlargement under each symbol action; at most \(s\) independent columns and rows are retained, and words of length at most \(s\) suffice. Pairing these two bases forms the observable quotient; finite Gaussian elimination on the Krylov vectors gives \(f\), and polynomial division gives \(a,h\). Rational bit lengths of the word products of length at most \(s\), their minors and the finite pivots are polynomial in the explicit rational input length. The sparse pivot may use fixed integer kernel vectors formed from minors, making each denominator-length increment bounded by a fixed minor bit bound; at most \(N\) eliminations. These are ordinary exact formation costs, not a polynomial-time algorithm for arbitrary unencoded real coefficients. The exact real entropy root and all actual kernels remain real in the theorem.
- If the \(1\)-factor could be repeated, the construction would fail for a non-power-bounded linear map. For example \(A=\begin{pmatrix}1&1\\0&1\end{pmatrix}\), \(g=(0,1)^T\): the minimal polynomial is \((z-1)^2\); no harmonic--Poisson decomposition of \(g\) exists. The real stochastic row bound excludes precisely this obstruction. A signed representation with merely formal matrix dimension, but no exact word-law realization or bounded functionals, does not justify the argument.
- Preserving one harmonic column alone is insufficient: for a single irreducible chain that column is constant and places no constraint on the scalar stationary reader under another kernel. The second Poisson column enforces the same telescoping residual. Conversely, requiring equality of the entire induced operator is unnecessary; its affine rank can be of order \(D^2\), whereas the two-column features need at most \(2D\).
- A fixed decoder is essential for the risk-to-reader threshold. A separate externally chosen time- or input-dependent decoder is not covered. The difference between output-law rank and expected-output rank is essential in the estimator lower.
- **Formal status.** The graph-free existence step reduces to the zero intersection of kernel and image and finite rank-nullity, or equivalently the shifted-defect dependence, together with a finite Archimedean contradiction from the exact word-response bound. The temporal identity and ordinary-gap contradiction reuse the previously checked generic declarations `harmonic_conserved`, `poisson_step`, `descent_window` and `ordinary_gap_false` of D6, exact source receipt `kernel_temporal_attempt0002.log` and PR51 head `0cdb890ad72d4900fb2e1c3805e1f700966316af`. No new receipt is claimed; the quotient and rank formation, real ordered-field/Archimedean instantiation, sparse rank pivot and exact entropy inequality remain formal obligations. The stronger coefficient in Section 6 additionally requires compactness, positivity/interiority of the reset lift, and its finite-grid comparison. These are written arguments, not certified source theorems in Lean. The shared reserve was initially occupied by C7, and the later read-only check found no running WSL distribution. No new proof execution, model, install or alternate environment was started.

**Attribution and references.** The original model and question are T. Berg, O. Ordentlich and O. Shayevitz, [Memory Complexity of Estimating Entropy and Mutual Information](https://arxiv.org/html/2406.06312v3), especially Sections I, V and VII. The earlier [finite reader Poisson certificate](finite_reader_poisson_certificate.md), [gauge-optimal harmonic--Poisson certificate](harmonic_poisson_quotient_certificate.md), [finite ordinary-time packet separation](finite_horizon_packet_separation.md), and D6 exact finite solver/temporal declarations are antecedents. The sharp class chart, affine support reduction and entropy separation are retained from the earlier B/C/D proofs, including [D7's rational finite product bridge](csp0028_rational_cut_finite_product_bridge_20261211.md) at `d4778f1ecc313727f24329805015a751bdb7d13e` and the cited B7 input-sensitive proof. Finite realization rank (Hankel pairing), Krylov annihilating polynomials and semisimplicity of eigenvalue one for power-bounded matrices are classical linear algebra. The claimed contribution here is their direct two-column compression into the exact real ordinary-time lower theorem and the resulting observable-rank obstruction; no priority for those classical identities is asserted.

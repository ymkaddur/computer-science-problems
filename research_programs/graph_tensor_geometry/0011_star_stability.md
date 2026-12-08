# A-CLAIM-0011 — Sharp coefficient blow-up for star tensors at minimal border rank

2026-12-08. Working proof, priority and independent review pending. This strengthens the qualitative compactness obstruction of A-CLAIM-0005.

Let q>=2 and n=q+1. Work over R or C with Euclidean/Hermitian norms, but tensor products bilinear. Let T in K^q tensor K^n tensor K^n have slices M_i=e_0 e_i^T+e_i e_0^T, i=1,...,q. This is the symmetric star tensor; an invertible sign twist (isometric in Frobenius norm) handles the alternating tensor. Its exact rank is 2q, its ordinary and square border rank are n. Let

    S=sum_{l=1}^n c_l tensor a_l tensor b_l, ||a_l||=||b_l||=1,

with ||S-T||_F <= epsilon, 0<epsilon<1/2. Then

    sum_l ||c_l|| >= (sqrt(q)-epsilon)*sqrt(1-epsilon^2)/(2 epsilon).

In particular for fixed q the minimal total normalized coefficient norm for error <=epsilon is Theta(1/epsilon), in both ordinary and symmetric-square decompositions with exactly n terms. This is an explicit rate for this family and this rank budget, not an unrestricted arithmetic lower bound.

Proof. Each vertex flattening of T has singular values sqrt(q),1,...,1: the rows are orthogonal with those norms. Hence S has full vertex flattening rank n (epsilon<1). Since S has n rank-one terms, both factor families (a_l) and (b_l) must be bases. For each l choose a unit vector x satisfying b_j^T x=0 for j!=l and b_l^T x!=0, by normalizing the corresponding algebraic dual vector. This is valid over C as well; contraction by the bilinear pairing has norm at most ||x|| by Cauchy-Schwarz. Contraction of S in the last slot is a matrix of rank at most one with column span inside K a_l. The target contraction has columns

    x_i e_0+x_0 e_i, i=1,...,q.

Its Hermitian Gram matrix is |x_0|^2 I + conjugate(x_leaf) x_leaf^T, so its singular values are 1 and |x_0| with multiplicity q-1 (including x_leaf=0). Since the Frobenius contraction error is <=epsilon, the distance from this matrix to rank one is at least its second singular value; hence |x_0|<=epsilon. Write d=||x_leaf||>=sqrt(1-epsilon^2). Choose a unit vector of output coefficients y=conjugate(x_leaf)/d, so the target applied to y equals d e_0 + x_0 (0,y), within |x_0| of d e_0. The approximant applied to y lies in K a_l and differs from target by <=epsilon. Therefore

    dist(e_0,K a_l) <= (epsilon+|x_0|)/d <= 2epsilon/sqrt(1-epsilon^2).

As a_l is unit, this distance equals the norm of its projection onto the leaf coordinate space. Project the middle slot of the full tensor onto that space. The projection of T has Frobenius norm sqrt(q), and S differs by <=epsilon. Triangle inequality for its projected terms gives

    sqrt(q)-epsilon <= ||proj S||_F
      <= (2epsilon/sqrt(1-epsilon^2)) sum_l ||c_l||.

Rearrange to obtain the bound. The same argument with the slots reversed also localizes every b_l near the centre line.

Upper construction: for real t>0 use the q slices

    M_i(t)=((e_0+t e_i)(e_0+t e_i)^T-e_0 e_0^T)/t
          = M_i+t e_i e_i^T.

The q+1 normalized square factors are a_0=e_0 and a_i=(e_0+t e_i)/sqrt(1+t^2). Their output coefficients have total norm (q(1+t^2)+sqrt(q))/t. Error is sqrt(q) t, so set t=epsilon/sqrt(q). This gives an explicit O_q(1/epsilon) upper bound with real parameters and actual square terms. Together the two bounds prove the sharp exponent.

For finite coefficient representation at magnitude budget L, epsilon cannot tend to zero below order 1/L. For fixed-point magnitudes this constrains the number of magnitude bits if a bounded number of terms is retained; actual rounding error, arithmetic range, and mantissa requirements need a separate model. We do not equate this exponent with total bit complexity or a training-cost estimate.

For q=1 the target matrix has exact rank 2=n, and bounded coefficients suffice. The second singular value argument requires q>=2, so the exceptional case is essential.

Further problem: characterize the localization of generators in arbitrary graph tensors at a minimal vertex-flattening border rank, using the rank-one contraction locus and its metric regularity. Derive quantitative rates for r>n, where the independent-dual-vector argument no longer isolates each term. See de Silva--Lim, Tensor rank and the ill-posedness of the best low-rank approximation problem, SIAM J. Matrix Anal. Appl. 2008, for general divergence phenomena; the rate for this explicit family and normalization still requires priority assessment.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

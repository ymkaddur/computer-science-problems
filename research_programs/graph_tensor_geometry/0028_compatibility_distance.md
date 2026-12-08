# A-CLAIM-0028 — An explicit distance from minimal vertex rank

8 December 2026. Working proof; priority and independent review pending. Builds on 0025. The bound is deliberately conservative, not asserted sharp.

Let G be a connected finite simple graph on n active vertices, not a star, over K=R or C. Normalize its alternating edge tensor by the actual slices M_ij=E_ij-E_ji, with orthonormal edge labels and vertex coordinates. Then every tensor T' of rank at most n satisfies

    ||T'-T_G||_F > 1/(64 n^(3/2)).

In particular the same open-ball exclusion holds for border rank at most n, with the non-strict lower bound on distance obtained by closure. The conclusion depends on the specified slice normalization. No bound on coefficient norms of the approximant is assumed.

## 1. A linear compatibility stability estimate

On pairs Z=(X,Y) use ||Z||^2=||X||_F^2+||Y||_F^2. Let Phi_G(Z) be the array of X M_e-M_e Y^T for every edge e, with Frobenius norm on the entire array. Put A=ker Phi_G.

Claim, valid for any graph without isolates:
    dist(Z,A) <= 2 n ||Phi_G(Z)||_F.

To see this directly, expand the equation for an oriented edge ij:
    (X M_ij - M_ij Y^T)_{ab}
      = X_{ai} delta_{bj} - X_{aj} delta_{bi}
        - delta_{ai} Y_{bj} + delta_{aj} Y_{bi}.

The diagonal variables a_i=X_ii, c_i=Y_ii have constraints a_i-c_j and a_j-c_i for each edge ij (up to signs). These are exactly the incidence differences on the bipartite double cover, with vertices a_i,c_i and edges a_i--c_j, a_j--c_i. Subtract the mean separately on each connected component of this auxiliary graph. On a component with m vertices, for any two vertices the squared modulus of their difference is at most (m-1) times the sum of squared edge differences on that component: use a simple connecting path of length <=m-1 and Cauchy--Schwarz. The identity
    sum_i |z_i-mean(z)|^2=(1/m)sum_{i<j}|z_i-z_j|^2
therefore bounds the squared distance to constant vectors by (m-1)^2/2 times that sum of squared edge differences. Since m<=2n, a bound by (2n)^2 times the diagonal residual squared is valid, including singleton components.

For off-diagonal variables X_uv,Y_uv (u!=v), the residual rows involve only these two variables at once, not any other off-diagonal pair. If uv is an edge, they are tied by X_uv+Y_uv=0, up to sign. If v is a leaf with neighbor u, this is the only constraint on this pair; distance squared to its kernel is |X_uv+Y_uv|^2/2. In every other case, v has an incident edge not using u, so both individual coordinates are required to be zero by distinct residual entries. Their squared distance to the zero pair is at most the sum of those two individual squared residuals. All diagonal and off-diagonal rows used in this argument are disjoint: this follows from the displayed entry expansion. Orthogonally combining the independent blocks proves the claim. It applies over C with Hermitian norm and bilinear transpose in Phi.

## 2. Transfer a hypothetical rank-n representation

Suppose epsilon=||T'-T_G||_F <=1/(64 n^(3/2)). Since the two vertex flattenings of the target have smallest singular value >=1, the corresponding flattenings of T' still have rank n. Hence a decomposition with at most n terms has exactly n terms and both vertex factor matrices invertible. As in 0025, there is an n-dimensional linear space C' of compatible pairs for T' whose first entries commute pairwise. For any Z in C',
    ||Phi_G(Z)||_F=||Phi_(T_G-T')(Z)||_F
       <= (||X||_F+||Y||_F)epsilon <=sqrt(2)epsilon ||Z||.
By Section 1,
    dist(Z,A)<=delta ||Z||, delta=2sqrt(2)n epsilon.

Let P_A be the orthogonal projection onto A. Since delta<1, its restriction to C' is injective, hence dim A>=n.

By the entry characterization of 0025, in a connected nonbipartite nonstar graph dim A=1+l<=n-2, where l is the number of leaves. In a connected bipartite nonstar graph dim A=2+l<=n. The only remaining case therefore is a bipartite graph with exactly two nonleaf vertices and dim A=n. This includes all nonstar double stars; the proof does not need a separate graph-shape classification.

In that case P_A:C'->A is a linear bijection. For each unit vector a in A choose its unique preimage z in C'. Orthogonal decomposition gives
    ||z||<=1/sqrt(1-delta^2),
    ||z-a||<=h=delta/sqrt(1-delta^2).
Thus for any unit pairs a,b in A their first entries A_1,B_1 obey
    ||[A_1,B_1]||_F<=4h+2h^2.
Indeed their lifted first entries commute, and expanding the commutator after subtracting their respective errors gives this estimate by submultiplicativity of Frobenius norm and ||[X,Y]||_F<=2||X||_F||Y||_F.

## 3. An explicit noncommuting witness

Choose the compatible pair with X the bipartition sign diagonal (entries +1 and -1 on the two parts) and Y=-X, both divided by sqrt(2n). It has pair norm one. Choose a leaf v and its neighbor u (there are n-2 leaves, and n>=4 in this remaining case). The pair with X=E_uv, Y=-E_uv, both divided by sqrt(2), is also compatible and has norm one. The first-entry commutator has Frobenius norm exactly 1/sqrt(n), because the endpoints lie in opposite bipartition parts.

But with the assumed epsilon, delta<=sqrt(2)/(32 sqrt(n))<1/(16 sqrt(n)). Since delta<1/2, h<2delta<1/(8 sqrt(n)), giving
    4h+2h^2 < 1/(2 sqrt(n))+1/(32n) < 1/sqrt(n).
Contradiction. Thus the original approximation cannot exist, proving the bound.

## 4. Scope

This provides an explicit positive separation, independent of coefficient magnitude, for every connected nonstar at vertex budget n. It is not a classification of best error for rank n or a bound for r>n. The disconnected case in 0025 uses a commuting-space dimension sum; the present perturbation argument does not provide the same quantitative constant for arbitrary disconnected graphs because dim A can exceed n on other components. For the connected case, the two types of obstruction are distinct: a linear kernel-dimension deficit, or a full-dimensional but noncommuting compatible space. The double-cover calculation is an elementary stability bound for a graph-incidence system, not a newly invented spectral inequality.

The earlier conditional coefficient exponent two therefore describes no limiting family at rank n; for connected nonstars there is even an explicit minimum error regardless of coefficient size. For actual star degenerations, the sharp exponent one remains valid.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

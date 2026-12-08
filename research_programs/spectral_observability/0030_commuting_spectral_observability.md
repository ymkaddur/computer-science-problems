# A-CLAIM-0030 — Generic observability horizons of commuting spectral families

8 December 2026. Working proof. Classical observability, simultaneous diagonalization, polynomial interpolation and Rado's theorem are explicitly credited. The proposed contribution is the exact matroid-capacity formula for the indicated finite-horizon observation model, its generic spectral specialization and a uniform approximate cluster quotient. Independent review and priority comparison pending.

## 1. Model and exact finite-horizon rank

Let K be an infinite field. Let V=direct sum_(alpha=1)^g V_alpha, with d_alpha=dim V_alpha>0. Fix q>=1 known linear operators T_1,...,T_q acting on V_alpha by scalar multiplication by lambda_(alpha,j). The joint spectral signatures lambda_alpha in K^q are pairwise distinct. This is a specified split semisimple model, not an assertion that arbitrary commuting operators are simultaneously diagonalizable. Let R:V->K^m, m>=1, be an unknown or chosen linear reader. Its coordinates on different V_alpha may be chosen independently. The initial unknown x is observed through R T_w x for every common word w of length <=h, including the empty word. In this fixed model T_w depends only on the multidegree of w.

Let v_alpha(h)=(lambda_alpha^nu)_(nu in N^q, |nu|<=h), and define
    r_h(S)=dim span{v_alpha(h): alpha in S}
for each subset of joint blocks S. The number of monomial indices is binom(q+h,q). Let O_h(R) denote the stacked linear observation map.

Theorem. For generic R, the exact rank of O_h(R) is
    min_(S subset [g]) [sum_(alpha outside S) d_alpha + m r_h(S)].
Consequently generic identification of every initial x at horizon h is possible exactly when
    sum_(alpha in S) d_alpha <= m r_h(S)    for every S.
This is also the maximum rank over all R; it is attained on a nonempty Zariski-open set.

Proof. Choose bases of V_alpha. The column of O_h(R) for its j-th basis vector is v_alpha(h) tensor c_(alpha,j), where c_(alpha,j) is the corresponding freely chosen column of R. Thus it can range independently over W_alpha=v_alpha(h) tensor K^m, repeated d_alpha times. For any S, the columns of the selected blocks lie in a space of dimension m r_h(S), while each outside column contributes at most one. Conversely apply the partial independent-transversal theorem for linear subspaces: for a list W_i, the maximum rank of representatives is min_I (number of outside indices+dim sum_(i in I)W_i). This is Rado's theorem with deficiency: augment each subspace by a common auxiliary space of dimension max_I(|I|-dim sum W_i); select independent representatives using Rado and project away that auxiliary space. For any fixed set of represented blocks, the minimum is attained by taking all the copies of those blocks, since they do not increase the sum of spaces. This gives exactly the displayed expression. The nonzero minor of an attaining observation matrix proves generic attainment. No numerical conditioning is supplied by generic rank.

For any fixed R, the complete observation quotient for all horizons is the direct sum of R(V_alpha), realized by the state (R x_alpha)_alpha. Indeed distinct spectral signatures are separated by multivariate polynomials of total degree at most g-1. For each alpha and each beta!=alpha choose a coordinate j with lambda_(alpha,j)!=lambda_(beta,j), and multiply the normalized affine factors (z_j-lambda_(beta,j))/(lambda_(alpha,j)-lambda_(beta,j)). The result evaluates to one on alpha and zero on all other signatures. The corresponding linear combination of observed words recovers R x_alpha. The reverse implication follows immediately from O_h=sum_alpha lambda_alpha^nu R x_alpha. Under T_j, the block state simply scales by lambda_(alpha,j). Thus its exact linear dimension is sum_alpha rank(R|V_alpha). Over R this is also the minimum Euclidean dimension of any continuous sufficient state on V, even with arbitrary nonlinear decoder and updates: restrict the encoder to a linear complement of the observation kernel and apply invariance of domain. This is a statement about simultaneous readers under all words, not about recovering x itself when R has a block kernel.

## 2. Generic spectral signatures and sharp horizons

For generic distinct lambda_alpha in K^q, simultaneously for every S,
    r_h(S)=min(|S|,binom(q+h,q)).
Proof: the evaluation vectors on all of K^q span the entire monomial space because a nonzero polynomial cannot vanish on all K^q over an infinite field. Therefore for any requested number at most that dimension there is a tuple of points with independent evaluation vectors. For each fixed subset, a suitable evaluation minor is nonzero as a polynomial. The product of finitely many such nonzero minors, together with a witness ensuring all signatures distinct, is nonzero. The corresponding common open set proves the assertion. This statement concerns fixed finite h; taking finitely many relevant h simultaneously is also possible.

Write D_0=sum d_alpha. For such generic signatures and generic R, full identification occurs exactly when
    max_alpha d_alpha <= m, and D_0 <= m binom(q+h,q).
Necessity follows from singleton and full-set constraints. For sufficiency, any S with |S|<=binom(q+h,q) has sum d_alpha<=m |S|, and any larger S has sum<=D_0<=m binom(q+h,q). In the case q=1 every set of distinct signatures has the required evaluation rank by Vandermonde, so generic reader horizon is exactly ceil(D_0/m)-1 if every multiplicity is <=m, and full identification is otherwise impossible at any horizon. For q>1 special spectral sets can violate the generic formula, e.g. signatures on an affine line; their actual r_h is the Hilbert function of the selected finite point set up to degree h.

This is an exact finite-horizon rank law in a specified family. The construction and test require the spectral decomposition, reader matrix, formation of monomial evaluations and linear algebra; they are not free acquisition or a general runtime upper bound. Repeated eigenvalues must be treated as joint blocks, not as artificially separate observable modes.

## 3. Uniform stability and clustered representation

Now work over R, with V a Hilbert direct sum of orthogonal blocks, and suppose all |lambda_(alpha,j)|<=rho<1. Use the maximum of Euclidean output errors over the set of words as the reader metric. Partition joint signatures into clusters, choose one representative lambda_bar_C from each cluster, and assume ||lambda_alpha-lambda_bar_C||_infinity<=delta_C for alpha in C. Define the compressed state y_C=sum_(alpha in C) R x_alpha and approximate update y_C <- lambda_bar_(C,j) y_C. The reconstructed output is the sum of all y_C.

For a word of length l>=1,
    |prod_s lambda_(alpha,w_s)-prod_s lambda_bar_(C,w_s)|
       <= l rho^(l-1) delta_C <= delta_C/(1-rho).
The first inequality is exact telescoping of a difference of products, bounding each of its l terms; the second follows since l rho^(l-1)<=sum_(i=0)^(l-1)rho^i<=1/(1-rho). At rho=0 all signatures agree at zero; the word length one estimate uses rho^0=1. The empty word is reproduced exactly. Therefore for all finite words,
    ||true output-approximate output||
       <= (1/(1-rho)) sum_C delta_C sum_(alpha in C) ||R x_alpha||.
On the input ball ||x||<=B, Cauchy-Schwarz gives the uniform bound
    B/(1-rho) * sqrt(sum_alpha delta_(C(alpha))^2 ||R|V_alpha||_op^2).
The state has dimension at most sum_C dim(sum_(alpha in C) R(V_alpha)), which may be far smaller than the exact sufficient dimension. The same state updates under each allowed operator, but the stated bound compares the whole approximate trajectory with the actual trajectory from its common initial state. It is not a guarantee under arbitrary additional forcing, endogenously changed inputs, or unknown transformations. Formation requires reader evaluation on every relevant block, clustering and storing representatives, basis selection for each cluster's output space, and initial projection. Only the subsequent prescribed scalar updates have the stated compressed form.

There is also a converse instability example. Suppose distinct alpha,beta have equal nonzero reachable reader vector v in R(V_alpha) intersect R(V_beta), and choose x_alpha,x_beta with R x_alpha=R x_beta=v. The nonzero difference state x=x_alpha-x_beta has initial observation zero. Under every word of positive length, its reader norm is at most ||v|| delta/(1-rho), with delta=||lambda_alpha-lambda_beta||_infinity. If x is normalized, the same bound is divided by ||x||. Thus an exact identifiable quotient can be arbitrarily poorly conditioned under uniformly contractive spectral menus. The bound is conditional on a common reader direction; distinct disjoint reader images need not suffer this obstruction. For a finite h use the sharper factor max_(1<=l<=h) l rho^(l-1); when rho=1 use h instead of 1/(1-rho). This explicitly distinguishes algebraic identifiability from stability over an entire allowed continuation set.

## 4. Historical and resource synthesis

The classical Walsh diagonalization gives composition and addition by elementwise spectral codes, with the operator norm given by the largest spectral magnitude. It supplies a concrete commuting semisimple instance: joint signatures are the lists of code entries at each Walsh character. The new state law groups identical signatures by observable reader image and characterizes finite-word information by the evaluation matroid. Classical Hall and capacitated allocation supply a combinatorial analogy; here the exact transversal criterion is linear Rado, not the ordinary bipartite matching criterion unless the evaluations are coordinate independent. The polynomial interpolation argument and terminal-contraction telescoping are also classical. No claim follows for arbitrary attention or recurrent model weights, and no experimental model is used. All spectral preprocessing, encoding, query and update costs must be kept distinct from dimension and precision.

Relevant antecedents: Rado, A theorem on independence relations, QJM os-13 (1942), 83–89; classical observability matrices and observability indices; Hilbert functions of finite point sets; Walsh spectral calculus. Priority comparison for the exact multi-menu formula and the cluster criterion remains pending. These parts await independent review.

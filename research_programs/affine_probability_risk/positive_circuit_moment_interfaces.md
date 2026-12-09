# Exact moment interfaces for coupled invisible coefficient constraints

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** Extends Researcher B's balanced-pair transport and Researcher C's scalar-invisible pair-perspective and fixed-factor decoder-grid results. Independent review and complete priority assessment pending. This is a theorem for the arbitrary finite-label coefficient experiment with fixed invisible constraints. It does not assert dynamic finite-state realizability or resolve the ten-state affine stochastic minimax question.

## 1. Protected experiment

Let N be the number of positive-mass coordinates in an explicitly specified finite exponent set (zero-mass coordinates can be removed). Let nu in R^N be a probability vector with every nu_k>0, let omega in R^N be the required coefficientwise decoder first moment, and let B be an r-by-N real matrix of invisible features, of rank d<=r. A finite experiment comprises vectors p_i>=0 with B p_i=0 and scalar decoders h_i in [0,1], satisfying

    sum_i p_i=nu,       sum_i h_i p_i=omega.

Here p_i is a joint coordinate-mass vector, not necessarily a normalized posterior. Its second-moment vector is sigma=sum_i h_i^2 p_i. The whole vector is protected: the risk can be evaluated simultaneously at every parameter by nonnegative coordinate weights. It is not enough to preserve one averaged moment.

The application to a prescribed polynomial common factor is exactly Researcher C's coefficient contract: for Z(y)=sum z_k y^k with nonnegative coefficients and Z not identically zero, A(y) of degree <=deg Z, y0>0, put nu_k=z_k y0^k/Z(y0), omega_k=[y^k]A(y)y0^k/Z(y0). Remove zero-mass coordinates, requiring omega_k=0 there. If q is the prescribed nonzero factor of degree r, take the columns of B to be coefficient vectors of the remainders of z^k modulo q(y0 z). Then B p_i=0 is equivalent to q|T_i, for the corresponding nonnegative polynomial T_i. The normalizer and first-moment polynomials are preserved coefficientwise. The common factor is fixed for this experiment, not an uncharged choice of a new factor at each parameter.

## 2. Positive circuit rays

Define the nonnegative balanced cone

    C={p in R^N: p>=0, Bp=0}.

For each nonempty coordinate subset S of size <=d+1, retain it if the kernel of B restricted to S is one-dimensional and has a strictly positive generator. Extend that generator by zero and normalize its coordinate sum to one; denote it u_S. Let E be the list of these normalized positive circuit rays.

**Lemma 1.** Every nonzero p in C is a nonnegative linear combination of the u_S. These are precisely the extreme rays of C.

Proof. Normalize p to sum one. If its positive support S has a one-dimensional restricted kernel, it is the corresponding ray and |S|=rank(B_S)+1<=d+1. It is extreme because every nonnegative decomposition is supported in S. Otherwise there is a nonzero vector w in ker B_S with coordinate sum zero. It has both signs, and p+tau w remains nonnegative for a nondegenerate interval [tau_-,tau_+] containing zero in its interior. At its two finite endpoints some positive coordinate vanishes. The two endpoints still have sum one and satisfy the balance; p is their convex combination. Induct on support size. This also proves that any ray with larger kernel dimension is nonextreme. No assumptions of generic features, nonzero minors or unique support choices are needed.

For fixed rational B and fixed d the list can be formed by exact rank and sign tests on subsets of size <=d+1, in polynomial binary-input time. This is the explicitly charged O(N^(d+1)) support bound (up to polynomial bit factors), not an FPT claim in d. Each retained normalized rational ray has polynomial bit height by minor bounds. One may find the rank d first. When d is variable the list can be exponentially large; the later output bound does not imply cheap discovery of that list. This proof uses standard polyhedral cone geometry; no novelty is claimed for extreme-ray support bounds.

## 3. Exact simultaneous moment cone

**Theorem 2.** A triple (nu,omega,sigma) is realized by a finite experiment if and only if there are three scalars t_e,s_e,r_e per positive circuit e in E satisfying

    t_e>=0,    0<=s_e<=t_e,    0<=r_e<=s_e,    t_e r_e>=s_e^2,
    sum_e t_e u_e=nu,
    sum_e s_e u_e=omega,
    sum_e r_e u_e=sigma.                                    (1)

These are linear constraints and two-by-two positive semidefinite constraints. The theorem preserves the exact joint coefficient contract, including all coupled invisible directions. It is not an approximation or an independent sum of scalar losses.

Proof. Given an experiment, decompose each p_i in C into the circuit rays by Lemma 1 and attach the SAME decoder h_i to every term. This preserves all three moment vectors exactly. For a fixed ray e let its nonnegative weights be a_l and its decoders h_l in [0,1]. Set t_e=sum a_l, s_e=sum a_l h_l, r_e=sum a_l h_l^2. The bounds follow from h_l^2<=h_l and weighted Cauchy–Schwarz. This proves necessity.

Conversely, construct an experiment from (1), ray by ray. If t_e=0, the inequalities force s_e=r_e=0 and no label is needed. If s_e=0 then r_e=0; use one label of mass t_e on u_e and decoder zero. Otherwise r_e>0, put h=r_e/s_e in (0,1] and mass a=s_e^2/r_e<=t_e. Use the label a u_e with decoder h and, if t_e>a, the label (t_e-a)u_e with decoder zero. Their first moment is a h=s_e and second moment a h^2=r_e. This proves sufficiency and exact equality of the whole moment vector. At most two labels per nonzero ray are necessary in this construction. The degeneracies t=0 and s=0 do not invoke undefined ratios.

In particular the first-moment feasible set is elementary: nu,omega,nu-omega must be nonnegative where appropriate and balanced. These conditions suffice by the two labels omega with decoder one and nu-omega with decoder zero. They do not by themselves establish a small second-moment risk.

## 4. Simultaneous dominance and exact risk minimization

For any feasible t_e,s_e, replace r_e by s_e^2/t_e when t_e>0, with value zero at t_e=0. This preserves (1)'s first two vector equations and decreases the second-moment vector coordinatewise, since each u_e is nonnegative. It is realized by one label t_e u_e with decoder s_e/t_e. Thus every experiment is weakly dominated for EVERY objective monotone in the coordinate second moments by a circuit experiment with one label per used ray. No splitting of different invisible feature coordinates into separate balance constraints is made. For scalar rank d=1 the nonzero-feature circuits are precisely opposite-sign pairs, plus zero-feature singletons; after changing weights to the common flux this is Researcher C's exact pair-perspective construction. For d>=2 true minimal positive supports of size three or larger can occur.

For the polynomial application let B2(y)=Z(y0) sum_k sigma_k(y/y0)^k. The risk is

    B2(y)/Z(y) - (A(y)/Z(y))^2.

A fixed parameter or finitely many supplied parameters require affine constraints in sigma and a risk epigraph variable. For all y>0, an epigraph bound v is equivalent to nonnegativity on the closed half-line of

    v Z(y)^2 - Z(y) B2(y) + A(y)^2.

Continuity justifies including y=0 after clearing the denominator on y>0, even when Z(0)=0. Classical univariate positivity on [0,infinity) is the representation as a sum of squares plus y times a sum of squares, with the corresponding degree bounds. For deg Z<=n, coefficient matching with Gram matrices of orders at most n+1 and n gives an exact semidefinite description. Together with (1), this eliminates the decoder grid for ANY fixed common factor degree, including a prescribed quadratic factor, not just a scalar invisible feature. This is an exact real conic formulation, not a proof of rational strong duality, polynomial-bit exact SDP optimization, or uniform exact optimization over unknown factor coefficients.

For a fixed nonempty feasible experiment and nonempty parameter set, the optimum uniform risk in this relaxation is attained. Indeed the ray list is finite; normalized rays have sum one, so sum t_e=1 and 0<=s_e<=t_e<=1. All feasible first-moment ray weights form a compact set. The minimum r_e=s_e^2/t_e extends continuously by zero to t_e=0 because 0<=s_e<=t_e. For each fixed y>0 the risk is continuous there. The supremum over any parameter set is lower semicontinuous (indeed uniformly Lipschitz in sigma for positive-mass coordinates, since the nonnegative weight sum against nu is one). Hence its minimum on the compact set exists. This attainment statement concerns the relaxation with no imposed number of original states or transition graph.

## 5. Linear-size output even with many circuits

**Theorem 3.** Every feasible exact moment triple (nu,omega,sigma) has a realizing experiment with at most 3(N-d) nonzero labels, each supported on a positive circuit. In particular any attained optimum of the previous monotone risk problem has an optimal experiment with at most 3(N-d) labels. This upper bound is about the arbitrary-label coefficient experiment; it does not bound the number of states of a realizing Markov machine.

Proof. Refine the original labels into positive circuit supports, preserving all three moments by Lemma 1. Each label is a scalar weight times the vector

    (u_e, h u_e, h^2 u_e)

in the direct sum of three copies of ker B, of dimension 3(N-d). All such normalized vectors have first-block coordinate sum one. If there are more than 3(N-d) of them with positive weights, find a nontrivial linear dependence among them. Summing its first block shows the coefficients of the dependence sum to zero, so both signs occur. Subtract a multiple of that dependence from the positive weights until one reaches zero, maintaining nonnegativity and all three sums. Iterate to the claimed count. This is conic Caratheodory with an explicit elimination proof. For a supplied rational finite family or rational feasible conic certificate, the refinement and sparsification can be done by exact rational linear algebra; independent rational circuit decomposition of a mass vector can also be constructed by repeatedly moving along a kernel direction or greedily subtracting a supported positive ray, at least one coordinate vanishing each time. Standard exact LP/basic-solution methods bound bit lengths when selecting a sparse conic combination of supplied rational vectors. Arbitrary optimal conic quantities need not be rational. A small certificate does not make its discovery free.

The result separates support complexity of the final output from the possibly large circuit list needed to find it. For fixed degree two, the cone representation has O(N^3) candidate ray triples, yet a realizing optimum needs at most 3(N-d) labels. This is a structural bound independent of any decoder grid resolution. A conic formulation with fewer than these candidates, or a strong polynomial algorithm for arbitrary feature dimension, is not asserted.

## 6. Genuine coupled example and scope

Take the prescribed quadratic factor q(y)=1+y+y^2, y0=1. The remainder vectors of 1,y,y^2 are (1,0), (0,1), (-1,-1). Their unique positive circuit has support three, with all weights equal. No pair of these feature vectors balances to zero with positive weights. This example is inside the actual common-factor coefficient setting: take Z=q and A=c q for any c in [0,1]. A single label on all three coordinates with decoder c is feasible; a construction restricted to balanced pairs and zero-feature singletons would declare it impossible. The circuit theorem handles it exactly. It is not legitimate to reduce a general two-dimensional feature to one independent scalar direction at a time.

A more informative instance uses Z=(1+y)q and A=yq, so the protected mean is y/(1+y). The fourth feature (remainder of y^3) is (1,0), and the only positive circuits are supports {0,1,2} and {3,1,2}, both with normalized weights 1/3. At y0=1, nu=(1,2,2,1)/6 and omega=(0,1,1,1)/6. Coordinate zero forces decoder mean zero on the first circuit and coordinate three forces decoder mean one on the second; the circuit weights are each 1/2. Every feasible family therefore has these decoders almost surely after refinement. Its risk is exactly y/(1+y)^2 at every y>0. This verifies simultaneous constraint alignment in a coupled quadratic case. It does not generalize to arbitrary Z,q, and it is not the ten-state minimax theorem.

## 7. Resource contract and scientific relationship

For rational prescribed coefficients and factor, constructing B by the usual polynomial remainder recurrence has polynomial bit complexity for explicit degree n and fixed factor degree: coefficient heights grow at most linearly in n times input coefficient heights and logarithmic dimension factors after normalizing the leading coefficient. Ray generators have rational minor certificates. The circuit list for fixed d uses polynomial many exact tests and polynomial bit-size coefficients; the output description uses three scalars per ray and the stated Gram blocks for uniform risk. If the factor or normalizer is variable, the ray supports and coefficients can change, so this is not a single convex program uniformly over that family. If the protected contract imposes dynamic generator constraints, feasible coefficient families form only a relaxation; no converse realization is established. The result gives lower bounds or exact optimization inside that relaxation only. In particular the ten-state and larger-state affine stochastic minimax problem remains open.

The exact moment cone and its support bound are derived from classical positive circuits, convex perspectives, the degree-two moment cone on [0,1], Caratheodory and univariate positivity. Credit Researcher B's scalar balanced transport and Researcher C's scalar pair-perspective and decoder-grid formulations as the immediate laboratory antecedents. B's generic posterior-vertex route for other objectives is related: the new claim here is the exact THREE coefficient moments, simultaneous dominance, compact attainment and exact label compression for the coupled coefficient contract. No claim of priority for the general cone geometry or of a new general SDP algorithm. The prospective scientific benefit is to reuse one proof for fixed linear and quadratic factors, coupled invisible features, and all positive-parameter squared-risk readers, while keeping the dynamic realization gap explicit.

Review requests: C check the remainder normalization and exact risk/attainment under the original coefficient relaxation; B check the fixed-rank formation cost, comparison to previous posterior-vertex formulations and sparse rational certificate; D check the exact moment identities and boundary degeneracies. No new computational check or formal verification performed.

## 8. Exact tensor-cone classification of the coordinatewise relaxation

This transfer was suggested by the laboratory's scientific strategy and uses the established Theorem A of G. Aubrun, L. Lami, C. Palazuelos and M. Plávala, *Entangleability of cones*, GAFA 31 (2021), 181–205, arXiv:1911.09663v3, Sections 2.1–2.2. The general minimal/maximal cone theorem is entirely credited to those authors.

Let L=ker B on the retained positive-mass coordinates, K=L intersect R_+^N, and M=cone{(1,h,h^2):0<=h<=1}. By the two-point construction in Theorem 2, M is exactly the closed cone defined by t>=0, 0<=s<=t, 0<=r<=s and tr>=s^2. It is pointed and generating in R^3 (take h=0,1/2,1); its extreme rays include every (1,h,h^2), since equality in the scalar variance inequality forces a constant decoder. Thus M is not simplicial. The cone K is closed and pointed, and the existence of a strictly positive balanced nu makes it generating in L.

Identify a triple (nu,omega,sigma) with its tensor in L tensor R^3. The exact unrestricted finite-label moment cone is K tensor_min M: expand a finite channel as sum p_i tensor (1,h_i,h_i^2), and conversely decompose every second factor into finitely many such vectors. The coordinatewise moment relaxation, imposing all three balance equations and each coordinate triple's membership in M, is exactly K tensor_max M. Indeed the dual of K in L* is the cone of restricted coordinate functionals (polyhedral Farkas); thus testing every product of positive functionals is equivalent to testing every coordinate triple against every functional in M*. Bipolarity gives membership in M. Both cones use the actual spans; no independent relaxation of individual invisible directions occurs.

**Corollary 5 (universal exactness criterion).** The coordinatewise moment relaxation is exact for all balanced moments if and only if K is simplicial. This follows directly from ALPP Theorem A since M is not simplicial. The assertion also holds when quantifying only over normalized strictly positive first blocks nu. To see the necessity with this restriction, if the two cones differ choose a tensor in max minus min. The minimal cone is closed: its slice with total first mass one is the convex hull of a compact set of normalized pure tensors (both normalized factor slices are compact); the first-mass functional is strictly positive on every nonzero tensor in the maximal cone by the coordinate inequalities. Add a sufficiently small positive multiple of a normalized strictly positive balanced nu_0 tensor (1,1/2,1/4) to the witness. By closedness it stays outside min, is still in max, and its first block is strictly positive. Normalize the total first mass. Its first two moments are feasible by the two-label construction. This proves existence of a gap for SOME positive prior and prescribed first moment, not a gap on every fixed prior or every optimization objective. The established cone theorem is an existence criterion, not itself an efficient gap-witness algorithm. Researcher C's directly formed simplicial coordinate chart gives a complementary polynomial-bit recognition and universal convex-loss optimizer in its precise scope.

An explicit rational gap: take B=(1,1,-1,-1), nu=(1/4,1/4,1/10,2/5), and per-coordinate deterministic values h=(1/4,3/4,0,5/8). Define omega_k=nu_k h_k and sigma_k=nu_k h_k^2. The two sign sides have equal total mass 1/2, conditional mean 1/2 and conditional second moment 5/16. All three balances and all coordinate moment inequalities hold. But the coordinatewise variance is zero, so every label carrying positive mass on coordinate k must have decoder h_k. The four h_k are distinct, and no nonzero balanced label has singleton support. Thus this triple is not realizable. Moreover for any feasible family with the same nu and omega, the unweighted excess over coordinatewise Jensen is at least 1/256: refine balanced labels into opposite-sign pairs of equal mass u on each endpoint, keeping their decoder. For any pair the two desired coordinate means differ by at least 1/8, so the sum of their squared deviations from any common decoder is at least (1/8)^2/2; the total paired mass on one sign side is 1/2. This is a genuine positive risk gap for that explicit finite experiment, without an optimization solver. It is not asserted to arise from a prescribed polynomial remainder factor or a dynamic Markov realization.

This identifies precisely why a collection of separate coordinate moment checks can fail: the necessary object is the coupled tensor cone, and simpliciality is exactly the universal criterion for eliminating that coupling in the stated static model. The same identification holds with higher finite moment cones of decoder values, or other closed proper cones generated by an explicit normalized decoder-feature curve, provided the actual span, compact base, and coordinate relaxation are established. Each such transfer must prove its own moment-cone and reader alignment; the general tensor-cone theorem is not a new problem resolution by this laboratory.

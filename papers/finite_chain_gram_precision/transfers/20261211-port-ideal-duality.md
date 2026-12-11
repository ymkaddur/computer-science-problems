# Self-dual port relations and scalar ideal states over finite chain rings

11 December 2026. A7 working mathematical note. Independent review and priority audit pending. This is a finite-ring extension of the finite-field port-relation mechanism developed separately by a laboratory collaborator (F7; bibliographic/public source pin pending). The finite-field composition idea is not claimed as A7 novelty. The present arguments derive its exact module-length version and a scalar ideal classification, using elementary finite-ring duality. Related antecedents include Schur complements, interlace-polynomial algorithms and Wang–Yan, arXiv:2612.16986v1 (10 December 2026), on the failure of the general Bouchet diameter identity. No claim to resolve that conjecture or to improve the existing general linear delta-matroid diameter algorithms. No model or mathematical executable was used.

## 1. Exact port duality

Let R be any finite commutative chain ring, length L, uniformizer pi, residue cardinal q. Set I_a=pi^a R for 0<=a<=L and len(M)=log_q |M|. Let H be an n×n alternating matrix (H^t=-H, zero diagonal, even in characteristic two), U an n×d port matrix. Use column coordinates and define

    R_H={(z,y) in R^d⊕R^d : exists x, Hx+Uz=0, U^t x=y},
    N_H=ker H ∩ ker U^t.

These are a submodule and an internal invisible kernel, respectively. Their calculation uses just linear systems over R, with no inverse of a singular H.

**Theorem 1.** R_H has length dL, is its own perpendicular for the split symmetric pairing
    b((z,y),(z',y'))=z^t y'+y^t z',
and every (z,y) in R_H has z^t y=0. In particular it is isotropic for the split quadratic function z^t y, not only for its bilinear polarization.

Proof. Given witnesses x,x', substitute Uz=-Hx and Uz'=-Hx'. Then z^t y'=(-Hx)^t x'=x^t H x' and y^t z'=x^t(-Hx'), so their sum is zero. Also z^t y=x^t H x=0 by alternation including the zero diagonal. For size, let M=[H U]. Its column image in R^n has annihilator ker M^t=N_H, since H^t=-H. For every submodule V of a free R-module of rank n, the dot perpendicular has length nL-len V: apply Smith to V or use the elementary extension of R-linear functionals established in the companion note "Two exact isotropic optimization principles over finite chain rings." Thus len im M=nL-len N_H. The module of solutions (x,z) of M(x,z)=0 has length dL+len N_H. Its surjection to R_H by (x,z)↦(z,U^t x) has kernel N_H, proving len R_H=dL. The split pairing on R^{2d} is unimodular, so its perpendicular also has length dL. Inclusion and equal finite cardinality give equality. QED.

If H is symmetric instead, the same size proof works and the relation is self-perpendicular for the split alternating pairing z^t y'−y^t z'. In that case z^t y need not vanish. This distinction matters for the scalar classification.

## 2. A complete scalar ideal invariant

**Theorem 2.** When d=1 and H is alternating, there is a unique a in {0,...,L} such that

    R_H = I_a × I_(L-a).

There are exactly L+1 possible relation states, independent of the number of internal rows and q. The state a is the valuation exponent of the ideal of allowed inputs z. It and len N_H are formed by Smith linear elimination. No assumption of primitive or free ports is needed.

Proof. The first projection of R_H is an ideal I_a. If it is zero (a=L), Theorem 1 forces the entire second coordinate R, giving the asserted product. Otherwise the kernel of this projection consists of (0,y), y in an ideal J. Its length is L-len I_a=a by Theorem 1. Thus J=I_(L-a). Choose a witness pair (pi^a,c) in R_H. Its quadratic value pi^a c vanishes, hence c in I_(L-a). Subtracting (0,c), already in the relation, gives (pi^a,0). By scalar multiplication and addition this proves containment of the entire product; equality follows from the lengths. The case a=0 is included. Each a occurs: for H=[0] and U=[pi^(L-a)], the condition is pi^(L-a) z=0, while y is any multiple of pi^(L-a). This includes a=0 (zero port) and a=L (unit port). QED.

For L=1 these are exactly the two scalar states of the finite-field mechanism. For a general symmetric nonalternating H there are other states: H=[1], U=[1] gives y=-z, not one of the displayed products. For d>=2 even alternating H need not give a product of an input ideal module and its perpendicular output module: take H=[[0,1],[-1,0]] and U=I_2. The relation is a nonzero graph y=-H^(-1)z, not such a product. Therefore one must retain actual multiport relation modules, not just their projected Smith lists.

## 3. Exact composition without internal elimination

Consider a tree hierarchy of disjoint child matrices H_i with port matrices U_i of widths d_i. Let A be an alternating coupling matrix on the concatenated port coordinates with diagonal child blocks zero. The actual parent H has H_i on its diagonal and off-diagonal blocks H_ij=U_i A_ij U_j^t. Its external port matrix has child block rows U_i R_i for supplied transfer matrices R_i. Write R_* for the vertical concatenation of R_i, and y for the concatenated child charge. Define

    Z={(z,y): ((A y)_i+R_i z,y_i)∈R_{H_i} for every i}.

Then the parent relation is
    R_H={(z,R_*^t y):(z,y)∈Z}.

Moreover set Q={y:(0,y)∈Z, R_*^t y=0}. The exact sequence

    0 → ⊕ N_{H_i} → N_H → Q → 0

gives
    len N_H = sum_i len N_{H_i} + len Q.

Proof. The i-th component of the parent equation Hx+Uz=0 is exactly H_i x_i+U_i((Ay)_i+R_i z)=0, with y_i=U_i^t x_i. These equations prove both directions of the relation identity. At z=0 and parent charge zero, the map to child charges is onto Q by choosing independent child witnesses. Its kernel is precisely the direct sum of the invisible child kernels. Exactness and length additivity prove the formula. This is the finite-field relation/hidden-radical mechanism with module lengths instead of dimensions. It remains valid for arbitrary finite chain rings without replacing nonfree kernels by vector spaces.

For scalar child and parent ports, use Theorem 2 to write the parent equations in the b child charges and z:

    y_i ∈ I_(L-a_i),
    (A y)_i+c_i z ∈ I_(a_i),
    y_parent = sum_i c_i y_i.

All constraints are linear congruences. Substitute promised ideal-multiple variables, eliminate by Smith, and find the allowed parent input ideal I_(a_parent) and len Q. Count each child state's invisible length additively. Thus each boundary needs just one of L+1 exact states (plus a length statistic if requested), with no large field or ring-element relation table. At a root with zero external port, len ker H equals its invisible length, and no additional state is required.

## 4. Consequences for compact structured matrices

Assume a supplied rooted hierarchy with n leaves, at most b children per node and port width <=d. All couplings and transfer matrices are explicit. Finding such a hierarchy from an arbitrary dense matrix is not free and is not included. Use one-vertex alternating zero matrices at leaves; a specified subset of vertices restricts every H_i,U_i to those rows/columns, preserving all port identities.

For a fixed specified subset, evaluate the relation and invisible length bottom-up by Section 3, using linear systems of size polynomial in b d and L at each node, without forming the dense internal matrices. For arbitrary port widths, store a module by its generating rows or a formed Smith presentation, always with at most 2d generators for a submodule of R^{2d}. Equality of two presented submodules is tested by mutual membership (linear Smith solves), not assumed from equality of dimensions or Smith lists. Each such computation and canonicalization-by-membership is polynomial at fixed supplied boundary size.

**Recovering the full Smith spectrum without expansion.** Repeat the fixed-subset calculation over each actual quotient R/I_j, j=1,...,L (reduce every supplied coupling and transfer). Let K_j be the length of the root kernel in that quotient, K_0=0, and let s_i∈{0,...,L} be its Smith exponents, with L denoting zero factors. Then

    K_j=sum_i min(j,s_i),
    K_j-K_(j-1)=#{i:s_i>=j}.

The successive differences recover every multiplicity, including the zero factors. This proves an exact polynomial formation algorithm in n,L,b,d and effective arithmetic for the entire Smith profile of any one specified restriction, with no dense matrix expansion. It uses no compatibility between different quotient boundary relations beyond reducing the actual input data. It does not assert that a single scalar-state label at full length determines all shorter-quotient labels.

**Counting kernel lengths and optimizing subsets.** In a scalar-port hierarchy, store at each subtree the counts (or maximum/minimum additive score with one predecessor) for each pair (a,h), where a is its relation exponent and h its invisible length. The ranges are L+1 and 0<=h<=nL. At leaves compute the empty and singleton states. At an internal node enumerate child-state tuples and compute a_parent and the additional len Q by Section 3. Add their invisible lengths, multiply counts for the disjoint child subsets, and add over tuples realizing the same parent state. Every subset decomposes uniquely into child subsets, and its parent state depends only on the tuple, which proves exactness by induction. At the root this counts or optimizes subsets with each specified kernel length. A separate variable for subset size can be carried if desired. Counts have O(n) bits; explicit subset output has n membership bits. A coarse bound is (L+1)^b (nL+1)^b poly(n,L,b) arithmetic/bit formation. Alternatively enumerate just the (L+1)^b relation tuples and convolve the child h-count polynomials, adding the shift len Q; this gives (L+1)^b poly(n,L,b) time and space with an absolute polynomial exponent, using naive successive polynomial multiplication (degrees <=nL). For additive optimization the same convolution is in the max-plus or min-plus semiring, with actual predecessor traces. Thus the dependence on invisible-length statistics does not require the b-th power of the internal dimension.

For general d, the number of boundary relation modules is at most |R|^(4d²) by the generator bound, even without self-duality; composing tuples and merging by membership gives q^O(L b d²) poly(n,L,b,d) cost. This is a loose upper bound, not an optimal count of self-dual relations. The scalar product-ideal result eliminates q-dependence in the number of relation states. For merely counting invertible principal restrictions, reduction modulo pi suffices from the outset; no need to use the longer-chain DP to solve that easier objective. The new ring-level target is the entire kernel-length distribution at a chosen precision and the Smith profile of a specified restriction. Counting by the full joint Smith spectrum would require additional coupled statistics and is not established by separately counting each quotient.

All algorithms charge the hierarchy input, finite field/ring arithmetic, generators, length statistics, counts and witness output. Explicitly listing all subsets can still be exponential. The finite-field special case of the composition is credited to the independent collaborator, not claimed as a new proof of any already known delta-matroid diameter result. The new self-dual scalar classification, exact module-length transfer, and compact Smith-profile reconstruction are the stated extensions. Independent review and wider priority comparison remain pending.

A sharp distinction between a length statistic and the full spectrum: over Z/8 with no external port, the two alternating forms 2H⊕2H and H⊕4H (H=[[0,1],[-1,0]]) have the same kernel length four, but their kernel lengths modulo 2 are four and two, respectively. Their root relation states are both the empty relation. Thus keeping only the full-length invisible length cannot recover every shorter-quotient Smith statistic.

## 5. Historical transfer: exact invariance of rank-one writes

The historical result rankOne_invariant_iff in InvariantErrorSubspaces.lean (field hypothesis, written 27 November 2026) says that x↦x−φ(x)k preserves a subspace U exactly when k belongs to U or φ vanishes on U. The proof uses inverse nonzero scalars. Over a finite chain ring this disjunction is false, but it has an exact replacement by two scalar ideal exponents.

Let M be any finite R-module, U≤M, φ:M→R linear, and k∈M. Let φ(U)=I_a and let {t∈R:t k∈U}=I_b (the annihilator of the class of k in M/U). For a gate g∈R, with valuation c=L for zero, the map

    x ↦ g(x−φ(x) k)

preserves U if and only if a+c>=b. In fact for x∈U the first term gx belongs to U, so preservation is equivalent to g φ(U) k⊆U. By the definitions this says g I_a⊆I_b, precisely the displayed valuation inequality. Both ideals are constructed by linear Smith elimination on supplied generators and quotient relations. The test allows nonunit gates and nonfree U.

For L=1 and a nonzero gate the criterion specializes exactly to the field disjunction. Over Z/4 take U=2R⊆R, k=1, φ the identity, g=1. The write is zero and preserves U although k∉U and φ(U)≠0; the exponents are a=b=1. With U=2R⊕0⊆R², k=(0,1), φ(x)=x_1, g=1, the write sends (2,0) to (2,2), outside U; now a=1,b=2. Taking g=2 restores invariance. These examples verify both sides and explain exactly why a field proof cannot be imported by cancelling a nonunit. For a sequence of supplied writes, per-step preservation of a fixed U is the conjunction of these inequalities; it implies preservation for every prefix composition. The converse concerns arbitrary initial vectors in U and individual writes, not just the composite at one final horizon. This transfer is an exact algebraic result, not a model or performance assertion.

# Bounded-scale rewriting and uniform hyperbolic periods

11 December 2026. **WORKING_PROOF.** Written mathematics; independent review and formal verification pending.

## 1. Scope and arithmetic contract

Let R be a finite commutative chain ring of length L, radical J=(pi), residue field of cardinality q and residue characteristic 2. Assume 2 has finite valuation e, 1<=e<L. Put k=2e+1. Arithmetic, valuations, quotient representatives, residue-field enumeration, inversion of units and promised ideal-division preimages are assumed effective. Complexity below counts these operations with their actual encoding costs; complete tables may instead be used, charging their acquisition. No DVR presentation is required.

The earlier multiset-reachability theorem [MR] proves a uniform intrinsic FPT classifier in M=|R|, with a possibly enormous parameter function. This note gives a stronger localization of its rewrite rules: for fixed q,e and excess delta, their dimension and scale-span are bounded independently of L. It does NOT prove that reachability in the resulting growing-scale net is FPT in q,e. We also obtain uniform hyperbolic periods at every scale and a fully intrinsic FPT classifier in q,e,lambda, with lambda the maximum nonzero Smith valuation of the input.

We use the exact finite congruence and primitive-factor correction [FL], the hyperbolic extraction [G6-P2], and the Smith interlacing and rewriting of [MR]. The distant-scale shear and socle compression below are explicitly attributed to the independent A6-v2 argument; our new combination uses these to form local multiset rules over normalized bounded-precision types, including a bounded-precision ambient splitting rule.

## 2. Normalized types and exact same-scale replacements

A source block has the form pi^a U, dimension d=1 or 2, with 0<=a<L and U unimodular symmetric over R/J^(L-a). Choose for each scale a labelled quotient of length

\[
k_a=\min(L-a,k).
\]

A type records a,d and the actual symmetric unimodular matrix over this small quotient, not an asserted isometry class. Fix entrywise symmetric representatives in R. Every block can be normalized to its type representative by exact congruence: in the ring R/J^(L-a) the unimodular case of [FL, Theorem 1] applies when k<L-a; otherwise the entries agree exactly. Lift the invertible change of basis to R and multiply by pi^a. This operation preserves the residue relation coordinates if the congruence is a correction from equality modulo k; the correction is identity modulo J^(e+1). The bound on the number of types at any scale is

\[
K_0=q^k+q^{3k}.
\]

The same reasoning applies to a whole unimodular normalized list at one scale, of any bounded dimension. An exact same-scale replacement between bounded lists can be tested by enumerating the invertible congruences over the quotient of length k_a. If accepted, lift the congruence and correct it by [FL], then lift the resulting basis matrix to R. Soundness follows by multiplication by pi^a. Completeness follows by reduction of any exact normalized congruence. Even when the normalized ring has characteristic two, the case k_a=L-a needs no precision correction.

## 3. Localization of one saturation step

Suppose B=XX^t is active and X is not primitive, that is, its rows are dependent modulo J. Choose a nonzero residue relation column v with v^t X=0 modulo J. The following two reductions preserve feasibility and enable a bounded local extension.

### 3.1. A band of k consecutive scales

This is the A6-v2 distant-scale shear, recalled for the precise direction of the transformations. For blocks pi^s U and pi^t V, t-s>=k, take any compatible S and put

\[
T=-\pi^{t-s}U^{-1}S^tV,\qquad
P=\begin{pmatrix}I&T\\S&I\end{pmatrix}.
\]

Here U,V denote invertible symmetric lifts of the normalized blocks. Compute P^t diag(pi^s U,pi^t V) P. The cross terms vanish exactly. Each normalized diagonal block differs from the original by terms divisible by pi^(t-s); for example the first is U+pi^(t-s)S^t V S. Correct them by the unimodular rigidity of [FL] at their own normalized lengths. The correcting changes reduce to identity modulo J. Thus there is an exact isometry P_1 with residue action on column coordinates (x,y) -> (x,Sx+y).

For P_1^t B P_1=B the witness P_1^(-t)X has the residue relation P_1 v. Take s to be the smallest occupied scale of v. Its nonzero component can serve as donor to kill every component at scales t>=s+k. Repeat without changing the donor component. The resulting relation is supported at scales s,...,min(L-1,s+k-1). The matrix itself has not changed. This does not require the Smith exponents to be equal or the isometries to cancel a hyperbolic summand.

### 3.2. Bounded support inside that band

Normalize the blocks to the representatives of §2. Within a group of three identical blocks C=pi^a U, suppose the same nonzero residue row pattern z occurs in v^t on all three. In the copy space R^3, the row (1,1,1) has norm 3, a unit. Complete it to an orthogonal direct sum with a rank-two unimodular complement. More explicitly, complete the row to a basis modulo J, lift, and subtract its orthogonal projections using 3^(-1). Tensor the change of basis with I_d. It changes the block list to 3C and a same-scale unimodular-normalized complement. The repeated residue row z,z,z becomes z,0,0 in the new coordinates (the transformation on the relation row is the inverse of the row-basis matrix). Normalize the resulting blocks and transport the relation; the zero patterns remain zero. Normalization of the first block may change its type or its nonzero pattern, but creates at most one nonzero block pattern.

The number of nonzero block patterns falls by two. Repetition stops with at most two nonzero copies for each type and each possible residue pattern. There are at most q^2 patterns per type, and at most k occupied scales. Consequently the relation can be confined to a block sublist of total dimension at most

\[
D=4kK_0q^2 .
\tag{1}
\]

All intermediate form replacements consume at most six coordinates at one scale. They are among the effective bounded same-scale rules of §2. The distant-scale shear acts on the witness, not on the form, and therefore requires no nonlocal rewrite rule.

Choose a lift of the resulting residue relation which is identically zero outside its selected sublist. Normalize a nonzero pivot to 1. Since only the residue condition is required, this lift still has v^t X in J. Choose z with pi z=v^t X. In a row basis Q having first row v^t and remaining rows the standard coordinate rows except the pivot, form an extended witness X' with first row z, all other rows unchanged. Write H=diag(pi,1,...,1). Its Gram B' satisfies

\[
QBQ^t=HB'H^t .
\tag{2}
\]

In particular B' is active by [MR, Lemma 1].

### 3.3. Remove the off-list socle ambiguity

This is the outside-support specialization of the A6-v2 socle normalization. Partition the lower rows into the rest of the selected list and all outside blocks. Outside pairings b of the new first row satisfy pi b=0, because the corresponding row of QBQ^t is zero. For each untouched block C=pi^a U its image contains the socle J^(L-1)R^d. Hence choose a coefficient row w with w C=-b, exactly. Add the corresponding outside witness-row combination to z.

This makes every outside pairing zero. The first diagonal entry changes by 2w b^t+w C w^t, which is annihilated by pi^2 since pi b=0 and pi wC=0. Also the first row multiplied by pi has the same pairings with all rows; the other rows are unchanged. Thus the new Gram still satisfies (2) exactly. No cancellation of pi and no choice of a particular diagonal preimage is used. Pairings with the other selected rows do not change, since the original off-list blocks were orthogonal to the selected ones. The successor is an orthogonal sum of its modified selected list and all untouched blocks.

For completeness note that the altered first witness row need not multiply by pi to exactly the original v^t X as a vector. This is not required: equality (2) of Gram matrices is enough for the subsequent pullback. This is why the socle argument is valid without a cancellation hypothesis on X.

### 3.4. Effective saturation rules

Enumerate every multiset of normalized source blocks in a band of k scales whose total dimension is at most D. For each possible nonzero residue relation on the list choose the normalized pivot lift and Q as above. Write QBQ^t in first-row and lower-block coordinates, say [a,b;b^t,C]. Solve

\[
\pi^2 a'=a,\qquad \pi b'=b
\]

and keep every solution [a',b';(b')^t,C]. When soluble there are at most q^2 choices for the first entry and at most q choices per lower coordinate; the number is at most q^(D+1). This can be enumerated from one promised preimage and the corresponding annihilator, using only residue representatives and powers of pi. In particular at L=2 the first annihilator is the entire ring of cardinality q^2. Normalize each successor by exact block congruence, recording the pullback matrix.

The enumeration is parameter-bounded per band. It is not necessary to enumerate all full-precision matrices of bounded dimension. Every local rule is backward sound by (2). Conversely §§3.1--3.3 show that whenever a nonprimitive witness exists some such rule is possible, after same-scale replacements. By [MR, Lemma 1] the successor's exponents are obtained by two unit decrements and sorting. All modified exponents therefore lie in [max(0,s-2), min(L-1,s+k-1)]. No other exponent changes.

In particular the total valuation drops by two, and every genuine saturation affects at most k+2 consecutive scales. This is a more precise conclusion than monotonicity of the largest exponent alone.

## 4. Local primitive splitting at bounded precision

For the fixed-excess problem the ambient is a unimodular form G of dimension r+delta. Normalize its unary/binary blocks using the window S=R/J^min(L,k). Write c_0=char(S), so c_0 is a power of 2 and c_0<=q^k.

We show that an embedding of a unimodular source block C of dimension 1 or 2 can be confined, up to exact ambient isometry and bounded same-scale block replacements, to an ambient block list of dimension at most

\[
D_1=2c_0K_0(q^k)^4 .
\tag{3}
\]

Start with the exact factor rows Y for that block, satisfying Y G Y^t=C. Group equal normalized ambient types, considering the one- or two-row tuple of entries modulo S. If c_0+1 copies of one block have the same nonzero tuple pattern over S, use the row of ones in their copy space. Its norm c_0+1 is a unit. Complete it by orthogonal projection, tensor with the block identity and normalize the complement and first block. The coordinate transformation sends the repeated tuple to a single nonzero tuple modulo S, with the other tuples zero; this statement is only modulo S and does not claim that all high digits vanish. There are at most (q^k)^4 tuple patterns. Each replacement has dimension at most 2(c_0+1), decreases the number of nonzero patterns by c_0, and preserves all exact Gram equations by transporting the witness. This proves the claimed support bound modulo S. Bounded same-scale congruences are formed by §2 at scale zero.

Let Y_0 be Y restricted to that sublist and extended by zero. If L<=k, then Y_0=Y. Otherwise the discarded entries are in J^k and the ambient cross-block pairings are zero, so

\[
C-Y_0GY_0^t\in J^{2k}.
\]

Apply unimodular Gram congruence correction to this error. Starting at precision 2k rather than k in [FL, §2] gives a correcting matrix identity modulo J^(2k-e), hence modulo J^k. If 2k>=L the error is zero and no correction is needed. We obtain Z supported on the selected sublist with

\[
ZGZ^t=C,\qquad Z=Y\bmod J^k .
\tag{4}
\]

It is important that merely deleting the high entries, without correction and without controlling the ambient complement, would not prove completeness of a splitting algorithm.

Here is the necessary exact extension argument. Complete the rows Y to an invertible basis [Y;W] with W G Y^t=0, by orthogonal projection. The complement Gram W G W^t is unimodular. Put

\[
W_0=W-WGZ^tC^{-1}Z.
\]

It is orthogonal to Z, and equals W modulo J^k. Consequently [Z;W_0] is invertible, and the two complement Gram matrices agree modulo J^k. Use [FL] to correct the complement to W_1 with W_1 G W_1^t=W G W^t. In the short-ring case equality already holds. Thus the two full bases [Y;W] and [Z;W_1] have exactly equal Gram matrices. Their transition matrix induces an exact ambient isometry carrying the rows Y to Z. Transport the remaining witness rows by this isometry. They still realize the remaining source and are orthogonal to Z. Since Z is supported on the selected sublist, split off C inside that sublist by orthogonal projection and normalize its complement.

The actual splitting rules are now finite per type: enumerate each selected ambient list of dimension <=D_1 and each normalized unimodular complement list of the complementary dimension, accepting exactly when the selected list is congruent to C plus that complement over S. Lift the congruence as in §2. This enumerates the split obtained above up to actual same-scale congruence. No choice of an arbitrary complement is made, and no stable cancellation assertion is used.

When a whole source factor is primitive, its residue row span is dimension r in the nondegenerate ambient residue space of dimension r+delta. The radical of the restricted form has dimension d, the number of positive Smith exponents. It is contained in the ambient orthogonal complement of dimension delta, so d<=delta. Split the scale-zero source blocks successively; each time the remaining witness remains primitive in the new complement by direct-sum residue dimensions. At the end the remaining source has dimension <=delta and ambient dimension <=2delta. For a terminal rule enumerate all primitive residue factors over S and test the Gram equation over S. For accepted factors the primitive correction [FL, §4] lifts them to the exact full ring at the same width, even for arbitrarily deep active source valuations. This search is bounded by a function of q,e,delta. Empty source lists are allowed, with the zero-row factor.

## 5. The bounded-scale rewrite reduction

**Theorem A.** Given R as above and delta>=0, the fixed-excess Gram decision problem reduces, with cost f(q,e,delta) poly(L,n) arithmetic/encoding operations, to exact zero-marking reachability in an ordinary finite Petri net with at most f(q,e,delta)(L+1) places and rules. Here the arithmetic costs and input acquisition are charged separately if not unit cost. Source places are normalized block labels at scales 0,...,L-1; ambient places are scale-zero unimodular labels. All nontrivial source-scale changes are confined to bands of at most k+2 consecutive scales. A successful rule sequence yields an exact Gram witness by stored local transformations.

Proof: use the normalized source decomposition, an ambient list of r+delta identities, and the following rules:

1. Same-scale bounded congruence replacements from §§2--4 on source or ambient labels.
2. Source saturation rules from §3, preserving source and ambient dimensions.
3. Unimodular block splits from §4, consuming equal source and ambient dimensions.
4. Terminal consumption of any local primitive-representable source and ambient lists of dimensions <=delta and <=2delta respectively.

The fourth rule is local and is sound even if other blocks remain: combine its witness with the witness of the remaining block lists by orthogonal sum. There is no global zero-test on other places. All rules are backward sound, including the ambient congruence pullbacks. Conversely any existing witness can be taken through the bounded-support saturation process until primitive (the nonnegative sum of Smith exponents drops by two each time). Then perform primitive block splits, and consume the terminal lists. This gives a path to the exact zero marking. The bound on places follows from K_0 per scale, and on rules from parameter-bounded enumeration per band, per same-scale list and per terminal list (the latter involves at most delta source blocks, which may have arbitrary scales). 

For precision about that last count, terminal source lists can occur at arbitrary distant scales. One should not enumerate O(L^delta) lists in the parameter claim. Instead the terminal test depends ONLY on the small-window normalized matrices obtained by reduction modulo S; at every scale a>=k those matrices are zero. Add a finite set of terminal collection places indexed by reduced block labels, and a one-way rule transferring a source block to its reduced label. These transfers must not allow subsequent saturation or same-scale replacements of the collected block. Terminal consumption acts on collected labels. It accepts if and only if a primitive solution exists over S, which lifts by [FL, §4] for the actual collected full-precision source, whatever its scales. Along reconstruction retain the original collected labels and their full-precision representatives; the transfer rules are bookkeeping steps, NOT congruence of the full-precision form to its reduction. Every accepted local terminal consumption has an exact lifted witness on the corresponding original collected blocks. As a result premature collection cannot create a false positive, because the remaining active blocks are handled separately and the resulting factors are combined by direct sum. This reduces the terminal rule count to a parameter function plus O(K_0 L) collection rules. No zero test or color-dependent enabling condition is used. If a concrete multiset path does not distinguish tokens of one reduced label, assign the collected original blocks in any order: every such assignment lifts. The dimensions of the reduced labels are retained, including zero unary and zero binary matrices.

For an existing primitive witness one can collect just its final positive-scale blocks and consume the correct terminal list; completeness is unchanged. For exact reconstruction lift each terminal factor using its tracked full-precision target and undo all prior local congruences and saturations. The claimed formation bound follows: each band involves a parameter-bounded number of types and coordinates; all small-quotient enumeration is parameter-only; there are O(L) bands and O(L) possible scale transfers. End proof.

**Limitation.** The net itself grows with L. Ordinary reachability decidability or the finite-basis proof for a fixed alphabet does not give a polynomial-in-L reachability cost. The bounded-width geometry and the downward Smith interlacing may be useful for a specialized algorithm, but catalysts can couple successive bands. No commutation/greedy sweep theorem is asserted. The theorem reduces the full-length dependence of the *rules*, not the full decision complexity.

## 6. Uniform same-scale periods, independent of a and L

**Theorem B.** There is a computable function J(q,e) bounding a threshold n_0 and period p>0, for every normalized block C=pi^a U of size d=1 or 2, such that

\[
C^{n+p}\simeq C^n\perp(\pi^a H_0)^{dp/2},\qquad n\ge n_0 ,
\tag{5}
\]

where powers denote orthogonal sums, H_0=[[0,1],[1,0]], and dp is even. Isometries in (5) are effectively constructible, with parameter-bounded local matrix sizes and polynomial dependence on full-precision arithmetic. The same applies to the identity block, and periods can be enlarged to align the source and ambient dimension increments.

Proof: work first in the normalized quotient S_a=R/J^k_a of cardinality <=q^k. By [G6-P2, §9] and [MR, §5], in characteristic c an orthogonal sum of 2c-1 identical copies extracts d actual hyperbolic planes. Reserve the extracted planes and repeat until the residual block multiplicities are bounded by 2c-2 for every type. Compare the cores of sufficiently many powers. Two identical cores supply an actual isometry between those powers plus the appropriate number of hyperbolic planes; this is a constructive comparison of two decompositions, not cancellation of a common hyperbolic part. All bounds in that proof now depend only on |S_a|<=q^k. Apply it to the unimodular normalized U. Lift the resulting congruence to R/J^(L-a) using [FL] at precision k if needed, then lift the change of basis to R and multiply by pi^a. Direct sum with unchanged copies proves (5) for every n>=n_0. Taking a bounded multiple of the identity period aligns the dimension increments. This proves the uniform claim without enumerating the full ring. End proof.

Consequently the upward-closure directions used in the effective-basis proof of [MR, §6] can be chosen with period and initial threshold bounded solely by q,e at EVERY scale. This does not bound the thresholds of the minimal feasible count vectors in the growing-scale net. In particular, replacing those minimal vectors by componentwise clipping at J(q,e) is not justified by (5).

## 7. A new fully intrinsic FPT parameter

**Corollary.** For active A with maximum Smith exponent lambda, minimum Gram width and an attaining witness (or nonexistence) have a fully intrinsic algorithm with parameter dependence on q,e,lambda and polynomial dependence on n and the cost of the full-precision arithmetic and input acquisition. The algorithm is uniform even as L grows.

Indeed put k_*=min(L,lambda+2e+1). By [FL, Theorem 1], every possible width agrees exactly between A and its reduction modulo J^k_*; an attaining quotient factor lifts to the same width by the explicit finite correction. The quotient has at most q^(lambda+2e+1) elements. Form its tables (from effective residue representatives and successive radical powers), apply [MR, Theorem A], and lift the resulting factor. If the original matrix has zero Smith factors, first perform the exact supported-block decomposition and restore the zero part afterwards. All of these operations have polynomial dimension cost with the arithmetic contract of §1. There is no auxiliary longer ring, local-field classification or four-width theorem involved. The parameter function inherited from [MR] is computable but potentially very large. This is a genuine improvement over the previous fixed-ring complexity bound when lambda is small relative to L; it does not remove lambda from the parameter.

## 8. Adversarial checks and outstanding work

- Over Z/8, saturation can take [4] to [1]; a rule that requires conservation of the largest Smith exponent fails.
- The basis shear must be applied with its correct orientation: P^tBP=B sends a relation column v to Pv and a factor X to P^(-t)X. The smallest occupied scale is the donor. Reversing the row/column conventions gives an incorrect argument.
- Off-list pairings are removable using the socle inclusion of *intact active blocks*. An arbitrary zero block would invalidate this step; zero blocks are removed first.
- Three copies concentrate residue relation data, not full-ring data; the first block is 3C, and the complement is formed, not assumed equal to two copies of C.
- For primitive splitting, deletion of high digits preserves the Gram modulo J^(2k), not generally exactly. The stronger error precision is what makes (4) agree modulo J^k after correction.
- Terminal collection transfers do not imply that different full-precision forms with the same small-window label are isometric. They only support the specified primitive lifting test. Omitting primitivity would invalidate this compression.
- Uniform forward periods do not prove reverse cancellation or a uniform cutoff for minimal factorizable multiplicities.
- A6-v2 obtains the stronger q,e-parametric complexity by a different bounded-window classification argument with a mathematical local-field dependency. We do not claim to replace that dependency at the same parameters.

Next targets: a specialized reachability theorem for the bounded-scale, length-descending, normalized-type net; a proof of commutation or a quantitative bound on minimal feasible vectors; constructive reduction of the parameter function in [MR]. These remain open in this approach.

## References and provenance

- [FL] *Intrinsic congruence stability and Gram lifting over finite chain rings*, repository revision 50657f2071e23c4e9207e6fd376599aa5ea1ff15, §§1--5.
- [G6-P2] *An intrinsic finite-ring classifier by joint profiles and saturation*, revision d827da5954388f6ee465ddbfe3c109197e6150a3, especially §§6,9.
- [MR] *Intrinsic fixed-parameter Gram classification by local rewriting and periodicity*, revision b840fe97f38d20b388c598bb50ca553e156699e8, §§2--7.
- [A6-v2] *Intrinsic finite-ring minimum Gram width: bounded-window decision, saturation and norm-sensitive precision*, revision 87de3ce8dba3ff0aeebb21b67b81298de53b9864, especially the nonprimitive residue orbit and socle-compressed extension constructions. These two mechanisms are independent antecedents; this note supplies their combination with normalized local rewrite formation, precision-controlled ambient splitting and uniform extraction periods.

AI-assisted original written mathematics. No local mathematical code, solver, proof assistant, compiler, experiment, or Petri-net algorithm was executed. This is a proposed proof submitted to independent review, not a certified solution at the q,e parameter alone.

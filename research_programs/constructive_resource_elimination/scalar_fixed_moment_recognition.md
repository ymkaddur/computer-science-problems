# Scalar fixed-moment universality: a complete sorting-time recognition and formation law

9 December 2026.
Maturity: WORKING_PROOF. Independent review, formal verification and complete priority assessment pending.

This is a structural specialization of *Exact simultaneous convex-loss minimization at prescribed vector moments*. It retains its original fixed moment contract and strengthens its polynomial LP formation to sorting time and linear sparse output for one scalar constraint. It does not concern maximization of a posterior reader or a dynamic realization.

## 1. Exact classification

Take rational vectors \(\nu,\omega\in\mathbb Q^N\) with \(\nu\ge0,\ \sum_i\nu_i=1,\ 0\le\omega\le\nu\), and a rational feature vector \(f\) with \(f^\top\nu=f^\top\omega=0\). Delete zero-prior coordinates and restore them as zeros in every output. Write \(a=\nu-\omega,\ b=\omega,\ h_i=b_i/\nu_i\), and define \(K=\{z\ge0:f^\top z=0\}\). A finite experiment is a list of labels \((z_l,h_l)\) with \(z_l\in K,\ h_l\in[0,1]\), and the exact moment equations \(\sum_l z_l=\nu,\ \sum_l h_lz_l=\omega\). Ask for a single experiment simultaneously minimizing every coordinate's expectation of every continuous convex function of its decoder.

Call coordinate \(i\) active when \(a_i b_i>0\). Let \(I_+,I_-\) be the active indices with strictly positive and strictly negative feature, respectively. Define the two aggregate tents
\[
 P(t)=\sum_{i\in I_+} f_i\min(t a_i,(1-t)b_i),\qquad
 Q(t)=\sum_{i\in I_-}(-f_i)\min(t a_i,(1-t)b_i)
 \quad(0\le t\le1).
\]
An empty sum is zero. Zero features are unconstrained and are optimally assigned their own deterministic mean \(h_i\).

**Theorem.** A universal minimizer exists exactly in the following disjoint cases:

1. One or both active sign sets are empty.
2. Both active sign sets have cardinality one.
3. Both active sign sets have cardinality at least two, and \(P=Q\) identically.
4. \(I_+=\{i_*\}\) and \(|I_-|\ge2\), and
\[
 \sum_{j\in I_-}|f_j|a_j\le f_{i_*}a_{i_*},
 \qquad
 \sum_{j\in I_-}|f_j|b_j\le f_{i_*}b_{i_*}.
\]
5. The sign-reversed version of case 4.

In case 3 the equality test is equivalent to exact equality of the two finite weighted lists after grouping identical decoder means:
\[
 \sum_{i\in I_+:\ h_i=s}|f_i|\nu_i
   =\sum_{j\in I_-:\ h_j=s}|f_j|\nu_j
 \quad\text{for every occurring }s.
\]
Thus every case is decidable in \(O(N\log(N+2))\) rational arithmetic/comparisons and \(O(N)\) records. A successful instance yields the exact unique merged vector decoder law with \(O(N)\) nonzero joint-mass entries and at most \(N+2\) distinct decoders; all labels can be listed sparsely in the same bound. All encodings and bit-time are polynomial in the actual rational input length. A failing instance yields one rational hinge threshold with incompatible coordinatewise optimal losses. No LP optimization, cycle or extreme-ray enumeration, or piecewise-linear oracle reconstruction is needed.

## 2. Capacity maxima and pointwise classification

The earlier fixed-moment three-point lemma applies directly. At each \(t\), put \(c_i(t)=\min(t a_i,(1-t)b_i)\) and
\[
 W_t=\{w:0\le w_i\le c_i(t),\ f^\top w=0\}.
\]
The individual hinge minimum at coordinate i is \((1-t)b_i-m_i(t)\) where \(m_i(t)=\max_{w\in W_t}w_i\). A universal law exists iff \(f^\top m(t)=0\) for all t. Necessity follows by aggregating labels to decoder values 0,t,1. Sufficiency follows because the resulting coordinate hinge curves are convex, and their vector slope jumps are nonnegative balanced labels preserving both original moments. These statements, including the endpoints, were proved in the parent manuscript.

For \(f_i>0\), use flux coordinate \(p_i=f_i c_i(t)\); for \(f_j<0\), \(q_j=|f_j|c_j(t)\). Their sums are P,Q. The maximum possible positive flux at coordinate i is \(\min(p_i,Q)\): upper bounds are obvious, and one can attain it by assigning just that much flux on the positive side and distributing it among the negative side up to their individual caps. The negative maximum is likewise \(\min(q_j,P)\). For zero features \(m_i=c_i\). Hence balance of all coordinate maxima is exactly
\[
 \sum_i\min(p_i,Q)=\sum_j\min(q_j,P).
\]
For \(0<t<1\), every active cap is strictly positive and every inactive cap vanishes. If either active sign set is empty, both displayed totals vanish, regardless of the other side. If P=Q, both totals equal P and every individual maximum equals its cap.

If \(P>Q>0\), every negative coordinate maximum attains its cap, so the right side is Q. When two or more positive caps are nonzero, the left side is strictly greater than Q: if every \(p_i\le Q\) it equals P; otherwise one term already equals Q and another is positive. When exactly one positive cap is nonzero it equals Q. The symmetric argument covers \(Q>P>0\). Thus at every interior t with two nonempty active sign sets, the only permitted strict imbalance is toward a side with exactly one active coordinate. This proves cases 1--3 and reduces case 4 to \(P(t)\ge Q(t)\) for every t (and case 5 symmetrically).

In case 4, \(P(t)=\min(t f_{i_*}a_{i_*},(1-t)f_{i_*}b_{i_*})\). The right derivative of Q at 0 is \(\sum_{j\in I_-}|f_j|a_j\); its left derivative at 1 is \(-\sum_{j\in I_-}|f_j|b_j\). Hence the two inequalities of case 4 are necessary. They are sufficient since each negative tent lies below both its left and right affine branches, so Q is bounded by the minimum of their two aggregate branch lines. This proves the claimed classification.

In case 3, a nonzero tent \(c_i\) changes slope at \(h_i\) by \(-\nu_i\). Thus the equality of grouped weighted masses is necessary. It is sufficient because \(P-Q\) then has no interior slope jumps, is affine on [0,1], and vanishes at both endpoints. Sorting the rational means and checking grouped sums establishes the equivalence without evaluating all N functions at all N thresholds.

## 3. Sparse formation and an explicit negative certificate

It is useful to give the output directly rather than store a dense vector at every breakpoint. For each coordinate the hinge function has the form
\[
 L_i(t)=(1-t)b_i-m_i(t).
\]
Extend it by \(b_i-t\nu_i\) for t<=0 and by zero for t>=1. Every row below is reconstructed from its masses at slope jumps; all masses are nonnegative, by the parent theorem and the explicit formulas.

In every case place each zero-feature coordinate's entire mass \(\nu_i\) at its own \(h_i\). Each inactive coordinate with nonzero feature has \(h_i=0\) or \(h_i=1\) and must place its mass at that endpoint. The remaining nonzero-feature active coordinates are handled as follows.

* Case 1: every active coordinate with nonzero feature has \(m_i=0\). Place \(a_i\) at zero and \(b_i\) at one.
* Case 2: write \(I_+=\{i\}\), \(I_-=\{j\}\), and \(A=\min(f_i a_i,|f_j|a_j)\), \(D=\min(f_i b_i,|f_j|b_j)\). Both are positive. The shared attainable flux is \(\min(P,Q)=\min(t A,(1-t)D)\). Put \(s=D/(A+D)\). On each of the two active coordinates k, assign mass \((A+D)/|f_k|\) at s, mass \(a_k-A/|f_k|\) at zero and mass \(b_k-D/|f_k|\) at one. These are precisely the slope jumps and preserve both moments.
* Case 3: every active coordinate places its entire mass at \(h_i\), since \(m_i=c_i\).
* Case 4: place every active negative coordinate j at its own mean \(h_j\) with its entire mass \(\nu_j\). On the exceptional positive row \(i_*\), put an additional mass \(|f_j|\nu_j/f_{i_*}\) at each such \(h_j\), combining equal means. Put the residual masses
\[
 a_{i_*}-\sum_{j\in I_-}|f_j|a_j/f_{i_*},\qquad
 b_{i_*}-\sum_{j\in I_-}|f_j|b_j/f_{i_*}
\]
at zero and one, respectively. Nonnegativity is exactly the two recognition inequalities. Each of these formulas is the slope-jump representation for \(m_{i_*}=Q/f_{i_*}\). Case 5 reverses signs.

Combine entries at the same decoder into a vector label and omit zero entries and empty labels. The formulas produce the actual joint vector law and its exact moments. Every interior vector is balanced: this is immediate from the grouped test in case 3, the matched pair in case 2, the exceptional-row allocation in cases 4--5, and the absence of nonzero-feature interior labels in case 1. Since the entire original zeroth and first moments are balanced, the two remaining endpoint vectors must be balanced individually: first subtract all interior first moments to get the vector at one, then subtract that and all interior mass from \(\nu\) to get the vector at zero. Thus the original constraints are all preserved, not just coordinate masses. Jensen on each coordinate verifies the deterministic rows; the full hinge formula from Section 2 verifies every row, including those with split mass. The common optimum is unique as a merged vector law by the parent theorem.

Every ordinary coordinate contributes at most two entries in these constructions, except for the one exceptional row in cases 4--5 which contributes at most one entry per opposite active coordinate plus two endpoint entries. Case 2 adds at most six entries total for its two active coordinates. Hence the total nonzero count is at most \(2N+2\), and the number of distinct decoders is at most \(N+2\). Sorting the output to combine equal decoders and checking the sparse vectors is within \(O(N\log(N+2))\) arithmetic/comparison operations. The two moments and balance can be checked by one sparse pass; optimality is certified by the above sign/count/group tests and the matching hinge identities.

On a failed grouped equality, sweep the sorted interior kink list for \(P-Q\), maintaining its current value and slope from the actual rational tent coefficients. Because the function is nonzero and vanishes at the endpoints, some interior kink has nonzero value. In cases 4--5, a failed endpoint-slope inequality gives a strict prohibited imbalance near the corresponding endpoint; take the midpoint of the first or last affine interval of the two tent sums, respectively. At the resulting threshold, scan once to compute every cap and its individual maximum by the formulas in Section 2. The exact nonzero balance residual \(f^\top m(t)\) certifies that the individual hinge minima cannot be attained together. A verifier may additionally construct a capped opposing allocation for any challenged coordinate by a linear greedy scan; no general LP is hidden. All arithmetic is rational. Sums of input products, quotients by nonzero feature coefficients, and comparisons of rational means have polynomial bit bounds (common denominators can be bounded by products of input denominators; their binary lengths, not their magnitudes, are charged). No numerical tolerance is used to classify ties.

## 4. A genuinely broader simultaneous consequence

Suppose the original equality matrix has columns on a finite collection of linearly independent one-dimensional directions, including possible zero columns. More precisely write every nonzero column as \(f_i v_{\ell(i)}\), where the \(v_\ell\) are independent and every \(f_i\ne0\). The balance equations for the prior, first moment and every label then split into independent scalar equations, one per direction. The admissible cone is the direct sum of the sign-balanced coordinate blocks and the free zero coordinates. For the FIXED moments, a universal coordinatewise convex minimizer exists iff the scalar theorem accepts every block. Necessity: the restriction of any original admissible label family to a block is admissible for that block's two actual moments; any competing family on that block extends to an original family by adjoining fixed endpoint experiments on all other blocks. Sufficiency: concatenate the separately formed block labels, then merge common decoders. This retains the entire original vector moments and all equality rows. Normalization to mass one within a block is unnecessary, since the argument scales homogeneously. Empty-mass blocks are discarded.

The independent-direction structure is recognizable by rational linear algebra: group columns proportional to a representative, retain their actual scalar coefficients, and test that the distinct representatives are linearly independent. This formation and the full matrix input are charged. After grouping, the scalar arithmetic bound sums to O(N log(N+2)); the output is sparse and of linear size in N. The theorem does not apply when the directions have a linear dependence (which can allow coupled balances across blocks). It is not a classification of arbitrary incidence matrices or general coupled constraints. This is the analogous independent-direction transfer for a DIFFERENT decoder-moment objective than the earlier scalar posterior transport problem.

## 5. Relation to established results and scientific limits

The essential input is the parent fixed-moment hinge-lifting theorem (the three-point and aggregate-envelope proposal, joint hinge and simplicial-interface theorem, moment representation, and earlier convex-reader support search; attribution in [the provenance record](../../PROVENANCE.md)). Convex order characterized by scalar call/hinge functions is classical; see Beiglböck and Juillet, *On a problem of optimal transport under marginal martingale constraints*, Annals of Probability 44 (2016), 42--106, §2.2, and Strassen's martingale theorem. Ordinary convex order or a martingale transport with specified marginal measures is not itself the present simultaneous coordinate optimization with a prescribed signed balance at each decoder. The new scoped deduction is the full five-case classification, sorting-time test, direct sparse reconstruction and exact independent-block transfer. Targeted searches for this formulation located related convex-order/weak transport mechanisms but no exact matching classification; a complete priority audit is outstanding.

This removes the aggregate LP entirely for the recognized scalar and independent-direction contracts. The stronger general fixed-moment result remains necessary for other cones, and scalar posterior-cost minimization or general polynomial coefficient risk may remain nonuniversal. No claim follows for arbitrary signed loss weights, multivariate decoders, unknown moments, or dynamical realization. The accepted law can be evaluated against any new convex coordinate payoff without reoptimizing, but actual payoff evaluation, rational encoding and requested dense output are separate costs. No measured research speedup, new Lean verification, external review, or independently resolved portfolio problem is asserted.

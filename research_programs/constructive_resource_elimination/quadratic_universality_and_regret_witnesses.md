# Explicit two-reader regret certificates and quadratic universality

Working proof, 9 December 2026.
Parent (original pre-editorial source revision): objective_free_posterior_cone_formation.md, SHA256 1F15909EC722E377991805E108DA6D2AE1EF1534DAB3329EE4CEA6DC456E7469.
Maturity: WORKING_PROOF. Independent review, kernel verification and priority assessment outstanding.

## Contract

Use the parent's reduced face \(K_\nu=\{z\in S:\ell_j(z)\ge0\}\), where all retained rational original rows are normalized by \(\ell_j(\nu)=1\), \(\nu\) is a relative interior probability vector, \(S=\operatorname{span} K_\nu\), and \(d=\dim S\). The original coordinate nonnegativity rows were included. An experiment is any finite list of joint vectors \(z^\ell\in K_\nu\) summing to \(\nu\). Nonzero labels have \(p_\ell=\mathbf1^\top z^\ell>0\) and posterior \(x^\ell=z^\ell/p_\ell\). All original marginal and conditional constraints remain exact. The objective \(H_g=\sum_\ell p_\ell(g(x^\ell))_+=\sum_\ell(g(z^\ell))_+\) is a hinge for a rational linear functional \(g\) on \(S\). Its expected-square counterpart is \(J_g=\sum_\ell p_\ell(g(x^\ell))^2\); explained variance subtracts the fixed \(g(\nu)^2\).

## Theorem 1: a fixed two-hinge witness with a positive regret floor

If \(K_\nu\) is nonsimplicial, one can form two rational scores \(g_1,g_2\), two rational binary comparator experiments and \(\rho>0\), using the parent's rational linear-algebra/scanning witness procedure and further polynomial-bit linear algebra only, such that EVERY admissible experiment falls short of at least one of the corresponding comparator objectives by at least \(\rho\). In particular no common experiment simultaneously optimizes these two convex readers. No optimal-value LP, vertex enumeration or proposed experiment is needed to form this witness.

Proof. From parent Section 4 obtain \(u,v\in[0,\nu]_{K_\nu}\), where this order interval means both the vector and its complement belong to \(K_\nu\). The vector \(u\) is on a primal extreme ray. There are retained rows \(q,q'\) with
\[
 q(u)=1,\qquad q'(u)=\kappa>0,\qquad q'(v)=0,\qquad q(v)=\eta>0 .
\]
These are the actual properties proved by the parent construction. From the active zero rows at \(u\), select \(d-1\) independent functionals \(\ell_1,\ldots,\ell_{d-1}\) annihilating \(u\); their rank is \(d-1\) by the extreme-ray certificate. Together with \(q\) they form a basis of \(S^*\). Define
\[
 g_1=q-\sum_{i=1}^{d-1}\ell_i,\qquad
 g_2=q-\kappa^{-1}q',\qquad
 g_2=\sum_{i=1}^{d-1} c_i\ell_i .
\]
The last expansion holds because \(g_2(u)=0\), so its coefficient along \(q\) vanishes. Put \(C=\max(1,c_1,\ldots,c_{d-1})\), \(\rho=\eta/(C+1)\).

For every \(z\) in the order interval, \(g_1(z)\le1\), with equality only at \(u\): the slack is exactly
\[
 1-g_1(z)=(1-q(z))+\sum_i\ell_i(z),
\]
and its vanishing uniquely specifies the basis coordinates of \(u\). In particular \(H_{g_1}\le1\) for every experiment by summing the labels with positive \(g_1(z^\ell)\); the binary comparator \(u,\nu-u\) attains 1 since \(g_1(u)=1\) and \(g_1(\nu-u)=-(d-1)\le0\). The other binary comparator \(v,\nu-v\) has \(H_{g_2}\ge\eta\).

For an arbitrary experiment, form aggregate vectors \(a,b\) of labels with positive \(g_1,g_2\), respectively, and \(w\) from the intersection of those label sets. All four joint cells \(w,a-w,b-w,\nu-a-b+w\) belong to \(K_\nu\). Thus \(q(b)\le1-q(a)+q(w)\) and \(q'(b)\ge q'(w)\). Substituting \(g_2\) and using \(0\le \ell_i(w)\le\ell_i(a)\) gives
\[
 H_{g_2}=g_2(b)
 \le1-q(a)+g_2(w)
 \le 1-q(a)+C\sum_i\ell_i(a)
 \le C(1-H_{g_1}).
\]
Consequently if \(1-H_{g_1}\ge\rho\), the first comparator improves its objective by at least \(\rho\); otherwise \(H_{g_2}<C\rho\), so the second comparator improves by at least \(\eta-C\rho=\rho\). This proves the claimed uniform floor and supplies a direct algorithm to choose the improving comparator after evaluating a given experiment. It does not merely prove absence of a common binary garbling.

All quantities are rational with polynomial bit lengths: the parent witness has that property, a basis is selected by rank tests, and its coefficient expansion is a rational linear solve. Extend each \(g\) to ambient source coordinates using its expression as a combination of original rows. If bounded score magnitudes are required, divide both scores by one positive rational \(D\ge \max(1,\|g_1\|_\infty,\|g_2\|_\infty)\) in this ambient representation; the regret floor is then \(\rho/D\). Thus the theorem also rejects sufficiently accurate universal optimization in a normalized reader family. No input-independent lower bound on \(\rho/D\) is asserted.

Verification needs only the supplied vectors \(u,v\), their membership and complements, row evaluations, the active-basis rank, the exact expansion of \(g_2\), and the arithmetic defining \(C,\rho\). The inequality above is a reusable symbolic proof, not another LP to run for each candidate. Input labels and their reader-evaluation costs must be charged when checking an actual experiment.

## Theorem 2: quadratic readers already characterize objective-free universality

The following stronger equivalence holds:
\[
 K_\nu\text{ is simplicial}
 \quad\Longleftrightarrow\quad
 \exists\text{ one admissible experiment simultaneously maximizing }J_g
 \text{ for every rational linear }g.
\]
The same conclusion holds for maximizing the corresponding explained variances, since the subtracted means are fixed. Moreover, on a nonsimplicial face, for EVERY supplied rational experiment a strictly improving rational squared reader and an explicit alternative rational experiment can be formed by linear algebra and original inequality scans alone, without even the parent's exposed-row construction. This witness depends on the supplied experiment; unlike Theorem 1 it is not asserted to be a fixed pair of scores independent of that experiment.

Proof. If the face is simplicial, the parent's canonical experiment dominates every admissible experiment by garbling. Conditional Jensen for the square proves the implication. Conversely consider any supplied experiment, ignoring zero masses.

Case A: its normalized posteriors do not span \(S\). Choose a rational nonzero linear functional \(g\) annihilating their span; hence \(g(\nu)=0\). Choose \(s\in S\) with \(g(s)\ne0\), and put \(h=s-(\mathbf1^\top s)\nu\). Then \(g(h)\ne0\) and \(\mathbf1^\top h=0\). Using the strictly positive retained rows at \(\nu\), form a rational
\[
 \tau=\frac1{2(1+\max_j|\ell_j(h)|)}.
\]
Both \(x_\pm=\nu\pm\tau h\) are normalized feasible posteriors. The two labels \(x_+/2,x_-/2\) constitute an admissible experiment with the same prior and \(J_g=\tau^2g(h)^2>0\); the proposed experiment has \(J_g=0\). No extreme-point construction is required.

Case B: the posteriors span \(S\). Select \(d\) independent normalized posteriors \(x_1,\ldots,x_d\) from its labels, retaining their positive masses \(p_i\). Let \(g_1,\ldots,g_d\) be the inverse coordinate basis, so \(g_i(x_j)=\delta_{ij}\), and \(\sum_i g_i=\mathbf1^\top|_S\). The simplicial cone generated by these posteriors is contained in \(K_\nu\).

For each i, ask whether some retained original row vanishes on every \(x_j\) with \(j\ne i\). Such a row, being nonzero, is necessarily a strictly positive multiple of \(g_i\): the basis evaluations are nonnegative and not all zero. If such rows exist for every i, every vector in \(K_\nu\) has all nonnegative \(g_i\) coordinates and thus belongs to the cone generated by the \(x_j\); this contradicts nonsimpliciality. Hence at least one index i lacks such a row. This is decided by scanning the nonnegative row/basis evaluation matrix, not by solving a dual feasibility problem. In particular \(d\ge2\) in this branch.

Set \(\bar x=\sum_{j\ne i}x_j/(d-1)\). Every retained row is strictly positive on \(\bar x\), by the missing-row property. Choose a positive rational \(\gamma\le1\) sufficiently small that
\[
 r=(1+\gamma)\bar x-\gamma x_i
\]
still lies in \(K_\nu\). Explicitly take \(\gamma=\min(1,\frac12\min_{\ell_j(x_i)>\ell_j(\bar x)} \ell_j(\bar x)/(\ell_j(x_i)-\ell_j(\bar x)))\), taking the inner minimum as +infinity if its index set is empty. The vector \(r\) is normalized. Its coordinates in the selected basis are \(b_i=-\gamma\) and \(b_j=(1+\gamma)/(d-1)>0\) for \(j\ne i\). Set \(\epsilon=\frac12\min_{j\ne i} p_j/b_j>0\). Reduce each selected label mass from \(p_j\) to \(p_j-\epsilon b_j\) (the mass at i increases), and add the new label \(\epsilon r\). Other labels are unchanged. The new label masses remain positive, total mass is unchanged, and the original source marginal is preserved by \(r=\sum b_j x_j\). Every label still belongs to \(K_\nu\).

For the rational squared reader \(g_i\), the change of objective is exactly
\[
 J_{g_i}(\text{new})-J_{g_i}(\text{old})
 =\epsilon\left[g_i(r)^2-\sum_j b_jg_i(x_j)^2\right]
 =\epsilon(\gamma^2+\gamma)>0.
\]
The corresponding explained variance has the identical gain. This is an actual improving experiment with at most one more label than the proposed one, not a local derivative argument or a generic nonattainment claim. Normalizing the score by a positive upper bound on the magnitude of its ambient coefficients preserves strict improvement, scaling it by the square of that factor's reciprocal.

The proof also works for real experiments and real linear functionals, since the same finite linear algebra applies. To justify the statement with *rational* readers against arbitrary real experiments, a real score giving strict improvement can be approximated by a rational ambient coefficient vector: for the two fixed finite experiments, the objective difference is a continuous quadratic function of that vector, and remains positive in a sufficiently small neighborhood. Rational formation/bit claims refer only to explicitly encoded rational candidates. Thus no admissible experiment of any real description can be universal even for rational squared scores.

More generally, replace the square by any fixed strictly convex finite scalar function \(\phi\) on \(\mathbb R\). Case A uses strict Jensen on the two different values \(g(x_\pm)\) with mean zero. Case B gives gain
\[
 \epsilon\big[\phi(-\gamma)+\gamma\phi(1)-(1+\gamma)\phi(0)\big]>0,
\]
because 0 is a strict convex combination of \(-\gamma\) and 1. This covers any such strictly convex function with freely varying scores. Evaluation/encoding of a nonrational \(\phi\) is a separate resource; the rational square statement requires none of those extra assumptions.

### Complexity and relation to earlier results

Given an explicit rational experiment with k labels, normalizing its posteriors and testing span cost polynomial arithmetic/bit time in its actual description and input rows. In Case B, form one independent subset, scan the original row/basis evaluations and form one rational perturbation from finite minima of rational numbers. Every division is by a certified nonzero quantity, with polynomial bit heights by rational matrix minor bounds; no loop depends on numerical precision or on the number of primal rays. Case A also uses just exact linear solves and rational comparisons. Output size is at most k+1 labels, or two in Case A. Verifying the gain uses the exhibited basis, coefficients, feasibility and the one exact positive difference. The theorem does not show that an individual squared objective is always efficiently optimizable: it provides an improving counterexample to proposed universal optimality, not a general pricing oracle or a bounded iterative optimization algorithm.

Consequences: a Loewner-greatest attainable posterior second-moment matrix exists exactly on the simplicial faces, since Loewner domination is equivalent to simultaneous maximization of all rank-one quadratic tests. The canonical experiment also supplies all higher convex readers there. Conversely, testing or preserving an optimal covariance for one fixed score or a fixed finite collection of scores cannot be replaced by this objective-free theorem without checking its hypotheses. The fixed-score universality algorithm and scalar transport remain necessary where their narrower contracts apply. These are coherent implications of one structural result, not separate independent open-problem resolutions.

## Scientific status

The underlying simplex/compatibility framework is established in the cited parent sources; the proofs here give explicit original-coordinate regret and quadratic improvement mechanisms. The two-hinge certificate strengthens the parent's incompatibility witness, which previously required a separate separation LP to form a score violating a particular candidate. The quadratic statement uses only linear coordinates of the candidate and is independent of that separation step. Full priority comparison for Loewner-greatest posterior laws and these algorithmic witnesses is outstanding. Review should check the order-interval aggregation, active-basis slack bound, missing-row criterion, exact perturbation and rational-versus-real qualification. No empirical throughput, formal verification or new independent resolution count is claimed.

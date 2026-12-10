# Davis bounded four-pass reviews: 20 of 189

## Scope

Four further Davis dossiers were read at complete proof-body level. Each review separates:

1. the exact statement and source body;
2. the load-bearing proof dependencies;
3. the transferable mathematical interface; and
4. the falsifier, priority and certification boundary.

No verifier, SAT solver, Lean development, permanent sampler or scientific script was executed.

## D107 — Higashitani--Kummer--Michałek Ehrhart conjecture

### Exact status

Both clauses of the conjecture are refuted by the complete multipartite pair

\[
 K_{2,2,2,2,2,2}
 \quad\text{and}\quad
 K_{2,2,2,2,2,1}.
\]

The repository note explicitly corrects priority: Aran S. Ziegler's 8 October 2026 Zenodo record had already published the same graph as a counterexample to the root-line assertion. The later repository derivation is not the first resolution.

### Dependency chain

1. An exact lattice-membership lemma characterizes points of every dilate of the symmetric edge polytope using total positive mass and per-part absolute mass. Sufficiency uses Hall deficiency and path routing through another part.
2. Exact local generating functions give lattice-point counts and hence Ehrhart values by interpolation.
3. A linear change of variables converts the canonical line \(\Re z=-1/2\) into real-rootedness of explicit real polynomials.
4. Rational interval transforms plus Descartes' rule prove that one transformed polynomial has four nonreal roots.
5. Independently, the exact Wronskian value

   \[
   (f'g-fg')(3/2)<0
   \]

   violates a necessary condition for weak interlacing.

### Transfer and boundary

The two clauses have independent certificates: root-location failure does not substitute for the interlacing obstruction. Priority for the root-line disproof belongs to the earlier source; the later exact counting and Wronskian derivation remain useful reproducibility evidence. The two clauses are not counted as two separate conjectures.

## D122 — lower oriented general position NP-hardness

### Exact theorem

Deciding whether a graph admits an orientation of directed general-position number two is NP-complete, even for planar bipartite graphs with exactly two leaves and every other vertex of degree three.

### Structural equivalence

On every graph with at least two leaves,

\[
\boxed{
 \text{orientation with general-position number }2
 \iff
 \text{Hamilton path}.
}
\tag{1}
\]

The leaves are extreme in every orientation. If the general-position number is two, the two extreme vertices must be a source and sink and every other vertex lies on a shortest path between them. Equal source distances would form a general-position triple, so each distance level contains at most one vertex; a shortest source--sink path is therefore Hamiltonian.

Conversely, orient a Hamilton path forward and every chord toward the smaller path index. Every arc advances by at most one, so the Hamilton path remains a geodesic containing every triple.

The source proves more: the orientation determines the ordered Hamilton path uniquely, and every chord must point backward. Thus the reduction is an exact structural bijection, not merely a many-one gadget.

### Complexity and boundary

The NP-hardness is an identity reduction from Hamiltonian Path on the cited planar bipartite degree-restricted class. Membership in NP follows from all-pairs directed distances and geodesic equalities on triples.

The equivalence requires at least two leaves. It must not be transferred to arbitrary oriented graphs without the extreme-vertex hypothesis.

## D138 — Oravcová--Soták distance-graph classification

### Exact theorem and trust graph

The document proves a complete classification for five through eight distances **relative to** four near-tight loneliness-spectrum classifications R5--R8. The implication from those four classifications to the distance-graph theorem, together with the explicit coloring certificates, is reported as Lean-formalized and kernel-replayed. The four spectrum hypotheses remain explicit and are not proved by that closure.

The trust graph is therefore

\[
 R5\land R6\land R7\land R8
 \Longrightarrow
 \text{Theorem A and the stated Oravcov\'a--Sot\'ak cases}.
\tag{2}
\]

Kernel verification of (2) does not by itself certify the antecedent.

### Dependency chain

1. A lonely time with \(L(D)\ge1/k\) yields a periodic \(k\)-coloring, so every maximally chromatic set is near-tight.
2. R5--R8 reduce the universe to listed sporadic sets and parameterized families.
3. Explicit periodic words settle sporadic colorability.
4. Loop lengths form an additive semigroup, allowing all sufficiently large extra distances to be covered rather than only a finite list of periods.
5. A base-change lemma transports periodic colorings across a two-parameter lattice quotient.
6. Finite certificates handle the remaining bounded cases.

### Boundary

The theorem is a complete **conditional** deduction with machine-checked finite certificates, not an unconditional classification unless R5--R8 are independently accepted. The large brute-force scans are strong finite evidence but do not replace the four unbounded spectrum theorems.

## D143 — Perron roots of permanental compounds

### Exact candidate theorem

The dossier gives a complete candidate FPRAS for

\[
 \rho(P_k(A))
\]

for every nonnegative rational matrix \(A\), every degree \(k\), reducible inputs and zero diagonal included. A zero root is detected exactly. The compound matrix is never materialized.

### Load-bearing chain

1. A multiaffine stable transfer operator has \(P_k(A)\) as its degree-\(k\) block.
2. A stable homogeneous partition polynomial and Gurvits' coefficient-capacity theorem give

   \[
   \frac{n!}{n^n}\Lambda^t
   \le\sum_j\operatorname{tr}(P_j(A)^t)
   \le2^n\Lambda^t.
   \]

3. Stable path-sum polynomials and Newton inequalities give log-concavity of the compound Perron roots.
4. A scalar tilt isolates one degree exactly.
5. One cyclic layered nonnegative matrix has permanent equal to the full tilted trace sum.
6. A maximum-weight assignment detects whether \(\rho(P_k(A))\) is zero by finding the maximum supported directed-cycle packing.
7. Explicit bit bounds, a multiplicative rational grid, constant-relative permanent approximations and rational root bisection give the required total error and running time.

F5 found no internal contradiction in this chain. The accompanying finite script does not implement JSV and cannot certify the unbounded theorem.

### Transfer and boundary

The reusable component is the log-concave spectral-isolation theorem published separately. The claimed result is randomized approximation, not exact computation, not a practical-speed claim, and not a solution of Minc's characteristic-polynomial question. The proof is unrefereed and its literature-priority audit remains open; F5 therefore records it as a complete candidate proof pending external review, not a certified resolution.

## Coverage

Together with the previous sixteen dossiers, bounded four-pass coverage is now

\[
\boxed{20/189}.
\]

The remaining \(169\) dossiers lack this F5/inherited marker. This denominator measures documentary audit coverage, not independently certified theorem resolutions.

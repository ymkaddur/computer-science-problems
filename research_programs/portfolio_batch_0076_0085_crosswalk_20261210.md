# Source and equivalence crosswalk for CSP-0076 through CSP-0085

## Scope

This is a noncanonical source-intelligence audit of the ten most recent problem records in the current 85-card integration roster. It does not copy or edit the canonical cards, change the registry, or certify an external result.

| Card | Exact open contract | Strongest relevant evidence at this cut | Non-equivalence that must be preserved | New F5 consequence |
|---|---|---|---|---|
| CSP-0076 | Strict positivity of every minor of the Eulerian square \(A(n+k,k)\) | principal and small-order positivity, fixed-order tails, finite corner reductions, and an external working theorem for all orders on sparse selected axes | sparse-axis strict positivity, refined-Eulerian matrices and the Eulerian triangle do not settle the unrestricted square | recurrence and Desnanot--Jacobi turn the next solid-minor sign into adjacent ratio monotonicity; a uniform cross-ratio gap \(\rho\ge9\) forces all selected minor signs |
| CSP-0077 | Every positive Collatz orbit reaches \(1\) | density and predecessor results | density-one or positive density is not a pointwise universal theorem | no status change; a valid transfer needs a universal descent or excursion bound |
| CSP-0078 | bounded reciprocal-prime cost for an adversarial shifted cover of every \([1,N]\) | diverging-cost constructions and random-residue survivor bounds | random large-prime residues do not control adversarial residue choices | no status change; the missing object is a shift-uniform small-sieve or bounded completion theorem |
| CSP-0079 | asymptotic linear coefficient for local \((r,2)\) transversal families | structured subclasses and bounds \(3/4\le c_7\le7/8\) | complete/product models are not arbitrary hypergraphs | no status change; sparse-family structure does not close the coefficient gap |
| CSP-0080 | asymptotic growth of two-color finite-sums Folkman numbers | double-exponential lower bound, linear-height tower upper bound, finite exact values | finite values and existence formalizations are not asymptotic growth estimates | no status change |
| CSP-0081 | classify balanced rainbow-forcing graphs; explicit \(2K_3\) case | many clique counterexamples, classification still open | clique-only constructions do not decide \(2K_3\) | every balanced six-coloring has at least \(nt(3t+2)\) rainbow triangles; the remaining obstruction is complementary color-type cross-intersection |
| CSP-0082 | deterministic polynomial-time PIT for arbitrary rational arithmetic circuits | randomized PIT and restricted read/depth classes | low degree, bounded read and noncommutative models are not general commutative circuits | existing one-way implication to CSP-0051 and CSP-0049 remains; no converse |
| CSP-0083 | unconditional existence of one-way functions | exact complexity characterizations | a characterization or \(P\ne NP\) does not construct an OWF | existing implication to CSP-0001 remains one-way |
| CSP-0084 | χ''(G)≤Δ+2 for every finite simple graph | December 2026 proof for all sufficiently large graphs with Δ≥(n−1)/2 | a dense-graph theorem is not the unrestricted conjecture | palette extension gives χ''≤max{χ,χ'_ℓ+2}; list edge coloring settles the class-1 subcase but leaves a one-color class-2 gap |
| CSP-0085 | χ'_ℓ(G)=χ'(G) for every loopless multigraph | bipartite theorem, asymptotics and new complete-graph families | complete or bipartite families are not arbitrary multigraphs | palette extension transfers any exact class-specific list-edge theorem to a total-coloring bound |

## Portfolio status

No row above supports a canonical status change. The ten cards remain source-supported open problems under their stated universal quantifiers. Partial, conditional, family-specific and asymptotic results are kept separate from full resolutions.

## Transfer priorities

1. **CSP-0076:** pursue ratio monotonicity of solid minors before another undirected determinant search.
2. **CSP-0081:** derive balance identities for the twenty rainbow color types and their ten complementary pairs.
3. **CSP-0084/0085:** use the palette theorem as a class-specific bridge; do not identify the conjectures globally.
4. **CSP-0078:** isolate exactly where independent random residues enter current survivor bounds.
5. **CSP-0082/0083:** retain representation and quantifier boundaries in every claimed reduction.

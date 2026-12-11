# Query-basis compression for structured log-score partitions

**B7, 11 December 2026 — WORKING_PROOF.** A partial constructive result for the historical candidate B-CAND-005, whose status remains STATUS_UNCERTAIN. No priority claim, complete complexity classification, external review, or formal verification. The original coloring formulation is in `papers/product_kernel_continuation/main.tex` (B-CLAIM-006/008).

## Contract and theorem

Let Q be a finite list of m rational query vectors in Q^d and K a list of N rational key vectors in Q^d. Given rational delta >= 0, minimize the number OPT of nonempty cells partitioning the keys such that every cell C satisfies
```
max_{q in Q} |q^T(k-k')| <= delta  for every k,k' in C.
```
An empty query list imposes no constraints. Keys may be repeated and their identities must be retained. Write r = dim span(Q). If r > 0 and delta > 0, there is a deterministic polynomial-bit-time algorithm for fixed d that forms a feasible partition with at most (r+1)^r OPT cells. Its formation does not construct an N-by-N incompatibility matrix or an m-by-N log-score matrix. For r=0 or delta=0 the same method gives an exact solution (with the separate zero-threshold rule below).

## Proof

Choose r coordinate columns whose restriction to span(Q) is injective: ordinary exact elimination provides a rank-r column minor. Among all r-tuples of query rows choose a basis b_1,...,b_r maximizing the absolute determinant on these columns. The maximum is nonzero. Any q in Q has a unique expansion q=sum_i c_i b_i. Replacing row i of the basis matrix by q multiplies its determinant by c_i (up to row ordering); maximality implies |c_i|<=1. This holds also for repeated rows and singular replacements. The column projection is injective, so these coefficients express q in the original coordinates.

For x(k)=(b_i^T k)_{i=1}^r, and D(k,k')=max_{q in Q}|q^T(k-k')|, it follows exactly that
```
||x(k)-x(k')||_infinity <= D(k,k') <= r ||x(k)-x(k')||_infinity.
```
This is a norm on the image, and a pseudometric on keys; no injectivity on key identities is assumed.

For delta>0 assign key k the integer tuple g(k)=(floor(r x_i(k)/delta))_{i=1}^r. Partition by equal tuples. Two keys in one tuple have each coordinate difference strictly less than delta/r; the displayed inequality proves the original feasibility, including non-strict delta at the target. For every cell of any optimal partition, each x_i coordinate has range at most delta. An interval of length delta can intersect at most r+1 half-open bins of width delta/r (equivalently, the integer floor indices differ by at most r). Thus one optimum cell contributes keys to at most (r+1)^r occupied tuples. Every occupied tuple receives a key from some optimum cell, proving the bound without computing that optimum.

For delta=0 use equality of the rational vectors x(k), not division by delta. The first inequality forces every feasible cell to have constant x, and the second proves equality classes feasible, hence optimal. If r=0 all nonempty inputs form one cell. If N=0 return zero cells.

## Formation and certificate costs

For fixed d, finding the coordinate projection and a maximum-volume basis can be done by scanning the m query rows for rank and enumerating at most binom(m,r) projected determinants with exact rational arithmetic; one may store the current best basis rather than the list of minors. For each of N keys form r dot products, divide and take exact signed floors, then group tuples using sorting (O(N log(N+1)) comparisons). Include the input m d+N d rational records, the bit lengths of determinants, dot products, scaled ratios and integer indices, and the N output assignments. For fixed d the intermediate bit lengths are polynomial in the encoded input size; no iteration over empty cells or over the numerical diameter is necessary. A verifier may check the basis and all query expansion coefficients, and independently check each key tuple; these checks cost polynomial bit time and do not require enumerating key pairs. The factor guarantee relies on maximum-volume choice, not merely on arbitrary linear independence.

The algorithm does not establish a PTAS or exact optimal formation for fixed d. In particular with d=2, Q={e_1,e_2}, delta=1, the exact optimization is equivalent to covering rational planar points by axis-parallel unit squares with freely chosen real translates: feasible cells fit in a closed square by their coordinate minima, and from a square cover assign every point to any covering square. This equivalence has no dependence on pairwise-matrix formation. A hardness or approximation transfer needs the actual geometric theorem with its encoding and square-placement convention; a hardness result for arbitrary supplied positive kernels is not enough. The standard geometric-cover literature was located, but the original reduction has not been personally checked; no new unconditional hardness classification is asserted.

## Adversarial checks and review debt

An arbitrary poorly conditioned basis can have expansion coefficients larger than one; using it invalidates the feasibility guarantee. Choosing a maximum determinant repairs precisely that failure. Zero-rank, zero threshold, negative coordinates (mathematical floor), repeated keys, and boundary equality are handled explicitly. The exact optimal count may be much smaller than the grid count. The working bound depends on rank, not the numerical score range. A sharper geometric cover algorithm, priority comparison, and independent review remain open; the candidate is not assigned a CSP identifier on the strength of this note.

# Portfolio implications and resource-preserving equivalences

**Evidence cut:** 10 December 2026 UTC. This note separates statement implication, algorithmic reduction, resource-preserving equivalence, conditional resolution, and thematic resemblance. It does not edit canonical cards or certify external proofs.

## 1. Five distinct relations

For portfolio statements `P` and `Q`, the following labels must not be interchanged.

1. **Thematic relation.** The problems use similar objects or proof instruments, with no proved logical transfer.
2. **Statement implication.** A proof of `P` mathematically implies `Q`, without an asserted effective transformation.
3. **Effective reduction.** Instances of `Q` are transformed to instances of `P` with a stated model and complexity bound.
4. **Resource-preserving equivalence.** Reductions in both directions preserve the resource under discussion, including instance length, bit complexity, output, and formation cost.
5. **Conditional resolution.** A target is solved only after an explicitly named external premise or theorem is assumed.

Classical polynomial-time equivalence need not preserve a fine-grained exponent, parallel depth, streaming passes, memory, or output-sensitive cost.

## 2. A current primary example: QLIN completeness

Sibgatullin and Williams define quasilinear RAM time `QLIN` and prove that HornSAT, alternating graph accessibility, lexicographically first maximal path, depth-first search, generalized word and subgroup-rank problems for free groups, finite bisimilarity, and high-degree subgraph are QLIN-complete under reductions lying in both uniform `NC^1` and quasilinear multitape-TM time, with quasilinear output length.

The reduction type is the scientific content of the equivalence. It yields, for every problem in the class:

- an `O~(n^(2-epsilon))` multitape-TM algorithm would give the corresponding improved RAM-to-multitape simulation; and
- an `O~(n^(1-epsilon))`-space algorithm would give the corresponding RAM-time simulation in sublinear-power space.

Ordinary P-completeness alone does not yield either transfer because a classical reduction may cause a quadratic or larger length blow-up. This source therefore supplies a reusable audit rule for all portfolio equivalence claims: record the reduction class and output length, not only the complexity class name.

## 3. A one-way implication chain: general PIT, low-degree PIT, Exact Matching

Let the following names refer to the exact registered contracts:

- `P_82`: deterministic polynomial-time identity testing for general division-free arithmetic circuits over `Q` (CSP-0082);
- `P_51`: deterministic polynomial-time identity testing for integer circuits whose encoding length, total degree, and coefficient bit length are bounded by `s` (CSP-0051);
- `P_49`: deterministic polynomial-time Exact Matching in general graphs (CSP-0049).

### Proposition 1

`P_82 => P_51 => P_49`.

#### Proof of `P_82 => P_51`

An integer arithmetic circuit satisfying the CSP-0051 promises is a special case of a rational division-free circuit. Running the CSP-0082 algorithm decides its identity in polynomial time. `square`

#### Proof of `P_51 => P_49`

The integral group-ring Pfaffian construction in Goel's Exact Matching source has the following exact specialization. From an `n`-vertex red/blue graph and target `k`, one constructs in polynomial time an integer arithmetic circuit `C_k` of polynomial encoding length. It computes a homogeneous polynomial of degree at most `n/2`, with coefficients in `{-1,0,1}`, and that polynomial is nonzero exactly when a perfect matching with `k` red edges exists.

Let `s` be a polynomial bound on the circuit encoding length and at least `n`. Then its degree is at most `s` and its coefficient bit length is at most `s`, so it is a legal CSP-0051 instance. A polynomial-time CSP-0051 algorithm therefore decides Exact Matching in polynomial time. `square`

The same reduction also supports bounded integer weights and polynomial-order finite abelian label groups when their expanded group-ring circuit remains polynomial in the input.

### Non-converses and resource boundaries

- Exact Matching tests a special Pfaffian-derived family and is not known to solve arbitrary low-degree PIT.
- Low-degree PIT does not automatically solve general circuit PIT: a polynomial-size general circuit can have exponentially large formal degree.
- A sequential polynomial-time implication says nothing by itself about deterministic NC, so it does not resolve CSP-0050.
- The December 2026 source gives `2^(n^o(1))`, not polynomial time, for CSP-0049 and CSP-0051. It is a strong partial algorithmic result, not an exact resolution of either registered target.

## 4. One-way functions imply `P != NP`

### Proposition 2

An affirmative solution to CSP-0083 implies an affirmative `P != NP` answer to CSP-0001.

#### Proof

Assume `P=NP` and let `f_n` be any uniformly polynomial-time computable candidate one-way family. Given `(1^n,y)`, the relation

`R((1^n,y),x) := [ |x|=n and f_n(x)=y ]`

is decidable in polynomial time. Under `P=NP`, the associated existence questions with each successive prefix of `x` are decidable in polynomial time. Standard self-reduction therefore finds a preimage whenever `y` is in the image. Applied to `y=f_n(x)` for uniform `x`, this inverter succeeds with probability one, contradicting one-wayness. `square`

The converse `P != NP => one-way functions exist` is not known. These are therefore not equivalent portfolio entries.

## 5. CSP-0052: exact status of the near-quadratic theorem

Cai, Gupta, Jiang, Liaw, Mehta, Moran, Velegkas, Wang, and Warmuth prove that every binary concept class of VC dimension `d` has a labeled sample-compression scheme with

`k = O(d^2 log^2 d)` retained examples and `b = O(d log^2 d)` side-information bits.

Their model agrees with the registered contract: the bounds are independent of sample length, the retained set is drawn from the realizable sample, and the reconstructed hypothesis is consistent with the entire sample. The theorem concerns representation size, not the computational complexity of finding or reconstructing the representation.

The proof architecture is:

1. reduce to a finite class using the sample-compression compactness theorem;
2. partition the concept class by labels on selected, mostly unlabeled, sample points and choose a canonical representative per occupied cell;
3. use minimax/linear-programming duality to preserve cell masses while obtaining either a terminal representative-mass condition or a partition refinement with constant entropy gain;
4. combine the entropy gain with Sauer--Shelah to bound the number of rounds and selected points; and
5. store `O(d log d)` labeled update examples and reconstruct a consistent weighted-majority vote by multiplicative weights.

The load-bearing review gates are the infinite-domain compactness transfer, the minimax and duality step, the constant entropy-increment dichotomy, the side-information encoding, and the final weighted-majority reconstruction.

This resolves the weaker polynomial-size sample-compression question, but not CSP-0052's `k+b=O(d)` target. The accurate status recommendation is therefore

`OPEN_EXACT_LINEAR_TARGET_WITH_NEAR_QUADRATIC_GENERAL_UPPER_BOUND`.

No canonical status is changed by this note.

## 6. Why finite moment coresets do not solve sample compression

A finite-feature convex representation theorem says that a fixed vector of `r` moments can be represented by at most `r+1` atoms, or at most `r` when a normalization coordinate lowers the affine dimension. This is a representation of one declared finite functional vector.

Sample compression requires a fixed reconstructor to recover labels consistently on every point of an arbitrary realizable sample, including points not retained. The representative-cell and weighted-majority construction is what supplies this uniform labeling obligation. Caratheodory sparsification alone does not. The historical coreset results and CSP-0052 are thematically related but not mathematically equivalent.

## 7. Noncommutative circuit lower bounds: an external resolution with a model boundary

Raz's revised ECCC report proves, over every field, an explicit `n`-variable degree-`d` noncommutative polynomial requiring noncommutative circuit size `n^Omega(d)`, and `2^Omega(n)` lower bounds for noncommutative determinant and permanent. Through a separate reduction, analogous function lower bounds hold over free noncommutative rings.

The proof uses homogeneous circuit decomposition into balanced interval tensors, compatible Euclidean tensor prices, a high-price explicit coefficient tensor, an upper price bound for each circuit summand, and an ordinary-sum inequality. The final displayed bound is of the form

`s >= n^(d/6) / d^(2+3 pi)`.

This is a major external resolution of the long-standing noncommutative circuit-lower-bound problem, outside the current 85-card portfolio. It does not solve CSP-0051 or CSP-0082:

- their circuits compute commutative polynomials;
- abelianization can collapse noncommutative word order and its lower-bound witness; and
- a circuit lower bound is not, without a separate construction, a deterministic hitting set or PIT algorithm.

The correct transfer is methodological: operation grammar is part of the theorem statement. It is not a status transfer to commutative PIT.

## 8. Disposition

The high-value portfolio changes supported here are:

- CSP-0052 has a source-audited near-quadratic general upper bound while the linear target remains open;
- CSP-0082, CSP-0051, and CSP-0049 form the proved one-way implication chain above;
- CSP-0083 implies CSP-0001, with no known converse;
- two current primary sources establish, respectively, a resource-preserving QLIN equivalence class and an external noncommutative lower-bound resolution, neither of which silently resolves an existing CSP card.

All reverse arrows, parallel-depth transfers, and fine-grained exponent transfers remain separate obligations.

## Primary sources

- Danil Sibgatullin and R. Ryan Williams, *Fine-Grained P-Completeness*, ECCC TR26-366, 9 December 2026.
- Dave Goel, *Deterministic Exact Matching in Subexponential Time*, arXiv:2612.04427v1.
- Yang Cai et al., *Near-Quadratic Sample Compression for All VC Classes*, arXiv:2611.25011v1.
- Ran Raz, *Exponential Lower Bounds for Non-Commutative Circuits*, ECCC TR26-359, revision 1, 9 December 2026.

# Davis bounded four-pass reviews: 28 of 189

## Scope

Four further dossiers from the archived B2_DAVIS_REVISION_INDIVIDUAL.csv were reconstructed at their pinned source revision. The chosen dossiers test current high-value dependencies: R5/R8, hypergraph intersection transfer and Eulerian interlacing.

No verifier, compiler, Lean process or scientific script was run.

## D54 — eight-speed loneliness spectrum

### P1 — exact claim

The source claims that all eight-speed loneliness values below 1/8 are s/(8s+1), with three product-plane families and seventeen sporadic primitive rows.

### P2 — dependency chain

The proof has two qualitatively different parts. A two-plane classification imports the seven-speed spectrum to show that sufficiently low-loneliness planes are one of three product planes. Off those planes, Vaaler--Minkowski geometry gives a norm bound; modular support enumeration, binary lifts and a short-vector rigidity lemma reduce the problem to finitely many integer directions; exact breakpoint evaluation leaves the seventeen rows.

### P3 — transfer

F5's general short-vector rigidity lemma exactly recovers the source threshold

\[
92\|w\|_\infty\le m
\]

from the gap 3/23 - 1/8 = 1/184. The orbit-normalization and binary-lift symmetries can also be audited independently of the exhaustive searches.

### P4 — boundary

The unbounded theorem still depends on exhaustive plane classification and recursive modular pruning. Source-reported finite checks do not constitute independent certification. The result remains a strong computer-assisted candidate classification, and all downstream Oravcova--Sotak deductions remain conditional on it.

## D79 — five-speed loneliness spectrum

### P1

The source claims that the values below 1/5 are exactly s/(5s+1), with twelve sporadic primitive sets outside two critical families.

### P2

Cordella supplies the critical-family formulas and Yi--Gill--Bu supply the external norm bound. The new source then uses modular witnesslessness, prime-product lifting, relation-space reduction, projective line covers and an exact rational-direction exhaustion.

### P3

The smallest-folded-quotient normalization really covers every orbit of distinct nonzero folded supports. The general multiplicity-aware prime-product lemma validates the passage from a prime-by-prime modular alternative to an exact integer relation once the finite modular assertion and product inequality are accepted.

### P4

Neither lemma validates the program's enumeration of every surviving support, the line-cover certificates or the final 317-direction list. Those remain the main independent-review gates. The five-distance Zhu consequence is conditional on the spectrum classification.

## D15 — Blazsik--Lemons one-intersection

### P1

The source proves a restricted theorem: if a finite hypergraph has no pair of distinct edges meeting in exactly one vertex, then for every equal-size vertex-block partition of size b>=2 the vertices can be weakly properly b-coloured using every colour once in each block.

### P2

The proof first obtains one independent transversal by adjoining the blocks as a second class in a bipartite one-intersection graph. It then repairs colours by swaps against that transversal. A newly monochromatic edge after a swap would meet the edge being repaired in exactly the swapped vertex, contradicting the hypothesis.

### P3

This gives a precise non-transfer to CSP-0081. Complementary rainbow type families in a hypothetical 2K3 counterexample have the opposite geometry: every cross pair meets in exactly one vertex. The D15 theorem therefore cannot be applied to colour those families; its forbidden configuration is exactly the configuration forced by complementary cross-intersection.

### P4

The full Blazsik--Lemons conjecture remains open. The stronger matching shortcut in the source can fail even for one uniform edge class, so it cannot replace the transversal argument.

## D32 — Chow consecutive type-D interlacing

### P1

The source derives Chow's consecutive type-D Eulerian interlacing question from Savage--Visontai's published compatible refinement and proves strictness for n>=3.

### P2

The weak step is a first-member-versus-sum argument in an ordered interlacing family. Strictness additionally needs no common zero of the refined row and simple zeros of the preceding polynomial. The source proves the common-zero exclusion recursively from adjacent cutoff differences.

### P3

This provides an exact warning for CSP-0076. One-variable consecutive interlacing controls zeros of a sequence of row polynomials; strict total positivity of the Eulerian square asks for signs of arbitrary mixed row/column minors. No implication follows without a minor-preserving kernel, production matrix or planar-network representation.

### P4

Weak compatibility alone cannot be advertised as strict interlacing: a shared zero is the falsifier. Conversely, even strict consecutive interlacing does not certify the Eulerian-square minors. The two problems must remain distinct in the portfolio.

## Coverage

Together with the previous twenty-four bounded reviews, the current total is

\[
\boxed{28/189}.
\]

The remaining 161 dossiers have no inherited/F5 four-pass marker. This number records documentary audit coverage only.

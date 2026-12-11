# Asymmetric hub certificates for complementary uniform families

11 December 2026. Working proof; independent review and literature priority pending.

Let A and B be nonempty uniform families of sets of size r and s respectively, with every cross pair intersecting. Let delta_A and delta_B be maximum pair codegrees. All sets are distinct within each family.

**Lemma.** If |A|>s^2 delta_A, then B has a common vertex. If also |B|>r delta_B, the two families have a common vertex. The symmetric assertions hold with A and B exchanged.

Proof. Fix b_0 in B. Every a in A meets b_0, so some v in b_0 belongs to at least |A|/s > s delta_A members of A. If b in B avoids v, every such a must contain v and some w in b. At most s delta_A members of A can do so, a contradiction. Thus all B contain v. If an a avoids v, each b contains v and some w in a, so |B|<=r delta_B, contradiction. QED.

In particular for complementary rainbow triangle palettes in a balanced six-colouring of K_(6t+1) with colour-degree t, cross intersection follows from absence of a disjoint complementary pair. Pair codegrees are at most 2t by the two possible orders of the other colours. If |A|>18t and |B|>0, B is a star, without a lower bound on |B|. If |B|>6t, the centre belongs to every A as well. This strengthens the symmetric 18t condition for a common centre in the earlier [structural certificate](https://github.com/ymkaddur/computer-science-problems/blob/73582b49dfc4c8f46959fce61a953b9b1f6a8b0a/research_programs/eulerian_rainbow_structural_certificates_20261210.md), Theorem 4.

For each of ten unordered complementary palette pairs, if either family has more than 18t triangles and the opposite family is nonempty, delete one common vertex of that opposite family. After at most ten deletions, each complementary pair has either one empty family or both counts at most 18t. The remaining colour degrees lie between max(0,t-10) and t. This is a stronger structural conclusion than bounding the smaller count alone. It does not improve the prior 180t bound by itself, prove exact balance in the remaining colouring, or rule out counterexamples to the rainbow-forcing conjecture.

The general lemma explicitly depends on the size of the opposite family, not the product of the two uniformities. For an example showing that a nonzero smaller family can remain tiny with no common centre of both, take B={b} a single s-set and A a union of disjoint-petal stars centred at the vertices of b, using private petals disjoint outside b. For r>=2 and s>=2 and arbitrarily many petals, delta_A=1 and |A| can be arbitrarily large, while A has no common vertex. Thus a threshold on A alone cannot force a common centre of both families. This abstract set-system example is not claimed to realize the exact balanced colouring.

The earlier symmetric hub theorem, pair-codegree bound, and problem formulation retain their source attribution. The present asymmetric argument uses only cross intersection and pair codegrees; no numerical matrix, optimisation, or enumeration is required.

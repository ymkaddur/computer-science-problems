# A Boolean-algebra obstruction to mixed characteristic sets of spikes

11 December 2026. Working proof and source-based boundary result; independent review and comprehensive priority assessment pending.

## 1. The source question and a complete restricted classification

Santiago Morales, [Orientable matroids representable only in characteristic p, arXiv:2612.14131v1](https://arxiv.org/html/2612.14131v1), Theorem 1.5 and Proposition 3.2, proves a doubling construction that turns any representable spike with a dependent transversal into an orientable spike with the same characteristic set. Question 5.2 asks which finite prime sets occur as the exact characteristic set of an orientable matroid. The paper proposes finding spikes with those characteristic sets as a sufficient route. We show a sharp obstruction to this route when the characteristic set contains 2.

A characteristic belongs to a matroid's characteristic set if the matroid has a representation over SOME field of that characteristic, not necessarily the prime field. Characteristic zero is included as a possibility. Use the source's definitions 2.5--2.8 and normal-form Lemmas 2.9--2.10. After relabelling a dependent transversal as T_empty, a representation of an n-spike N is encoded by a vector x in (K^times)^n, whose zero-sum family is

    F={S subseteq [n]: sum_{i in S} x_i=0}.

The family F is intrinsic to the fixed leg labels and dependent-transversal normalization. By Lemmas 2.9--2.10, the representation problem over any other field is exactly the problem of realizing this same F by a vector of nonzero parameters over that field.

**Theorem.** Suppose N is a spike with a dependent transversal, representable in characteristic 2. Then exactly one of the following holds:

1. F consists of all unions of a fixed family of pairwise disjoint nonempty atoms of size at least two (the atoms need not cover [n]). In this case N is representable in EVERY characteristic, including zero.
2. F does not have that form. In this case its characteristic set is precisely {2}.

In particular no spike with a dependent transversal has a finite characteristic set containing both 2 and an odd prime. The doubling route from Morales cannot produce such a mixed finite set, since doubling preserves the characteristic set. This is an obstruction for spikes, NOT an assertion that the general orientable matroid question has a negative answer.

## 2. Proof by eliminating the field representation

In characteristic 2, F is closed under symmetric difference: for S,T in F,

    x(S triangle T)=x(S)+x(T)-2x(S intersect T)=0.

It contains the empty set, so its incidence vectors form a linear subspace C of F_2^n. Now suppose the same F has a realization y over any field of characteristic different from 2. Since S,T and S triangle T all belong to F, the same identity gives

    2 y(S intersect T)=0,

and hence S intersect T belongs to F. Thus F is closed under both symmetric difference and intersection. It is a finite Boolean algebra on its union U (not necessarily on all [n]): union is S triangle T triangle (S intersect T), and relative complement in U is symmetric difference with U, which belongs to F by finiteness. Its minimal nonempty members are disjoint, since their intersection is also a member. Every member is a union of atoms: choose an atom contained in a nonempty member, subtract it, and repeat. Conversely all unions of atoms are members. No singleton can belong to F, since each parameter is nonzero, so every atom has size at least two.

Conversely, suppose F has the stated atom form. Over any characteristic choose a field extension with sufficiently many independent symbols over its prime field. For each atom A choose |A|-1 independent symbols, assign them to all but one coordinate of A, and assign their negative sum to its last coordinate. Assign one additional independent symbol to every coordinate outside U. Use mutually independent symbols for all these choices. They can be indeterminates over the prime field; a finite-field extension of degree at least the total number of symbols also works in positive characteristic. All parameters are nonzero. A subset sum is zero iff it selects no outside coordinate and, within each atom, either every coordinate or none. Indeed each free symbol has coefficient in {0,1,-1}; when the distinguished last coordinate is selected, the unselected free coordinates in that atom have coefficient -1, otherwise the selected free coordinates have coefficient 1. Nonzero such coefficients cannot vanish in any characteristic. Independence forces precisely the desired unions. This realizes F in all characteristics and hence represents N in all characteristics by the source's normal-form theorem. If F is not such an algebra, no odd or zero characteristic can realize it, but characteristic 2 is given. QED.

The proof needs neither a classification of representable orientable matroids nor searching possible field representations. It works for all extension fields, not just GF(2). This matters: an extension-field representation in characteristic 2 need not be a binary matroid in the usual GF(2)-representable sense.

## 3. Compact certificate using only a binary subspace basis

Suppose a basis of C, of dimension k, is supplied as the rows of a k-by-n binary matrix G. We can decide the dichotomy above by looking only at its COLUMN SIGNATURES.

Let m be the number of distinct nonzero columns of G, and partition coordinates of nonzero signature into m classes of identical signature. Every vector of C is constant on each of these classes and zero at all zero-signature coordinates. Thus C injects into F_2^m and k<=m. If k=m, C equals the entire class-constant space: its zero-sum subsets are exactly unions of the signature classes. If F is a Boolean algebra as in Theorem 1, any two coordinates of the same atom always have equal memberships, whereas coordinates in different atoms can be separated by that atom. Thus the signature classes are exactly its atoms, and k=m. We obtain the equivalence

    characteristic set is all characteristics  iff  number of distinct nonzero column signatures = k.

If k<m, characteristic 2 is the only one. Formation from a supplied binary basis requires reading kn bits and grouping signatures, for example sorting in polynomial time. This does not claim that a basis of the zero-sum family can always be extracted efficiently from an arbitrary spike rank oracle. If the representation is supplied over a finite extension of characteristic 2 with an explicit prime-field basis, the zero-sum code is simply the kernel of its coordinate-column matrix over F_2; standard exact linear algebra forms its basis in polynomial bit complexity. If the family is supplied as an explicit list of subsets, a binary basis can also be extracted from the list; its potentially exponential input length is charged.

A different obstruction certificate consists of two zero-sum sets S,T for which S intersect T is not zero-sum. Their symmetric difference is automatically zero-sum in characteristic 2. These four membership facts contradict every odd or zero characteristic immediately. To find a pair when a binary basis is supplied, test whether each coordinatewise product of two basis rows belongs to C. Coordinatewise product is bilinear over F_2, so if every such test passes, all products of codewords belong to C; this would make F an algebra. A failed product test gives an explicit witness. This certificate depends on incidence and parity, rather than the sizes or extensions of competing fields.

Example: x=(1,1,1) over GF(2) gives the Fano spike. Its zero-sum code contains the three two-element subsets; two of them intersect in a singleton, which is not zero-sum. Thus only characteristic 2 is possible. The doubled version preserves this obstruction even if its representation requires an extension of GF(2). In contrast a family generated by disjoint pairs has the atom form and is realized by assigning each pair (z,-z) with independent z; it occurs in every characteristic. Both examples are written checks, not executed searches.

## 4. Generalized forbidden-characteristic certificate

For an arbitrary prime p, if a spike has a representation in characteristic p and a dependent-transversal zero-sum family F, let 1_S be the zero-one indicator of S. A necessary and sufficient condition for realization in some field of characteristic q (allow q=0) is

    for every S not in F, 1_S is not in the span of {1_T:T in F}
    over the prime field of characteristic q (Q if q=0).

Necessity follows because the proposed parameters annihilate every row in that span. Sufficiency follows by taking a generic linear combination of a basis of the annihilator: each forbidden subset then gives a nonzero linear form in independent coefficients, so none of those sums vanish identically. Singletons are forbidden and guarantee the parameters are nonzero. The source's Lemma 2.10 transfers the realization to the spike. This identity charges the potentially exponential forbidden-subset universe; it is not a polynomial algorithm on an arbitrary rank-oracle input.

One reusable finite obstruction is an integer incidence identity

    sum_j a_j 1_{S_j} = m 1_B + sum_l b_l 1_{T_l}

with S_j,T_l in F, B not in F, m nonzero integer. It forces the characteristic of any realization to divide m, excluding zero. Several such certificates restrict it to the prime divisors of their gcd. The Boolean algebra obstruction is more specific: a pair S,T in F and S triangle T in F gives an identity with m=2 and forbidden B=S intersect T. It rules out all odd characteristics without testing them one by one.

This makes explicit the remaining source question: for finite mixed sets containing 2, one needs a different orientable-matroid construction, not a search for a suitable spike of the prescribed type. For other prime sets the incidence-span condition remains a precise formation criterion, but no general construction or impossibility is proved here.

## 5. Attribution and scope

Morales's dependent-transversal normal form, spike doubling, orientability by circuit-hyperplane relaxation and individual-prime constructions remain attributed to the source. Its Section 5 contains the open questions, and its Theorems 1.4--1.5 and Lemmas 2.9--2.10 are the exact inputs used here. The proof above establishes a mixed-characteristic spike dichotomy and a signature criterion for the supplied zero-sum code. It does not answer Question 5.2 for arbitrary orientable matroids, nor classify all odd-only characteristic sets. The general forbidden-subset condition is an elementary reformulation, not a priority claim for characteristic-set theory. A focused literature search also found Wu and Sun, *On the unique representability of spikes over prime fields*, Discrete Math. 306 (2006), 1798--1804 (arXiv:math/0606708); its prime-field large-rank theorem concerns a different hypothesis. Comprehensive earlier-literature priority and independent review remain pending. No model, solver, script or numerical experiment was executed.

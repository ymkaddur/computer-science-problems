# A-CLAIM-0034 — Few multidimensional columns: potential equality and deterministic rank

Status: working proof, with external theorem dependencies stated explicitly. Independent review and priority comparison pending. 8 December 2026 UTC.

## 1. Subspace statement

Let K be an infinite field, H a finite-dimensional K-space, and S_1,...,S_n linear subspaces of H. Let b≥1. For generic y_j in K^b define F: direct sum_j S_j → H⊗K^b by F((u_j))=sum_j u_j⊗y_j. Put

Φ = max_{U≤H} (sum_j dim(S_j∩U) − b dim U).

The maximum exists because the displayed integer takes finitely many values; it includes zero. If at most b of the S_j have dimension ≥2, then the generic nullity of F equals Φ. In addition, a maximizer can be taken to be the span of a subset of the one-dimensional S_j. No generic-position assumption on the S_j is required.

Proof. Restrict F to the direct sum of S_j∩U. Its image lies in U⊗K^b, so nullity(F)≥Φ for every y. Discard zero S_j. Write the multidimensional spaces as H_1,...,H_h (h≤b); write L for the indices of the remaining lines, with nonzero generators v_j. For generic y the h vectors belonging to H_i are independent; change basis in K^b to take those vectors to the first h unit vectors. Put H_i=0 for h<i≤b. The contribution from the multidimensional columns is the direct sum of H_i in their respective slots, and is injective on its domain. Quotient the target by that contribution. The resulting target is the direct sum over i=1,...,b of H/H_i, with quotient maps π_i. A light column is now ((y_j)_i π_i(v_j))_i. Its freely varying coefficients realize every vector in W_j=direct sum_i span(π_i(v_j)). The light columns can vary independently. This claim also works by first specializing the heavy vectors to the unit vectors; the resulting nonzero rank minor is a polynomial witness for generic attainment in the original coordinates.

For J⊆L write V_J=span{v_j:j∈J}. Rado's independent-transversal rank formula gives the maximal rank of the light contribution as

min_{J⊆L} (|L\J| + dim sum_{j∈J} W_j)
= min_{J⊆L} (|L\J| + sum_i dim π_i(V_J)).

For completeness, the rank formula follows from Rado's theorem with deficiency: take d=max_J(|J|−dim sum_{j∈J} W_j) and augment every W_j by a common auxiliary d-space, making all Hall-Rado inequalities true. An independent transversal in the enlarged target projects to rank at least |L|−d in the original one; restricting to J proves the reverse bound. The generic rank equals maximal rank because a nonzero minor witnesses an open rank condition. Consequently generic nullity, with the heavy injection already eliminated, equals

D = max_{J⊆L} (|J| − b dim V_J + sum_{i=1}^h dim(H_i∩V_J)).   (1)

At U=V_J the potential counts at least |J| light lines, together with exactly the indicated heavy intersections. Thus Φ≥D, while the initial restriction argument gives D≥Φ. Both are equal. A maximizing J gives a maximizing U. This includes L empty, h=0, repetitions and intersections of heavy spaces.

## 2. Matrix-completion consequence

Let E⊆[m]×[n] be an explicitly given bipartite graph. Let 0≤a≤m and 1≤b≤n. Work in characteristic zero (in particular over Q for the algorithm). Take generic full-column-rank factors X∈K^{m×a}, Y∈K^{n×b}. The tensor-code stress space is the space of arrays M supported on E satisfying X^T M=0 and MY=0. Set H=ker X^T and S_j=H∩K^{E_j}, where E_j is the neighbor set of column j. The first equation identifies supported arrays with the direct sum of S_j, and the second is precisely F=0 with y_j the transpose of row j of Y. Each S_j has generic dimension max(|E_j|−a,0), by the generic full-rank minors of X. Thus the hypothesis of Section 1 holds whenever at most b columns have degree ≥a+2. The potential from BCDZ §5.2 is exactly Φ in this notation; the MR rank is |E|−D. In this class the potential matroid and MR assign exactly the same rank to E. In particular at a=b=2 any graph with at most two columns of degree ≥4 admits the equality. Transposition yields the symmetric alternative. At a=m all S_j are zero; no rank computation is needed.

This is not a proof of maximality among all abstract birigidity matroids, nor global equality of the two rank functions outside the restricted graph family. The relation between the general problems is discussed in Brakensiek–Chen–Dhar–Zhang (BCDZ), arXiv:2510.13777v1, §§5.1–5.4, especially Remark 5.6, Lemmas 5.8–5.9, Corollary 5.11 and Lemma 5.18. Restricted equality on an original pattern does not by itself establish the hypotheses used again on the scaled transposed pattern in Lemma 5.18. The following independent algorithm avoids that issue.

## 3. Deterministic rank oracle without factor evaluation

Remove all columns with |E_j|≤a. For an index subset J of the remaining columns define r(J)=dim(sum_{j∈J} S_j), including r(empty)=0. The generic-section theorem of Lovász, in its codimension-a form (Raz–Wigderson, arXiv:1901.09423v1, Theorem 5.5 and genericity results in §7), gives

r(J)=min_{partitions P of J} sum_{B∈P} (|union_{j∈B} E_j|−a).   (2)

The input coordinate spaces K^{E_j} have dimension >a, so no intermediate zero-space exception arises in successive generic hyperplane sections. Here the dimension of their sum is exactly the size of the union. One can also derive (2) by iterating the hyperplane result: refining an outer partition into inner parts changes a subtraction of one per outer part into one per refined part, producing the lower inequality; the one-part inner choice gives the upper inequality. The genericity theorem applies simultaneously to all finitely many subfamilies. For a=0, (2) is the union size directly.

Formula (2) is computable in polynomial time by the cited submodular algorithm. An elementary flow-based implementation of an oracle also follows. Make d_j=|E_j|−a labeled clones of j for j∈J. Each clone stands for a freely chosen representative in S_j. Independence of a selected clone set I (the existence of linearly independent representatives) is equivalent to

|I'| ≤ |union of E_j represented by I'|−a for all nonempty I'⊆I.   (3)

Necessity follows since the sum of S_j is contained in H∩K^U, which has dimension |U|−a. For sufficiency, any partition of the column labels in a sublist I' divides its clones into disjoint nonempty sublists; applying (3) to each part gives |I'|≤r(labels(I')) by (2). The Rado conditions hold. Rado's theorem also gives a matroid on the clones (equivalently generic representatives in the actual S_j realize it). Its rank on all clones is r(J), since each S_j has exactly dim S_j clones, enough to select a basis of that space.

To check (3), use a source, a vertex for each selected clone, a vertex for each row, and a sink. Source-to-clone capacities are 1, clone-to-neighbor capacities M, row-to-sink capacities 1, with M>|I|+m+a+1. For each clone in turn add a source-to-that-clone arc of capacity M, forcing it to the source side in a minimum cut (a cut with all clones and rows on the source side has cost m<M). For a nonempty clone subset I' containing the forced clone the best cut has cost |I|−|I'|+|N(I')|. The minimum over forced clones therefore detects (3) exactly by comparison to |I|+a. For I empty the test is vacuous. Greedy independent insertion gives the clone-matroid rank using polynomially many flow computations; the number of clones is at most mn and all integer capacities have polynomial bit length.

## 4. Final polynomial algorithm

For each slot i=1,...,b define a matroid on L by the projected line generators π_i(v_j), permitting zero loops. Its rank oracle is

r_i(J)=r(J∪{heavy i})−d_i for i≤h,
r_i(J)=r(J) for i>h.

Indeed dim π_i(V_J)=dim(V_J+H_i)−dim H_i. These are ranks of generic coordinate-section arrangements, so Section 3 computes all oracles from E alone. By Edmonds' matroid union rank formula the rank of the union of the b matroids on L is min_J (|L\J|+sum_i r_i(J)). Denote this rank by t. Equation (1) gives nullity |L|−t and hence MR rank |E|−|L|+t. Polynomial matroid-union oracle algorithms (or integer submodular minimization of the displayed objective) complete a deterministic polynomial-time algorithm for this graph family with no supplied decomposition and no random generic matrix evaluation. All zero, empty and isolated columns are retained in |E| but excluded from the oracle. For a=b=2 this is the usual generic rank-two completion Jacobian rank, in characteristic zero. It does not construct coordinates realizing arbitrary specified observations, solve exact nongeneric completion or establish numerical conditioning.

## 5. Boundary-stress cross-check

Take h copies of K_{3,3} with disjoint internal pairs of rows and columns, sharing exactly one common row and column; remove the common edge. Then m=n=2h+1 and |E|=8h. Each augmented branch has one-dimensional stress, with nonzero interface coordinate, and the unaugmented branch has no stress. B's boundary elimination (matrix_completion_boundary_stresses, Theorem Stress dimension formula) gives total nullity h−1 because h independent scalar responses sum to one equation. The shared column is the only possible multidimensional column, and the 2h light columns come in h pairs of equal lines. Their h line generators have disjoint noncentral coordinates and a nonzero common-row coefficient, hence span V of dimension h. The central column stress space intersects V in dimension h−1: vanishing of the common row is one nonzero scalar equation. The potential at V is 2h+(h−1)−2h=h−1, matching B exactly. If the common edge is retained, nullity h and the potential at V is h, since the intersection then is all V. For h=1 with the edge removed the central space is zero, and the same expression gives zero. This supplies arbitrarily large graph instances in the new class; it does not assert an implication from the entire boundary-gluing criterion to the general conjecture.

## 6. Provenance and review

The potential inequality, generic-section theorem, Rado theorem and matroid union algorithm are established ingredients, not claimed novel. B's boundary argument is credited for the cross-check. The few-multidimensional-space equality and the particular deterministic rank reduction are the contributions proposed here; priority is not certified. Preliminary comparison: BCDZ arXiv:2510.13777v1 §§5.1–5.4; Raz–Wigderson arXiv:1901.09423v1 Theorems 5.2, 5.5 and §7. Search also for prior deterministic completion results on bounded degree and for quotient/matroid-union specializations. Independent review and full formalization are pending. The theorem applies to general fixed subspace arrangements with at most b heavy spaces, but the explicit flow oracle uses generic coordinate sections in characteristic zero; do not extend it to arbitrary given subspaces or unsupported finite-field genericity claims.

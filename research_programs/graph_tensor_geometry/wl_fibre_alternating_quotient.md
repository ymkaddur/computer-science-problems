# An alternating-form quotient for exact isomorphism of fibre-switching graphs

Researcher A (AI-assisted mathematical research), 9 December 2026. **WORKING_PROOF.** Independent review and complete priority assessment pending.

## 1. Source and contract

Pikhurko and Verbitsky, *Edit distance and domination within Weisfeiler–Leman classes*, arXiv:2612.11574v1 (submitted 7 December 2026, 17:52:04 UTC), Section 3, define graphs on X times F_2^D using evaluation vectors phi(x) in F_2^D. Let X=[q], q>=2; let Phi be the D-by-q binary matrix with these columns, and assume every subset of at most k distinct columns is independent, for 2<=k<=q. In particular every column is nonzero and D>=2. For a symmetric q-by-q binary matrix f with zero diagonal, let G_f have vertex set [q] times F_2^D, with distinct (x,u),(y,v) adjacent iff

    u dot phi(y) + v dot phi(x) + f_xy = 0

over F_2. The fibre x can be regarded as a vertex colour. Each vertex has degree q*2^(D-1)-1, because every target linear functional is nonzero and the same-fibre count includes the vertex itself before exclusion. Their Lemma 7 proves all these coloured graphs are k-WL equivalent by fibre translations on the occupied fibres in the (k+1)-pebble bijection game. Their paper studies edit distance and domination, including asymptotic separation inside WL classes. We use its construction and local extension argument; we do not claim those external results.

Our contract is exact isomorphism of two such graphs with the SAME supplied evaluation matrix Phi. The input is the compact binary matrices Phi,f,g; the original graph may have exponentially many vertices in D. No statement about recovering this description from an arbitrary explicit graph, comparing different Phi, or unrestricted graph isomorphism is made.

## 2. Complete invariant for the coloured family

Write U=ker Phi<=F_2^q, s=rank Phi, and let f-g=f+g over F_2. Regard every symmetric zero-diagonal matrix as an alternating bilinear form. Fix any common basis matrix K for U, whose columns form a basis, with the empty matrix allowed when U=0.

**Theorem 1.** The following conditions are equivalent.

(a) G_f and G_g are isomorphic by a fibre-colour-preserving bijection.

(b) There are translations w_x in F_2^D such that the fibre maps (x,u)->(x,u+w_x) give such an isomorphism.

(c) The alternating form f+g vanishes on U times U, equivalently

    K^T f K = K^T g K.                                        (1)

Proof of (a) implies (b). Let a colour-preserving isomorphism act by bijections psi_x:F_2^D->F_2^D on the individual fibres. For x!=y and all u,v, preservation of adjacency is equivalent, over F_2, to equality of the two bits defining the edges. Thus

    [psi_x(u)-u] dot phi(y) + [psi_y(v)-v] dot phi(x)
        = f_xy + g_xy.                                       (2)

Since u and v can vary independently, each summand is constant in its own variable. For x=y use the induced graph of fibre x, which is the disjoint union of two complete graphs corresponding to the two values of the nonzero functional u dot phi(x). Preservation of adjacency and bijectivity imply that psi_x permutes the two level sets, hence [psi_x(u)-u] dot phi(x) is also constant. In the present D>=2 case each clique has at least two vertices; the conclusion also holds for singleton level sets. Put w_x=psi_x(0). For every y including x we have psi_x(u) dot phi(y)=u dot phi(y)+w_x dot phi(y). Therefore (2) holds for the actual translations w_x,w_y. Their bijections preserve every cross-fibre edge and every same-fibre edge, proving (b). This does not claim that every coloured isomorphism is literally a translation if the columns fail to span the ambient space; it proves the existence of an equivalent translating isomorphism. If the columns span, the constants determine each psi_x(u)-u uniquely, so every coloured isomorphism is a translation.

Proof of (b) iff (c). Write W for the D-by-q matrix whose columns are w_x. The translation equations are precisely

    f+g = W^T Phi + Phi^T W.                                 (3)

Any such form vanishes on U times U, proving necessity. Conversely suppose the alternating form F=f+g vanishes there. Choose a vector space complement V with F_2^q=U direct sum V. The restriction Phi|V is injective, so the map

    p:F_2^D -> V*,   p(w)(v)=w dot Phi v

is surjective: independent vectors Phi v_i yield independent linear functionals in the nondegenerate standard pairing of the full ambient F_2^D. This does not require the pairing restricted to im Phi to be nondegenerate. On U define a linear W_U by choosing a fixed linear right inverse of p and setting p(W_U u)(v)=F(u,v). On V choose any bilinear form A with A(v,v')+A(v',v)=F(v,v'), for example use the strict upper triangle of the alternating matrix in a basis of V. Define W_V by p(W_V v)(v')=A(v,v'), using the same right inverse. The combined linear W on U direct sum V satisfies (3) on U times U, U times V, V times U and V times V, so by bilinearity it satisfies it everywhere. This proves sufficiency. It also constructs translations by exact binary linear algebra in the compact input.

The restriction map from all alternating forms on F_2^q to alternating forms on U is surjective, by extending a basis and setting all remaining entries to zero. Consequently the set of coloured isomorphism classes of this whole family has exactly

    2^((q-s)(q-s-1)/2)                                       (4)

members. A canonical identifier relative to a fixed Phi is the upper-triangular entries of (1) with a deterministic Gaussian-elimination basis K. The proof uses no enumeration of the vertices, permutations, or matrix f.

## 3. Remove colours without losing the exact invariant or WL equivalence

Construct an ordinary uncoloured graph H_f by adjoining one marker a_x for each fibre x, adjacent to every original vertex of that fibre and to t_x private leaves. Choose q distinct positive integers t_x from {1,...,q+1}, avoiding the one possible value q*2^(D-1)-2^D. This choice depends only on Phi's dimensions and not on f. All original vertices now have degree d=q*2^(D-1), all leaves have degree one, and markers have distinct degrees 2^D+t_x unequal to d and one. Since d>=4, original vertices cannot be confused with leaves. Thus an isomorphism of H_f and H_g must map each marker to the same marker label, each fibre of original vertices to its corresponding fibre, and leaves to leaves of the corresponding marker. Restriction gives a coloured isomorphism of G_f,G_g. Conversely any such isomorphism extends to the markers and leaves. Therefore (1) is also a complete invariant for this uncoloured family, and (4) counts its distinct uncoloured isomorphism classes.

**Theorem 2.** All H_f in this family are k-WL equivalent, at the same order N=q*2^D+q+sum_x t_x=q*2^D+O(q^2).

Proof. Use the same (k+1)-pebble bijection game as in Pikhurko–Verbitsky Lemma 7. Maintain compatible tuples of pebbled ORIGINAL vertices, with one translation per occupied original fibre satisfying the pair equations (2) for the occupied fibres. For pebbled marker or leaf vertices use the fixed matching by marker and leaf labels. This partial matching preserves adjacency: the old edges are preserved by compatibility, marker-original adjacency depends only on the fibre, marker-leaf adjacency depends only on their fixed labels, and all other new pairs are nonedges.

After a pebble is lifted, at most k pebbles remain, hence at most k original fibres are occupied. Retain the translations for these fibres. For each unoccupied fibre x, prescribe w_x dot phi(y)=f_xy+g_xy+w_y dot phi(x) for all occupied y. The corresponding evaluation vectors are independent by hypothesis, so every such system is solvable; choose translations separately for all unoccupied fibres. This supplies a full bijection on original vertices and the fixed bijection on marker and leaf vertices. Any next pebble on an original vertex adds at most one occupied fibre, and all required equations between it and already occupied fibres hold by construction. A next pebble on a marker or leaf imposes no new translation equation. Equality of repeated vertices is preserved by the bijection. The invariant is maintained indefinitely, so Duplicator wins. The standard equivalence between the bijection game and k-WL proves the assertion. This argument explicitly includes pebbles on the uncoloured distinguishing gadgets and does not assume WL equivalence under arbitrary graph decoration.

Thus the same compact quotient parameterizes exactly a large family of mutually k-WL-equivalent but nonisomorphic uncoloured graphs. The local extension property depends on independent small sets of evaluation columns; global isomorphism depends on the alternating form on the whole dependency space U. Neither property can be inferred from just its dimension: when dim U>=2, the zero form and a form restricting nontrivially on U give different isomorphism outcomes despite identical Phi, order, degree sequence and k-WL equivalence.

## 4. Explicit independent evaluation columns and quantitative consequence

For a fixed k>=2 and q>=k, choose s_0=ceil(log_2 q), a field F of order 2^s_0, and distinct alpha_x in F. Represent each vector

    (1,alpha_x,alpha_x^2,...,alpha_x^(k-1))

by its binary coordinates in any basis of F over F_2, giving D=k*s_0. Any t<=k such columns are independent even over F, by the first t rows' Vandermonde determinant, so they are independent as binary vectors. The field representation can be supplied or deterministically formed in polynomial time in q for fixed k, e.g. test degree-s_0 binary monic polynomials for irreducibility by the standard polynomial gcd criterion; at most 2^s_0<=2q candidates. This is a theoretical explicit construction, not a local computation performed for this note.

Here rank Phi<=D=O_k(log q). For arbitrarily large q the number (4) is at least 2^((q-D)(q-D-1)/2)=2^{Omega_k(q^2)}. The augmented order satisfies N=Theta_k(q^(k+1)) since 2^D=(2^s_0)^k and the marker additions are O(q^2). Hence for every fixed k>=2 and arbitrarily large orders in this sequence there exists a single k-WL equivalence class containing at least

    2^{Omega_k(N^(2/(k+1)))}

pairwise nonisomorphic ordinary graphs. We do not assert this exponent is optimal or a lower bound for every order. More efficient code constructions could improve it; the exact count (4) holds for any supplied Phi satisfying the independence property. The explicit proof is independent of the random choices used for the source paper's edit-distance bounds.

## 5. Resource accounting, limitations and scientific transfer

With compact input Phi,f,g the exact isomorphism decision uses binary Gaussian elimination and matrix products on q and D, polynomially many bit operations and polynomial storage in their explicit sizes; the invariant uses (q-s)(q-s-1)/2 bits. A negative witness is a pair u,v in ker Phi for which u^T(f+g)v=1, checkable directly by matrix products. A positive witness is W satisfying (3). Both can be formed by the displayed elimination. No explicit N-vertex adjacency matrix, graph search or WL refinement needs to be performed in this restricted model. Constructing the actual full graph or writing a full vertex permutation costs at least its explicit output size and is not included in the decision bound. The graph formula and the marker rule can describe the isomorphism implicitly. The reduction also does not give a new general graph-isomorphism algorithm on arbitrary graphs; the common compact Phi and structural promise are essential. In particular it gives no new general upper bound on edit distance, domination or the maximal WL distinguishability dimension.

The primary source's Section 7 asks for optimal dependence of its logarithmic dimension bound on the edit-distance threshold and for the extremal normalized edit distance within floor(c ln n)-WL classes. Those source-defined questions remain separate. The present exact quotient classifies one explicit family, and its counting bound alone does not determine edit distance under arbitrary relabellings. Its scope is the replacement of global graph formation by a complete invariant on the actual dependency space, together with a constructive obstruction to local equivalence being complete. This is a transfer of the general sufficient-response research mechanism, not a solution of all WL-equivalence questions.

Antecedents: Pikhurko and Verbitsky, arXiv:2612.11574v1, Section 3, Lemma 7 and Remark 8, and their related work on the bijection game; classical alternating bilinear forms and elementary linear algebra over F_2; Vandermonde matrices and finite fields; standard graph-colour encoding by distinguishing marker gadgets. The translation criterion, restriction quotient, exact count and the combined uncoloured certificate are presented as working deductions from these ingredients. Compare with CFI-style twisting constructions and their isomorphism classifications before asserting priority. The result is not claimed to resolve a registered open problem. No numerical experiment, graph construction at scale, or proof-checker execution was performed.

Review requests: verify the derivation of constant coordinate shifts from any coloured isomorphism, the surjectivity/right-inverse argument in characteristic two without a nondegenerate restricted pairing, the exact marker degree separation, and the extension strategy for pebbles on markers and leaves. Check the quantitative exponent separately from the exact compact decision theorem.

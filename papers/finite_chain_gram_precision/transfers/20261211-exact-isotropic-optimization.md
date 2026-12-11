# Two exact isotropic optimization principles over finite chain rings

11 December 2026. A7 working mathematical note, independent review and priority audit pending. Continuation of edition 11 at commit a945c42a72accc8042ea181d5dc0f94666daa366. No computation, formal check, model or PDF build executed. This note separates two inequivalent objectives: the largest free rank of a totally bilinear-isotropic submodule, and the largest cardinality of an arbitrary such submodule. The second admits a polynomial formation algorithm with no enumeration; the first has a dimension-uniform finite-parameter decision and construction algorithm, even for arbitrarily many Smith scales.

## 1. Notation and antecedents

R is a finite commutative chain ring with uniformizer pi, length L and residue field k=F_q. I_j=pi^j R, with I_j=0 for j>=L. Write len M=log_q |M| for the composition length of a finite R-module M. A symmetric bilinear form on M is a map b:M×M→R linear in both arguments and invariant under interchange. An isotropic submodule C satisfies b(C,C)=0; this is a bilinear, not a quadratic refinement, condition. For free M, a primitive submodule has a basis independent modulo pi. Equivalently it is a free direct summand. In fact every free submodule of a free finite chain-ring module is primitive: an injective generator matrix cannot have a positive or zero Smith factor. For a symmetric matrix B on R^d define iota(B) to be the maximum rank of a primitive isotropic submodule.

We use ordinary Smith and symmetric unary/binary block elimination and the finite results of editions 7 and 11. In the mixed dyadic case 2=u pi^e with u a unit, 1<=e<L and kappa=2e+1. Edition 7's actual six-core theorem, edition 11's primitive pullback, low-scale plane cancellation and primitive isotropic lifting are the only nontrivial Gram-program prerequisites of the first algorithm. The second optimization principle below needs none of those core or lifting results. Arithmetic operations, valuations, ideal preimages, finite field arithmetic, input label costs and explicit basis/generator output are charged. We do not assume an efficient opaque encoding.

Related literature: the recursive code construction and enumeration of Yadav–Sharma, arXiv:2510.06082v1, arXiv:2510.06069v1, treats prescribed torsion-code chains and enumeration of codes in the standard ambient; part I §4 and its construction at §3–4 boundary were consulted. Such enumerations or prescribed-type lifting are different targets from maximum cardinality and maximum free rank for an arbitrary supplied bilinear Gram. The source of CSP-0019 is An–Kim–Liu–Luo, arXiv:2612.11326v1. Their shortest appended self-orthogonal extension is not the maximum self-orthogonal subcode target of this note. Classical isotropic reduction of finite bilinear/quadratic modules and orthogonal duality are antecedents, not a novelty claim. We give the following proofs directly; broader literature and priority remain to be checked.

## 2. Arbitrary-scale primitive isotropy via flexible parity correction

**Theorem 1 (exact two-parity formula).** Suppose R is mixed dyadic as above. Write an actual symmetric block decomposition of an active B of dimension d as

    B = ⊥_i pi^(a_i) U_i,
    a_i=2 alpha_i+t_i, t_i∈{0,1},

where U_i is a normalized unimodular unary/binary block at length L-a_i. For each block choose any compatible symmetric unimodular lift U'_i in R, meaning agreement modulo I_(L-a_i). Define

    P = ⊥_i pi^(t_i) U'_i,   D=diag(pi^(alpha_i)).

Repeat each diagonal exponent over its block. Then B=DPD and

    iota(B) = max_{all compatible choices} iota(P).                 (1)

Thus the primitive index of an arbitrary-scale form is computable with an attaining primitive basis in

    q^O(e+1) poly(d,L)

charged arithmetic time and space, with absolute polynomial exponents. The bound includes formation of a compatible maximizing sequence, but no classification, DVR, thickening, or enumeration of all original-scale subspaces.

**Proof, sufficient direction.** Given a primitive isotropic rank-s module W of P, complete a row basis to a basis of R^d and form a quotient map J with kernel W and d-s output coordinates. The kernel of x→xDJ has a primitive free submodule of rank at least s by rectangular Smith reduction (zero rows of the Smith diagonal). Its Gram in B vanishes since its image under D lies in W. This is the primitive pullback of edition 11, and is constructive even when D is not invertible.

**Necessary direction.** Let U be any primitive s×d isotropic row basis in B. Set alpha=max alpha_i, so 2alpha<L. The empty family is trivial. The primitive row map U has a right inverse J_0, formed by a unit minor. Put D'=diag(pi^(alpha-alpha_i)), so DD'=pi^alpha I. The row matrix UD has image containing pi^alpha R^s, as seen by multiplying by D'J_0. Thus its Smith exponents s_i are at most alpha. Form

    Q U D = Delta W,
    Delta=diag(pi^(s_i)),

with Q invertible and W primitive. Starting with any compatible P let C=WPW^t. From isotropy and B=DPD we get Delta C Delta=0, hence C_ij∈I_(L-s_i-s_j).

Set J=diag(pi^(alpha-s_i)) and A=D'J_0 Q^(-1). Then

    Delta W A = pi^alpha I = Delta J,
    D A = pi^alpha J_0 Q^(-1).

The i-th row of WA-J belongs to I_(L-s_i). Choose preimages under pi^(alpha-s_i) in I_(L-alpha); this gives WA=J(I+H) with H entrywise in I_(L-alpha). The inverse of I+H exists. For A'=A(I+H)^(-1), we have WA'=J exactly and DA' is entrywise in I_alpha. Choose symmetric K entrywise in I_(L-2alpha) with JKJ=-C; the required preimages exist independently in each symmetric entry by the indicated ideals. Define F=A' K A'^t. Then

    W F W^t=-C,
    D F D=0,

the latter because the entries of DA' lie in I_alpha and K lies in I_(L-2alpha). In particular W is exactly isotropic in P+F. This is a generalization of edition 11's flexible graph correction: it uses the right inverse of an arbitrary primitive starting row family, not the special diagonal source columns of a Gram graph. No nonunit is cancelled.

To return to block-diagonal compatible types, (DFD)_ij=0 implies F_ij∈I_(L-alpha_i-alpha_j) in original block coordinates. Since 2alpha_i+t_i<=L-1 and similarly for j, that precision is at least t_i+1 and t_j+1. Every pivot diagonal block of P+F is thus pi^t_i times a unimodular block with the prescribed normalized digits. To remove an off-diagonal block E in I_(L-alpha_i-alpha_j), use a promised preimage through pi^t_i and the normalized pivot inverse, giving an exact unit-triangular row congruence. Its Schur correction to block (j,k) has precision at least

    2L-alpha_i-alpha_j-alpha_i-alpha_k-t_i
      = L-alpha_j-alpha_k+(L-a_i)
      >= L-alpha_j-alpha_k+1.

Hence the required weighted ideals are preserved, including all prescribed normalized diagonal digits after removal of pi^t_j. Repeating produces an actual block-diagonal compatible parity form. Its invertible congruence transports W to a primitive isotropic rank-s family in that form. This proves necessity in (1). The argument works even at a_i=L-1.

**Finite algorithm and total cost.** For each original unary/binary normalized block keep the unique prescribed kappa-digit type when L-a_i>=kappa; otherwise enumerate only the symmetric unimodular residues modulo I_kappa extending the available digits. If L<kappa use precision L instead. Each block has at most q^(3kappa) choices. In the two parity groups use the actual six-core extraction and finite unimodular rigidity, at precision min(L,kappa). Record one actual representative and its basis trace for each equal core key, with the plane count determined by the processed dimension. Equal keys are actual congruences, so appending future blocks preserves exact coverage. There are at most (7q^(21kappa))^2 paired keys at every stage; the number of stages is polynomial in d. Choose full normalized representatives matching the original prescribed digits, using arbitrary higher digits only where compatible; matching kappa digits identify their unimodular isometry types by finite rigidity.

In each terminal parity difference split ordinary and scale-one hyperbolic planes and retain at most twelve core dimensions in total. Edition 11's exact cancellation lemma gives iota(P)=number of split planes+iota(core). Its proof uses that both coordinate axes of a scale-zero or scale-one plane cannot occur in the residue span of an isotropic family: their pairing would have valuation at most one, but all terms off the plane would have valuation at least two. Remove a row by eliminating the dual coordinate of an axis missing from that span, then project exactly. The core has Smith bound one. Decide its primitive isotropic rank by unit-minor charts at precision ell=min(L,2e+3): enumerate the free s(c-s) chart entries only to ceil(ell/2) digits, then solve the remaining square-zero correction equations by linear Smith elimination. Primitivity lifts to the full length by the finite primitive correction of edition 11, whose errors double in excess of 2(1+e). The cost is at most 13·2^12 q^(36(e+2)) times polynomial ring formation, including all requested residual ranks. Take the largest attained index among the terminal states. Restore the selected parity-plane axes, basis traces, and compatible normalized original block transports; pull the resulting primitive family back through D as above. This constructs at least the maximizing rank and cannot exceed iota(B) by (1).

If B has a zero block of dimension z, its index is z+iota(B_active). Indeed one can add all zero coordinates, and conversely eliminate the z zero-coordinate columns from any primitive isotropic row family by Smith, obtaining at least s-z primitive rows in the active coordinates. Thus the theorem includes singular symmetric forms and arbitrary dimensions. All operations stay in the supplied ring and its quotients. The parameter exponent is linear in e+1, independent of the number or multiplicities of occupied scales. Neither the finite-thickening argument nor the saturation-state bound of edition 10 is used.

**Application to free subcodes.** Given a free linear code with a generator basis G in a free ambient equipped with symmetric bilinear form T, compute B=GTG^t, apply (1), and map the returned primitive coefficient rows through G. This gives a largest-rank free self-orthogonal subcode of the given code. Conversely a free subcode gives primitive coefficient rows by Smith, so no larger rank is possible. This is not a criterion for prescribed torsion types, and does not determine the maximum cardinality among nonfree subcodes.

## 3. Maximum cardinality without parameter enumeration

The next theorem needs only residue characteristic two (including equal characteristic and length one). Let M be any finite R-module with symmetric bilinear b:M×M→R; let N=rad(b) and lambda=len(M/N). A submodule is called self-dual here if C=C^perp within M.

**Theorem 2 (length-only optimization).** Every inclusion-maximal isotropic R-submodule C of M has the same cardinality, namely

    len C = len M - ceil(lambda/2).                               (2)

In particular maximum cardinality depends only on the lengths of M and the radical, not on the isometry type. A self-dual submodule exists if and only if lambda is even; if lambda is odd every inclusion-maximal isotropic submodule has len(C^perp/C)=1. Every prescribed isotropic submodule can be extended to a maximum-cardinality one by polynomially many finite module operations.

For a supplied symmetric d×d Gram B on a free R-module, (2) becomes

    len C_max = dL - ceil( (sum_{i active} (L-a_i))/2 ),          (3)

where a_i are its Smith exponents. There is a direct mid-layer construction from symmetric block elimination and ONE residual field linear-algebra problem; neither the primitive index algorithm nor any enumeration is needed.

**Elementary duality.** For each cyclic module R/I_l, its dual Hom_R(R/I_l,R)=I_(L-l) has q^l elements. By Smith decomposition this gives |Hom_R(V,R)|=|V| for every finite module V. Furthermore every R-linear functional on a submodule extends to the whole module. For a submodule of a free module, choose Smith generators pi^s_i e_i. Their prescribed functional values belong to I_s_i because they are annihilated by pi^(L-s_i); divide each by the corresponding pi^s_i using a promised preimage, and assign arbitrary remaining coordinates. For a quotient of a free module, pull the functional back to the full preimage of the submodule and extend there; since it vanishes on the quotient kernel it descends. This proves the extension statement constructively without an abstract injectivity theorem.

**Proof of the maximum and maximality assertions.** In the nondegenerate module M/N the adjoint into its dual is injective and hence bijective by equality of cardinalities. Every maximal isotropic C contains N (otherwise add N). For submodules containing N, the preceding duality gives

    len C^perp = len M + len N - len C,
    (C^perp)^perp=C.

Indeed restriction of the perfect pairing to the submodule C/N realizes every functional there by the extension property. Consequently the pairing on V=C^perp/C is nondegenerate and len V=2len M-lambda-2len C. Maximality is equivalent to V having no nonzero vector of zero self-pairing, since any such vector generates an isotropic cyclic submodule and lifts to an isotropic enlargement of C.

If V has an element x of order pi^h with h>=2 (meaning pi^h x=0, pi^(h-1)x≠0), then y=pi^(h-1)x is nonzero and isotropic. In fact pi^h b(x,x)=0, and 2h-2>=h. Thus such an anisotropic V must be killed by pi. Its pairing takes values in I_(L-1), canonically identified with k after choosing the generator pi^(L-1). It is a nondegenerate symmetric k-bilinear form. Over the perfect field of characteristic two its diagonal norm is the square of a linear covector, so dimension at least two gives a nonzero zero-norm vector. Hence an anisotropic V has dimension at most one. Maximality now implies len V is either zero or one, determined by the parity of lambda in the above length identity. This proves (2), and proves existence and the precise defect assertions, since a finite isotropic module always extends to an inclusion-maximal one.

**Constructive extension of a given isotropic U.** First add N. Form the finite module V=U^perp/U by Smith with its induced bilinear pairing. If some Smith cyclic factor has length h>=2, take a generator x of such a factor and the nonzero class pi^(h-1)x; it is isotropic by the preceding annihilator argument. Otherwise V is a residual vector space and if its dimension is at least two solve the one linear norm-covector equation for a nonzero class. In dimension one, either take the whole space if the form vanishes, or stop if it does not; the nondegenerate invariant after adding N means only the latter case is possible. If V=0 stop. Lift the chosen class and add its cyclic submodule to U, then recompute the perpendicular quotient. Each step strictly increases len U, and there are at most len M steps. Perpendiculars, quotient presentations, cyclic generators and lifts are formed by linear systems over R, with polynomially many operations on the supplied generators, d and L. The final module is maximal and has the cardinality (2). This algorithm handles any prescribed isotropic U, not just U=0.

**Direct construction from a free Gram.** For the active blocks B_i=pi^(a_i)U_i of sizes n_i and a zero block, set t_i=L-a_i, and take

    U_mid = (⊕_i I_ceil(t_i/2)^(n_i)) ⊕ (entire zero block).

It is isotropic and its perpendicular in each active block is I_floor(t_i/2)^(n_i), since U_i is invertible. Thus U_mid^perp/U_mid consists of precisely the blocks with t_i odd, with one residue-field coordinate per row in such blocks. Their induced pairing into I_(L-1) has matrix C_mid=⊥_{t_i odd} bar U_i. This is a nondegenerate symmetric form over k of dimension c=sum_{t_i odd} n_i. Its maximum isotropic dimension is floor(c/2): if alternating, use symplectic elimination; otherwise restrict to the codimension-one kernel of the linear square-root norm covector. That restriction is alternating, its radical has dimension at most one by nondegeneracy of C_mid, and its maximal isotropic dimension is its radical dimension plus half its alternating rank. Parity of the alternating rank yields exactly floor(c/2) (including c=1). This supplies a basis by ordinary field elimination and inverse Frobenius, not by enumerating subspaces.

Take the preimage of that subspace in U_mid^perp, adding its lifts to generators of U_mid, and undo the original congruence. Its length is

    dL - sum_i n_i ceil(t_i/2) + floor(c/2)
      = dL - ceil(sum_i n_i t_i / 2).

This matches the global optimum (3), directly. For a possibly nonfree M supplied by generators and relations, pull its form back along a free presentation R^d→M. The pullback radical is exactly the preimage of N, so every maximum isotropic submodule contains the presentation kernel. Its image in M is an attaining submodule by (2). In particular for an arbitrary nonfree linear code supplied by generators in a symmetric ambient, compute their Gram, apply the construction and map the output generators through the code generator matrix. Smith on the presentation/actual generator matrix gives len M, and len(M/N) is the image length of the pullback Gram. All data and output generators are polynomial-sized; no full list of codewords is required.

## 4. Falsifiers and comparisons

- Over Z/8, B=[1] has primitive index zero (no unit square is zero) but a largest isotropic submodule {0,4} has size 2. Maximizing free rank and maximizing length are not the same objective.
- In the same ring B=[1]⊕[1] and [1]⊕[-1] have identical Smith exponents and hence equal maximum isotropic cardinalities by (3), but their primitive indices differ. In the first, any primitive isotropic row would require an odd square plus another square to vanish mod 8, which is impossible. In the second (1,1) is primitive isotropic. Hence lengths alone cannot replace the parity-core search of Theorem 1.
- B=[4] over Z/8 has primitive index zero, despite its positive scale; B=[4]⊕[-4] has a primitive isotropic rank-one family. The parity normalization of each block must retain actual compatible digits; for [4] all odd normalized lifts are compatible, but none is isotropic as a scalar primitive line. The edition-11 example [4] represented in [1] with normalized type [3] remains a falsifier of fixing arbitrary short representatives for a difference. Theorem 1 maximizes over compatible choices, not just one fixed choice.
- Residue characteristic two is essential to the length-only maximum formula. Over F_3 with Gram diag(1,1), no nonzero vector has norm zero, since two nonzero squares sum to 2, not zero. Its nondegenerate length is two but maximum isotropic dimension is zero. This also falsifies universal cardinality formula (2) for arbitrary residue characteristic.
- Theorem 2 concerns bilinear self-orthogonality. If an additional quadratic refinement must vanish, its restriction to the mid-layer or residual anisotropic quotient can impose extra conditions. For example in Z/4 the vector 2 is bilinearly isotropic in [1] but its lift of the squared norm modulo 8 is 4, not zero. Do not equate self-orthogonal with doubly-even self-dual codes.
- Primitive isotropy does not by itself solve arbitrary symmetric Gram representation: the graph must have surjective projection onto the source. The shallow obstruction S=[1], G=[4] over Z/8 remains. This note computes the primitive rank, not a constrained graph transversality invariant at arbitrary depth.
- No claimed bound on prescribed minimum distance, number of maximum codes, or uniform distribution over them follows from these optimization algorithms. Their outputs are one maximizing basis or generator list and its exact objective value.

Theorem 1 is a new transfer of flexible parity correction to a different primitive-subspace optimization problem, conditional only on the stated finite predecessor proofs. Theorem 2 is an independent elementary construction and exact length formula, with the classical duality and isotropic reduction antecedents credited. Both are author-side written proofs, not independent review or a priority announcement. The previous working manuscripts retain their review requirements; this note does not change any canonical problem status.

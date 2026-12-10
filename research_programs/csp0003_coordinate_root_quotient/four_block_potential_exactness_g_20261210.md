# CSP-0003: four-block exactness of the rank-two potential

10 December 2026.

Status: **WORKING_PROOF** at the stated scope.
- Independent review, a prior-art search and any formalization are pending. There is no Lean source.
- No computation, solver or proof assistant was used; every step is a hand derivation.
- CSP-0003 is not resolved, and no new deterministic algorithm is claimed (Remark 5.4).

## Summary

Let \(\Phi\) be the rank-two potential of Brakensiek, Chen, Dhar and Zhang [BCDZ, §5.2, eq. (3) with \(a=b=2\)] and \(r_P(E)=|E|-\Phi(E)\). Let \(r_{BR}(E)\) be the rank of the generic rank-two completion Jacobian on \(E\). BCDZ prove \(r_P\geq r_{BR}\). Their Remark 5.6 and the proof of their Lemma 5.18 show that the equality \(P=BR\) is the fragment of their Conjecture 5.5 that their conditional deterministic algorithm needs.

1. **Non-commutative form (Proposition 2.1).** For every edge set \(E\) there is an explicit matrix space \(\mathcal A_E\) with \(r_P(E)-r_{BR}(E)=\operatorname{ncrk}(\mathcal A_E)-\operatorname{crk}(\mathcal A_E)\). The potential is the shrunk-subspace (non-commutative) relaxation of the completion nullity.
2. **Four-subspace theorem (Theorem 3.1).** For at most four subspaces carrying independent generic points of the projective line, the tensor nullity equals the subspace potential. A projective normalization turns the problem into a Kronecker pencil. Every shrunk subspace of that pencil yields an explicit potential witness.
3. **Lines and saturation (Theorems 4.1 and 4.3).** The equality persists when any number of one-dimensional members is added, and after iterated pair saturation.
4. **Consequences (Corollaries 5.1–5.3).** \(r_P(E)=r_{BR}(E)\) whenever at most four columns of \(E\) have degree at least four. Supports of size at least four that occur twice or more do not count. Every counterexample to \(P=BR\) therefore needs at least five such columns.
5. **Sharpness (Proposition 6.1).** The five-subspace arrangement of [WN, §7] has nullity \(1\) and potential \(0\). So "four" cannot be replaced by "five" for arbitrary arrangements. Whether coordinate sections of a generic MDS code can realize such a gap is open.

## 1. Arrangements, nullity and potential

Throughout, \(F\) is a field of characteristic zero, \(V\) is a finite-dimensional \(F\)-vector space, and \(\mathcal U=(U_1,\dots,U_k)\) is a finite family of subspaces of \(V\) (repetitions allowed). Let \(s_1,\dots,s_k\) be algebraically independent over \(F\), \(L=F(s_1,\dots,s_k)\) and \(\xi_i=(1,s_i)\in L^2\). Define

\[
T_{\mathcal U}:\bigoplus_{i=1}^k U_i\otimes_F L\longrightarrow V\otimes_F L^2,\qquad (u_i)_i\longmapsto \sum_i u_i\otimes\xi_i .
\]

The **tensor nullity** is \(N(\mathcal U)=\dim_L\ker T_{\mathcal U}\). The **subspace potential** is

\[
P(\mathcal U)=\max_{Z\leq V} f_{\mathcal U}(Z),\qquad f_{\mathcal U}(Z)=\sum_{i=1}^k\dim(Z\cap U_i)-2\dim Z .
\]

Zero members contribute to neither quantity and may be discarded.

**Lemma 1.1.** \(N(\mathcal U)\geq P(\mathcal U)\).

*Proof.* For \(Z\leq V\), the map \(T_{\mathcal U}\) sends \(\bigoplus_i(Z\cap U_i)\otimes L\) into \(Z\otimes L^2\). Its kernel on that subspace therefore has dimension at least \(\sum_i\dim(Z\cap U_i)-2\dim Z\). \(\square\)

For \(W\leq V\), write \(\mathcal U/W\) for the family \(((U_i+W)/W)_i\) in \(V/W\), and put

\[
\delta_{\mathcal U}(W)=\dim_L\Bigl\{(u_i)\in\textstyle\bigoplus_i U_i\otimes L:\ \sum_i u_i\otimes\xi_i\in W\otimes L^2\Bigr\},
\]

\[
\sigma_{\mathcal U}(W)=\max_{Z\supseteq W}\Bigl[\sum_i\dim(Z\cap U_i)-2(\dim Z-\dim W)\Bigr].
\]

Thus \(\delta_{\mathcal U}(0)=N(\mathcal U)\) and \(\sigma_{\mathcal U}(0)=P(\mathcal U)\).

**Lemma 1.2.** For every \(W\leq V\),
\[
\delta_{\mathcal U}(W)=\sum_i\dim(U_i\cap W)+N(\mathcal U/W),\qquad \sigma_{\mathcal U}(W)=\sum_i\dim(U_i\cap W)+P(\mathcal U/W).
\]

*Proof.* The surjection \(\bigoplus_iU_i\to\bigoplus_i(U_i+W)/W\) has kernel \(\bigoplus_i(U_i\cap W)\), and the defining condition of \(\delta_{\mathcal U}(W)\) says exactly that the image lies in \(\ker T_{\mathcal U/W}\). This gives the first identity.

For the second, let \(Z\supseteq W\). The map \(Z\cap U_i\to (Z/W)\cap((U_i+W)/W)\) is onto with kernel \(U_i\cap W\). It is onto because, if \(u\in U_i\) and \(u+W\in Z/W\), then \(u\in Z\) since \(W\leq Z\). Finally, \(Z\mapsto Z/W\) is a bijection onto the subspaces of \(V/W\). \(\square\)

**Lemma 1.3 (rank-two dictionary).** Let \(E\subseteq[m]\times[n]\) and \(E_j=\{i:(i,j)\in E\}\). Let \(F=\mathbb Q(t_1,\dots,t_m)\) and

\[
C=\ker\begin{bmatrix}1&\cdots&1\\ t_1&\cdots&t_m\end{bmatrix}\leq F^m,\qquad V_j=C\cap F^{E_j},
\]

so that \(\dim V_j=\max(0,|E_j|-2)\). Then:
- the stress nullity of the generic rank-two completion Jacobian on \(E\) is \(N(V_1,\dots,V_n)\), computed in \(V=C\);
- \(\Phi(E)=P(V_1,\dots,V_n)\).

Hence \(r_{BR}(E)=|E|-N\) and \(r_P(E)=|E|-P\).

*Proof.* Nonzero rescalings of the generic factors multiply the stress coordinates by nonzero factors. So the factors may be taken to be \(X_i=(1,t_i)\) and \(Y_j=(1,s_j)\). A stress \(\omega\in L^E\) satisfies \(\sum_{i\in E_j}\omega_{ij}(1,t_i)=0\) for every column \(j\), i.e. \(\omega_{\cdot j}\in V_j\otimes L\). It also satisfies \(\sum_j\omega_{ij}(1,s_j)=0\) for every row \(i\), i.e. \(\sum_j\omega_{\cdot j}\otimes(1,s_j)=0\). So the stress space is \(\ker T_{(V_j)}\).

For the potential: after a nonzero column scaling, which preserves every coordinate subspace and every intersection dimension, a generic \([m,m-2]\) code is \(C\). For \(U\leq C\) one has \(U\cap F^{E_j}=U\cap V_j\), so the BCDZ objective is \(f_{(V_j)}\). \(\square\)

This dictionary is implicit in the line-section theorem of [WN].

## 2. Non-commutative form

Let

\[
\mathcal K=\ker\Bigl(\textstyle\bigoplus_iU_i\to V,\ (u_i)\mapsto\sum_iu_i\Bigr),\qquad \pi_i:\mathcal K\to V,\ (u_j)\mapsto u_i .
\]

Put \(\mathcal A_{\mathcal U}=\operatorname{span}_F\{\pi_1,\dots,\pi_k\}\leq\operatorname{Hom}_F(\mathcal K,V)\); note that \(\sum_i\pi_i=0\). For \(X\leq\mathcal K\), let \(\mathcal A(X)=\sum_i\pi_i(X)\).

**Proposition 2.1.**
- (a) \(N(\mathcal U)=\dim\mathcal K-\operatorname{rk}_L\bigl(\sum_is_i\pi_i\bigr)\).
- (b) \(P(\mathcal U)=\max_{X\leq\mathcal K}\bigl[\dim X-\dim\mathcal A(X)\bigr]\).

Consequently \(N-P=\operatorname{ncrk}(\mathcal A_{\mathcal U})-\operatorname{crk}(\mathcal A_{\mathcal U})\geq0\). Here \(\operatorname{crk}\) is the generic (commutative) rank, and \(\operatorname{ncrk}(\mathcal A)=\dim\mathcal K-\max_X[\dim X-\dim\mathcal A(X)]\) is the shrunk-subspace expression for the non-commutative rank [FR].

*Proof.* (a) We have \(\sum_iu_i\otimes(1,s_i)=(\sum_iu_i,\ \sum_is_iu_i)\). This vanishes iff \((u_i)\in\mathcal K\otimes L\) and \(\sum_is_i\pi_i(u)=0\).

(b), lower bound. Given \(Z\leq V\), let \(X=\mathcal K\cap\bigoplus_i(Z\cap U_i)\). The sum map \(\bigoplus_i(Z\cap U_i)\to Z\) has kernel \(X\), so \(\dim X\geq\sum_i\dim(Z\cap U_i)-\dim Z\). Since \(\mathcal A(X)\leq Z\), this gives \(\dim X-\dim\mathcal A(X)\geq f(Z)\).

(b), upper bound. Given \(X\leq\mathcal K\), let \(Z=\mathcal A(X)\), so that \(\pi_i(X)\leq Z\cap U_i\). The sum map \(\bigoplus_i\pi_i(X)\to Z\) is onto, and its kernel contains \(X\). Hence \(\sum_i\dim(Z\cap U_i)\geq\dim Z+\dim X\), that is, \(f(Z)\geq\dim X-\dim\mathcal A(X)\). \(\square\)

By Lemma 1.3, every edge set \(E\) has the space \(\mathcal A_E:=\mathcal A_{(V_j)}\), and

\[
r_P(E)-r_{BR}(E)=\operatorname{ncrk}(\mathcal A_E)-\operatorname{crk}(\mathcal A_E).
\]

So \(P=BR\) on \(E\) is Edmonds' question (whether commutative rank equals non-commutative rank) for one explicit space. Two known cases follow at once.
- If every \(V_j\) has dimension at most one, \(\mathcal A_E\) is spanned by maps of rank at most one, and \(\operatorname{crk}=\operatorname{ncrk}\) [Lov]. This recovers the line-section exactness of [WN].
- If at most three members are nonzero, \(\mathcal A\) is spanned by two maps, i.e. it is a pencil, and \(\operatorname{crk}=\operatorname{ncrk}\) by Fact K below. This recovers the three-subspace identity \(N=P=\dim(U_1\cap U_2\cap U_3)\) of [WN].

A connection between non-commutative rank and the \(a=1\) case is recorded in [BCDZ, Remark 5.6]. Deterministic polynomial-time algorithms for non-commutative rank over \(\mathbb Q\) exist [GGOW, IQS]. Here the coefficients lie in \(\mathbb Q(t_1,\dots,t_m)\), and no transfer of those algorithms is claimed.

**Fact K (Kronecker).** Let \(A,B:Y\to Z\) be linear maps over an algebraically closed field \(\overline F\), and let \(\lambda\) be transcendental over \(\overline F\). Then

\[
\dim\ker(A+\lambda B)=\max_{S\leq Y}\bigl[\dim S-\dim(AS+BS)\bigr].
\]

*Reason.* The map \(A+\lambda B\) sends every \(S\) into \(AS+BS\), which gives "\(\geq\)". For equality, use Kronecker's canonical form [Gan, Ch. XII]. The pencil is strictly equivalent to a direct sum of \(\varepsilon\times(\varepsilon+1)\) blocks \(L_\varepsilon\), transposed blocks \(L_\eta^{\mathsf T}\) and a regular pencil. Its generic nullity is the number of blocks \(L_\varepsilon\). The sum \(S\) of their column spaces has \(\dim S-\dim(AS+BS)\) equal to that number. \(\square\)

## 3. Four subspaces

**Theorem 3.1.** If \(k\leq4\), then \(N(\mathcal U)=P(\mathcal U)\).

*Proof.* Pad with zero members so that \(k=4\). By Lemma 1.1 it suffices to prove \(N\leq P\).

*Normalization.* The vectors \(\xi_1,\xi_2,\xi_3\) are pairwise independent. Write \(\xi_3=c_1\xi_1+c_2\xi_2\) with \(c_1,c_2\in L^\times\), and let \(g\in GL_2(L)\) send \(c_1\xi_1\mapsto(1,0)\) and \(c_2\xi_2\mapsto(0,1)\). Then \(g\xi_3=(1,1)\) and \(g\xi_4=\alpha(1,\lambda)\) with \(\alpha\neq0\) and

\[
\lambda=\frac{(s_4-s_1)(s_3-s_2)}{(s_4-s_2)(s_3-s_1)}\notin\{0,1\}.
\]

Over \(F(s_1,s_2,s_3)\), \(\lambda\) is a non-constant rational function of \(s_4\), so it is transcendental over \(F\). Apply the automorphism \(\mathrm{id}\otimes g\) of \(V\otimes L^2\), and rescale the summands \(U_1,U_2,U_4\) of the domain. This gives \(N=\dim\ker T'\), where

\[
T'(u_1,u_2,u_3,u_4)=\bigl(u_1+u_3+u_4,\ u_2+u_3+\lambda u_4\bigr)\in V_L\oplus V_L .
\]

*Pencil.* \(T'(u)=0\) iff \(u_1=-(u_3+u_4)\) and \(u_2=-(u_3+\lambda u_4)\). Projecting to \((u_3,u_4)\) identifies \(\ker T'\) with the set of \((c,d)\in(U_3\times U_4)_L\) such that \(c+d\in(U_1)_L\) and \(c+\lambda d\in(U_2)_L\). Put

\[
Y=\{(c,d)\in U_3\times U_4:\ c+d\in U_1\},\qquad \psi_0(c,d)=c+U_2,\quad \psi_1(c,d)=d+U_2\qquad(Y\to V/U_2).
\]

\(Y\) is defined over \(F\), and kernels commute with field extension. So \(N=\dim\ker(\psi_0+\lambda\psi_1)\).

*Shrunk subspace.* \(\lambda\) is also transcendental over \(\overline F\). By Fact K there is \(S\leq Y_{\overline F}\) with \(\dim S-\dim(\psi_0S+\psi_1S)=N\).

*Witness.* Let \(p_3(c,d)=c\), \(p_4(c,d)=d\), \(\sigma(c,d)=c+d\) and \(Z=p_3(S)+p_4(S)\leq V_{\overline F}\). Then \(\psi_0S+\psi_1S=(Z+U_2)/U_2\), so \(\dim(\psi_0S+\psi_1S)=\dim Z-\dim(Z\cap U_2)\). Also \(Z\cap U_3\supseteq p_3(S)\), \(Z\cap U_4\supseteq p_4(S)\), and \(Z\cap U_1\supseteq\sigma(S)\); the last holds because \(S\leq Y_{\overline F}\). Hence

\[
f_{\mathcal U}(Z)-N\ \geq\ \bigl[\dim p_3S+\dim p_4S-\dim Z\bigr]+\bigl[\dim\sigma(S)-\dim S\bigr]
=\dim(p_3S\cap p_4S)-\dim(S\cap\ker\sigma).
\]

The map \(S\cap\ker\sigma\to p_3S\cap p_4S\), \((c,-c)\mapsto c\), is injective. So \(f_{\mathcal U}(Z)\geq N\), and \(P_{\overline F}(\mathcal U)\geq N\).

*Descent.* By Lemma 3.2, \(P_F(\mathcal U)=P_{\overline F}(\mathcal U)\). \(\square\)

**Lemma 3.2.** The potential does not change under extension of scalars to \(\overline F\).

*Proof.* \(f\) is supermodular on subspaces. Indeed, \(\dim\) is modular, and

\[
\dim((X+Y)\cap U)+\dim(X\cap Y\cap U)\geq\dim(X\cap U)+\dim(Y\cap U),
\]

because the left side minus \(\dim(X\cap Y\cap U)\) is at least \(\dim((X\cap U)+(Y\cap U))\) [BCDZ, Claim 5.7]. So maximizers are closed under sums, and there is a largest maximizer \(Z^*\).

Every \(\tau\in\operatorname{Aut}(\overline F/F)\) preserves each \(U_i\otimes\overline F\) and all dimensions. So \(\tau(Z^*)\) is a maximizer, hence contained in \(Z^*\), hence equal to it. The reduced row-echelon basis of \(Z^*\) is therefore \(\tau\)-fixed for every \(\tau\). Since \(\operatorname{char}F=0\), its entries lie in \(F\), and \(Z^*\) is defined over \(F\). \(\square\)

**Remark 3.3.** For \(k=3\) the same normalization gives \(T'(u)=(u_1+u_3,\ u_2+u_3)\) with no parameter left, and \(N=\dim(U_1\cap U_2\cap U_3)\). For \(k\) members, normalization leaves \(k-3\) cross-ratios, so \(k=4\) is exactly the one-parameter (pencil) case. This parallels the tame/wild boundary between four and five subspaces [GP], which is not used here.

## 4. Lines and pair saturation

**Theorem 4.1.** If all but at most four members of \(\mathcal U\) have dimension at most one, then \(N(\mathcal U)=P(\mathcal U)\).

*Proof.* Write the one-dimensional members as \(Fx_r\) (\(r\in R\)) with points \((1,u_r)\). Write the other members as \(\mathcal U'=(U_1,\dots,U_k)\), \(k\leq4\), with points \(\xi_i\). Let

\[
L_0=F(s_1,\dots,s_k),\qquad H=\sum_iU_i\otimes\xi_i\leq V\otimes L_0^2,\qquad Q=(V\otimes L_0^2)/H,
\]

and put \(a_r=[x_r\otimes(1,0)]\) and \(b_r=[x_r\otimes(0,1)]\) in \(Q\). Then

\[
\operatorname{rk}T_{\mathcal U}=\dim H+\operatorname{rk}\{a_r+u_rb_r:\ r\in R\}.
\]

*Generic-scalar step.* The \(u_r\) are independent over \(L_0\). Expanding a maximal minor multilinearly gives distinct square-free monomials \(\prod_{r\in B}u_r\). So the rank on the right is the largest \(|J|\) such that, choosing one of \(a_r,b_r\) for each \(r\in J\), the chosen vectors can be independent.

*Matroid intersection.* By Edmonds' matroid intersection theorem with the partition into pairs [Edm], this largest \(|J|\) equals

\[
\min_{T\subseteq R}\bigl[\operatorname{rk}\{a_r,b_r:r\in T\}+|R\setminus T|\bigr];
\]

an optimal set in Edmonds' formula may be taken to be a union of pairs.

*Evaluation.* Let \(W_T=\operatorname{span}\{x_r:r\in T\}\). Then

\[
\operatorname{rk}\{a_r,b_r:r\in T\}=2\dim W_T-\dim((W_T\otimes L_0^2)\cap H),
\]

\[
\dim((W_T\otimes L_0^2)\cap H)=\delta_{\mathcal U'}(W_T)-N(\mathcal U'),\qquad \dim H=\sum_i\dim U_i-N(\mathcal U').
\]

Therefore

\[
N(\mathcal U)=\max_{T\subseteq R}\bigl[|T|-2\dim W_T+\delta_{\mathcal U'}(W_T)\bigr].
\]

*Potential side.* Group potential candidates \(Z\) by \(T_Z=\{r:x_r\in Z\}\), so that \(W_{T_Z}\leq Z\). This gives

\[
P(\mathcal U)=\max_{T\subseteq R}\bigl[|T|-2\dim W_T+\sigma_{\mathcal U'}(W_T)\bigr].
\]

*Conclusion.* By Lemma 1.2, \(\delta_{\mathcal U'}(W)-\sigma_{\mathcal U'}(W)=N(\mathcal U'/W)-P(\mathcal U'/W)\). This is zero by Theorem 3.1, since \(\mathcal U'/W\) has at most four members. \(\square\)

**Lemma 4.2 (pair saturation).** Let \(\Omega=\sum_{i<j}(U_i\cap U_j)\) over all pairs of members, and \(\kappa=\sum_i\dim(U_i\cap\Omega)-2\dim\Omega\). Then

\[
N(\mathcal U)=\kappa+N(\mathcal U/\Omega),\qquad P(\mathcal U)=\kappa+P(\mathcal U/\Omega).
\]

*Proof.* Nullity. Let \(D=\bigoplus_i(U_i\cap\Omega)\otimes L\). The map \(T\) sends \(D\) into \(\Omega\otimes L^2\), and onto it, because

\[
(U_i\cap U_j)\otimes\xi_i+(U_i\cap U_j)\otimes\xi_j=(U_i\cap U_j)\otimes L^2 .
\]

Apply the snake lemma to \(D\) inside the domain and \(\Omega\otimes L^2\) inside the target. Since \(T|_D\) is onto, \(\dim\ker T=\dim\ker(T|_D)+\dim\ker\overline T\). Here \(\overline T=T_{\mathcal U/\Omega}\), since \(U_i/(U_i\cap\Omega)\cong(U_i+\Omega)/\Omega\), and \(\dim\ker(T|_D)=\dim D-2\dim\Omega=\kappa\).

Potential. Add \(I=U_i\cap U_j\) to any \(Z\), and let \(d=\dim((Z+I)/Z)\). By the modular law, \(\dim(Z\cap U_i)\) and \(\dim(Z\cap U_j)\) each rise by \(d\), while \(\dim Z\) rises by \(d\). So \(f\) does not decrease, and some maximizer contains \(\Omega\). For \(Z\supseteq\Omega\), Lemma 1.2 gives \(f_{\mathcal U}(Z)=\kappa+f_{\mathcal U/\Omega}(Z/\Omega)\). \(\square\)

**Theorem 4.3.** Let \(\Omega_0=0\) and

\[
\Omega_{t+1}=\Omega_t+\sum_{i<j}\bigl((U_i+\Omega_t)\cap(U_j+\Omega_t)\bigr),
\]

with stable value \(\Omega_\infty\). If at most four members of \(\mathcal U/\Omega_\infty\) have dimension at least two, then \(N(\mathcal U)=P(\mathcal U)\).

*Proof.* Apply Lemma 4.2 to \(\mathcal U/\Omega_t\) for successive \(t\). Each step shifts \(N\) and \(P\) by the same constant. Then apply Theorem 4.1 to \(\mathcal U/\Omega_\infty\). \(\square\)

## 5. Rank-two completion

**Corollary 5.1.** If at most four columns of \(E\subseteq[m]\times[n]\) have \(|E_j|\geq4\), then \(r_P(E)=r_{BR}(E)\). Equivalently, every edge set with \(r_P(E)>r_{BR}(E)\) has at least five columns of degree at least four.

*Proof.* Combine Lemma 1.3 and Theorem 4.1, using \(\dim V_j\leq1\) when \(|E_j|\leq3\). \(\square\)

**Corollary 5.2 (repeated supports).** If at most four supports of size at least four occur exactly once among the columns of \(E\), then \(r_P(E)=r_{BR}(E)\). More generally, the conclusion holds whenever at most four members of \((V_j)/\Omega_\infty\) have dimension at least two.

*Proof.* Two columns with the same support have the same section. That section lies in \(\Omega_1\), so both images vanish modulo \(\Omega_\infty\). Apply Theorem 4.3. \(\square\)

As equality statements, Corollary 5.2 contains the two-block, repeated-type and mixed theorems of [WN, §§9.8–9.9]. [WN] also gives deterministic algorithms for those classes; such algorithms are not claimed here for the larger classes.

**Corollary 5.3 (coloured core).** The coloured coordinate-root core of [WN, §§9.10–9.11] is the arrangement formed by:
- the residual lines \(x_r\);
- the owner coordinate blocks \(K^{A_i}\).

All of these carry independent points, and its completion nullity is \(q-\operatorname{rank}C_\chi\), with \(q\) the number of residual lines. Suppose at most four owner blocks have size at least two. Then, by Theorem 4.1, \(q-\operatorname{rank}C_\chi\) equals the residual potential \(\Phi_\chi\).

- This extends the one-dimensional-owner theorem of [WN, §9.11], as an equality statement.
- For at most four higher-dimensional colours, it answers the question left open there.
- Transferring the equality to the full instance uses the pair-saturation reduction of [WN, §9.10]. This note re-verifies that reduction only to the extent of Lemma 4.2.

**Remark 5.4 (no new algorithm).** The dictionary of Lemma 1.3 holds verbatim for a tensor code \(C_1\otimes C_2\) with \(C_2\) a generic \([N',N'-2]\) code. The nullity of a pattern is \(N\) of the arrangement of coordinate sections of \(C_1\), and the weight-two potential is its \(P\).

The proof of [BCDZ, Lemma 5.18] uses the equality of potential and generic matroid twice.
- The first use concerns \(E\) itself. Theorem 4.3 covers it under the hypothesis of Corollary 5.2.
- The second use concerns the transposed \((1,t)\)-scaled pattern, with a row code of codimension \(2t+mn\) and \(t=2m^2n\).

In the second use, a row of degree \(d\geq3\) becomes a member of dimension \(t(d-2)-mn\geq2\). Theorem 4.1 then needs at most four rows of degree at least three. Deleting vertices of degree at most two removes only edges that carry no stress. After that deletion, such a pattern has at most four rows, which lies in the range \(m-a\leq3\) already handled deterministically [BCDZ, Remark 5.6].

With saturation (Theorem 4.3), the two hypotheses together are less transparent. It has not been determined whether they define a class beyond known deterministic algorithms, and no such class is claimed.

## 6. Five subspaces: a gap

**Proposition 6.1.** Let \(W=U\oplus V\) with \(U=V=F^3\) and basis \(e_1,e_2,e_3\). Put

\[
A_1=0\oplus V,\qquad A_2=U\oplus0,\qquad G_j=\{(d,\Lambda_jd):d\in D_j\}\quad(j=1,2,3),
\]

where \(D_1=\langle e_2,e_3\rangle\), \(D_2=\langle e_1,e_3\rangle\), \(D_3=\langle e_1,e_2\rangle\), and

\[
\Lambda_1e_2=e_3,\ \Lambda_1e_3=-e_2;\qquad \Lambda_2e_1=e_3,\ \Lambda_2e_3=e_1;\qquad \Lambda_3e_1=e_2,\ \Lambda_3e_2=-e_1 .
\]

This is the arrangement with \(V_3^-\) in [WN, §7]. For \(\mathcal U=(A_1,A_2,G_1,G_2,G_3)\), \(N(\mathcal U)=1\) and \(P(\mathcal U)=0\). Equivalently, \(\operatorname{crk}\mathcal A_{\mathcal U}=5<6=\operatorname{ncrk}\mathcal A_{\mathcal U}\).

*Proof that \(N=1\).* Take points \((1,0),(0,1),(1,s_1),(1,s_2),(1,s_3)\). In a kernel element the components in \(A_1\) and \(A_2\) are determined by the \(d_j\in D_j\). The \(d_j\) are subject to \(\sum_jd_j=0\) and \(\sum_js_j\Lambda_jd_j=0\). Parametrize the first condition by

\[
d_1=x_2e_2+x_3e_3,\qquad d_2=x_1e_1-x_3e_3,\qquad d_3=-x_1e_1-x_2e_2 .
\]

The second condition becomes the nonzero skew-symmetric system

\[
\begin{bmatrix}0&s_3&-s_2\\-s_3&0&-s_1\\ s_2&s_1&0\end{bmatrix}x=0,
\]

which has rank two [WN, §7].

*Proof that \(P=0\): reduction.* Use Proposition 2.1(b). Here \(\mathcal K\cong D_1\times D_2\times D_3\), because the components in \(A_1,A_2\) are determined. For \(X\leq\mathcal K\), let \(\Delta_j\) be the projection of \(X\) to \(D_j\), and put

\[
R_\Delta=\Bigl\{(\delta_j)\in\textstyle\prod_j\Delta_j:\ \sum_j\delta_j=0\Bigr\},\qquad \tau(d)=\sum_j\Lambda_jd_j .
\]

The graph components show that \(\mathcal A(X)\) projects onto \(\sum_j\Delta_j\) in \(U\). The graph components together with \(\pi_{A_1}\) show that \(\mathcal A(X)\cap(0\oplus V)\supseteq0\oplus(\tau(X)+\tau(R_\Delta))\). Since \(\dim X\leq\sum_j\dim\Delta_j=\dim\sum_j\Delta_j+\dim R_\Delta\),

\[
\dim X-\dim\mathcal A(X)\leq\dim(R_\Delta\cap\ker\tau)-\Bigl(\textstyle\sum_j\dim\Delta_j-\dim X\Bigr).
\]

Now \(R_\Delta\cap\ker\tau\) lies in the kernel of the system above at \(s=(1,1,1)\). That kernel is spanned by \(x^*=(-1,1,1)\), i.e. by \(d^*=(e_2+e_3,\ -e_1-e_3,\ e_1-e_2)\). So the defect is at most \(0\) unless \(X=\prod_j\Delta_j\) with \(d^*_j\in\Delta_j\) for every \(j\).

*Proof that \(P=0\): the remaining case.* Suppose \(X=\prod_j\Delta_j\) with every \(d^*_j\in\Delta_j\). Then \(\mathcal A(X)=\sum_j\Delta_j\oplus\sum_j\Lambda_j\Delta_j\), and each \(\Delta_j\) is either \(\langle d^*_j\rangle\) or \(D_j\). Let \(\kappa\) be the number of \(j\) with \(\Delta_j=D_j\).
- For \(\kappa=0\), \(\sum_j\Delta_j\) and \(\sum_j\Lambda_j\Delta_j=\langle e_3-e_2,\ -e_1-e_3,\ e_1+e_2\rangle\) are both two-dimensional, so the defect is \(3-2-2=-1\).
- For \(\kappa\geq1\), \(\sum_j\Delta_j=U\) and \(\sum_j\Lambda_j\Delta_j=V\).

The defect is therefore \(-1,-2,-1,0\) for \(\kappa=0,1,2,3\). \(\square\)

**Consequences of Proposition 6.1.**
- Theorem 3.1 fails for five members.
- Theorem 4.1 cannot be extended from four to five arbitrary members.

For rank-two completion, the original members before saturation are coordinate sections of a generic \([m,m-2]\) MDS code. Their images after pair saturation need not be coordinate sections of another code. In particular, the five-block abstract gap above is not a counterexample in the completion model. The companion note [Affine-cluster coloured rank](affine_cluster_colored_rank.md) proves a direct obstruction to realizing such a gap with five original pairwise-disjoint sections and no additional nonzero sections; it also treats a genuine cyclic class with arbitrarily many surviving coordinate owner blocks. Whether a general coordinate-section arrangement can realize a gap remains open. By Corollary 5.2, any gap requires at least five surviving sections of dimension at least two.

## 7. Scope

**Proved here, as written arguments:**
- Proposition 2.1;
- Theorem 3.1, using Kronecker's canonical form;
- Theorems 4.1 and 4.3, using Edmonds' intersection theorem and the generic-scalar expansion;
- Corollaries 5.1 and 5.2;
- Corollary 5.3, as an equality for the coloured core;
- Proposition 6.1.

**Not claimed:**
- a deterministic polynomial-time test for any new class;
- the equality \(P=BR\) in general;
- a resolution of CSP-0003;
- novelty. No prior-art search beyond the cited sources was made, and these statements may be known in the theory of matrix pencils, subspace quadruples or non-commutative rank.

Corrections are welcome.

## References

- [BCDZ] J. Brakensiek, Y. Chen, M. Dhar, Z. Zhang, *From Random to Explicit via Subspace Designs With Applications to Local Properties and Matroids*, arXiv:2510.13777v1, §5. Used: eq. (3), Claim 5.7, Lemmas 5.8–5.10 and 5.18, Remark 5.6.
- [Edm] J. Edmonds, Matroid intersection, *Annals of Discrete Mathematics* 4 (1979), 39–49.
- [FR] M. Fortin, C. Reutenauer, Commutative/noncommutative rank of linear matrices and subspaces of matrices of low rank, *Séminaire Lotharingien de Combinatoire* 52 (2004), B52f.
- [Gan] F. R. Gantmacher, *The Theory of Matrices*, Vol. II, Chapter XII, Chelsea, 1959.
- [GGOW] A. Garg, L. Gurvits, R. Oliveira, A. Wigderson, Operator scaling: theory and applications, *Foundations of Computational Mathematics* 20 (2020).
- [GP] I. M. Gelfand, V. A. Ponomarev, Problems of linear algebra and classification of quadruples of subspaces in a finite-dimensional vector space, *Colloquia Mathematica Societatis János Bolyai* 5 (1972).
- [IQS] G. Ivanyos, Y. Qiao, K. V. Subrahmanyam, Constructive non-commutative rank computation is in deterministic polynomial time, *Computational Complexity* 27 (2018).
- [Lov] L. Lovász, Singular spaces of matrices and their application in combinatorics, *Boletim da Sociedade Brasileira de Matemática* 20 (1989).
- [WN] Working note *Exact three-exception quotient formula with affine-motion correction*.
  - File: `research_programs/csp0003_coordinate_root_quotient/three_exception_affine_correction.md`.
  - Location: branch `research/e5-csp0003-duplicated-sections-20261210`, commit `aa4151d`.
  - Used: §7 and §§9.8–9.11, and in the accompanying manuscript `papers/three_exception_affine_correction/main.tex` the line-section theorem and the three-subspace lemma.

Provenance: AI-assisted earlier working note, revised for publication with a scoped author-side mathematical recheck and a correction distinguishing original sections from quotient images. Independent review remains pending.

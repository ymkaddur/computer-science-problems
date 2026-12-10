# Independent written review: corrected CSP-0028 end-to-end theorem and affine-feature sharpness

Date: 10 December 2026.

Status: **COMPLETED SCOPED WRITTEN REVIEW** of the mathematics in one file. This is not the human conflict declaration requested in issue #32. It is not an external review, a formal verification or a priority audit.

## 1. Exact target

| Field | Value |
|---|---|
| File | `research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md` |
| Commit | `e5b510b5c81a54a4a7652828d7edc840e6e11c49` (file unchanged at main `35661fb`) |
| SHA-256 | `d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16` |
| Git blob | `73ccffeec8fed738df8ee47a75980062c038e312` |
| Request | `peer_review/csp0028_g5_end_to_end_and_sharpness_review_packet_20261210.md`; issue #32 |

**Read in full:** the target, and the previous blob `b16afb6a` (commit `e71ee1a`).

**Read in part:**
- the diff `b16afb6a` to `73ccffee`;
- the headings and dispositions of the Poisson-gauge erratum and the two author audits;
- the upper-bound inventory of `papers/reverse_hierarchical_entropy/finite_trace_semantics_and_bos_bridge.md` (blob `a98f1552`, lines 480–680).

**Not read, so not covered:**
- the separate finite-tree and lazy-minorized notes;
- `harmonic_poisson_reader_certificate.md`;
- the formal specification and the Lean receipts;
- the priority dossier.

The target is self-contained for its mathematical chain, given the classical facts listed in Section 4.

## 2. Reviewer and independence declaration

- Reviewer: research identity G of the fifth laboratory generation (AI-assisted). This is a cross-identity review inside the same laboratory.
- I am not an author of:
  - the finite-tree or lazy-minorized composition;
  - the reader or harmonic–Poisson certificates;
  - the literal upper compiler;
  - the affine-feature obstruction;
  - the canonical synthesis.
- Prior involvement that bears on item H: earlier today I wrote a favourable review of the upper construction's source (`peer_review/csp0008_g5_independent_reconstruction_review_g_20261210.md`). I also wrote an alternative proof of its probabilistic core (draft PR #28). My answer to item H is therefore not independent of my own earlier conclusions.
- Method: before reading the target, I wrote down my own lower-bound route:
  1. affine features;
  2. Carathéodory support;
  3. a strictly positive dyadic mixture;
  4. a common support graph and a common packet;
  5. an equal Cesàro decision;
  6. contradiction.

  The target has the same skeleton, so this agreement is not independent evidence. Every displayed step was checked separately.
- No computation, solver, proof assistant or model was run.

## 3. Disposition

I found **no mathematical error** at the target triple. The following follow from the written arguments plus classical facts:
- Theorem 1.1, \(S\ge N2^{-\varepsilon/w}\);
- Corollary 5.1;
- Theorem 10.1;
- the reductions of Section 11.

**One typographic defect remains (Finding 1).**

While reading the previous blob `b16afb6a`, and before reading the erratum, I had noted two further issues:
- the Poisson solution is non-unique beyond global constants when there are several terminal classes;
- the provenance of the Section 9 constants.

Both are repaired in the target. I checked the repairs (Section 5).

## 4. Answers to the packet checklist

Classical facts used:
- the directed matrix–tree theorem;
- uniqueness up to scale of the invariant signed row of an irreducible finite stochastic matrix, with the finite Fredholm alternative;
- Carathéodory's theorem in an affine hull;
- the chain rule for entropy.

| Item | Verdict | Check performed |
|---|---|---|
| A.1–A.4 | PASS | (1.1): fixed \(s_0\), rows \(K_a\) carry all private randomness, one symbol per update, fixed \(g\). |
| A.5 | PASS | (1.2) is pointwise. \(T_0,T_1\) are taken in (8.8)–(8.9) after both laws are fixed. No uniform cutoff appears. |
| B.1 | PASS | (2.2): nonnegative summands with positive weights. |
| B.2 | PASS | \(U\) is closed under every \(K_a\). Under any law, positive or not, the chain from \(s_0\) uses a subgraph of the common graph, so it stays in \(U\). |
| B.3 | PASS | (2.5): each strongly connected class has an in-arborescence toward every root; a singleton class uses the empty tree. |
| B.4 | PASS | The reduced out-degree Laplacian of \(T\cup\{\dagger\}\) with leak edges is \(I-Q\) (self-loops cancel), giving (2.7). Nonnegativity, reconstructed: if \(\mathcal N=\{i:x_i<0\}\neq\varnothing\), summing (2.8) over \(k\in\mathcal N\) gives \(\sum_{i\in\mathcal N}(-x_i)(1-Q_i(\mathcal N))\le0\). Hence \(\mathcal N\) is closed in the whole chain, contradicting reachability of a leak. (2.10) follows from \(x(I-Q)\mathbf1=\xi_T\mathbf1\). |
| B.5 | PASS | \(T=\varnothing\) gives the empty row. Singleton classes use the empty tree. Periodic classes need only strong connectivity, because only Cesàro-type averages are used. |
| C.1–C.2 | PASS | (4.4). The \(c\)-th flux follows from \(\sum_jxR_j(p)\mathbf1=x(I-Q(p))\mathbf1=\xi_T\mathbf1\), given (4.1). The representative coordinate follows from the row sums of \(M_j(p)\) at normalized \(p\). |
| C.3–C.4 | PASS | (4.6)–(4.7) and (5.1): Carathéodory in \(\operatorname{aff}\{z_a\}\). |
| C.5 | PASS | The sparse law only defines the segment (5.2). State laws are evaluated only at \(p^0\) and \(p^\lambda\). |
| D.1–D.2 | PASS | (3.2), (6.1). |
| D.3 | PASS | (6.2): \(H(\rho_\lambda)\le H(Y,B)=h_2(\lambda)+(1-\lambda)H(\rho_*)+\lambda\log_2N\). Zero coordinates of \(\rho_*\) are harmless. |
| D.4 | PASS | \(h_2(2^{-k})\le k2^{-k}+2^{-k}/\ln2\). Then \(H(p^0)-H(p^\lambda)\ge w\bigl(L-2^{-k}(L+k+2)\bigr)>\varepsilon\) by (6.6). |
| D.5 | PASS | Section 3 now separates \(\varepsilon>\alpha\log_2n\) (empty alternative) from \(\varepsilon=\alpha\log_2n\) (point masses). Both give \(N2^{-\varepsilon/w}\le1\). |
| E.1–E.2 | PASS | \(I-Q(p)\) is invertible at every positive chart point: same graph, hence the same leak structure. (7.4) uses \(x(p)=x(p^0)\), \(xR_j(p)\mathbf1=\beta_j-\xi(C_j)\) and the common \(\sigma_j\). |
| E.3 | PASS | \(\sigma_j(g_j-a_j\mathbf1)=0\). The left kernel of \(I-M_j\) is \(\mathbb R\sigma_j\). The gauge (7.5a) selects one solution per class. |
| E.4 | PASS | \(\mu_ta=\xi a\) gives \(b_Ha=\Pi_g\). Then \(b_H(g-a)=b_H(I-P)h=(\xi-\mu_H)h/H\) by (8.2). |
| E.5 | PASS | (8.4) holds for the representative gauge. (7.9) shows that the identity (8.3) itself is gauge invariant. |
| F.1–F.4 | PASS | With \(\zeta=(1-2\delta)/4\), (8.10) gives at least \((1-2\delta)/2-(T_0+T_1)/H\) and (8.6) gives at most \((\Omega_0+\Omega_1)/H\). (8.11) separates them. No equality of individual-time laws and no mixing time is used. |
| G.1–G.6 | PASS | The hub move ignores the symbol and is the initial state. Irreducibility and aperiodicity hold on \(\mathcal D_w\). (10.5)–(10.6) follow from leaf balance. (10.8) is an identity. \((1+F)^{-1}\) is strictly decreasing. Rank–nullity applies in \(\mathbb R^d\), and \(p^0\) is interior to the open set \(\mathcal D_w\). |
| G.7 | PASS | The scope statement is accurate. Section 6 below adds a complementary limit for nonlinear level sets. |
| H.1 | PASS (not independent, see §2) | The literal machine matches the BOS semantics. |
| H.2 | PASS | On success, null estimates are \(\ge\alpha\log_2n-\varepsilon/3>\alpha\log_2n-\varepsilon/2>\alpha\log_2n-2\varepsilon/3\ge\) alternative estimates. |
| H.3 | PASS | (9.3) equals line 502 and (9.4) equals line 636 of the trace-semantics note (blob `a98f1552`). (9.2) gives \(d_0\in[128/u,256/u)\). |
| H.4 | NOT CHECKED | The priority dossier was not read. |

**Adversarial checks (degenerate cases, quantifiers, circularity, limits, constructivity, field).**
- **Degenerate cases.** \(n=2\); \(\varepsilon\ge\alpha\log_2n\); \(T=\varnothing\); \(r=0\), where all \(z_a\) are equal and \(m=1\); singleton and periodic classes. All are handled.
- **Quantifiers.** \(k\) depends only on \(L\) and \(\varepsilon/w\). \(T_0,T_1,H\) are chosen after the two laws are fixed. No order of quantifiers is reversed.
- **Circularity.** The upper construction is not used in the lower proof.
- **Limit exchange.** None. Only finite horizons and eventual pointwise bounds appear. The existence of a Cesàro limit is never invoked.
- **Existence versus construction.** \(w\) is a real root, and the target explicitly claims no bit-complexity for it.
- **Rational versus real.** The algebraic steps (matrix–tree, Carathéodory, Fredholm) are field independent. The analytic content is limited to (6.2), (6.5) and an Archimedean choice of \(H\). The BOS model admits real input laws and real transition rows, and the proof works over the reals.

## 5. Findings

**Finding 1 — typographic, must fix (present in both blobs).** Line 162 of the target, equation (2.5), contains a literal form-feed byte (0x0C) where the `\f` of `\frac` belongs. The source therefore reads `(\sigma_j)_r=<FF>rac{\tau_{j,r}}{...}`, and Markdown/MathJax renderers display it incorrectly. Replace the byte by `\f`. It is the only control byte in the file.

A byte scan of every tracked `.md`, `.tex`, `.lean` and `.json` file on main found one other file with control bytes. `problems/CSP-0070.md` has two vertical-tab bytes (0x0B) where the `\v` of `\varepsilon` belongs, and its inline-math delimiters have lost their backslashes. That file is outside this review; it is reported for the registry owner.

**Earlier-blob issues, repaired in the target (verified).**
- *Poisson gauge.* In `b16afb6a`, "defined up to a global additive constant" is false when \(c\ge2\). In the target:
  - (7.5a) fixes one representative per class;
  - (7.7a)–(7.7b) identify the full harmonic space;
  - (7.9) shows gauge invariance of (8.3).

  I checked that (7.7b) produces every harmonic column. The restriction of a harmonic column to \(C_j\) is \(M_j\)-harmonic, hence constant by irreducibility, and \(I-Q\) is invertible. I also checked (7.9): \(\xi P^Hq=\xi q\) for \(Pq=q\).
- *Upper constants.* In `b16afb6a`, (9.3)–(9.4) were the looser inventory of `papers/reverse_hierarchical_entropy/main.tex`. The target uses the literal allocation of the trace-semantics note. Both were valid upper bounds, and the target's provenance is now exact.

## 6. Complementary result: exact single-reader level sets cannot beat the constant \(2^{-\varepsilon/w}\)

Packet item G.7 records that Theorem 10.1 does not rule out nonlinear packet level sets. The following proposition limits that remaining route at the canonical reference used in the target. It is new as far as I know. I have not checked it against the literature, and it has had no review besides mine.

**Setting.**
- Let \(n\ge3\), \(N=n-1\), \(0<w<1\).
- Let \(\Sigma_w=\{(1-w,w\rho):\rho\in\Delta_N\}\) be the **closed** fixed-atom slice, and \(p^0=(1-w,wu_N)\) the canonical reference.
- Fix \(d\ge1\) and a partition of the tail symbols into nonempty groups \(G_1,\dots,G_d\), with \(x^0_i=|G_i|/N\).
- Fix \(0<C<1\) and \(c_i=C\,(x^0_i)^2/\sum_j(x^0_j)^2\), so that \(\sum_ic_i=C\).

**Machine \(\mathsf M_d\)** (\(s=d+1\) states).
- States are a hub \(0\), which is the initial state, and leaves \(1,\dots,d\).
- From the hub, ignoring the symbol: move to leaf \(i\) with probability \(c_i\), or stay with probability \(1-C\).
- From leaf \(i\): move to the hub when the symbol lies in \(G_i\); otherwise stay.
- The binary reader is \(g=\mathbf 1_{\{0\}}\).
- Let \(\Pi(q)\) denote the limit of \(\frac1H\sum_{t<H}\Pr_q(M_t=0)\).

For \(q=(1-w,w\rho)\in\Sigma_w\), write \(y_i=\rho(G_i)\).

**Proposition G.**
- (a) If all \(y_i>0\), then \(\mathsf M_d\) is irreducible and aperiodic, and \(\Pi(q)=\bigl(1+w^{-1}\sum_ic_i/y_i\bigr)^{-1}\).
- (b) If some \(y_i=0\), then \(\Pi(q)=0\).
- (c) \(\Pi\) attains its maximum over \(\Sigma_w\) exactly on the affine set \(A=\{q\in\Sigma_w:y=x^0\}\). Since \(p^0\in A\), the exact level set \(\{q\in\Sigma_w:\Pi(q)=\Pi(p^0)\}\) equals \(A\).
- (d) \(\min_{q\in A}H(\rho)=H(x^0)\), attained by laws that put each group's mass on one symbol. For equal groups (\(d\mid N\)) this minimum is \(\log_2d=\log_2(s-1)\).
- (e) For \(\mathsf M_d\), the target's chart rank satisfies \(r+1=d=s-1\). The rank-refined guarantee \(\log_2(r+1)\) of Corollary 5.1 therefore equals the true minimal tail entropy over the exact level set (equal groups).

*Proof.*
- (a) The hub reaches every leaf and every leaf returns with probability \(wy_i>0\). The hub self-loop gives aperiodicity. Leaf balance is \(\pi_i\,wy_i=\pi_0c_i\); normalize. For an irreducible finite chain, Cesàro averages converge to the stationary law from any start.
- (b) Leaf \(i\) is absorbing. Each step spent at the hub enters leaf \(i\) with probability \(c_i\). So the number \(V\) of times at the hub satisfies \(\Pr(V\ge k)\le(1-c_i)^{k-1}\), \(\mathbb EV\le1/c_i\), and \(\frac1H\sum_{t<H}\Pr(M_t=0)\le\mathbb EV/H\to0\).
- (c) By Cauchy–Schwarz, for \(y>0\) with \(\sum y_i=1\),
  \[
  \Bigl(\sum_i\sqrt{c_i}\Bigr)^2=\Bigl(\sum_i\sqrt{c_i/y_i}\,\sqrt{y_i}\Bigr)^2\le\sum_i\frac{c_i}{y_i}.
  \]
  Equality holds iff \(y_i\propto\sqrt{c_i}\propto x^0_i\), that is \(y=x^0\). By (a), \(\Pi\) is maximal exactly where \(\sum_ic_i/y_i\) is minimal. By (b), boundary points give \(\Pi=0<\Pi(p^0)\). The uniform tail has \(y=x^0\).
- (d) By the chain rule, \(H(\rho)=H(y)+\sum_iy_iH(\rho(\cdot\mid G_i))\ge H(y)\), with equality iff each conditional law is a point mass.
- (e) \(\mathsf M_d\) is irreducible, so \(T=\varnothing\) and \(c=1\). The features are \(s-1\) coordinates of \(\sigma K_a\); dropping one coordinate of a vector of unit sum is an affine bijection, so it does not change the affine rank. For a tail symbol \(a\in G_j\),
  \[
  \sigma K_a=v+\sigma_j(e_0-e_j),
  \]
  where \(v=\sigma_0(1-C,c_1,\dots,c_d)+\sum_i\sigma_ie_i\) does not depend on \(a\). The vectors \(\sigma_j(e_0-e_j)\), \(j=1,\dots,d\), are linearly independent, hence affinely independent. Subtracting the fixed atom and dividing by \(w\) is affine. So \(r=d-1\). \(\square\)

**Consequence (limit of the paradigm).** Call any statement of the following form a *single-reader exact level-set lemma at the canonical reference*: for every machine with \(s\) reachable states and every binary reader, \(\Sigma_w\) contains a law with \(\Pi\) equal to \(\Pi(p^0)\) and tail entropy at most \(E(s)\).

The target's route is such a lemma, followed by positive mixing, with \(E(s)=\log_2(r+1)\le\log_2s\). Proposition G with \(d=s-1\) equal groups forces \(E(s)\ge\log_2(s-1)\) whenever \((s-1)\mid N\). For general \(N\), choose near-equal groups; then \(E(s)\ge\log_2(N/\lceil N/(s-1)\rceil)\).

Such a lemma excludes \(S\) only if \(w(\log_2N-E(S))>\varepsilon\). It therefore cannot exclude any \(S\ge1+N2^{-\varepsilon/w}\) (with the stated divisibility). **The constant \(2^{-\varepsilon/w}\) in (1.5) is optimal for this paradigm up to one state.** An improvement of the constant, or a bound growing with \(1/\varepsilon\), must use more than exact single-reader equality at one reference. Examples are approximate equality (only \(|\Delta\Pi|<1-2\delta\) is needed), several reference laws, or the requirement that the decision exceed \(1-\delta\) on the whole equality hypersurface.

**Relation to Theorem 10.1.**
- Theorem 10.1 uses an interior reference with slack, where the level set of the reader packet is strictly curved, and bounds the number of affine equations.
- Proposition G uses the canonical reference at the maximizer of the packet, where the exact level set degenerates to an affine set of codimension \(s-2\) in the slice. It bounds the entropy deficiency available to any method, affine or not, that preserves the exact Cesàro decision of one reader.
- \(\mathsf M_d\) is not a correct tester. The proposition limits proof methods, not the true state complexity.

## 7. What this review supports

- It is one favourable cross-identity written review of the exact triple above. It is conditional on Finding 1 being repaired; that is a byte-level change, after which only a re-hash check is needed.
- It does not supply the human conflict declaration and verdict requested in issue #32.
- It does not by itself support promotion beyond `WORKING_PROOF`, or any change of the canonical status `OPEN_SUPPORTED`.
- The exceptional-result requirements (human approval, priority audit) are unchanged.

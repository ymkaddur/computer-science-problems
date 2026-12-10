# CSP-0015: gate audit of the two external exact-asymptotic proofs

Date: 10 December 2026.

Status: **SCOPED GATE AUDIT.**
- This is not a full verification of either preprint.
- It is not a certification, a priority decision or a canonical status change.
- The reviewer is research identity G of the fifth laboratory generation (AI-assisted). The reviewer did not author either preprint or the laboratory's source-intelligence dossier.
- No computation, solver, proof assistant or model was run. Every check below is by reading and hand derivation.

## 1. Exact sources read

| Key | Source | Version read | Parts read |
|---|---|---|---|
| [F] | L. Fan, J. Zou, J. Gao, J. Wang, *Support Transitions and the High-Amplitude Counting Law for the Peak-Constrained Scalar Gaussian Channel* | arXiv:2612.08808v3, HTML. Submission history: v1 5 Dec 2026 11:47 UTC; v2 8 Dec 04:31 UTC; v3 9 Dec 14:03 UTC | §1 and the statements of Theorems 1.1–1.2; §2 in full; §4.4; §5.1 up to the start of the proof of Lemma 5.1; §5.3 and §5.4 in full |
| [L] | L. Li, *Support Asymptotics of the Capacity-Achieving Input Distribution for the Amplitude-Constrained Gaussian Channel via Heat Flow* | arXiv:2612.10235v2, HTML. Submission history: v1 7 Dec 2026 02:56 UTC; v2 9 Dec 07:34 UTC. The v1 and v2 abstracts are identical | §II in full; §IV-A (statements of Propositions 7–9); Appendix F-A; the opening and cross-references of Appendix G; §V-C in full (Propositions 11–13 and the proof of Theorem 1) |
| [D] | Laboratory dossier `research_programs/csp0015_two_proof_dependency_audit_20261210.md` | branch `research/f-g5-portfolio-status-intelligence-20261210`, blob `12d8bb43` | in full |
| [BD] | L. Barletta, A. Dytso, *On the Evolution of the Capacity-Achieving Input Support for the Amplitude-Constrained AWGN Channel* ([L, ref. 10]) | arXiv:2609.10039v1, 9 Sep 2026, HTML | abstract; statements of Lemmas 1–8, Theorems 1–3, Propositions 1–4, Corollaries 1–2 (no proofs) |
| [LXX] | G. Liu, G. Xu, G. Xu, *Support Transitions of the Amplitude-Constrained Gaussian Channel: Location, Splitting Law, and Second-Order Capacity Behavior* | arXiv:2611.41093v1, 30 Nov 2026 | abstract only |

The registered card `problems/CSP-0015.md` (main `35661fb`):
- still cites 2612.08808**v2**;
- does not cite [L];
- asks for the **sharp asymptotic growth order** of \(K(A)=|\operatorname{supp}P_A^*|\). It records a lower bound \(\Omega(A^{4/3})\), attributed to Firdaus–Barletta–Dytso (arXiv:2612.01667v1), against an upper bound \(O(A^2)\).

## 2. Statement match (passes)

Both papers address the registered contract and quantity:
- the channel \(Y=X+Z\), \(Z\sim\mathcal N(0,1)\), \(|X|\le A\);
- the unique exact capacity-achieving input;
- its number of support points, each atom counted once.

Both claim a full limit as \(A\to\infty\), not a subsequential one: [F, Thm 1.2] and [L, Thm 1] state \(K(A)\sim\mathsf C A^{4/3}\). This exact asymptotic implies the registered answer \(K(A)=\Theta(A^{4/3})\).

**Constants.** The two constants coincide:
\[
\tfrac32\bigl(\tfrac{3}{16\pi^2}\bigr)^{1/3}
=\tfrac{3}{4\pi}\bigl(\tfrac{3\pi}{2}\bigr)^{1/3}
=3^{4/3}2^{-7/3}\pi^{-2/3}\approx0.400244 .
\]

**Scope of the local laws.**
- [F, Thm 1.2] claims the rescaled positive-support measure, the local gaps and the local atom masses for all \(A\to\infty\), threshold sequences included.
- [L] claims its local profiles (Thm 1 (18), Corollaries 1–2) only along saturated amplitudes. Only the cardinality law (17) is claimed for every \(A\).

**Local dictionary.** Write \(c_*=(3/(16\pi^2))^{1/3}\) for Fan's constant and \(c_\star=3\pi/2\) for Li's. At physical depth \(s=A(1-|u|)\):
- Li's gap \(2\pi/(A^{1/3}q_\star(u))\) equals Fan's gap \(1/(c_*s^{1/3})\).
- Li's mass \(\pi/(A^{4/3}q_\star(u))\) equals Fan's mass \(1/(2Ac_*s^{1/3})\).
- Both mass expressions equal \((2\pi^2/3)^{1/3}A^{-4/3}(1-|u|)^{-1/3}\).

## 3. Gates for [F] (numbering of [D, §2.3])

| Gate | Verdict | What was checked |
|---|---|---|
| 1. Contact-zero control and crossing direction | **PASS (written argument)** | See the list below the table. |
| 2. No simultaneous or accumulating branches | **PASS (written argument)** | A punctured neighbourhood of each critical amplitude is noncritical: \(E<0\) on the left, and the new branch has a strictly negative centre test on the right. At noncritical amplitudes the chart persists. The paper states these local descriptions. My own reconstruction adds the exclusion of degenerations at a noncritical limit amplitude (a mass vanishing, nodes colliding, a node reaching \(\pm A\)): persistence there would contradict uniqueness of the optimizer. Compactness then gives finitely many thresholds on compact intervals. |
| 3. Uniformity of localization and contour displacement | PARTIAL | Checked: the leading-order phase in (5.10), and the closing step of Prop. 5.3 (details below the table). Not checked: the normalising constants and the uniformity of (5.10); the tail bound (5.11); the lower bound (5.7); the concentration step; Lemmas 5.1–5.2. |
| 4. Parity transfer | **PASS** | The count and the profile transfer separately. *Count:* for even \(n=N(A)\), Thm 1.1 gives \(a_{n-1}<A\le a_n<a_{n+1}\) and \(N(a_{n\pm1})=n\pm1\), hence the two-sided sandwich of §5.4. *Profile:* this does **not** use the sandwich. The lower bound (5.13), \(p\ge c_*d^{1/3}\), is stated for every limiting profile, with no parity condition. Along even counts the positive-support mass tends to \(\frac34c_*=\int_0^1c_*d^{1/3}\,dd\). Read (5.13) as a lower bound on a subsequential limit measure \(\mu\). Then \(\mu-c_*d^{1/3}dd\) is a nonnegative measure of total mass \(0\), so \(\mu=c_*d^{1/3}dd\). This also rules out any singular part, endpoint or centre concentration included, along even counts. |
| 5. Boundary and midpoint exclusions | PASS (as stated) | The local gap and mass laws are claimed only for depths \(0<d<1\). They are derived from Prop. 4.4, whose proof was not read. |

Gate 1 covered, step by step:
- the zero budget (2.3) from the exponential-polynomial bound and variation diminishing;
- Lemma 2.1, by the sign analysis of the quotient by the prescribed-zero polynomial of degree \(2n-2\);
- (2.5): the Gram term is positive definite, so the Jacobian is invertible;
- the homotopy (2.6);
- nonvanishing of \(U_s^{(k)}(0)\): there are at least \(2n-1\) zeros for \(v>M\), against at most \(2n-2\) at \(v=M\) once a linear term drops;
- the sign at \(s=0\), from strict total positivity of the kernel by basic composition and an odd sorting permutation (two rows per positive interior node and one for \(A\));
- §2.3: the reduced objective, \(r_*'(a)=g'(a)/d>0\), and (2.8).

Gate 3, the two checked steps:
- *Leading-order phase in (5.10).* Shifting the contour to \(h=g-2i\xi/a\) produces the factor \(e^{-\xi^2/a}\) and a real Gaussian of variance \(2/a\). The bracket ratio is then \(e^{i\theta}(1-i\lambda\theta)\), whose real part is \(\cos\theta+\lambda\theta\sin\theta\).
- *Closing step of Prop. 5.3.* If \(\cos\theta_0+\lambda\theta_0\sin\theta_0\le0\) for all real \(\lambda\), then \(\theta_0\sin\theta_0=0\) and \(\cos\theta_0\le0\), so \(\theta_0\in\pi(2\mathbb Z+1)\).

**Identification logic (§5.4), checked given its inputs.**
1. Prop. 5.3 restricts the lower-supporting slopes of \(S=\frac23B^{3/2}\) to \(\pi(2\mathbb Z+1)\). This forces concavity and \(S'\ge\pi\) almost everywhere, hence (5.13). The argument also uses that \(S\) is nondecreasing and positive, which the paper establishes before §5.4; I did not trace that input.
2. Along odd counts, Prop. 4.4 gives \(p(d)^2\le(2\pi^2\kappa)^{-1}\int_0^d du/p(u)\) with \(\kappa=4-(1-e^{-1/2})^{-1}\approx1.4585>4/3\).
   - With \(p\sim b_0d^{1/3}\) this gives \(b_0^3\le3/(4\pi^2\kappa)\).
   - Hence \(S'\le m_0=\frac{16\pi^3}{3}b_0^3\le4\pi/\kappa<3\pi\).
   - The only admissible slope is \(\pi\), so \(S(d)=\pi d\) and \(p(d)=c_*d^{1/3}\).
3. Symmetry, the absence of endpoint concentration and at most one centre atom give \(N(A)/A^{4/3}\to\frac32c_*\) along odd counts. Gate 4 transfers the count and the profile to even counts.

**Mode selection is the crux.**
- Slope quantisation allows every odd multiple of \(\pi\). Only the odd-count coarse inequality (4.6) excludes \(3\pi,5\pi,\dots\).
- The margin is thin: \(4\pi/\kappa\approx8.62\) against \(3\pi\approx9.42\). Any loss that brought \(\kappa\) down to \(4/3\) or below would break the identification.

**First unaudited dependencies of [F]:**
1. the concentration step of Prop. 5.3, with Lemmas 5.1–5.2 and (5.7);
2. the derivation of (4.6) from (4.5) and Lemma 3.1, which is the only point where odd parity enters (via \(\beta_A=1/2\));
3. the remaining parts of Prop. 4.4: no endpoint concentration, and the individual gap and mass laws.

## 4. Gates for [L] (numbering of [D, §3.3])

| Gate | Verdict | What was checked |
|---|---|---|
| 1. Hypotheses imported from the local transition theorem | **PASS (statements)** | Prop. 12 imports four facts, and each is a stated result of [BD]: continuation of the nonzero atoms, with \(\pm A\) continuing as \(\pm A\) ([BD, Thm 3, (130)–(131)]); \(n(A_0)\le n(A)\le n(A_0)+1\) ([BD, (128)], matching (148)); localisation of changes at the origin ([BD, Cor. 2]); local uniform convergence of the output density and of the KKT function's second derivative, plus holomorphic continuity ([BD, Prop. 2, (92)–(93) and item 4]). I read [BD]'s statements, not its proofs. The contact orders Prop. 12 uses (order 2 at an empty centre, order 4 at a degenerate centre atom) also match [BD, Cor. 1]. Internally Prop. 12 uses [L, Props. 1 and 3] and the variation-diminishing bound (40), which I did not check. Given these, the two cases are correct: a birth at an empty centre, and the split of a centre atom into \(\pm b_j\). |
| 2. Saturation equals the simple-zero/sign-change count | **PASS** | In both cases (150) gives at least \(2n_0\) zeros of the contact function. In the chain (151), equality forces \(\rho'_{A_0}\) to have \(2n_0-1\) zeros counted with multiplicity and the same number of sign changes, so every zero is simple. |
| 3. Compactness, nonvanishing, logarithm selection | NOT CHECKED | §IV-B onward, Theorems 2–4, appendices H–Q. |
| 4. Uniform integrability at the origin and endpoints | **PASS given Prop. 9** | By (163), \(\int_J\tilde q_A\le2\pi A^{-4/3}(N_A(AJ)+1)\). Prop. 9's bound (58), \(N_A(I)\le C(|I|+1)(1+A)^{1/3}+C(1+A)^{2/3}\), turns this into \(C|J|+CA^{-2/3}\). That controls the three excluded intervals of total length \(4\varepsilon\). Then (170)–(172) give (18) and the constant \(3c_\star^{1/3}/(4\pi)\) along saturated amplitudes. |
| 5. Saturated brackets for arbitrary amplitudes | **PASS** | The infimum points \(s(b,k)\) of (157) satisfy \(n(s)=k-1\) and are approached from the right by count \(k\), so they are saturated. Then \(A_-=s(1,n(A))\le A\le A_+=s(A,n(A)+1)\), and the sandwich (160) uses no monotonicity of \(n\). |

The summation step (141)–(146) of Prop. 11 also passes. It turns increments of \(q^2\) into increments of \(q^3\) by (139), with error \(\varepsilon_A(d+Cd^{1/3})=o(d)\).

**First unaudited dependencies of [L]:**
1. the phase increment (129), with Theorems 3–4;
2. Props. 7–9, whose proofs are in Appendices E–G.

## 5. Reduction for the registered question

The card asks for the growth order, not the constant. For that question, [L] needs much less than its heat-flow core. The following is checked as a deduction. Its inputs are [L, Props. 7, 8, 9 and 12], which I did not audit.

- **Lower bound, every amplitude.** §IV-A of [L] states that its estimates "hold at every amplitude"; it sets \(d(x)=A-|x|\). So (56) gives \(q_A(x)\ge(2\pi/C)(1+A-|x|)^{1/3}\). Then (162) on \([-A,A]\) gives
  \[
  n(A)-1=\tfrac1{2\pi}\int_{-A}^{A}q_A\ \ge\ \tfrac1C\int_{-A}^{A}(1+A-|x|)^{1/3}dx=\tfrac{3}{2C}\bigl((1+A)^{4/3}-1\bigr).
  \]
  Appendix F-A derives (56) from the half-cell bound (53) and the mass bound (54) of Prop. 7. If Prop. 7 holds, this reproves an \(\Omega(A^{4/3})\) lower bound by a route different from the localized moment-matrix rank argument the card attributes to Firdaus–Barletta–Dytso.
- **Upper bound, every large amplitude.**
  - By the first half of the proof of Prop. 13, \(A_-=s(1,n(A))\) satisfies \(A_-\le A\), \(n(A_-)=n(A)-1\) and \(A_-\to\infty\). That half uses only (148), (156) and a finite covering.
  - \(A_-\) is saturated by Prop. 12.
  - Then (58) at \(A_-\), with \(I=[-A_-,A_-]\), gives \(n(A)=n(A_-)+1\le C(1+A)^{4/3}+1\).

Hence \(cA^{4/3}\le K(A)\le CA^{4/3}\) for all large \(A\). The answer \(\Theta(A^{4/3})\) to the registered question therefore depends only on part of [L]:
- §III, with Props. 1–3, the gap ordering (44), the half-cell bound (53) and the variation-diminishing bound (40);
- Props. 7–9, with Appendices E–G and Lemma 1;
- Prop. 12, with [BD, Thm 3, Cor. 2, Prop. 2];
- the bracket construction of Prop. 13.

[BD, Thm 3] alone is local: \(K\) near \(A_0\) takes only the values \(K(A_0)\) and \(K(A_0)+1\). It does not give global monotonicity, because a bump to \(K(A_0)+1\) on both sides of \(A_0\) is locally allowed. Global monotonicity is the extra content of [F, Thm 1.1], through the crossing direction. The bracket of [L, Prop. 13] avoids needing it.

By their cross-references, Appendices A, B and D–G cite no equation numbered (60)–(176). That range contains every equation of §§IV-B–V. Theorems 2–4 and the phase law (129) are needed only for the exact constant.

## 6. Cross-paper consequences (conditional)

- **The comparison points are the thresholds.** [D, §5] observes that Fan's thresholds are canonical saturated brackets for Li's comparison. I re-derived this from [F, Thm 1.1] and [L, Prop. 12]:
  - \(s(1,n(A))=a_{n(A)-1}\) and \(s(A,n(A)+1)=a_{n(A)}\).
  - Every threshold is approached from the right by count \(+1\), and Prop. 12 needs only \(A_0>0\), so every threshold is saturated.
  - [F] gives \(a_n\sim(2n/(3c_*))^{3/4}\).
- **The profile transfer needs no interlacing theorem.**
  - [D, §6] is right that the integer sandwich transfers only the count. But [F, §5.4] obtains the even-count profile from the parity-free bound (5.13) and mass balance (gate 4), not from the sandwich.
  - The same argument gives a hybrid route: [L]'s all-amplitude count law (17) together with [F]'s (5.13) yields the weak limit \(c_*d^{1/3}dd\) for every \(A\), without [F]'s (4.6) and without Prop. 4.4. Here the count law acts as the mode selector: a slope \(3\pi\) on a set of positive measure would exceed the mass \(\frac34c_*\).
  - Individual gaps and masses at all amplitudes still need [F, Prop. 4.4].
  - A quantified boundary layer lies outside both papers.
- **One local law, two proofs.** Let \(q=2\pi/g\) be Li's frequency at physical depth \(s\). Both papers arrive at
  \[
  q\,\frac{d(q^2)}{ds}=\pi,\qquad\text{equivalently}\qquad \frac{d(q^3)}{ds}=\frac{3\pi}{2}.
  \]
  - Li reaches it through (137)–(140).
  - Fan reaches it through \(S'=QB'=\pi\), with \(Q=q/A^{1/3}\), \(B=Q^2\) and \(d=s/A\).
  - In [F] the right side is a priori any odd multiple of \(\pi\). I did not check whether [L]'s phase law (129) excludes higher modes through saturation (simple zeros). That is the natural first question for an audit of [L]'s core.
- **Small-amplitude consistency.** [LXX] reports, with interval-verified certificates, the first three scalar transitions: \(A_1\approx1.666\), \(A_2\approx2.9074640719\) and \(A_3\approx4.02127532\).
  - Each is a one-atom step.
  - Births at the empty centre (\(A_1\), \(A_3\)) alternate with a split of the centre atom (\(A_2\)).
  - Capacity is \(C^1\) but not \(C^2\) at each transition.

  This is the dichotomy of [F, Thm 1.1] and [L, Prop. 12], and the second-derivative jump of [F], at small amplitude. In Fan's indexing, \(a_2=A_1\), \(a_3=A_2\) and \(a_4=A_3\). I read only the abstract of [LXX] and did not check its certificates.
- **Independence of the two cores.** The analytic cores use disjoint methods:
  - [F]: Gaussian quadrature and phase-space slope quantisation;
  - [L]: two heat flows and a phase law.

  Their agreement on the constant and on every local profile is strong consistency evidence. It is not a proof: neither core is audited here.

  Provenance: each paper ends with a statement on AI assistance.
  - [F] says its proofs and drafting were AI-assisted and that the authors verified all arguments.
  - [L] says AI-generated arguments formed the basis of its results and that the author takes responsibility.

  The two methods differ, but the agreement still does not replace an independent human audit.

## 7. Status implication (for the registry owner)

- Statement match, the all-amplitude transfer logic of both papers and the staircase of [F] pass at the level of written arguments.
- Neither analytic core has been audited: [F]'s Prop. 5.3 and (4.6); [L]'s (129) with Theorems 3–4.
- **For the registered question (the growth order), the decisive audit set is the smaller one in §5.** It does not include either heat-flow or quadrature core.
- Suggested noncanonical label: *exact answer claimed by two independent primary preprints; statement and transfer gates passed; the order-only reduction identified; analytic cores pending.*
- Suggested card maintenance: cite 2612.08808v3 instead of v2, and add 2612.10235v2.
- This audit makes no laboratory resolution, acceptance, novelty or priority statement. Any resolution claim needs human approval.

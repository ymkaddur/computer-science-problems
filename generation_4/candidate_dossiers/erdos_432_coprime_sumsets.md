# Deferred candidate — Erdős #432: pairwise-coprime sumsets

**Admission state:** deferred; no stable CSP ID allocated.

## Exact source question

For infinite \(A,B\subseteq\mathbb N\), how dense can \(A+B\) be if all elements of \(A+B\) are pairwise relatively prime? The primary source is Erdős–Graham (1980), *Old and New Problems and Results in Combinatorial Number Theory*, p. 85; the problem is attributed to Straus and inspired by Ostmann's earlier problem. The live record remains open.

## Verified and unverified progress

The June 2026 comment links Sungchul Lee's public manuscript. The August 2026 working report independently checks the original wording and source, proves the elementary upper bound \(S_{A,B}(x)\le\pi(x)\), and gives a finite-to-infinite extension lemma for finite coprime grids. It also reproduces exact two-row grid thresholds through \(L_{40}=509\) by two independent exhaustive solvers. These are partial results in a restricted injective two-row subclass, not an asymptotic solution.

The linked unrefereed manuscript claims a single infinite example with \(S_{A,B}(x)\gg(\log x/\log\log x)^2\) at all sufficiently large scales, and for every \(F(x)=x^{o(1)}\) an example with \(S_{A,B}(x_j)\ge F(x_j)\) along a sequence of scales. It also gives a stronger conditional claim under Hardy–Littlewood prime tuples. The working report explicitly labels these manuscript claims unverified; they are not promoted to established results here.

A separate unrefereed page accessed 10 December 2026 claims an all-scales strengthening: for every prescribed \(F:\mathbb N\to[1,\infty)\) with \(\log F(x)/\log x\to0\), it constructs a coprime grid with \(S_{A,B}(x)\ge F(x)\) for every sufficiently large \(x\), using one fixed pair \(A,B\) depending on \(F\). The page says the maximum possible growth remains open and that no fixed positive-power lower bound follows. It credits Lee's manuscript for the uniform \((\log x/\log\log x)^2\) bound and the subsequence version, and describes its own row/column extension argument. The page identifies itself as GPT-assisted research and displays no peer-reviewed publication or independent review, so this stronger claim is recorded as unrefereed rather than admitted as established evidence.

## Why deferred

The original phrase “how dense” does not specify a single canonical extremal function (natural density, upper density, a counting-function envelope, or a supremal growth rate). The partial literature now contains useful lower-bound and finite-grid work, but does not settle the optimal asymptotic growth or identify a unique residual statement. A new admission would need a precise asymptotic target and independent validation of the unrefereed claims.

Sources: [Erdős Problem #432](https://www.erdosproblems.com/432), [discussion thread](https://www.erdosproblems.com/forum/thread/432), [2026 working report](https://www.erdosproblemaday.com/report/432), [unrefereed all-scales construction](https://itsdavis.com/solved-conjectures/docs/research-results/straus-coprime-sumset/), and Erdős–Graham (1980), *Old and New Problems and Results in Combinatorial Number Theory*, p. 85.

Formal Conjectures issue [#729](https://github.com/google-deepmind/formal-conjectures/issues/729) is open and has no merged theorem proof; the finite-grid injective two-row statement is stricter than the original unrestricted sumset problem.

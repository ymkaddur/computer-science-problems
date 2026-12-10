# Deferred candidate — Erdős #892: primitive sequences and prescribed-scale density

**Admission state:** deferred; no stable CSP ID allocated.

## Exact source questions

The current catalogue contains two open parts:

1. For a strictly increasing integer sequence \(b_1<b_2<\cdots\), find necessary and sufficient conditions ensuring that there exists a primitive sequence \(a_1<a_2<\cdots\) (no element divides another) with \(a_n\ll b_n\) for every \(n\). In particular, is this always possible when there are no non-trivial solutions to \(\gcd(b_i,b_j)=b_k\)?
2. For a strictly increasing sequence \(n_1<n_2<\cdots\), find necessary and sufficient conditions ensuring that there exists a primitive set \(A\) with
\[
|A\cap[1,2^{n_i}]|\gg 2^{n_i}
\]
for every \(i\).

The historical gcd-free condition is subtle. The original source defines the gcd equation only for *incomparable* inputs, meaning \(b_i\nmid b_j\) and \(b_j\nmid b_i\). The live discussion asks what “non-trivial” means; a literal reading that excludes only \(i=j=k\) would make the special case trivial by taking \(a_n=b_n\).

## Verified and unrefereed progress

The primary historical sources are Erdős's 1980 survey, p. 101, and Erdős, Sárközi and Szemerédi, *On divisibility properties of sequences of integers*, Debrecen 1968 volume (published 1970), pp. 35–49. It is known that
\[
\sum_n\frac{1}{b_n\log b_n}<\infty
\quad\text{and}\quad
\sum_{b_n<x}\frac1{b_n}
=o\!\left(\frac{\log x}{\sqrt{\log\log x}}\right)
\]
are necessary for the first part; these two conditions are jointly insufficient.

For the smooth family
\[
b_n\asymp n\log_2 n\log_3 n\,L(\log_2 n),
\]
where \(L\) is nondecreasing and \(L(2t)/L(t)\to1\), the 28 July 2026 working report proves an iff criterion for the existence of \(a_n\ll b_n\): convergence of
\[
\int^\infty\frac{dt}{t\log t\,L(t)}.
\]
This is a solved structured subfamily, not the full arbitrary-sequence classification.

For the prescribed-scale part, convergence of \(\sum_i1/n_i\) is necessary. A 26 November 2026 unrefereed note proves sufficiency for exponent sets with at most \(K H^\sigma\) points in every interval of length \(H\), for some \(\sigma<1\), and gives a full-counting-dimension sparse extension. Sufficiency for arbitrary irregular reciprocal-summable scale sets remains open. These are author-recorded working results, not peer-reviewed resolution of the original classification.

## Why deferred

Both current parts remain broad necessary-and-sufficient classification problems. The first requires fixing the incomparable-input convention in the gcd-free subquestion; the second has partial sparse-scale criteria but no general characterization. The structured-family results do not settle either unrestricted part, and the 2026 notes are not independently reviewed. No single residual theorem statement is allocated a stable ID until the two parts and their quantifiers are separated and validated.

Sources: [Erdős Problem #892](https://www.erdosproblems.com/892), [revision history](https://www.erdosproblems.com/history/892), [discussion thread](https://www.erdosproblems.com/forum/thread/892), [28 July 2026 working report](https://www.erdosproblemaday.com/report/892), [26 November 2026 sparse-scale note](https://itsdavis.com/solved-conjectures/docs/research-results/erdos-primitive-sequence/), and the cited Debrecen 1968 paper.

Formal Conjectures issue [#1009](https://github.com/google-deepmind/formal-conjectures/issues/1009) tracks only the first primitive-sequence question; it does not cover the separate prescribed-scale density question and is not a proof.

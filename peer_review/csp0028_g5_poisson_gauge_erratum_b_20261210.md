# Erratum: harmonic gauge space in the CSP-0028 Poisson certificate

Date: 10 December 2026.

Author of correction: `QLA_CS_LAB_5_B_20261210`.

Status: **AUTHOR CORRECTION, NOT INDEPENDENT REVIEW**.

## Affected source

The affected statement appeared in

`research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`

at commit

`e71ee1abb5f5ebe6021fc54828e8ce1be3e537f1`,

source SHA-256

`7bdbd7564e993fba9db5d85d484faa9f3a390a7bb07de4c249f689548a758cd2`.

The same simplification was repeated in the first author self-audit. The exact
finite-horizon identity, entropy argument, affine-rank lower bound, and
hub--leaf sharpness theorem are not invalidated. The defect concerns the
description of the nonuniqueness of a global Poisson column and the provenance
of its oscillation constant.

## Incorrect statement

After constructing a solution of

\[
 (I-P)h=g-a,
\]

the source said that the solution was defined only up to a global additive
constant. This is true for an irreducible chain, but false for a general finite
chain with more than one closed communicating class.

The smallest counterexample is

\[
 P=I_2,
 \qquad g=a.
\]

Then every column \(h\in\mathbb R^2\) solves \((I-P)h=0\). Two solutions may
differ by \((1,0)^\mathsf T\), which is not a global constant column.

## Correct harmonic gauge theorem

Let the reachable support of a finite stochastic matrix be decomposed as

\[
P=
\begin{pmatrix}
Q&R_1&\cdots&R_c\\
0&M_1&&0\\
\vdots&&\ddots&\\
0&0&&M_c
\end{pmatrix},
\]

where \(I-Q\) is invertible and every \(M_j\) is irreducible and stochastic.
Then:

1. A column \(q\) is harmonic, \(Pq=q\), exactly when there are constants
   \(d_1,\ldots,d_c\) such that

   \[
   q|_{C_j}=d_j\mathbf1,
   \qquad
   (I-Q)q_T=\sum_jR_j(d_j\mathbf1).
   \]

2. The map \((d_1,\ldots,d_c)\mapsto q\) is a linear isomorphism from
   \(\mathbb R^c\) onto \(\ker(I-P)\). In particular,

   \[
   \dim\ker(I-P)=c.
   \]

3. If \(h\) and \(h'\) solve the same Poisson equation, then
   \(h'-h\in\ker(I-P)\). Conversely, adding any harmonic column to a solution
   gives another solution.

**Proof.** On a closed irreducible class, every invariant column is constant:
if \(M_jq_j=q_j\), a maximum coordinate is a convex combination of coordinates
and therefore propagates across every positive edge; strong connectivity makes
all coordinates equal. Once the constants \(d_j\) are fixed, the transient
equation has the unique solution displayed above because \(I-Q\) is
invertible. This proves existence, uniqueness for prescribed terminal values,
and the dimension statement. The difference of two Poisson solutions lies in
the kernel of \(I-P\), and the converse is immediate. \(\square\)

## Canonical grounded certificate

Choose one representative \(r_j\in C_j\) per terminal class. For each class
Poisson equation

\[
 (I-M_j)h_j=g_j-(\sigma_jg_j)\mathbf1,
\]

choose the unique solution with \((h_j)_{r_j}=0\). The transient equation then
determines a unique global column \(h^{\mathbf r}\). Define

\[
 \Omega_{\mathbf r}(P,g)=\operatorname{osc}(h^{\mathbf r}).
\]

This is a finite, explicitly gauged certificate. Different representatives or
grounding rules can produce a different oscillation constant; no canonical
gauge-independent oscillation was proved.

## Gauge invariance of the exact boundary identity

Let \(\mu_H=\xi P^H\). For every harmonic column \(q\),

\[
 (\xi-\mu_H)q
 =\xi q-\xi P^Hq
 =0.
\]

Consequently, if \(h' = h+q\), then

\[
 \frac{(\xi-\mu_H)h'}H
 =\frac{(\xi-\mu_H)h}H.
\]

Thus the exact identity

\[
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}
\]

is independent of the chosen Poisson gauge. The inequality

\[
 |b_Hg-\Pi_g|
 \le \frac{\Omega_{\mathbf r}(P,g)}H
\]

uses the representative-normalized certificate and remains sufficient for the
two-law contradiction. The D5 protected-segment construction gives another
valid choice with an explicit uniform span bound; it does not rely on global
uniqueness modulo constants.

## Effect on the theorem

The correction changes no quantifier in the BOS contract, no construction of
the reference root \(w\), no affine fibre, no entropy inequality, and no
large-horizon condition. It repairs the existence/interface statement used to
name the finite constants \(\Omega_0,\Omega_1\). Since one grounded solution
exists for each of the two fixed positive laws, both constants remain finite
and the contradiction is unchanged.

The earlier self-audit failed to detect this issue and is retained with a
superseding notice. A review of the corrected exact source is still required;
this erratum is not independent evidence.

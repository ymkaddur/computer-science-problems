# CSP-0028 G5 source alignment and priority dossier

Assessment date: 10 December 2026.

Disposition: **targeted source alignment complete; exhaustive priority
certification pending**.

This dossier accompanies the exact canonical working proof
`research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`.
It records what was compared, which ingredients are established antecedents,
and the narrow boundary of the candidate contribution. It does not assert
novelty from a negative search result.

## 1. Protected primary problem

Tomer Berg, Or Ordentlich and Ofer Shayevitz,
*Memory Complexity of Estimating Entropy and Mutual Information*,
IEEE Transactions on Information Theory 71(5), 3334--3349 (2025),
DOI 10.1109/TIT.2025.3547871; arXiv:2406.06312v3.

The inspected source model has:

* a predetermined initial state;
* a finite set of persistent states;
* one fresh iid input letter at every update;
* a possibly randomized but time-invariant transition rule; and
* a fixed estimate attached to each state, with asymptotic pointwise risk
  uniform over the input law.

Section VII explicitly proposes the separate binary problem

\[
H(p)=\alpha\log n
\quad\text{versus}\quad
H(p)\le\alpha\log n-\varepsilon,
\qquad 0<\alpha<1.
\]

The G5 theorem keeps this exact ordinary-time model. Its proof does not replace
the state at deterministic time by a stopped output and does not assume a
finite uniform cutoff in the lower-bound argument.

Primary records:

* https://arxiv.org/abs/2406.06312
* https://ieeexplore.ieee.org/document/10909664

## 2. Finite-memory antecedents

The closest direct finite-state testing antecedent is:

Tomer Berg, Or Ordentlich and Ofer Shayevitz,
*On the Memory Complexity of Uniformity Testing*, COLT 2022,
PMLR 178:3506--3523.

It studies the same one-sample, finite-state, asymptotic-error style of model
for uniformity testing and supplies the earlier stationary-equation lower-bound
route. The current sparse fixed-atom theorem is not attributed as the first use
of finite-state stationary equations or affine perturbations.

Primary record:

* https://proceedings.mlr.press/v178/berg22a.html

The finite-memory Bernoulli estimation antecedent is:

Tomer Berg, Or Ordentlich and Ofer Shayevitz,
*Deterministic Finite-Memory Bias Estimation*, COLT 2021,
PMLR 134:566--585.

Primary record:

* https://proceedings.mlr.press/v134/berg21a.html

## 3. Constant-word streaming comparators

Two essential comparators use a constant number of machine words rather than a
literal finite-state count:

* Jayadev Acharya, Sourbh Bhadane, Piotr Indyk and Ziteng Sun,
  *Estimating Entropy of Distributions in Constant Space*, NeurIPS 2019,
  arXiv:1911.07976.
* Maryam Aliakbarpour, Andrew McGregor, Jelani Nelson and Erik Waingarten,
  *Estimation of Entropy in Constant Space with Improved Sample Complexity*,
  arXiv:2205.09804.

These papers establish linear-in-alphabet sample dependence at fixed accuracy
within their streaming resource contracts. That sample dependence is not
claimed as new here. A constant number of words whose bit length can depend on
the parameters is not automatically an `O(n)` literal persistent-state machine
under the BOS contract.

Primary records:

* https://arxiv.org/abs/1911.07976
* https://arxiv.org/abs/2205.09804

## 4. Classical mathematical ingredients

The following are indispensable antecedents and are not separate candidate
contributions:

* finite Markov-chain transient/terminal decomposition;
* directed matrix--tree and Markov-chain tree identities;
* finite fundamental matrices and occupation equations;
* Doeblin minorization and contraction;
* finite Poisson equations and harmonic functions;
* Caratheodory support reduction and rank--nullity;
* support entropy, binary entropy and Shannon's chain rule;
* Jensen, Hoeffding, Markov and finite telescoping identities.

A concise directed-tree source used by the D5 packet note is:

V. Anantharam and P. Tsoucas,
“A proof of the Markov chain tree theorem,”
Statistics & Probability Letters 8 (1989), 189--192,
DOI 10.1016/0167-7152(89)90016-3.

## 5. G5 internal provenance

The exact internal line of development is:

1. B/G3--G4: sparse fixed-atom packet chart and entropy route;
2. D/G4: finite graph, packet-boundary and terminal-class interfaces;
3. D/G5: directed-tree real packet and protected-segment lazy composition;
4. B/G5: reader-specific and global harmonic--Poisson boundary certificates;
5. C/G5: complete-trial trace semantics, literal state allocation and BOS
   ordinary-clock compiler; and
6. B/G5 continuation: one canonical theorem plus the exact hub--leaf
   obstruction proving worst-case optimality of the `s - 1` affine-feature
   budget.

Every source, receipt, branch and review keeps its original identity. The
canonical synthesis does not retroactively transfer authorship or verification
status among those components.

## 6. Targeted current-status search

The 10 December 2026 search covered:

1. the current arXiv and IEEE records for arXiv:2406.06312;
2. exact-phrase and subject searches for finite-state entropy testing at an
   intermediate Shannon level;
3. searches for later finite-memory entropy state bounds and affine stationary
   fibre lower bounds;
4. the COLT finite-memory uniformity and bias-estimation sources; and
5. the two constant-word entropy-estimation comparators above.

No later primary item was found in those channels that states the same
intermediate-level `Theta(n)` result under the exact BOS finite-state contract,
the same finite-
\(n\) bound

\[
S\ge(n-1)2^{-\varepsilon/w},
\]

or the hub--leaf worst-case sharpness theorem for exact affine packet fibres.

This is a targeted negative result only. It does not exhaust citation indices,
unpublished manuscripts, differently named equivalent constructions,
non-English sources, theses, or results appearing after the assessment cut.

## 7. Candidate contribution boundary

The narrow candidate contribution consists of the exact assembly of:

* a real finite packet formed by directed trees or protected lazy
  minorization;
* an affine chart with actual-rank sparsification on a fixed-atom slice;
* a strictly positive entropy-separated alternative;
* one global harmonic--Poisson boundary identity under the ordinary clock;
* a direct limsup-to-one-horizon contradiction;
* the literal reverse-hierarchy upper compiler at fixed parameters; and
* the hub--leaf theorem showing that `s - 1` affine features are universally
  necessary in the worst case, despite the scalar nature of the reader packet.

The theorem does not claim that every machine needs `s - 1` independent
features. Its rank-refined and structured reductions explicitly identify
machines for which fewer suffice.

## 8. Open priority obligations

Before a certified novelty or resolution claim, the programme still requires:

* independent review of the exact full composition and sharpness theorem;
* broader citation-index and author-publication searches;
* comparison with finite-statistics and finite-memory hypothesis-testing
  literature under equivalent but differently parameterized models;
* review of unpublished and contemporaneous 2026 work; and
* a public authorship and contribution statement acceptable to all relevant
  human and institutional standards.

Accordingly, CSP-0028 remains `OPEN_SUPPORTED`, the proof remains
`WORKING_PROOF`, and priority remains `PARTIAL/PENDING`.

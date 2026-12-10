# CSP-0028 G5 source alignment and priority dossier

Assessment date: 10 December 2026.

Disposition: **public-primary-source comparison closed at the 10 December 2026
cut; exhaustive novelty certification unavailable**.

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

## 2. Finite-memory hypothesis-testing antecedents

The finite-statistic model predates the entropy problem. These sources establish
model and method precedence; none states the intermediate Shannon-entropy
promise or its alphabet-dependent state order.

### 2.1 Classical finite statistics

Thomas M. Cover, *Hypothesis Testing with Finite Statistics*, Annals of
Mathematical Statistics 40(3), 828--835 (1969), studies simple binary
hypothesis testing with a finite-valued statistic. Its update may depend on the
sample index. Cover proves that four statistic values suffice for asymptotically
zero error under the stated simple-hypothesis assumptions. This is precedence
for finite-statistic testing, but not for the BOS homogeneous transition
contract or a composite entropy property.

Martin E. Hellman and Thomas M. Cover, *Learning with Finite Memory*, Annals of
Mathematical Statistics 41(3), 765--782 (1970), studies a time-invariant
randomized finite-memory statistic for two simple iid hypotheses and a fixed
decision partition. This is the closest classical model ancestor: it already
contains homogeneous randomized updates and a fixed decision. Its theorem is a
Bayes-error characterization for two supplied distributions as the number of
states grows. It does not contain an unknown categorical distribution,
intermediate entropy level, affine sparse fibre, or an order in alphabet size.

Primary records:

* https://doi.org/10.1214/aoms/1177697590
* https://doi.org/10.1214/aoms/1177696964

Tomer Berg, Or Ordentlich and Ofer Shayevitz,
*Deterministic Finite-Memory Bias Estimation*, COLT 2021, and their related
finite-memory binary-hypothesis work sharpen this line for deterministic
machines and Bernoulli laws. These results are direct precedent for state/error
tradeoffs and finite-state estimation; they are not entropy-property tests over
an alphabet whose size grows.

### 2.2 Uniformity testing in the BOS model

The closest direct finite-state property-testing antecedent is:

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

### 2.3 Deterministic and finite-horizon finite-memory refinements

Tomer Berg, Or Ordentlich and Ofer Shayevitz,
*Binary Hypothesis Testing with Deterministic Finite-Memory Decision Rules*,
IEEE ISIT 2020, studies two supplied Bernoulli hypotheses with a deterministic
time-invariant `S`-state update and a fixed terminal decision map after a long
run. Its asymptotically tight error lower bound, and its comparison with
randomized machines, are direct precedence for state/error tradeoffs in the
same asymptotic finite-memory lineage. It is not equivalent to CSP-0028: the
hypotheses are simple and known, the alphabet is binary, and no composite
entropy promise or alphabet-size order is present.

The older finite-time branch includes Richard A. Flower and Martin E. Hellman,
*Hypothesis Testing with Finite Memory in Finite Time* (1972), and Thomas M.
Cover, Michael A. Freedman and Martin E. Hellman, *Optimal Finite Memory
Learning Algorithms for the Finite Sample Problem* (1976). These works make
finite horizon and knowledge of sample size part of the decision problem. They
are material precedence for finite-state testing at a prescribed horizon, but
not for a single homogeneous machine required to satisfy the BOS ordinary-time
limsup criterion for every sufficiently late observation time.

Primary records:

* https://arxiv.org/abs/2005.07445
* https://doi.org/10.1109/ISIT44484.2020.9174505
* https://doi.org/10.1109/TIT.1972.1054820
* https://doi.org/10.1016/S0019-9958(76)90456-3

## 3. Entropy testing and estimation under nearby resource contracts

### 3.1 Finite-horizon entropy threshold testing with limited workspace

Steve Chien, Katrina Ligett and Andrew McGregor,
*Space-Efficient Estimation of Robust Statistics and Distribution Testing*,
Innovations in Computer Science 2010, gives a general finite-stream property
testing framework. For a statistic \(\pi\), its contract separates
\(\pi(p)<a\) from \(\pi(p)>b\) using a prescribed finite number of iid samples
and workspace measured in bits. Its entropy specialization tests entropy below
one sufficiently large constant against entropy above another and derives an
explicit sample/space tradeoff.

This is material precedence for **entropy threshold testing with limited
memory**. It prevents any claim that G5 is the first limited-memory entropy
threshold test. It is not equivalent to CSP-0028 for four concrete reasons:

1. the algorithm has a prescribed finite sample horizon and uses horizon-sized
   counters and phases, whereas BOS charges one fixed finite homogeneous state
   machine observed at every ordinary time;
2. memory is workspace in bits, with final post-processing treated separately,
   rather than literal persistent-state cardinality;
3. its entropy example separates two absolute entropy thresholds, not
   \(H(p)=\alpha\log_2 n\) from
   \(H(p)\le\alpha\log_2 n-\varepsilon\); and
4. it does not state the finite bound
   \((n-1)2^{-\varepsilon/w}\), the affine packet construction, or a matching
   \(\Theta(n)\) state theorem under the BOS limsup contract.

The BOS 2025 paper itself cites this work as prior entropy-threshold literature
and nevertheless poses the intermediate-level finite-state question in Section
VII. That source relationship supports the model distinction; it is not, by
itself, novelty certification for G5.

Primary record:

* https://www.cs.cmu.edu/~avrim/IC10/Papers/ChienLigettMcGregor.pdf

### 3.2 Entropy identity and uniformity-style tests without memory bounds

Clément L. Canonne and Joy Qiping Yang,
*Entropy Testing and Its Application to Testing Bayesian Networks*, NeurIPS
2024, studies the finite-sample identity problem
\(p=q\) versus an entropy gap. For uniform \(q\), this includes the endpoint
\(H(p)=\log_2 n\) versus entropy bounded below that maximum. It is a relevant
property-testing comparator, but it does not impose a finite-state or streaming
memory constraint and it treats the endpoint \(\alpha=1\), not the protected
intermediate level \(0<\alpha<1\).

Primary record:

* https://proceedings.neurips.cc/paper_files/paper/2024/hash/9a8358cb19c4e7a5baf2c4e4b7602874-Abstract-Conference.html

Earlier generation-oracle entropy approximation, including Batu, Dasgupta,
Kumar and Rubinfeld, gives sublinear-sample entropy approximation with no
literal finite-state contract. It is precedence for sample access and entropy
estimation, not for the BOS state-complexity theorem.

### 3.3 Constant-word streaming comparators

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

### 3.4 One-pass streaming distribution testing

Ilias Diakonikolas, Themis Gouleakis, Daniel M. Kane and Sankeerth Rao,
*Communication and Memory Efficient Testing of Discrete Distributions*, COLT
2019, studies uniformity/identity and closeness testing in a one-pass streaming
model with an explicit memory budget, and proves sample--memory tradeoffs and
nearly tight lower bounds for uniformity. This is material precedence for
distribution testing under memory constraints. Its charged resource is a bit
budget over a finite stream, rather than the cardinality of one fixed
homogeneous machine observed under an ordinary-time limsup; it does not test an
intermediate entropy level.

Primary records:

* https://proceedings.mlr.press/v99/diakonikolas19a.html
* https://arxiv.org/abs/1906.04709

### 3.5 Equivalence and precedence matrix

| Source | Clock and sampling | Charged memory | Promise / target | Relation to CSP-0028 |
|---|---|---|---|---|
| Cover 1969 | iid simple hypotheses; update may depend on time | finite statistic values | decide between two supplied laws | model ancestry; not homogeneous BOS and not entropy |
| Hellman--Cover 1970 | iid simple hypotheses; homogeneous randomized update | number of finite states | Bayes error for two supplied laws | direct randomized-FSM ancestry; no composite entropy property |
| Berg--Ordentlich--Shayevitz 2020 | iid Bernoulli simple hypotheses; deterministic homogeneous update; asymptotic decision | literal state count | deterministic finite-memory binary testing | direct state/error precedence; known binary laws, not composite entropy |
| Flower--Hellman 1972; Cover--Freedman--Hellman 1976 | prescribed finite horizon or sample-size-aware finite-state testing | finite states | two supplied simple hypotheses | finite-time ancestry; different clock and no entropy property |
| Berg--Ordentlich--Shayevitz 2022 | iid categorical stream; asymptotic finite-state test | literal state count | uniformity versus TV separation | same resource model; different property and reference geometry |
| Diakonikolas et al. 2019 | finite one-pass iid stream | workspace bits | uniformity/identity and closeness testing | memory-constrained distribution-testing precedence; not literal BOS states or entropy |
| Chien--Ligett--McGregor 2010 | prescribed finite iid stream and terminal decision | workspace bits, counters and stored samples | generic statistic thresholds; entropy below/above constants | material entropy-threshold precedence; different clock, resource and thresholds |
| Batu et al. | finite generation-oracle samples | unrestricted algorithmic workspace in the stated sample theorem | multiplicative/additive entropy approximation | sample-complexity ancestry only |
| Canonne--Yang 2024 | finite iid sample test | no finite-state constraint | entropy identity; uniform endpoint as a special case | endpoint/property comparator; no memory theorem |
| Acharya et al. 2019; Aliakbarpour et al. 2022 | finite iid stream | constant number of words | entropy estimation | streaming-space comparator; not literal finite-state cardinality |
| BOS 2025 | one iid symbol per homogeneous update; ordinary-time limsup | literal finite-state count | entropy estimation and the open intermediate-level test | protected source and exact contract |
| Managoli--Prabhakaran 2026 | adaptive adversarial selection from hypothesis sets | randomized finite-state test | adversarial simple/composite hypotheses | later nearby model; not iid Shannon entropy |

The matrix separates four questions that keyword searches can conflate:
finite-sample versus ordinary-time asymptotic risk, bits/words versus literal
states, endpoint/uniformity versus an intermediate entropy level, and simple
hypotheses versus a composite entropy promise.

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

## 6. Public-primary-source comparison at the assessment cut

The 10 December 2026 search was rerun after publication of PRs #29--#30. It
covered:

1. the current arXiv and IEEE records for arXiv:2406.06312;
2. exact-phrase and subject searches for finite-state entropy testing at an
   intermediate Shannon level;
3. searches for later finite-memory entropy state bounds and affine stationary
   fibre lower bounds;
4. the COLT finite-memory uniformity and bias-estimation sources; and
5. the deterministic and finite-horizon finite-memory testing line through
   Flower--Hellman, Cover--Freedman--Hellman and Berg--Ordentlich--Shayevitz;
6. the one-pass streaming distribution-testing work of Diakonikolas et al.;
7. the finite-horizon entropy-threshold work of Chien--Ligett--McGregor and the
   generation-oracle entropy literature;
8. the entropy-identity result of Canonne--Yang;
9. the two constant-word entropy-estimation comparators above;
10. DBLP and the current publication pages of Tomer Berg, Or Ordentlich and
   Ofer Shayevitz through the available 2026 records; and
11. 2025--2026 finite-state hypothesis-testing records using nearby terminology.

No primary item in those channels was found that states the same
intermediate-level `Theta(n)` result under the exact BOS finite-state contract,
the same finite-
\(n\) bound

\[
S\ge(n-1)2^{-\varepsilon/w},
\]

or the hub--leaf worst-case sharpness theorem for exact affine packet fibres.
This statement is about the inspected public records, not about all possible
prior work.

One relevant 2026 comparator is M. A. Managoli and V. M. Prabhakaran,
*Memory Constrained Adversarial Hypothesis Testing*, arXiv:2605.12063. It also
uses a time-invariant randomized finite-state test, but its samples are selected
adaptively by an adversary from hypothesis-dependent distribution sets. It does
not state the iid Shannon-entropy promise, the fixed-atom affine packet, or the
finite bound studied here. It is therefore a nearby model comparator, not a
resolution of CSP-0028.

The available 2026 author/index records surfaced other topics, including
maximal correlation under cardinality constraints, quantized parameter
side-information, coding under fully homomorphic encryption, lattice
quantization and matrix multiplication. None of the surfaced records states a
later finite-state intermediate-entropy theorem. This observation is limited
to the records actually indexed at the assessment time.

This is a bounded negative result only. It does not exhaust citation indices,
unpublished manuscripts, differently named equivalent constructions,
non-English sources, theses, or results appearing after the assessment cut.

### 6.1 Why exhaustive priority cannot be closed locally

The remaining obstacle is evidentiary rather than a missing keyword query.
An exhaustive priority certificate would require all of the following, none of
which is available from the repository or open indexes alone:

1. complete citation-graph coverage across subscription indexes and
   conference proceedings, including records that cite the journal DOI rather
   than the arXiv identifier;
2. access to unpublished, submitted, withdrawn, and contemporaneous manuscripts
   whose titles may not mention entropy, finite states, or memory complexity;
3. multilingual and thesis coverage sufficient to rule out equivalent results
   under different terminology;
4. an identity-level contribution and disclosure review by the relevant human
   participants; and
5. an independent expert comparison of mathematical equivalence, not merely a
   bibliographic string search.

Because universal absence from those channels cannot be proved from the
available evidence, the scientifically correct two-part disposition is:

* `PUBLIC_PRIMARY_SOURCE_COMPARISON_CLOSED_AT_2026-12-10`; and
* `EXHAUSTIVE_NOVELTY_UNCERTIFIED`.

The first statement means that the reproducible public-source task described in
this dossier has been completed and classified. The second records the concrete
evidentiary limit. Neither is a positive novelty claim.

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

### 7.1 Precedence and candidate contribution, separated

The following are established precedents and therefore excluded from any G5
priority claim:

* finite-statistic and homogeneous randomized finite-memory hypothesis testing;
* deterministic finite-memory state/error bounds and finite-horizon finite-state
  testing for supplied simple hypotheses;
* entropy estimation and entropy threshold testing with finite samples and
  limited workspace;
* one-pass streaming distribution testing with explicit memory budgets;
* finite-state uniformity testing and stationary-equation lower bounds;
* constant-word entropy estimation with linear sample dependence; and
* every classical Markov, convexity, entropy and concentration ingredient
  listed in Section 4.

The only candidate contribution boundary left by the comparison is the exact
combination under the BOS contract: the intermediate equality-versus-lower
promise, the displayed finite state lower bound and actual-rank refinement, the
ordinary-clock harmonic--Poisson composition, the literal fixed-parameter
linear-state upper compiler, and the worst-case exact-affine-feature obstruction.
Whether that combination is novel remains uncertified pending the inaccessible
and human-review channels identified above.

## 8. Documentary closure and residual dependencies

The repository-side priority task is closed to the following extent:

* the exact question and resource contract are pinned;
* direct classical, finite-state, streaming, entropy-threshold and entropy-
  identity comparators are classified by equivalence rather than keyword;
* material precedence is attributed explicitly; and
* the candidate contribution is narrowed without asserting first discovery.

Before a certified novelty or resolution claim, the programme still requires:

* independent review of the exact full composition and sharpness theorem;
* broader citation-index and author-publication searches beyond the channels
  listed above;
* comparison with finite-statistics and finite-memory hypothesis-testing
  literature under equivalent but differently parameterized models;
* review of unpublished and contemporaneous 2026 work; and
* a public authorship and contribution statement acceptable to all relevant
  human and institutional standards.

Accordingly, CSP-0028 remains `OPEN_SUPPORTED`, the proof remains
`WORKING_PROOF`, and priority remains `PARTIAL/PENDING`. No further repetition
of the same open-index searches is a scientific dependency. The unresolved
dependencies are a qualifying independent mathematical/equivalence review,
identity-level contribution disclosure, and evidence from inaccessible or
nonpublic channels. The local programme has closed the reproducible
public-primary-source comparison but cannot honestly convert it into exhaustive
novelty clearance.

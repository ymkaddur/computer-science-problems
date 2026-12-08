# Exact state complexity of finite-memory entropy estimation

Status: externally documented open question, provisionally supported as of 8 December 2026 (limited subsequent-literature check); pending independent current-status review. This is not a new conjecture originated by this programme.

## Original formulation

Let X_t be i.i.d. samples of an unknown distribution p on [n]. A finite machine has S states, a predetermined initial state, a possibly randomized time-homogeneous transition depending only on the current state and sample, and a fixed real-valued entropy estimate assigned to each state. Define S*(n,eps,delta) as the smallest S such that the supremum over p of the limsup as t tends to infinity of the probability of absolute Shannon entropy estimation error greater than eps is at most delta. Entropy is measured in bits. No free clock, externally retained sample counter, growing program or uncounted persistent state.

For fixed eps=delta=0.1, determine the sharp order in n of S*. In particular, is S*=Theta(n), or is a superlinear factor necessary? This is a fixed-accuracy subcase of the authors' explicitly identified polylogarithmic gap, not a separately counted variant of that question.

## Evidence and bounds

T. Berg, O. Ordentlich and O. Shayevitz, Memory Complexity of Estimating Entropy and Mutual Information, IEEE Transactions on Information Theory 71(5), 3334–3349 (2025), DOI 10.1109/TIT.2025.3547871; arXiv:2406.06312v3, 23 April 2025, https://arxiv.org/html/2406.06312v3. Read Sections I, IV–V and VII at theorem/argument level, including the exact performance criterion and explicit unresolved gap. Theorem 1 gives O(n log^4 n) at fixed tolerances above the stated Morris-counter bias threshold, for sufficiently large n. Theorem 2 gives Omega(n) at eps=0.1. Section VII asks whether the polylogarithmic overhead is necessary and proposes intermediate entropy-level tests for a sharper lower bound. Targeted searches of the title, author combination, entropy estimation with finite memory and subsequent state-complexity bounds did not establish a resolution; this is not an exhaustive novelty search. The finite-state uniformity-testing lower bound and finite-memory bias estimation are dependencies, not discoveries here.

## Strategic significance and route

This problem isolates persistent state from sample acquisition and from real-valued output precision. The transition matrix is affine in the unknown input distribution. Its stationary and limiting Cesaro laws are rational functions built from directed tree/forest coefficients, and the same machine must separate many entropy levels, not merely uniformity. A possible direction is to quantify the necessary geometry of posterior likelihood profiles across a family of different entropy level sets, or to construct a compressed randomized expectation machine that avoids simultaneous retention of the observed symbol and a separate counter. Reducible and periodic machines, the order of sup and limsup, randomized transitions, and arbitrary fixed estimates must be retained. Do not equate exact affine transport of probability curves with these sample-driven machines or assume irreducibility without justification. No new asymptotic bound is claimed.

Final independent literature review and deduplication remain outstanding.

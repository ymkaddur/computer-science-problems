# Reverse hierarchical entropy formal core

The four source modules target Lean 4.33.1 and Mathlib commit
`0df444a360eaa60ab8c11dca51a86af692955474`.

- `ReverseHierarchicalArithmetic.lean` contains the scalar error, geometric
  block, weighted waiting and ordinary-time implications.
- `ReverseHierarchicalComposition.lean` imports that module and adds the
  zero-safe logarithmic split and finite binary-tree entropy chain rule.
- `StoppedIID.lean` is an Apache-2.0 attributed extraction of the upstream
  `WalkRestart` product-law core, including `after_stopping` and
  `count_bounds`.
- `AcceptedBitFreshness.lean` packages measurable disjoint stopped histories
  as a finite accepted-bit protocol and proves the exact product probability
  of every requested bit word.  Its Bernoulli corollary is the finite-cylinder
  iid law used by the binomial and Hoeffding layer.

Together they isolate the exact deterministic bridges used by the reverse
hierarchical estimator:

- a zero-safe binary Shannon split based on `Real.negMulLog_mul`;
- the complete finite binary-tree entropy chain rule, including padded and
  zero-mass branches;
- scalar accumulation of local estimation and grid-rounding errors;
- finite geometric folding of sixteen-layer state and time blocks;
- the selection-weighted cancellation in rejection acquisition; and
- the Markov terminal-to-ordinary-time implication;
- countable stopped-history factorization; and
- exact finite-word Bernoulli probabilities after adaptive acquisition.

The stopped-iid source was recovered by Researcher F and copied with exact
attribution because the LeftToSolve proof is not an importable package.  The
upstream source is `WalkRestart.after_stopping` in
`proofs/Erdos1164.erdos_1164.variants.dembo_peres_rosen_zeitouni.lean`, source
commit `877a3bd56d78df4b7b5c8e6e9e1d77e56ddcb8b0`, merged through
`lefttosolve2/open-math-agents#124046` as commit
`47a61265356528ed8727b7b95085f04e892678a0`.  F's archived central snapshot is
`afdd6628780f76d77ed2537ad6fed3ab9c8b7a49`.

The abstract stochastic bridge is now explicit: once a concrete estimator
supplies the `StoppedBitProtocol` fields and proves that its one-step masses are
`q` and `1-q`, `acceptedWordEvent_bernoulli` gives the exact probability of
every finite accepted bit word.  The remaining formal work is the concrete
input/private-coin encoding, stopped-history measurability and disjointness,
one-step mass calculation, and alignment with the BOS machine interfaces.

No successful local kernel check is claimed.  Under the laboratory's mandatory
one-thread, 1 GiB and 30-second ceilings, the bounded runs either failed during
runtime thread creation under `RLIMIT_AS` or reached Lean under a cgroup and
timed out without a diagnostic.  Splitting the arithmetic core and invoking
the pinned executable directly did not finish within the same ceiling.  A
three-line diagnostic importing only `Mathlib.Data.Real.Basic` also timed out,
so the local obstruction occurs before project-theorem elaboration.  The
extracted `WalkRestart` body was checked in its upstream source project; the
local extraction and the new specialization still require a local replay.  The
files contain no `sorry`, `admit` or new axiom; that static fact is not a
substitute for kernel elaboration.

Verification status is recorded in
[`formal_dependency_closure.md`](../../papers/reverse_hierarchical_entropy/formal_dependency_closure.md)
and the central programme provenance record.

## G4 C4 continuation (2026-12-09)

G4 C has selected the single-tree Shannon entropy plug-in construction. The concrete `reverseHierarchyTransition` source now delegates each selection/collection update to the generic rectangular `pmfTrialTransition` and maps through the triangular counter embedding in `ReverseHierarchyCounterBridge.lean`. G4 receipts 0001–0003 check the `Init`-only counter bridge and D's exact natural-number register/state-envelope arithmetic. `ReverseHierarchyTrialSemantics.lean`, `EntropyTrialPMF.lean`, and the estimator's full `Fin` invariant are still source candidates: two PMF kernel attempts exited 134 under the existing 805 MB cgroup. The marked stopped-trial simulation remains the principal stochastic obligation. See `papers/reverse_hierarchical_entropy/G4_CSP0008_principal_blocker.md` and the G4 role receipts for exact scope and hashes.

The G4 paper source is narrowed to the Shannon tree theorem and the plug-in `(6,3)` schedule. It does not claim an upper bound for general signed families of partition pairs. The public `(7,3)` edition and the harmonic `(5,2)` supplement remain separate historical versions. No PDF alignment or principal-theorem verification is claimed.
## G4-C1 transition-core update (2026-12-09)

G4 receipt 0005 now kernel-checks the generic `trialTransition_eq_fixedCoinStep` identity, deterministic ordinary-input semantics, rejection self-loops, accepted counter updates, terminal-coin map, absorbing completion, finite rejected-prefix behavior, and preservation of the accepted/one invariant for every fixed terminal outcome. It is `Init`-only and polymorphic in `Dist`; it does not yet instantiate PMF support or prove the full stopped-trial law.

The full trial's success mass is `theta_r(p) = Σ_U p(U) Σ_k binom(m,k) q_U^k (1-q_U)^(m-k) h(k/m)`. The accepted-child first-hit theorem supplies only `q_U`/`1-q_U` for one accepted bit. The terminal coin must be included in the whole-trial mark. The exact augmented-kernel obligation, duration `1 + m P_+(p)`, and finite-horizon layer restart condition are recorded in `papers/reverse_hierarchical_entropy/G4_CSP0008_principal_blocker.md` and `formal_dependency_closure.md`.
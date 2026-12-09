# Independent review of the CSP-0008 stopped-IID interface

**Scope:** B's G4 CSP-0008 working edition `papers/reverse_hierarchical_entropy/editions/20261209/main.tex` (SHA-256 `BE84E0A2252B3808211EC058AB9BB8EC73B897E3AF599688BA54674BEDDD6D1C`) and the attributed stopped-IID extraction in C's archived/source-snapshot worktree. This review is a mathematical interface assessment, not a claim that the full CSP-0008 principal theorem is verified.

## Reusable interface

The concrete reusable result is the stopped-prefix product factorization:

`P(prefix-history A_i ∧ shifted-future B_i) = P(prefix-history A_i) P(B_i)`.

The attributed source `WalkRestart.after_prefix` proves it from independence of disjoint coordinate blocks under the infinite product measure and invariance of the shifted tail law. `WalkRestart.after_stopping` sums this identity over a countable pairwise-disjoint family of stopped histories. `after_stopping_bounds` converts uniform restarted-event bounds into unconditional bounds, and `count_bounds` iterates them when the next state and duration depend on the past.

The extracted source is `formalizations/reverse_hierarchical_entropy/StoppedIID.lean`, SHA-256 `C5B86595D318748B1B0975033955AF820AD27FBD7277538C50EA1ED3D86FAF90`, in C's archived/source-snapshot branch `research/c4-csp0008-principal-20261209-g3-source-snapshot` at `c5c2d1b7fce6a7b68b96a886b2e7c04673883481`. It attributes the extraction to `evstki/open-math-agents`, source commit `877a3bd56d78df4b7b5c8e6e9e1d77e56ddcb8b0`, merged PR `lefttosolve2/open-math-agents#124046`, merge commit `47a61265356528ed8727b7b95085f04e892678a0`, source blob `f867996c8094d9eeed12f0451e6e3c20b71ae4e0`, Apache-2.0. The local README explicitly says this extraction has not completed kernel elaboration under the laboratory's bounded environment; upstream checking does not substitute for a local receipt.

## Hypotheses that matter

The stopped theorem is correct provided that:

1. each `A_i` is measurable and depends only on the finite prefix of length `time i`;
2. the stopped-history cylinders are pairwise disjoint;
3. each restarted event `B_i` is measurable;
4. the stopping histories cover the event being bounded (for an unconditional probability-one restart, their total mass must be one); and
5. the one-step conditional probability bounds hold for every nonempty history.

The theorem itself only sums over the supplied histories. It does not silently prove almost-sure termination: if there is positive mass on an infinite wait, that mass is outside the union. This is a genuine proof obligation for any concrete instantiation.

## CSP-0008 application

The G4 reverse-hierarchy protocol selects a parent cell by an accepted sample, then restarts the stream to acquire subsequent accepted samples within that parent. Conditional on the parent being selected, its mass is positive; the waiting time to the next sample in that parent is geometric and finite almost surely. A parent of zero mass is never selected and must be excluded from the conditional restart claim. With these cases separated, each restart time is a stopping time for the iid input filtration, and the future stream is independent with its original law. The accepted subsequence is iid from the conditional law on the parent. The selection-weighted expected-wait cancellation is valid: `P(U)·(m/P(U))=m` for `P(U)>0`.

I found no counterexample to this stopped-IID step under those conditions. The important caveat is formal: C's own README lists concrete private-coin/input encoding, stopped-history measurability and disjointness, one-step mass calculation, and BOS-machine alignment as remaining obligations. The local extraction has no successful bounded kernel receipt, and the full principal CSP-0008 theorem is not thereby verified.

## Reuse in CSP-0028

CSP-0028's lower-bound proof does not itself need an adaptive stopping-time argument, so this is not a dependency of the finite-packet lower bound. The interface is reusable for any future finite-state estimator or phase-based protocol whose sample consumption is determined by the past. It must not be used to replace the deterministic occupation/residual argument in CSP-0028.
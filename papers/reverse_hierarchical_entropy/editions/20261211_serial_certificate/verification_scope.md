# Serial verification scope — 11 December 2026

Manually transcribed receipt of the observed bounded checks, cross-checked against preserved manifests. Not a verbatim transcript. Prior 25 named results are recorded in [the active edition](../20261211_active_certificate/verification_scope.md), pinned at fb675d145bd33dedbf6bd2b262ffeb6b4bf907ba. There are 32 additional named checked declarations in eight successful checks, 57 cumulatively, not independent problem resolutions.

Lean 4.33.1 (819816b2e0a3bf405af45ae5c7af2491d8f5bee6), -j1 -M 768 -DwarningAsError=true, LEAN_NUM_THREADS=1, memory.max=805306368, memory.swap.max=0, cpu.max=100000/100000, pids.max=32, RuntimeMaxSec=25s with one-second TERM grace. Each successful job verified inherited and preceding artifact manifests, exited zero and reported own_lease_released_after_observed_exit=true. Axiom reports contained only standard Lean axioms (propext, Quot.sound, Classical.choice where applicable); no sorryAx in the named successful declarations. No new toolchains, dependencies, models or remote computation.

| Attempt / module | LF source SHA-256 | Olean SHA-256 | Named declarations |
|---|---|---|---|
| 0010 FiniteParentCancellation.lean | 6ecf8eec955e71649ad257b3c2fc0197211a8240336f3e119c170788a5f17aea | ce011a99005dac76a744bf4171a891dd4d025357385f46bb63384cf212894548 | 4 |
| 0012 FiniteSerialWork.lean | 774b4ac16ee741dcfcf10f62bddc7f7c4c8a5eb5e64bd20475abd33e533c00fd | 7e8544beea4b6bb8285fc8c943a37c58e005f192f7b4714d9e9b5e02f4a37308 | 4 |
| 0013 FiniteCompiledSerialBudget.lean | 39643b6b7371a9982fa4cabd03787203fb78680ca9948dd3c0149c847c3d2d0b | 6fcece5c5d550e6a9c4479c1ce8a31c2ff8405b7a5f78f9651309486eb51f94c | 5 |
| 0014 FiniteSerialIdeal.lean | c028e7f15bff094ee34c9fcfca8d0ca35506e97e5caf627965e3e29b8739d9bc | 9c1617cbe431e9e96925d6aaacc1c57e329e777b56738ef813acb31a716a791d | 4 |
| 0016 FiniteProductMoments.lean | e110192c036ca8a9e420c7d4ff7ed11ee3ed5f37d851d901248eaa5a8bae3673 | 31b26fa8be767f4fc2dff6d9787cced02e17c0cc33e48046b88ae88ba0696b7b | 3 |
| 0018 FiniteLengthHazards.lean | 484ef0f5725c42308fea514971af14d17f979ff3e445500d550179d2a1b0e1e6 | e88ff067477931b7cd830766a6a761af69b1d14d8db569d757ad5ad3d4028822 | 4 |
| 0020 FiniteCompiledPerturbation.lean | fca4cacca86683311f505b0178c73350d4821a04519c1a7f8335b22661b29233 | c558e1778baeb01b94fbb94cec8422c98555f053b8041ff3649ed3582693e4ee | 4 |
| 0021 FiniteSerialMomentBridge.lean | 699a73479ca3b49fb8e25792f84c313662eae2e25139c90f6cacad87033c4caf | 0a9ae59b0823474e6fd8e4961ca1ac2d568f06a7b234b6a3931c9257b6b0cddf | 4 |

Exact named declarations:

- FiniteParentCancellation: parent_group, root_dead_zero, root_inverse_cancel, root_inverse_bound.
- FiniteSerialWork: serial_dead_harmonic, serial_work_drift, totalWork_upper, serialWork_nonnegative.
- FiniteCompiledSerialBudget: codeStep_nonnegative, code_dead_zero, compiled_work_balance, compiled_work_upper, compiled_absorption_budget.
- FiniteSerialIdeal: stageBitLaw_nonnegative, idealOutput_reader, serialHarmonic_unit, compiled_event_bound.
- FiniteProductMoments: sumLaw_mean, centered_second_moment, second_moment_event.
- FiniteLengthHazards: weighted_work_exact, weighted_reader_exact, parityWeight_first_nonzero, rationalBlockHazard_ok.
- FiniteCompiledPerturbation: codeKernel_inactive_reader, compiled_coupled_row, compiled_coupled_prefix, compiled_grid_prefix.
- FiniteSerialMomentBridge: wordLaw_length, word_output_reader, word_sum_reader, compiled_moment_event.

Unsuccessful checks 0009, 0011, 0015, 0017 and 0019 were corrected in 0010, 0012, 0016, 0018 and 0020 respectively; earlier source copies remain preserved. The 0008 RealOrderedMassInstance check remains unsuccessful and the exact cause is unconfirmed. Its retained reservation was recovered after observing that the owning WSL distribution was stopped and no competing compute process was found; the exact owner receipt was archived, not replaced by a success record. Attempt 0022, FiniteDyadicRegister.lean, exited 124, with its own reservation released after observed exit; no accepted declaration or olean is asserted for that candidate. This candidate is not part of the checked chain.

PDF_PENDING: bounded attempt 0023 on main.tex SHA-256 5d70c18d1d1da034922e7b23bd47005e79a62c7b809a8492b53948a285fe3d2a exited 65 at the existing-tool preflight (pdflatex, pdfinfo, pdftoppm required). No installation, remote build, or substitute PDF was used; the reservation was released after observed exit. No PDF for this revision exists in the publication.

Reproduction: pin the prior edition's exact source/artifacts and toolchain, then check the eight modules individually in the table order using the existing inherited finite-law artifacts and the preceding successful olean directories in LEAN_PATH. Preserve the same bounded reservation contract. This receipt does not authorize an unrestricted compilation.

Scope: actual compiled serial ordinary-work and absorption bounds including zero-mass parents; normalized rational parity length hazards and their exact work/reader recurrences; finite independent bit word laws and deterministic execution; additive centered moments; compiled moment-event inequality conditional on the pointwise decoder comparison and centering; coupled perturbation and grid-prefix inequality for the actual machine. No supplied terminal-risk premise for the moment-event inequality. The concrete decoder comparison, parity entropy bias, numerical scalar variance/work envelopes, complete dyadic word invariant, real instance and analytic/limiting shell remain to be integrated and checked. The fixed-tolerance Shannon result is a written candidate, not a fully kernel-certified theorem. Multiclass decision profiles are a separate written theorem with explicit joint regime and prior art, not a catalog closure. Independent review and priority audit remain pending.

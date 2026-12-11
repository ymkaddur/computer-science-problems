# Verification scope — 11 December 2026

This is a manually transcribed receipt of observed CoS command results, cross-checked against the preserved successful attempt manifests. It is not a verbatim terminal transcript. Replaying a completed session returned EXEC_SESSION_UNAVAILABLE; no verification was rerun solely to recover output. The original source and compiled artifact pairs, and the failed source attempts, remain preserved in the research workspace. The committed Lean files below are identified by their exact LF SHA-256 values.

Lean 4.33.1 (commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6). Single shared reservation, systemd cgroup: memory.max=805306368, memory.swap.max=0, cpu.max=100000/100000, pids.max=32, Lean -j1 -M 768 -DwarningAsError=true, LEAN_NUM_THREADS=1, RuntimeMaxSec=25s, one-second TERM grace. No model or new dependency installation. Successful commands reported observed_exit_code=0 and own_lease_released_after_observed_exit=true. Inherited dependency hashes were verified before checking. Inherited results are not counted here.

| Attempt | Exact source SHA-256 | Compiled artifact SHA-256 | Named declarations |
|---|---|---|---|
| 0001 FiniteActivePerturbation.lean | 0bcf747686d85edbf0f37f6ca72b2eb84f000b091503b17ee97fa1d0881079ca | c29a7a7ab851b6b849ae4ffd76066259a635f3861e9208de6fb2184d466ede3d | 4 |
| 0003 FiniteActiveBlock.lean | af256918e3c51ecc339d8293b2703a7bdb529a7962e0c1120925abdccf8c8039 | 2dd4b8527074767371519724c662343fd2677d5f5dc9dfdd0fab0b2b253f021d | 7 |
| 0005 FiniteParityBlockCompiler.lean | 93ea12dff85c4885db37a5509e56f90039cd28b57013a0d4b3d5263bedcfc4c9 | b17d978f52dc25ce4b7af9adc5adb7c51cbc284a1288f04ff58f3d6a24d4e303 | 9 |
| 0007 FiniteSerialHarmonic.lean | d0b8148ab6fcfbf9fda2f3b1542a4520ac9da42390ea75ccfae7b2dbe8f6856f | 757705f361a60ab983d97f91dcc4198b3dc03920c52028ea546aa0c15bb388ad | 5 |

The successful axiom reports contained standard Lean axioms (propext, Quot.sound, and Classical.choice where used), not sorryAx. The named declarations checked:

- FiniteActivePerturbation: coupled_rows, prefix_bound, coupled_prefix_bound, coupled_risk_transfer.
- FiniteActiveBlock: grid_left_marginal, grid_right_marginal, grid_mismatch, grid_risk_transfer, intervalBad_inclusion, absorption_budget, ordinary_event_upper.
- FiniteParityBlockCompiler: serialCode_card, serial_absorbing, root_reject, serialMachine_count, makeStage_slots, blockMachine_count, block_register_no_wrap, block_register_rescale, block_output_range.
- FiniteSerialHarmonic: headLaw_expectation, serial_harmonic, serial_horizon_harmonic, compiledSerial_row, compiledSerial_harmonic.

The 25 names refer to four successful kernel runs; this is not 25 independent problem resolutions. Other inherited kernel declarations are not included. Failed attempts 0002, 0004 and 0006 returned 1 and were corrected respectively in 0003, 0005 and 0007; the initial failures included simplification and reader/row identification issues. The failed sources are retained rather than retroactively relabeled as successes.

Attempt 0008 RealOrderedMassInstance.lean (SHA-256 d6a1924b1e1e5bfbad2946ad7bdc01ca2b75906981f943373151de2ba38bf35e) verified inherited dependencies and reported mathlib pin 0df444a360eaa60ab8c11dca51a86af692955474, then observed_exit_code=1 and children_unconfirmed_lease_preserved=true, outer exit 76. No accepted theorem or compiled artifact was observed. Exact cause unconfirmed. The reservation was retained. No further computation or PDF generation was attempted.

Reproduction: use the pinned toolchain and exact repository source bytes, and the existing inherited olean dependencies in the same order. Check the four modules in the order listed, each as an individual bounded Lean invocation with the options above and the correct LEAN_PATH for inherited and preceding artifacts. Do not replay an already completed job just to retrieve a transcript. Reproduction requires the same authorization and verified resource availability; this note does not authorize an unrestricted build.

Scope: finite positive-law perturbation, explicit grid weights, conditional absorption and risk interfaces, literal state accounting, and serial harmonic composition for supplied fixed hazard data. The real analytic shell, hazard instantiation, actual compiled work and moment obligations, decoder clipping, and final risk theorem are not all kernel-verified. Supplementary functional/profile theorems are written only. Independent review and priority comparison are pending.

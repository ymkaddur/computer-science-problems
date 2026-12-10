# Exact runner snapshots for G4 C4 receipts

These are byte-for-byte copies of the role-root PowerShell and Bash runners used for the bounded G4 checks. Their hashes are listed below. They contain absolute paths and role-specific lease ownership, so they are **audit snapshots**, not portable scripts to execute from this directory. The authoritative executable copies remain in the G4 C4 role root; each runner atomically acquires `generation_2/compute_lease.json`, invokes a transient `systemd-user-cgroup-v2` service with the existing limits, and releases only its own lease after an observed exit.

- `run_c4_counter_bridge_check.*`: receipts 0001/0002; corrected runner for the triangular/rectangular counter bridge.
- `run_c4_register_arithmetic_check.*`: receipt 0003; D's natural-number register schedule and state-envelope arithmetic.
- `run_c4_pmf_kernel_check.*`: receipt 0004; the two bounded PMF import attempts that exited 134.
- `run_c4_trial_core_check.*`: receipt 0005; generic one-step/private-coin semantics and counter invariant.
- `run_c4_trial_cardinality_check.*`: receipt 0007; concrete Fintype cardinality attempt (timeout).
- `run_c4_cardinality_core_api_probe.*`: receipts 0008–0009; probes for `Mathlib.Data.Fintype.Basic` and the smaller `Mathlib.Data.Fintype.Defs` (both timeout).
- `run_c4_finite_enum_core_check.*`: receipt 0010; Init-only finite enumeration/explicit Fin encoding core.
- `run_c4_finite_enum_bridge_check.*`: receipt 0011; Init-only finite-enumeration core plus the triangular accepted-child counter bound.

| Runner | SHA-256 |
|---|---|| `run_c4_counter_bridge_check.ps1` | `2d0ed4b7270e1fff2f9a538ef3f876490b6f63d1007b501b8737fb1c248cc660` |
| `run_c4_counter_bridge_check.sh` | `998f91217ff50338382b35ecfbbc0c93e2dfe07f32cf1117f1f267df5efdf9e4` |
| `run_c4_register_arithmetic_check.ps1` | `e89efa607bebea1feb95972e6d2ce363443e43dfbf3f3b1bcd331bd60f31b6f5` |
| `run_c4_register_arithmetic_check.sh` | `bbd6748e8d81c5b6a71139ab5f2bdcc54da3effa02b2d41c2430f852e1236915` |
| `run_c4_pmf_kernel_check.ps1` | `9fe51693072530f459c76e5390d4c091a702649c2ced77d1e51699a2d43f9e9e` |
| `run_c4_pmf_kernel_check.sh` | `e51386adf91aa0f9885d95d0a0c20611dc53a8d48a99dd08cfc996e0efcf85b8` |
| `run_c4_trial_core_check.ps1` | `20965b1ba0e3ca3a5c03a527ae669f4ed7571786abb5a4b90933322eaeaf954e` |
| `run_c4_trial_core_check.sh` | `4f8d2ce01536e7c5d8307570971d20495452a3ec80ceaf0477a7fb837e2470a8` |

- `run_c4_trial_cardinality_check.*`: receipt 0007; bounded attempt to kernel-check generic Fintype.card, timed out at the unchanged 28-second wall ceiling (exit 124).

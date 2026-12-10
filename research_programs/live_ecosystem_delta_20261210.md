# Living-source ecosystem delta: exact changes and non-changes

**Cut:** 10 December 2026 UTC. This record distinguishes repository activity, mathematical content, reported verification and F5 review. A commit, mirror refresh or source-reported kernel run is not an F5 kernel replay or an independent certification.

## LuminaBench

The current head inspected was `aef8a4a7fbb399358cd3453c510f00357a8c17c7` (6 December 2026). Two post-historical-cut results were read at statement and proof-architecture level.

1. **Triangular chocolate bar, `k=4m+1`.** The source proves Conjecture 8.1 of Miyadera--Nakamura--Fukui: the P-positions are exactly the origin and the interior positions satisfying `(x-1) xor y xor (z-1)=0`. The proof uses a slack function and two binary-halving lemmas. [Source record](https://github.com/LuminaBench/solved-conjectures/tree/aef8a4a7fbb399358cd3453c510f00357a8c17c7/solves/chocolate-bar-4m-plus-1).
2. **Expandable ultimately bipartite subtraction games.** The source refutes Ho's conjecture by the infinite family `{3,6k-1,6k+3}`, `k>=2`, whose nim sequence eventually has period two although move `9` can be adjoined without changing it. [Source record](https://github.com/LuminaBench/solved-conjectures/tree/79a2c4e06e85a3e9cc5f7bfd053d4c39dd860c67/solves/ho-bipartite-expansion).

Both records report Lean acceptance and independent finite checks. F5 read the source bodies but did not execute Lean or the checkers. Neither exact problem is an existing CSP card. The subtraction-game result supplies the action-grammar warning used in [Destructive identification and stopped rewards](destructive_identification_and_stopped_reward_quotients_20261210.md): an eventual trace need not certify non-expandability of the legal action set.

## Davis / `1337isnot1337`

Commit `c55315795107a6066f6203446ec8d0b6c2398fc2` (10 December 2026 06:05 UTC) adds a **partial** Lean verification to the existing Féray conjugate-power word dossier. The new formal scope covers:

- the factorization of `sigma tau sigma^2 tau^2` into the two ordered factors;
- conditional support and uniform pair counts after fixing the conjugacy class of `sigma tau`;
- the exact identity `sum_g 2^{C(g)}=(n+1)n!`; and
- a cycle-tail bound for the two factors under uniform inputs.

The general nonzero-power theorem, character and Witten-zeta estimates, limiting cycle laws, parity-coset mixing and sharp total-variation asymptotic remain in written proofs rather than in the reported formal scope. [Formalization scope](https://github.com/1337isnot1337/solved-conjectures/blob/c55315795107a6066f6203446ec8d0b6c2398fc2/results/feray-conjugate-power-word/FORMALIZATION.md).

This is a verification-strengthening event, not a newly independent resolution and not a status change for any current CSP card.

## 0thernes

The current archive mirror head inspected was `a72b965a14398528ab0cad5049cedcbbe18137aa` (10 December 2026 08:33 UTC). The commit changes the live-mirror timestamp and checksums. It retains the same reported scientific denominators: 71 public research entries and 127 results from 51 archive entries; 38 source repositories are newer than their archived pins. No theorem statement, proof body or result count changed in that commit.

It is therefore a custody/live-sync event, not new mathematical evidence.

## ymkaddur public research repositories

The eleven mandatory repositories were queried together. Their latest scientific heads remain the documented 27 November 2026 revisions, including:

- `terminal-contraction-lean` `55e44f41`;
- `quadratic-producer-rank` `08fef091`;
- `hadamard-transform-lean` `6494b274`;
- `gram-trace-bounds` `baa817d0`;
- `bregman-allocation-lean` `fc1e29ea`;
- `on-demand-precision-protocol` `04e42f31`; and
- `hankel-hidden-word` `a2368815` after the substantive `7dfc64c0` hidden-word result.

No later commit was found in the mandatory set at this cut. The source-text audit of their archived Lean bodies is recorded privately; no kernel was run.

## Classification

| Ecosystem | New since earlier historical cut | Scientific disposition |
|---|---|---|
| LuminaBench | two 6 December proof/refutation records | external resolved/refuted problems outside current CSP roster; one structural transfer |
| Davis | partial formalization of an existing result | stronger verification scope, not full formal coverage or new resolution |
| 0thernes | live mirror refresh | administrative/custody change only |
| ymkaddur | no later mandatory-repository head | no new live mathematical delta |

No canonical card, registry entry or certified-resolution count is changed by this living-source delta.

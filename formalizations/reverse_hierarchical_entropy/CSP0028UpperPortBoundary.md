# CSP-0028 upper-construction port boundary

Status: **ATTRIBUTED REUSE OF C5 KERNEL EVIDENCE; ANALYTIC INSTANTIATION PENDING**.

This record identifies the exact part of the reverse-hierarchical entropy
construction already ported to the repository's pinned Lean environment and
the exact obligations that remain before the matching CSP-0028 upper bound can
be represented as one kernel theorem.

It does not copy, rename or reattribute the C5 formal sources.

## Checked C5 source

Receipt:
[`formalization_check_0001_finite_trace_bos_success.json`](../../papers/reverse_hierarchical_entropy/verification_receipts/G5_C5/formalization_check_0001_finite_trace_bos_success.json)

Owner role: `C5`.

Exact source hashes:

| Source | SHA-256 |
|---|---|
| `FiniteTraceKernel.lean` | `0a4de2a9edfe9bc31514c985925700539bfcc80bed07d2584dfdaba91e46a002` |
| `LiteralStateBOS.lean` | `ca908a1b23471cbb9aee9aa803a2713503025ecaa7f2f56405779ceb6c49b7ce` |

The bounded check used Lean 4.33.1, `Init` only, one thread, no swap,
805306368 bytes of cgroup memory, warning-as-error and exit code zero. The
receipt reports no `sorryAx`.

## What is already verified

The checked declarations cover the finite deterministic and coding layer:

1. completion of every scheduled selected-parent trace;
2. normalization of the finite complete-trial law after first-hit reduction;
3. equality of path mass with the scheduled product;
4. same-layer and layer-boundary remaining-rank recurrences;
5. exact triangular and heterogeneous state-slot cardinalities;
6. an explicit list code with carrier `Fin S`;
7. simulation of binary-private-coin transitions through that code;
8. a BOS-shaped compiler with initial state, one-symbol next-state map and
   fixed decoder;
9. scaled terminal-plus-tail ordinary-time risk; and
10. eventual deterministic-time control from a terminal error and a tail
    estimate.

This is the machine-semantic and state-accounting core needed by the upper
construction. It rules out a free external clock, an uncounted sample array and
an informal union of layer automata.

## Obligations still written rather than checked

The receipt deliberately excludes the real probability and analytic layer:

* summation of the countable geometric rejection gap and the exact first-hit
  conditional law;
* the real entropy coin and `h + (1-h) = 1` at the probability level;
* binomial plug-in bias;
* conditional Hoeffding concentration;
* Markov's inequality as a probability theorem for the completion tail;
* instantiation of the full reverse-depth schedule and its transition table;
* the real/topological `limsup` formulation; and
* arbitrary signed partition families.

The written upper proof supplies those arguments and its scoped reviews check
the state inventory and zero-mass cases, but the C5 receipt does not promote
them to kernel evidence.

## CSP-0028 threshold adapter

Once the entropy estimator is instantiated at accuracy `epsilon/3`, attach the
fixed decision threshold

\[
 \alpha\log_2n-\frac\varepsilon2.
\]

On the equality promise, every successful estimate exceeds the threshold by
`epsilon/6`. On the lower-entropy promise, every successful estimate lies
below it by `epsilon/6`. This changes only the fixed decoder; it adds no state
and no transition.

The port therefore separates cleanly:

* **verified finite compiler and ordinary-clock accounting:** C5 sources above;
* **written analytic instantiation:** reverse-hierarchy manuscript and finite
  trace supplement; and
* **finite threshold consequence:** the canonical CSP-0028 composition.

No additional upper-construction source is introduced by D5.

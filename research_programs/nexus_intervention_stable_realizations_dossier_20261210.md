# NEXUS primary-body dossier — Beyond Intervention-Stable Realizations (27 November 2026)

**Source:** attachment 25, *Neural Office NEXUS Data Movement Maestro Reconciliado*, PDF pp. 76–125 (printed report pp. 1–42 plus source/custody context). All 50 pages were read in this continuation. Historical experiment figures below are the report's claims; F4 did not rerun them.

## 1. Exact deterministic machine results

The source fixes a 1,024-state Moore machine, five 2-bit state symbols, output `d(s)∈{0,1,2,3}`, writes `F_a(s)=(4s+a) mod 1024`, and autonomous action `a=d(s)`. The coarsest stable partition preserving output and successor class has 16 autonomous classes; 18 with write 0; 73 with write 3; 109 with write 2; 126 with write 1; and 215 with all writes. Output symbol 1 has zero frequency, but write action 1 is informative. Legal action support is not the same as output support.

Under the resettable, fixed-word, terminal-output protocol, all 341 words of length 0–4 yield 56 distinct response columns over 215 classes. The set-cover instance has 23,005 pairs and 55 irredundant constraints. The report gives a 16-word solution with dual lower bound 16 and independent branching proof that no ≤15-word solution exists. The words are `ε, 0, 1, 2, 3, 02, 11, 13, 23, 31, 32, 33, 113, 313, 323, 0322`. Minimality is scoped to the exact reset/terminal-observation/unit-cost protocol.

For adaptive homing with intermediate observations and a single current unknown state, the report finds minimum depth 7 (excludes 5 and 6; 3,468 search nodes). This identifies the current quotient class, not the original state. Without copy/reset, a first action that merges two same-output classes makes their original identities unrecoverable; all five initial actions are shown to merge candidates in the reported machine. This is a no-copy restoration impossibility, not an impossibility of synchronizing to a current state.

## 2. Probabilistic trace law and rare-event boundary

The five-state P/Q/A/B/C HMM gives equal infinite output-trace laws for P and Q but different one-step hidden transition masses. Thus strong lumpability is sufficient but not necessary for trace-law equivalence. The report's probabilistic characterization uses joint action/output transition matrices and reachable column closure. A rare word of probability `4^-10` is missed by 1,000 independent blocks with probability approximately .99905; ten directed actions reveal it. Mean-frequency evidence does not discharge worst-case intervention obligations.

## 3. Learned systems: reported evidence and negative controls

- Top-8 margin radius is the minimum pairwise logit margin divided by the norm of the row difference. Thirty-two exact real-domain balls pass 288 interior checks and their 32 directed boundary perturbations flip routing, but none of 96 held-out activations lies in their union. Each chart costs 81,936 bytes before search/fallback. Coverage failure is decisive for this candidate.
- A four-coordinate affine input restriction stores 10,248 bytes of FP64 intercepts/coefficients versus 2,097,152 bytes for dense FP32, but only if inputs belong to that affine family. INT8 preserves 83/128 exact top-8 masks; rank-128 SVD preserves none.
- Micro41/73 independently reproduce archived top-2 routing in 4,608/4,608 cases and skip two nonselected expert products per layer/token. This is ordinary sparse MoE dispatch, not an extra speedup over a correct sparse runtime.
- L34 GDN numerical temporal rank 3 under an attenuated finite horizon differs from exact rational rank 128 for the first 128 direct dyadic readers (modular certificate 65,521). Operator and contract determine rank.
- The FIFO memory law and uniform tail bound require common controls, `||F_t||≤ρ<1`, bounded writes and, with feedback, a Lipschitz condition yielding `λ<1`. The source's `ρ=1/64` is L34-specific. FP16 factor payload is 1,042 bytes at r=2 and 2,074 at r=4, but L0/L16 fail the error gate; this is not HKV-S or a measured FP16 kernel.
- Chunkwise/WY-style execution uses controls available within the block. It is relevant to prefill/known-control agendas, not a free causal decode path for future keys and queries.

## 4. Prior art, strongest rivals and next step

The report's external-source cards are localizers, not proof-body reads of every named paper. Relevant antecedents include Moore minimization, automata equivalence, probabilistic trace equivalence, set cover, linear-system realization and ordinary MoE dispatch. The strongest rival to the deterministic quotient is trace-law equivalence, where distinct hidden transition masses may induce identical outputs. The strongest rival to fixed tests is an adaptive/intermediate-observation protocol; no-copy restoration is a different objective. For learned systems the dense/sparse BF16/INT8 runtime and exact backing/replay remain relevant baselines.

For a finite-packet problem, state the access model first (known matrices, resettable membership queries, adaptive observations, or trace samples); then compute the reachable/observable quotient and prove successor/kernel closure under every legal action. D should compare the quotient dimension with its entropy statistic while preserving unknown-IID and ordinary-time risk assumptions. This source does not prove CSP-0028's registered theorem.

## 5. Crosswalk

- CSP-0028/D4: fixed finite machine quotient, reset-test minimality, adaptive homing, no-copy rollback and probabilistic trace-law distinctions. Methodological only; not the unknown-IID ordinary-time risk theorem.
- CSP-0008/C: rare-event and specialist-stratum caution, not a lower bound for the Shannon contract.
- CSP-0003/E and CSP-0019/A,B: no direct theorem transfer.

F4 did not run scripts, solvers, Lean, CUDA, models, benchmarks or experiments. The 42-page report's own measurements are not new F4 measurements.

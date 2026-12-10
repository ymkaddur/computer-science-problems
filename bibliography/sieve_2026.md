# Sieve — Adaptive Late Materialization of FP8 KV for Sparse-Attention Prefill

- Primary arXiv: https://arxiv.org/abs/2612.11674
- Primary HTML: https://arxiv.org/html/2612.11674v1
- Submitted 7 December 2026 18:49:45 UTC; **outside** the RECENT48 window beginning 7 December 2026 20:01:40 UTC.
- Read scope: full main algorithm, planner, persistent kernel, correctness/scheduling, evaluation, overheads, robustness and related-work sections.

Sieve chooses per request on GPU between converting the union of selected FP8 KV entries and converting the whole request extent. It fuses conversion with persistent BF16 sparse attention, writes to a fixed-size ring, and waits only on the chunks needed by each query group. Its stated output is bitwise identical to whole-context BF16 conversion. In its eight-datacenter-GPU Hy4 prefill evaluation, it reports 1.43x on append-only steps and 1.32x over all trace steps; conversion writes a median 22% of whole-context bytes.

Limits: this is a specialized prefill operator, not a general attention or decoding theorem. The evaluation uses datacenter GPUs, selected Hy4 workloads and the paper's trace. The gain is strongest on short appends to long contexts; fresh prefills often route to extent mode. It is not evidence for the local laptop, 500B end-to-end throughput, or an active CSP theorem.

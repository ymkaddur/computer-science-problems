# MFlashKV — LLM Model and Storage Infrastructure Co-Design for High-Performance Sparse Attention Serving

- Primary arXiv: https://arxiv.org/abs/2612.09588
- Source revision: V150 B1 `MFlashKV_original_0015.txt`, full 2,484-line / 35-page text read.
- Submitted 6 December 2026; outside RECENT48 at 2026-12-09T20:01:40Z.

The source's main mechanisms are (i) a 2-layer indexer lookahead that supplies the destination MoE selection from earlier hidden states, (ii) a shared global LRU cache across layers and requests, (iii) prefill-driven cache warming, and (iv) asynchronous NVMe reads overlapped with computation. The lookahead is exact only under the paper's fixed architecture/indexer alignment and timing contract. The cache and async-I/O results are deployment/workload measurements, not universal mathematical laws or proofs that cold-weight movement disappears. Keep indexer lookahead, cache scheduling and storage overlap as separate mechanisms in prior-art comparisons.

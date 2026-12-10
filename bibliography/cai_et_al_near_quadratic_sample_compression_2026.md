# Cai et al. — near-quadratic sample compression

- **Primary source:** Yang Cai, Vineet Gupta, Yanchen Jiang, Christopher Liaw, Aranyak Mehta, Shay Moran, Grigoris Velegkas, Di Wang, and Manfred K. Warmuth, *Near-Quadratic Sample Compression for All VC Classes*, arXiv:2611.25011v1, 18 November 2026, https://arxiv.org/abs/2611.25011 .
- **Exact theorem read:** every binary concept class of VC dimension `d>=1` admits a labeled sample-compression scheme with `O(d^2 log^2 d)` retained examples and `O(d log^2 d)` side-information bits. The guarantee is independent of sample length and reconstructs a hypothesis consistent with the full realizable sample.
- **Proof architecture read:** compactness reduction to finite classes; partitions of concepts by selected sample points; canonical cell representatives; minimax/LP choice preserving cell masses; terminal representative-mass versus constant entropy-increment dichotomy; Sauer--Shelah round bound; multiplicative-weights reconstruction of a consistent weighted majority.
- **Scope:** representation size only. The source does not claim polynomial-time compression or reconstruction and does not prove the `O(d)` total-size conjecture registered as CSP-0052.
- **Audit debt:** independently verify the compactness transfer, the LP dual witness and entropy increment, the final-batch accounting, infinite-domain well-ordering, and the exact coding of labels and side bits.
- **Status consequence:** strong partial result and resolution of the weaker polynomial-size question; exact linear target remains open.

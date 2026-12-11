# Projection geometry and connectivity: source-screened research families

2026-12-11. Research proposals, not registry admissions or a claim that subsequent resolutions have been exhaustively excluded. The family numbers below correspond to problem groups, not counts of individual subquestions.

## Projection geometry

Favacchio, [When is the general projection of a finite set of points a complete intersection?, arXiv:2612.14960v1](https://arxiv.org/html/2612.14960v1), 2026-12-09, §§2–8, supplies recent explicit questions and references to their original formulations. Use the author's conventions for geproci, geprofi, half grids, nontriviality and admissibility. The following are paraphrased research directions, with the original quantifiers pinned by problem number. READY means ready for curator review, not independently certified open.

| Family | Residual target and source | Research direction / status |
|---|---|---|
| G01 | 8.1: nondegenerate complex geproci set in dimension at least four. | Positive-characteristic lifting is not a complex construction; exclude settled type (2,2,2) in dimension four. READY. |
| G02 | 8.2: classify complex nontrivial non-half-grid examples in dimension three; finiteness. | Three known examples do not establish completeness. Seek incidence obstruction. READY. |
| G03 | 8.3: unexpected cones in both defining degrees of every nontrivial geproci set. | Grid result does not imply arbitrary sets; compare projected and ambient interpolation kernels. READY. |
| G04 | 8.4: collinear triples, linear general position, smooth quadrics and arithmetically Gorenstein structure. | One provisional structural family, not four admissions. HOLD: exact dependencies and prior classification. |
| G05 | 8.5: classification and realization of finite associated groups for skew lines. | Focus A5 over C and PSL/PGL over finite fields; existing examples not classification. HOLD: compare enumerative paper arXiv:2607.03539, whose full text could not be retrieved. |
| G06 | 8.6: root-of-unity difference ratios and the standard doubled cyclic construction. | See [written cyclic direction reduction](cyclic_skew_line_direction_quotient_20261211.md). It determines the maximal size for prescribed nontrivial cyclic order and a finite fixed-order clique reduction, not all projective types or doubled-cycle existence. HOLD pending exact overlap with later enumerative work. |
| G07 | 8.7/Conj 5.16: finite associated group of even-dimensional skew planes is cyclic. | Odd dimensions have tensor-lift counterexamples, positive characteristic has counterexamples; retain linked geprofi question as subordinate, not separate count. READY. |
| G08 | 8.8: characteristic-zero geproci realization of finite partial-spread complement combinatorics. | Distinct from general linear matroid representability: imposes projection complete intersection. HOLD: exact combinatorial equivalence convention in originating question. |
| G09 | 8.9: higher-dimensional Artin–Schreier characterization, minimum lifting size, rigidity. | Group related thresholds; existing lifting only sufficient. HOLD: exact interpolation and regularity hypotheses. |
| G10 | 8.10: reduced support/components of degree-N Weddle locus for F_N-Artin–Schreier configurations on q>N concurrent lines spanning projective three-space. | Generic failure is known; classify exceptional centers rather than generic ones. READY. |
| G11 | 8.11: structural criterion for reflection configurations, especially negative cases in dimension four. | Proven positive examples excluded; reported computer indications not general proofs. Higher-dimensional existence linked to G01, not another admission. READY. |
| G12 | 8.12: geproci criterion for odd-n completed dual grids with admissible (a,b), including realization dependence. | The n=3 and n=5 (1,2) examples are known positive; n=7 (1,2) reported negative. Do not count individual n or secondary KS extensions. READY. |
| G13 | 8.13: genuinely complex infinite Hermitian-dual-grid parity families. | Real dual-grid construction does not settle unitary inequivalence to real configurations. READY. |
| G14 | 8.14: projective structure of real 18-ray KS configurations and compatibility with dual quadrics. | Minimum cardinality is not classification. Seek forced polar-secant incidence. READY. |

The cited survey is the recent textual anchor, not proof of novelty or closure of its primary-source bibliography. §§5.1–5.4 were used for the diagonal ratio transfer and §§7.4–7.6 for the dual-grid distinction. G01–G14 are deliberately conservative problem groups.

## Connectivity with integral edge budgets

Fu–Klein–Koh, [From Fractional 3-Edge-Connectivity to 2-Edge-Connectivity, arXiv:2612.04536v1](https://arxiv.org/html/2612.04536v1), 2026-12-02, §1, Theorem 1.1 and Corollary 1.2.

- **C01. Fractional-to-integral one-unit loss.** For integer k>=4, given a finite undirected graph and x in [0,1]^E satisfying x(delta(S))>=k on every proper nonempty vertex cut, is x in the convex hull of incidence vectors of spanning (k-1)-edge-connected subgraphs using each input edge at most once? The k=2,3 cases are settled in the source discussion. Prior losses of two for even k and three for odd k are not enough. Exact edge budgets exclude a multigraph rounding that repeats an input edge. HOLD: subsequent literature and exact equivalence with the cost formulation need checking.
- **C02. Strict improvement over factor two for costed k-ECSS.** For fixed integer k>=2, does there exist a constant delta_k>0 and a polynomial-time (2-delta_k)-approximation for minimum-cost k-edge-connected spanning subgraph with nonnegative edge costs? The source reports the two-approximation as the longstanding general bound; solving the one-unit loss relative to a stronger fractional connectivity constraint is not the same approximation contract. HOLD: verify current approximation results and model before admission.

C01 and C02 differ from cut splitting and thin-tree questions: the output is a spanning subgraph, with global edge-connectivity and no repeated input edge, rather than a balanced partition or a single tree. The full k-family is counted once per contract.

## Disposition

16 additional source-defined families, of which nine projection families are review-ready on recent explicit survey evidence and seven are HOLD (G04,G05,G06,G08,G09,C01,C02). Exact equivalence and open status remain curator decisions. The associated-group size bound is a mathematical transfer, not a purported resolution of G05/G06. Earlier intake families, the four Ingleton-region questions already delivered by another researcher, and resolved results in the new sources are not new admissions. No experiment or computational verification was executed.

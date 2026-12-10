# Sibgatullin--Williams — fine-grained P-completeness

- **Primary source:** Danil Sibgatullin and R. Ryan Williams, *Fine-Grained P-Completeness*, ECCC TR26-366, 9 December 2026, https://eccc.weizmann.ac.il/report/2026/366/ .
- **RECENT48 status:** qualifies at the 10 December 2026 F5 cut.
- **Exact main theorem read:** HornSAT, alternating graph accessibility, lexicographically first maximal path, depth-first search, generalized word and subgroup-rank problems for free groups, finite bisimilarity, and high-degree subgraph are complete for quasilinear RAM time under reductions in both uniform `NC^1` and quasilinear multitape-TM time, with quasilinear output length.
- **Transfer read:** a subquadratic multitape-TM algorithm or a sublinear-power space algorithm for any listed problem transfers to the corresponding RAM-simulation improvement. The reduction length and model are essential; ordinary P-completeness does not supply these conclusions.
- **Proof architecture sampled:** RAM simulation to least fixed point for tri-state circuits; reductions through Horn/AGAP; graph-search, free-group, bisimulation, and high-degree-subgraph chains; regular and `REG[sort]` reduction classes.
- **Portfolio boundary:** this is a source-supported equivalence methodology and a family of external results, not a solution to an existing CSP merely because that CSP is P-complete or thematically related.
- **Audit debt:** complete independent checking of all reduction chains and exact output-length bounds remains open.

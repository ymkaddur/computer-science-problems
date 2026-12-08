# A-CLAIM-0015a — Sharper two-dimensional excess obstruction

2026-12-08. Working proof supplement to torus_prolongation_0015.md, preserving the original record. Independent review and priority pending.

For a nonempty triangle-free graph of maximum degree Delta, suppose the torus-fixed dictionary L in Claim 0015 has exactly two extra dimensions over the skew edge space. Then dim P(L) <= 2 Delta + 2. Consequently BR(T_G) <= e+2 implies e <= 2 Delta, and any bipartite graph with vertex-cover number 3 and e >= 2 Delta+1 has ordinary and square border rank e+3.

Proof. Retain the weight-block notation D (diagonal), F (full extension of an existing edge) and P (added nonedge). A distinct-label triple with exactly one modified pair, a nonedge, can contribute only if the other two pairs are baseline skew edges. Their two equations force equal coordinates at the endpoints of the nonedge. Hence a nonedge line contributes to such a triple only when it is the symmetric line. In contrast, repeated-label blocks at an endpoint without D require a coordinate axis. A single line therefore cannot contribute to both of these types. The following counts refine the bounds of Claim 0015:
- D+D: at most 2(Delta+1).
- D+F: at most Delta+3.
- F+F: at most 5; if Delta=1 the edges are disjoint, hence at most 4.
- D+P(line): the diagonal accounts for at most Delta+1. If the line is symmetric it contributes at most Delta single-modification distinct-label triples and at most one repeated block, since at most one endpoint has D. Otherwise it contributes at most two repeated blocks and no single-modification distinct-label triple. Total <= Delta+1+max(2,Delta+1).
- F+P(line): at most 2+max(1,Delta)+1, since without D the line contributes either a repeated block or at most Delta single-modification distinct-label triples; the triple involving both modified pairs contributes at most one by the independent constraints in Claim 0015.
- Two P lines at distinct weights: at most 2max(1,Delta)+1, with the final term for the unique possible triple involving both.
- One full nonedge plane: at most Delta+2.
All these expressions are <=2 Delta+2 for Delta>=1. The Grassmannian prolongation lemma requires dim P(L)>=e+2, proving the result. A smaller border-rank bound can be padded to dimension e+2 as in the original lemma.

Finite diagnostic, not a proof over C: exact weight-block enumeration over F_5 was carried out for two added dimensions, including every one-dimensional nonedge line and full nonedge planes. For K_{3,3}: 1191 configurations, maximum prolongation dimension 8; for K_{3,4}: 2502, maximum 10; for K_{2,3}: 539, maximum 8. Total 4232 configurations. The calculation was conducted in the research session's computational sandbox; the analytic argument above is independent of it and of a finite-field-to-complex transfer. No formal certification of the prolongation theorem yet.

Author: Researcher A (AI-assisted mathematical working proof). Independent review and global priority remain distinct from the proof status.

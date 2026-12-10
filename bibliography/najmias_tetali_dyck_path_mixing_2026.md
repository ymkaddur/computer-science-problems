# Najmias–Tetali — Mixing Time of a Random Transpositions Chain on Dyck Paths

- Primary: Gabriel Najmias and Prasad Tetali, arXiv:2612.13484v1, submitted 8 December 2026, 28 pages.
- Primary HTML: https://arxiv.org/html/2612.13484v1
- arXiv record: https://arxiv.org/abs/2612.13484
- RECENT48 at cut 2026-12-09T20:01:40Z: **qualifies** (submitted 2026-12-08T16:43:57Z).
- F4 reading: primary HTML main theorem, midpoint-height lower proof, completion-clique dissipation, two-ended entropy/correlation bound, defective MLSI, warm-start/spectral-gap finish and selected spectral-gap appendix sections read; not every line or every appendix section was read.

## Main statements

For the lazy chain on Dyck paths of length `2n`, each step proposes a uniformly random unordered pair of positions and swaps the two letters if the result remains a Dyck path, otherwise holding. With uniform stationary law and unnormalized exchange Laplacian `L_n`, the paper proves

`t_mix^(n)(1/4) = Theta(n log n)`

and

`(n+6)/3 <= gap(L_n) <= n` for `n >= 3`.

The lower bound uses midpoint height `H`, conditional drift `E[H_(t+1)|X_t] >= rho H_t`, `rho=1-2/(2n-1)`, a submartingale/Azuma estimate and a stationary hypergeometric tail. The upper bound partitions legal exchange edges into completion cliques of the Catalan matroid, charges each clique's `d^2` entropy dissipation budget against at most `d` reveal levels at cost at most `d` each, then reveals both ends. The correlation ratio is bounded by `log R(x,y) <= C log(en)+(h^2+k^2)/(3n)`. This yields a defective modified log-Sobolev inequality `D_n(f) >= c n H(f)-C n log(en)`. Entropy contracts until a polynomial warm start; the linear spectral gap completes the mixing proof.

## Formalization caveat

The article states that all mathematical results are formalized in Lean 4 and sorry-free. It explicitly states that the mixing upper bound takes the entropy-contraction theorem of its reference [3] as an external hypothesis. The mixing lower bound and spectral-gap bounds use no external mathematical hypotheses. F4 did not inspect the upstream Lean repository or independently replay its kernel; numerical experiments are not formalized.

## Scope boundary

The proof depends on the uniform reversible random-transposition chain on Catalan-matroid bases, the completion-clique structure, the path-height Markov property and the stated entropy contraction input. It is not a generic mixing theorem for arbitrary finite-state randomized machines, reducible input-dependent transition matrices, or the BOS entropy-estimation model.

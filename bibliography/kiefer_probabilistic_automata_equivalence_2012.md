# Kiefer et al. — On the Complexity of the Equivalence Problem for Probabilistic Automata

- Stefan Kiefer, Andrzej S. Murawski, Joël Ouaknine, Björn Wachter and James Worrell, arXiv:1112.4644v2 (2012), https://arxiv.org/abs/1112.4644.
- Primary source sections 1–3 read. The paper represents a weighted automaton by rational transition matrices, an initial row and final column; a word weight is `alpha M_w eta`.
- Proposition 1: a nonzero `s`-state weighted automaton has a nonzero witness word of length at most `s-1`. The paper's RNC^2 algorithm for equivalence outputs a counterexample word when the automata differ.
- The paper states that Tzeng's 1992 result already gives deterministic polynomial-time equivalence for probabilistic automata; Kiefer et al. improve the parallel randomized complexity and provide a witness word.
- Transfer to CSP-0028: model the symbol-conditioned machine and its fixed state decoder as a weighted automaton over input/decision labels. The observable column span gives a law-uniform sufficient quotient and short trace witnesses. This is a preprocessing tool, not an entropy-estimation or ordinary-time-risk theorem.

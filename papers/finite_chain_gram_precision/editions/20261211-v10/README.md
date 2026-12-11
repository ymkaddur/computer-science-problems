# Intrinsic saturation automata and primitive Gram completions over finite chain rings — edition 10

**Working paper; author-side written proof candidate, independent review, formal verification, priority and PDF pending.** Linked problem: CSP-0019. Byline and paper identifier pending.

Continues [edition 9](../20261211-v9/) at immutable commit 970e1d9d968c621854fba2723d947476548904c4. Three different scopes:

- An exact finite saturation-state algorithm for every input length, without even a proof-only extension of the input ring. A state consists of scale multiplicities and actual six-dimensional cores. Its explicit bound is binomial(r+lambda,lambda) (7q^(21 kappa))^min(r,lambda+1) times q^O(e+1) and an absolute polynomial. This does not establish unrestricted FPT.
- A primitive companion Gram criterion replaces rectangular primitive-factor enumeration. A nonprimitive relation can be concentrated by actual isometries on at most 10 kappa residue coordinates in a single scale band, and its children require only three preimage digits. A substitution in the unrestricted edition-9 compression yields charged arithmetic overhead q^O((e+1)^2) times an absolute polynomial, both for weighted decision and minimum width. This unrestricted bound retains the proof-only finite thickening.
- A sufficient explicit margin O((m+1)^2(lambda+e+1)) permits the improved compression to be proved directly in the original ring and its quotients. The smaller-precision sector of that proof remains an obligation. The sign-only scaled-alignment exponent has a sharp obstruction linear in the number of marked rows, without ruling out more general alignment methods.

The work credits the historical band and three-digit arguments of editions 2–3, the actual state methods of edition 4, and the six-core and dual Smith operations of edition 7. These are new combined bounds and constructive criteria, not claims of priority for the antecedent lemmas. Audit of edition 9 is author-side only. No executed math check, measured speedup, priority adjudication, independent reviewer verdict or kernel certification is asserted.

- [LaTeX source](main.tex)
- [Bibliography](references.bib)
- [Maturity metadata](metadata.json)

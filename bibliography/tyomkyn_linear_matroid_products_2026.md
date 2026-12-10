# Tyomkyn — linear matroid products and representable birigidity

- Primary: https://arxiv.org/abs/2609.16747v2; https://arxiv.org/html/2609.16747v2.
- Mykhaylo Tyomkyn, *Linear matroid products: a synthetic approach*. Version 2, 2 October 2026.
- Theorem 1.2 states that the generic birigidity matroid is the freest linearly representable abstract `(a,b)`-birigidity matroid. Every representable abstract `(a,b)`-birigidity matroid admits a standard birigidity-matrix representation over the same field.
- Corollary 1.4 applies this to the potential matroids of Brakensiek–Chen–Dhar–Zhang: if those concrete matroids are linearly representable, then for every fixed `a,b` the generic birigidity and generic tensor-product independence problems are deterministically polynomial-time decidable.
- The proof normalizes an arbitrary representation in a star basis, derives coefficient proportionalities from the required rectangular circuits, and converts the result to standard birigidity form.
- Relevance: representability is used as a mathematical premise proving matroid equality. The polynomial algorithm remains the explicit algorithm of Brakensiek et al.; no representation witness or coefficient-height bound is required as algorithm input on this implication chain.
- Boundary: Ingleton and other linear-rank inequalities provide necessary obstructions. Satisfying a finite collection of them is not a proof of representability.

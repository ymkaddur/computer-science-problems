# Brakensiek–Chen–Dhar–Zhang — explicit subspace designs and matroid independence

- Primary: https://arxiv.org/abs/2510.13777v1; https://arxiv.org/html/2510.13777v1.
- Joshua Brakensiek, Yeyuan Chen, Manik Dhar and Zihan Zhang, *From Random to Explicit via Subspace Designs With Applications to Local Properties and Matroids*. Submitted 15 October 2025.
- Section 5 constructs an explicit potential matroid `P_(a,b)(m,n)`. Its rank function is given by an explicit potential formula, it is an abstract `(a,b)`-birigidity matroid, and the generic birigidity matroid satisfies `BR_(a,b)(m,n) <= P_(a,b)(m,n)` in weak order.
- Theorem 5.2 gives an explicit deterministic polynomial-time independence algorithm conditional on equality of the potential and generic birigidity matroids. Algorithm 1 uses explicit folded Reed–Solomon tensor-code matrices over `Q`; it does not take a representation of the potential matroid as input.
- The unconditional runtime analysis reduces the test to exact rank computation of a polynomial-bit integer matrix. The unresolved premise is correctness, namely the matroid equality used to identify the explicit test with generic independence.
- Relevance: together with Tyomkyn's representable-maximality theorem, an existential proof that `P_(2,2)(m,n)` is linearly representable is sufficient to activate the already explicit algorithm for the rank-two matrix-completion independence problem. Constructing the representation is a stronger task, not an additional input required by Algorithm 1.
- Boundary: the original Mason-type maximality conjecture over all abstract matroids has later counterexamples. The narrower potential-matroid equality and its representability premise remain distinct.

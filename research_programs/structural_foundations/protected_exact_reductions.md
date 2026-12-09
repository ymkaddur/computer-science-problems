# Protected exact reductions, obstruction maps and witness traces

9 December 2026. **Mathematical theorem and formal interface.** This note
corrects a common overstatement about quotient exactness and isolates the exact
criterion needed by dynamic programmes, observable quotients and constructive
classification algorithms.

## 1. The obstruction sequence

Let

    C_1 --d--> C_0 --epsilon--> X,       epsilon d=0

be an augmented two-term complex, and let `C -> Cbar` be a degreewise
surjective morphism of such complexes. Write

    K_1=ker(q_1),  K_0=ker(q_0),  L=ker(pi).

The kernel complex is

    K_1 --d--> K_0 --epsilon--> L.

Put

    H_0(K)=ker(epsilon|K_0)/d(K_1),
    H_(-1)(K)=L/epsilon(K_0).

The standard diagram chase gives an exact sequence

    H_0(K) -> H_0(C) -> H_0(Cbar) -> H_(-1)(K).        (1)

The middle map is an isomorphism **if and only if** the incoming map has zero
image and the outgoing connecting map is zero. The stronger conditions

    H_0(K)=0,    H_(-1)(K)=0                             (2)

are convenient sufficient conditions, but they are not necessary.

For example, take `C_1=C_0=K` with `K` nonzero, `d=id` and `X=0`. Let the
quotient complex have `Cbar_1=K`, `Cbar_0=0`, `Xbar=0`, with `q_1=id` and
`q_0=0`. Both middle homology groups vanish, so their map is an isomorphism.
The kernel complex, however, has `K_1=0`, `K_0=K`, `L=0`, hence
`H_0(K)=K` is nonzero. Thus any theorem stating (2) as an exact iff criterion
is false; the map-level criterion after (1) is the correct one.

## 2. Constructive exactness

Decision exactness does not itself construct an original witness. A protected
reduction must also retain:

1. an actual representative of every reached reduced class;
2. closure under every declared future transition;
3. a predecessor edge for every retained state;
4. a pullback map for witnesses along each edge; and
5. a constructor at every accepted terminal state.

The checked module
[`Scientific.Foundations.ProtectedReduction`](../../formalizations/Scientific/Foundations/ProtectedReduction.lean)
formalizes the action, decision and witness-pullback part of this contract once
the source/target states, exact projection laws and local pullback maps are
supplied. The interface now also carries explicit source- and target-witness
validity predicates and requires each local pullback to preserve validity.
Composition requires the intermediate witness-validity predicates to agree;
the composition theorem then proves that the composed pullback preserves
validity. It proves that projection commutes with every finite protected action
word, that decision exactness survives the whole word, and that two such
reductions compose while preserving witness validity. Actual
representative selection, predecessor formation and a terminal constructor are
separate inputs; for finite strict descent they are formalized by
[`FiniteSaturation`](../../formalizations/Scientific/Algebra/FiniteSaturation.lean).
All printed declarations in both relevant interfaces have no `sorryAx`.

This theorem is the constructive counterpart of (1). The obstruction sequence
controls whether a quotient preserves the protected relation object; the trace
controls whether a reduced witness can be turned back into an output satisfying
the original contract.

## 3. Applications and boundaries

For common sufficient representations, the protected target must factor through
every sensor, as in [the common-quotient theorem](common_sufficient_representations.md).
For iterative systems, every future transition must also descend. Present-time
reader equality alone is insufficient.

For CSP-0019, the defect-coset signature is a discrete exact reduction rather
than an additive quotient. Signature completeness makes integral representation
and every later orthogonal append class-invariant. Retaining an actual compatible
representative, its predecessor pointer and every saturation inclusion supplies
the constructive trace. The checked
[`AdjoinTransport`](../../formalizations/Scientific/Algebra/AdjoinTransport.lean)
theorem verifies the missing local bridge: an isometry carrying each adjoined
generator into the opposite one-generator extension, and whose inverse does the
same, identifies the complete extensions.

No positivity follows from module exactness. Stochastic carriers additionally
need nonnegative transition and decoding maps. Likewise, no complexity bound
follows merely from the existence of a quotient: formation of classes, retained
representatives, corrections and output pullbacks must all be charged.

# Common sufficient representations across heterogeneous sensors

Researcher A, generation 3, 9 December 2026. **WORKING STRUCTURAL THEOREM.** The set-theoretic equivalence and fiber consequence are kernel-checked. The finite-dimensional row-space specialization is a written proof using standard linear extension.

## 1. Individual acquisition theorem

Let `S` be a latent state set, let `A_i:S->X_i` be sensor maps, and let `L:S->Y` be the protected target. A common representation consists of

    B:S->Z,   C_i:X_i->Z,   D:Z->Y

such that

    B=C_i A_i  for every i,     L=D B.

Such a representation exists if and only if there are direct decoders

    D_i:X_i->Y

with `L=D_i A_i` for every sensor. Necessity follows by taking `D_i=D C_i`. For sufficiency choose the target itself as the carrier: `Z=Y`, `B=L`, `D=id`, and `C_i=D_i`.

Thus a shared carrier cannot create information absent from any individual modality. Equivalently, `L` must be constant on every fiber of every `A_i`. The original checked module [CommonQuotient.lean](../../formalizations/Scientific/Foundations/CommonQuotient.lean) proves the common-carrier/decoder equivalence and the necessary fiber condition without choice or linear algebra.

## 1.1 Exact factorization through a sensor quotient

For a single sensor `A:S→X` and target `L:S→Y`, the fiber condition is also sufficient for a decoder on the sensor image. More precisely, there is a total map `D:X→Option Y` such that

    D(A(s)) = some(L(s))

for every state `s` if and only if

    A(s)=A(t)  implies  L(s)=L(t).

The option value `none` is reserved for observations outside the image of `A`; on the image, the decoder is well-defined by choosing any preimage. This is the exact set-theoretic quotient property, not merely a one-way necessary condition. The new Lean theorem `sensorFactorsThrough_iff_fiberConstant` proves both directions and explicitly requires `none` off-image. Its decoder is noncomputably defined using classical choice to select a preimage on each nonempty fiber; the axiom report is `propext`, `Classical.choice`, and `Quot.sound`. No linear structure, finite-dimensionality or measurable selection is assumed.

## 2. Finite-dimensional linear specialization

Let all spaces be finite-dimensional over a field and all maps linear. The following are equivalent:

1. a common linear representation exists;
2. `ker A_i subset ker L` for every i;
3. `row(L) subset intersection_i row(A_i)`.

The implication 1 to 2 is immediate. Under 2, define a linear map on `im A_i` by

    C_i(A_i s)=L s.

It is well defined because equal sensor values differ by an element of `ker A_i`, and therefore of `ker L`. Extend `C_i` from `im A_i` to `X_i`; then `L=C_i A_i`, and the target-as-carrier construction gives 1. The equivalence with row spaces is the standard kernel/row duality.

Among all common linear carriers sufficient for `L`, the minimum carrier dimension is exactly `rank L`. Any factorization `L=DB` has `rank L<=rank B<=dim Z`, while choosing `B=L` attains `rank L` whenever the equivalent conditions hold.

## 3. Joint fusion is a different contract

If every sensor output is simultaneously available, replace the individual maps by the stacked sensor

    A=(A_1,...,A_k).

Then a sufficient fused representation exists exactly when

    intersection_i ker A_i subset ker L,

equivalently

    row(L) subset sum_i row(A_i).

This is strictly weaker than individual recoverability. For example, if `S=K^2`, the first sensor reads the first coordinate, the second reads the second coordinate, and `L(x,y)=x+y`, then the joint observation determines `L` but neither sensor does individually.

The distinction prevents a common error in structural compression: alignment or recoverability after fusion is not evidence that each modality can lawfully form the same carrier before protected use.

## 4. Boundaries and use

- The theorem establishes existence and the minimum abstract linear dimension. It does not charge acquisition, storage, chronology or decoder formation.
- Nonlinear or statistical sufficiency requires the corresponding measurable or experiment-level factorization, not merely aligned embeddings.
- A quotient formed after seeing all modalities need not be available from each modality separately.
- In the Gram programme, a minimum-width self-dual carrier similarly requires an actual integral factor; a count or isometry class alone is not the witness.
- In the common-adapted-basis programme, arbitrary quotienting can destroy the protected coordinate-section structure even when the quotient has smaller dimension.

The result supplies a reusable structural test for proposed shared representations while preserving the formation-first boundary inherited by the wider programme.

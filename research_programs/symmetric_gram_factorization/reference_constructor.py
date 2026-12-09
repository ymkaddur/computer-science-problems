"""Executable reference core for the CSP-0019 constructor.

This module implements the finite orchestration that is independent of a
particular dyadic DVR package:

* the exact six-copy reflection matrix over ``Z/(2^s)``;
* legal multiplicity compression, retaining one to four exceptional copies;
* the fixed modular-Smith precision budget;
* exact diagonal Gram recovery from a known divisible inclusion;
* representative-preserving dynamic-program compression;
* strict represented saturation with witness pullback; and
* least-width decision-to-constructor transfer.

The caller supplies the local-field arithmetic, Beli representation decision,
Jordan/Smith formation and terminal bounded-core routines.  Those protected
interfaces are kept explicit; this file never substitutes a Boolean class label
for an actual compatible representative.
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import (
    Callable,
    Generic,
    Hashable,
    Iterable,
    Optional,
    Sequence,
    TypeVar,
)

StateT = TypeVar("StateT")
EdgeT = TypeVar("EdgeT")
WitnessT = TypeVar("WitnessT")
LiftT = TypeVar("LiftT")
FactorT = TypeVar("FactorT")
SignatureT = TypeVar("SignatureT", bound=Hashable)


@dataclass(frozen=True)
class PrecisionBudget:
    """Fixed precision used throughout an inclusion trace."""

    output: int
    exponent: int
    stabilization: int

    def __post_init__(self) -> None:
        if min(self.output, self.exponent, self.stabilization) < 0:
            raise ValueError("precision parameters must be nonnegative")

    @property
    def working(self) -> int:
        return max(self.output, self.exponent + self.stabilization)

    @property
    def stored(self) -> int:
        return self.working + 2 * self.exponent

    def validate_losses(self, left: int, right: int) -> None:
        if not (0 <= left <= self.exponent and 0 <= right <= self.exponent):
            raise ValueError("Smith exponents exceed the protected bound")
        if self.working + left + right > self.stored:
            raise AssertionError("stored precision does not survive division")


def six_copy_reflection_matrix(modulus: int) -> tuple[tuple[int, ...], ...]:
    """Return ``I_6 - J_6/3`` over ``Z/modulus``.

    The construction is valid whenever three is a unit.  For CSP-0019 the
    modulus is a power of two, so this condition is automatic.
    """

    if modulus <= 1:
        raise ValueError("modulus must exceed one")
    try:
        inverse_three = pow(3, -1, modulus)
    except ValueError as exc:
        raise ValueError("three must be a unit modulo the modulus") from exc

    return tuple(
        tuple(((1 if i == j else 0) - inverse_three) % modulus for j in range(6))
        for i in range(6)
    )


def _transpose(matrix: Sequence[Sequence[int]]) -> tuple[tuple[int, ...], ...]:
    return tuple(tuple(matrix[i][j] for i in range(len(matrix))) for j in range(len(matrix[0])))


def _matmul(
    left: Sequence[Sequence[int]],
    right: Sequence[Sequence[int]],
    modulus: int,
) -> tuple[tuple[int, ...], ...]:
    if not left or not right or len(left[0]) != len(right):
        raise ValueError("incompatible matrix dimensions")
    return tuple(
        tuple(
            sum(left[i][k] * right[k][j] for k in range(len(right))) % modulus
            for j in range(len(right[0]))
        )
        for i in range(len(left))
    )


def verify_six_copy_isometry(modulus: int) -> bool:
    reflection = six_copy_reflection_matrix(modulus)
    gram = _matmul(_transpose(reflection), reflection, modulus)
    identity = tuple(
        tuple(1 if i == j else 0 for j in range(6))
        for i in range(6)
    )
    return gram == identity


@dataclass(frozen=True)
class MultiplicityStep:
    background_before: int
    exceptional_before: int
    background_after: int
    exceptional_after: int


def compress_multiplicity(
    background: int,
    exceptional: int,
) -> tuple[int, int, tuple[MultiplicityStep, ...]]:
    """Apply only legal ``(1,5) -> (5,1)`` reflection steps."""

    if background <= 0:
        raise ValueError("a background occurrence is required")
    if exceptional < 0:
        raise ValueError("multiplicity must be nonnegative")

    current_background = background
    current_exceptional = exceptional
    trace: list[MultiplicityStep] = []
    while current_exceptional >= 5:
        step = MultiplicityStep(
            background_before=current_background,
            exceptional_before=current_exceptional,
            background_after=current_background + 4,
            exceptional_after=current_exceptional - 4,
        )
        trace.append(step)
        current_background = step.background_after
        current_exceptional = step.exceptional_after

    if current_exceptional > 4:
        raise AssertionError("compression did not reach the protected residual range")
    if current_background + current_exceptional != background + exceptional:
        raise AssertionError("multiplicity was not preserved")
    return current_background, current_exceptional, tuple(trace)


def recover_diagonal_gram(
    initial: Sequence[Sequence[int]],
    exponents: Sequence[int],
    uniformizer: int,
) -> tuple[tuple[int, ...], ...]:
    """Recover an integer model of ``G`` from a diagonal inclusion.

    This is a concrete ``Z``/``Z/(2^s)`` illustration of promised exact
    division. A general dyadic DVR backend replaces ordinary ``divmod`` by its
    certified exact uniformizer-power division operation.
    """

    size = len(exponents)
    if uniformizer <= 1:
        raise ValueError("uniformizer representative must exceed one")
    if len(initial) != size or any(len(row) != size for row in initial):
        raise ValueError("Gram matrix and exponent vector have different sizes")
    if any(exponent < 0 for exponent in exponents):
        raise ValueError("Smith exponents must be nonnegative")

    recovered: list[tuple[int, ...]] = []
    for i, row in enumerate(initial):
        recovered_row: list[int] = []
        for j, entry in enumerate(row):
            divisor = uniformizer ** (exponents[i] + exponents[j])
            quotient, remainder = divmod(entry, divisor)
            if remainder != 0:
                raise ValueError(f"entry ({i},{j}) lacks the promised divisibility")
            recovered_row.append(quotient)
        recovered.append(tuple(recovered_row))
    return tuple(recovered)


@dataclass(frozen=True)
class Representative(Generic[StateT, SignatureT]):
    signature: SignatureT
    state: StateT
    predecessor: Optional[int]
    provenance: tuple[object, ...]


def retain_representatives(
    candidates: Iterable[tuple[StateT, Optional[int], tuple[object, ...]]],
    signature: Callable[[StateT], SignatureT],
) -> tuple[Representative[StateT, SignatureT], ...]:
    """Retain one actual state and predecessor trace per complete signature."""

    retained: dict[SignatureT, Representative[StateT, SignatureT]] = {}
    for state, predecessor, provenance in candidates:
        key = signature(state)
        retained.setdefault(
            key,
            Representative(key, state, predecessor, provenance),
        )
    return tuple(retained.values())


@dataclass(frozen=True)
class SaturationStep(Generic[StateT, EdgeT]):
    next_state: StateT
    edge: EdgeT


@dataclass(frozen=True)
class SaturationResult(Generic[StateT, EdgeT, WitnessT]):
    terminal_state: StateT
    trace: tuple[EdgeT, ...]
    witness: WitnessT


def saturate(
    initial: StateT,
    *,
    defect: Callable[[StateT], int],
    candidates: Callable[[StateT], Iterable[SaturationStep[StateT, EdgeT]]],
    represented: Callable[[StateT], bool],
    terminal_construct: Callable[[StateT], WitnessT],
    pullback: Callable[[EdgeT, WitnessT], WitnessT],
    drop: int = 2,
) -> SaturationResult[StateT, EdgeT, WitnessT]:
    """Strict represented saturation with a proof-carrying pullback trace."""

    if drop <= 0:
        raise ValueError("defect drop must be positive")
    if not represented(initial):
        raise ValueError("the initial state is not represented")

    current = initial
    trace: list[EdgeT] = []
    initial_defect = defect(initial)
    if initial_defect < 0:
        raise ValueError("defect must be nonnegative")
    while True:
        accepted: Optional[SaturationStep[StateT, EdgeT]] = None
        for candidate in candidates(current):
            if represented(candidate.next_state):
                accepted = candidate
                break
        if accepted is None:
            break

        before = defect(current)
        after = defect(accepted.next_state)
        if before < 0 or after < 0:
            raise AssertionError("defect must remain nonnegative")
        if after + drop > before:
            raise AssertionError("accepted saturation step violates strict progress")
        trace.append(accepted.edge)
        current = accepted.next_state

        if len(trace) * drop > initial_defect:
            raise AssertionError("saturation exceeded the global defect bound")

    witness = terminal_construct(current)
    for edge in reversed(trace):
        witness = pullback(edge, witness)
    return SaturationResult(current, tuple(trace), witness)


@dataclass(frozen=True)
class MinimumFactorResult(Generic[LiftT, FactorT]):
    width: int
    lift: LiftT
    factor: FactorT


def minimum_factor(
    widths: Iterable[int],
    *,
    lifts: Callable[[int], Iterable[LiftT]],
    represented: Callable[[int, LiftT], bool],
    construct: Callable[[int, LiftT], FactorT],
) -> MinimumFactorResult[LiftT, FactorT]:
    """Return the first represented compatible lift and its factor."""

    previous: Optional[int] = None
    for width in widths:
        if width < 0 or (previous is not None and width <= previous):
            raise ValueError("widths must be nonnegative and strictly increasing")
        previous = width
        for lift in lifts(width):
            if represented(width, lift):
                return MinimumFactorResult(width, lift, construct(width, lift))
    raise ValueError("no represented compatible lift was found")


@dataclass(frozen=True)
class ConstructorBackend(Generic[LiftT, StateT, EdgeT, WitnessT, FactorT]):
    """Protected backends for the complete minimum-factor algorithm.

    Every field corresponds to a proved layer of the mathematical theorem.
    The implementation deliberately asks for actual lifts, states, inclusions
    and witnesses; no backend may return only an isometry-class label. Backend
    soundness obligations are explicit: ``widths`` and ``compatible_lifts``
    must be complete, extension candidates exhaustive up to the proved orbit
    equivalence, pullback lawful, terminal construction complete when no
    represented successor exists, and ``verify_factor`` a sound direct check of
    the original Gram equation.
    """

    widths: tuple[int, ...]
    compatible_lifts: Callable[[int], Iterable[LiftT]]
    represented_lift: Callable[[int, LiftT], bool]
    initial_state: Callable[[LiftT], StateT]
    state_represented: Callable[[int, StateT], bool]
    defect: Callable[[StateT], int]
    extension_candidates: Callable[
        [int, StateT], Iterable[SaturationStep[StateT, EdgeT]]
    ]
    terminal_construct: Callable[[int, StateT], WitnessT]
    pullback: Callable[[EdgeT, WitnessT], WitnessT]
    finish: Callable[[int, LiftT, WitnessT], FactorT]
    verify_factor: Callable[[int, FactorT], bool]
    defect_drop: int = 2


@dataclass(frozen=True)
class CompleteConstructorResult(
    Generic[LiftT, StateT, EdgeT, WitnessT, FactorT]
):
    width: int
    lift: LiftT
    terminal_state: StateT
    saturation_trace: tuple[EdgeT, ...]
    pulled_back_witness: WitnessT
    factor: FactorT


def construct_minimum_factor(
    backend: ConstructorBackend[LiftT, StateT, EdgeT, WitnessT, FactorT],
) -> CompleteConstructorResult[LiftT, StateT, EdgeT, WitnessT, FactorT]:
    """Execute the complete proof-carrying constructor pipeline.

    Widths are tested in increasing order. Minimality is valid only when that
    ordered range and the compatible-lift enumeration are complete under the
    backend's proved input contract. At the first represented compatible
    lift, representation-preserving saturation constructs a terminal witness,
    pulls it back through every accepted enlargement, and the backend restores
    the selected compatible lift and original finite coordinates.  A direct
    factor verification is mandatory before the result is returned. The Python
    layer checks the backend predicate; mathematical soundness of that predicate
    is a backend theorem, not something inferred from a Boolean.
    """

    if not backend.widths:
        raise ValueError("at least one candidate width is required")
    previous: Optional[int] = None
    for width in backend.widths:
        if width < 0 or (previous is not None and width <= previous):
            raise ValueError("candidate widths must be strictly increasing")
        previous = width
        for lift in backend.compatible_lifts(width):
            if not backend.represented_lift(width, lift):
                continue
            initial = backend.initial_state(lift)
            if not backend.state_represented(width, initial):
                raise AssertionError(
                    "represented lift did not initialize a represented state"
                )
            saturated = saturate(
                initial,
                defect=backend.defect,
                candidates=lambda state: backend.extension_candidates(width, state),
                represented=lambda state: backend.state_represented(width, state),
                terminal_construct=lambda state: backend.terminal_construct(width, state),
                pullback=backend.pullback,
                drop=backend.defect_drop,
            )
            factor = backend.finish(width, lift, saturated.witness)
            if not backend.verify_factor(width, factor):
                raise AssertionError("constructed factor failed direct verification")
            return CompleteConstructorResult(
                width=width,
                lift=lift,
                terminal_state=saturated.terminal_state,
                saturation_trace=saturated.trace,
                pulled_back_witness=saturated.witness,
                factor=factor,
            )
    raise ValueError("no represented compatible lift was found")


def _self_test() -> None:
    for modulus in (4, 8, 16, 32):
        assert verify_six_copy_isometry(modulus)

    for multiplicity in range(17):
        background, residual, trace = compress_multiplicity(1, multiplicity)
        assert residual <= 4
        assert background + residual == 1 + multiplicity
        assert all(step.exceptional_before >= 5 for step in trace)

    budget = PrecisionBudget(output=11, exponent=7, stabilization=5)
    budget.validate_losses(7, 6)
    assert budget.working == 12 and budget.stored == 26

    current = ((3, 5), (5, 7))
    exponents = (1, 2)
    initial = tuple(
        tuple((2 ** (exponents[i] + exponents[j])) * current[i][j] for j in range(2))
        for i in range(2)
    )
    assert recover_diagonal_gram(initial, exponents, 2) == current

    result = saturate(
        8,
        defect=lambda state: state,
        candidates=lambda state: () if state < 2 else (SaturationStep(state - 2, state),),
        represented=lambda _state: True,
        terminal_construct=lambda state: (state,),
        pullback=lambda edge, witness: (edge,) + witness,
    )
    assert result.terminal_state == 0
    assert len(result.trace) == 4

    minimum = minimum_factor(
        range(3, 7),
        lifts=lambda width: (width,),
        represented=lambda width, _lift: width >= 5,
        construct=lambda width, lift: ("factor", width, lift),
    )
    assert minimum.width == 5

    # This final backend exercises orchestration and pullback only. It is not a
    # local-field representation oracle or a Gram-equation validation.
    backend = ConstructorBackend[int, int, int, tuple[int, ...], tuple[object, ...]](
        widths=(3, 4, 5, 6),
        compatible_lifts=lambda width: (width,),
        represented_lift=lambda width, _lift: width >= 5,
        initial_state=lambda lift: lift + 3,
        state_represented=lambda _width, _state: True,
        defect=lambda state: state,
        extension_candidates=lambda _width, state:
            () if state < 2 else (SaturationStep(state - 2, state),),
        terminal_construct=lambda _width, state: (state,),
        pullback=lambda edge, witness: (edge,) + witness,
        finish=lambda width, lift, witness: ("factor", width, lift, witness),
        verify_factor=lambda width, factor: factor[1] == width,
    )
    complete = construct_minimum_factor(backend)
    assert complete.width == 5
    assert complete.terminal_state == 0
    assert len(complete.saturation_trace) == 4


if __name__ == "__main__":
    _self_test()

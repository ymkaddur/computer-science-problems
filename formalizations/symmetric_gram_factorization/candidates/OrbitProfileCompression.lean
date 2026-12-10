import Scientific.Algebra.OrbitMultiplicity

/-!
# Sequential compression of a same-type residue profile

For one normalized block type, choose one occurring residue pattern as the
background and list the multiplicities of every other pattern.  The six-copy
reflection transfers four copies of each exceptional pattern to the background.
This candidate packages the complete sequential profile reduction, including a
legal reachability trace and total-multiplicity preservation.

The file is dependency-light and was not compiled because the inherited shared
compute-lease file was absent.  It must not be counted as checked.
-/

namespace Scientific.Algebra.OrbitProfileCompression

open Scientific.Algebra.OrbitMultiplicity

/-- Sum of a list of multiplicities, kept local to avoid a larger import. -/
def sum : List Nat → Nat
  | [] => 0
  | value :: values => value + sum values

/-- Compress all exceptional multiplicities in their declared order.  The first
component is the final background multiplicity; the second contains the
canonical residual multiplicities. -/
def compressProfile : Nat → List Nat → Nat × List Nat
  | background, [] => (background, [])
  | background, multiplicity :: multiplicities =>
      let nextBackground := background + 4 * transfers multiplicity
      let tail := compressProfile nextBackground multiplicities
      (tail.1, residual multiplicity :: tail.2)

/-- A profile trace records legal six-copy reductions sequentially, with the
enlarged background passed to the next exceptional pattern. -/
inductive ProfileReach : Nat → List Nat → Nat → List Nat → Prop
  | nil (background : Nat) : ProfileReach background [] background []
  | cons
      {background multiplicity nextBackground residualMultiplicity
        finalBackground : Nat}
      {multiplicities residualMultiplicities : List Nat}
      (head : ReachBy (transfers multiplicity) background multiplicity
        nextBackground residualMultiplicity)
      (tail : ProfileReach nextBackground multiplicities
        finalBackground residualMultiplicities) :
      ProfileReach background (multiplicity :: multiplicities)
        finalBackground (residualMultiplicity :: residualMultiplicities)

/-- Every residual produced by profile compression lies between zero and four. -/
theorem compressProfile_residuals_le_four :
    ∀ background multiplicities,
      (compressProfile background multiplicities).2.Forall
        (fun multiplicity => multiplicity ≤ 4)
  | background, [] => by
      simp [compressProfile]
  | background, multiplicity :: multiplicities => by
      simp only [compressProfile]
      let nextBackground := background + 4 * transfers multiplicity
      let tail := compressProfile nextBackground multiplicities
      change List.Forall (fun value => value ≤ 4)
        (residual multiplicity :: tail.2)
      exact List.Forall.cons (residual_le_four multiplicity)
        (compressProfile_residuals_le_four nextBackground multiplicities)

/-- Profile compression preserves the total number of block copies. -/
theorem compressProfile_total :
    ∀ background multiplicities,
      (compressProfile background multiplicities).1 +
          sum (compressProfile background multiplicities).2 =
        background + sum multiplicities
  | background, [] => by
      simp [compressProfile, sum]
  | background, multiplicity :: multiplicities => by
      let nextBackground := background + 4 * transfers multiplicity
      let tail := compressProfile nextBackground multiplicities
      have tailTotal := compressProfile_total nextBackground multiplicities
      have headTotal := residual_add_transferred multiplicity
      simp only [compressProfile, sum]
      change tail.1 + (residual multiplicity + sum tail.2) =
        background + (multiplicity + sum multiplicities)
      calc
        tail.1 + (residual multiplicity + sum tail.2) =
            residual multiplicity + (tail.1 + sum tail.2) := by
              simp [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
        _ = residual multiplicity +
              (nextBackground + sum multiplicities) := by rw [tailTotal]
        _ = background + (multiplicity + sum multiplicities) := by
              simp [nextBackground, ← headTotal, Nat.add_assoc,
                Nat.add_comm, Nat.add_left_comm]

/-- A positive background realizes the computed profile by a sequence of legal
six-copy reflections. -/
theorem compressProfile_reachable :
    ∀ background multiplicities,
      0 < background →
      ProfileReach background multiplicities
        (compressProfile background multiplicities).1
        (compressProfile background multiplicities).2
  | background, [], hbackground => by
      simpa [compressProfile] using ProfileReach.nil background
  | background, multiplicity :: multiplicities, hbackground => by
      let nextBackground := background + 4 * transfers multiplicity
      have hnext : 0 < nextBackground :=
        Nat.lt_of_lt_of_le hbackground (Nat.le_add_right _ _)
      have head := canonical_reachable background multiplicity hbackground
      have tail := compressProfile_reachable nextBackground multiplicities hnext
      simpa [compressProfile, nextBackground] using ProfileReach.cons head tail

end Scientific.Algebra.OrbitProfileCompression

#print axioms Scientific.Algebra.OrbitProfileCompression.compressProfile_residuals_le_four
#print axioms Scientific.Algebra.OrbitProfileCompression.compressProfile_total
#print axioms Scientific.Algebra.OrbitProfileCompression.compressProfile_reachable

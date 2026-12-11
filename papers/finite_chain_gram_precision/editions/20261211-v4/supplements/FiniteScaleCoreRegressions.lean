import Init

/-!
Candidate only: not executed or kernel checked.
Small exact arithmetic identities for the actual hyperbolic extraction,
the full-label reflection, and the finite top-layer counterexamples.
The algebraic bridges and general proofs appear in main.tex.
-/
namespace FiniteScaleCoreRegressions

def indicator (lo hi n : Nat) : List Nat :=
  (List.range n).map (fun j => if lo ≤ j ∧ j < hi then 1 else 0)

def dot : List Nat → List Nat → Nat
  | x :: xs, y :: ys => x*y + dot xs ys
  | _, _ => 0

def firstFour := indicator 0 4 7
def lastFour := indicator 3 7 7
def firstEight := indicator 0 8 15
def lastEight := indicator 7 15 15

theorem hyperbolicFour :
    dot firstFour firstFour % 4 = 0 ∧
    dot lastFour lastFour % 4 = 0 ∧
    dot firstFour lastFour % 4 = 1 := by decide

theorem hyperbolicEight :
    dot firstEight firstEight % 8 = 0 ∧
    dot lastEight lastEight % 8 = 0 ∧
    dot firstEight lastEight % 8 = 1 := by decide

-- J-I acting on copies: one coordinate becomes total minus itself.
theorem swapFour (z w : Int) :
    (5*z+w-z)%4 = w%4 ∧ (5*z+w-w)%4 = z%4 := by omega

theorem swapEight (z w : Int) :
    (9*z+w-z)%8 = w%8 ∧ (9*z+w-w)%8 = z%8 := by omega

-- Gaussian integers modulo 4, encoded a+4*b, 0 <= a,b < 4.
def addG (x y : Nat) : Nat :=
  (x%4 + y%4)%4 + 4*((x/4+y/4)%4)

def mulG (x y : Nat) : Nat :=
  (x%4*(y%4)+16-(x/4)*(y/4))%4 +
    4*((x%4*(y/4)+(x/4)*(y%4))%4)

def dotG : List Nat → List Nat → Nat
  | x :: xs, y :: ys => addG (mulG x y) (dotG xs ys)
  | _, _ => 0

def piG := 5
def piCubeG := mulG (mulG piG piG) piG

theorem piCubeG_value : piCubeG = 10 := by decide
theorem gaussianWidthThreeWitness :
    dotG [1,1,5] [1,1,5] = 10 ∧
    dotG [1,11,5] [1,11,5] = 10 ∧
    dotG [1,1,5] [1,11,5] = 0 := by decide

def gaussianTwoSquares : Bool :=
  (List.range 16).any (fun x =>
    (List.range 16).any (fun y =>
      addG (mulG x x) (mulG y y) == 10))

theorem gaussianNoTwoSquares : gaussianTwoSquares = false := by decide

-- sqrt(2) ring modulo 4, a+4*b, t^2=2.
def mulS (x y : Nat) : Nat :=
  (x%4*(y%4)+2*(x/4)*(y/4))%4 +
    4*((x%4*(y/4)+(x/4)*(y%4))%4)

theorem sqrtTwoLastLayer :
    addG (mulS 1 1) (mulS 5 5) = mulS (mulS 4 4) 4 := by decide

-- GR(4,2), w^2+w+1=0, same additive encoding.
def mulW (x y : Nat) : Nat :=
  (x%4*(y%4)+16-(x/4)*(y/4))%4 +
    4*((x%4*(y/4)+(x/4)*(y%4)+16-(x/4)*(y/4))%4)

def dotW : List Nat → List Nat → Nat
  | x :: xs, y :: ys => addG (mulW x y) (dotW xs ys)
  | _, _ => 0

theorem residueExtensionWitness :
    dotW [1,4,15] [1,4,15] = 0 ∧
    dotW [2,0,0] [2,0,0] = 0 ∧
    dotW [1,4,15] [2,0,0] = 2 := by decide

#print axioms hyperbolicFour
#print axioms hyperbolicEight
#print axioms swapFour
#print axioms gaussianNoTwoSquares
#print axioms gaussianWidthThreeWitness
#print axioms residueExtensionWitness

end FiniteScaleCoreRegressions

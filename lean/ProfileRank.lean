import Std

/-! Scalar consequences of complementary kernels with an integral rank budget.
    The profiles below are finite lists of pairs of nonnegative weights. -/
set_option warningAsError true
namespace Gln.ProfileRank

/-- A version using only finite ranks, with no rank for the entire kernel. -/
theorem truncate (w mass meet : Nat)
    (low : w ≤ mass → meet = 0)
    (split : mass ≤ w → w = mass + meet) : meet = w - mass := by
  omega

abbrev Pair := Nat × Nat

def mass (f : Pair → Nat) : List Pair → Nat
  | [] => 0
  | x :: xs => f x + mass f xs

def high (x : Pair) := max x.1 x.2
def common (x : Pair) := min x.1 x.2
def gap (x : Pair) := (x.1 - x.2) + (x.2 - x.1)

def reading (f : Pair → Nat) (xs : List Pair) (w : Nat) :=
  w - mass f xs

theorem joinMass (xs : List Pair) :
    mass high xs + mass common xs = mass Prod.fst xs + mass Prod.snd xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [mass, high, common]
    omega

theorem distance (xs : List Pair) :
    2 * mass high xs = mass Prod.fst xs + mass Prod.snd xs + mass gap xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [mass, high, gap]
    omega

theorem dominates (xs : List Pair) :
    mass Prod.fst xs ≤ mass high xs ∧ mass Prod.snd xs ≤ mass high xs := by
  induction xs with
  | nil => exact ⟨Nat.le_refl _, Nat.le_refl _⟩
  | cons x xs ih =>
    simp only [mass, high]
    omega

/-- One joint rank and two marginal ranks recover total variation in the
    unnormalized L¹ convention, provided that the joint threshold was reached. -/
theorem recoverGap (xs : List Pair) {w : Nat} (hw : mass high xs ≤ w) :
    reading Prod.fst xs w + reading Prod.snd xs w =
    2 * reading high xs w + mass gap xs := by
  have := dominates xs
  have := distance xs
  unfold reading
  omega

theorem obscured :
    let a : List Pair := [(2, 0), (0, 2)]
    let b : List Pair := [(2, 1), (0, 1)]
    (∀ w, reading Prod.fst a w = reading Prod.fst b w ∧
      reading Prod.snd a w = reading Prod.snd b w) ∧
    reading high a 3 = reading high b 3 ∧ mass gap a ≠ mass gap b := by
  constructor
  · intro w
    exact ⟨rfl, rfl⟩
  · decide

end Gln.ProfileRank

import Std

/-!
For two cuts let (xᵢ, yᵢ) be the square roots of the two ranks of block i.
The difference of the cross product of the squared lengths and the squared
dot product counts squared two-by-two minors. This integer version applies
to perfect-square ranks, and to rational data after scaling.
-/

namespace Ideas.ATG

abbrev Row := Int × Int

def xx : List Row → Int
  | [] => 0
  | (a, _) :: t => a*a + xx t

def yy : List Row → Int
  | [] => 0
  | (_, b) :: t => b*b + yy t

def xy : List Row → Int
  | [] => 0
  | (a, b) :: t => a*b + xy t

def cross (a b : Int) : List Row → Int
  | [] => 0
  | (x, y) :: t => (a*y-b*x)*(a*y-b*x) + cross a b t

def minors : List Row → Int
  | [] => 0
  | (a, b) :: t => cross a b t + minors t

private theorem expandCross (a b : Int) (rows : List Row) :
    cross a b rows = a*a*yy rows + b*b*xx rows - 2*a*b*xy rows := by
  induction rows with
  | nil => simp [cross, xx, yy, xy]
  | cons v t ih =>
    obtain ⟨x, y⟩ := v
    simp only [cross, xx, yy, xy, ih]
    grind

/-- Lagrange's identity, with each unordered pair counted once. -/
theorem twoCuts (rows : List Row) :
    xx rows * yy rows - xy rows * xy rows = minors rows := by
  induction rows with
  | nil => simp [xx, yy, xy, minors]
  | cons v t ih =>
    obtain ⟨x, y⟩ := v
    simp only [xx, yy, xy, minors, expandCross, ← ih]
    grind

example : minors [(2, 1), (1, 2)] = 9 := by decide

end Ideas.ATG

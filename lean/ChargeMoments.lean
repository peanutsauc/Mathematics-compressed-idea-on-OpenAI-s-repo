import Std

/-! The fourth moment for a finite cube of independent signed coordinates.
    We sum over all signs and clear the denominator. This concerns the
    statistics of a finite model, without postulating any flag or gate. -/
set_option warningAsError true
namespace Gln.ChargeMoments

def copies : List Int → Int
  | [] => 1
  | _ :: xs => 2 * copies xs

def squares : List Int → Int
  | [] => 0
  | a :: xs => a^2 + squares xs

def quarts : List Int → Int
  | [] => 0
  | a :: xs => a^4 + quarts xs

def sum4 : List Int → Int → Int
  | [], x => x^4
  | a :: xs, x => sum4 xs (x+a) + sum4 xs (x-a)

/-- The free starting point x makes induction close under both choices of sign. -/
theorem shifted (xs : List Int) (x : Int) :
    sum4 xs x + 2 * copies xs * quarts xs =
    copies xs * (x^4 + 6 * x^2 * squares xs + 3 * (squares xs)^2) := by
  induction xs generalizing x with
  | nil => simp [sum4, copies, squares, quarts]
  | cons a xs ih =>
    have hp := ih (x+a)
    have hm := ih (x-a)
    simp only [sum4, copies, squares, quarts]
    grind

theorem fourth (xs : List Int) :
    sum4 xs 0 + 2 * copies xs * quarts xs = copies xs * (3 * (squares xs)^2) := by
  simpa using shifted xs 0

theorem copiesPos (xs : List Int) : 0 < copies xs := by
  induction xs with
  | nil => decide
  | cons a xs ih => rw [copies]; omega

theorem quartsNonneg (xs : List Int) : 0 ≤ quarts xs := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    have h : 0 ≤ a^4 := by
      rw [show a^4 = (a*a)*(a*a) by grind]
      by_cases e : 0 ≤ a*a
      · exact Int.mul_nonneg e e
      · have k : 0 ≤ -(a*a) := by omega
        have aux := Int.mul_nonneg k k
        rw [Int.neg_mul, Int.mul_neg, Int.neg_neg] at aux
        exact aux
    rw [quarts]
    omega

theorem bound (xs : List Int) :
    sum4 xs 0 ≤ copies xs * (3 * (squares xs)^2) := by
  rw [← fourth]
  have := Int.mul_nonneg (show 0 ≤ 2 * copies xs from by have := copiesPos xs; omega)
    (quartsNonneg xs)
  omega

end Gln.ChargeMoments

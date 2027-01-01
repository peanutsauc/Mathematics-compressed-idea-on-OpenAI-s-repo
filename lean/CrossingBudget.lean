import Std

/-! Rational crossing estimates after clearing a common denominator.
The geometric comparisons are explicit inputs, including a conditional
version that permits nonzero excess between the two cell kernels. -/
set_option warningAsError true
namespace Gln.CrossingBudget

theorem chain (ab bc cd ac ad : Int)
    (first : ac ≤ ab + bc) (second : ad ≤ ac + cd) :
    ad ≤ ab + bc + cd := by omega

/-- Terms represent scaled excesses. The factor 2 comes from the
    lower bound on the surviving inner fraction. -/
theorem pair (left right lack between first last raw visible : Int)
    (enter : first ≤ left + lack) (exit : last ≤ right)
    (tri : visible ≤ first + between + last)
    (retained : raw ≤ 2 * visible) :
    raw ≤ 2 * (left + right + lack + between) := by omega

theorem stage (d mesh left right lack extra defect : Int)
    (src : 3 * left ≤ d + 15 * mesh) (dst : 3 * right ≤ d + 15 * mesh)
    (filled : lack ≤ 2 * mesh)
    (grid : defect ≤ 8 * (left + right + lack + extra + mesh)) :
    3 * defect ≤ 16 * d + 312 * mesh + 24 * extra := by omega

theorem model (d mesh extra window stageDefect realDefect : Int)
    (input : window ≤ d + 8 * mesh)
    (crossing : 3 * stageDefect ≤ 16 * window + 312 * mesh + 24 * extra)
    (output : realDefect ≤ stageDefect + 2 * mesh) :
    3 * realDefect ≤ 16 * d + 446 * mesh + 24 * extra := by omega

theorem absorb (d mesh extra target result : Int)
    (estimate : 3 * result ≤ 16 * d + 446 * mesh + 24 * extra)
    (room : 446 * mesh + 24 * extra ≤ 3 * target) :
    3 * result ≤ 16 * d + 3 * target := by omega

theorem six (d target result : Int) (estimate : 3 * result ≤ 16 * d + 3 * target)
    (room : 3 * target ≤ 2 * d) : result ≤ 6 * d := by omega

theorem scale (n : Nat) (big : 100 ≤ n) :
    12*n + 2 ≤ n*n ∧ 8*(22+8*n) ≤ n*n := by
  have h := Nat.mul_le_mul_right n big
  omega

end Gln.CrossingBudget

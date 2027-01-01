import Std

/-! Local lemmas for the four-element sumset gap. The passage from
representation fibers to the hypotheses is given in preprints/seven. -/
set_option warningAsError true
namespace SevenGap

/-- Positive and negative parts give the same total cancellation
when the sign of the second vector is allowed to change. -/
theorem overlap (x y : Int) :
    2 * min (x.natAbs : Int) (y.natAbs : Int) =
      2 * ((x.natAbs : Int) + y.natAbs) -
      ((x+y).natAbs : Int) - (x-y).natAbs := by
  omega

/-- A small overlap can be chosen among the four orientations. -/
theorem orient (h a b c d : Nat) (hh : 4 ≤ h)
    (mass : a+b+c+d ≤ 2*(h-1)) :
    a < h-2 ∨ b < h-2 ∨ c < h-2 ∨ d < h-2 := by omega

/-- Two same-parity vectors and their half sum and half difference.
The last two degrees cannot both be below h. -/
theorem tight (h p q r s cost : Int) (hp : p ≤ h) (hq : q ≤ h)
    (hrs : 2*h-1 ≤ r+s) (low : 2 ≤ cost)
    (balance : cost = 2*(p+q-r-s)) :
    p = h ∧ q = h ∧ cost = 2 ∧ r+s = 2*h-1 := by omega

/-- Four coordinates. Positive entries mark the common support.
At least two occur, their total is two, so all are at most one. -/
theorem shared (a b c d : Nat)
    (n : 2 ≤ min a 1 + min b 1 + min c 1 + min d 1)
    (s : a + b + c + d = 2) :
    max (max a b) (max c d) ≤ 1 := by omega

/-- On each three-coordinate support, orient the private coefficient k
positively. Its parity determines the signed singleton x. -/
theorem pattern (h k x y : Int) (hh : 4 ≤ h) (hk : 0 < k) (even : k % 2 = 0)
    (small : x.natAbs = 1) (mass : x + y + k = 0)
    (degree : (x.natAbs : Int) + y.natAbs + k = 2*h) :
    (h % 2 = 0 ∧ k = h ∧ x = -1 ∧ y = 1-h) ∨
    (h % 2 = 1 ∧ k = h-1 ∧ x = 1 ∧ y = -h) := by omega

/-- After the two singleton entries are interchanged the two
weighted relation equations force a degree-two collision. -/
theorem mirror (a b c d k x y : Int) (hk : 0 < k)
    (mass : x+y+k=0) (u : x*a+y*b+k*c=0) (v : y*a+x*b+k*d=0) :
    a+b=c+d := by
  have hz : k*(a+b-(c+d))=0 := by
    have ha := congrArg (fun t => t * a) mass
    have hb := congrArg (fun t => t * b) mass
    dsimp at ha hb
    grind
  have h := Int.mul_eq_zero.mp hz
  omega

/-- At most three directions with at most one short one. -/
theorem lastCount (short full deficit : Nat)
    (single : short ≤ 1) (few : short+full ≤ 3)
    (bound : deficit ≤ 4*short+full) : deficit ≤ 6 := by omega

end SevenGap

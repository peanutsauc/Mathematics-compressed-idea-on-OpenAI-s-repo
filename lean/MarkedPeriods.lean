import Std

/-! Signed volume indices, pole removal and the block determinant.
The additive identities apply to integer valuations of the finite factors. -/
set_option warningAsError true
namespace Curve.MarkedPeriods

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

/-- Dimension one and rank two. Adding multiples of the period row
to the two height rows models changing the logarithmic lifts. -/
theorem shear (p x y u v m a b c d : Int) :
    det3 p x y (u*p) (u*x-2*m*a) (u*y-2*m*b)
      (v*p) (v*x-2*m*c) (v*y-2*m*d) =
      p * (2*m)^2 * (a*d-b*c) := by
  simp only [det3]
  grind

/-- The real components of the extension supply the torus sign factor.
The second loss from doubled point columns survives until comparison
with the period matrix. All quantities below are additive indices. -/
theorem strict (comp sign power sha tor dual : Int) :
    (comp + sign) + sha - (sign + tor) - (power + dual) - sign =
      comp + sha - tor - dual - (sign + power) := by omega

theorem full (period reg comp sign power sha tor dual tam omitted residue : Int) :
    (period - comp + reg + sign + power) +
      ((comp + sign) + sha - (sign + tor) - (power + dual) - sign) +
      (tam + omitted + residue) - omitted - residue =
      period + reg + sha + tam - tor - dual := by omega

/-- The circle loop kills the total shift after summation. -/
theorem transfer (marked circle rank : Int)
    (loop : marked - rank * circle = 0) (calibrated : circle = 0) :
    marked = 0 := by
  rw [calibrated, Int.mul_zero, Int.sub_zero] at loop
  exact loop

/-- After moving to a normalizing factor on the right, a finite
omission leaves the positive leading coefficient uniquely determined. -/
theorem recover (x y d b r : Nat) (hd : 0 < d) (hb : 0 < b)
    (h : x*d*b^r = y*d*b^r) : x = y :=
  Nat.eq_of_mul_eq_mul_right hd (Nat.eq_of_mul_eq_mul_right (Nat.pow_pos hb) h)

end Curve.MarkedPeriods

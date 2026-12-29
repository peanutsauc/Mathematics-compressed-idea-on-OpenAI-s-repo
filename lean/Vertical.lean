import Std

/-! Scalar consequences of the support, degree and grading inequalities.
All data are rational. The geometric hypotheses are explicit inputs. -/
set_option warningAsError true
namespace Vertical

-- U and V are squared norms. The cross term is a pairing.
theorem objective_gap (U V cross b d2 : Rat)
    (support : b ≤ cross) (pol : d2 = U + V - 2*cross) :
    2*b - V ≤ U - d2 := by grind

theorem compare_flags (U V cross bxy byx d R : Rat)
    (pol : d^2 = U+V-2*cross)
    (first : bxy ≤ cross) (second : byx ≤ cross)
    (mixed : U - byx + V - bxy ≤ d*R)
    (bound : 0 ≤ R) : d ≤ R := by
  by_cases h : R < d
  · have pos : 0 < d := by grind
    have bad := Rat.mul_lt_mul_of_pos_left h pos
    rw [show d*d = d^2 by grind] at bad
    grind
  · grind

-- Multiplying the height estimate by four exposes a square.
theorem height_bound (u R h : Rat) (test : u^2+h ≤ u*R) :
    4*h ≤ R^2 := by
  have sq : 0 ≤ (R-2*u)*(R-2*u) := by
    by_cases h : 0 ≤ R-2*u
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ 2*u-R := by grind
      rw [show (R-2*u)*(R-2*u) = (2*u-R)*(2*u-R) by grind]
      exact Rat.mul_nonneg h' h'
  rw [show (R-2*u)*(R-2*u) = R^2 - 4*(u*R-u^2) by grind] at sq
  grind

-- The weighted gap of the two reduced pieces is twice one excess.
theorem one_split (a b c d w gain : Rat)
    (total : a+b = c+d) (rebate : w*(a-c) ≤ gain) :
    w*((a-c)+(d-b)) ≤ 2*gain := by
  rw [show w*((a-c)+(d-b)) = 2*(w*(a-c)) by
    rw [show d-b = a-c by grind]
    grind]
  grind

theorem squeeze_gain (degree gain supportError : Rat)
    (id : gain = degree + supportError)
    (lo : 0 ≤ gain) (hi : degree ≤ 0) :
    gain ≤ supportError ∧ -degree ≤ supportError := by grind

theorem opposite_rigidity (a b x y : Rat) (flat : a+b = 0)
    (left : a ≤ x) (right : b ≤ y) (opp : x+y ≤ 0) :
    x = a ∧ y = b := by grind

-- A positive amount of slack in either component would be visible.
theorem two_components (w x y t : Rat) (lo : 0 < w) (hi : w < 1)
    (hx : t ≤ x) (hy : t ≤ y) (avg : w*x+(1-w)*y ≤ t) :
    x = t ∧ y = t := by
  have p : 0 < 1-w := by grind
  have a := Rat.mul_le_mul_of_nonneg_left hx (Rat.le_of_lt lo)
  have b := Rat.mul_le_mul_of_nonneg_left hy (Rat.le_of_lt p)
  have c : w*t+(1-w)*t = t := by grind
  constructor
  · by_cases lt : t < x
    · have bad := Rat.mul_lt_mul_of_pos_left lt lo
      grind
    · grind
  · by_cases lt : t < y
    · have bad := Rat.mul_lt_mul_of_pos_left lt p
      grind
    · grind

theorem recover_distance (u v m d e : Rat)
    (first : d = 2*u+2*v-4*m)
    (second : e = 2*u+2*v-4*m) : d = e := by grind

end Vertical

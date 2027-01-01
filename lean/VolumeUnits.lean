import Std

/-! Rank two regulator change, omitted factors and positive volume units. -/
set_option warningAsError true
namespace Curve.VolumeUnits

def two (a b c d : Int) := a*d-b*c

theorem basis (a b c d w x y z : Int) :
    two (a*w+b*y) (a*x+b*z) (c*w+d*y) (c*x+d*z) =
    two a b c d * two w x y z := by
  simp only [two]
  grind

theorem scale (t a b c d : Int) :
    two (t*a) (t*b) (t*c) (t*d) = t^2 * two a b c d := by
  simp only [two]
  grind

theorem polarization (a b c x y u v : Int) :
    a*(x+u)^2 + 2*b*(x+u)*(y+v) + c*(y+v)^2 -
    (a*x^2 + 2*b*x*y + c*y^2) - (a*u^2 + 2*b*u*v + c*v^2) =
    2*(a*x*u+b*(x*v+y*u)+c*y*v) := by grind

def productOf : List Nat → Nat
  | [] => 1
  | x::xs => x * productOf xs

theorem positive (xs : List Nat) (h : ∀ x ∈ xs, 0 < x) : 0 < productOf xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rw [productOf]
    exact Nat.mul_pos (h x (by simp)) (ih fun y m => h y (by simp [m]))

theorem compare (analytic volume u v : Nat) (factors : List Nat)
    (pos : 0 < u) (nz : 0 < v) (h : ∀ x ∈ factors, 0 < x) :
    (productOf factors * (u * analytic) * v = productOf factors * (u * volume) * v)
    ↔ analytic = volume := by
  constructor
  · intro e
    exact Nat.eq_of_mul_eq_mul_left pos (Nat.eq_of_mul_eq_mul_left (positive factors h)
      (Nat.eq_of_mul_eq_mul_right nz e))
  · intro e; rw [e]

theorem vanishingUnit : (0:Nat)*3 = 0*5 ∧ (3:Nat) ≠ 5 := by decide

end Curve.VolumeUnits

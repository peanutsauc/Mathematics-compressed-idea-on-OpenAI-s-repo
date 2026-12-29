import Std

/-! Exact rational identities and inequalities for the contraction argument.
The scalar Q and L stand for the objective and its nonnegative remainder.
D and Z are squared distances. K is the strong convexity modulus. -/
set_option warningAsError true
namespace Packing

theorem chord (x y q : Rat) :
    (1-q)*x^2 + q*y^2 - ((1-q)*x+q*y)^2 =
      q*(1-q)*(x-y)^2 := by grind

theorem cross_test (x y : Rat) :
    2*x*y = (x+y)^2 - x^2 - y^2 := by grind

theorem shrink_error (q s x y p g n : Rat)
    (mixed : q*p + (1-q)*g ≤ n) :
    s^2 + ((1-q)*x+q*y)^2 - 2*n ≤
      q*(s^2+y^2-2*p) + (1-q)*(s^2+x^2-2*g) - q*(1-q)*(y-x)^2 := by
  have h : q*(s^2+y^2-2*p) + (1-q)*(s^2+x^2-2*g) - q*(1-q)*(y-x)^2 =
      s^2 + ((1-q)*x+q*y)^2 - 2*(q*p+(1-q)*g) := by grind
  rw [h]
  grind

-- No division is necessary when the cost identity is scaled by 2*r*theta.
theorem floor_bound (Q L D Z E target r theta : Rat)
    (cost : 2*r*theta*(Q-L) = theta*Z + r*E)
    (estimate : target ≤ r*E + theta*Z - r*theta*D)
    (pos : 0 < r*theta) (nonneg : 0 ≤ target) :
    L ≤ Q-D/2 ∧ target ≤ 2*r*theta*(Q-L-D/2) := by
  have a : 2*r*theta*(Q-L-D/2) = r*E + theta*Z - r*theta*D := by
    rw [show 2*r*theta*(Q-L-D/2) = 2*r*theta*(Q-L) - r*theta*D by grind,
        cost]
    grind
  have h : 0 ≤ 2*r*theta*(Q-L-D/2) := by
    rw [a]
    exact Rat.le_trans nonneg estimate
  constructor
  · have hp : 0 < 2*r*theta := by
      rw [show 2*r*theta = 2*(r*theta) by grind]
      grind
    by_cases neg : Q-L-D/2 < 0
    · have bad := Rat.mul_lt_mul_of_pos_left neg hp
      grind
    · grind
  · rw [a]
    exact estimate

-- Midpoint improvement for two candidates of the SAME objective.
theorem midpoint (a b mid floor gap penalty : Rat)
    (left : a ≤ floor + gap) (right : b ≤ floor + gap)
    (lower : floor ≤ mid) (convex : 2*mid + 2*penalty ≤ a+b) :
    penalty ≤ gap := by grind

theorem cancellation (q Q L K Z D w : Rat) :
    (1-q)*(q^2*D*w) +
      q*(q*Q + (1-q)*(L+K*Z/2-q*D*w)) -
      K*q*(1-q)*Z/2 = q^2*Q + q*(1-q)*L := by grind

theorem scale_excess (q Q L D next : Rat)
    (lo : 0 ≤ q) (hi : q ≤ 1) (bound : L ≤ Q-D/2)
    (trial : next ≤ q^2*Q + q*(1-q)*L) :
    next - q^2*D/2 ≤ q*(Q-D/2) := by
  have h := Rat.mul_le_mul_of_nonneg_left bound (Rat.mul_nonneg lo
    (show 0 ≤ 1-q by grind))
  have id : q^2*Q + q*(1-q)*(Q-D/2) - q^2*D/2 = q*(Q-D/2) := by grind
  rw [← id]
  grind

theorem restore_distance (err defect dist e b : Rat)
    (id : err = dist - 2*defect)
    (est : err ≤ e) (control : defect ≤ b) :
    dist ≤ e + 2*b := by grind

end Packing

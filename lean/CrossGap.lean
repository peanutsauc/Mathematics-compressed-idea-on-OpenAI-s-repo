import Std

/-! Integer form of a quantitative sign argument, after clearing denominators.
With epsilon = 1/k, multiply the real inequality by k^6.
The coefficient c may depend on the chosen test in 'nonnegAt'. -/
set_option warningAsError true
namespace Curve.CrossGap

def Bound (x y c k : Int) : Prop :=
  -(c * (k*k)) ≤ 2 * (k*x) * (k*k) + y

/-- The fourth-order error is small compared with a negative cubic cross term.
The size condition only needs to be arranged under that contrary assumption. -/
theorem nonnegAt (x y c k b : Int) (hk : 0 < k) (hb : 0 ≤ b) (hy : y ≤ b)
    (cost : x < 0 → c + b ≤ -(k*x)) (test : Bound x y c k) : 0 ≤ x := by
  by_cases bad : 0 ≤ x
  · exact bad
  have hx : x < 0 := by omega
  have neg : k*x < 0 := by
    have m := Int.mul_le_mul_of_nonneg_left (show x ≤ -1 by omega) (show 0 ≤ k by omega)
    rw [Int.mul_neg, Int.mul_one] at m
    omega
  have sq : 0 < k*k := Int.mul_pos hk hk
  have h : 2*(k*x) + c + b ≤ -1 := by have := cost hx; omega
  have h1 := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ k*k by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show (1 : Int) ≤ k*k by omega) hb
  simp only [Int.add_mul, Int.neg_mul, Int.one_mul] at h1
  rw [Int.mul_one] at h2
  unfold Bound at test
  omega

/-- With a fixed error coefficient a single explicit denominator suffices. -/
theorem nonneg (x y c b : Int) (hc : 0 ≤ c) (hb : 0 ≤ b) (hy : y ≤ b)
    (test : Bound x y c (c+b+1)) : 0 ≤ x := by
  have hk : 0 < c+b+1 := by omega
  refine nonnegAt x y c _ b hk hb hy ?_ test
  intro hx
  have h := Int.mul_le_mul_of_nonneg_left (show x ≤ -1 by omega)
    (show 0 ≤ c+b+1 by omega)
  rw [Int.mul_neg, Int.mul_one] at h
  omega

theorem twoSigns (x y c b : Int) (hc : 0 ≤ c) (hb : 0 ≤ b) (hy : y ≤ b)
    (t : Bound x y c (c+b+1)) (u : Bound (-x) y c (c+b+1)) : x = 0 := by
  have p := nonneg x y c b hc hb hy t
  have q := nonneg (-x) y c b hc hb hy u
  omega

/-- Third-order error can absorb a nonzero cross term at every scale.
Here x = -1, y = 0 and the error coefficient at order three is 2. -/
theorem sameOrder (k : Int) :
    -(2 * k * (k*k)) = 2 * (k * (-1)) * (k*k) + 0 := by grind

end Curve.CrossGap

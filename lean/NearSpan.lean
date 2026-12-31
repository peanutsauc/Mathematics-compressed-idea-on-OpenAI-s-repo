import Std

/-! The integer gap behind the two-coordinate near-span example.
    All distances here are measured after clearing a common denominator. -/
set_option warningAsError true
namespace Gln.NearSpan

/-- With denominator d > 0, the point (x,y) is within e/d of (M*t/d,t/d). -/
def Near (M d e x y t : Int) : Prop :=
  (-e ≤ d*x - M*t ∧ d*x - M*t ≤ e) ∧
  (-e ≤ d*y - t ∧ d*y - t ≤ e)

/-- Test an approximation with the integral functional (1,-M). -/
theorem defect {M d e x y t : Int} (hM : 0 ≤ M) (h : Near M d e x y t) :
    -(M+1)*e ≤ d*(x-M*y) ∧ d*(x-M*y) ≤ (M+1)*e := by
  obtain ⟨⟨hx, hx'⟩, hy, hy'⟩ := h
  have h₁ := Int.mul_le_mul_of_nonneg_left hy hM
  have h₂ := Int.mul_le_mul_of_nonneg_left hy' hM
  have id : d*(x-M*y) = (d*x-M*t) - M*(d*y-t) := by grind
  rw [id, Int.neg_mul, Int.add_mul, Int.one_mul]
  rw [Int.mul_neg] at h₁
  omega

theorem integerGap {d b k : Int} (hd : 0 < d) (hb : b < d)
    (h : -b ≤ d*k ∧ d*k ≤ b) : k = 0 := by
  by_cases hp : 1 ≤ k
  · have := Int.mul_le_mul_of_nonneg_left hp (Int.le_of_lt hd)
    omega
  by_cases hn : k ≤ -1
  · have hm := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hd)
    rw [Int.mul_neg, Int.mul_one] at hm
    omega
  omega

theorem onLine {M d e x y t : Int} (hM : 0 ≤ M) (hd : 0 < d)
    (small : (M+1)*e < d) (h : Near M d e x y t) : x = M*y := by
  have b := defect hM h
  rw [Int.neg_mul] at b
  have := integerGap hd small b
  omega

/-- At the boundary one *fixed* off-line vector enters the tube. -/
theorem enters {M d e : Int} (he : 0 ≤ e)
    (large : d ≤ (M+1)*e) (low : M*e ≤ d+e) : Near M d e 1 0 e := by
  unfold Near
  rw [Int.add_mul, Int.one_mul] at large
  simp only [Int.mul_one, Int.mul_zero]
  omega

theorem sharp (M : Int) (h : 0 ≤ M) :
    0 < M+1 ∧ Near M (M+1) 1 1 0 1 ∧ (1 : Int) ≠ M*0 := by
  refine ⟨by omega, ?_, ?_⟩
  · apply enters <;> omega
  · simp

/-- The new denominator d*(M+1) makes the extremizer available for any e/d. -/
theorem threshold {M d e : Int} (hM : 0 ≤ M) (hd : 0 < d) :
    (∃ t, Near M (d*(M+1)) (e*(M+1)) 1 0 t) ↔ d ≤ (M+1)*e := by
  constructor
  · rintro ⟨t, h⟩
    apply Classical.byContradiction
    intro ht
    have a : 0 < M+1 := by omega
    have lt := Int.mul_lt_mul_of_pos_right (Int.lt_of_not_ge ht) a
    rw [Int.mul_assoc] at lt
    have := onLine hM (Int.mul_pos hd a) lt h
    simp at this
  · intro h
    refine ⟨d, ?_⟩
    unfold Near
    rw [Int.mul_comm e, Int.mul_add d, Int.mul_one, Int.mul_comm d M,
      Int.mul_one, Int.mul_zero]
    omega

/-- Recombination is allowed to use negative coefficients. -/
theorem rebuild (M x y : Int) :
    (x, y) = (y*M + (x-M*y)*1, y*1 + (x-M*y)*0) := by
  simp [Int.mul_comm]
  omega

end Gln.NearSpan

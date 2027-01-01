import Std

/-! Finite estimates used in the passage from approximate to exact graphs. -/
set_option warningAsError true
namespace Curve.GraphLift

/-- The geometric estimate after clearing the powers of the trial size. -/
theorem decay (k : Nat) (excess : Nat → Nat)
    (h : ∀ n, k * excess (n+1) ≤ (k-1) * excess n) (n : Nat) :
    k^n * excess n ≤ (k-1)^n * excess 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := Nat.mul_le_mul_left (k^n) (h n)
    have h2 := Nat.mul_le_mul_left (k-1) ih
    rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_comm ((k-1)^n) (k-1),
        Nat.mul_assoc, Nat.mul_assoc (k-1)]
    rw [← Nat.mul_assoc (k^n) (k-1), Nat.mul_comm (k^n) (k-1), Nat.mul_assoc] at h1
    exact Nat.le_trans h1 h2

/-- After a trial of precision 3m, cancelling a fixed loss K doubles precision. -/
theorem upgrade (p m k e : Nat) (hp : 0 < p) (hk : k ≤ m)
    (h : p^(3*m) ∣ p^k * e) : p^(2*m) ∣ e := by
  obtain ⟨z, hz⟩ := h
  have hsplit : 3*m = k + (2*m + (m-k)) := by omega
  rw [hsplit, Nat.pow_add, Nat.pow_add, Nat.mul_assoc, Nat.mul_assoc] at hz
  exact ⟨p^(m-k) * z, Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) hz⟩

/-- The strict real radius condition really does force an integral
multiple to vanish. No passage to a limiting object is used here. -/
theorem rigid (z b : Int) (hb : 0 < b) (div : b ∣ z)
    (lo : -b < z) (hi : z < b) : z = 0 := by
  obtain ⟨q, rfl⟩ := div
  by_cases h : q = 0
  · rw [h, Int.mul_zero]
  have pos : 0 ≤ b := by omega
  by_cases l : q < 0
  · have t := Int.mul_le_mul_of_nonneg_left (show q ≤ -1 by omega) pos
    rw [Int.mul_neg, Int.mul_one] at t
    omega
  · have t := Int.mul_le_mul_of_nonneg_left (show 1 ≤ q by omega) pos
    rw [Int.mul_one] at t
    omega

/-- Exact dual tests plus reconstruction give a two-sided inverse. -/
theorem dualInverse {A B : Type} (f : A → B) (c : B → A)
    (dual : ∀ x, c (f x) = x) (expand : ∀ y, ∃ x, f x = y) :
    Function.LeftInverse c f ∧ Function.RightInverse c f := by
  refine ⟨dual, ?_⟩
  intro y
  obtain ⟨x,rfl⟩ := expand y
  rw [dual x]

end Curve.GraphLift

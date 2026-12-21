import Std

/-!
A secant inequality for the coupon comparison in §2 of sampling.md.

After clearing denominators, x, x+a and x+a+b are the three values
of the blank share in the pooled draws. Convexity of the nth power
gives concavity of the chance to see the other label at least once.
-/

namespace Ideas.BSD

-- The first difference (x+1)^n - x^n, expressed without subtraction.
private def diffPow : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x => diffPow n x * (x+1) + x^n

private theorem nextPow (n x : Nat) :
    (x+1)^n = x^n + diffPow n x := by
  induction n with
  | zero => simp [diffPow]
  | succ n ih =>
    rw [Nat.pow_succ, ih, Nat.add_mul, diffPow, Nat.pow_succ x n]
    rw [Nat.mul_add (x^n), Nat.mul_one]
    omega

private theorem diffMono (n : Nat) {x y : Nat} (h : x ≤ y) :
    diffPow n x ≤ diffPow n y := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    exact Nat.add_le_add (Nat.mul_le_mul ih (Nat.succ_le_succ h))
      (Nat.pow_le_pow_left h n)

-- Bound a secant by the differences at its two ends.
private theorem secants (n x a : Nat) :
    x^n + a * diffPow n x ≤ (x+a)^n ∧
    (x+a)^n ≤ x^n + a * diffPow n (x+a) := by
  induction a with
  | zero => simp
  | succ a ih =>
    have hm := diffMono n (Nat.le_add_right x a)
    have hr := diffMono n (Nat.le_add_right (x+a) 1)
    have hs := Nat.mul_le_mul_left a hr
    rw [← Nat.add_assoc, nextPow, Nat.succ_mul, Nat.succ_mul]
    omega

/-- The two distances a and b give the opposite endpoint weights.
    This includes coincident endpoints and zero draws. -/
theorem couponSecant (n x a b : Nat) :
    (a+b) * (x+a)^n ≤ b * x^n + a * (x+a+b)^n := by
  have hl := Nat.mul_le_mul_left b (secants n x a).2
  have hr := Nat.mul_le_mul_left a (secants n (x+a) b).1
  rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm b a] at hl
  rw [Nat.mul_add, ← Nat.mul_assoc] at hr
  rw [Nat.add_mul]
  omega

end Ideas.BSD

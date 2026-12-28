import Std

/-!
Telescoping in an arbitrary common unit. All pairings here are scalar
values. The input inequalities encode where the geometry is used.
-/
set_option warningAsError true
namespace Repetition

-- A common comparison number disappears. Each endpoint has a tail,
-- and the same background is subtracted on both sides.
theorem step_loss {d0 d1 c0 c1 y bg a b tail : Int}
    (left : c0 - y ≤ a) (right : y - c1 ≤ b)
    (tail0 : d0 - c0 - bg ≤ tail)
    (tail1 : bg - (d1 - c1) ≤ tail) :
    d0 - d1 ≤ a + b + 2 * tail := by
  omega

theorem telescope (v : Nat → Int) (n : Nat) (gain : Int)
    (h : ∀ i, i < n → gain ≤ v (i+1) - v i) :
    n * gain ≤ v n - v 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have p := ih (fun i hi => h i (by omega))
    have q := h n (by omega)
    rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

-- At the right endpoint of each block, superadditivity gives 'renew'.
theorem repeat_blocks (t : Nat → Int) (d : Nat → Nat → Int)
    (n k : Nat) (signal loss err out : Int)
    (start : ∀ j, j < n → d j 0 = t j)
    (step : ∀ j, j < n → ∀ i, i < k → d j i - d j (i+1) ≤ loss)
    (renew : ∀ j, j < n → d j k + signal ≤ t (j+1))
    (transfer : t n - t 0 ≤ out + err) :
    n * (signal - k * loss) ≤ out + err := by
  apply Int.le_trans _ transfer
  apply telescope
  intro j hj
  have a := telescope (d j) k (-loss) (by
    intro i hi
    have := step j hj i hi
    omega)
  rw [Int.mul_neg, start j hj] at a
  have b := renew j hj
  omega

-- The total endpoint error is paid once.
theorem positive {n k : Nat} {signal loss err out : Int}
    (h : n * (signal - k * loss) ≤ out + err)
    (small : 4 * (k * loss) ≤ signal)
    (endpoints : 4 * err ≤ n * signal) :
    n * signal ≤ 2 * out := by
  have p := Int.mul_le_mul_of_nonneg_left small (Int.natCast_nonneg n)
  rw [Int.mul_left_comm (n : Int) 4] at p
  rw [Int.mul_sub] at h
  omega

-- Works for any ordered bounds on the same measurement.
theorem incompatible {Word Score : Type}
    (valid : Word → Prop) (readout : Word → Score)
    (upper lower : Score → Prop)
    (someWord : ∃ e, valid e ∧ upper (readout e))
    (everyWord : ∀ e, valid e → lower (readout e))
    (gap : ∀ v, upper v → lower v → False) : False := by
  obtain ⟨e, good, small⟩ := someWord
  exact gap _ small (everyWord e good)

-- Integer scale version of the last gap, after clearing denominators.
theorem fourth_power_gap {p c b x : Nat}
    (small : x * p ^ 4 ≤ b) (large : c ≤ x * p)
    (sep : b < c * p ^ 3) : False := by
  have a := Nat.mul_le_mul_right (p ^ 3) large
  rw [Nat.mul_assoc, ← Nat.pow_succ'] at a
  exact Nat.not_le_of_lt sep (Nat.le_trans a small)

end Repetition

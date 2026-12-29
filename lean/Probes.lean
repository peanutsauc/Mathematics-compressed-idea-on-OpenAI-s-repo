import Std

/-! Exact comparisons for the degree estimates in Chapter 33.
The initial arithmetic estimates are hypotheses in these statements. -/
set_option warningAsError true
namespace Probes

-- a, b are the pre-floor thresholds, measured in units of one row.
theorem threshold (a b i j low high slack : Rat)
    (first : b-a ≤ j-i+slack-1)
    (lower : a < low+1) (upper : high ≤ b) :
    high-low ≤ j-i+slack := by grind

theorem end_guard (i k rows cut : Nat)
    (column : i < k) (room : 2*rows ≤ k)
    (saturated : k ≤ 2*i → cut = rows) :
    i+rows ≤ k+cut := by omega

-- r, h, d are nonnegative costs. base represents the positive s*L^3.
theorem separate (r h d base L : Rat)
    (a : 0 ≤ r) (b : 0 ≤ h) (c : 0 ≤ d)
    (pos : 0 ≤ base) (large : 21 ≤ L)
    (sum : r+h+d ≤ 21*base) :
    r ≤ base*L ∧ h ≤ base*L ∧ d ≤ base*L := by
  have u := Rat.mul_le_mul_of_nonneg_left large pos
  rw [show base*21 = 21*base by grind] at u
  grind

theorem mesh_loss (slope width mesh gap alpha : Rat)
    (coarse : (slope+1)*mesh ≤ alpha/2)
    (fine : 0 ≤ width) (pay : 2 ≤ width*alpha)
    (raw : gap ≤ width*((slope+1)*mesh)+1) :
    gap ≤ width*alpha := by
  have a := Rat.mul_le_mul_of_nonneg_left coarse fine
  have b : 2*(width*(alpha/2)) = width*alpha := by grind
  grind

-- A scale-dependent contribution per packet, before dividing by N.
theorem repeat_packets (N k cost : Rat) (pos : 0 < N) :
    N*k*cost/N = k*cost := by
  rw [show N*k*cost = (k*cost)*N by grind]
  exact Rat.mul_div_cancel (by grind)

end Probes

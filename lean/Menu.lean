import Std

/-! Quantization, domination and deletion in a finite game.
The convex separation and affine elimination arguments are in Chapter 55. -/
set_option warningAsError true
namespace Menu

def halfUp (x : Nat) := (x+1)/2

theorem charge (x : Nat) : x ≤ 2*halfUp x ∧ 2*halfUp x ≤ x+1 := by
  unfold halfUp
  omega

theorem budget (xs : List Nat) :
    2*(xs.map halfUp).sum ≤ xs.sum + xs.length := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have h := charge x
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem spare (xs : List Nat) (Q : Nat)
    (mass : xs.sum = Q) (fine : 2*xs.length ≤ Q) :
    ∃ pad : Nat, (xs.map halfUp).sum + pad = Q := by
  have h := budget xs
  exact ⟨Q - (xs.map halfUp).sum, by omega⟩

-- num is the padded count, m the number of columns. The mixed
-- distribution has numerator m*num + Q over denominator 2*m*Q.
theorem coordinate (x num m Q : Nat) (h : halfUp x ≤ num) :
    2*m*x ≤ 4*(m*num+Q) := by
  have e := charge x
  have z := Nat.mul_le_mul_left m (show x ≤ 2*num by omega)
  rw [Nat.mul_left_comm m 2] at z
  rw [Nat.mul_assoc 2]
  omega

structure Entry where
  q : Rat
  rho : Rat
  cost : Rat
  h : q ≤ 4*rho
  pos : 0 ≤ cost

theorem dominate (xs : List Entry) :
    (xs.map fun e => e.q*e.cost).sum ≤
      4*(xs.map fun e => e.rho*e.cost).sum := by
  induction xs with
  | nil => simp; exact Rat.le_refl
  | cons x xs ih =>
    have h := Rat.mul_le_mul_of_nonneg_right x.h x.pos
    simp only [List.map_cons, List.sum_cons]
    grind

theorem row (xs : List Entry) (h : (xs.map fun e => e.rho*e.cost).sum ≤ 3250) :
    (xs.map fun e => e.q*e.cost).sum ≤ 13000 := by
  have g := dominate xs
  grind

def dropped (cut : Rat) (x : Rat) : Rat := if x < cut then x else 0

theorem drop_cap (cut : Rat) (hc : 0 ≤ cut) (xs : List Rat) :
    (xs.map (dropped cut)).sum ≤ (xs.length : Rat)*cut := by
  induction xs with
  | nil => simp; exact Rat.le_refl
  | cons x xs ih =>
    have h : dropped cut x ≤ cut := by unfold dropped; split <;> grind
    simp only [List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add]
    grind

theorem retained (cut : Rat) (hc : 0 ≤ cut) (xs : List Rat)
    (h : (xs.length : Rat)*cut ≤ 1/2) :
    1/2 ≤ 1-(xs.map (dropped cut)).sum := by
  have b := drop_cap cut hc xs
  grind

theorem trimmed (mass avg total : Rat) (hm : 1/2 ≤ mass)
    (ht : total ≤ 13000) (h : mass*avg ≤ total) : avg ≤ 26000 := by
  apply Rat.le_of_mul_le_mul_left _ (show 0 < mass by grind)
  grind

theorem equilibrium (x : Rat) (h : 6*(1-x) ≤ 4) (k : 12*x ≤ 4) :
    x = 1/3 := by grind

end Menu

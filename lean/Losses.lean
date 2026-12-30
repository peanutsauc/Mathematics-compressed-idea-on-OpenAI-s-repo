import Std

/-! Order budgets, surviving rows and the local normalization estimate. -/
set_option warningAsError true
namespace Losses

def roundUp (q x : Nat) := ((x+q-1)/q)*q

def trim (q k x : Nat) := min k (roundUp q x)

theorem grid (q x : Nat) (hq : 0 < q) :
    x ≤ roundUp q x ∧ roundUp q x < x+q := by
  have e := Nat.div_add_mod (x+q-1) q
  have u := Nat.mod_lt (x+q-1) hq
  unfold roundUp
  rw [Nat.mul_comm]
  omega

theorem capped (q k x : Nat) (hq : 0 < q) (hx : x ≤ k) :
    x ≤ trim q k x ∧ trim q k x < x+q ∧ trim q k x ≤ k := by
  have e := grid q x hq
  unfold trim
  omega

theorem monotone (q k x y : Nat) (h : x ≤ y) : trim q k x ≤ trim q k y := by
  have e := Nat.div_le_div_right (c := q)
    (show x+q-1 ≤ y+q-1 by omega)
  have g := Nat.mul_le_mul_right q e
  unfold trim roundUp
  omega

theorem slope (q k x y i j : Nat) (hq : 0 < q) (hx : x ≤ k)
    (hy : y ≤ k) (hr : y+i ≤ x+j) :
    trim q k y + i ≤ trim q k x + j + q := by
  have e := capped q k x hq hx
  have u := capped q k y hq hy
  omega

theorem edge (q k x i J : Nat) (hq : 0 < q) (hx : x ≤ k)
    (he : i+k ≤ J+x) : i+k ≤ J + trim q k x := by
  have h := capped q k x hq hx
  omega

theorem term (k q j h J x y : Nat) (start : j ≤ h)
    (survive : min k (x+q) + (h-j) < k)
    (ramp : h < J → y+j ≤ x+h+q)
    (edgeCase : h < J ∨ j+k ≤ J+x+q) :
    h < J ∧ y ≤ min k (x+q) + (h-j) := by
  omega

theorem no_extra (k q j h J x : Nat)
    (extra : J ≤ h) (col : j < J) (edgeCase : j+k ≤ J+x+q) :
    k ≤ min k (x+q) + (h-j) := by omega

theorem raise_cost (k q x : Nat) (hx : x ≤ k) :
    x ≤ min k (x+q) ∧ min k (x+q) ≤ x+q := by omega

theorem increment (out inp bound : Rat)
    (ho : 0 ≤ out ∧ out ≤ bound) (hi : 0 ≤ inp ∧ inp ≤ bound) :
    -bound ≤ out-inp ∧ out-inp ≤ bound := by grind

theorem restore (a b meet left right : Rat)
    (p : -left ≤ a-meet ∧ a-meet ≤ left)
    (q : -right ≤ b-meet ∧ b-meet ≤ right) :
    -(left+right) ≤ a-b ∧ a-b ≤ left+right := by grind

theorem loss (orig rounded price alpha gridErr normalized : Rat)
    (ha : orig-rounded ≤ price*(alpha+gridErr))
    (hb : rounded ≤ price*normalized) :
    orig ≤ price*(alpha+gridErr+normalized) := by grind

theorem quotient (whole cut target pole : Rat)
    (h : whole-cut ≤ target+pole) : whole ≤ cut+target+pole := by grind

theorem assemble (whole inp out sepIn sepOut tax width corr : Rat)
    (cut : whole-inp ≤ tax) (shift : sepIn-sepOut ≤ width)
    (gain : inp-out = sepIn-sepOut+corr) :
    whole-out ≤ tax+width+corr := by grind

theorem real_slack (x y a b e k d J i j s : Nat)
    (hi : a ≤ x+e) (lo : y ≤ b+e) (hk : d ≤ k+e)
    (ramp : x+j ≤ y+i+s) (last : i+k ≤ J+x+s)
    (lower : x ≤ a+e) :
    a+j ≤ b+i+(s+2*e) ∧ i+d ≤ J+a+(s+2*e) := by omega

end Losses

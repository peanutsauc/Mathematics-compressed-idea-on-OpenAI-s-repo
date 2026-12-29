import Std

/-! Right endpoint sums on a mesh of arbitrary size.
    All mesh coordinates and lengths are rational. -/
set_option warningAsError true
namespace Area

def width (d : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => width d n + d

def integral (d : Rat) (z : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => integral d z n + d*z (n+1)

def weighted (W d : Rat) (z : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => weighted W d z n + (W-width d (n+1))*(z (n+1)-z n)

theorem parts (W d : Rat) (z : Nat → Rat) (hz : z 0 = 0) (n : Nat) :
    weighted W d z n =
      (W-width d n)*z n + integral d z n - d*z n := by
  induction n with
  | zero => rw [weighted, integral, hz]; grind
  | succ n ih =>
    rw [weighted, integral, ih, width]
    grind

theorem telescoping (d : Rat) (z : Nat → Rat) (n : Nat) :
    integral d (fun j => z j - z (j-1)) n = d*(z n-z 0) := by
  induction n with
  | zero => rw [integral]; grind
  | succ n ih =>
    rw [integral, ih, Nat.add_sub_cancel]
    grind

theorem monotone (d : Rat) (hd : 0 ≤ d) (f g : Nat → Rat) (n : Nat)
    (h : ∀ i, 1 ≤ i → i ≤ n → f i ≤ g i) :
    integral d f n ≤ integral d g n := by
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih =>
    have a := ih (fun i hi hn => h i hi (by omega))
    have b := Rat.mul_le_mul_of_nonneg_left (h (n+1) (by omega) (by omega)) hd
    rw [integral, integral]
    grind

theorem lost_shift (w s u l e₁ e₂ shift recovered : Rat)
    (h : (w-s-u)*l-e₁ ≤ shift)
    (v : u*l-e₂ ≤ recovered) :
    (w-s)*l-(e₁+e₂) ≤ shift+recovered := by grind

theorem end_correction (w r m c a d e : Rat)
    (h : (w-r)*m+a-d*m ≤ w*m-c+e) :
    a ≤ m*r-c+d*m+e := by grind

theorem discrepancy (a b joined target mesh err : Rat)
    (x : target-err ≤ a) (y : target-err ≤ b)
    (z : joined ≤ target+mesh) :
    2*joined-a-b ≤ 2*mesh+2*err := by grind

theorem initial_segment (a b x y globalGap : Rat)
    (left : a-b ≤ x) (right : b-a ≤ y)
    (l : x ≤ globalGap) (r : y ≤ globalGap) :
    -globalGap ≤ a-b ∧ a-b ≤ globalGap := by grind

theorem repeated_leak (e len count W delta : Rat)
    (pos : 0 < len) (hn : W = count*len) (hd : count*e ≤ delta) :
    W*e ≤ len*delta := by
  have h := Rat.mul_le_mul_of_nonneg_left hd (Rat.le_of_lt pos)
  rw [hn]
  grind

theorem image_bound (w s u r k g base : Rat)
    (kernel : base+(w-s-u)*r ≤ k)
    (line : g = base+(w-s)*r) : g-k ≤ u*r := by grind

end Area

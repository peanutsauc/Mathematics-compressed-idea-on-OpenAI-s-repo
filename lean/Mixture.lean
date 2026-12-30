import Std

/-! Slicing and joint tails. Finite rational laws, with actual sums. -/
set_option warningAsError true
namespace Mixture

structure Cell where
  w : Rat
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  weight : 0 ≤ w
  valid : b+c ≤ a+d

def mass (z : Cell) := z.a-z.b-z.c+z.d

def mean (xs : List Cell) (f : Cell → Rat) :=
  (xs.map fun z => z.w * f z).sum

theorem mass_nonneg (z : Cell) : 0 ≤ mass z := by
  have h := z.valid
  unfold mass
  grind

theorem rectangle (xs : List Cell) :
    mean xs mass = mean xs Cell.a - mean xs Cell.b -
      mean xs Cell.c + mean xs Cell.d := by
  induction xs with
  | nil => simp [mean]; grind
  | cons x xs ih =>
    simp only [mean, List.map_cons, List.sum_cons] at *
    unfold mass at *
    grind

theorem positive (xs : List Cell) : 0 ≤ mean xs mass := by
  induction xs with
  | nil => simp [mean]; exact Rat.le_refl
  | cons x xs ih =>
    have u := Rat.mul_nonneg x.weight (mass_nonneg x)
    simp only [mean, List.map_cons, List.sum_cons] at *
    grind

theorem clipped (x y e : Rat) (hy : 0 ≤ y)
    (left : y-e ≤ x) (right : x ≤ y+e) :
    y-e ≤ max x 0 ∧ max x 0 ≤ y+e := by
  change (y-e ≤ if x ≤ 0 then 0 else x) ∧ (if x ≤ 0 then 0 else x) ≤ y+e
  split <;> grind

theorem slice (length c pi u gain : Rat)
    (mass : c*length = pi) (value : gain = length*u) :
    c*gain = pi*u := by grind

theorem volume (v f pi c length : Rat) (norm : v*f = 1)
    (h : c*length = pi) : (v*f)*pi = c*length := by grind

theorem modular (top x y both total : Rat)
    (join : x+y = total+both) (inc : total ≤ top) :
    0 ≤ top-x-y+both := by grind

theorem shift (p q u z lo : Rat) :
    (p-lo)-(q-lo)-(u-lo)+(z-lo) = p-q-u+z := by grind

theorem band (xs : List (Rat × Rat)) (lo hi : Rat)
    (each : ∀ z ∈ xs, 0 ≤ z.1 ∧ lo ≤ z.2 ∧ z.2 ≤ hi) :
    (xs.map Prod.fst).sum*lo ≤ (xs.map fun z => z.1*z.2).sum ∧
    (xs.map fun z => z.1*z.2).sum ≤ (xs.map Prod.fst).sum*hi := by
  induction xs with
  | nil => simp; exact Rat.le_refl
  | cons z xs ih =>
    have h := each z (by simp)
    have g := ih (fun a ha => each a (List.mem_cons_of_mem z ha))
    have s := Rat.mul_le_mul_of_nonneg_left h.2.1 h.1
    have t := Rat.mul_le_mul_of_nonneg_left h.2.2 h.1
    simp only [List.map_cons, List.sum_cons]
    grind

theorem convex (xs : List (Rat × Rat)) (lo hi : Rat)
    (prob : (xs.map Prod.fst).sum = 1)
    (each : ∀ z ∈ xs, 0 ≤ z.1 ∧ lo ≤ z.2 ∧ z.2 ≤ hi) :
    lo ≤ (xs.map fun z => z.1*z.2).sum ∧
    (xs.map fun z => z.1*z.2).sum ≤ hi := by
  have h := band xs lo hi each
  rw [prob, Rat.one_mul, Rat.one_mul] at h
  exact h

end Mixture

import Std

/-! Binomial jets and repeated forward differences over the rationals.
    The rings used in the chapter are handled separately in the text. -/
set_option warningAsError true
namespace Differences

def bin : Nat → Nat → Rat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => bin n j + bin n (j+1)

theorem first (n : Nat) : bin n 0 = 1 := by cases n <;> rfl

theorem above (n j : Nat) (h : n < j) : bin n j = 0 := by
  induction n generalizing j with
  | zero => cases j with
    | zero => omega
    | succ j => rfl
  | succ n ih =>
    cases j with
    | zero => omega
    | succ j =>
      rw [bin, ih j (by omega), ih (j+1) (by omega)]
      grind

theorem diag (n : Nat) : bin n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [bin, ih, above n (n+1) (by omega), Rat.add_zero]

def delta (f : Nat → Rat) (i : Nat) := f (i+1) - f i

def forward : Nat → (Nat → Rat) → Rat
  | 0, f => f 0
  | h+1, f => forward h (delta f)

theorem linear (h : Nat) (f g : Nat → Rat) (x y : Rat) :
    forward h (fun i => x*f i + y*g i) = x*forward h f + y*forward h g := by
  induction h generalizing f g with
  | zero => rfl
  | succ h ih =>
    have step : delta (fun i => x*f i + y*g i) =
        fun i => x*delta f i + y*delta g i := by
      funext i
      unfold delta
      grind
    rw [forward, step, ih, forward, forward]

theorem scale (h : Nat) (f : Nat → Rat) (x : Rat) :
    forward h (fun i => x*f i) = x*forward h f := by
  simpa [Rat.add_zero] using linear h f f x 0

def jet (a : Rat) (j i : Nat) := bin i j * a^i

theorem lower (a : Rat) (j : Nat) :
    delta (jet a (j+1)) =
      fun i => a*jet a j i + (a-1)*jet a (j+1) i := by
  funext i
  unfold delta jet
  rw [bin, Rat.pow_succ]
  grind

theorem ground (a : Rat) :
    delta (jet a 0) = fun i => (a-1)*jet a 0 i := by
  funext i
  simp only [delta, jet, first, Rat.pow_succ]
  grind

theorem transform (a : Rat) (h j : Nat) :
    forward h (jet a j) = bin h j * a^j * (a-1)^(h-j) := by
  induction h generalizing j with
  | zero =>
    cases j with
    | zero => simp [forward, jet, bin]
    | succ j => simp [forward, jet, bin]
  | succ h ih =>
    cases j with
    | zero =>
      rw [forward, ground, scale, ih]
      simp only [first, Nat.sub_zero, Rat.pow_succ]
      grind
    | succ j =>
      rw [forward, lower, linear, ih, ih, bin, Nat.succ_sub_succ_eq_sub]
      by_cases e : j < h
      · have w : h-j = (h-(j+1))+1 := by omega
        rw [w, Rat.pow_succ, Rat.pow_succ]
        grind
      · rw [above h (j+1) (by omega), Rat.pow_succ]
        grind

theorem ones (h : Nat) : (1 : Rat)^h = 1 := by
  induction h with
  | zero => rfl
  | succ h ih => rw [Rat.pow_succ, ih, Rat.one_mul]

theorem inverse (h j : Nat) :
    forward h (jet 1 j) = if h = j then 1 else 0 := by
  rw [transform]
  split
  · subst j
    simp [diag, ones]
  · by_cases e : h < j
    · simp [above h j e]
    · have w : h-j = (h-j-1)+1 := by omega
      rw [w, Rat.pow_succ]
      grind

theorem at_zero (f : Nat → Rat) (h : Nat) (p : ∀ i ≤ h, f i = 0) :
    forward h f = 0 := by
  induction h generalizing f with
  | zero => exact p 0 (by omega)
  | succ h ih =>
    rw [forward]
    apply ih
    intro i hi
    unfold delta
    rw [p (i+1) (by omega), p i (by omega)]
    grind

end Differences

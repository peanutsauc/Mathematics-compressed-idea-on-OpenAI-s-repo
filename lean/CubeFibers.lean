import Std

/-! Count words in a box with a predecessor. After reflecting negative axes,
each axis carries its number of letters and a nonnegative step. -/
set_option warningAsError true
namespace Curve.CubeFibers

abbrev Axis := Nat × Nat

def all : List Axis → Nat
  | [] => 1
  | (w,_) :: rest => w * all rest

def overlap : List Axis → Nat
  | [] => 1
  | (w,s) :: rest => (w-s) * overlap rest

/-- Count by visiting every coordinate value, carrying the predicate on
the prefix into the next recursive call. -/
def scan (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => scan f n + f n

def starts : List Axis → Nat
  | [] => 0
  | (w,s) :: rest =>
    scan (fun i => if i < s then all rest else starts rest) w

theorem overlap_le (xs : List Axis) : overlap xs ≤ all xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons a xs ih =>
    obtain ⟨w,s⟩ := a
    exact Nat.mul_le_mul (Nat.sub_le w s) ih

private theorem scanSplit (s a b w : Nat) :
    scan (fun i => if i < s then a else b) w =
    min w s * a + (w-s) * b := by
  induction w with
  | zero => simp [scan]
  | succ w ih =>
    rw [scan, ih]
    split
    · rename_i h
      rw [Nat.min_eq_left h, Nat.min_eq_left (Nat.le_of_lt h),
          Nat.sub_eq_zero_of_le h, Nat.sub_eq_zero_of_le (Nat.le_of_lt h),
          Nat.succ_mul]
      omega
    · rename_i h
      have hs : s ≤ w := by omega
      rw [Nat.min_eq_right hs, Nat.min_eq_right (show s ≤ w+1 by omega),
          show w+1-s = (w-s)+1 by omega, Nat.succ_mul]
      omega

theorem partition (xs : List Axis) : starts xs + overlap xs = all xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    obtain ⟨w,s⟩ := a
    rw [starts, scanSplit, overlap, all, Nat.add_assoc, ← Nat.mul_add, ih,
        ← Nat.add_mul, show min w s + (w-s) = w by omega]

theorem closedForm (xs : List Axis) : starts xs = all xs - overlap xs := by
  have h := partition xs
  omega

/-- A positive shift cannot end at another starting word. -/
theorem noSecondStart {I : Type} (x y step : I → Nat) (k : Nat)
    (same : ∀ i, y i = x i + (k+1)*step i)
    (first : ∃ i, y i < step i) : False := by
  obtain ⟨i,hi⟩ := first
  have h := same i
  rw [Nat.succ_mul] at h
  omega

/-- At fixed other widths, the overlap switches on at one plus the step. -/
theorem threshold (xs : List Axis) (w s : Nat) (nonempty : 0 < overlap xs) :
    starts ((w,s)::xs) < all ((w,s)::xs) ↔ s < w := by
  have h := partition ((w,s)::xs)
  rw [overlap] at h
  constructor
  · intro lt
    by_cases t : s < w
    · exact t
    rw [Nat.sub_eq_zero_of_le (show w ≤ s by omega), Nat.zero_mul] at h
    omega
  · intro lt
    have p := Nat.mul_pos (Nat.sub_pos_of_lt lt) nonempty
    omega

example : starts [(2,3),(2,2)] = 4 := by decide
example : starts [(5,3),(5,2)] = 19 := by decide

/-- A chain of L points contributes L-j possible starts for j moves,
with subtraction truncated at zero. -/
def moves (lengths : List Nat) (j : Nat) : Nat :=
  (lengths.map (fun L => L - j)).sum

def atLeast (lengths : List Nat) (k : Nat) : Nat :=
  (lengths.filter (fun L => decide (k ≤ L))).length

/-- First finite difference, including the empty list and short chains. -/
theorem tailCount (lengths : List Nat) (j : Nat) :
    moves lengths j = moves lengths (j+1) + atLeast lengths (j+1) := by
  induction lengths with
  | nil => rfl
  | cons L rest ih =>
    by_cases h : j+1 ≤ L
    · simp [moves, atLeast, h] at ih ⊢
      omega
    · simp [moves, atLeast, h] at ih ⊢
      omega

private theorem splitTail (lengths : List Nat) (k : Nat) :
    atLeast lengths k = lengths.count k + atLeast lengths (k+1) := by
  induction lengths with
  | nil => rfl
  | cons L rest ih =>
    by_cases h : L = k
    · subst L
      simp [atLeast] at ih ⊢
      omega
    · by_cases t : k ≤ L
      · have u : k + 1 ≤ L := by omega
        simp [atLeast, h, t, u] at ih ⊢
        omega
      · have u : ¬ k + 1 ≤ L := by omega
        simp [atLeast, h, t, u] at ih ⊢
        exact ih

/-- Recover the full distribution from move counts. The additive form
avoids the truncated subtraction in a naïve second difference on Nat. -/
theorem histogram (lengths : List Nat) (j : Nat) :
    moves lengths j + moves lengths (j+2) =
      lengths.count (j+1) + 2 * moves lengths (j+1) := by
  have h := tailCount lengths j
  have u := tailCount lengths (j+1)
  have v := splitTail lengths (j+1)
  rw [show j+1+1 = j+2 by omega] at u v
  omega

example : moves [1,2,2,3] 1 = 4 := by decide

end Curve.CubeFibers

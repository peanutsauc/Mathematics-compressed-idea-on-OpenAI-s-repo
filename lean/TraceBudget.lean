import Std

/-! Integer arithmetic behind the strict allocation and the two energy bounds.
Natural-valued scores here are scaled finite observations. -/
set_option warningAsError true
namespace Curve.TraceBudget

/-- A grid point strictly above the lower price and strictly below the cap.
All inputs have already been put in the same units. -/
theorem grid (base width cap : Nat) :
    (∃ digits : Nat, base < digits ∧ width + 2 * digits < cap) ↔
      width + 2 * base + 3 ≤ cap := by
  constructor
  · rintro ⟨digits, a, b⟩
    omega
  · intro h
    exact ⟨base+1, by omega, by omega⟩

/-- Clearing denominators in σ(1/(N-γ/σ) - 1/N). -/
theorem gapNumerator (s n g : Int) :
    s*s*n - s*(n*s-g) = s*g := by grind

/-- A comparison on the two endpoints of a transport path. -/
theorem bridge (near₀ near₁ far₀ far₁ lower upper left right : Int)
    (gap : lower ≤ near₀ - near₁)
    (l : near₀ - far₀ ≤ left) (r : far₁ - near₁ ≤ right)
    (transport : far₀ - far₁ ≤ upper) :
    lower ≤ left + upper + right := by omega

private theorem sumAppend (x y : List Int) : (x ++ y).sum = x.sum + y.sum := by
  induction x with
  | nil => simp
  | cons a xs ih => simp [ih, Int.add_assoc]

/-- Each step can have a different bound. -/
theorem pathBound (a : Nat → Int) (b : Nat → Int)
    (h : ∀ i, a i - a (i+1) ≤ b i) (n : Nat) :
    a 0 - a n ≤ ((List.range n).map b).sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, sumAppend]
    have hn := h n
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    omega

/-- The threshold integral of a chain of scores reduces to a dot product.
Weights are heights on an integer grid and marginals can be signed. -/
def layer (j : Nat) (z : Nat × Int) : Int := if j < z.1 then z.2 else 0

theorem single (z : Nat × Int) (n : Nat) :
    ((List.range n).map (fun j => layer j z)).sum = (min n z.1 : Nat) * z.2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, sumAppend, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Int.add_zero, layer]
    split
    · rename_i h
      rw [Nat.min_eq_left h, Nat.min_eq_left (Nat.le_of_lt h)]
      simp [Int.add_mul]
    · rename_i h
      have a : z.1 ≤ n := by omega
      rw [Nat.min_eq_right a, Nat.min_eq_right (show z.1 ≤ n+1 by omega), Int.add_zero]

end Curve.TraceBudget

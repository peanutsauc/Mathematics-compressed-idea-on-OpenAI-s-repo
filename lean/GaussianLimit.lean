import Std

/-! Finite operations underneath the balanced refinement in Chapter 48.
    No probability limit or analytic entropy theorem is assumed in Lean. -/
set_option warningAsError true
namespace GaussianLimit

variable {α : Type}

-- Feed the discarded second values into rows of prescribed capacities.
def rows : List Nat → List α → List (List α)
  | [], _ => []
  | n :: ns, xs => xs.take n :: rows ns (xs.drop n)

theorem row_sizes (ns : List Nat) (xs : List α) (size : ns.sum = xs.length) :
    (rows ns xs).map List.length = ns := by
  induction ns generalizing xs with
  | nil => rfl
  | cons n ns ih =>
    rw [List.sum_cons] at size
    have h : ns.sum = (xs.drop n).length := by rw [List.length_drop]; omega
    rw [rows, List.map_cons, ih _ h, List.length_take, Nat.min_eq_left (by omega)]

theorem keep_columns (ns : List Nat) (xs : List α) (size : ns.sum = xs.length) :
    (rows ns xs).flatten = xs := by
  induction ns generalizing xs with
  | nil =>
    have h : xs = [] := List.eq_nil_of_length_eq_zero size.symm
    simp [h, rows]
  | cons n ns ih =>
    rw [List.sum_cons] at size
    have h : ns.sum = (xs.drop n).length := by rw [List.length_drop]; omega
    rw [rows, List.flatten_cons, ih _ h, List.take_append_drop]

theorem cells (counts : List Nat) (labels : List α)
    (h : counts.sum = labels.length) :
    ∃ table : List (List α), table.map List.length = counts ∧
      table.flatten = labels :=
  ⟨rows counts labels, row_sizes _ _ h, keep_columns _ _ h⟩

theorem rounding (atom block : Nat) (pos : 0 < block) :
    atom / block * block ≤ atom ∧ atom < atom / block * block + block := by
  have h := Nat.mod_add_div atom block
  have b := Nat.mod_lt atom pos
  rw [Nat.mul_comm (atom / block)]
  omega

theorem loss_bound (atoms : List Nat) (block : Nat) (pos : 0 < block) :
    (atoms.map (fun a => a % block)).sum ≤ atoms.length * (block - 1) := by
  induction atoms with
  | nil => simp
  | cons a xs ih =>
    have h := Nat.mod_lt a pos
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem tail_cell (both down right diagonal p : Rat)
    (h : both = p + (down-diagonal) + right) :
    both-down-right+diagonal = p := by grind

theorem common_refinement (d a b e₁ e₂ : Rat)
    (tri : d ≤ a+b) (l : a ≤ e₁) (r : b ≤ e₂) :
    d ≤ e₁+e₂ := by grind

theorem gate_table (size hit : Nat) (h : hit ≤ size) :
    size - hit + hit = size ∧ hit + (size - hit) = size := by omega

theorem clip_twice (d a b c x y : Rat) (p : d ≤ a+b+c)
    (middle : b = 0) (left : a ≤ x) (right : c ≤ y) :
    d ≤ x+y := by grind

example : rows [2, 0, 3] [1, 2, 2, 0, 1] = [[1, 2], [], [2, 0, 1]] := by decide

end GaussianLimit

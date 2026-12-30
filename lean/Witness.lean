import Std

/-! Elementary bounds and a repetition theorem for arbitrary binary trees.
    The category and the arithmetic selection theorem are separate inputs. -/
set_option warningAsError true
namespace Witness

theorem penalties (x y cap : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : x+y ≤ cap) : x ≤ cap ∧ y ≤ cap := by grind

theorem lift_interval (L cost contracted : Rat)
    (h : contracted ≤ 2*L) (e : cost ≤ contracted+L) :
    cost ≤ 3*L := by grind

theorem two_injections (x y a b : Rat) (p : x ≤ a) (q : y ≤ b)
    (sum : x+y = a+b) : x = a ∧ y = b := by grind

theorem cover_count (rows entries cap : Nat)
    (h : entries ≤ cap) : rows * entries ≤ rows * cap :=
  Nat.mul_le_mul_left _ h

inductive Tree where
  | leaf
  | fork (l r : Tree)

def Tree.size : Tree → Nat
  | .leaf => 1
  | .fork l r => l.size + r.size

def Tree.depth : Tree → Nat
  | .leaf => 0
  | .fork l r => max l.depth r.depth + 1

-- Unit error per node, expressed in the units of a single descendant.
-- Total unnormalized error is at most leaf count times depth.
def Tree.loss : Tree → Nat
  | .leaf => 0
  | .fork l r => l.loss + r.loss + (l.size + r.size)

theorem size_pos (t : Tree) : 0 < t.size := by
  induction t with
  | leaf => decide
  | fork l r h k => rw [Tree.size]; omega

theorem loss_le (t : Tree) : t.loss ≤ t.size*t.depth := by
  induction t with
  | leaf => decide
  | fork l r lh rh =>
    have a := Nat.mul_le_mul_left l.size (Nat.le_max_left l.depth r.depth)
    have b := Nat.mul_le_mul_left r.size (Nat.le_max_right l.depth r.depth)
    rw [Tree.loss, Tree.size, Tree.depth, Nat.mul_add, Nat.add_mul, Nat.mul_one]
    omega

-- Charges are totals on subtrees. The admissible rounding cost at a
-- fork is its number of leaves, so a per-leaf average costs at most one.
def valid (base : Int) (charge : Tree → Int) : Tree → Prop
  | .leaf => charge .leaf = base
  | .fork l r =>
    valid base charge l ∧ valid base charge r ∧
    charge (.fork l r) ≤ charge l + charge r + ↑(l.size+r.size)

theorem total (b : Int) (c : Tree → Int) (t : Tree) (h : valid b c t) :
    c t ≤ ↑t.size*b + ↑t.loss := by
  induction t with
  | leaf => simp [valid, Tree.size, Tree.loss] at *; exact Int.le_of_eq h
  | fork l r lh rh =>
    rw [valid] at h
    have hl := lh h.1
    have hr := rh h.2.1
    rw [Tree.size, Tree.loss, Int.natCast_add, Int.add_mul]
    omega

theorem depth_bound (b : Int) (c : Tree → Int) (t : Tree) (h : valid b c t) :
    c t ≤ ↑t.size*b + ↑(t.size*t.depth) := by
  have a := total b c t h
  have u := loss_le t
  omega

theorem unit_cancel (v L gain x : Rat) (hv : 0 < v)
    (h : v*gain ≤ v*(L*x)) : gain ≤ L*x := by
  exact Rat.le_of_mul_le_mul_left h hv

theorem mean_limit (L u d : Rat) (pos : 0 < L)
    (id : L*u = 1000*d) (cap : d ≤ 3*L) : u ≤ 3000 := by
  apply Rat.le_of_mul_le_mul_left _ pos
  grind

end Witness

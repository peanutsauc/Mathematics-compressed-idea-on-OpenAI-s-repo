import Std

/-! Simultaneous interpolation and the balanced reading argument.
Only interpolation weights and the scalar estimates use rational numbers. -/
set_option warningAsError true
namespace Readings

inductive Tree (I : Type) where
  | leaf (i : I)
  | node (w : Rat) (l r : Tree I)

variable {I A B C : Type}

def fold (blend : Rat → A → A → A) (f : I → A) : Tree I → A
  | .leaf i => f i
  | .node w l r => blend w (fold blend f l) (fold blend f r)

def Valid : Tree I → Prop
  | .leaf _ => True
  | .node w l r => 0 ≤ w ∧ w ≤ 1 ∧ Valid l ∧ Valid r

-- Only the graph of the operation must be closed under interpolation.
theorem common_tree
    (u : Rat → A → A → A) (v : Rat → B → B → B)
    (z : Rat → C → C → C) (combine : A → B → C)
    (law : ∀ w a b c d, 0 ≤ w → w ≤ 1 → z w (combine a b) (combine c d) =
      combine (u w a c) (v w b d))
    (f : I → A) (g : I → B) (T : Tree I) (ok : Valid T) :
    fold z (fun i => combine (f i) (g i)) T =
      combine (fold u f T) (fold v g T) := by
  induction T with
  | leaf i => rfl
  | node w l r ihl ihr =>
    obtain ⟨lo,hi,hl,hr⟩ := ok
    rw [fold, fold, fold, ihl hl, ihr hr, law _ _ _ _ _ lo hi]

def mix (w a b : Rat) : Rat := (1-w)*a + w*b

theorem monotone (f g : I → Rat) (h : ∀ i, f i ≤ g i)
    (T : Tree I) (ok : Valid T) : fold mix f T ≤ fold mix g T := by
  induction T with
  | leaf i => exact h i
  | node w l r ihl ihr =>
    obtain ⟨lo,hi,hl,hr⟩ := ok
    have a := Rat.mul_le_mul_of_nonneg_left (ihl hl) (show 0 ≤ 1-w by grind)
    have b := Rat.mul_le_mul_of_nonneg_left (ihr hr) lo
    rw [fold, fold, mix, mix]
    grind

theorem complement (f : I → Rat) (T : Tree I) :
    fold mix (fun i => 1-f i) T = 1-fold mix f T := by
  induction T with
  | leaf i => rfl
  | node w l r ihl ihr =>
    rw [fold, fold, ihl, ihr]
    unfold mix
    grind

theorem good_weight (f : I → Rat) (T : Tree I) (bad : Rat)
    (markov : 21*bad ≤ 2)
    (approx : 210*(fold mix f T - bad) < 1) :
    10*fold mix (fun i => 1-f i) T > 9 := by
  rw [complement]
  grind

-- I is the indicator of a nonzero disagreement vector.
-- This is a one-coordinate proof, valid simultaneously at every coordinate.
def toggle (i : Bool) (p : Bool × Bool) := (p.1 ^^ i, p.2)
def change (g : Bool) (p : Bool × Bool) := (p.1, p.2 ^^ (p.1 && g))

theorem restore_bit (h x i g : Bool) :
    change g (toggle i (change g (toggle i (h,x)))) =
      (h, x ^^ (i && g)) := by
  cases h <;> cases x <;> cases i <;> cases g <;> decide

-- The lists contain the row labels and column labels of the missing units.
theorem repair (rows : List A) (cols : List B) (size : rows.length = cols.length) :
    (rows.zip cols).map Prod.fst = rows ∧
    (rows.zip cols).map Prod.snd = cols := by
  induction rows generalizing cols with
  | nil =>
    cases cols with
    | nil => exact ⟨rfl,rfl⟩
    | cons => simp at size
  | cons a rows ih =>
    cases cols with
    | nil => simp at size
    | cons b cols =>
      have h := ih cols (Nat.succ.inj size)
      exact ⟨congrArg (List.cons a) h.1, congrArg (List.cons b) h.2⟩

theorem moved_mass (total kept deficit : Nat)
    (balance : kept+deficit=total)
    (changed : Nat) (budget : changed ≤ total-kept) :
    changed ≤ deficit := by omega

end Readings

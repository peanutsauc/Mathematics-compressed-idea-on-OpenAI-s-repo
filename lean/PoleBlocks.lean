import Std

/-! Pole counts at zero after pairing unitary blocks.
A block stores a type label and length minus one. -/
set_option warningAsError true
namespace Curve.PoleBlocks

abbrev Block := Nat × Nat

def atom (x y : Block) : Nat :=
  if x.1 = y.1 ∧ x.2 ≤ y.2 ∧ y.2 ≤ x.2 then 1 else 0

theorem delta (x y : Block) : atom x y = if x = y then 1 else 0 := by
  rw [atom]
  split
  · rename_i h
    rw [if_pos (Prod.ext h.1 (Nat.le_antisymm h.2.1 h.2.2))]
  · rename_i h
    rw [if_neg (fun e => h (by rw [e]; simp))]

def read (x : Block) : List Block → Nat
  | [] => 0
  | y :: ys => atom x y + read x ys

def pole (xs ys : List Block) : Nat :=
  match xs with
  | [] => 0
  | x :: zs => read x ys + pole zs ys

theorem atomSymm (x y : Block) : atom x y = atom y x := by
  rw [delta, delta]
  simp only [eq_comm (a := x) (b := y)]

theorem insert (x : Block) (xs ys : List Block) :
    pole xs (x::ys) = read x xs + pole xs ys := by
  induction xs with
  | nil => rfl
  | cons z zs ih =>
    simp only [pole, read, ih, atomSymm z x]
    omega

theorem symmetry (xs ys : List Block) : pole xs ys = pole ys xs := by
  induction xs with
  | nil =>
    induction ys with
    | nil => rfl
    | cons z zs ih => simpa [pole, read] using ih
  | cons z zs ih => rw [insert, pole, ih]

theorem selfAdd (x : Block) (xs : List Block) :
    pole (x::xs) (x::xs) = pole xs xs + 2 * read x xs + 1 := by
  rw [pole, insert, read, delta, if_pos rfl]
  omega

theorem lengthBound (xs : List Block) : xs.length ≤ pole xs xs := by
  induction xs with
  | nil => simp [pole]
  | cons x xs ih => rw [List.length_cons, selfAdd]; omega

theorem simple (xs : List Block) (h : pole xs xs = 1) : xs.length = 1 := by
  have := lengthBound xs
  cases xs with
  | nil => simp [pole] at h
  | cons x xs => simp only [List.length_cons] at *; omega

theorem collision (a : Nat) :
    pole [(a,1)] [(a,0)] = 0 ∧ pole [(a,0),(a,0)] [(a,0)] = 2 ∧
    pole [(a,1)] [(a,1)] = 1 := by simp [pole, read, delta]

end Curve.PoleBlocks

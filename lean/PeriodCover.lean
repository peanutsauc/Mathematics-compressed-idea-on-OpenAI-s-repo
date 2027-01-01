import TransferLoss

/-! Finite signed band integrals. Restriction does not preserve a
    signed upper bound. Charge the negative entries before covering. -/
set_option warningAsError true
namespace Gln.PeriodCover

def mass : List Int → Int
  | [] => 0
  | x :: xs => x + mass xs

def charge : List Int → Int
  | [] => 0
  | x :: xs => max (-x) 0 + charge xs

def positive : List Int → Int
  | [] => 0
  | x :: xs => max x 0 + positive xs

theorem splitMass (xs : List Int) : positive xs = mass xs + charge xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [positive, mass, charge, ih]; omega

theorem append (xs ys : List Int) : positive (xs ++ ys) = positive xs + positive ys := by
  induction xs with
  | nil => simp [positive]
  | cons x xs ih => simp only [List.cons_append, positive, ih]; omega

theorem nonneg (xs : List Int) : 0 ≤ charge xs := by
  induction xs with
  | nil => exact Int.le_refl _
  | cons x xs ih => rw [charge]; omega

theorem restrict (xs ys : List Int) (sub : xs.Sublist ys) :
    positive xs ≤ positive ys := by
  induction sub with
  | slnil => exact Int.le_refl _
  | cons a _ ih => rw [positive]; omega
  | cons₂ a _ ih => rw [positive, positive]; omega

theorem cover (xs left right : List Int) (sub : xs.Sublist (left ++ right))
    (d fee : Int) (a : mass left ≤ d) (b : mass right ≤ d)
    (c : charge left ≤ fee) (e : charge right ≤ fee) :
    mass xs ≤ 2 * (d + fee) := by
  have h := restrict _ _ sub
  rw [append, splitMass, splitMass, splitMass] at h
  have := nonneg xs
  omega

theorem sharpTwo (d : Int) (h : 0 ≤ d) :
    mass [d,d] = 2*d ∧ mass [d] = d ∧ charge [d] = 0 := by
  simp only [mass, charge]; omega

theorem cancellation (d : Int) (h : 0 < d) :
    mass [d,-d] = 0 ∧ mass [d] > 0 ∧ charge [d,-d] = d := by
  simp only [mass, charge]; omega


open Gln.Incidence
open Gln.TransferLoss

/-- Incidence form of the finite Shearer argument. Each coordinate has
    marginal weight w. A cell receives at least its marginal contributions. -/
theorem shearer {X I : Type} (xs : List X) (cells : List I)
    (w : X → Nat) (mult : I → X → Nat) (cost : I → Nat) (r : Nat)
    (covering : ∀ x ∈ xs, r ≤ total cells (fun i => mult i x))
    (localBound : ∀ i ∈ cells, total xs (fun x => mult i x * w x) ≤ cost i) :
    r * total xs w ≤ total cells cost := by
  have h := mono xs (fun x => w x * r)
    (fun x => total cells (fun i => mult i x * w x)) (by
      intro x m
      dsimp only
      rw [mul cells (fun i => mult i x), Nat.mul_comm (w x)]
      exact Nat.mul_le_mul_right _ (covering x m))
  rw [mul, Nat.mul_comm, commute] at h
  exact Nat.le_trans h (mono cells _ _ localBound)

end Gln.PeriodCover

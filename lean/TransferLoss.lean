import IncidenceProbes

/-! A counting version of two nested exceptional sets and a finite
    uniform-shell argument. No analytic input is assumed implicitly. -/
set_option warningAsError true
namespace Gln.TransferLoss
open Gln.Incidence
open Classical

variable {I X Y : Type}

noncomputable def count (xs : List X) (P : X → Prop) : Nat :=
  total xs (fun x => if P x then 1 else 0)

theorem mono (xs : List X) (f g : X → Nat) (h : ∀ x ∈ xs, f x ≤ g x) :
    total xs f ≤ total xs g := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    exact Nat.add_le_add (h x List.mem_cons_self) (ih fun y m => h y (List.mem_cons_of_mem _ m))

theorem markov (xs : List X) (f : X → Nat) (t : Nat) :
    count xs (fun x => t ≤ f x) * t ≤ total xs f := by
  unfold count
  rw [← mul]
  apply mono
  intro x _
  split
  · rw [Nat.one_mul]; assumption
  · simp

theorem twice (xs : List X) (ys : List Y) (f : X → Y → Nat) (a b : Nat) :
    count ys (fun y => b ≤ count xs (fun x => a ≤ f x y)) * (b*a) ≤
      total xs (fun x => total ys (f x)) := by
  rw [commute xs ys f, ← Nat.mul_assoc]
  refine Nat.le_trans (Nat.mul_le_mul_right a (markov ys _ b)) ?_
  rw [← mul]
  exact mono ys _ _ fun y _ => markov xs (fun x => f x y) a

theorem constant (xs : List I) (c : Nat) :
    total xs (fun _ => c) = xs.length * c := by
  induction xs with
  | nil => simp [total]
  | cons i xs ih => simp only [total, ih, List.length_cons, Nat.succ_mul, Nat.add_comm c]

theorem budget (xs : List X) (ys : List Y) (idx : List I) (f : I → X → Y → Nat)
    (a b c : Nat) (cost : ∀ i ∈ idx, total xs (fun x => total ys (f i x)) ≤ c) :
    count ys (fun y => b ≤ count xs (fun x => a ≤ total idx (fun i => f i x y))) *
      (b*a) ≤ idx.length * c := by
  apply Nat.le_trans (twice xs ys (fun x y => total idx (fun i => f i x y)) a b)
  have sw (x : X) : total ys (fun y => total idx (fun i => f i x y)) =
      total idx (fun i => total ys (f i x)) :=
    (commute idx ys (fun i => f i x)).symm
  simp only [sw]
  rw [commute xs idx (fun x i => total ys (f i x)), ← constant idx c]
  exact mono idx _ _ cost

/-- The exponent may depend on the unknown nonzero residual. A separate
    uniform bound on each shell is enough. No union over exponents is used. -/
theorem shell {A : Type} (samples : List X) (mass : Nat) (zero : A)
    (cell : I → X → Prop) (observed : A → X → Option Nat)
    (heavy : ∀ i, mass < count samples (cell i))
    (visible : ∀ a, a ≠ zero → ∃ i e, ∀ x, cell i x → observed a x = some e)
    (a : A) (thin : ∀ e, count samples (fun x => observed a x = some e) ≤ mass) :
    a = zero := by
  apply Classical.byContradiction
  intro ne
  obtain ⟨i, e, h⟩ := visible a ne
  apply Nat.not_le_of_gt (heavy i)
  refine Nat.le_trans ?_ (thin e)
  unfold count
  apply mono
  intro x _
  by_cases c : cell i x
  · simp [c, h x c]
  · simp [c]

/-- Integer version of the defect loss after clearing a positive denominator.
    The term 44 is 11 times the mass bound four. -/
theorem defect (d t m : Nat) (pos : 0 < d) (blind : m ≤ d*d)
    (price : t*d ≤ 12*m + 44*(d*d)) : t ≤ 56*d := by
  apply Nat.le_of_mul_le_mul_right _ pos
  rw [Nat.mul_assoc]
  omega

end Gln.TransferLoss

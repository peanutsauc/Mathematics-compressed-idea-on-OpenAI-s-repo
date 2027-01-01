import TransferLoss

/-! Exact finite averaging for a set of binary predictions. The geometric
    construction of the list of predictions is supplied by Chapter 20. -/
set_option warningAsError true
namespace Gln.BallPatterns
open Gln.Incidence

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

def dist : List Bool → List Bool → Nat
  | x :: xs, y :: ys => dist xs ys + (if x = y then 0 else 1)
  | _, _ => 0

/-- Total savings over always paying t errors, for a single prediction. -/
def savings : Nat → Nat → Nat
  | 0, t => t
  | n+1, t => savings n t + savings n (t-1)

theorem append {A : Type} (xs ys : List A) (f : A → Nat) :
    total (xs ++ ys) f = total xs f + total ys f := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp only [List.cons_append, total, ih]; omega

theorem mapped {A B : Type} (xs : List A) (f : A → B) (g : B → Nat) :
    total (xs.map f) g = total xs (fun x => g (f x)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, total, ih]

theorem size (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [words, List.length_append, List.length_map, ih, Nat.pow_succ]; omega

theorem oneCenter (w : List Bool) (t : Nat) :
    total (words w.length) (fun x => t - dist x w) = savings w.length t := by
  induction w generalizing t with
  | nil => simp [words, total, dist, savings]
  | cons b w ih =>
    rw [List.length_cons, words, append, mapped, mapped, savings]
    have shift : (fun x => t - (dist x w + 1)) = (fun x => t-1 - dist x w) := by
      funext x; omega
    cases b <;> simp only [dist, if_true, Bool.false_eq_true, Bool.true_eq_false, if_false,
      Nat.add_zero, shift, ih] <;> omega

theorem member {A : Type} (xs : List A) (f : A → Nat) {x : A} (h : x ∈ xs) :
    f x ≤ total xs f := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    rw [total]
    rcases List.mem_cons.mp h with e | h
    · subst x; omega
    · have := ih h; omega

theorem budget (n t : Nat) (centers : List (List Bool))
    (len : ∀ w ∈ centers, w.length = n) (err : List Bool → Nat)
    (cover : ∀ x ∈ words n, ∃ w ∈ centers, dist x w ≤ err x) :
    2^n * t ≤ total (words n) err + centers.length * savings n t := by
  let gain (x w : List Bool) := t - dist x w
  have le (x) (h : x ∈ words n) : t ≤ err x + total centers (gain x) := by
    obtain ⟨w,m,b⟩ := cover x h
    have l := member centers (gain x) m
    unfold gain at l ⊢
    omega
  have h := TransferLoss.mono (words n) (fun _ => t)
    (fun x => err x + total centers (gain x)) le
  rw [TransferLoss.constant, size, add, commute] at h
  have c := TransferLoss.mono centers (fun w => total (words n) (fun x => gain x w))
    (fun _ => savings n t) (by
      intro w m
      rw [← len w m]
      exact Nat.le_of_eq (oneCenter w t))
  rw [TransferLoss.constant] at c
  exact Nat.le_trans h (Nat.add_le_add_left c _)

end Gln.BallPatterns

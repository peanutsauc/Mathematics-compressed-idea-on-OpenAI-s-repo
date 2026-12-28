import Std

/-!
Binary coefficients and two elementary descent arguments.
The period predicate says that a positive multiple killing a class is
at least its period. No Galois cohomology is postulated in this file.
-/
set_option warningAsError true

namespace Periods

def value : List Bool → Nat
  | [] => 0
  | t :: ts => (if t then 1 else 0) + 2 * value ts

theorem value_lt (u : List Bool) : value u < 2 ^ u.length := by
  induction u with
  | nil => decide
  | cons t ts ih =>
    rw [List.length_cons, Nat.pow_succ, value]
    split <;> omega

theorem recover {u v : List Bool} (hl : u.length = v.length)
    (hv : value u = value v) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons a us ih =>
    cases v with
    | nil => simp at hl
    | cons b vs =>
      simp only [List.length_cons] at hl
      rw [value, value] at hv
      have h : value us = value vs := by split at hv <;> split at hv <;> omega
      rw [ih (by omega) h]
      cases a <;> cases b <;> simp_all <;> omega

def gap (u v : List Bool) := (value u - value v) + (value v - value u)

theorem gap_bounds {u v : List Bool} (hl : u.length = v.length)
    (hne : u ≠ v) : 0 < gap u v ∧ gap u v < 2 ^ u.length := by
  have h : value u ≠ value v := fun e => hne (recover hl e)
  have hu := value_lt u
  have hv := value_lt v
  rw [← hl] at hv
  unfold gap
  omega

def LeastKill (kills : Nat → Prop) (M : Nat) : Prop :=
  ∀ d, 0 < d → kills d → M ≤ d

theorem retain {u v : List Bool} {M n : Nat} {kills : Nat → Prop}
    (hl : u.length = v.length) (hne : u ≠ v)
    (hM : LeastKill kills M) (hn : 0 < n)
    (hk : kills (gap u v * n)) : M < 2 ^ u.length * n := by
  obtain ⟨hp, hb⟩ := gap_bounds hl hne
  exact Nat.lt_of_le_of_lt (hM _ (Nat.mul_pos hp hn) hk)
    (Nat.mul_lt_mul_of_pos_right hb hn)

-- If n ≤ T were a killing multiplier, the following would fail.
theorem clear_threshold {u v : List Bool} {M n T : Nat}
    {kills : Nat → Prop} (hl : u.length = v.length) (hne : u ≠ v)
    (hM : LeastKill kills M) (hn : 0 < n)
    (hk : kills (gap u v * n)) (hT : 2 ^ u.length * T ≤ M) :
    T < n := by
  have h := retain hl hne hM hn hk
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt hT h)

-- A commutative square. Translation within each lower fibre lifts.
theorem image_criterion {S T A B : Type} (down : T → S)
    (lo : S → A) (hi : T → B) (times : B → A)
    (comm : ∀ t, lo (down t) = times (hi t))
    (onto : ∀ b, ∃ t, hi t = b)
    (adjust : ∀ t s, lo (down t) = lo s → ∃ t', down t' = s)
    (s : S) :
    (∃ t, down t = s) ↔ ∃ b, times b = lo s := by
  constructor
  · rintro ⟨t, rfl⟩
    exact ⟨hi t, (comm t).symm⟩
  · rintro ⟨b, hb⟩
    obtain ⟨t, ht⟩ := onto b
    exact adjust t s ((comm t).trans ((congrArg times ht).trans hb))

end Periods

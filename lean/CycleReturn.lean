import Std

/-! Inversion of ordinary fixed point counts, and a signed ambiguity. -/
set_option warningAsError true
namespace Gln.CycleReturn

/-- Contribution to the m-th trace from unsigned cycles of lengths 1 through k. -/
def partialTrace (c : Nat → Nat) (m : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => partialTrace c m k + (if (k+1) ∣ m then (k+1)*c (k+1) else 0)

def trace (c : Nat → Nat) (m : Nat) := partialTrace c m m

theorem diagonal (c : Nat → Nat) (n : Nat) :
    trace c (n+1) = partialTrace c (n+1) n + (n+1)*c (n+1) := by
  simp [trace, partialTrace]

theorem congrBelow {c d : Nat → Nat} {n : Nat}
    (same : ∀ i, 0 < i → i ≤ n → c i = d i) (m : Nat) :
    partialTrace c m n = partialTrace d m n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [partialTrace, partialTrace, same (k+1) (by omega) (by omega),
      ih (fun i pos hi => same i pos (by omega))]

/-- Only the first N traces are needed to recover multiplicities through N. -/
theorem recover {c d : Nat → Nat} (N : Nat)
    (same : ∀ i, 0 < i → i ≤ N → trace c i = trace d i) :
    ∀ i, 0 < i → i ≤ N → c i = d i := by
  induction N with
  | zero => intros; omega
  | succ n ih =>
    have prev := ih (fun i p h => same i p (by omega))
    intro i p h
    by_cases e : i ≤ n
    · exact prev i p e
    have top := same (n+1) (by omega) (by omega)
    rw [diagonal, diagonal, congrBelow prev] at top
    rw [show i = n+1 by omega]
    exact Nat.eq_of_mul_eq_mul_left (Nat.succ_pos _) (Nat.add_left_cancel top)

def transposition (m : Nat) : Int := if 2 ∣ m then 2 else 0

/-- One 2-cycle with return +1 and two fixed lines with signs +1,-1
    have identical power traces at every exponent. -/
theorem signedCollision (m : Nat) :
    transposition m = (1 : Int) + (-1 : Int)^m := by
  have even (k : Nat) : (-1 : Int)^(2*k) = 1 := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Nat.mul_succ, Int.pow_succ, Int.pow_succ, ih]
      decide
  by_cases h : 2 ∣ m
  · obtain ⟨k, rfl⟩ := h
    rw [even]
    unfold transposition
    rw [if_pos (show 2 ∣ 2*k from ⟨k, rfl⟩)]
    decide
  · have e : m = 2*(m/2)+1 := by omega
    unfold transposition
    rw [if_neg h, e, Int.pow_succ, even]
    decide

end Gln.CycleReturn

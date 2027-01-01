import UnitWindows

/-! Sharp erasure bound for reversible tests, plus uniqueness against
    adversarial measurement errors. Counts are on [start,start+length). -/
set_option warningAsError true
namespace Gln.UnitWindows
open Classical

noncomputable def misses (P : Nat → Prop) (i : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => misses P i n + if P (i+n) then 0 else 1

theorem join (P : Nat → Prop) (i n m : Nat) :
    misses P i (n+m) = misses P i n + misses P (i+n) m := by
  induction m with
  | zero => simp [misses]
  | succ m ih =>
    rw [← Nat.add_assoc, misses, ih, misses, Nat.add_assoc i n m, Nat.add_assoc]

theorem perfect (P : Nat → Prop) (i d : Nat) :
    misses P i d = 0 ↔ Window P d i := by
  induction d with
  | zero => exact ⟨fun _ j l r => by omega, fun _ => rfl⟩
  | succ d ih =>
    rw [misses]
    constructor
    · intro h
      have prev := ih.mp (by omega)
      intro j l r
      by_cases e : j = i+d
      · subst j
        split at h
        · assumption
        · omega
      exact prev j l (by omega)
    · intro w
      rw [ih.mpr (fun j l r => w j l (by omega)), if_pos (w _ (by omega) (by omega))]

theorem density {P : Nat → Prop} {d : Nat} (h : Reversible P d)
    (pos : 0 < d) (bad : ¬ ∀ j, P j) (i blocks : Nat) :
    blocks ≤ misses P i (blocks*d) := by
  induction blocks with
  | zero => exact Nat.zero_le _
  | succ t ih =>
    rw [Nat.succ_mul, join]
    have ne : misses P (i+t*d) d ≠ 0 :=
      fun e => bad (everywhere h pos ((perfect _ _ _).mp e))
    omega

theorem erase {P : Nat → Prop} {d : Nat} (h : Reversible P d) (pos : 0 < d)
    (i t : Nat) (budget : misses P i ((t+1)*d) ≤ t) : ∀ j, P j := by
  apply Classical.byContradiction
  intro bad
  have := density h pos bad i (t+1)
  omega

theorem unionBound (P A B : Nat → Prop) (ok : ∀ j, A j → B j → P j) (i n : Nat) :
    misses P i n ≤ misses A i n + misses B i n := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    simp only [misses]
    have := ok (i+n)
    split <;> split <;> split <;> first | omega | contradiction | grind

theorem unique {P A B : Nat → Prop} {d : Nat} (h : Reversible P d) (pos : 0 < d)
    (ok : ∀ j, A j → B j → P j) (i t : Nat)
    (one : misses A i ((2*t+1)*d) ≤ t) (two : misses B i ((2*t+1)*d) ≤ t) :
    ∀ j, P j :=
  erase h pos i (2*t) (by have := unionBound P A B ok i ((2*t+1)*d); omega)

/-- The pulse train has one failure per period at the very last position. -/
def quiet (d j : Nat) : Prop := j % d ≠ d-1

theorem periodRev {P : Nat → Prop} {d : Nat} (per : ∀ j, P (j+d) ↔ P j) :
    Reversible P d := by
  intro i
  constructor
  · intro h j l r
    by_cases e : j = i+d
    · subst j
      exact (per i).mpr (h i (by omega) (by omega))
    exact h j (by omega) (by omega)
  · intro h j l r
    by_cases e : j = i
    · subst j
      exact (per i).mp (h (i+d) (by omega) (by omega))
    exact h j (by omega) (by omega)

theorem quietPrefix (d t : Nat) (pos : 0 < d) :
    misses (quiet d) (t*d) (d-1) = 0 := by
  apply (perfect _ _ _).mpr
  intro j l r
  obtain ⟨a, e⟩ := Nat.exists_eq_add_of_le l
  subst j
  unfold quiet
  rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (by omega)]
  omega

theorem pulseCount (d t : Nat) (pos : 0 < d) :
    misses (quiet d) 0 (t*d) = t := by
  induction t with
  | zero => simp [misses]
  | succ t ih =>
    rw [Nat.succ_mul, join, ih, Nat.zero_add]
    have last : ¬ quiet d (t*d+(d-1)) := by
      unfold quiet
      rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (by omega)]
      simp
    have one : misses (quiet d) (t*d) d = 1 := by
      have eq := congrArg (misses (quiet d) (t*d)) (show d-1+1 = d by omega)
      rw [← eq, misses, quietPrefix d t pos, if_neg last]
    rw [one]

theorem sharp (d t : Nat) (pos : 0 < d) :
    Reversible (quiet d) d ∧ (¬ ∀ j, quiet d j) ∧
    misses (quiet d) 0 ((t+1)*d-1) = t := by
  refine ⟨periodRev (fun j => by simp [quiet, Nat.add_mod_right]), ?_, ?_⟩
  · intro h
    exact h (d-1) (Nat.mod_eq_of_lt (by omega))
  · rw [Nat.succ_mul, show t*d+d-1 = t*d+(d-1) by omega, join, pulseCount d t pos,
      Nat.zero_add, quietPrefix d t pos, Nat.add_zero]

end Gln.UnitWindows

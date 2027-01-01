import Std

/-! Telescoping on a deletion chain in reverse order. Values need not
    be monotone. All quantities use one fixed unit of precision. -/
set_option warningAsError true
namespace Gln.LastIncrement

def Flat (F : Nat → Int) (n : Nat) (cap : Int) : Prop :=
  ∀ i < n, F (i+1) ≤ F i + cap

theorem telescope (F : Nat → Int) (n : Nat) (cap : Int) (h : Flat F n cap) :
    F n ≤ F 0 + n * cap := by
  induction n with
  | zero => simp
  | succ n ih =>
    have t := ih (fun i hi => h i (by omega))
    have s := h n (by omega)
    change F (n+1) ≤ F 0 + ((n : Int) + 1) * cap
    rw [Int.add_mul, Int.one_mul]
    omega

theorem jump (F : Nat → Int) (n : Nat) (cap : Int)
    (growth : F 0 + n * cap < F n) : ∃ i < n, F i + cap < F (i+1) := by
  apply Classical.byContradiction
  intro fail
  have flat : Flat F n cap := fun i hi => Int.le_of_not_gt (fun h => fail ⟨i, hi, h⟩)
  exact (Int.not_le.mpr growth) (telescope F n cap flat)

theorem incompatible (gain tail err before after : Int)
    (gap : 11 * err < gain) (small : tail ≤ err)
    (rise : before + gain ≤ after)
    (flat : after ≤ before + 2 * tail + 9 * err) : False := by omega

theorem threshold (gain tail err : Int) (small : tail ≤ err)
    (fails : gain ≤ 2 * tail + 9 * err) : gain ≤ 11 * err := by omega

theorem boundary (e : Int) :
    11 * e = 2 * e + 9 * e := by omega

theorem excess (F : Nat → Int) (n : Nat) (gain loss : Int)
    (rise : F 0 + n * gain ≤ F n) (room : n * loss < (n : Int) * gain) :
    ∃ i < n, F i + loss < F (i+1) :=
  jump F n loss (by omega)

end Gln.LastIncrement

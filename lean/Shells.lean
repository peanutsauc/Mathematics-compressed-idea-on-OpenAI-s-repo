import Std

/-! The shell argument and the finite simultaneous equality step.
    The existence of the arithmetic local diagrams is an input. -/
set_option warningAsError true
namespace Shells

theorem terms (k h i : Nat) (hi : i ≤ k) :
    h ≤ i ∨ k-h ≤ k-i := by omega

theorem margin (t P d depth f fmax : Rat) (pos : 0 ≤ depth)
    (hf : f ≤ fmax) (h : depth*fmax < t*P-d) :
    depth*f < t*P-d :=
  by
    have h₀ := Rat.mul_le_mul_of_nonneg_left hf pos
    grind

-- Sufficient valuation after the split into shell terms.
theorem cutoff (x q trunc : Rat) (hx : 0 ≤ x)
    (k h i : Nat) (hi : i ≤ k) (small : i < h)
    (hq : q = ↑(k-h) * x) (cut : trunc < q) :
    trunc < ↑(k-i) * x := by
  have sub : k-h ≤ k-i := by omega
  have sub' : ((k-h : Nat) : Rat) ≤ ((k-i : Nat) : Rat) := by exact Rat.natCast_le_natCast.mpr sub
  have hm := Rat.mul_le_mul_of_nonneg_right sub' hx
  grind

def bounded : List (Rat × Rat) → Prop
  | [] => True
  | (x,y) :: xs => x ≤ y ∧ bounded xs

def gap : List (Rat × Rat) → Rat
  | [] => 0
  | (x,y) :: xs => (y-x) + gap xs

theorem gap_nonneg (xs : List (Rat × Rat)) (hb : bounded xs) :
    0 ≤ gap xs := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    simp only [bounded] at hb
    have h := ih hb.2
    rw [gap]
    grind

theorem tight (xs : List (Rat × Rat)) (hb : bounded xs)
    (h : gap xs ≤ 0) : ∀ p ∈ xs, p.1 = p.2 := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    simp only [bounded] at hb
    have htail := gap_nonneg xs hb.2
    rw [gap] at h
    have he : a = b := by grind
    have hh := ih hb.2 (by grind)
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hmem
    · exact he
    · exact hh z hmem

theorem subdivide (rest a b c target : Rat)
    (whole : rest+a = target) (pieces : rest+b+c = target) :
    a = b+c := by grind

theorem period (first middle last total : Rat)
    (h : first+middle = total) (g : middle+last = total) :
    first = last := by grind

theorem projection_pair (k i kk a : Rat)
    (kernel : k ≤ kk) (image : kk+i = a) :
    k+i ≤ a := by grind

theorem bar_error (err projectionLoss defects : Rat)
    (step : projectionLoss ≤ defects)
    (old : 0 ≤ err) : projectionLoss ≤ err + defects := by grind

end Shells

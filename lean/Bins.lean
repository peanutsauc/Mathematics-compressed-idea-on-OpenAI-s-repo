import Std

/-! Uniform estimates for a filtration of arbitrary finite length,
    in rational units. Chapters 40–42. -/
set_option warningAsError true
namespace Bins

theorem shift (a b u da db du s e : Rat)
    (l : du+s*u ≤ da+s*a) (r : du+(s+e)*u ≤ db+(s+e)*b) :
    du-da+s*(u-a) ≤ 0 ∧ -(e*(b-u)) ≤ db-du+s*(b-u) := by grind

theorem lower_tape (w m e d g : Rat) (ed : e*m ≥ -d)
    (h : w*m+d ≤ g) : (w-e)*m ≤ g := by grind

theorem kernel (n a kn ka target : Rat) (surj : a-ka = target) :
    (n-a)-(kn-ka) = (n-kn)-target := by grind

theorem full_image (p q m t e d : Rat)
    (hp : p = (t+e)*m+d) (hq : q = e*m+d) :
    p-q = t*m := by rw [hp, hq]; grind

theorem grade (pA pB a j : Rat) (s : a+pB ≤ pA+j) :
    pB-pA ≤ j-a := by grind

-- Each inequality compares a graded piece with an increment
-- of the original filtration. No division by a piece size occurs.
def dominates : Rat → List (Rat × Rat) → Rat → Prop
  | a, [], b => a = b
  | a, (x,c) :: rest, b => x-a ≤ c ∧ dominates x rest b

theorem telescope (a b : Rat) (pieces : List (Rat × Rat))
    (h : dominates a pieces b) :
    b-a ≤ (pieces.map Prod.snd).sum := by
  induction pieces generalizing a with
  | nil => simp [dominates] at h; simp [h]; grind
  | cons x xs ih =>
    obtain ⟨y,c⟩ := x
    simp only [dominates] at h
    have tail := ih y h.2
    simp only [List.map_cons, List.sum_cons]
    grind

theorem deficit (old newP change k : Rat)
    (nonpos : change ≤ 0) (frac : k ≤ 1)
    (probe : k*change ≤ newP-old) :
    change-(newP-old) ≤ 0 := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-k by grind)
    (show 0 ≤ -change by grind)
  grind

theorem grouped (group rest base c m : Rat)
    (total : group+rest ≤ base) (lb : -(c*(1-m)) ≤ rest) :
    group ≤ base+c*(1-m) := by grind

theorem tight (x y bx byBase : Rat)
    (hx : bx ≤ x) (hy : byBase ≤ y) (h : x+y ≤ bx+byBase) :
    x = bx ∧ y = byBase := by grind

theorem same_cut (rank shared left right : Rat)
    (hm : shared ≤ left) (hl : left = rank) (hr : right = rank)
    (sat : ∀ e : Rat, 0 < e → rank+rank-e ≤ shared+shared) :
    left-shared + (right-shared) = 0 := by
  by_cases h : rank ≤ shared
  · grind
  · have u := sat (rank-shared) (by grind)
    grind

end Bins

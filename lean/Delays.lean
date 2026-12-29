import Std

/-! Discrete delay measures and the order argument in Chapter 38. -/
set_option warningAsError true
namespace Delays

def profile (s : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => (s-d) + profile s ds

def mass (s : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => (if d ≤ s then 1 else 0) + mass s ds

def loss (s : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => (if d ≤ s then d else 0) + loss s ds

theorem slope (s : Nat) (ds : List Nat) :
    profile (s+1) ds = profile s ds + mass s ds := by
  induction ds with
  | nil => rfl
  | cons d ds ih => simp only [profile, mass]; split <;> omega

theorem intercept (s : Nat) (ds : List Nat) :
    profile s ds + loss s ds = s * mass s ds := by
  induction ds with
  | nil => simp [profile, loss, mass]
  | cons d ds ih =>
    simp only [profile, mass, loss, Nat.mul_add]
    split <;> simp <;> omega

theorem detects_atoms (s : Nat) (ds : List Nat) :
    mass (s+1) ds = mass s ds + ds.count (s+1) := by
  induction ds with
  | nil => simp [mass]
  | cons d ds ih =>
    simp only [mass, List.count_cons, beq_iff_eq]
    repeat' first | split | omega

theorem bound (s : Nat) (ds : List Nat) :
    profile s ds ≤ s * ds.length := by
  induction ds with
  | nil => simp [profile]
  | cons d ds ih =>
    simp only [profile, List.length_cons, Nat.mul_add, Nat.mul_one]
    omega

theorem maximal (s : Nat) {xs ds : List Nat} (sub : xs.Sublist ds) :
    s * xs.length ≤ profile s ds + xs.sum := by
  induction sub with
  | slnil => simp
  | cons d _ ih => simp only [profile]; omega
  | cons₂ d _ ih =>
    simp only [List.length_cons, List.sum_cons, profile, Nat.mul_add, Nat.mul_one]
    omega

theorem optimizer_gap (p t meet join dp dt di du a b s w : Rat)
    (rank : meet + join = p+t) (supermod : dp+dt ≤ di+du)
    (first : di+s*meet ≤ dp+s*p+a)
    (second : du+w*join ≤ dt+w*t+b) :
    (w-s)*(p-meet) ≤ a+b := by
  rw [show join = p+t-meet by grind] at second
  grind

theorem fixed_shift (s w d r u v : Rat)
    (h : v ≤ r*d) (hw : w = s+d) (hu : u = r*s) :
    u+v ≤ r*w := by rw [hw, hu, Rat.mul_add]; grind

theorem whole_by_depth (s depth r gap : Rat) (hd : depth ≤ s)
    (hr : 0 ≤ r) (h : gap ≤ depth*r) : gap ≤ s*r :=
  Rat.le_trans h (Rat.mul_le_mul_of_nonneg_right hd hr)

/-! A finite inverse problem for the worked example in Chapter 49. -/
theorem at_zero (ds : List Nat) : mass 0 ds = ds.count 0 := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    simp only [mass, List.count_cons, beq_iff_eq]
    repeat' first | split | omega

theorem slope_eq {s : Nat} {xs ys : List Nat}
    (a : profile s xs = profile s ys)
    (b : profile (s+1) xs = profile (s+1) ys) :
    mass s xs = mass s ys := by
  rw [slope, slope, a] at b
  omega

theorem prefix_counts (B : Nat) (xs ys : List Nat)
    (h : ∀ w, w ≤ B+1 → profile w xs = profile w ys)
    (d : Nat) (hd : d ≤ B) : xs.count d = ys.count d := by
  have slopes : ∀ s, s ≤ B → mass s xs = mass s ys := by
    intro s hs
    exact slope_eq (h s (by omega)) (h (s+1) (by omega))
  cases d with
  | zero =>
    rw [← at_zero, ← at_zero]
    exact slopes 0 hd
  | succ s =>
    have eq := slopes (s+1) hd
    rw [detects_atoms, detects_atoms, slopes s (by omega)] at eq
    omega

theorem finite_recovery (B : Nat) (xs ys : List Nat)
    (hx : ∀ x ∈ xs, x ≤ B) (hy : ∀ y ∈ ys, y ≤ B)
    (h : ∀ w, w ≤ B+1 → profile w xs = profile w ys) :
    xs.Perm ys := by
  apply List.perm_iff_count.mpr
  intro d
  by_cases hd : d ≤ B
  · exact prefix_counts B xs ys h d hd
  · have a := List.count_eq_zero.mpr (show d ∉ xs from fun v => hd (hx d v))
    have b := List.count_eq_zero.mpr (show d ∉ ys from fun v => hd (hy d v))
    exact a.trans b.symm

theorem all_widths (xs ys : List Nat)
    (h : ∀ w, profile w xs = profile w ys) : xs.Perm ys := by
  exact List.perm_iff_count.mpr fun d => prefix_counts d xs ys (fun w _ => h w) d (by omega)

theorem perm_preserves (w : Nat) {xs ys : List Nat} (h : xs.Perm ys) :
    profile w xs = profile w ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [profile, ih]
  | swap x y zs => simp only [profile]; omega
  | trans _ _ ih jk => exact ih.trans jk

theorem sharp (B w : Nat) (hw : w ≤ B) :
    profile w [B] = profile w [] := by
  simp [profile, Nat.sub_eq_zero_of_le hw]

theorem atom_stability (s e : Nat) (xs ys : List Nat)
    (hx : ∀ w, s ≤ w → w ≤ s+2 → profile w xs ≤ profile w ys + e)
    (hy : ∀ w, s ≤ w → w ≤ s+2 → profile w ys ≤ profile w xs + e) :
    xs.count (s+1) ≤ ys.count (s+1) + 4*e := by
  have a := hx s (by omega) (by omega)
  have b := hy (s+1) (by omega) (by omega)
  have c := hx (s+1+1) (by omega) (by omega)
  have ux := slope s xs
  have uy := slope s ys
  have vx := slope (s+1) xs
  have vy := slope (s+1) ys
  have ix := detects_atoms s xs
  have iy := detects_atoms s ys
  omega

end Delays

import Std

/-! Optimal tests from the first step of a monotone comparison.
    The input windows describe *all* immediate moves from a fixed source.
    The ambient classification and the completeness of these moves are hypotheses. -/
set_option warningAsError true
namespace Gln.LinkedTests

abbrev Window := Nat × Nat

def Ready : Nat → List Window → Prop
  | _, [] => True
  | p, w :: ws => w.1 ≤ w.2 ∧ p ≤ w.2 ∧ Ready w.2 ws

def Hits (p : Nat) (ws : List Window) (qs : List Nat) : Prop :=
  ∀ w ∈ ws, p < w.1 → ∃ k ∈ qs, w.1 ≤ k ∧ k ≤ w.2

def choose : Nat → List Window → List Nat
  | _, [] => []
  | p, w :: ws =>
    if p < w.1 then w.2 :: choose w.2 ws else choose p ws

theorem weaken (ws : List Window) {p q : Nat} (le : p ≤ q) (h : Ready q ws) :
    Ready p ws := by
  cases ws with
  | nil => trivial
  | cons w ws => exact ⟨h.1, Nat.le_trans le h.2.1, h.2.2⟩

theorem ends (ws : List Window) (p : Nat) (h : Ready p ws) (w : Window) (m : w ∈ ws) :
    p ≤ w.2 := by
  induction ws generalizing p with
  | nil => simp at m
  | cons z ws ih =>
    obtain ⟨_, a, b⟩ := h
    rcases List.mem_cons.mp m with rfl | t
    · exact a
    · exact Nat.le_trans a (ih _ b t)

theorem covers (ws : List Window) (p : Nat) (h : Ready p ws) :
    Hits p ws (choose p ws) := by
  induction ws generalizing p with
  | nil => intro w m; simp at m
  | cons z ws ih =>
    obtain ⟨a, b, c⟩ := h
    intro w m l
    rw [choose]
    split
    · rcases List.mem_cons.mp m with rfl | t
      · exact ⟨_, List.mem_cons_self, a, Nat.le_refl _⟩
      by_cases e : z.2 < w.1
      · obtain ⟨k, u, v, r⟩ := ih _ c w t e
        exact ⟨_, List.mem_cons_of_mem _ u, v, r⟩
      · exact ⟨_, List.mem_cons_self, Nat.le_of_not_gt e, ends ws _ c w t⟩
    · rcases List.mem_cons.mp m with rfl | t
      · contradiction
      exact ih _ (weaken ws b c) w t l

theorem minimal (ws : List Window) (p : Nat) (qs : List Nat) (h : Hits p ws qs) :
    (choose p ws).length ≤ qs.length := by
  induction ws generalizing p qs with
  | nil => simp [choose]
  | cons w ws ih =>
    rw [choose]
    split
    next e =>
      obtain ⟨k, m, _, r⟩ := h w List.mem_cons_self e
      obtain ⟨u, v, rfl⟩ := List.mem_iff_append.mp m
      have b := ih w.2 (u ++ v) (by
        intro z mz l
        obtain ⟨x, t, a, c⟩ := h z (List.mem_cons_of_mem _ mz) (by omega)
        simp only [List.mem_append, List.mem_cons] at t
        exact ⟨x, List.mem_append.mpr (t.imp_right fun f => f.resolve_left (by omega)), a, c⟩)
      simp only [List.length_cons, List.length_append] at *
      omega
    next => exact ih p qs fun z m => h z (List.mem_cons_of_mem _ m)

variable {α : Type} (R : α → Nat → Nat) (x : α) (above : α → Prop)

/-- Every strict comparison begins by realizing one of the listed windows.
    Every window has a witness whose strict jumps occur exactly there. -/
structure FirstStep (ws : List Window) : Prop where
  positive : ∀ w ∈ ws, 0 < w.1
  starts : ∀ y, above y → y ≠ x → ∃ w ∈ ws, ∀ k, w.1 ≤ k → k ≤ w.2 → R x k < R y k
  realizes : ∀ w ∈ ws, ∃ y, above y ∧ y ≠ x ∧ ∀ k, R x k ≠ R y k → w.1 ≤ k ∧ k ≤ w.2

def Detects (qs : List Nat) : Prop :=
  ∀ y, above y → (∀ k ∈ qs, R x k = R y k) → y = x

theorem characterize (ws : List Window) (h : FirstStep R x above ws) (qs : List Nat) :
    Detects R x above qs ↔ Hits 0 ws qs := by
  constructor
  · intro test w mem _
    obtain ⟨y, a, n, change⟩ := h.realizes w mem
    apply Classical.byContradiction
    intro miss
    apply n
    apply test y a
    intro k t
    exact Classical.byContradiction fun e => miss ⟨k, t, change k e⟩
  · intro hit y a equal
    apply Classical.byContradiction
    intro n
    obtain ⟨w, m, f⟩ := h.starts y a n
    obtain ⟨k, t, l, r⟩ := hit w m (h.positive w m)
    exact Nat.ne_of_lt (f k l r) (equal k t)

theorem best (ws : List Window) (h : FirstStep R x above ws) (ord : Ready 0 ws) :
    Detects R x above (choose 0 ws) ∧
    ∀ qs, Detects R x above qs → (choose 0 ws).length ≤ qs.length :=
  ⟨(characterize R x above ws h _).mpr (covers ws 0 ord),
    fun qs t => minimal ws 0 qs ((characterize R x above ws h qs).mp t)⟩

example : choose 0 [(1, 2), (2, 4), (5, 8), (6, 9)] = [2, 8] := by decide

end Gln.LinkedTests

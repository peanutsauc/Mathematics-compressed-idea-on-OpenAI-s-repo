import RankGaps

/-! A minimum schedule for a sorted list of positive block lengths.
    A position repeated twice forces a probe at exactly that position. -/
set_option warningAsError true
namespace Gln.RankGaps

def Ordered : Nat → List Nat → Prop
  | _, [] => True
  | lo, a :: xs => lo ≤ a ∧ Ordered a xs

def Covers : Nat → List Nat → List Nat → Prop
  | _, [], _ => True
  | _, [_], _ => True
  | p, a :: b :: xs, qs =>
    (p < a → ∃ k ∈ qs, a ≤ k ∧ k ≤ b) ∧ Covers p (b :: xs) qs

def plan : Nat → List Nat → List Nat
  | _, [] => []
  | _, [_] => []
  | p, a :: b :: xs =>
    if p < a then b :: plan b (b :: xs) else plan p (b :: xs)

theorem sameTail (xs : List Nat) (lo i j : Nat) (ord : Ordered lo xs)
    (h : i ≤ j) (hj : j < lo) : tails xs i = tails xs j := by
  induction xs generalizing lo with
  | nil => rfl
  | cons a xs ih =>
    obtain ⟨ha, ht⟩ := ord
    simp only [tails, if_pos (show i < a by omega), if_pos (show j < a by omega),
      ih a ht (by omega)]

theorem covering (xs qs : List Nat) (p : Nat) (ord : Ordered 1 xs) :
    Covers p xs qs ↔ Separates xs (fun k => k ≤ p ∨ k ∈ qs) := by
  have cons (a b : Nat) (ys : List Nat) (k : Nat) :
      tails (a :: b :: ys) k = (if k < a then 1 else 0) + tails (b :: ys) k := rfl
  induction xs with
  | nil => exact ⟨fun _ _ _ _ _ => by simp [tails], fun _ => trivial⟩
  | cons a xs ih =>
    obtain ⟨ha, ht⟩ := ord
    cases xs with
    | nil =>
      refine ⟨fun _ i j _ _ => ?_, fun _ => trivial⟩
      simp only [tails]
      split <;> omega
    | cons b ys =>
      obtain ⟨hb, hr⟩ := ht
      have eqv := ih ⟨by omega, hr⟩
      rw [Covers]
      constructor
      · rintro ⟨hit, rest⟩ i j h none
        have u := eqv.mp rest i j h none
        rw [cons a b ys i, cons a b ys j]
        by_cases mid : i < a ∧ a ≤ j
        · by_cases e : b ≤ j
          · have pa : p < a := by
              exact Nat.lt_of_not_ge (fun h' => none a mid.1 mid.2 (Or.inl h'))
            obtain ⟨x, mem, l, r⟩ := hit pa
            exact (none x (by omega) (by omega) (Or.inr mem)).elim
          · have t := sameTail (b :: ys) b i j ⟨Nat.le_refl _, hr⟩ h (by omega)
            rw [if_pos mid.1, if_neg (Nat.not_lt.mpr mid.2), t]
            omega
        · split <;> split <;> omega
      · intro sep
        constructor
        · intro pa
          apply Classical.byContradiction
          intro fail
          have u := sep (a-1) b (by omega) (by
            intro k l r e
            cases e with
            | inl h => omega
            | inr mem => exact fail ⟨k, mem, by omega, r⟩)
          have v := falling ys (show a-1 ≤ b by omega)
          simp only [tails, if_pos (show a-1 < a by omega), if_pos (show a-1 < b by omega),
            if_neg (show ¬ b < a by omega), if_neg (Nat.lt_irrefl b)] at u
          omega
        · apply eqv.mpr
          intro i j h none
          have u := sep i j h none
          rw [cons a b ys i, cons a b ys j] at u
          split at u <;> split at u <;> omega

theorem extend (xs qs : List Nat) (p q : Nat)
    (ord : Ordered q xs) (h : Covers q xs qs) : Covers p xs (q :: qs) := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons b ys =>
      obtain ⟨ha, hb, ht⟩ := ord
      obtain ⟨head, rest⟩ := h
      refine ⟨fun _ => ?_, ih ⟨by omega, ht⟩ rest⟩
      by_cases e : q < a
      · obtain ⟨k, m, l, r⟩ := head e
        exact ⟨k, List.mem_cons_of_mem _ m, l, r⟩
      · exact ⟨q, List.mem_cons_self, by omega, by omega⟩

theorem coversPlan (xs : List Nat) (p lo : Nat) (ord : Ordered lo xs) :
    Covers p xs (plan p xs) := by
  induction xs generalizing p lo with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons b ys =>
      obtain ⟨_, hb, ht⟩ := ord
      rw [plan, Covers]
      split
      · have o : Ordered b (b :: ys) := ⟨Nat.le_refl _, ht⟩
        exact ⟨fun _ => ⟨b, List.mem_cons_self, hb, Nat.le_refl _⟩,
          extend _ _ p b o (ih b b o)⟩
      · exact ⟨fun l => by contradiction, ih p a ⟨hb, ht⟩⟩

theorem discard (xs left right : List Nat) (p x b : Nat) (l : p ≤ b) (r : x ≤ b)
    (ok : Covers p xs (left ++ x :: right)) : Covers b xs (left ++ right) := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons z ys =>
      obtain ⟨hd, tl⟩ := ok
      refine ⟨fun h => ?_, ih tl⟩
      obtain ⟨k, m, u, v⟩ := hd (by omega)
      simp only [List.mem_append, List.mem_cons] at m
      exact ⟨k, List.mem_append.mpr (m.imp_right fun e => e.resolve_left (by omega)), u, v⟩

theorem lower (xs qs : List Nat) (p : Nat) (h : Covers p xs qs) :
    (plan p xs).length ≤ qs.length := by
  induction xs generalizing qs p with
  | nil => simp [plan]
  | cons a xs ih =>
    cases xs with
    | nil => simp [plan]
    | cons b ys =>
      obtain ⟨head, tail⟩ := h
      rw [plan]
      split
      next e =>
        obtain ⟨k, m, l, r⟩ := head e
        obtain ⟨u, v, rfl⟩ := List.mem_iff_append.mp m
        have t := ih _ _ (discard _ u v p k b (by omega) r tail)
        simp only [List.length_append, List.length_cons] at *
        omega
      next => exact ih _ _ tail

theorem correct (xs : List Nat) (ord : Ordered 1 xs) :
    Certifies xs (fun k => k ∈ plan 0 xs) := by
  rw [criterion]
  have h := (covering xs _ 0 ord).mp (coversPlan xs 0 1 ord)
  exact fun i j a b => h i j a fun k l r t =>
    b k l r (t.resolve_left (by omega))

theorem optimal (xs qs : List Nat) (ord : Ordered 1 xs)
    (h : Certifies xs (fun k => k ∈ qs)) : (plan 0 xs).length ≤ qs.length := by
  rw [criterion] at h
  apply lower
  apply (covering xs qs 0 ord).mpr
  exact fun i j a b => h i j a fun k l r t => b k l r (Or.inr t)

example : plan 0 [1, 2, 2, 4, 6, 9, 9] = [2, 6, 9] := by decide

end Gln.RankGaps

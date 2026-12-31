import Std

/-! Rank tests for a nilpotent map compared to a dominated reference profile.
    A list is a list of block lengths. Zero entries contribute nothing.
    Existence of the Jordan data and dominance are mathematical inputs. -/
set_option warningAsError true
namespace Gln.RankGaps

def rank : List Nat → Nat → Nat
  | [], _ => 0
  | a :: xs, k => a - k + rank xs k

def tails : List Nat → Nat → Nat
  | [], _ => 0
  | a :: xs, k => (if k < a then 1 else 0) + tails xs k

theorem step (xs : List Nat) (k : Nat) :
    rank xs k = rank xs (k+1) + tails xs k := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [rank, tails]
    split <;> omega

theorem falling (xs : List Nat) {i j : Nat} (h : i ≤ j) :
    tails xs j ≤ tails xs i := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons a xs ih =>
    simp only [tails]
    split <;> split <;> omega

theorem exhausted (xs : List Nat) (k : Nat) (h : rank xs 0 ≤ k) :
    rank xs k = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [rank] at *
    have := ih (by omega)
    omega

/-- There is at most one reference block (with multiplicity) in each
    test-free interval (i,j]. Tests may occur at i or j+1. -/
def Separates (xs : List Nat) (test : Nat → Prop) : Prop :=
  ∀ i j, i ≤ j → (∀ k, i < k → k ≤ j → ¬ test k) → tails xs i ≤ tails xs j + 1

/-- At the two edges of an excursion the first differences have opposite errors.
    The competing profile has nonincreasing tail counts. -/
theorem twoBlocks {xs ys : List Nat} {i j : Nat} (o : i ≤ j)
    (left : rank xs i = rank ys i)
    (enter : rank xs (i+1) < rank ys (i+1))
    (leave : rank xs j < rank ys j)
    (right : rank xs (j+1) = rank ys (j+1)) :
    tails xs j + 2 ≤ tails xs i := by
  have := falling ys o
  have xl := step xs i
  have xr := step xs j
  have yl := step ys i
  have yr := step ys j
  omega

theorem leftEdge (P : Nat → Prop) (z : ¬ P 0) (k : Nat) (h : P k) :
    ∃ i, i < k ∧ ¬ P i ∧ ∀ t, i < t → t ≤ k → P t := by
  induction k with
  | zero => exact (z h).elim
  | succ k ih =>
    by_cases p : P k
    · obtain ⟨i, a, b, c⟩ := ih p
      refine ⟨i, by omega, b, fun t v u => ?_⟩
      by_cases e : t = k+1
      · exact e.symm ▸ h
      · exact c t v (by omega)
    · refine ⟨k, by omega, p, fun t v u => ?_⟩
      rwa [show t = k+1 by omega]

theorem rightEdge (P : Nat → Prop) (fuel k : Nat) (h : P k) (z : ¬ P (k+fuel)) :
    ∃ j, k ≤ j ∧ ¬ P (j+1) ∧ ∀ t, k ≤ t → t ≤ j → P t := by
  induction fuel generalizing k with
  | zero => exact (z h).elim
  | succ n ih =>
    by_cases p : P (k+1)
    · obtain ⟨j, a, b, c⟩ := ih (k+1) p (by rwa [show k+1+n = k+(n+1) by omega])
      refine ⟨j, by omega, b, fun t v u => ?_⟩
      by_cases e : t = k
      · exact e.symm ▸ h
      · exact c t (by omega) u
    · refine ⟨k, by omega, p, fun t v u => ?_⟩
      rwa [show t = k by omega]

/-- Under dominance, agreement at a separating set forces agreement everywhere. -/
theorem sufficient {xs ys : List Nat} {test : Nat → Prop}
    (plan : Separates xs test)
    (dim : rank xs 0 = rank ys 0)
    (dom : ∀ k, rank xs k ≤ rank ys k)
    (sample : ∀ k, test k → rank xs k = rank ys k) :
    ∀ k, rank xs k = rank ys k := by
  intro k
  by_cases e : rank xs k = rank ys k
  · exact e
  have gap : rank xs k < rank ys k := Nat.lt_of_le_of_ne (dom k) e
  let P := fun i => rank xs i < rank ys i
  have z : ¬ P 0 := by unfold P; omega
  have far : ¬ P (k + rank ys 0) := by
    unfold P
    rw [exhausted ys (k + rank ys 0) (by omega)]
    omega
  obtain ⟨i, a, b, c⟩ := leftEdge P z k gap
  obtain ⟨j, d, f, g⟩ := rightEdge P _ k gap far
  have run (t : Nat) (u : i < t) (v : t ≤ j) : rank xs t < rank ys t := by
    by_cases m : t ≤ k
    · exact c t u m
    · exact g t (by omega) v
  have few := plan i j (by omega) fun t u v seen => Nat.ne_of_lt (run t u v) (sample t seen)
  have many := twoBlocks (xs := xs) (ys := ys) (i := i) (j := j) (by omega)
    (Nat.le_antisymm (dom i) (Nat.le_of_not_gt b)) (run _ (by omega) (by omega))
    (run _ (by omega) (by omega)) (Nat.le_antisymm (dom _) (Nat.le_of_not_gt f))
  omega

/-- Move one box from the shorter chain to the longer one. -/
theorem move (a b k : Nat) (xs : List Nat) (ord : a ≤ b) :
    rank ((a-1) :: (b+1) :: xs) k =
      rank (a :: b :: xs) k + (if a ≤ k ∧ k ≤ b then 1 else 0) := by
  simp only [rank]
  split <;> omega

theorem undetected (a b : Nat) (xs : List Nat) (pos : 0 < a) (ord : a ≤ b)
    (test : Nat → Prop) (miss : ∀ k, a ≤ k → k ≤ b → ¬ test k) :
    ∃ ys, rank (a :: b :: xs) 0 = rank ys 0 ∧
      (∀ k, rank (a :: b :: xs) k ≤ rank ys k) ∧
      (∀ k, test k → rank (a :: b :: xs) k = rank ys k) ∧
      rank (a :: b :: xs) a < rank ys a := by
  refine ⟨(a-1) :: (b+1) :: xs, ?_, ?_, ?_, ?_⟩
  · rw [move _ _ _ _ ord, if_neg (by omega), Nat.add_zero]
  · intro k
    rw [move _ _ _ _ ord]
    omega
  · intro k s
    rw [move _ _ _ _ ord, if_neg (fun h => miss k h.1 h.2 s), Nat.add_zero]
  · rw [move _ _ _ _ ord, if_pos ⟨Nat.le_refl _, ord⟩]
    omega

/-- Extract a block in (i,j] and retain both full profiles of the complement. -/
theorem extract (xs : List Nat) (i j : Nat) (h : tails xs j < tails xs i) :
    ∃ a rest, i < a ∧ a ≤ j ∧
      (∀ k, rank xs k = rank (a :: rest) k) ∧
      (∀ k, tails xs k = tails (a :: rest) k) := by
  induction xs with
  | nil => exact (Nat.lt_irrefl _ h).elim
  | cons b xs ih =>
    by_cases e : i < b ∧ b ≤ j
    · exact ⟨b, xs, e.1, e.2, fun _ => rfl, fun _ => rfl⟩
    have small : tails xs j < tails xs i := by
      simp only [tails] at h
      split at h <;> split at h <;> omega
    obtain ⟨a, rest, p, q, r, t⟩ := ih small
    refine ⟨a, b :: rest, p, q, fun k => ?_, fun k => ?_⟩
    · rw [rank, r]
      simp only [rank]
      omega
    · rw [tails, t]
      simp only [tails]
      omega

theorem extractTwo (xs : List Nat) (i j : Nat) (h : tails xs j + 2 ≤ tails xs i) :
    ∃ a b rest, i < a ∧ a ≤ b ∧ b ≤ j ∧ ∀ k, rank xs k = rank (a :: b :: rest) k := by
  obtain ⟨u, ys, p, q, r, t⟩ := extract xs i j (by omega)
  rw [t j, t i, tails, tails, if_neg (Nat.not_lt.mpr q), if_pos p] at h
  obtain ⟨v, zs, p', q', r', _⟩ := extract ys i j (by omega)
  by_cases le : u ≤ v
  · refine ⟨u, v, zs, p, le, q', fun k => ?_⟩
    rw [r, rank, r']
    rfl
  · refine ⟨v, u, zs, p', by omega, q, fun k => ?_⟩
    rw [r, rank, r']
    simp only [rank]
    omega

def Certifies (xs : List Nat) (test : Nat → Prop) : Prop :=
  ∀ ys, rank xs 0 = rank ys 0 →
    (∀ k, rank xs k ≤ rank ys k) →
    (∀ k, test k → rank xs k = rank ys k) →
    ∀ k, rank xs k = rank ys k

/-- Exact characterization for *all* lists of nonnegative block lengths.
    No bound on the dimension or the largest tested power is imposed. -/
theorem criterion (xs : List Nat) (test : Nat → Prop) :
    Certifies xs test ↔ Separates xs test := by
  constructor
  · intro all i j _ empty
    apply Nat.le_of_not_gt
    intro bad
    obtain ⟨a, b, rest, p, o, q, r⟩ := extractTwo xs i j (by omega)
    obtain ⟨ys, dim, dom, sample, gap⟩ :=
      undetected a b rest (by omega) o test (fun k u v => empty k (by omega) (by omega))
    have e := all ys ((r 0).trans dim)
      (fun k => by rw [r k]; exact dom k) (fun k t => (r k).trans (sample k t)) a
    exact Nat.ne_of_lt gap ((r a).symm.trans e)
  · exact fun plan _ d h t => sufficient plan d h t

end Gln.RankGaps

import Std

/-! Inclusive cell indices for bars on right-closed bands.
    Arbitrary lists count repeated bars with multiplicity. -/
set_option warningAsError true
namespace Gln.Bars

structure Bar where
  first : Nat
  last : Nat
  valid : first ≤ last

def hit (b : Bar) (i j : Nat) : Nat :=
  if b.first ≤ i ∧ j ≤ b.last then 1 else 0

def rank : List Bar → Nat → Nat → Nat
  | [], _, _ => 0
  | b :: bs, i, j => hit b i j + rank bs i j

def mult : List Bar → Nat → Nat → Nat
  | [], _, _ => 0
  | b :: bs, i, j =>
    (if b.first = i ∧ b.last = j then 1 else 0) + mult bs i j

/-- Mixed difference in additive form. The lower endpoint queried is i+1.
    For i+1 ≤ j, every rank on the right uses a nonempty interval. -/
theorem invert (bs : List Bar) (i j : Nat) :
    rank bs (i+1) j + rank bs i (j+1) =
    mult bs (i+1) j + rank bs i j + rank bs (i+1) (j+1) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp only [rank, mult, hit]
    repeat' first | split
    all_goals omega

theorem recover {bs cs : List Bar} {i j : Nat} (ord : i+1 ≤ j)
    (same : ∀ s t, s ≤ t → rank bs s t = rank cs s t) :
    mult bs (i+1) j = mult cs (i+1) j := by
  have h := invert bs i j
  rw [same (i+1) j ord, same i (j+1) (by omega), same i j (by omega),
    same (i+1) (j+1) (by omega)] at h
  have := invert cs i j
  omega

/-- Number of distinct bars touching either side of the cut after i. -/
def load : List Bar → Nat → Nat
  | [], _ => 0
  | b :: bs, i =>
    (if b.first ≤ i+1 ∧ i ≤ b.last then 1 else 0) + load bs i

theorem width (bs : List Bar) (i : Nat) :
    load bs i + rank bs i (i+1) = rank bs i i + rank bs (i+1) (i+1) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have := b.valid
    simp only [load, rank, hit]
    repeat' first | split
    all_goals omega

def births : List Bar → Nat → Nat
  | [], _ => 0
  | b :: bs, i => (if b.first = i then 1 else 0) + births bs i

theorem capacity (bs : List Bar) (i n : Nat) :
    load bs i ≤ n ↔ births bs (i+1) ≤ n - rank bs i i ∧ rank bs i i ≤ n := by
  suffices load bs i = rank bs i i + births bs (i+1) by omega
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have := b.valid
    simp only [load, rank, births, hit]
    repeat' first | split
    all_goals omega

def stays : List Bar := [⟨1, 2, by decide⟩]
def changes : List Bar := [⟨1, 1, by decide⟩, ⟨2, 2, by decide⟩]

theorem adjacent :
    rank stays 1 1 = rank changes 1 1 ∧ rank stays 2 2 = rank changes 2 2 ∧
    rank stays 1 2 = 1 ∧ rank changes 1 2 = 0 ∧
    load stays 1 = 1 ∧ load changes 1 = 2 := by decide

end Gln.Bars

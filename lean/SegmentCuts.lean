import Std

/-! Integer coordinates on one line of exponents. The second endpoint
    is inclusive. Intervals of length zero are allowed as placeholders.
    These lemmas are independent of the classification of local parameters. -/
set_option warningAsError true
namespace Gln.SegmentCuts

abbrev Segment := Int × Int

def contains (s : Segment) (i j : Int) : Nat :=
  if s.1 ≤ i ∧ j ≤ s.2 then 1 else 0

def count (ss : List Segment) (i j : Int) : Nat :=
  match ss with
  | [] => 0
  | s :: rest => contains s i j + count rest i j

def mult (ss : List Segment) (i j : Int) : Nat :=
  match ss with
  | [] => 0
  | s :: rest => (if s.1 = i ∧ s.2 = j then 1 else 0) + mult rest i j

theorem atom (s : Segment) (i j : Int) :
    contains s i j + contains s (i-1) (j+1) =
    (if s.1 = i ∧ s.2 = j then 1 else 0) + contains s (i-1) j + contains s i (j+1) := by
  simp only [contains]
  repeat' first | omega | split

theorem recover (ss : List Segment) (i j : Int) :
    count ss i j + count ss (i-1) (j+1) =
    mult ss i j + count ss (i-1) j + count ss i (j+1) := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    have := atom s i j
    simp only [count, mult]
    omega

theorem injectiveCounts (ss tt : List Segment)
    (h : ∀ i j, i ≤ j → count ss i j = count tt i j) (i j : Int) (ord : i ≤ j) :
    mult ss i j = mult tt i j := by
  have a := recover ss i j
  have b := recover tt i j
  rw [h _ _ ord, h _ _ (by omega), h _ _ (by omega), h _ _ (by omega)] at a
  omega

/-- Replace crossing or adjacent intervals by the union and intersection.
    The exact excess is the indicator of a rectangle of queries. -/
theorem rectangle (a b c d i j : Int) (l : a < c) (r : b < d) :
    contains (a,d) i j + contains (c,b) i j =
    contains (a,b) i j + contains (c,d) i j +
    (if a ≤ i ∧ i < c ∧ b < j ∧ j ≤ d then 1 else 0) := by
  simp only [contains]
  repeat' first | omega | split

theorem support (a b c d i : Int) (l : a < c) (r : b < d) (touch : c ≤ b+1) :
    contains (a,d) i i + contains (c,b) i i =
    contains (a,b) i i + contains (c,d) i i := by
  rw [rectangle _ _ _ _ _ _ l r, if_neg (by omega), Nat.add_zero]

/-- h common positions, u exclusive positions on the left, v on the right.
    The supports of strict increases in the rank profile form one interval. -/
theorem window (h u v k : Nat) (l : 0 < u) (r : 0 < v) :
    ((h+u-k) + (h+v-k) < (h+u+v-k) + (h-k)) ↔ (h < k ∧ k < h+u+v) := by
  omega

theorem increase (h u v k : Nat) :
    (h+u-k) + (h+v-k) ≤ (h+u+v-k) + (h-k) := by
  omega

theorem weight (h u v k degree : Nat) (l : 0 < u) (r : 0 < v) (pos : 0 < degree) :
    (degree * ((h+u-k) + (h+v-k)) < degree * ((h+u+v-k) + (h-k))) ↔
      (h < k ∧ k < h+u+v) := by
  rw [Nat.mul_lt_mul_left pos, window _ _ _ _ l r]

end Gln.SegmentCuts

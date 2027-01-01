import Std

/-! Local proofs for the four-point spectrum formula in preprints/spectrum.
The signed overlap rules and termination below work with any list length.
The global proof in Spectrum uses a translation identity in place of the planar argument. -/
set_option warningAsError true

namespace FourSpectrum

def loss (x : Int) : Nat := (-x).toNat
def width (r s : Int) : Nat := min (loss r) (loss (-s))

/-- The square shift splits into the diagonal shift and the two widths. -/
theorem squareShift (r s : Int) :
    loss r + loss s = loss (r+s) + width r s + width s r := by
  unfold loss width
  unfold loss
  omega

/-- The first triangle requires the first width in addition to the diagonal. -/
theorem triangleShift (r s : Int) :
    max (loss r) (loss (r+s)) = loss (r+s) + width r s := by
  unfold width loss
  omega

/-- Each child inherits only crossings of the same orientation. -/
theorem inheritWidth (r s : Int) :
    width r (r+s) + width (r+s) s = 0 ∨ 0 < width r s := by
  unfold width loss
  omega

/-- Budget of a coordinate with strict opposition. -/
def energy (r s : Int) : Nat :=
  if (r < 0 ∧ 0 < s) ∨ (s < 0 ∧ 0 < r) then r.natAbs + s.natAbs else 0

theorem coordinate (r s : Int) :
    energy r (r+s) + energy (r+s) s + width r s + width s r ≤ energy r s := by
  unfold energy width loss
  split <;> split <;> split <;> omega

abbrev State := List (Int × Int)
def left (l : State) := l.map (fun (r,s) => (r,r+s))
def right (l : State) := l.map (fun (r,s) => (r+s,s))
def cost (l : State) := (l.map (fun (r,s) => energy r s)).sum
def first (l : State) := (l.map (fun (r,s) => width r s)).sum
def second (l : State) := (l.map (fun (r,s) => width s r)).sum

theorem budget (l : State) :
    cost (left l) + cost (right l) + first l + second l ≤ cost l := by
  induction l with
  | nil => decide
  | cons z l ih =>
    obtain ⟨r,s⟩ := z
    have ht := coordinate r s
    simp only [cost, first, second, left, right, List.map_cons, List.sum_cons] at ih ⊢
    omega

/-- The two actual recursive calls have smaller cost. -/
def nodes (l : State) : Nat :=
  if h : 0 < first l ∧ 0 < second l then 1 + nodes (left l) + nodes (right l)
  else 0
termination_by cost l
decreasing_by all_goals have := budget l; omega

/-- A finite bound on the number of nonzero boxes. -/
theorem nodeBound (l : State) : 2 * nodes l ≤ cost l := by
  induction l using nodes.induct with
  | case1 l h hl hr =>
    rw [nodes, dif_pos h]
    have := budget l
    omega
  | case2 l h =>
    rw [nodes, dif_neg h]
    omega

def other (l : State) := l.map (fun (r,s) => (r,-s))
def total (l : State) := (l.map (fun (r,s) => r.natAbs + s.natAbs)).sum

theorem bothCosts (l : State) : cost l + cost (other l) ≤ total l := by
  induction l with
  | nil => decide
  | cons z l ih =>
    obtain ⟨r,s⟩ := z
    have he : energy r s + energy r (-s) ≤ r.natAbs + s.natAbs := by
      unfold energy
      split <;> split <;> omega
    simp only [cost, other, total, List.map_cons, List.sum_cons] at ih ⊢
    omega

/-- For both sectors together the list has length at most p+q. -/
theorem twoRoots (l : State) (p q : Nat) (mass : total l = 2*p + 2*q) :
    nodes l + nodes (other l) ≤ p+q := by
  have := bothCosts l
  have ha := nodeBound l
  have hb := nodeBound (other l)
  omega

/-- The reduced-basis test propagates to the next two mediants.
The assumptions are the midpoint inequalities for the norm. -/
theorem cutoff (p q w a b : Nat) (pr : p ≤ w) (qr : q ≤ w)
    (mid₁ : 2*w ≤ a+q) (mid₂ : 2*w ≤ b+p) : w ≤ a ∧ w ≤ b := by omega

/-- If the two steps are feasible individually but their sum fails in a
coordinate, every integral combination with both coefficients positive fails. -/
theorem betweenRays (x r s i j : Int)
    (hr : 0 ≤ x+r) (hs : 0 ≤ x+s) (hw : x+r+s < 0)
    (hi : 1 ≤ i) (hj : 1 ≤ j) : x+i*r+j*s < 0 := by
  have hn : r < 0 := by omega
  have hm : s < 0 := by omega
  have h₁ := Int.mul_le_mul_of_nonpos_right hi (Int.le_of_lt hn)
  have h₂ := Int.mul_le_mul_of_nonpos_right hj (Int.le_of_lt hm)
  omega

/-- A local alternating sum for any nonempty chain of rays. -/
theorem chainEuler (r t p : Nat) (nonempty : 0 < r)
    (adj : t = p + (r-1)) : (r : Int) - t + p = 1 := by omega

end FourSpectrum

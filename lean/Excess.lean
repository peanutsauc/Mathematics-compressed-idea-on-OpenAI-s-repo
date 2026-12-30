import Std

/-! Length comparisons for the mixed window, telescoping and splitting.
    All ranks here are rational. No reduction functor is postulated. -/
set_option warningAsError true
namespace Excess

theorem compare (src tgt ker cok big small : Rat)
    (rank : src-ker = tgt-cok) (hk : ker ≤ big) (hc : small ≤ cok) :
    src-tgt ≤ big-small := by grind

theorem match_window (out inp e bo bi : Rat) (he : 0 ≤ e)
    (back : -out ≤ bo-e) (fwd : inp ≤ -bi) (same : bo = bi) :
    e ≤ out-inp ∧ inp ≤ out := by grind

def defect (x a b : Rat) := x-a-b

theorem split_cost (out low high inp x y e bo bi : Rat)
    (he : 0 ≤ e) (same : bo = bi)
    (back : -defect out low high ≤ bo-e)
    (fwd : defect inp x y ≤ -bi) :
    (low-x)+(high-y)+e ≤ out-inp := by
  have h := match_window _ _ _ _ _ he back fwd same
  unfold defect at *
  grind

theorem make_window (a b c d i j k l old new : Rat)
    (oldLen : a-b = c-d) (x : i-b = a-b+old)
    (y : j-d = c-d+new) (u : k = i-b) (v : l = j-d) :
    k-l = old-new := by grind

-- At the head of each suffix of the block list, the diagonal image
-- fits into the increment over the remaining suffix.
def triangular : Rat → List (Rat × Rat) → Prop
  | top, [] => 0 ≤ top
  | top, (diag,tail)::xs => diag+tail ≤ top ∧ triangular tail xs

theorem telescope (top : Rat) (xs : List (Rat × Rat)) (h : triangular top xs) :
    (xs.map Prod.fst).sum ≤ top := by
  induction xs generalizing top with
  | nil => exact h
  | cons x xs ih =>
    rcases x with ⟨d,t⟩
    rw [triangular] at h
    have e := ih t h.2
    simp only [List.map_cons, List.sum_cons]
    grind

theorem gain_nonneg (out top : Rat) (xs : List (Rat × Rat))
    (projection : top ≤ out) (h : triangular top xs) :
    0 ≤ out-(xs.map Prod.fst).sum := by
  have e := telescope _ _ h
  grind

inductive Split where
  | one (value : Rat)
  | pair (value : Rat) (left right : Split)

def Split.amount : Split → Rat
  | .one v | .pair v _ _ => v

def Split.costs : Split → List Rat
  | .one v => [v]
  | .pair _ a b => a.costs ++ b.costs

def Split.valid : Split → Prop
  | .one v => 0 ≤ v
  | .pair v a b => a.valid ∧ b.valid ∧ a.amount + b.amount ≤ v

theorem cost_sum (xs ys : List Rat) : (xs ++ ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp [Rat.zero_add]
  | cons x xs ih => rw [List.cons_append, List.sum_cons, ih, List.sum_cons, Rat.add_assoc]

theorem all_costs (t : Split) (h : t.valid) : t.costs.sum ≤ t.amount := by
  induction t with
  | one v => simp [Split.costs, Split.amount, Rat.add_zero]; exact Rat.le_refl
  | pair v a b l r =>
    rw [Split.valid] at h
    have x := l h.1
    have y := r h.2.1
    rw [Split.costs, cost_sum, Split.amount]
    grind

theorem nonneg (t : Split) (h : t.valid) : 0 ≤ t.amount := by
  induction t with
  | one v => exact h
  | pair v a b l r =>
    rw [Split.valid] at h
    have x := l h.1
    have y := r h.2.1
    rw [Split.amount]
    grind

theorem subinterval (t : Split) (h : t.valid) (x : Rat) (hx : x ∈ t.costs) :
    x ≤ t.amount := by
  induction t with
  | one v =>
    simp [Split.costs] at hx
    rw [Split.amount, hx]
    exact Rat.le_refl
  | pair v a b l r =>
    rw [Split.valid] at h
    rw [Split.costs, List.mem_append] at hx
    rw [Split.amount]
    rcases hx with p | p
    · have u := l h.1 p
      have w := nonneg b h.2.1
      grind
    · have u := r h.2.1 p
      have w := nonneg a h.1
      grind

end Excess

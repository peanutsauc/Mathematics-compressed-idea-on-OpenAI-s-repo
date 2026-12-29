import Std

/-!
Order arguments for minimizing a cost on cuts. Meet and join are
parameters. Costs are unit-scaled, and the nesting argument only
uses the comparisons supplied by strict level growth.
-/
set_option warningAsError true
namespace CutBalance
variable {A : Type}

def IsMin (f : A → Int) (x : A) : Prop := ∀ y, f x ≤ f y
def Submod (meet join : A → A → A) (f : A → Int) : Prop :=
  ∀ x y, f (meet x y) + f (join x y) ≤ f x + f y

theorem nested {meet join : A → A → A} {lo hi : A → Int} {u v : A}
    (sub : Submod meet join lo) (low : IsMin lo v) (high : IsMin hi u)
    (strict : meet u v ≠ u →
        lo u - lo (meet u v) < hi u - hi (meet u v)) :
    meet u v = u := by
  by_cases h : meet u v = u
  · exact h
  · have a := sub u v
    have b := low (join u v)
    have c := high (meet u v)
    have d := strict h
    omega

theorem new_minimizer {meet join : A → A → A} {old new : A → Int}
    {u v : A} (sub : Submod meet join old)
    (hu : IsMin old u) (hv : IsMin new v)
    (moves : new (join u v) - new v ≤ old (join u v) - old v) :
    IsMin new (join u v) := by
  intro w
  have a := sub u v
  have b := hu (meet u v)
  have c := hv w
  omega

-- The incoming excess dominates the average of nonnegative deficits.
-- Balanced on four cuts, each outgoing deficit must vanish.
theorem all_vanish (xs : List Int) (pos : ∀ x ∈ xs, 0 ≤ x)
    (small : xs.sum ≤ 0) : ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have tail : ∀ z ∈ xs, 0 ≤ z := fun z hz => pos z (by simp [hz])
    have px := pos x (by simp)
    rw [List.sum_cons] at small
    have total : 0 ≤ xs.sum := by
      clear ih small pos
      induction xs with
      | nil => simp
      | cons y ys h =>
        rw [List.sum_cons]
        exact Int.add_nonneg (tail y (by simp))
          (h (fun z hz => tail z (by simp [hz])))
    intro z hz
    rcases List.mem_cons.mp hz with eq | mem
    · omega
    · exact ih tail (by omega) z mem

-- One cell of the two-chain grid. The lower set containing
-- all predecessors meets the new principal rectangle above its rim.
theorem cell_bound {prior cell both after rim : Int}
    (valuation : prior + cell = both + after) (contains : rim ≤ both) :
    after - prior ≤ cell - rim := by
  omega

theorem zero_set {meet join : A → A → A} {f : A → Int}
    (sub : Submod meet join f) (pos : ∀ x, 0 ≤ f x)
    (u v : A) (hu : f u = 0) (hv : f v = 0) :
    f (meet u v) = 0 ∧ f (join u v) = 0 := by
  have := sub u v
  have a := pos (meet u v)
  have b := pos (join u v)
  omega

end CutBalance

import Std

/-! Finite order and degree arguments used in Chapters 34–35.
Each predicate occurrence can change the output. The metric and the
actions are abstract. The degree comparisons use rational units. -/
set_option warningAsError true
namespace Degree

inductive Formula (P U : Type) where
  | pred (p : P)
  | apply (u : U) (f : Formula P U)
  | both (f g : Formula P U)

variable {P U X : Type}

def interpret (pred : P → X) (op : U → X → X) (meet : X → X → X) :
    Formula P U → X
  | .pred p => pred p
  | .apply u f => op u (interpret pred op meet f)
  | .both f g => meet (interpret pred op meet f) (interpret pred op meet g)

def charge (c : P → Rat) : Formula P U → Rat
  | .pred p => c p
  | .apply _ f => charge c f
  | .both f g => charge c f + charge c g

theorem occurrence_bound (a b : P → X) (op : U → X → X)
    (meet : X → X → X) (D : X → X → Rat) (c : P → Rat)
    (atom : ∀ p, D (a p) (b p) ≤ c p)
    (unary : ∀ u x y, D (op u x) (op u y) ≤ D x y)
    (binary : ∀ x y z w, D (meet x z) (meet y w) ≤ D x y + D z w)
    (f : Formula P U) :
    D (interpret a op meet f) (interpret b op meet f) ≤ charge c f := by
  induction f with
  | pred p => exact atom p
  | apply u f ih => exact Rat.le_trans (unary u _ _) ih
  | both f g hf hg =>
    apply Rat.le_trans (binary _ _ _ _)
    rw [charge]
    grind

theorem rebate_vanishes (k q defect : Rat)
    (sep : defect ≤ k+q) (hk : k ≤ 0) (hq : q ≤ 0)
    (pos : 0 ≤ defect) : k = 0 ∧ q = 0 ∧ defect = 0 := by grind

theorem normalize_separation (x k q defect zA zB zAB : Rat)
    (base : zAB = zA+zB) (sep : x+defect ≤ k+q) :
    (x-zAB)+defect ≤ (k-zA)+(q-zB) := by grind

-- Same normalization in both terms, possibly different changes of lattice.
theorem two_modifications (whole x best zero left right : Rat)
    (lift : x ≤ best) :
    (whole+left-zero)-(best+right-zero) ≤ (whole+left)-(x+right) := by
  grind

theorem index_unchanged (gain x y : Rat) (order : x ≤ y) :
    x+gain ≤ y+gain := by grind

-- A zero-length quotient forces the original whole object to maximize.
theorem whole_lift (w y c mass : Rat)
    (null : mass = 0) (lb : c*mass ≤ w-y) : y ≤ w := by
  rw [null, show c*0 = 0 by grind] at lb
  grind

theorem image_gap (x y ix iy both common : Rat)
    (loss : ix-common ≤ x-both)
    (image : common ≤ iy)
    (nested : y ≤ both) : ix-iy ≤ x-y := by grind

end Degree

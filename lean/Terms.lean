import Std

/-! Transport of parenthesized terms when earlier distance tests have passed.
The carrier need not have associative addition. -/
set_option warningAsError true
namespace Terms

inductive Term (A : Type) where
  | atom (a : A)
  | scale (r : Rat) (t : Term A)
  | add (x y : Term A)

structure Model (A X : Type) where
  atom : A → X
  scale : Rat → X → X
  add : X → X → X
  dist : X → X → Rat

variable {A X Y : Type}

def eval (M : Model A X) : Term A → X
  | .atom a => M.atom a
  | .scale r t => M.scale r (eval M t)
  | .add u v => M.add (eval M u) (eval M v)

-- Each addition consumes a test on a pair of strictly smaller terms.
def Ready (M : Model A X) (N : Model A Y) : Term A → Prop
  | .atom _ => True
  | .scale r t => 0 ≤ r ∧ Ready M N t
  | .add u v => Ready M N u ∧ Ready M N v ∧
      N.dist (eval N u) (eval N v) = M.dist (eval M u) (eval M v)

theorem transfer (M : Model A X) (N : Model A Y) (G : X → Y)
    (atoms : ∀ a, G (M.atom a) = N.atom a)
    (radial : ∀ r x, 0 ≤ r → G (M.scale r x) = N.scale r (G x))
    (sum : ∀ x y, N.dist (G x) (G y) = M.dist x y →
        G (M.add x y) = N.add (G x) (G y))
    (t : Term A) (ok : Ready M N t) :
    G (eval M t) = eval N t := by
  induction t with
  | atom a => exact atoms a
  | scale r t ih =>
    obtain ⟨pos, h⟩ := ok
    rw [eval, eval, radial _ _ pos, ih h]
  | add u v hu hv =>
    obtain ⟨l, r, eq⟩ := ok
    have dist : N.dist (G (eval M u)) (G (eval M v)) =
        M.dist (eval M u) (eval M v) := by
      rw [hu l, hv r, eq]
    rw [eval, eval, sum _ _ dist, hu l, hv r]

-- Finite version of the weighted comparison. Store twice the energy.
def cost : List (Rat × Rat) → Rat
  | [] => 0
  | (w,d) :: rest => w*d^2 + cost rest

def positive : List (Rat × Rat) → Prop
  | [] => True
  | (w,_) :: rest => 0 < w ∧ positive rest

theorem weighted_square (w d : Rat) (hw : 0 < w) (hd : d ≠ 0) :
    0 < w*d^2 := by
  apply Rat.mul_pos hw
  by_cases pos : 0 < d
  · rw [show d^2 = d*d by grind]
    exact Rat.mul_pos pos pos
  · have neg : 0 < -d := by grind
    rw [show d^2 = (-d)*(-d) by grind]
    exact Rat.mul_pos neg neg

theorem nonneg (xs : List (Rat × Rat)) (hp : positive xs) :
    0 ≤ cost xs := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons p xs ih =>
    obtain ⟨w,d⟩ := p
    obtain ⟨hw,rest⟩ := hp
    have h := ih rest
    rw [cost]
    by_cases eq : d = 0
    · rw [eq, show w*(0:Rat)^2 = 0 by grind]
      grind
    · have hd := weighted_square w d hw eq
      grind

theorem atoms_exact (xs : List (Rat × Rat)) (hp : positive xs) (excess : Rat)
    (sign : 0 ≤ excess) (energy : cost xs + 2*excess ≤ (0:Rat)) :
    ∀ p ∈ xs, p.2 = 0 := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    obtain ⟨w,d⟩ := p
    obtain ⟨hw,rest⟩ := hp
    have h := nonneg xs rest
    rw [cost] at energy
    have eq : d = 0 := by
      by_cases e : d = 0
      · exact e
      · have hd := weighted_square w d hw e
        grind
    rw [eq, show w*(0:Rat)^2 = 0 by grind] at energy
    intro q hq
    rcases List.mem_cons.mp hq with hq | hq
    · rw [hq]
      exact eq
    · exact ih rest (by grind) q hq

theorem small_twist (d t R m r : Rat)
    (pair : t*m-t*R*d ≤ r) :
    2*t*m-(t*R)^2+(d-t*R)^2 ≤ d^2+2*r := by
  rw [show 2*t*m-(t*R)^2+(d-t*R)^2 = d^2+2*(t*m-t*R*d) by grind]
  grind

theorem recover_sum (u v pair d2 : Rat)
    (upper : u ≤ v) (lower : v ≤ pair)
    (polarize : d2 = u+v-2*pair) (nonnegative : 0 ≤ d2) :
    d2 = 0 := by grind

end Terms

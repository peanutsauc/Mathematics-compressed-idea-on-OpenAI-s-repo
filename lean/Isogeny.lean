import Std

/-!
# Local tests and coefficient changes for the companion curves
Integer identities and finite residue checks only.
-/
set_option warningAsError true

namespace Isogeny

def oddUnit (d u : Nat) : Prop :=
  (u * (u^2 + d^2)) % 16 = 2

instance (d u : Nat) : Decidable (oddUnit d u) := by
  unfold oddUnit
  infer_instance

theorem twistObstruction :
    ∀ u : Fin 16, u.val % 2 = 1 → ¬oddUnit 5 u.val := by
  decide

theorem baseRestriction :
    ∀ u : Fin 16, u.val % 2 = 1 → oddUnit 1 u.val → u.val % 4 = 1 := by
  decide

theorem slopeChoice (v : Int) :
    ¬(16 ∣ v - 4 ∧ 16 ∣ v + 4) := by omega

theorem halfPoint (x b : Int) :
    (3*x^2+b)^2 - 8*x*(x^3+b*x) = (x^2-b)^2 := by grind

theorem generatorImage :
    (5^2+100 : Int)*4 = 25*(4*5) ∧
    (25 : Int)*(5^2-100) = -75*5^2 := by decide

theorem primitiveImage (m a : Int) (h : m*a = 1 ∨ m*a = -1) :
    m = 1 ∨ m = -1 := by
  have hm : m.natAbs * a.natAbs = 1 := by
    rw [← Int.natAbs_mul]
    rcases h with h | h <;> rw [h] <;> decide
  have bd := Nat.eq_one_of_mul_eq_one_right hm
  omega

/-- omega and h are rational placeholders for the two positive sizes. -/
theorem rankOneFactors (omega h : Rat) :
    (omega/2) * (h/2) * (2*4) / 2^2 = omega*h*(2*4)/4^2 := by
  grind

theorem rankZeroFactors (omega : Rat) :
    (omega/2) * 4 / 4^2 = omega * 2 / 4^2 := by
  grind

end Isogeny

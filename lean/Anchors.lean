import Std

/-!
# Exact steps for the two reference curves
The residue arguments use bounded representatives. No analytic
or Selmer comparison is an axiom of this file.
-/
set_option warningAsError true

namespace Anchors

theorem translateRoot (x e d : Int) (root : e^3 - d^2*e = 0) :
    x^3 - d^2*x - (x+e)*(x-e)^2 =
      (e*(x-e) + (3*e^2-d^2))*(x-e) := by
  grind

theorem isogeny (x b y : Int) (curve : y^2 = x^3 + b*x) :
    y^2*(x^2-b)^2 =
      x*((x^2+b)^3 - 4*b*x^2*(x^2+b)) := by
  grind

theorem shiftedDuplication (t c b : Int) :
    (3*t^2+2*c*t+b)^2 - 4*(t^3+c*t^2+b*t)*(c+2*t) =
    (t^2-b)^2 := by
  grind

theorem fiveStep :
    ∀ u w : Fin 5, w.val^2 % 5 = 2*u.val^4 % 5 → u.val = 0 ∧ w.val = 0 := by
  decide

theorem noTwo (u v w z : Fin 5) (primitive : u.val ≠ 0 ∨ v.val ≠ 0)
    (first : w.val^2 % 5 = 2*u.val^4 % 5)
    (second : z.val^2 % 5 = 2*v.val^4 % 5) : False := by
  have a := (fiveStep u w first).1
  have b := (fiveStep v z second).1
  omega

theorem noTen :
    ∀ u v : Fin 5, (u.val ≠ 0 ∨ v.val ≠ 0) →
      (u.val^4+v.val^4) % 5 ≠ 0 := by
  decide

def square3 (x : Nat) : Prop := x % 3 = 0 ∨ x % 3 = 1
def square8 (x : Nat) : Prop := x % 8 = 0 ∨ x % 8 = 1 ∨ x % 8 = 4
instance (x : Nat) : Decidable (square3 x) := by unfold square3; infer_instance
instance (x : Nat) : Decidable (square8 x) := by unfold square8; infer_instance

theorem threeTest : ∀ a b : Fin 3,
    square3 (a.val^2+5*b.val^2) → square3 (a.val^2+b.val^2) → b.val = 0 := by
  decide

theorem eightTest : ∀ a b : Fin 8,
    (a.val%2 = 1 ∨ b.val%2 = 1) →
    square8 (a.val^2+5*b.val^2) → square8 (a.val^2+3*b.val^2) →
    b.val%4 = 0 := by
  decide

theorem heightInput (a b : Nat) (pos : 0 < b)
    (h3 : b%3 = 0) (h4 : b%4 = 0) (h : 5*b^2 < a^2) :
    720 < a^2 := by
  have hb : 12 ≤ b := by omega
  have k := Nat.mul_le_mul hb hb
  rw [Nat.pow_two] at h
  omega

theorem primitiveIndex (H H₀ : Rat) (m : Nat) (hm : 0 < m)
    (lo : 15/16 < H) (hi : H₀ < 15/4) (scale : H₀ = (m:Rat)^2 * H) :
    m = 1 := by
  apply Classical.byContradiction
  intro h
  have lower : 2 ≤ m := by omega
  have sq : (4:Rat) ≤ (m:Rat)^2 := by
    rw [← Rat.natCast_pow]
    exact Rat.natCast_le_natCast.mpr (show 4 ≤ m^2 by
      rw [Nat.pow_two]
      exact Nat.mul_le_mul lower lower)
  have hpos : (0:Rat) ≤ H := by grind
  have big := Rat.mul_le_mul_of_nonneg_right sq hpos
  grind

theorem derivativeInterval (J err : Rat)
    (l : 8/9 < 2*J) (u : J < 13/8)
    (a : -(20/27) < err) (b : err < 20/27) :
    0 < 2*J+err ∧ 2*J+err < 4 := by
  grind

theorem squareWindow (k : Nat) (pos : 0 < k^2) (hi : k^2 < 4) :
    k = 1 := by
  apply Classical.byContradiction
  intro h
  have ne : k ≠ 0 := by intro this; simp [this] at pos
  have h2 : 2 ≤ k := by omega
  have ge := Nat.mul_le_mul h2 h2
  rw [Nat.pow_two] at hi
  omega

theorem calibratedSquare (L period height : Rat) (k : Nat)
    (lower : 0 < L) (upper : L < 4)
    (per : 11/5 < period) (ht : 15/16 < height)
    (eq : 2*L = (k:Rat)^2 * (period*height)) : k = 1 := by
  have posH : 0 ≤ height := by grind
  have p : 11 ≤ 5*period := by grind
  have ph := Rat.mul_le_mul_of_nonneg_right p posH
  have vol : 2 < period * height := by grind
  apply squareWindow k
  · have nz : k ≠ 0 := by
      intro zero
      subst k
      have z : ((0:Nat):Rat) = 0 := rfl
      rw [z] at eq
      grind
    exact Nat.pow_pos (by omega)
  · apply Classical.byContradiction
    intro h
    have sq : (4:Rat) ≤ (k:Rat)^2 := by
      rw [← Rat.natCast_pow]
      exact Rat.natCast_le_natCast.mpr (show 4 ≤ k^2 by omega)
    have big := Rat.mul_le_mul_of_nonneg_right sq
      (show 0 ≤ period*height by grind)
    grind

end Anchors

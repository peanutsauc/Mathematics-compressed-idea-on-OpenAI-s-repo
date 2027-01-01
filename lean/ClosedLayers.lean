import Std

/-! The order-theoretic part of the sparse insertion theorem. -/
set_option warningAsError true
namespace Curve.ClosedLayers

variable {X : Type} (E : X → X → Prop)

inductive Path (E : X → X → Prop) : X → X → Prop where
  | here (x) : Path E x x
  | step {x y z} : Path E x y → E y z → Path E x z

def Rising (k : X → Nat) : Prop := ∀ x y, E x y → k x ≤ k y
def Closed (S : X → Prop) : Prop := ∀ x y, E x y → S x → S y
def Connected : Prop := ∀ x y, Path E x y

theorem along {k : X → Nat} (h : Rising E k) {x y} (p : Path E x y) : k x ≤ k y := by
  induction p with
  | here => exact Nat.le_refl _
  | step _ e ih => exact Nat.le_trans ih (h _ _ e)

theorem flat {k : X → Nat} (h : Rising E k) (c : Connected E) (x y) : k x = k y :=
  Nat.le_antisymm (along E h (c x y)) (along E h (c y x))

theorem layer {k : X → Nat} (h : Rising E k) (t : Nat) :
    Closed E (fun x => t < k x) := by
  intro x y e a
  exact Nat.lt_of_lt_of_le a (h x y e)

open Classical in
noncomputable def indicator (S : X → Prop) (x : X) : Nat := if S x then 1 else 0

theorem risingIndicator {S : X → Prop} (h : Closed E S) : Rising E (indicator S) := by
  intro x y e
  by_cases hx : S x
  · simp [indicator, hx, h x y e hx]
  · simp [indicator, hx]

theorem sharp (h : ¬ Connected E) : ∃ k, Rising E k ∧ ∃ x y, k x ≠ k y := by
  unfold Connected at h
  obtain ⟨x, hx⟩ := Classical.not_forall.mp h
  obtain ⟨y, hy⟩ := Classical.not_forall.mp hx
  have cl : Closed E (Path E x) := fun _ _ e p => Path.step p e
  refine ⟨indicator (Path E x), risingIndicator E cl, x, y, ?_⟩
  have hx0 : Path E x x := Path.here x
  simp [indicator, hy, hx0]

def wt (k : X → Nat) : List X → Nat
  | [] => 0
  | x::xs => k x + wt k xs

theorem wtAdd (f g : X → Nat) (xs : List X) :
    wt (fun x => f x + g x) xs = wt f xs + wt g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [wt, ih]; omega

def layers (k : X → Nat) (xs : List X) : Nat → Nat
  | 0 => 0
  | t+1 => layers k xs t + wt (fun x => if t < k x then 1 else 0) xs

theorem truncated (k : X → Nat) (xs : List X) (t : Nat) :
    layers k xs t = wt (fun x => min (k x) t) xs := by
  induction t with
  | zero =>
    induction xs with
    | nil => rfl
    | cons x xs ih => simp only [layers, wt, Nat.min_zero] at *; omega
  | succ t ih =>
    have eq : (fun x => min (k x) (t+1)) =
        (fun x => min (k x) t + (if t < k x then 1 else 0)) := by
      funext x
      split <;> omega
    rw [layers, ih, eq, wtAdd]

theorem allLayers (k : X → Nat) (xs : List X) (t : Nat) (large : ∀ x, k x ≤ t) :
    layers k xs t = wt k xs := by
  have h : (fun x => min (k x) t) = k := funext fun x => Nat.min_eq_left (large x)
  rw [truncated, h]

theorem divisible {k : X → Nat} (h : Rising E k) (c : Connected E)
    (x : X) (xs : List X) : xs.length ∣ wt k xs := by
  refine ⟨k x, ?_⟩
  induction xs with
  | nil => simp [wt]
  | cons y ys ih =>
    rw [wt, ih, List.length_cons, Nat.succ_mul, flat E h c y x, Nat.add_comm]

end Curve.ClosedLayers

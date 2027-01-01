import Std

/-! Integer congruences for the error sequence of two observations.
    The leading coefficient is one. Cancellation by the constant term
    is only required at the modulus currently being tested. -/
set_option warningAsError true
namespace Gln.UnitWindows

def middle : List Int → (Nat → Int) → Nat → Int
  | [], _, _ => 0
  | b :: cs, x, j => b * x j + middle cs x (j+1)

def Recurs (a : Int) (cs : List Int) (x : Nat → Int) : Prop :=
  ∀ i, a * x i + middle cs x (i+1) + x (i+cs.length+1) = 0

def Cancels (m a : Int) : Prop := ∀ y, m ∣ a*y → m ∣ y

def Window (P : Nat → Prop) (d i : Nat) : Prop :=
  ∀ j, i ≤ j → j < i+d → P j

theorem times {m y : Int} (h : m ∣ y) (b : Int) : m ∣ b*y := by
  obtain ⟨z, rfl⟩ := h
  exact ⟨b*z, by rw [← Int.mul_assoc, Int.mul_comm b m, Int.mul_assoc]⟩

theorem middle_dvd (m : Int) (cs : List Int) (x : Nat → Int) (i : Nat)
    (h : Window (fun j => m ∣ x j) cs.length i) : m ∣ middle cs x i := by
  induction cs generalizing i with
  | nil => exact ⟨0, (Int.mul_zero m).symm⟩
  | cons b cs ih =>
    simp only [List.length_cons] at h
    exact Int.dvd_add (times (h i (by omega) (by omega)) b)
      (ih (i+1) fun j l r => h j (by omega) (by omega))

theorem cancel_sum {m a b c : Int} (h : a+b+c = 0)
    (hb : m ∣ b) (hc : m ∣ c) : m ∣ a := by
  rw [show a = -(b+c) by omega]
  exact Int.dvd_neg.mpr (Int.dvd_add hb hc)

theorem shift {m a : Int} {cs : List Int} {x : Nat → Int}
    (recurs : Recurs a cs x) (unit : Cancels m a) (i : Nat) :
    Window (fun j => m ∣ x j) (cs.length+1) i ↔
    Window (fun j => m ∣ x j) (cs.length+1) (i+1) := by
  constructor
  · intro seen j l r
    by_cases last : j = i+cs.length+1
    · subst j
      apply cancel_sum (b := a * x i) (c := middle cs x (i+1))
      · have := recurs i
        omega
      · exact times (seen i (by omega) (by omega)) _
      · exact middle_dvd m cs x (i+1) fun k u v => seen k (by omega) (by omega)
    · exact seen j (by omega) (by omega)
  · intro seen j l r
    by_cases first : j = i
    · subst j
      exact unit _ (cancel_sum (recurs i)
        (middle_dvd m cs x (i+1) fun k u v => seen k u (by omega))
        (seen _ (by omega) (by omega)))
    · exact seen j (by omega) (by omega)

variable {P : Nat → Prop} {d : Nat}

def Reversible (P : Nat → Prop) (d : Nat) : Prop :=
  ∀ i, Window P d i ↔ Window P d (i+1)

theorem origin (h : Reversible P d) (i : Nat) :
    Window P d 0 ↔ Window P d i := by
  induction i with
  | zero => rfl
  | succ i ih => exact ih.trans (h i)

theorem everywhere (h : Reversible P d) (pos : 0 < d) {i : Nat}
    (w : Window P d i) : ∀ j, P j := by
  intro j
  exact (origin h j).mp ((origin h i).mpr w) j (Nat.le_refl _) (by omega)

theorem fromBlock {m a : Int} {cs : List Int} {x : Nat → Int}
    (recurs : Recurs a cs x) (unit : Cancels m a) (i : Nat)
    (w : Window (fun j => m ∣ x j) (cs.length+1) i) : ∀ j, m ∣ x j :=
  everywhere (shift recurs unit) (by omega) w

/-- The starting point of the good block may vary with precision. -/
theorem exactOfBlocks {α : Type} (x y : Nat → α) (close : Nat → α → α → Prop)
    (sep : ∀ a b, (∀ k, close k a b) → a = b) (pos : 0 < d)
    (rev : ∀ k, Reversible (fun j => close k (x j) (y j)) d)
    (blocks : ∀ k, ∃ i, Window (fun j => close k (x j) (y j)) d i) : x = y := by
  funext j
  apply sep
  intro k
  obtain ⟨_, w⟩ := blocks k
  exact everywhere (rev k) pos w j

/-- A counterexample to dropping cancellation. -/
example : Recurs (-3) [] (fun i => 3^i) := by
  intro i
  simp only [middle, List.length_nil, Nat.add_zero, Int.pow_succ]
  omega

example : ¬ Cancels 3 (-3) := by
  intro h
  have t := h 1 (by decide)
  exact (by decide : ¬ (3 : Int) ∣ 1) t

end Gln.UnitWindows

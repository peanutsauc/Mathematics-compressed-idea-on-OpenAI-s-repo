import Std

/-! Minimum total displacement of integer thresholds.
    The final edge test implies every previous edge test along a path. -/
set_option warningAsError true
namespace ThresholdCost

def dist (x y : Nat) := (x-y)+(y-x)

def cost (l x : Nat → Nat) : Nat → Nat
  | 0 => dist (l 0) (x 0)
  | j+1 => dist (l (j+1)) (x (j+1)) + cost l x j

def best (l : Nat → Nat) : Nat → Nat → Nat
  | 0, z => dist (l 0) z
  | j+1, z => dist (l (j+1)) z + min (best l j z) (best l j (z-1))

def path (x : Nat → Nat) (j : Nat) :=
  ∀ i, i < j → x i ≤ x (i+1) ∧ x (i+1) ≤ x i+1

def allowed (x : Nat → Nat) (D k j : Nat) :=
  path x j ∧ ∀ i, i ≤ j → x i ≤ k ∧ i+k ≤ D+x i

theorem restrict (x : Nat → Nat) (j : Nat) (h : path x (j+1)) :
    path x j := fun i hi => h i (by omega)

theorem final_test (D k j : Nat) (x : Nat → Nat) (h : path x j)
    (cap : x j ≤ k) (edge : j+k ≤ D+x j) : allowed x D k j := by
  induction j with
  | zero =>
    refine ⟨h, ?_⟩
    intro i hi
    have e : i = 0 := by omega
    rw [e]
    exact ⟨cap,edge⟩
  | succ j ih =>
    have s := h j (by omega)
    have e := ih (restrict x j h) (by omega) (by omega)
    refine ⟨h, ?_⟩
    intro i hi
    by_cases he : i = j+1
    · rw [he]
      exact ⟨cap,edge⟩
    · exact e.2 i (by omega)

theorem lower (l x : Nat → Nat) (j : Nat) (h : path x j) :
    best l j (x j) ≤ cost l x j := by
  induction j with
  | zero => exact Nat.le_refl _
  | succ j ih =>
    have s := h j (by omega)
    have e := ih (restrict x j h)
    rw [best, cost]
    by_cases same : x (j+1) = x j
    · rw [same]; omega
    · have p : x (j+1) - 1 = x j := by omega
      rw [p]
      omega

theorem local_cost (l x y : Nat → Nat) (j : Nat)
    (he : ∀ i, i ≤ j → x i = y i) : cost l x j = cost l y j := by
  induction j with
  | zero => rw [cost, cost, he 0 (by omega)]
  | succ j ih =>
    rw [cost, cost, he (j+1) (by omega), ih (fun i h => he i (by omega))]

theorem extend (l x : Nat → Nat) (j z : Nat) (hx : path x j)
    (a : x j ≤ z) (b : z ≤ x j + 1) :
    ∃ y, path y (j+1) ∧ y (j+1) = z ∧
      cost l y (j+1) = dist (l (j+1)) z + cost l x j := by
  let y := fun i => if i = j+1 then z else x i
  have last : y (j+1) = z := by simp [y]
  have prev : ∀ i, i ≤ j → y i = x i := by
    intro i hi
    simp [y, show i ≠ j+1 by omega]
  refine ⟨y, ?_, last, ?_⟩
  · intro i hi
    by_cases e : i = j
    · rw [e, last, prev j (by omega)]
      exact ⟨a,b⟩
    · rw [prev i (by omega), prev (i+1) (by omega)]
      exact hx i (by omega)
  · rw [cost, last, local_cost l y x j prev]

theorem attain (l : Nat → Nat) (j z : Nat) :
    ∃ x, path x j ∧ x j = z ∧ cost l x j = best l j z := by
  induction j generalizing z with
  | zero => exact ⟨fun _ => z, fun i h => by omega, rfl, rfl⟩
  | succ j ih =>
    by_cases h : best l j z ≤ best l j (z-1)
    · obtain ⟨x,hx,e,c⟩ := ih z
      obtain ⟨y,hy,t,v⟩ := extend l x j z hx (by omega) (by omega)
      refine ⟨y,hy,t,?_⟩
      rw [best, v, c, Nat.min_eq_left h]
    · obtain ⟨x,hx,e,c⟩ := ih (z-1)
      obtain ⟨y,hy,t,v⟩ := extend l x j z hx (by omega) (by omega)
      refine ⟨y,hy,t,?_⟩
      rw [best, v, c, Nat.min_eq_right (by omega)]

theorem optimum (l : Nat → Nat) (D k j z : Nat) (cap : z ≤ k)
    (edge : j+k ≤ D+z) :
    ∃ x, allowed x D k j ∧ x j = z ∧ cost l x j = best l j z ∧
      ∀ y, allowed y D k j → y j = z → cost l x j ≤ cost l y j := by
  obtain ⟨x,hx,e,c⟩ := attain l j z
  refine ⟨x, final_test D k j x hx (by omega) (by omega), e, c, ?_⟩
  intro y hy eq
  rw [c, ← eq]
  exact lower l y j hy.1

theorem budget_iff (l : Nat → Nat) (D k j b : Nat) :
    (∃ x, allowed x D k j ∧ cost l x j ≤ b) ↔
    ∃ z, z ≤ k ∧ j+k ≤ D+z ∧ best l j z ≤ b := by
  constructor
  · rintro ⟨x,h,p⟩
    have e := h.2 j (by omega)
    exact ⟨x j,e.1,e.2,Nat.le_trans (lower l x j h.1) p⟩
  · rintro ⟨z,h,e,p⟩
    obtain ⟨x,hx,_,eq,_⟩ := optimum l D k j z h e
    exact ⟨x,hx,by omega⟩

end ThresholdCost

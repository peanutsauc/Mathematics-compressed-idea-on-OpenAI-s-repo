import Std

/-! Integer envelopes on sequences. All statements are prefix-local, so a
finite table can be extended arbitrarily outside the indices in use. -/
set_option warningAsError true
namespace Ramps

def ramp (l : Nat → Nat) : Nat → Nat
  | 0 => l 0
  | j+1 => min (l (j+1)) (ramp l j + 1)

def repair (l : Nat → Nat) (J k j : Nat) :=
  max (ramp l j) (j+k-J)

def relaxed (l : Nat → Nat) (n b : Nat) :=
  ∀ i, i ≤ n → l n + i ≤ l i + n + b

theorem below (l : Nat → Nat) (n : Nat) : ramp l n ≤ l n := by
  cases n with
  | zero => exact Nat.le_refl _
  | succ n => rw [ramp]; omega

theorem step (l : Nat → Nat) (n : Nat) : ramp l (n+1) ≤ ramp l n + 1 := by
  rw [ramp]
  omega

theorem rising (l : Nat → Nat) (n : Nat) (h : l n ≤ l (n+1)) :
    ramp l n ≤ ramp l (n+1) := by
  have e := below l n
  rw [ramp]
  omega

theorem extremal (l x : Nat → Nat) (n : Nat)
    (hl : ∀ j, j ≤ n → x j ≤ l j)
    (hx : ∀ j, j < n → x (j+1) ≤ x j + 1) : x n ≤ ramp l n := by
  induction n with
  | zero => exact hl 0 (by omega)
  | succ n ih =>
    have e := ih (fun j hj => hl j (by omega)) (fun j hj => hx j (by omega))
    have a := hl (n+1) (by omega)
    have b := hx n (by omega)
    rw [ramp]
    omega

theorem reach (l : Nat → Nat) (i n : Nat) (h : i ≤ n) :
    ramp l n + i ≤ l i + n := by
  induction n with
  | zero =>
    have e : i = 0 := by omega
    rw [e, ramp]; omega
  | succ n ih =>
    by_cases eq : i = n+1
    · rw [eq]
      have u := below l (n+1)
      omega
    · have u := ih (by omega)
      have v := step l n
      omega

theorem contact (l : Nat → Nat) (n : Nat) :
    ∃ i, i ≤ n ∧ ramp l n + i = l i + n := by
  induction n with
  | zero => exact ⟨0, by omega, rfl⟩
  | succ n ih =>
    obtain ⟨j,h,e⟩ := ih
    rw [ramp]
    by_cases g : l (n+1) ≤ ramp l n + 1
    · exact ⟨n+1, by omega, by omega⟩
    · exact ⟨j, by omega, by omega⟩

theorem gap (l : Nat → Nat) (n b : Nat) :
    relaxed l n b ↔ l n ≤ ramp l n + b := by
  constructor
  · intro h
    obtain ⟨i,hi,e⟩ := contact l n
    have z := h i hi
    omega
  · intro h i hi
    have e := reach l i n hi
    omega

theorem increments (l : Nat → Nat) (J k n : Nat) (h : l n ≤ l (n+1)) :
    repair l J k n ≤ repair l J k (n+1) ∧
    repair l J k (n+1) ≤ repair l J k n + 1 := by
  have e := rising l n h
  have g := step l n
  unfold repair
  omega

theorem edge (l : Nat → Nat) (J k n : Nat) :
    n+k ≤ J + repair l J k n := by
  unfold repair
  omega

theorem bounded (l : Nat → Nat) (J k n : Nat) (hi : n < J) (hk : l n ≤ k) :
    repair l J k n ≤ k := by
  have e := below l n
  unfold repair
  omega

theorem distance (l : Nat → Nat) (J k n b : Nat)
    (slope : relaxed l n b) (last : n+k ≤ J + l n + b) :
    l n ≤ repair l J k n + b ∧ repair l J k n ≤ l n + b := by
  have a := (gap l n b).mp slope
  have u := below l n
  unfold repair
  omega

theorem exact_repair (l : Nat → Nat) (J k n : Nat)
    (slope : relaxed l n 0) (last : n+k ≤ J + l n) :
    repair l J k n = l n := by
  have e := distance l J k n 0 slope (by omega)
  omega

-- Exact integer minimax repair, a refinement for this textbook.
-- For the case without extra outputs one can take boundary = J+k.
def fit (l : Nat → Nat) (boundary k b i : Nat) :=
  max (min k (ramp l i + b)) (i+k-boundary)

def feasible (x l : Nat → Nat) (J boundary k b : Nat) :=
  (∀ i, i < J → x i ≤ k ∧ i+k ≤ boundary+x i ∧
    x i ≤ l i+b ∧ l i ≤ x i+b) ∧
  (∀ i, i+1 < J → x i ≤ x (i+1) ∧ x (i+1) ≤ x i+1)

theorem fit_point (l : Nat → Nat) (D k b i : Nat) (h : i ≤ D)
    (hk : l i ≤ k) (hr : relaxed l i (2*b))
    (he : i+k ≤ D+l i+b) :
    fit l D k b i ≤ k ∧ i+k ≤ D+fit l D k b i ∧
    fit l D k b i ≤ l i+b ∧ l i ≤ fit l D k b i+b := by
  have a := below l i
  have z := (gap l i (2*b)).mp hr
  unfold fit
  omega

theorem fit_step (l : Nat → Nat) (D k b i : Nat) (h : l i ≤ l (i+1)) :
    fit l D k b i ≤ fit l D k b (i+1) ∧
      fit l D k b (i+1) ≤ fit l D k b i+1 := by
  have a := rising l i h
  have z := step l i
  unfold fit
  omega

theorem chain (x : Nat → Nat) (i j : Nat) (h : i ≤ j)
    (hx : ∀ n, n < j → x (n+1) ≤ x n + 1) :
    x j + i ≤ x i + j := by
  induction j with
  | zero =>
    have e : i = 0 := by omega
    rw [e]; omega
  | succ j ih =>
    by_cases u : i = j+1
    · rw [u]; omega
    · have a := ih (by omega) (fun n hn => hx n (by omega))
      have z := hx j (by omega)
      omega

theorem sharp (l : Nat → Nat) (J D k b : Nat) (size : J ≤ D)
    (bound : ∀ j, j < J → l j ≤ k)
    (rise : ∀ i, i+1 < J → l i ≤ l (i+1)) :
    (∃ x, feasible x l J D k b) ↔
      ∀ j, j < J → relaxed l j (2*b) ∧ j+k ≤ D+l j+b := by
  constructor
  · rintro ⟨x, hx, hs⟩ j hj
    have a := hx j hj
    refine ⟨?_, by omega⟩
    intro i hi
    have z := hx i (by omega)
    have w := chain x i j hi (fun n hn => (hs n (by omega)).2)
    omega
  · intro h
    refine ⟨fit l D k b, ?_, ?_⟩
    · intro i hi
      exact fit_point l D k b i (by omega) (bound i hi) (h i hi).1 (h i hi).2
    · intro i hi
      exact fit_step l D k b i (rise i hi)

end Ramps

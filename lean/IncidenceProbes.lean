import Std

/-! Weighted probe designs. The input is a finite incidence table with
    constant column size and two distinct pair counts. Projective points
    and hyperplanes are the example in the text. -/
set_option warningAsError true
namespace Gln.Incidence

def total {I : Type} (xs : List I) (f : I → Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: tail => f x + total tail f

variable {I H : Type}

theorem add (xs : List I) (f g : I → Nat) :
    total xs (fun i => f i + g i) = total xs f + total xs g := by
  induction xs with
  | nil => rfl
  | cons i xs ih => simp only [total, ih]; omega

theorem mul (xs : List I) (f : I → Nat) (n : Nat) :
    total xs (fun i => f i * n) = total xs f * n := by
  induction xs with
  | nil => simp [total]
  | cons i xs ih => simp only [total, ih, Nat.add_mul]

theorem commute (xs : List I) (ys : List H) (f : I → H → Nat) :
    total xs (fun i => total ys (f i)) = total ys (fun h => total xs (fun i => f i h)) := by
  induction xs with
  | nil =>
    change 0 = total ys (fun _ => 0)
    induction ys with
    | nil => rfl
    | cons j ys ih => rw [total, ← ih]
  | cons i xs ih =>
    simp only [total, ih]
    exact (add ys (f i) (fun h => total xs (fun j => f j h))).symm

theorem equalOfLe (xs : List I) (f g : I → Nat) (le : ∀ i ∈ xs, f i ≤ g i)
    (eq : total xs f = total xs g) : ∀ i ∈ xs, f i = g i := by
  induction xs with
  | nil => simp
  | cons i xs ih =>
    have l := le i List.mem_cons_self
    have rest : ∀ j ∈ xs, f j ≤ g j := fun j m => le j (List.mem_cons_of_mem _ m)
    have small : total xs f ≤ total xs g := by
      clear ih eq le
      induction xs with
      | nil => exact Nat.le_refl _
      | cons j ys step =>
        exact Nat.add_le_add (rest j List.mem_cons_self)
          (step fun a m => rest a (List.mem_cons_of_mem _ m))
    simp only [total] at eq
    intro j m
    rcases List.mem_cons.mp m with rfl | m
    · omega
    · exact ih rest (by omega) j m

def load (X : List I) (A : H → I → Nat) (w : I → Nat) (h : H) :=
  total X (fun i => A h i * w i)

theorem allLoads (X : List I) (hs : List H) (A : H → I → Nat) (w : I → Nat)
    (r : Nat) (reg : ∀ i, total hs (fun h => A h i) = r) :
    total hs (load X A w) = total X w * r := by
  unfold load
  rw [commute hs X (fun h i => A h i * w i)]
  simp only [mul, reg]
  rw [← mul]
  simp only [Nat.mul_comm r]

theorem pencil [DecidableEq I] (X : List I) (hs : List H) (A : H → I → Nat)
    (w : I → Nat) (i : I) (u v : Nat)
    (pairs : ∀ j, total hs (fun h => A h i * A h j) = u + if i = j then v else 0) :
    total hs (fun h => A h i * load X A w h) =
      total X w * u + total X (fun j => if i = j then w j else 0) * v := by
  have distribute (h : H) :
      A h i * load X A w h = total X (fun j => A h i * A h j * w j) := by
    unfold load
    induction X with
    | nil => simp [total]
    | cons j xs ih => simp only [total, Nat.mul_add, ih, Nat.mul_assoc]
  simp only [distribute]
  rw [commute hs X (fun h j => A h i * A h j * w j)]
  simp only [mul, pairs]
  clear distribute
  induction X with
  | nil => simp [total]
  | cons j xs ih =>
    simp only [total]
    rw [ih, Nat.add_mul, Nat.add_mul, Nat.add_mul]
    split <;> simp only [Nat.zero_mul, Nat.add_zero, Nat.mul_comm u, Nat.mul_comm v] <;> omega

theorem single [DecidableEq I] (X : List I) (w : I → Nat) (i : I) (nd : X.Nodup) :
    total X (fun j => if i = j then w j else 0) = if i ∈ X then w i else 0 := by
  induction X with
  | nil => simp [total]
  | cons j xs ih =>
    obtain ⟨out, tail⟩ := List.nodup_cons.mp nd
    rw [total, ih tail]
    by_cases e : i = j
    · subst j; simp [out]
    · simp [e]

/-- If two allocations of equal mass have ordered loads everywhere, they
    coincide. This includes the uniqueness of an attainable uniform optimum. -/
theorem rigid [DecidableEq I] (X : List I) (hs : List H) (A : H → I → Nat)
    (w z : I → Nat) (r u v : Nat) (nd : X.Nodup) (pos : 0 < v)
    (reg : ∀ i, total hs (fun h => A h i) = r)
    (pairs : ∀ i j, total hs (fun h => A h i * A h j) = u + if i = j then v else 0)
    (mass : total X w = total X z)
    (cap : ∀ h, load X A w h ≤ load X A z h) : ∀ i ∈ X, w i = z i := by
  have eq := equalOfLe hs _ _ (fun h _ => cap h)
    (by rw [allLoads X hs A w r reg, allLoads X hs A z r reg, mass])
  intro i mem
  have pc : total hs (fun h => A h i * load X A w h) =
            total hs (fun h => A h i * load X A z h) := by
    clear reg pairs
    induction hs with
    | nil => rfl
    | cons h hs ih =>
      rw [total, total, eq h List.mem_cons_self, ih (fun j m => eq j (List.mem_cons_of_mem _ m))]
  rw [pencil X hs A w i u v (pairs i), pencil X hs A z i u v (pairs i),
    single X w i nd, single X z i nd, if_pos mem, if_pos mem, mass] at pc
  exact Nat.eq_of_mul_eq_mul_right pos (Nat.add_left_cancel pc)

end Gln.Incidence

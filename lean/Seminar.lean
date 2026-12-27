import Std

/-!
# Tensor Geometry and Arithmetic Cohomology
Each numbered block comes from the matching lesson in textbook/Book.md.
Regenerate with python textbook/sync_lean.py --write.
These lemmas isolate the stated formal steps and examples.
-/

set_option warningAsError true

namespace Seminar

-- 1.1  A minor obstructs a pairing
def outer (a b : Bool → Int) (i j : Bool) := a i * b j

theorem outerMinor (a b : Bool → Int) :
    outer a b false false * outer a b true true =
    outer a b false true * outer a b true false := by
  unfold outer
  grind

example : ¬ ∃ a b, ∀ i j,
    outer a b i j = if i = j then 1 else 0 := by
  rintro ⟨a, b, h⟩
  have eq := outerMinor a b
  simp [h] at eq

-- 1.2  One projection of a triangle
def span3 (a b c : Int) : Nat :=
  (max (max a b) c - min (min a b) c).natAbs

theorem projectedWalk (a b c : Int) :
    (a-b).natAbs + (b-c).natAbs + (c-a).natAbs =
      2 * span3 a b c := by
  unfold span3
  omega

example : (0-52 : Int).natAbs + (52-135 : Int).natAbs +
    (135-0 : Int).natAbs = 270 := by
  rw [projectedWalk]
  decide

-- 1.3  The missing square
def cutGap (a b c d : Int) : Int :=
  (a*a+c*c)*(b*b+d*d) - (a*b+c*d)^2

theorem gapSquare (a b c d : Int) :
    cutGap a b c d = (a*d-b*c)^2 := by
  unfold cutGap
  grind

example : cutGap 2 1 1 1 = 1 := by
  rw [gapSquare]
  decide

-- 2.1  Comparing two depths
def odds (p k : Nat) : Nat := p^k

theorem deeper (p i j : Nat) (hp : 1 < p) (h : i < j) :
    2 * odds p i * (odds p j + 1) <
    2 * odds p j * (odds p i + 1) := by
  have lt : odds p i < odds p j := Nat.pow_lt_pow_right hp h
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_one, Nat.mul_one]
  rw [Nat.mul_right_comm 2 (odds p i) (odds p j)]
  omega

example : 2 * odds 2 1 * (odds 2 3 + 1) <
    2 * odds 2 3 * (odds 2 1 + 1) :=
  deeper 2 1 3 (by decide) (by decide)

-- 2.2  A floor for squared volume
def volumeSq (xs : List Nat) := (xs.map (fun x => x*x)).sum

theorem minorFloor (g x : Nat) (xs : List Nat)
    (mem : x ∈ xs) (pos : 0 < x) (dvd : g ∣ x) :
    g*g ≤ volumeSq xs := by
  have le := Nat.le_of_dvd pos dvd
  have bound := Nat.mul_le_mul le le
  unfold volumeSq
  induction xs with
  | nil => simp at mem
  | cons a tail ih =>
    simp only [List.mem_cons] at mem
    rw [List.map_cons, List.sum_cons]
    rcases mem with eq | rest
    · subst a; omega
    · have lower := ih rest
      omega

example : 3*3 ≤ volumeSq [0, 6, 9] :=
  minorFloor 3 6 _ (by decide) (by decide) (by decide)

-- 2.3  One mixture must serve both tests
def loss (u v : Nat) (test : Bool) := if test then v else u

theorem noCommonMix (u v : Nat) (pos : 0 < u+v) :
    ¬ ∀ t, loss u v t = 0 := by
  intro h
  have a : u = 0 := h false
  have b : v = 0 := h true
  omega

example : ∀ t, ∃ u v, 0 < u+v ∧ loss u v t = 0 := by
  intro t
  cases t
  · exact ⟨0, 1, by decide, rfl⟩
  · exact ⟨1, 0, by decide, rfl⟩

-- 3.1  A single changed contribution
def totalAt (w : Nat → Int) (places : List Nat) :=
  (places.map w).sum

theorem isolate (f g : Nat → Int) (p : Nat) (ps : List Nat)
    (same : ∀ q ∈ ps, f q = g q) :
    totalAt f (p :: ps) - totalAt g (p :: ps) = f p - g p := by
  have maps : ps.map f = ps.map g := List.map_congr_left same
  unfold totalAt
  simp only [List.map_cons, List.sum_cons, maps]
  omega

example : totalAt (fun p => if p = 2 then 4 else 7) [2,3,5] -
    totalAt (fun _ => 7) [2,3,5] = -3 := by decide

-- 3.2  Which coupling was measured?
def paired (a b c d : Int) := a*c + b*d

theorem swapMoment (a b c d : Int) :
    paired a b c d - paired a b d c = (a-b)*(c-d) := by
  unfold paired
  grind

example : paired 1 3 1 3 - paired 1 3 3 1 = 4 := by
  rw [swapMoment]
  decide

-- 3.3  The variance left after averaging
def bern (n x : Int) := x*(n-x)

theorem varianceGap (n a b : Int) :
    bern (2*n) (a+b) - 2*(bern n a + bern n b) =
    (a-b)^2 := by
  unfold bern
  grind

example : bern (2*5) (1+4) - 2*(bern 5 1 + bern 5 4) = 9 := by
  rw [varianceGap 5 1 4]
  decide

-- 4.1  Recovering the common kernel
def joint {X : Type} (f g : X → Int) (x : X) := (f x, g x)

theorem jointZero {X : Type} (f g : X → Int) (x : X) :
    joint f g x = (0,0) ↔ f x = 0 ∧ g x = 0 := by
  simp [joint]

example : ∀ x : Int × Int,
    joint Prod.fst Prod.snd x = (0,0) → x = (0,0) := by
  intro x h
  exact h

-- 4.2  All rectangular jet tests
def visible (i j a b : Nat) := a ≤ i ∧ b ≤ j

theorem jetCover (n a b : Nat) :
    a+b < n ↔ ∃ i j, i+j+1 = n ∧ visible i j a b := by
  unfold visible
  constructor
  · intro h
    exact ⟨a, n-a-1, by omega, by omega⟩
  · rintro ⟨i, j, sum, ha, hb⟩
    omega

example : ¬ ∃ i j, i+j+1 = 2 ∧ visible i j 1 1 := by
  rw [← jetCover]
  decide

-- 4.3  Cancelling every boundary
def alt : List Int → Int
  | [] => 0
  | x :: xs => x - alt xs

def terms : Int → List (Int × Int) → List Int
  | b, [] => [b]
  | b, (h,c) :: xs => (h+b+c) :: terms c xs

theorem euler (b : Int) (xs : List (Int × Int)) :
    alt (terms b xs) = b + alt (xs.map Prod.fst) := by
  induction xs generalizing b with
  | nil => simp [terms, alt]
  | cons x xs ih =>
    rcases x with ⟨h,c⟩
    simp only [terms, alt, List.map_cons, ih]
    omega

example : alt (terms 0 [(1,2),(2,0)]) = -1 := by
  rw [euler]
  decide

-- 5.1  Reading energy in degree one
def chi (a b c : Int) := a-b+c

theorem readEnergy (a b c w v e : Int)
    (rr : chi a b c = w*v-e)
    (vanish : w*v ≤ 0 → a = 0 ∧ c = 0)
    (reset : w = 0) : b = e := by
  subst w
  have ends := vanish (by simp)
  simp only [chi, Int.zero_mul] at rr
  omega

example (b : Int) (h : chi 0 b 0 = 0*9-7) : b = 7 :=
  readEnergy 0 b 0 0 9 7 h (fun _ => ⟨rfl, rfl⟩) rfl

-- 5.2  A discrete frequency filter
def samples (d a b : Int) :=
  (d+a+b, d-b, d-a+b, d-b)

def filterOne (s : Int × Int × Int × Int) := s.1 - s.2.2.1

theorem recoverOne (d a b : Int) :
    filterOne (samples d a b) = 2*a := by
  simp only [filterOne, samples]
  omega

example : filterOne (samples 8 3 5) = 6 :=
  recoverOne 8 3 5

-- 5.3  Closing the triangle
def det3 (x y z a b c : Int) :=
  x*(y*z-b*b) - a*(a*z-b*c) + c*(a*b-y*c)

def matching (x y z a b c : Int) :=
  x*y*z - a*a*z - b*b*x - c*c*y

theorem cycleTerm (x y z a b c : Int) :
    det3 x y z a b c - matching x y z a b c =
    2*a*b*c := by
  unfold det3 matching
  grind

example : det3 4 4 4 1 1 1 = 54 ∧
    matching 4 4 4 1 1 1 = 52 := by decide

-- 6.1  Transport along a square
def fiber {X Y : Type} (f : X → Y) (y : Y) (x : X) := f x = y

theorem transport {X Y U V : Type}
    (f : X → Y) (g : U → V) (i : X → U) (j : Y → V)
    (comm : ∀ x, g (i x) = j (f x)) (inj : Function.Injective j)
    (y : Y) (x : X) : fiber g (j y) (i x) ↔ fiber f y x := by
  unfold fiber
  rw [comm]
  exact ⟨fun h => inj h, fun h => congrArg j h⟩

example : fiber (fun _ : Nat => 0) 0 1 ∧
    ¬ fiber (fun n : Nat => n) 0 1 := by
  unfold fiber
  decide

-- 6.2  The middle of an exact sequence
def exactAt {A B C : Type} [Zero C]
    (f : A → B) (g : B → C) :=
  ∀ b, g b = 0 ↔ ∃ a, f a = b

theorem coneZero {B C D : Type} [Zero B] [Zero C] [Zero D]
    (f : B → C) (g : C → D) (ex : exactAt f g)
    (left : ∀ b, f b = 0) (right : ∀ c, g c = 0) :
    ∀ c : C, c = 0 := by
  intro c
  obtain ⟨b, hb⟩ := (ex c).mp (right c)
  exact hb.symm.trans (left b)

example : exactAt (fun x : Int => x) (fun _ => (0 : Int)) := by
  intro b
  exact ⟨fun _ => ⟨b, rfl⟩, fun _ => rfl⟩

-- 6.3  A period is independent of the path
def area (a b x y : Int) := a*y-b*x

theorem shear (a b x y n : Int) :
    area a b (x+n*a) (y+n*b) = area a b x y := by
  unfold area
  grind

example : area 5 0 (7+3*5) (-12+3*0) = -60 := by
  rw [shear]
  decide

-- 7.1  Squeezing an integer rank
def sandwich (m r e k : Nat) :=
  ∃ q : Nat, k*m ≤ q+e ∧ q ≤ k*r+e

theorem rankUpper (m r e : Nat)
    (bounds : ∀ k, 0 < k → sandwich m r e k) : m ≤ r := by
  let k := 2*e+1
  obtain ⟨q, lo, hi⟩ := bounds k (by omega)
  by_cases h : m ≤ r
  · exact h
  · have step := Nat.mul_le_mul_left k
      (show r+1 ≤ m by omega)
    rw [Nat.mul_succ] at step
    omega

example : ¬ sandwich 3 2 4 9 := by
  unfold sandwich
  omega

-- 7.2  Counting zero eigenvalues
def failures (k : Nat) (zs : List Nat) :=
  zs.countP (fun z => decide (k ≤ z))

theorem tailCost (k : Nat) (zs : List Nat) :
    k * failures k zs ≤ zs.sum := by
  unfold failures
  induction zs with
  | nil => simp
  | cons z zs ih =>
    rw [List.countP_cons, List.sum_cons, Nat.mul_add]
    split
    · rename_i h
      have hz : k ≤ z := of_decide_eq_true h
      rw [Nat.mul_one]
      omega
    · rw [Nat.mul_zero]
      omega

theorem finiteTail (k b c : Nat) (zs : List Nat)
    (budget : b * zs.sum ≤ 8*c*zs.length) :
    b * (k * failures k zs) ≤ 8*c*zs.length :=
  Nat.le_trans (Nat.mul_le_mul_left b (tailCost k zs)) budget

example : failures 2 [0,2,3,1] = 2 := by decide

-- 7.3  Fix the point before varying the prime
def many (d : Nat) (count : Nat → Nat) (n : Nat) :=
  ∀ q, n ≤ q → 98*d ≤ 100*count q

theorem degreeOne (d n : Nat) (count : Nat → Nat)
    (positive : 0 < d) (localData : many d count n)
    (sparse : ¬ ∀ q, n ≤ q → 2 ≤ count q) : d = 1 := by
  by_cases h : d = 1
  · exact h
  · apply False.elim
    apply sparse
    intro q hq
    have bound := localData q hq
    omega

example : ¬ many 2 (fun _ => 1) 100 := by
  intro h
  have bound : 98*2 ≤ 100*1 := h 100 (by decide)
  omega

-- 8.1  Cancelling calibrated factors
def relative (x a b y c d : Nat) :=
  (a*(d*d))*x = (c*(b*b))*y

theorem calibrate (x y a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (rel : relative x a b y a b) : x = y := by
  have pos := Nat.mul_pos ha (Nat.mul_pos hb hb)
  exact Nat.mul_left_cancel pos rel

example : relative 2 3 1 3 2 1 ∧ (2 : Nat) ≠ 3 := by
  unfold relative
  decide

-- 8.2  Descent through equal copies
def sumCopies (n : Nat) (d : Int) :=
  (List.replicate n d).sum

theorem descend (n : Nat) (d : Int)
    (pos : 0 < n) (vanish : sumCopies n d = 0) : d = 0 := by
  have scale : ∀ k : Nat, sumCopies k d = (k : Int)*d := by
    intro k
    induction k with
    | zero => simp [sumCopies]
    | succ k ih =>
      change d + sumCopies k d = (↑(k+1) : Int)*d
      rw [ih, Int.natCast_add, Int.natCast_one, Int.add_mul]
      simp [Int.add_comm]
  apply Int.eq_of_mul_eq_mul_left (a := (n : Int)) (by omega)
  rw [← scale, vanish, Int.mul_zero]

example : sumCopies 0 7 = 0 := by decide

-- 8.3  Recovering a sign from a modulus
def sameMagnitude (x y : Int) := x*x = y*y

theorem positiveUnit (x y : Int) (hx : 0 < x) (hy : 0 < y)
    (h : sameMagnitude x y) : x = y := by
  unfold sameMagnitude at h
  have eq : (x+y)*x = (x+y)*y := by grind
  exact Int.eq_of_mul_eq_mul_left (by omega) eq

example : sameMagnitude (-3) 3 ∧ (-3 : Int) ≠ 3 := by
  unfold sameMagnitude
  decide

end Seminar

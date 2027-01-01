import Std

/-! Newton identities with repeated integer roots.
    coeff xs k is the coefficient of T^k in the product of (1 - x*T).
    The proof establishes the identities before using them for recovery. -/
set_option warningAsError true
namespace Gln.NewtonTraces

abbrev Seq := Nat → Int

def factor (x : Int) (c : Seq) : Seq
  | 0 => c 0
  | n+1 => c (n+1) - x*c n

def coeff : List Int → Seq
  | [] => fun k => if k = 0 then 1 else 0
  | x :: xs => factor x (coeff xs)

def powers : List Int → Seq
  | [] => fun _ => 0
  | x :: xs => fun k => x^k + powers xs k

/-- Sum of p_i c_{n-i} for 1 ≤ i ≤ n. -/
def conv (p c : Seq) : Nat → Int
  | 0 => 0
  | n+1 => p (n+1) * c 0 + conv p (fun i => c (i+1)) n

theorem step (p c : Seq) (n : Nat) :
    conv p c (n+1) = p (n+1) * c 0 + conv p (fun i => c (i+1)) n := rfl

theorem addLeft (p q c : Seq) (n : Nat) :
    conv (fun i => p i + q i) c n = conv p c n + conv q c n := by
  induction n generalizing c with
  | zero => rfl
  | succ n ih => simp only [conv, Int.add_mul, ih]; omega

theorem subRight (p c b : Seq) (x : Int) (n : Nat) :
    conv p (fun i => c i - x*b i) n = conv p c n - x*conv p b n := by
  induction n generalizing c b with
  | zero => simp [conv]
  | succ n ih =>
    simp only [conv, ih, Int.mul_sub, Int.mul_add]
    rw [Int.mul_left_comm (p (n+1)) x]
    omega

theorem factorRight (p c : Seq) (x : Int) (n : Nat) :
    conv p (factor x c) (n+1) = conv p c (n+1) - x*conv p c n := by
  rw [conv, step p c n]
  simp only [factor]
  rw [subRight]
  omega

theorem geom (x : Int) (c : Seq) (n : Nat) :
    conv (fun i => x^i) c (n+1) = x*c n + x*conv (fun i => x^i) c n := by
  induction n generalizing c with
  | zero => simp [conv, Int.pow_succ]
  | succ n ih =>
    rw [conv, ih, step _ c n, Int.mul_add, Int.pow_succ x (n+1)]
    rw [Int.mul_comm (x^(n+1)) x, Int.mul_assoc]
    omega

theorem empty (c : Seq) (n : Nat) : conv (powers []) c n = 0 := by
  induction n generalizing c with
  | zero => rfl
  | succ n ih => rw [conv, ih]; simp [powers]

theorem constant (xs : List Int) : coeff xs 0 = 1 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact ih

theorem newton (xs : List Int) (n : Nat) :
    conv (powers xs) (coeff xs) n = -(n : Int)*coeff xs n := by
  induction xs generalizing n with
  | nil =>
    rw [empty]
    cases n <;> simp [coeff]
  | cons x xs ih =>
    cases n with
    | zero => simp [conv]
    | succ n =>
      rw [powers, coeff, addLeft, factorRight, factorRight, geom, ih, ih, factor]
      simp only [Int.natCast_add, Int.natCast_one]
      grind

theorem conv_congr (p q c b : Seq) (n : Nat)
    (h : ∀ i, 0 < i → i ≤ n → p i = q i) (e : ∀ i, i < n → c i = b i) :
    conv p c n = conv q b n := by
  induction n generalizing c b with
  | zero => rfl
  | succ n ih =>
    rw [conv, step q b n, h (n+1) (by omega) (by omega), e 0 (by omega)]
    exact congrArg (_ + ·) (ih _ _ (fun i a t => h i a (by omega)) (fun i t => e _ (by omega)))

/-- Knowing the first n traces determines the coefficients through degree n. -/
theorem recover (xs ys : List Int) (n : Nat)
    (h : ∀ i, 0 < i → i ≤ n → powers xs i = powers ys i) :
    ∀ k, k ≤ n → coeff xs k = coeff ys k := by
  induction n with
  | zero =>
    intro k l
    rw [show k = 0 by omega, constant, constant]
  | succ n ih =>
    have prev := ih fun i a b => h i a (by omega)
    intro k l
    by_cases e : k ≤ n
    · exact prev k e
    have eq := conv_congr (powers xs) (powers ys) (coeff xs) (coeff ys) (n+1) h
      (fun i a => prev i (by omega))
    rw [newton, newton] at eq
    rw [show k = n+1 by omega]
    exact Int.eq_of_mul_eq_mul_left (by omega) eq

example : coeff [2,2,3] 2 = 16 ∧ powers [2,2,3] 2 = 17 := by decide

end Gln.NewtonTraces

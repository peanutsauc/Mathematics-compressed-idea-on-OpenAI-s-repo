import Std

/-!
Counting-measure versions of the layer estimates. Range bounds use
integers, so the proof applies to cut costs scaled to a common denominator.
-/
set_option warningAsError true
namespace Layers

def total (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n + 1 => total f n + f n

theorem sum_le {f g : Nat → Int} {n : Nat}
    (h : ∀ i, i < n → f i ≤ g i) : total f n ≤ total g n := by
  induction n with
  | zero => exact Int.le_refl _
  | succ n ih =>
    rw [total, total]
    exact Int.add_le_add (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem split_sum (f : Nat → Int) (m n : Nat) :
    total f (m+n) = total f m + total (fun i => f (m+i)) n := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [← Nat.add_assoc, total, ih, total]
    omega

theorem sum_bounds {f : Nat → Int} {M : Int}
    (h : ∀ i, 0 ≤ f i ∧ f i ≤ M) (n : Nat) :
    0 ≤ total f n ∧ total f n ≤ n * M := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total, Int.natCast_succ, Int.add_mul, Int.one_mul]
    have := h n
    omega

-- f(i + R) ≤ g(i) controls the difference on an interval of any length.
theorem area {f g : Nat → Int} {R n : Nat} {M : Int}
    (hf : ∀ i, 0 ≤ f i ∧ f i ≤ M)
    (h : ∀ i, i < n → f (R+i) ≤ g i) :
    total f n - total g n ≤ R * M := by
  have a := sum_bounds hf R
  have b := sum_bounds (f := fun i => f (n+i)) (fun i => hf _) R
  have c := sum_le (f := fun i => f (R+i)) h
  have d := split_sum f R n
  rw [Nat.add_comm R n, split_sum f n R] at d
  omega

def Between (f g : Nat → Int) (R n : Nat) (M : Int) :=
  (∀ i, 0 ≤ f i ∧ f i ≤ M) ∧ (∀ i, 0 ≤ g i ∧ g i ≤ M) ∧
  (∀ i, i < n → f (R+i) ≤ g i) ∧ (∀ i, i < n → g (R+i) ≤ f i)

theorem excess_area {f g p q : Nat → Int} {R n : Nat} {M : Int}
    (a : Between f g R n M) (b : Between p q R n M) :
    let err := (total f n - total p n) - (total g n - total q n);
    -(2 * (R * M)) ≤ err ∧ err ≤ 2 * (R * M) := by
  have af := area a.1 a.2.2.1
  have ag := area a.2.1 a.2.2.2
  have bp := area b.1 b.2.2.1
  have bq := area b.2.1 b.2.2.2
  dsimp
  omega

-- h,h' are heights of A join Z and A' join Z. e,e' denote excesses.
theorem monotone_parts {M h h' e e' cross : Int}
    (nonneg : 0 ≤ h') (he : 0 ≤ e) (he' : 0 ≤ e')
    (initial : h + e ≤ M) (growth : e' - e ≤ cross)
    (hc : 0 ≤ cross) (paid : cross ≤ h - h') :
    0 ≤ M-h-e ∧ M-h-e ≤ M-h'-e' ∧ M-h'-e' ≤ M-h' ∧
    M-h-e ≤ M-h ∧ M-h ≤ M-h' ∧ M-h' ≤ M := by
  omega

-- Two tests each spend at most twice the same submodularity budget.
theorem sort_two {hBefore hAfter d0 d1 d0' d1' e0 e1 : Int}
    (h0 : e0 ≤ hBefore - hAfter) (h1 : e1 ≤ hBefore - hAfter)
    (a : d0' ≤ d0 + 2 * e0) (b : d1' ≤ d1 + 2 * e1) :
    4 * hAfter + d0' + d1' ≤ 4 * hBefore + d0 + d1 := by
  omega

end Layers

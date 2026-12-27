import Std

/-!
# Joint motion and exterior signs
Companion to Chapter 8 of Tensor Geometry and Strong BSD.
An occupancy function encodes the indices of an exterior basis vector.
Only the bits up to the larger operator index matter for its sign.
-/
set_option warningAsError true

namespace Motion

abbrev State := Nat → Bool

def put (s : State) (i : Nat) (b : Bool) : State :=
  fun k => if k = i then b else s k

@[simp] theorem readPut (s : State) (i : Nat) (b : Bool) :
    put s i b i = b := by simp [put]

theorem readOther (s : State) {i j : Nat} (b : Bool) (h : j ≠ i) :
    put s i b j = s j := by simp [put,h]

theorem restore (s : State) (i : Nat) (b : Bool) :
    put (put s i b) i (s i) = s := by
  funext k
  by_cases h : k = i <;> simp [put,h]

theorem swap (s : State) {i j : Nat} (b c : Bool) (h : i ≠ j) :
    put (put s i b) j c = put (put s j c) i b := by
  funext k
  by_cases hk : k = i
  · subst k
    simp [put,h]
  · simp [put,hk]

-- Equivalent to (-1) raised to the number of occupied indices below n.
def sign (s : State) : Nat → Int
  | 0 => 1
  | n+1 => if s n then -sign s n else sign s n

theorem signSquare (s : State) (n : Nat) : sign s n * sign s n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sign]
    split <;> grind

theorem signBefore (s : State) (b : Bool) (i n : Nat) (h : n ≤ i) :
    sign (put s i b) n = sign s n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sign, sign, readOther s b (by omega : n ≠ i), ih (by omega)]

theorem signAfter (s : State) (b : Bool) (i n : Nat)
    (flip : s i ≠ b) (h : i < n) :
    sign (put s i b) n = -sign s n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [sign, sign]
    by_cases e : n = i
    · subst n
      rw [readPut, signBefore s b i i (by omega)]
      cases b <;> cases hs : s i <;> simp_all
    · rw [readOther s b e, ih (by omega)]
      split <;> rfl

-- Operators act on a basis ket before applying the test function.
-- Thus "insert i (erase j F)" reads F after D_j L_i.
def insert (i : Nat) (F : State → Int) (s : State) : Int :=
  if s i then 0 else sign s i * F (put s i true)

def erase (i : Nat) (F : State → Int) (s : State) : Int :=
  if s i then sign s i * F (put s i false) else 0

theorem diagonal (i : Nat) (F : State → Int) (s : State) :
    insert i (erase i F) s + erase i (insert i F) s = F s := by
  cases h : s i
  · have e := restore s i true
    rw [h] at e
    simp [insert, erase, h, e, signBefore, ← Int.mul_assoc, signSquare]
  · have e := restore s i false
    rw [h] at e
    simp [insert, erase, h, e, signBefore, ← Int.mul_assoc, signSquare]

theorem offDiagonal (i j : Nat) (F : State → Int) (s : State)
    (h : i ≠ j) :
    insert i (erase j F) s + erase j (insert i F) s = 0 := by
  simp only [insert, erase, readOther s true h.symm, readOther s false h]
  cases hi : s i <;> cases hj : s j <;> simp
  rw [swap s true false h]
  rcases Nat.lt_or_gt_of_ne h with a | a
  · rw [signAfter s true i j (by simp [hi]) a,
        signBefore s false j i (by omega)]
    grind
  · rw [signAfter s false j i (by simp [hj]) a,
        signBefore s true i j (by omega)]
    grind

theorem exteriorIdentity (i j : Nat) (F : State → Int) (s : State) :
    insert i (erase j F) s + erase j (insert i F) s =
      if i = j then F s else 0 := by
  by_cases h : i = j
  · subst j
    exact (diagonal i F s).trans (if_pos rfl).symm
  · exact (offDiagonal i j F s h).trans (if_neg h).symm

-- Integer model of the entire midpoint induction with bounded errors.
-- Costs are in a common unit. d and c are sums over two corners.
structure Data where
  d : Int
  c : Int
  m : Int

def score (x : Data) (k : Int) :=
  (k-1)*x.d + x.c - 2*k*x.m

-- One winning branch of the two-term decomposition suffices.
-- The error K can depend on the parent but must be uniform in n.
def Splits (valid : Data → Prop) : Prop :=
  ∀ x, valid x → ∃ K : Int, ∀ n : Int, 1 ≤ n →
    ∃ y, valid y ∧ y.d ≤ n*x.d ∧
      2*y.c ≤ n*(x.c+x.d)+K ∧ n*x.m ≤ y.m+K

theorem compareScores (x y : Data) (k n K : Int)
    (hk : 2 ≤ k) (hd : y.d ≤ n*x.d)
    (hc : 2*y.c ≤ n*(x.c+x.d)+K) (hm : n*x.m ≤ y.m+K) :
    2*score y k ≤ n*score x (2*k) + (4*k+1)*K := by
  have d := Int.mul_nonneg (show 0 ≤ 2*(k-1) by omega)
    (show 0 ≤ n*x.d-y.d by omega)
  have m := Int.mul_nonneg (show 0 ≤ 4*k by omega)
    (show 0 ≤ y.m+K-n*x.m by omega)
  have e : n*score x (2*k) + (4*k+1)*K - 2*score y k =
      2*(k-1)*(n*x.d-y.d) + (n*(x.c+x.d)+K-2*y.c)
        + 4*k*(y.m+K-n*x.m) := by
    unfold score
    grind
  omega

theorem removeError (a b : Int) (h : ∀ n : Int, 1 ≤ n → 0 ≤ n*a + b) :
    0 ≤ a := by
  by_cases ha : 0 ≤ a
  · exact ha
  let n := (b.natAbs : Int)+1
  have hn : 1 ≤ n := by unfold n; omega
  have bad := Int.mul_le_mul_of_nonneg_left
    (show a ≤ -1 by omega) (show 0 ≤ n by omega)
  rw [Int.mul_neg_one] at bad
  have hb := h n hn
  unfold n at *
  omega

theorem halve (valid : Data → Prop) (step : Splits valid)
    (k : Int) (hk : 2 ≤ k)
    (bound : ∀ x, valid x → 0 ≤ score x k) :
    ∀ x, valid x → 0 ≤ score x (2*k) := by
  intro x hx
  obtain ⟨K, choose⟩ := step x hx
  apply removeError _ ((4*k+1)*K)
  intro n hn
  obtain ⟨y,hy,hd,hc,hm⟩ := choose n hn
  have h := compareScores x y k n K hk hd hc hm
  have b := bound y hy
  omega

theorem arbitrarilyLarge (valid : Data → Prop) (step : Splits valid)
    (start : ∀ x, valid x → 4*x.m ≤ x.d+x.c) (N : Nat) :
    ∃ k : Int, 2 + (N : Int) ≤ k ∧ ∀ x, valid x → 0 ≤ score x k := by
  induction N with
  | zero =>
    refine ⟨2, by decide, ?_⟩
    intro x hx
    have := start x hx
    unfold score
    omega
  | succ N ih =>
    obtain ⟨k,hk,h⟩ := ih
    exact ⟨2*k, by omega, halve valid step k (by omega) h⟩

theorem midpoint (valid : Data → Prop) (step : Splits valid)
    (start : ∀ x, valid x → 4*x.m ≤ x.d+x.c)
    (x : Data) (hx : valid x) : 2*x.m ≤ x.d := by
  by_cases goal : 2*x.m ≤ x.d
  · exact goal
  obtain ⟨k,hk,h⟩ := arbitrarilyLarge valid step start (x.c-x.d).natAbs
  have pos := Int.mul_le_mul_of_nonneg_left
    (show 1 ≤ 2*x.m-x.d by omega) (show 0 ≤ k by omega)
  rw [Int.mul_one] at pos
  have e : score x k = x.c-x.d-k*(2*x.m-x.d) := by
    unfold score
    grind
  have := h x hx
  omega

-- Section 8.14. Pascal recurrence and a division-free mode theorem.
def ways : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, i+1 => ways n i + ways n (i+1)

theorem waysZero (n : Nat) : ways n 0 = 1 := by
  cases n <;> rfl

theorem waysPos (n i : Nat) (h : i ≤ n) : 0 < ways n i := by
  induction n generalizing i with
  | zero =>
    have : i = 0 := by omega
    rw [this, waysZero]
    decide
  | succ n ih =>
    cases i with
    | zero => rw [waysZero]; decide
    | succ i =>
      rw [ways]
      have := ih i (by omega)
      omega

theorem waysEdge (n i : Nat) :
    (i+1)*ways n (i+1) + i*ways n i = n*ways n i := by
  induction n generalizing i with
  | zero => cases i <;> simp [ways]
  | succ n ih =>
    cases i with
    | zero =>
      have e := ih 0
      simp only [waysZero, Nat.zero_add, Nat.one_mul,
        Nat.mul_one, Nat.add_zero] at e
      simp only [ways, waysZero]
      grind
    | succ i =>
      have e := ih i
      have f := ih (i+1)
      simp only [ways]
      grind

def weight (n a b i : Nat) := ways n i * a^(n-i) * b^i

theorem ratio (n a b i : Nat) (hi : i < n) :
    ((i+1)*a)*weight n a b (i+1) = ((n-i)*b)*weight n a b i := by
  have e : (i+1)*ways n (i+1) = (n-i)*ways n i := by
    have h := waysEdge n i
    rw [Nat.sub_mul]
    omega
  have pow : a^(n-i) = a^(n-(i+1))*a := by
    rw [← Nat.pow_succ, show (n-(i+1)).succ = n-i by omega]
  unfold weight
  rw [pow, Nat.pow_succ b i]
  calc
    _ = ((i+1)*ways n (i+1)) * (a^(n-(i+1))*a*b^i*b) := by ac_rfl
    _ = _ := by rw [e]; ac_rfl

theorem adjacent (n a b i : Nat) (ha : 0 < a) (hb : 0 < b)
    (hi : i < n) :
    (weight n a b i ≤ weight n a b (i+1) ↔ (i+1)*(a+b) ≤ (n+1)*b) ∧
    (weight n a b (i+1) ≤ weight n a b i ↔ (n+1)*b ≤ (i+1)*(a+b)) := by
  have pos : 0 < weight n a b i :=
    Nat.mul_pos (Nat.mul_pos (waysPos n i (by omega)) (Nat.pow_pos ha))
      (Nat.pow_pos hb)
  have p : 0 < (i+1)*a := Nat.mul_pos (by omega) ha
  have mul (x y z : Nat) (hz : 0 < z) : x ≤ y ↔ z*x ≤ z*y :=
    ⟨Nat.mul_le_mul_left z, fun h => Nat.le_of_mul_le_mul_left h hz⟩
  have next := ratio n a b i hi
  have eq : (n-i)*b+(i+1)*b = (n+1)*b := by
    rw [← Nat.add_mul, show n-i+(i+1) = n+1 by omega]
  rw [mul _ _ _ p, next, mul (weight n a b (i+1)) _ _ p, next,
      Nat.mul_comm ((i+1)*a), Nat.mul_comm ((n-i)*b),
      ← mul _ _ _ pos, ← mul _ _ _ pos, Nat.mul_add]
  omega

theorem binomialMode (n a b k : Nat) (ha : 0 < a) (hb : 0 < b)
    (hk : k ≤ n) :
    (∀ i ≤ n, weight n a b i ≤ weight n a b k) ↔
      k*(a+b) ≤ (n+1)*b ∧ (n+1)*b ≤ (k+1)*(a+b) := by
  constructor
  · intro peak
    constructor
    · cases k with
      | zero => simp
      | succ j =>
        exact (adjacent n a b j ha hb hk).1.mp (peak j (by omega))
    · by_cases h : k < n
      · exact (adjacent n a b k ha hb h).2.mp (peak (k+1) h)
      · have : k = n := by omega
        rw [this]
        exact Nat.mul_le_mul_left (n+1) (by omega)
  · rintro ⟨lo,hi⟩
    intro i h
    rcases Nat.le_total i k with left | right
    · have chain (j : Nat) (hj : j ≤ k) (ij : i ≤ j) :
          weight n a b i ≤ weight n a b j := by
        induction j with
        | zero =>
          have : i = 0 := by omega
          rw [this]
          exact Nat.le_refl _
        | succ j ih =>
          by_cases same : i = j+1
          · rw [same]
            exact Nat.le_refl _
          have hstep := (adjacent n a b j ha hb (by omega)).1.mpr
            (Nat.le_trans (Nat.mul_le_mul_right (a+b) hj) lo)
          exact Nat.le_trans (ih (by omega) (by omega)) hstep
      exact chain k (Nat.le_refl _) left
    · induction i with
      | zero =>
        have : k = 0 := by omega
        rw [this]
        exact Nat.le_refl _
      | succ i ih =>
        by_cases same : k = i+1
        · rw [same]
          exact Nat.le_refl _
        have hstep := (adjacent n a b i ha hb (by omega)).2.mpr
          (Nat.le_trans hi (Nat.mul_le_mul_right (a+b) (by omega)))
        exact Nat.le_trans hstep (ih (by omega) (by omega))

theorem tieAtSeven (k : Nat) (hk : k ≤ 7) :
    (∀ i ≤ 7, weight 7 3 1 i ≤ weight 7 3 1 k) ↔
      k = 1 ∨ k = 2 := by
  rw [binomialMode 7 3 1 k (by decide) (by decide) hk]
  omega

end Motion

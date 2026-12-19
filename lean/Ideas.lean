import Std

/-!
# Proof ideas
The IDs match CONTENTS.md. Each theorem isolates one step or a small model.
All analytic, geometric and number-theoretic inputs are explicit hypotheses.
-/
namespace Ideas

-- 017. After sorting, distinct Taylor degrees must climb at least one per row.
def total (d : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => total d n + d n

theorem degreeCost (d : Nat → Nat) (step : ∀ i, d i < d (i+1)) (r : Nat) :
    r * (r - 1) ≤ 2 * total d r := by
  have lower : ∀ i, i ≤ d i := by
    intro i
    induction i with
    | zero => exact Nat.zero_le _
    | succ i ih => exact Nat.succ_le_of_lt (Nat.lt_of_le_of_lt ih (step i))
  induction r with
  | zero => simp [total]
  | succ n ih =>
    have hn := lower n
    cases n with
    | zero => simp [total]
    | succ k =>
      simp only [Nat.succ_sub_one, total, Nat.succ_mul, Nat.mul_succ] at ih ⊢
      omega

-- 017. Subtract indices and the two integer shifts. Distances are scaled by m.
theorem gaps (a m d i j N : Int) (ij : i < j) (bound : j - i ≤ N)
    (far : ∀ k : Int, 0 < k → k ≤ N → ∀ z : Int,
      d ≤ a*k - m*z ∨ a*k - m*z ≤ -d) (u v : Int) :
    d ≤ (a*j - m*v) - (a*i - m*u) ∨ (a*j - m*v) - (a*i - m*u) ≤ -d := by
  have h := far (j-i) (by omega) bound (v-u)
  rw [Int.mul_sub, Int.mul_sub] at h
  omega

-- 028. Each visited displacement s excludes one residue class for the start.
theorem excludedStart (x s p : Int) (avoid : ∀ k : Int, x + s ≠ k*p) :
    ∀ k : Int, x ≠ k*p - s := by
  intro k h
  apply avoid k
  omega

-- 379. A word denotes the set of pairs (column, letter). At one column,
-- membership in the three pairwise intersections must agree.
theorem sunflowerColumn {α : Type} (a b c : α) :
    ((a = b ↔ a = c) ∧ (a = c ↔ b = c)) ↔
    ((a = b ∧ b = c) ∨ (a ≠ b ∧ a ≠ c ∧ b ≠ c)) := by
  constructor
  · intro h
    by_cases e : a = b
    · exact Or.inl ⟨e, h.2.mp (h.1.mp e)⟩
    · have ac : a ≠ c := fun f => e (h.1.mpr f)
      exact Or.inr ⟨e, ac, fun f => ac (h.2.mpr f)⟩
  · intro h
    rcases h with ⟨rfl, rfl⟩ | ⟨ab, ac, bc⟩
    · simp
    · simp [ab, ac, bc]

-- 385. If a prime occurs exactly three times in an e-th power, its
-- multiplicity k in the base satisfies e*k = 3. This forces e = 3.
theorem exactThree (e k : Nat) (he : 3 ≤ e) (h : e*k = 3) : e = 3 := by
  cases k with
  | zero => simp at h
  | succ k =>
    rw [Nat.mul_succ] at h
    omega

-- C02. The exponent reduction in the classical Fermat proof.
def FermatAt (n : Nat) : Prop := ∀ a b c : Nat, 0 < a → 0 < b → 0 < c →
  a^n + b^n ≠ c^n

theorem liftExponent (d k : Nat) (hd : FermatAt d) : FermatAt (k*d) := by
  intro a b c ha hb hc
  rw [Nat.pow_mul, Nat.pow_mul, Nat.pow_mul]
  exact hd (a^k) (b^k) (c^k) (Nat.pow_pos ha) (Nat.pow_pos hb) (Nat.pow_pos hc)

-- 293. Mass preservation in a finite model: for a permutation, a lower
-- level set cannot map into itself and also receive a point from outside.
-- The same argument works whenever this no-inflow property is available.
theorem noFallingLabels {X : Type} (move : X → X) (s : X → Int) (x : X)
    (balance : ∀ k : Int, (∀ i, s i ≤ k → s (move i) ≤ k) →
      ∀ i, s (move i) ≤ k → s i ≤ k) : ¬ ∀ i, s (move i) < s i := by
  intro drops
  have h := balance (s (move x)) (fun i hi => Int.le_trans (Int.le_of_lt (drops i)) hi)
  exact (Int.not_le.mpr (drops x)) (h x (Int.le_refl _))

-- C03. A vector built from x by applying T, adding, and scaling.
inductive Orbit {V K : Type} (T : V → V) (add : V → V → V)
    (scale : K → V → V) (x : V) : V → Prop where
  | seed : Orbit T add scale x x
  | step {v} : Orbit T add scale x v → Orbit T add scale x (T v)
  | plus {u v} : Orbit T add scale x u → Orbit T add scale x v → Orbit T add scale x (add u v)
  | smul (c : K) {v} : Orbit T add scale x v → Orbit T add scale x (scale c v)

-- Think of detect v as a nonzero inner product with a perpendicular vector.
theorem orbitTest {V K : Type} {T : V → V} {add : V → V → V} {scale : K → V → V}
    {x : V} (M detect : V → Prop) (hx : M x)
    (plus : ∀ u v, M u → M v → M (add u v)) (smul : ∀ c v, M v → M (scale c v))
    (silent : ∀ v, M v → ¬ detect v) (reach : ∃ v, Orbit T add scale x v ∧ detect v) :
    ¬ ∀ v, M v → M (T v) := by
  intro stable
  obtain ⟨v, built, seen⟩ := reach
  refine silent v ?_ seen
  clear seen
  induction built with
  | seed => exact hx
  | step _ ih => exact stable _ ih
  | plus _ _ ih jh => exact plus _ _ ih jh
  | smul c _ ih => exact smul c _ ih

-- C01. The scalar step of the rank inequality, on integer eigenvalues.
-- The two indicator terms count a nonzero a and a positive b respectively.
theorem rankCharge (a b : Int) (ha : 0 ≤ a) :
    2*a + 4*b ≤ (a+b)*(a+b) + (if a = 0 then 0 else 1) + (if 0 < b then 4 else 0) := by
  have square (x : Int) : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Int.mul_nonneg h h
    · have hn : 0 ≤ -x := by omega
      have hsq := Int.mul_nonneg hn hn
      rw [Int.neg_mul_neg] at hsq
      exact hsq
  have q (x k : Int) : 0 ≤ x*x - x*k - (k*x - k*k) := by
    have h := square (x-k)
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
    exact h
  have h₀ := square (a+b)
  have h₁ := q (a+b) 1
  have h₂ := q (a+b) 2
  split <;> split <;> omega

-- 384. A nonzero integer minor must pay for every forced divisor.
theorem divisorBound (minor divisor : Nat) (nz : 0 < minor) (h : divisor ∣ minor) :
    divisor ≤ minor := Nat.le_of_dvd nz h

-- 384. The tensor argument supplies the two incompatible bounds separately.
theorem gainContradiction {X : Type} (gain : X → Nat)
    (high : ∀ n, ∃ x, n < gain x) : ¬ ∃ cap, ∀ x, gain x ≤ cap := by
  rintro ⟨cap, bound⟩
  obtain ⟨x, large⟩ := high cap
  exact Nat.not_le.mpr large (bound x)

-- C04. Discrete version of matching an upper bound with a witness.
-- The two error budgets are explicit, so one can compare leading slopes.
theorem slopeBound (candidate achieved scale err₁ err₂ : Int)
    (upper : candidate ≤ scale + err₁) (lower : scale - err₂ ≤ achieved) :
    candidate - achieved ≤ err₁ + err₂ := by omega

-- 380. Positive witnesses on orthogonal sides cannot share a coordinate.
-- Write the dot product as the selected term plus all the other terms.
theorem disjointWitnesses (x y rest : Nat) (dot : x*y + rest = 0) (hx : 0 < x) : y = 0 := by
  by_cases hy : y = 0
  · exact hy
  · have pos := Nat.mul_pos hx (Nat.pos_of_ne_zero hy)
    omega

-- 381. A surface class outside the span of the empty surface separates
-- two spaces, provided the proposed equivalence preserves that span.
theorem separateByClass {A B : Type} (small : A → Prop) (large : B → Prop)
    (allSmall : ∀ a, small a) (extra : ∃ b, ¬ large b) (f : A → B)
    (preserves : ∀ a, small a → large (f a)) : ¬ ∀ b, ∃ a, f a = b := by
  intro onto
  obtain ⟨b, hb⟩ := extra
  obtain ⟨a, rfl⟩ := onto b
  exact hb (preserves a (allSmall a))

-- 382. Unit triangle model. Each bit must cross each singleton cut.
-- Every wire crosses two cuts, so capacity is at least 3n/2.
theorem triangleCost (ab bc ca n : Nat)
    (a : n ≤ ab + ca) (b : n ≤ ab + bc) (c : n ≤ bc + ca) :
    3*n ≤ 2*(ab + bc + ca) := by omega

-- 156. A point inherits a label if it lies within r of a point carrying it.
def thickening {X : Type} (d : X → X → Nat) (A : X → Prop) (r : Nat) (x : X) : Prop :=
  ∃ a, A a ∧ d x a ≤ r

theorem thickeningBound {X : Type} (d : X → X → Nat)
    (symm : ∀ x y, d x y = d y x) (tri : ∀ x y z, d x z ≤ d x y + d y z)
    (A : X → Prop) (D r : Nat) (small : ∀ a b, A a → A b → d a b ≤ D)
    {x y : X} (hx : thickening d A r x) (hy : thickening d A r y) :
    d x y ≤ D + 2*r := by
  obtain ⟨a, ha, hxa⟩ := hx
  obtain ⟨b, hb, hyb⟩ := hy
  have hab := small a b ha hb
  have h₁ := tri x a y
  have h₂ := tri a b y
  rw [symm y b] at hyb
  omega

end Ideas

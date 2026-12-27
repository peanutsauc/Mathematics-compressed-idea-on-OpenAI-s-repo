import Std

/-!
# Proofs in tensor geometry and the elliptic comparison
Companion to textbook/deep. Each hypothesis corresponds to a step in
the written derivation. In particular, a list of row terms is supplied,
and arithmetic regularity is a hypothesis of the specialization result.
-/
set_option warningAsError true

namespace Deep

-- 1.9. A uniform additive error B would bound the multiplicative
-- defect. Even an arbitrary integer bound C fails.
theorem unboundedGap (C : Nat) :
    ∃ d : Nat, 1 < d ∧ C * (4*d) < (d+1)^2 := by
  refine ⟨4*C+2, by omega, ?_⟩
  have eq : (4*C+2+1)^2 = C * (4*(4*C+2)) + (16*C+9) := by grind
  omega

-- 2.3. A term is determined by the number of U rows and its
-- signed determinant before the power of the modulus is inserted.
structure Term where
  chosen : Nat
  coeff : Int

def contribution (s : Nat) (m : Int) (t : Term) :=
  m^(s-t.chosen) * t.coeff

def expansion (s : Nat) (m : Int) (terms : List Term) :=
  (terms.map (contribution s m)).sum

theorem oneTerm (s R : Nat) (m : Int) (t : Term)
    (dep : R < t.chosen → t.coeff = 0) :
    m^(s-R) ∣ contribution s m t := by
  unfold contribution
  by_cases h : R < t.chosen
  · rw [dep h, Int.mul_zero]
    exact ⟨0, by simp⟩
  · have e : s-t.chosen = (s-R) + (s-t.chosen-(s-R)) := by omega
    rw [e, Int.pow_add, Int.mul_assoc]
    exact ⟨_, rfl⟩

theorem rowDivisibility (s R : Nat) (m : Int) (terms : List Term)
    (dep : ∀ t ∈ terms, R < t.chosen → t.coeff = 0) :
    m^(s-R) ∣ expansion s m terms := by
  unfold expansion
  induction terms with
  | nil => simp
  | cons t ts ih =>
    rw [List.map_cons, List.sum_cons]
    apply Int.dvd_add
    · exact oneTerm s R m t (dep t (by simp))
    · exact ih (fun u hu => dep u (by simp [hu]))

theorem nonzeroMinor (s R : Nat) (m : Int) (terms : List Term)
    (dep : ∀ t ∈ terms, R < t.chosen → t.coeff = 0)
    (nz : expansion s m terms ≠ 0) :
    (m^(s-R)).natAbs ≤ (expansion s m terms).natAbs := by
  obtain ⟨k,h⟩ := rowDivisibility s R m terms dep
  have pos : 0 < (expansion s m terms).natAbs := by omega
  apply Nat.le_of_dvd pos
  exact ⟨k.natAbs, by rw [h, Int.natAbs_mul]⟩

example : expansion 3 8 [⟨1,3⟩,⟨1,-2⟩,⟨2,0⟩] = 64 := by decide

-- 3.2. In the determinant lattice the numerator must be a unit.
-- Here is the converse obstruction in the additive valuation group.
theorem noPole (vdet vcoord : Int) (integral : 0 ≤ vdet)
    (regular : 0 ≤ vcoord) (reciprocal : vcoord = -vdet) :
    vdet = 0 ∧ vcoord = 0 := by omega

-- 3.3-3.4. Rational samples with a common integral denominator.
-- near n b expresses |a(n)/d(n)-1| < 1/b without division.
def near (a d : Nat → Nat) (n b : Nat) : Prop :=
  b*a n < b*d n + d n ∧ b*d n < b*a n + d n

theorem gridPoint (a d b : Nat) (hd : 0 < d)
    (grid : d ∣ b*a)
    (h : b*a < b*d+d ∧ b*d < b*a+d)
    (hb : 0 < b) : a = d ∧ 0 < a := by
  obtain ⟨k,hk⟩ := grid
  have low : k ≤ b := by
    by_cases lt : k ≤ b
    · exact lt
    have l := Nat.mul_le_mul_left d (show b+1 ≤ k by omega)
    rw [Nat.mul_succ, Nat.mul_comm d b] at l
    omega
  have high : b ≤ k := by
    by_cases lt : b ≤ k
    · exact lt
    have l := Nat.mul_le_mul_left d (show k+1 ≤ b by omega)
    rw [Nat.mul_succ, Nat.mul_comm d b] at l
    omega
  have same : k = b := by omega
  rw [same, Nat.mul_comm d b] at hk
  have eq := Nat.mul_left_cancel hb hk
  exact ⟨eq, eq.symm ▸ hd⟩

-- Progression start and positive stride. The subprogression need
-- not start at the original start, provided it remains in the set.
def Progression (P : Nat → Prop) :=
  ∃ s t : Nat, 0 < t ∧ ∀ j : Nat, P (s+t*j)

def Controlled (a d : Nat → Nat) :=
  ∀ P : Nat → Prop, Progression P →
    ∃ b : Nat, 0 < b ∧ Progression (fun n => P n ∧ d n ∣ b*a n)

def TendsToOne (a d : Nat → Nat) :=
  ∀ b : Nat, 0 < b → ∃ N : Nat, ∀ n ≥ N, near a d n b

theorem exactTail (a d : Nat → Nat) (pos : ∀ n, 0 < d n)
    (bounded : Controlled a d) (limit : TendsToOne a d)
    (P : Nat → Prop) (prog : Progression P) :
    Progression (fun n => P n ∧ a n = d n) := by
  obtain ⟨b,hb,s,t,ht,grid⟩ := bounded P prog
  obtain ⟨N,hN⟩ := limit b hb
  refine ⟨s+t*N, t, ht, ?_⟩
  intro j
  have mem := grid (N+j)
  rw [Nat.mul_add, ← Nat.add_assoc] at mem
  have enough : N ≤ t*N := by
    simpa using Nat.mul_le_mul_right N ht
  exact ⟨mem.1, (gridPoint _ _ b (pos _) mem.2 (hN _ (by omega)) hb).1⟩

-- 5.5. Transport equality to a fixed place. A separate
-- progression may be used for every pair of local functions.
theorem specialize {X : Type} (a d : Nat → Nat)
    (pos : ∀ n, 0 < d n) (bounded : Controlled a d)
    (limit : TendsToOne a d) (P : Nat → Prop) (prog : Progression P)
    (v w : Nat → X) (k : Nat)
    (stable : ∀ n, P n → v n = v k ∧ w n = w k)
    (readVal : ∀ n, P n → a n = d n → v n = w n) : v k = w k := by
  obtain ⟨s,t,_,good⟩ := exactTail a d pos bounded limit P prog
  obtain ⟨hp,he⟩ := good 0
  obtain ⟨hv,hw⟩ := stable _ hp
  exact hv.symm.trans ((readVal _ hp he).trans hw)

-- 4.5. The tangent identity as a universal polynomial identity
-- tested here in Int. Its geometric interpretation needs a field.
theorem tangent (a b c t : Int) :
    (t+a*a)*(t+b*b)*(t+c*c) - (a*b*c-(a+b+c)*t)^2 =
      t*(t-(a*b+a*c+b*c))^2 := by grind

theorem flip (a b c : Int) :
    ((a+b)*(a+c))*((a-b)*(a-c)) =
      (a^2-b^2)*(a^2-c^2) := by grind

-- 4.8. Abstract additive valuation calculation. low is the
-- unequal-valuation rule, lower is the ultrametric inequality.
theorem dyadicObstruction (m v : Nat) (unit : 1 ≤ m)
    (low : 2*m < 3+m → v = 2*m)
    (lower : min (2*m) (3+m) ≤ v) : 2 ≤ v ∧ v ≠ 5 := by
  by_cases h : 2*m < 3+m
  · have := low h
    omega
  · omega

-- 4.9. Exactly two local classes, specified by representatives.
theorem excludeThird {X : Type} (image : X → Prop) (e h u : X)
    (two : ∀ x, image x → x = e ∨ x = h)
    (nontrivial : u ≠ e) (distinct : u ≠ h) : ¬image u := by
  intro hu
  exact (two u hu).elim nontrivial distinct

-- 5.1 and 5.6. Additive discrepancies, modeled in integers.
theorem calibrations (d d0 d1 anchor0 anchor1 : Int)
    (rel : d + d0 = 2*d1)
    (rankOne : d1 + anchor0 = d0 + anchor1)
    (rankZero : d0 = anchor0)
    (base0 : anchor0 = 0) (base1 : anchor1 = 0) :
    d = 0 ∧ d0 = 0 ∧ d1 = 0 := by omega

-- 3.3, revisited. Local constancy at each sufficiently large
-- integer centre. The step may depend on both centre and factor.
def StableFrom (N : Nat) (f : Nat → Nat) : Prop :=
  ∀ n ≥ N, 0 < f n ∧
    ∃ m : Nat, 0 < m ∧ ∀ j : Nat, f (n+m*j) = f n

def clearing : List (Nat → Nat) → Nat → Nat
  | [], _ => 1
  | f :: fs, n => f n * clearing fs n

theorem stableProduct (N : Nat) (fs : List (Nat → Nat))
    (localSteps : ∀ f ∈ fs, StableFrom N f) :
    StableFrom N (clearing fs) := by
  induction fs with
  | nil =>
    intro n _
    exact ⟨by simp [clearing], 1, by decide, fun _ => rfl⟩
  | cons f fs ih =>
    intro n hn
    obtain ⟨hf,m,hm,F⟩ := localSteps f (by simp) n hn
    obtain ⟨hg,k,hk,G⟩ :=
      ih (fun g hg => localSteps g (by simp [hg])) n hn
    refine ⟨Nat.mul_pos hf hg, m*k, Nat.mul_pos hm hk, ?_⟩
    intro j
    change f (n+m*k*j) * clearing fs (n+m*k*j) = f n * clearing fs n
    have hfStep : f (n+m*k*j) = f n := by
      rw [Nat.mul_assoc, F]
    have hgStep : clearing fs (n+m*k*j) = clearing fs n := by
      rw [Nat.mul_comm m k, Nat.mul_assoc, G]
    rw [hfStep,hgStep]

-- One list for a finite family of curves. The pointwise product
-- of local factors clears denominators, but can vary with n.
structure Sample where
  num : Nat → Nat
  den : Nat → Nat

theorem commonGrid (N : Nat) (fs : List (Nat → Nat)) (xs : List Sample)
    (localSteps : ∀ f ∈ fs, StableFrom N f)
    (clears : ∀ n ≥ N, ∀ x ∈ xs, x.den n ∣ clearing fs n * x.num n)
    (P : Nat → Prop) (prog : Progression P) :
    ∃ b : Nat, 0 < b ∧ Progression
      (fun n => P n ∧ N ≤ n ∧ ∀ x ∈ xs, x.den n ∣ b * x.num n) := by
  obtain ⟨s,t,ht,hP⟩ := prog
  let c := s+t*N
  have hc : N ≤ c := by
    have h : N ≤ t*N := by simpa using Nat.mul_le_mul_right N ht
    unfold c
    omega
  obtain ⟨hb,m,hm,F⟩ := stableProduct N fs localSteps c hc
  refine ⟨clearing fs c,hb,c,t*m,Nat.mul_pos ht hm,?_⟩
  intro j
  have hp := hP (N+m*j)
  rw [Nat.mul_add, ← Nat.add_assoc, ← Nat.mul_assoc] at hp
  have hn : N ≤ c+t*m*j := by omega
  refine ⟨hp, hn, ?_⟩
  have step : clearing fs (c+t*m*j) = clearing fs c := by
    rw [Nat.mul_comm t m, Nat.mul_assoc, F]
  rw [← step]
  exact clears _ hn

theorem commonLimit (xs : List Sample)
    (limits : ∀ x ∈ xs, TendsToOne x.num x.den)
    (b : Nat) (hb : 0 < b) :
    ∃ M : Nat, ∀ n ≥ M, ∀ x ∈ xs, near x.num x.den n b := by
  induction xs with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    obtain ⟨L,hL⟩ := limits x (by simp) b hb
    obtain ⟨R,hR⟩ := ih (fun y hy => limits y (by simp [hy]))
    refine ⟨max L R, ?_⟩
    intro n hn y hy
    rcases List.mem_cons.mp hy with rfl | h
    · exact hL n (by omega)
    · exact hR n (by omega) y h

theorem simultaneousTail (N : Nat)
    (fs : List (Nat → Nat)) (xs : List Sample)
    (localSteps : ∀ f ∈ fs, StableFrom N f)
    (clears : ∀ n ≥ N, ∀ x ∈ xs, x.den n ∣ clearing fs n * x.num n)
    (pos : ∀ x ∈ xs, ∀ n ≥ N, 0 < x.den n)
    (limits : ∀ x ∈ xs, TendsToOne x.num x.den)
    (P : Nat → Prop) (prog : Progression P) :
    Progression (fun n => P n ∧ N ≤ n ∧ ∀ x ∈ xs, x.num n = x.den n) := by
  obtain ⟨b,hb,s,t,ht,grid⟩ :=
    commonGrid N fs xs localSteps clears P prog
  obtain ⟨M,hM⟩ := commonLimit xs limits b hb
  refine ⟨s+t*M, t, ht, ?_⟩
  intro j
  have mem := grid (M+j)
  rw [Nat.mul_add, ← Nat.add_assoc] at mem
  have enough : M ≤ t*M := by simpa using Nat.mul_le_mul_right M ht
  refine ⟨mem.1,mem.2.1,?_⟩
  intro x hx
  exact (gridPoint _ _ b (pos x hx _ mem.2.1) (mem.2.2 x hx)
    (hM _ (by omega) x hx) hb).1

end Deep

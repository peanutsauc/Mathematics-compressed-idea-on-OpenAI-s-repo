import Std

/-! Finite identities for the prime probe in recovery.md, sections 2, 3 and 5. -/
namespace Ideas.ATG.Probe

/-- Contributions before and after changing the reference, with a designated prime. -/
def total (xs : List (Nat × Int)) : Int :=
  (xs.map Prod.snd).sum

def atPrime (p : Nat) (xs : List (Nat × Int)) : Int :=
  total (xs.filter (fun a => a.1 == p))

/-- A shared list of all unchanged summands cancels. No ordering assumption. -/
theorem isolate (p : Nat) (xs ys : List (Nat × Int))
    (same : xs.filter (fun a => a.1 != p) = ys.filter (fun a => a.1 != p)) :
    total ys - total xs = atPrime p ys - atPrime p xs := by
  have split (zs : List (Nat × Int)) :
      total zs = atPrime p zs + total (zs.filter (fun a => a.1 != p)) := by
    induction zs with
    | nil => simp [total, atPrime]
    | cons a t ih =>
      obtain ⟨q, w⟩ := a
      by_cases h : q = p
      · subst q
        simp [total, atPrime] at ih ⊢
        omega
      · simp [total, atPrime, h] at ih ⊢
        omega
  have x := split xs
  have y := split ys
  rw [same] at x
  omega

/-- Rows give the two state numerators at each category for a common denominator d. -/
abbrev Rows := List (Int × Int)

def between : Rows → Int
  | [] => 0
  | (a, b) :: t => (a-b)^2 + between t

def marginal (d : Int) : Rows → Int
  | [] => 0
  | (a, b) :: t => (a+b)*(2*d-a-b) + marginal d t

def conditional (d : Int) : Rows → Int
  | [] => 0
  | (a, b) :: t => 2*(a*(d-a)+b*(d-b)) + conditional d t

/-- Multiply both traces in (6) by 4d², for two equiprobable states. -/
theorem traceGap (d : Int) (rows : Rows) :
    marginal d rows - conditional d rows = between rows := by
  induction rows with
  | nil => simp [marginal, conditional, between]
  | cons a t ih =>
    obtain ⟨x,y⟩ := a
    simp only [marginal, conditional, between]
    grind

private theorem sqNonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have eq : (-x)*(-x) = x*x := by grind
    rw [← eq]
    exact Int.mul_nonneg hn hn

theorem zero_iff (rows : Rows) :
    between rows = 0 ↔ ∀ p ∈ rows, p.1 = p.2 := by
  have nonneg (zs : Rows) : 0 ≤ between zs := by
    induction zs with
    | nil => simp [between]
    | cons z t ih =>
      obtain ⟨a,b⟩ := z
      simp only [between, Int.pow_succ, Int.pow_zero, Int.one_mul]
      have hx : 0 ≤ (a-b)*(a-b) := sqNonneg _
      omega
  induction rows with
  | nil => simp [between]
  | cons z t ih =>
    obtain ⟨a,b⟩ := z
    have h := nonneg t
    have g : 0 ≤ (a-b)*(a-b) := sqNonneg _
    simp only [between, Int.pow_succ, Int.pow_zero, Int.one_mul, List.forall_mem_cons]
    constructor
    · intro hz
      have hp : (a-b)*(a-b) = 0 := by omega
      have he : a = b := by
        rcases Int.mul_eq_zero.mp hp with h1 | h1 <;> omega
      exact ⟨he, ih.mp (by omega)⟩
    · rintro ⟨he, ht⟩
      simp [he, ih.mpr ht]

example : marginal 11 [(5,5),(1,5),(5,1)] -
          conditional 11 [(5,5),(1,5),(5,1)] = 32 := by decide

end Ideas.ATG.Probe

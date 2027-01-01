import Std

/-! The algebra of splicing on disjoint pieces. A relation need only hold
    away from an exceptional set, which may depend on its coefficients. -/
set_option warningAsError true
namespace Gln.SelectorCuts

variable {X : Type}
def chooses (allowed : X → Int → Prop) (f : X → Int) : Prop :=
  ∀ x, allowed x (f x)

def splice (s : X → Bool) (f g : X → Int) (x : X) : Int :=
  if s x then f x else g x

theorem closed (allowed : X → Int → Prop) (s : X → Bool) (f g : X → Int)
    (hf : chooses allowed f) (hg : chooses allowed g) :
    chooses allowed (splice s f g) := by
  intro x
  unfold splice
  split
  · exact hf x
  · exact hg x

def cut (s : X → Bool) (f g : X → Int) (x : X) := splice s f g x - g x

def mix (s : Nat → X → Bool) (f g : X → Int) (a : Nat → Int) (x : X) : Nat → Int
  | 0 => 0
  | n+1 => mix s f g a x n + a n * cut (s n) f g x

theorem single (s : Nat → X → Bool) (f g : X → Int) (a : Nat → Int)
    (x : X) (i n : Nat) (hit : s i x = true)
    (off : ∀ j < n, j ≠ i → s j x = false) :
    mix s f g a x n = if i < n then a i * (f x - g x) else 0 := by
  induction n with
  | zero => simp [mix]
  | succ n ih =>
    rw [mix, ih (fun j h => off j (by omega))]
    by_cases eq : n = i
    · subst n
      simp [cut, splice, hit]
    · have h : i < n+1 ↔ i < n := by omega
      simp [cut, splice, off n (by omega) eq, h]

def Witnesses (s : Nat → X → Bool) (f g : X → Int) (n : Nat)
    (null : (X → Prop) → Prop) : Prop :=
  ∀ i < n, ∀ E, null E → ∃ x, ¬ E x ∧ f x ≠ g x ∧ s i x = true ∧
    ∀ j < n, j ≠ i → s j x = false

theorem independent {s : Nat → X → Bool} {f g : X → Int} {n : Nat}
    {null : (X → Prop) → Prop} (rich : Witnesses s f g n null)
    (a : Nat → Int) (E : X → Prop) (small : null E)
    (rel : ∀ x, ¬ E x → mix s f g a x n = 0) : ∀ i < n, a i = 0 := by
  intro i h
  obtain ⟨x,out,diff,hit,off⟩ := rich i h E small
  have z := rel x out
  rw [single s f g a x i n hit off, if_pos h] at z
  exact (Int.mul_eq_zero.mp z).resolve_right (by omega)

theorem obstruction {s : Nat → X → Bool} {f g : X → Int} {n : Nat}
    {null : (X → Prop) → Prop} (rich : Witnesses s f g n null)
    (dep : ∃ a E, null E ∧ (∀ x, ¬ E x → mix s f g a x n = 0) ∧
      ∃ i < n, a i ≠ 0) : False := by
  obtain ⟨a,E,h,r,i,l,w⟩ := dep
  exact w (independent rich a E h r i l)

/-- A translated point mask has its witness at the inverse shift. -/
theorem translated (move : Nat → X → X) (x : Nat → X) (p : X)
    (diag : ∀ i, move i (x i) = p) (off : ∀ i j, j ≠ i → move j (x i) ≠ p)
    (n : Nat) [DecidableEq X] :
    Witnesses (fun i z => decide (move i z = p)) (fun _ => 1) (fun _ => 0) n
      (fun E => ∀ z, ¬ E z) := by
  intro i _ E empty
  exact ⟨x i, empty _, by simp, by simp [diag], fun j _ h => by simp [off i j h]⟩

end Gln.SelectorCuts

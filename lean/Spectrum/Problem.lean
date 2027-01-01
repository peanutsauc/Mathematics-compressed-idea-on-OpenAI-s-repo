import Spectrum.Range
import Spectrum.Tetra

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

/-!
The public statement uses the ordinary definition of the h-fold sumset.
A finite integer set is represented by a duplicate-free list, in any order.
The right side of problem10 does not use the lattice or the simplex.
-/

/-- All sums obtained by adding one member of A at each step, with repetition. -/
def hfold (A : List Int) : Nat → List Int
  | 0 => [0]
  | n+1 => unique ((hfold A n).flatMap fun s => A.map fun a => s+a)

theorem hfoldClean (A : List Int) (h : Nat) : (hfold A h).Nodup := by
  cases h with
  | zero => simp [hfold]
  | succ _ => exact clean _

def asList (A : V) := [A 0,A 1,A 2,A 3]

theorem listClean (A : V) : (asList A).Nodup ↔ distinct A := by
  simp only [asList, List.nodup_cons, List.mem_cons, List.not_mem_nil, List.nodup_nil,
    distinct, not_or, not_false_eq_true, and_true, and_assoc]

theorem member (A : V) (a : Int) : a ∈ asList A ↔ ∃ i, A i = a := by
  simp only [asList,List.mem_cons,List.not_mem_nil,or_false]
  constructor
  · rintro (rfl|rfl|rfl|rfl)
    · exact ⟨0,rfl⟩
    · exact ⟨1,rfl⟩
    · exact ⟨2,rfl⟩
    · exact ⟨3,rfl⟩
  · rintro ⟨i,rfl⟩
    revert i
    apply indices <;> simp

theorem positiveCoord {n : Nat} {x : V} (p : onX ((n:Int)+1) x) :
    ∃ i, 0 < x i := by
  apply Classical.byContradiction; intro e
  have h (i : Fin 4) : x i ≤ 0 := by
    have f : ¬0 < x i := fun t => e ⟨i,t⟩
    omega
  have m := p.1
  unfold mass at m
  have := h 0; have := h 1; have := h 2; have := h 3; omega

theorem repeated (A : V) (n : Nat) (s : Int) :
    s ∈ hfold (asList A) n ↔ ∃ x, onX n x ∧ dot A x = s := by
  induction n generalizing s with
  | zero =>
    simp only [hfold,List.mem_singleton,Int.natCast_zero]
    constructor
    · rintro rfl
      exact ⟨0,⟨by simp [mass],fun _ => Int.le_refl _⟩,by simp [dot]⟩
    · rintro ⟨x,⟨m,p⟩,rfl⟩
      have := p 0; have := p 1; have := p 2; have := p 3
      unfold mass at m
      have eq : x = 0 := by apply ext <;> simp only [vzero] <;> omega
      simp [eq,dot]
  | succ n ih =>
    simp only [hfold,inUnique,List.mem_flatMap,List.mem_map,member,ih,Int.natCast_succ]
    constructor
    · rintro ⟨_,⟨x,⟨m,p⟩,rfl⟩,_,⟨i,rfl⟩,rfl⟩
      refine ⟨x+unit i,⟨by simp [m,unitMass],?_⟩,by simp [unitDot]⟩
      intro j; have := p j; have := unitPos i j; simp only [vadd]; omega
    · rintro ⟨x,h,rfl⟩
      obtain ⟨i,e⟩ := positiveCoord h
      refine ⟨dot A (x-unit i),⟨x-unit i,⟨by simp [unitMass,h.1],?_⟩,rfl⟩,
        A i,⟨i,rfl⟩,by simp [unitDot]⟩
      intro j
      by_cases q : j = i
      · subst j; simp [unit]; omega
      · simpa [unit,q] using h.2 j

theorem hfoldSize (A : V) (h : Nat) :
    ((hfold (asList A) h).length:Int) = size h A := by
  have perm : (hfold (asList A) h).Perm (sums h A) := by
    apply same _ _ (hfoldClean _ _) (clean _)
    intro x; rw [repeated]; exact memSums.symm
  exact congrArg Int.ofNat perm.length_eq

theorem fourList (l : List Int) (len : l.length = 4) : ∃ A, asList A = l := by
  cases l with
  | nil => simp at len
  | cons a l =>
    cases l with
    | nil => simp at len
    | cons b l =>
      cases l with
      | nil => simp at len
      | cons c l =>
        cases l with
        | nil => simp at len
        | cons d l =>
          have h : l = [] := List.length_eq_zero_iff.mp (by simpa using len)
          subst l; exact ⟨vec a b c d,rfl⟩

/-- The mathematical target, defined solely by finite sets and iterated addition. -/
def attainable (h : Nat) (n : Int) : Prop :=
  ∃ A : List Int, A.Nodup ∧ A.length = 4 ∧ ((hfold A h).length : Int) = n

/-- A terminating expression with six integer parameters bounded by h is exact. -/
theorem problem10 (h : Nat) (hh : 0 < h) (n : Int) :
    n ∈ spectrum h ↔ attainable h n := by
  rw [spectrum_iff (by omega)]
  constructor
  · rintro ⟨A,d,rfl⟩
    exact ⟨asList A,(listClean A).mpr d,rfl,hfoldSize A h⟩
  · rintro ⟨l,nd,len,rfl⟩
    obtain ⟨A,rfl⟩ := fourList l len
    exact ⟨A,(listClean A).mp nd,(hfoldSize A h).symm⟩

/-- Counting distinct sizes. The list is exhaustive and has no repeats.
Every other duplicate-free listing of exactly those sizes has this length. -/
theorem problem10Count (h : Nat) (hh : 0 < h) :
    (spectrum h).Nodup ∧ (∀ n, n ∈ spectrum h ↔ attainable h n) ∧
    ∀ l : List Int, l.Nodup → (∀ n, n ∈ l ↔ attainable h n) → l.length = number h := by
  refine ⟨clean _,problem10 h hh,?_⟩
  intro l nd eq
  have p : l.Perm (spectrum h) :=
    same _ _ nd (clean _) (fun n => (eq n).trans (problem10 h hh n).symm)
  exact p.length_eq

end Quad

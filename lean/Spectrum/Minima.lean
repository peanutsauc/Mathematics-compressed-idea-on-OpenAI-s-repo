import Spectrum.Fibers

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

theorem smallest {α : Type} (P : α → Prop) (f : α → Nat) (e : ∃ x, P x) :
    ∃ x, P x ∧ ∀ y, P y → f x ≤ f y := by
  obtain ⟨a,ha⟩ := e
  generalize eu : f a = m
  induction m using Nat.strongRecOn generalizing a with
  | ind m ih =>
    by_cases b : ∃ z, P z ∧ f z < m
    · obtain ⟨z,hz,k⟩ := b
      exact ih _ k z hz rfl
    · refine ⟨a,ha,?_⟩
      intro y hy
      have ht : ¬ f y < m := fun t => b ⟨y,hy,t⟩
      omega

theorem degNonneg (u : V) : 0 ≤ deg u := by
  unfold deg mass low; omega

theorem degPos {u : V} (h : mass u = 0) (n : u ≠ 0) : 0 < deg u := by
  apply Classical.byContradiction
  intro k
  apply n
  unfold deg mass low at k
  unfold mass at h
  apply ext <;> simp only [vzero] <;> omega

theorem boundEntry (u : V) (h : mass u = 0) : ∀ i, -deg u ≤ u i ∧ u i ≤ deg u := by
  have a (r : V) : ∀ i, -deg r ≤ r i := by
    unfold deg mass low; apply indices <;> omega
  intro i
  have := a u i
  have e := a (-u) i; rw [degNeg u h,vneg] at e; omega

theorem singleton (u A : V) (h : pos u) (p : mass u = 1) :
    dot A u = A 0 ∨ dot A u = A 1 ∨ dot A u = A 2 ∨ dot A u = A 3 := by
  have := h 0; have := h 1; have := h 2; have := h 3
  unfold mass at p
  have t : (u 0=1 ∧ u 1=0 ∧ u 2=0 ∧ u 3=0) ∨ (u 0=0 ∧ u 1=1 ∧ u 2=0 ∧ u 3=0)
        ∨ (u 0=0 ∧ u 1=0 ∧ u 2=1 ∧ u 3=0) ∨ (u 0=0 ∧ u 1=0 ∧ u 2=0 ∧ u 3=1) := by omega
  rcases t with t|t|t|t <;> simp [dot,t.1,t.2.1,t.2.2.1,t.2.2.2]

theorem twoLe {A u : V} (a : distinct A) (r : rel A u) (n : u ≠ 0) : 2 ≤ deg u := by
  have hp := degPos r.1 n
  by_cases t : deg u = 1
  · have p : pos (u+low u) := by intro i; simp only [vadd,low]; omega
    have m : mass (u+low u) = 1 := by rw [massAdd,r.1,Int.zero_add]; exact t
    have z := singleton (low u) A (lowPos u) t
    have w (s : V) (hs : pos s) (ms : mass s = 1) (i : Fin 4)
        (e : dot A s = A i) : s i = 1 := by
      have := hs 0; have := hs 1; have := hs 2; have := hs 3
      unfold mass at ms
      have g : (s 0=1 ∧ s 1=0 ∧ s 2=0 ∧ s 3=0) ∨ (s 0=0 ∧ s 1=1 ∧ s 2=0 ∧ s 3=0)
        ∨ (s 0=0 ∧ s 1=0 ∧ s 2=1 ∧ s 3=0) ∨ (s 0=0 ∧ s 1=0 ∧ s 2=0 ∧ s 3=1) := by omega
      unfold distinct at a
      revert i
      apply indices <;> intro e <;> rcases g with k|k|k|k <;>
        simp [dot,k.1,k.2.1,k.2.2.1,k.2.2.2] at e ⊢ <;> omega
    have fail (i : Fin 4) (e : dot A (low u) = A i) : False := by
      have j := w (low u) (lowPos u) t i e
      have k := w _ p m i (by rw [dotAdd,r.2,Int.zero_add,e])
      simp only [low,vadd] at j k; omega
    rcases z with e|e|e|e <;> exact False.elim (fail _ e)
  · omega

def det (u v : V) := u 1*v 2-u 2*v 1

theorem detFree {u v : V} (d : det u v ≠ 0) : free u v := by
  intro i j e
  have a := congrFun e 1; have b := congrFun e 2
  simp only [vsm,vadd,vzero] at a b
  have p : i*det u v = 0 := by
    unfold det
    have := congrArg (fun z => z*v 2) a
    have := congrArg (fun z => z*v 1) b
    dsimp at *; grind
  have q : j*det u v = 0 := by
    unfold det
    have := congrArg (fun z => z*u 2) a
    have := congrArg (fun z => z*u 1) b
    dsimp at *; grind
  exact ⟨(Int.mul_eq_zero.mp p).resolve_right d,(Int.mul_eq_zero.mp q).resolve_right d⟩

def seed (a b c : Int) := vec (-(a+b+c)) a b c
@[simp] theorem seedMass (a b c : Int) : mass (seed a b c) = 0 := by
  change -(a+b+c)+a+b+c=0; omega
@[simp] theorem dotSeed (A : V) (a b c : Int) :
    dot A (seed a b c) = (A 1-A 0)*a + (A 2-A 0)*b + (A 3-A 0)*c := by
  change A 0 * (-(a+b+c)) + A 1*a + A 2*b + A 3*c = _
  grind

theorem independent {A u : V} (a : distinct A) (r : rel A u) (n : u ≠ 0) :
    ∃ v, rel A v ∧ det u v ≠ 0 := by
  have d : A 3-A 0 ≠ 0 := by unfold distinct at a; omega
  by_cases t : u 1 = 0
  · have m : u 2 ≠ 0 := by
      intro e
      have m := r.1; unfold mass at m
      have g := r.2; unfold dot at g
      have h : (A 3-A 0)*u 3 = 0 := by
        rw [show u 0 = -u 3 by omega,t,e] at g; grind
      have := (Int.mul_eq_zero.mp h).resolve_left d
      apply n; apply ext <;> simp only [vzero] <;> omega
    refine ⟨seed (A 3-A 0) 0 (A 0-A 1),⟨by simp,by rw [dotSeed]; grind⟩,?_⟩
    change u 1*0-u 2*(A 3-A 0) ≠ 0
    have := Int.mul_ne_zero m d; simp [this]
  · refine ⟨seed 0 (A 3-A 0) (A 0-A 2),⟨by simp,by rw [dotSeed]; grind⟩,?_⟩
    change u 1*(A 3-A 0)-u 2*0 ≠ 0
    simpa only [Int.mul_zero,Int.sub_zero] using Int.mul_ne_zero t d

end Quad

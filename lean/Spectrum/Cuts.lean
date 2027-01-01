import Spectrum.Boxes
import FourSpectrum

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def pack (r s : V) : FourSpectrum.State :=
  [(r 0,s 0),(r 1,s 1),(r 2,s 2),(r 3,s 3)]
def fuel (r s : V) := FourSpectrum.cost (pack r s)
def active (r s : V) : Prop := opp r s ∧ opp s r
instance (r s : V) : Decidable (active r s) := by unfold active opp; infer_instance

theorem pays {r s : V} (a : active r s) :
    fuel r (r+s) < fuel r s ∧ fuel (r+s) s < fuel r s := by
  have pw (x y : V) (h : opp x y) : 0 < FourSpectrum.first (pack x y) := by
    obtain ⟨i,e,f⟩ := h
    have p : 0 < FourSpectrum.width (x i) (y i) := by
      unfold FourSpectrum.width FourSpectrum.loss; omega
    simp only [FourSpectrum.first,pack,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
    revert p
    clear e f
    revert i
    apply indices <;> intro <;> omega
  have t := FourSpectrum.budget (pack r s)
  have p := pw r s a.1
  change fuel r (r+s) + fuel (r+s) s + _ + _ ≤ fuel r s at t
  omega

def corr : Nat → Int → V → V → Int
  | 0, _, _, _ => 0
  | n+1,h,r,s =>
    if active r s then
      box (h-deg (r+s)) (mass (breadth r s)) (mass (breadth s r)) +
        corr n h r (r+s) + corr n h (r+s) s
    else 0

def full (h : Int) (r s : V) := corr (fuel r s) h r s

theorem cutCount (n : Nat) (h : Int) (r s : V) (bound : fuel r s ≤ n) :
    count (points h) (fun x => hole x r s) = corr n h r s := by
  induction n generalizing r s with
  | zero =>
    rw [corr]
    refine zeroCount _ _ ?_
    intro x hx ht
    have p := (inX.mp hx).2
    have := pays (r:=r) (s:=s)
      ⟨crossNeeded p ht.1 ht.2.2,crossNeeded p ht.2.1 (swapInside ht.2.2)⟩
    omega
  | succ n ih =>
    rw [corr]
    split
    next a =>
      obtain ⟨l,b⟩ := pays a
      rw [← cornerSum,← ih r (r+s) (by omega),← ih (r+s) s (by omega)]
      suffices ∀ t : List V, (∀ x ∈ t, pos x) →
          count t (fun x => hole x r s) = count t (fun x => corner x r s) +
            count t (fun x => hole x r (r+s)) + count t (fun x => hole x (r+s) s)
        from this _ (fun _ hx => (inX.mp hx).2)
      intro t
      induction t with
      | nil => intro; rfl
      | cons x xs ind =>
        intro ht
        have e := localSplit x r s (ht x (by simp))
        have e' := ind (fun y hy => ht y (by simp [hy]))
        simp only [count,total,List.map_cons,List.sum_cons] at e' ⊢
        omega
    next a =>
      refine zeroCount _ _ ?_
      intro x hx ht
      have p := (inX.mp hx).2
      exact a ⟨crossNeeded p ht.1 ht.2.2,crossNeeded p ht.2.1 (swapInside ht.2.2)⟩

theorem fullEq (h : Int) (r s : V) :
    count (points h) (fun x => hole x r s) = full h r s :=
  cutCount _ _ _ _ (Nat.le_refl _)

def formula (h : Int) (r s : V) :=
  box h (deg r) (deg s) - full h r s - full h r (-s)

end Quad

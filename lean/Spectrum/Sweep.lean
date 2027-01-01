import Spectrum.Cuts

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def further (x u v : V) := step x v ∨ step x u ∨ inside x u v ∨ inside x u (-v)
def below (x u v : V) := inside x u (-v) ∧ ¬step x u
def incoming (x u v : V) := step x (-v) ∧ below x u v
def outgoing (x u v : V) := step x v ∧ below (x+v) u v

theorem incompatible {x u v : V} (p : pos x) (n : ¬step x u)
    (up : inside x u v) (dn : inside x u (-v)) : False := by
  obtain ⟨k,t⟩ := bad n
  have aux (w : V) (e : inside x u w) : 0 < w k := by
    obtain ⟨i,j,hi,hj,h⟩ := e
    have y := repeatBad (p k) t hi
    have y' := h k
    simp only [vadd,vsm] at y'
    apply Classical.byContradiction
    intro a
    have := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ j by omega) (show w k ≤ 0 by omega)
    omega
  have := aux v up
  have := aux (-v) dn
  simp only [vneg] at this; omega

theorem slide (x u v : V) (p : pos x) :
    below (x+v) u v ↔ below x u v ∨ (step x u ∧ ¬step x (u+v)) := by
  have move : step (x+v) u ↔ step x (u+v) := by
    unfold step pos; apply forall_congr'; intro i; simp only [vadd]; omega
  have block (e : below x u v) : ¬ step x (u+v) := by
    intro t
    apply incompatible p e.2 _ e.1
    refine ⟨1,1,by decide,by decide,?_⟩
    intro i; simpa using t i
  unfold below
  rw [move]
  constructor
  · rintro ⟨⟨a,b,ha,hb,t⟩,n⟩
    by_cases r : step x u
    · exact .inr ⟨r,n⟩
    left
    refine ⟨⟨a,b-1,ha,?_,?_⟩,r⟩
    · by_cases e : b = 1
      · subst b
        obtain ⟨k,hk⟩ := bad r
        have := repeatBad (p k) hk ha
        have tt := t k; simp only [vadd,vsm,vneg,Int.one_mul] at tt; omega
      · omega
    · intro k
      have := t k
      simp only [vadd,vsm,vneg,Int.sub_mul,Int.one_mul] at this ⊢; omega
  · rintro (e | ⟨r,n⟩)
    · refine ⟨?_,block e⟩
      obtain ⟨a,b,ha,hb,t⟩ := e.1
      refine ⟨a,b+1,ha,by omega,?_⟩
      intro k; have := t k
      simp only [vadd,vsm,vneg,Int.add_mul,Int.one_mul] at this ⊢; omega
    · refine ⟨⟨1,1,by decide,by decide,?_⟩,n⟩
      intro k; have := r k
      simp only [vadd,vsm,vneg,Int.one_mul] at this ⊢; omega

theorem balance (x u v : V) (p : pos x) :
    bit (further x u v) + bit (square x u v) + bit (outgoing x u v) =
      bit (step x v) + bit (step x u) + bit (hole x u v) +
      bit (hole x u (-v)) + bit (incoming x u v) := by
  have bot : bit (incoming x u v) + bit (hole x u (-v)) = bit (below x u v) := by
    by_cases b : step x (-v) <;>
      simp [incoming,hole,below,b,and_comm]
  have top :
      bit (further x u v) + bit (square x u v) + bit (outgoing x u v) =
      bit (step x v) + bit (step x u) + bit (hole x u v) + bit (below x u v) := by
    unfold outgoing
    rw [slide x u v p]
    by_cases h : step x v
    · by_cases t : step x u
      · by_cases e : step x (u+v) <;> simp [further,square,below,hole,h,t,e]
      · simp [further,square,hole,h,t]
    · by_cases t : step x u
      · simp [further,square,below,hole,h,t]
      · by_cases e : inside x u v
        · have f : ¬inside x u (-v) := incompatible p t e
          simp [further,square,below,hole,h,t,e,f]
        · simp [further,square,below,hole,h,t,e]
  omega

theorem exchange (h : Int) (u v : V) (m : mass v = 0) :
    count (points h) (fun x => outgoing x u v) =
    count (points h) (fun x => incoming x u v) := by
  refine counting _ _ (pointsClean _) (pointsClean _) (fun x => x+v) (fun y => y-v) ?_ ?_
  · intro x hx t
    obtain ⟨e,p⟩ := inX.mp hx
    refine ⟨inX.mpr ⟨by simp [m,e],t.1⟩,⟨?_,t.2⟩,?_⟩
    · intro i; have := p i; simp only [vadd,vneg]; omega
    · funext i; simp
  · intro y hy t
    obtain ⟨e,p⟩ := inX.mp hy
    have k : y-v+v = y := by funext i; simp
    refine ⟨inX.mpr ⟨by simp [m,e],?_⟩,?_,k⟩
    · intro i; have := t.1 i; simp only [vadd,vsub,vneg] at this ⊢; omega
    · unfold outgoing step
      rw [k]; exact ⟨p,t.2⟩

theorem lost (h : Int) (u v : V) (m : mass v = 0) :
    tetra h - count (points h) (fun x => further x u v) = formula h u v := by
  have e (l : List V) (p : ∀ x ∈ l, pos x) :
      count l (fun x => further x u v) + count l (fun x => square x u v) +
      count l (fun x => outgoing x u v) =
      count l (fun x => step x v) + count l (fun x => step x u) +
      count l (fun x => hole x u v) + count l (fun x => hole x u (-v)) +
      count l (fun x => incoming x u v) := by
    induction l with
    | nil => rfl
    | cons a l ih =>
      have eq := balance a u v (p a (by simp))
      have ee := ih (fun x hx => p x (by simp [hx]))
      simp only [count,total,List.map_cons,List.sum_cons] at ee ⊢
      omega
  have t := e (points h) (fun _ hx => (inX.mp hx).2)
  rw [exchange h u v m,fullEq,fullEq,one,one,four] at t
  unfold formula box; omega

end Quad

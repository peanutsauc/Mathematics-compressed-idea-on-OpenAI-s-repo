import Spectrum.Space

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def step (x r : V) := pos (x+r)
def inside (x r s : V) := ∃ i j : Int, 0 < i ∧ 0 < j ∧ step x (sm i r + sm j s)
def hole (x r s : V) := ¬step x r ∧ ¬step x s ∧ inside x r s
def corner (x r s : V) := ¬step x r ∧ ¬step x s ∧ step x (r+s)
def opp (r s : V) := ∃ i, r i < 0 ∧ 0 < s i

theorem bad {x r : V} (n : ¬step x r) : ∃ i, x i+r i < 0 := by
  apply Classical.byContradiction
  intro e
  apply n
  intro i
  change 0 ≤ x i+r i
  have h : ¬ x i+r i < 0 := fun t => e ⟨i,t⟩
  omega

theorem repeatBad {x r a : Int} (hx : 0 ≤ x) (n : x+r < 0) (ha : 0 < a) :
    x + a*r < 0 := by
  have := Int.mul_le_mul_of_nonpos_right (show 1 ≤ a by omega) (show r ≤ 0 by omega)
  omega

theorem crossNeeded {x r s : V} (hx : pos x) (hr : ¬step x r) (t : inside x r s) :
    opp r s := by
  obtain ⟨k,hk⟩ := bad hr
  obtain ⟨a,b,ha,hb,h⟩ := t
  have h₁ := repeatBad (hx k) hk ha
  have h₂ := h k
  simp only [vadd,vsm] at h₂
  have hk' := hx k
  refine ⟨k,by omega,?_⟩
  apply Classical.byContradiction
  intro e
  have := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ b by omega) (show s k ≤ 0 by omega)
  omega

theorem swapInside {x r s : V} (t : inside x r s) : inside x s r := by
  obtain ⟨a,b,ha,hb,h⟩ := t
  refine ⟨b,a,hb,ha,?_⟩
  intro k
  have := h k
  simp only [vadd] at *
  omega

theorem force {x r w : V} (hx : pos x) (t : inside x r w)
    {k : Fin 4} (hk : x k+w k < 0) : 0 < r k := by
  obtain ⟨a,b,ha,hb,h⟩ := t
  have h₁ := repeatBad (hx k) hk hb
  have h₂ := h k
  simp only [vadd,vsm] at h₂
  apply Classical.byContradiction
  intro e
  have := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ a by omega) (show r k ≤ 0 by omega)
  omega

theorem localSplit (x r s : V) (hx : pos x) :
    bit (hole x r s) = bit (corner x r s) + bit (hole x r (r+s)) +
      bit (hole x (r+s) s) := by
  have fromLeft : hole x r (r+s) → hole x r s ∧ ¬hole x (r+s) s := by
    rintro ⟨hr,hn,ht⟩
    obtain ⟨k,hk⟩ := bad hn
    have hp := force hx ht hk
    have hn' : ¬step x s := by
      intro h; have := h k; simp only [vadd] at hk this; omega
    refine ⟨⟨hr,hn',?_⟩,?_⟩
    · obtain ⟨a,b,ha,hb,h⟩ := ht
      refine ⟨a+b,b,by omega,hb,?_⟩
      intro i; have := h i
      simp only [vadd,vsm,Int.add_mul,Int.mul_add] at this ⊢
      omega
    · intro h
      have := force hx (swapInside h.2.2) hk
      have h0 := hx k
      simp only [vadd] at hk; omega
  have fromRight : hole x (r+s) s → hole x r s := by
    rintro ⟨hn,hs,ht⟩
    obtain ⟨k,hk⟩ := bad hn
    have hp := force hx (swapInside ht) hk
    refine ⟨?_,hs,?_⟩
    · intro h; have := h k; simp only [vadd] at hk this; omega
    · obtain ⟨a,b,ha,hb,h⟩ := ht
      refine ⟨a,a+b,ha,by omega,?_⟩
      intro i; have := h i
      simp only [vadd,vsm,Int.add_mul,Int.mul_add] at this ⊢
      omega
  by_cases hw : step x (r+s)
  · have w : inside x r s := by
      refine ⟨1,1,by decide,by decide,?_⟩
      intro k; simpa using hw k
    simp [hole,corner,w,hw]
  have cover : hole x r s → hole x r (r+s) ∨ hole x (r+s) s := by
    rintro ⟨hr,hs,a,b,ha,hb,ht⟩
    by_cases h : a = b
    · subst b
      obtain ⟨k,hk⟩ := bad hw
      have := repeatBad (hx k) hk ha
      have hp := ht k
      simp only [vadd,vsm,Int.mul_add] at this hp; omega
    by_cases e : b < a
    · left
      refine ⟨hr,hw,a-b,b,by omega,hb,?_⟩
      intro i; have := ht i
      simp only [vadd,vsm,Int.sub_mul,Int.mul_add] at this ⊢; omega
    · right
      refine ⟨hw,hs,a,b-a,ha,by omega,?_⟩
      intro i; have := ht i
      simp only [vadd,vsm,Int.sub_mul,Int.mul_add] at this ⊢; omega
  have nc : ¬corner x r s := fun h => hw h.2.2
  by_cases l : hole x r (r+s)
  · rw [yes l,yes (fromLeft l).1,no (fromLeft l).2,no nc]; decide
  by_cases t : hole x (r+s) s
  · rw [no l,yes (fromRight t),yes t,no nc]; decide
  rw [no l,no t,no nc,no (show ¬hole x r s from fun h => (cover h).elim l t)]
  decide

end Quad

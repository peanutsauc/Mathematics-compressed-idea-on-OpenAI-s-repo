import Spectrum.Minima

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

theorem degSm (a : Int) (ha : 0 ≤ a) (u : V) : deg (sm a u) = a * deg u := by
  unfold deg; rw [← massSm]
  apply congrArg mass; funext i
  simp only [low,vsm]
  by_cases t : 0 ≤ u i
  · have k := Int.mul_nonneg ha t
    rw [show max 0 (-u i) = 0 by omega, Int.mul_zero]; omega
  · have k := Int.mul_nonpos_of_nonneg_of_nonpos ha (show u i ≤ 0 by omega)
    rw [show max 0 (-u i) = -u i by omega, Int.mul_neg]; omega

theorem cramer {A u v z : V} (a : distinct A) (r : rel A u) (s : rel A v) (t : rel A z) :
    sm (det u v) z = sm (det z v) u + sm (det u z) v := by
  let y := sm (det u v) z - (sm (det z v) u + sm (det u z) v)
  have e1 : y 1 = 0 := by simp only [y,vsub,vadd,vsm,det]; grind
  have e2 : y 2 = 0 := by simp only [y,vsub,vadd,vsm,det]; grind
  have m : mass y = 0 := by simp [y,r.1,s.1,t.1]
  have g : dot A y = 0 := by simp [y,r.2,s.2,t.2]
  unfold mass at m
  unfold dot at g
  have h : (A 3-A 0)*y 3 = 0 := by
    rw [show y 0 = -y 3 by omega,e1,e2] at g; grind
  have e3 := (Int.mul_eq_zero.mp h).resolve_left (by unfold distinct at a; omega)
  have ez : y = 0 := by apply ext <;> simp only [vzero] <;> omega
  funext i; have k := congrFun ez i
  simp only [y,vsub,vzero] at k; omega

structure Reduced (A u v : V) : Prop where
  fst : rel A u
  snd : rel A v
  nz : u ≠ 0
  detPos : 0 < det u v
  short : ∀ w, rel A w → w ≠ 0 → deg u ≤ deg w
  next : ∀ w, rel A w → 0 < det u w → deg v ≤ deg w
  tie : ∀ w, rel A w → 0 < det u w → deg w = deg v → det u v ≤ det u w

theorem reduction {A : V} (a : distinct A) : ∃ u v, Reduced A u v := by
  have e : ∃ u, rel A u ∧ u ≠ 0 := by
    refine ⟨seed 0 (A 3-A 0) (A 0-A 2),⟨by simp,by rw [dotSeed]; grind⟩,?_⟩
    intro n
    have t := congrFun n 2
    change A 3-A 0 = 0 at t
    unfold distinct at a; omega
  obtain ⟨u,⟨r,n⟩,b⟩ := smallest _ (fun u => (deg u).toNat) e
  have ex : ∃ w, rel A w ∧ 0 < det u w := by
    obtain ⟨w,rw,k⟩ := independent a r n
    by_cases t : 0 < det u w
    · exact ⟨w,rw,t⟩
    · refine ⟨-w,⟨by simp [rw.1],by simp [rw.2]⟩,?_⟩
      simp only [det,vneg,Int.mul_neg] at *; omega
  obtain ⟨v,⟨s,d⟩,c⟩ := smallest _ (fun v => (deg v).toNat) ex
  have e' : ∃ w, rel A w ∧ 0 < det u w ∧ deg w = deg v := ⟨v,s,d,rfl⟩
  obtain ⟨w,⟨t,h,j⟩,f⟩ := smallest _ (fun w => (det u w).toNat) e'
  refine ⟨u,w,r,t,n,h,?_,?_,?_⟩
  · intro z rz nz
    have := b z ⟨rz,nz⟩; have := degNonneg z; omega
  · intro z rz hz
    have := c z ⟨rz,hz⟩; have := degNonneg z; omega
  · intro z rz hz eq
    have := f z ⟨rz,hz,eq.trans j⟩; omega

theorem sortedDeg {A u v : V} (b : Reduced A u v) : deg u ≤ deg v := by
  apply b.short v b.snd
  intro e
  have := b.detPos
  simp [det,e] at this

theorem noSmall {A u v z : V} (b : Reduced A u v) (t : rel A z)
    (i j : Int) (hi : 0 ≤ i) (hj : 0 ≤ j)
    (si : i < det u v) (sj : j < det u v) (sum : i+j ≤ det u v)
    (e : sm (det u v) z = sm i u + sm j v) : i = 0 ∧ j = 0 := by
  have d := b.detPos
  have zd : det u z = j := by
    apply Int.eq_of_mul_eq_mul_left (show det u v ≠ 0 by omega)
    have m := congrArg (det u) e
    simp only [det,vsm,vadd] at m ⊢
    grind
  have l := degLe (sm i u) (sm j v)
  rw [← e,degSm _ (by omega),degSm _ hi,degSm _ hj] at l
  by_cases k : j = 0
  · rw [k,Int.zero_mul,Int.add_zero] at l
    have lt := Int.mul_lt_mul_of_pos_right si (degPos b.fst.1 b.nz)
    have nz : z = 0 := by
      apply Classical.byContradiction
      intro n
      have := Int.mul_le_mul_of_nonneg_left (b.short z t n) (show 0 ≤ det u v by omega)
      omega
    have h : det z v = 0 := by simp [det,nz]
    have tt : i*det u v = det u v*det z v := by
      have m := congrArg (fun x => det x v) e
      simp only [det,vsm,vadd] at m ⊢; grind
    rw [h,Int.mul_zero] at tt
    exact ⟨(Int.mul_eq_zero.mp tt).resolve_right (by omega),k⟩
  · have jp : 0 < det u z := by omega
    have h₁ := Int.mul_le_mul_of_nonneg_left (sortedDeg b) hi
    have h₂ := Int.mul_le_mul_of_nonneg_right sum (degNonneg v)
    rw [Int.add_mul] at h₂
    have lt := Int.le_of_mul_le_mul_left
      (show det u v*deg z ≤ det u v*deg v by omega) d
    have := b.next z t jp
    have := b.tie z t jp (by omega)
    omega

theorem hasBasis {A u v : V} (a : distinct A) (b : Reduced A u v) : Basis A u v := by
  have dp := b.detPos
  have d : det u v ≠ 0 := by omega
  refine ⟨b.fst,b.snd,detFree d,?_⟩
  intro z t
  let D := det u v
  let i := det z v / D
  let j := det u z / D
  let r := det z v % D
  let s := det u z % D
  let w := z - (sm i u + sm j v)
  have rd : 0 ≤ r := Int.emod_nonneg _ d
  have sd : 0 ≤ s := Int.emod_nonneg _ d
  have rl : r < det u v := Int.emod_lt_of_pos _ dp
  have sl : s < det u v := Int.emod_lt_of_pos _ dp
  have rw' : rel A w := by
    simp [rel,w,t.1,t.2,b.fst.1,b.fst.2,b.snd.1,b.snd.2]
  have ew : sm (det u v) w = sm r u + sm s v := by
    funext k
    have h := congrFun (cramer a b.fst b.snd t) k
    simp only [w,r,s,i,j,D,Int.emod_def,vsub,vsm,vadd] at h ⊢
    grind
  have zero : r = 0 ∧ s = 0 := by
    by_cases e : r+s ≤ det u v
    · exact noSmall b rw' r s rd sd rl sl e ew
    · have re : rel A (u+v-w) := by
        simp [rel,b.fst.1,b.fst.2,b.snd.1,b.snd.2,rw'.1,rw'.2]
      have ee : sm (det u v) (u+v-w) = sm (det u v-r) u + sm (det u v-s) v := by
        funext k; have h := congrFun ew k
        simp only [vsm,vsub,vadd] at h ⊢; grind
      have := noSmall b re _ _ (by omega) (by omega) (by omega) (by omega) (by omega) ee
      omega
  refine ⟨i,j,?_⟩
  funext k
  have h := congrFun ew k
  simp only [vsm,zero.1,zero.2,vadd,Int.zero_mul,Int.add_zero] at h
  have hh := (Int.mul_eq_zero.mp h).resolve_left d
  simp only [w,vsub] at hh
  omega

theorem reducedTests {A u v : V} (b : Reduced A u v) :
    deg v ≤ deg (u+v) ∧ deg v ≤ deg (u-v) := by
  have ok : rel A (v-u) := by simp [rel,b.fst.1,b.fst.2,b.snd.1,b.snd.2]
  have e : u-v = -(v-u) := by funext i; simp only [vneg,vsub]; omega
  rw [e,degNeg _ ok.1]
  constructor
  · apply b.next
    · simp [rel,b.fst.1,b.fst.2,b.snd.1,b.snd.2]
    · rw [show det u (u+v) = det u v by simp only [det,vadd]; grind]
      exact b.detPos
  · apply b.next _ ok
    rw [show det u (v-u) = det u v by simp only [det,vsub]; grind]
    exact b.detPos

end Quad

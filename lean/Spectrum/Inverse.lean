import Spectrum.Normals

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def mix (u v w : V) (i j k : Int) := sm i u + sm j v + sm k w

theorem volumeMix (u v w : V) (a b c d e f g h i : Int) :
    vol (mix u v w a b c) (mix u v w d e f) (mix u v w g h i) =
    vol u v w * ((b*f-c*e)*g+(c*d-a*f)*h+(a*e-b*d)*i) := by
  simp only [mix,vol,dot,n0,n1,n2,n3,det,vadd,vsm]
  grind

theorem dividesVol (u v w : V) :
    (content (normal u v) : Int) ∣ vol u v w := by
  let A := normal u v
  let g := Int.gcd (A 1) (A 2)
  have f : (content A : Int) ∣ (g:Int) := Int.gcd_dvd_left _ _
  have a := Int.dvd_trans f (Int.gcd_dvd_left (A 1) (A 2))
  have b := Int.dvd_trans f (Int.gcd_dvd_right (A 1) (A 2))
  have c : (content A : Int) ∣ A 3 := Int.gcd_dvd_right _ _
  obtain ⟨i,hi⟩ := a
  obtain ⟨j,hj⟩ := b
  obtain ⟨k,hk⟩ := c
  change (content A : Int) ∣ dot A w
  refine ⟨i*w 1+j*w 2+k*w 3,?_⟩
  unfold dot
  rw [show A 0 = 0 by rfl,hi,hj,hk]
  grind

theorem primitive {A u v : V} (d : distinct A) (b : Basis A u v) :
    content (normal u v) = 1 := by
  obtain ⟨w,m,_,f⟩ := leastValue (A:=A) d.2.2.1
  have gen (x : V) (p : mass x = 0) : ∃ i j k, x = mix u v w i j k := by
    obtain ⟨k,hk⟩ := f x p
    have r : rel A (x-sm k w) :=
      ⟨by simp [p,m],by rw [dotSub,dotSm,hk]; grind⟩
    obtain ⟨i,j,e⟩ := b.spans _ r
    refine ⟨i,j,k,?_⟩
    unfold mix; rw [← e]; funext t; simp
  obtain ⟨a1,a2,a3,h1⟩ := gen (seed 1 0 0) (by simp)
  obtain ⟨b1,b2,b3,h2⟩ := gen (seed 0 1 0) (by simp)
  obtain ⟨c1,c2,c3,h3⟩ := gen (seed 0 0 1) (by simp)
  have p : vol (seed 1 0 0) (seed 0 1 0) (seed 0 0 1) = 1 := by decide
  rw [h1,h2,h3,volumeMix] at p
  have dvd : (content (normal u v):Int) ∣ (1:Int) := by
    rw [← p]
    exact Int.dvd_trans (dividesVol u v w) ⟨_,rfl⟩
  have q : content (normal u v) ∣ 1 := Int.ofNat_dvd.mp dvd
  exact Nat.eq_one_of_dvd_one q

theorem normalDistinct {A u v : V} (a : distinct A) (b : Reduced A u v) :
    distinct (normal u v) := by
  have base (x : V) (r : rel A x) :
      (A 1-A 0)*x 1 + (A 2-A 0)*x 2 + (A 3-A 0)*x 3 = 0 := by
    have m := r.1; unfold mass at m
    have t := r.2; unfold dot at t
    rw [show x 0 = -(x 1+x 2+x 3) by omega] at t
    grind
  have r := base u b.fst
  have s := base v b.snd
  have e : ∀ i, (A 3-A 0)*normal u v i = det u v*(A i-A 0) := by
    apply indices
    · simp
    · have := congrArg (fun x => x*v 2) r
      have := congrArg (fun x => x*u 2) s
      rw [n1]; unfold det; dsimp at *; grind
    · have := congrArg (fun x => x*v 1) r
      have := congrArg (fun x => x*u 1) s
      rw [n2]; unfold det; dsimp at *; grind
    · rw [n3]; exact Int.mul_comm _ _
  have ne (i j : Fin 4) (n : A i ≠ A j) : normal u v i ≠ normal u v j := by
    intro h
    have p := b.detPos
    have eq := e i
    rw [h,e j] at eq
    have := Int.eq_of_mul_eq_mul_left (show det u v ≠ 0 by omega) eq
    omega
  exact ⟨ne 0 1 a.1,ne 0 2 a.2.1,ne 0 3 a.2.2.1,ne 1 2 a.2.2.2.1,
    ne 1 3 a.2.2.2.2.1,ne 2 3 a.2.2.2.2.2⟩

end Quad

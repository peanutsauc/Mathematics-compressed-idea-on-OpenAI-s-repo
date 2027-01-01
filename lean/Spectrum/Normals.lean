import Spectrum.Reduce

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def normal (u v : V) : V :=
  vec 0 (u 2*v 3-u 3*v 2) (u 3*v 1-u 1*v 3) (det u v)
def vol (u v w : V) := dot (normal u v) w
def content (A : V) := Int.gcd (Int.gcd (A 1) (A 2)) (A 3)

@[simp] theorem n0 (u v : V) : normal u v 0 = 0 := rfl
@[simp] theorem n1 (u v : V) : normal u v 1 = u 2*v 3-u 3*v 2 := rfl
@[simp] theorem n2 (u v : V) : normal u v 2 = u 3*v 1-u 1*v 3 := rfl
@[simp] theorem n3 (u v : V) : normal u v 3 = det u v := rfl

theorem leastValue {A : V} (e : A 0 ≠ A 3) :
    ∃ w, mass w = 0 ∧ 0 < dot A w ∧ ∀ z, mass z = 0 → dot A w ∣ dot A z := by
  have k : ∃ x, mass x = 0 ∧ 0 < dot A x := by
    by_cases t : A 0 < A 3
    · refine ⟨seed 0 0 1,by simp,?_⟩
      rw [dotSeed]; simp; omega
    · refine ⟨seed 0 0 (-1),by simp,?_⟩
      rw [dotSeed]; simp; omega
  obtain ⟨w,⟨p,q⟩,m⟩ := smallest _ (fun w => (dot A w).toNat) k
  refine ⟨w,p,q,?_⟩
  intro z hz
  let u := z-sm (dot A z / dot A w) w
  have t : dot A u = dot A z % dot A w := by
    simp only [u,dotSub,dotSm,Int.emod_def]; grind
  have h := Int.emod_nonneg (dot A z) (show dot A w ≠ 0 by omega)
  have l := Int.emod_lt_of_pos (dot A z) q
  apply Int.dvd_of_emod_eq_zero
  by_cases f : 0 < dot A u
  · have := m u ⟨by simp [u,hz,p],f⟩; omega
  · omega

theorem unitVolume {u v : V} (d : distinct (normal u v))
    (p : content (normal u v) = 1) : ∃ w, mass w = 0 ∧ vol u v w = 1 := by
  let A := normal u v
  obtain ⟨w,m,h,k⟩ := leastValue (A:=A) d.2.2.1
  have g := k (seed 1 0 0) (by simp)
  have j := k (seed 0 1 0) (by simp)
  have l := k (seed 0 0 1) (by simp)
  have a : A 0 = 0 := rfl
  simp only [dotSeed,a,Int.sub_zero,Int.mul_zero,Int.mul_one,Int.add_zero,Int.zero_add] at g j l
  let t := (dot A w).toNat
  have eq : dot A w = (t:Int) := by unfold t; omega
  rw [eq] at g j l
  have dv : t ∣ content A := Int.dvd_gcd (Int.ofNat_dvd.mpr (Int.dvd_gcd g j)) l
  change content A = 1 at p
  rw [p] at dv
  have := Nat.le_of_dvd (by decide : 0 < 1) dv
  refine ⟨w,m,?_⟩
  change dot A w = 1; omega

theorem expand {u v z w : V} (e : vol u v w = 1) (p : mass u = 0)
    (q : mass v = 0) (t : rel (normal u v) z) : span u v z := by
  refine ⟨vol z v w,vol u z w,?_⟩
  have g : vol u v z = 0 := t.2
  have coord (i : Fin 4)
      (id : vol u v w*z i =
        vol z v w*u i + vol u z w*v i + vol u v z*w i) :
      z i = (sm (vol z v w) u + sm (vol u z w) v) i := by
    rw [e,g,Int.one_mul,Int.zero_mul,Int.add_zero] at id; exact id
  have h1 := coord 1 (by simp only [vol,dot,n0,n1,n2,n3,det]; grind)
  have h2 := coord 2 (by simp only [vol,dot,n0,n1,n2,n3,det]; grind)
  have h3 := coord 3 (by simp only [vol,dot,n0,n1,n2,n3,det]; grind)
  apply ext _ h1 h2 h3
  have h0 := t.1
  have m : mass (sm (vol z v w) u + sm (vol u z w) v) = 0 := by simp [p,q]
  unfold mass at m h0; omega

theorem fromNormal {u v : V} (p : mass u = 0) (q : mass v = 0)
    (d : distinct (normal u v)) (g : content (normal u v) = 1) :
    Basis (normal u v) u v := by
  obtain ⟨w,_,e⟩ := unitVolume d g
  have nz := d.2.2.1
  rw [n0,n3] at nz
  refine ⟨⟨p,?_⟩,⟨q,?_⟩,detFree (Ne.symm nz),fun _ t => expand e p q t⟩ <;>
    simp only [dot,n0,n1,n2,n3,det] <;> grind

end Quad

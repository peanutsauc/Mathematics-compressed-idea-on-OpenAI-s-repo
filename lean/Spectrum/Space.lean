import Spectrum.Finite

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

abbrev V := Fin 4 → Int
instance : Add V := ⟨fun u v i => u i + v i⟩
instance : Neg V := ⟨fun u i => -u i⟩
instance : Sub V := ⟨fun u v i => u i - v i⟩
instance : Zero V := ⟨fun _ => 0⟩
instance : DecidableEq V := fun u v =>
  decidable_of_iff (∀ i, u i = v i) ⟨funext, fun e => congrFun e⟩

def vec (a b c d : Int) : V := fun i =>
  match i.val with
  | 0 => a
  | 1 => b
  | 2 => c
  | _ => d

def sm (a : Int) (u : V) : V := fun i => a * u i

@[simp] theorem vadd (u v : V) (i : Fin 4) : (u+v) i = u i + v i := rfl
@[simp] theorem vsub (u v : V) (i : Fin 4) : (u-v) i = u i - v i := rfl
@[simp] theorem vneg (u : V) (i : Fin 4) : (-u) i = -(u i) := rfl
@[simp] theorem vzero (i : Fin 4) : (0 : V) i = 0 := rfl
@[simp] theorem vsm (a : Int) (u : V) (i : Fin 4) : sm a u i = a * u i := rfl

theorem ext {x y : V} (a : x 0 = y 0) (b : x 1 = y 1) (c : x 2 = y 2)
    (d : x 3 = y 3) : x = y := by
  funext i
  match i with
  | ⟨0,_⟩ => exact a
  | ⟨1,_⟩ => exact b
  | ⟨2,_⟩ => exact c
  | ⟨3,_⟩ => exact d

theorem indices (P : Fin 4 → Prop) (a : P 0) (b : P 1) (c : P 2) (d : P 3) :
    ∀ i, P i := by
  intro i
  match i with
  | ⟨0,_⟩ => exact a
  | ⟨1,_⟩ => exact b
  | ⟨2,_⟩ => exact c
  | ⟨3,_⟩ => exact d

def mass (u : V) := u 0 + u 1 + u 2 + u 3
def dot (A x : V) := A 0*x 0 + A 1*x 1 + A 2*x 2 + A 3*x 3
def low (u : V) : V := fun i => max 0 (-(u i))
def deg (u : V) := mass (low u)
def pos (x : V) := ∀ i, 0 ≤ x i
def onX (h : Int) (x : V) := mass x = h ∧ pos x
def rel (A u : V) := mass u = 0 ∧ dot A u = 0
def distinct (a : V) :=
  a 0 ≠ a 1 ∧ a 0 ≠ a 2 ∧ a 0 ≠ a 3 ∧ a 1 ≠ a 2 ∧ a 1 ≠ a 3 ∧ a 2 ≠ a 3

@[simp] theorem massAdd (x y : V) : mass (x+y) = mass x + mass y := by
  simp only [mass,vadd]; omega
@[simp] theorem massSub (x y : V) : mass (x-y) = mass x - mass y := by
  simp only [mass,vsub]; omega
@[simp] theorem massNeg (x : V) : mass (-x) = -mass x := by
  simp only [mass,vneg]; omega
@[simp] theorem massSm (a : Int) (x : V) : mass (sm a x) = a * mass x := by
  simp [mass,Int.mul_add]
@[simp] theorem dotAdd (A x y : V) : dot A (x+y) = dot A x + dot A y := by
  simp only [dot,vadd,Int.mul_add]; omega
@[simp] theorem dotSub (A x y : V) : dot A (x-y) = dot A x - dot A y := by
  simp only [dot,vsub,Int.mul_sub]; omega
@[simp] theorem dotNeg (A x : V) : dot A (-x) = -dot A x := by
  simp only [dot,vneg,Int.mul_neg]; omega
@[simp] theorem dotSm (A : V) (a : Int) (x : V) : dot A (sm a x) = a * dot A x := by
  simp only [dot,vsm]; grind
theorem massMono {x y : V} (e : ∀ i, x i ≤ y i) : mass x ≤ mass y := by
  unfold mass
  have := e 0; have := e 1; have := e 2; have := e 3
  omega
theorem degNeg (x : V) (h : mass x = 0) : deg (-x) = deg x := by
  simp only [deg,mass,low,vneg] at *
  omega
theorem degLe (x y : V) : deg (x+y) ≤ deg x + deg y := by
  unfold deg; rw [← massAdd]
  apply massMono; intro i; simp only [low,vadd]; omega

def grid (h : Int) : List Int := (List.range (2*h+1).toNat).map (fun (i : Nat) => (i:Int)-h)

@[simp] theorem gridMem (h x : Int) : x ∈ grid h ↔ -h ≤ x ∧ x ≤ h := by
  simp only [grid,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨i,hi,he⟩; omega
  · intro hx; exact ⟨(x+h).toNat,by omega,by omega⟩

def tuples (h : Int) : List V :=
  (grid h).flatMap fun a => (grid h).flatMap fun b =>
    (grid h).flatMap fun c => (grid h).map fun d => vec a b c d

theorem tuplesMem (h : Int) (x : V) : x ∈ tuples h ↔ ∀ i, -h ≤ x i ∧ x i ≤ h := by
  simp only [tuples,List.mem_flatMap,List.mem_map,gridMem]
  constructor
  · rintro ⟨a,ha,b,hb,c,hc,d,hd,rfl⟩
    exact indices _ ha hb hc hd
  · intro t
    exact ⟨x 0,t 0,x 1,t 1,x 2,t 2,x 3,t 3,ext rfl rfl rfl rfl⟩

def points (h : Int) : List V :=
  unique ((tuples h).filter fun x => decide (mass x = h ∧ ∀ i, 0 ≤ x i))

theorem pointsClean (h : Int) : (points h).Nodup := clean _

@[simp] theorem inX {h : Int} {x : V} : x ∈ points h ↔ onX h x := by
  simp only [points,inUnique,List.mem_filter,decide_eq_true_eq,tuplesMem]
  refine ⟨fun t => t.2, fun t => ⟨?_,t⟩⟩
  obtain ⟨e,p⟩ := t
  unfold mass at e
  have := p 0; have := p 1; have := p 2; have := p 3
  apply indices <;> omega

def sums (h : Int) (A : V) := unique ((points h).map (dot A))
def size (h : Int) (A : V) : Int := (sums h A).length
def tetra (h : Int) : Int := (points h).length

theorem memSums {h n : Int} {A : V} :
    n ∈ sums h A ↔ ∃ x, onX h x ∧ dot A x = n := by simp [sums]

end Quad

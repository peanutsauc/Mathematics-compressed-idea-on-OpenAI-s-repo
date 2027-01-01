import Spectrum.Branch
import Spectrum.Tetra

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def fits (x b : V) := ∀ i, b i ≤ x i
def join (u v : V) : V := fun i => max (u i) (v i)

theorem shiftCount (h : Int) (b : V) (hb : pos b) :
    count (points h) (fun x => fits x b) = tetra (h-mass b) := by
  unfold tetra
  rw [← allCount]
  refine counting _ _ (pointsClean _) (pointsClean _) (fun x => x-b) (fun y => y+b) ?_ ?_
  · intro x hx hp
    obtain ⟨he,_⟩ := inX.mp hx
    refine ⟨inX.mpr ⟨by simp [he],?_⟩,trivial,?_⟩
    · intro i; have := hp i; simp only [vsub]; omega
    · funext i; simp
  · intro y hy _
    obtain ⟨he,hs⟩ := inX.mp hy
    refine ⟨inX.mpr ⟨by simp [he],?_⟩,?_,?_⟩
    · intro i; have := hs i; have := hb i; simp only [vadd]; omega
    · intro i; have := hs i; simp only [vadd]; omega
    · funext i; simp

theorem mask (h : Int) (b : V) (P : V → Prop) (hb : pos b)
    (eq : ∀ x, pos x → (P x ↔ fits x b)) :
    count (points h) P = tetra (h-mass b) := by
  rw [← shiftCount h b hb]
  unfold count total
  congr 1
  apply List.map_congr_left
  intro x hx
  simp only [eq x (inX.mp hx).2]

theorem lowPos (u : V) : pos (low u) := fun i => by simp only [low]; omega

theorem stepEq (x r : V) (hx : pos x) : step x r ↔ fits x (low r) := by
  unfold step pos fits
  apply forall_congr'
  intro i
  have := hx i
  simp only [vadd,low]; omega

theorem one (h : Int) (u : V) :
    count (points h) (fun x => step x u) = tetra (h-deg u) :=
  mask _ (low u) _ (lowPos u) (fun x hx => stepEq x u hx)

theorem two (h : Int) (u v : V) :
    count (points h) (fun x => step x u ∧ step x v) =
      tetra (h-mass (join (low u) (low v))) := by
  refine mask _ _ _ (fun i => by simp only [join,low]; omega) ?_
  intro x hx
  rw [stepEq x u hx,stepEq x v hx]
  constructor
  · rintro ⟨a,b⟩ i
    have := a i; have := b i; unfold join; omega
  · intro e
    constructor <;> intro i <;> have t := e i <;> unfold join at t <;> omega

def square (x r s : V) := step x r ∧ step x s ∧ step x (r+s)

theorem four (h : Int) (r s : V) :
    count (points h) (fun x => square x r s) = tetra (h-deg r-deg s) := by
  rw [Int.sub_sub,show deg r + deg s = mass (low r + low s) by simp [deg]]
  refine mask _ _ _ (fun i => by simp only [low,vadd]; omega) ?_
  intro x hx
  constructor
  · rintro ⟨a,b,c⟩ i
    have := a i; have := b i; have := c i; have := hx i
    simp only [vadd,low] at *; omega
  · intro e
    refine ⟨?_,?_,?_⟩ <;> intro i <;> have := e i <;>
      simp only [low,vadd] at this ⊢ <;> omega

def breadth (r s : V) : V := fun i => min (low r i) (low (-s) i)
def box (n a b : Int) := tetra n - tetra (n-a) - tetra (n-b) + tetra (n-a-b)

theorem shifts (r s : V) :
    mass (join (low (r+s)) (low r)) = deg (r+s) + mass (breadth r s) ∧
    mass (join (low (r+s)) (low s)) = deg (r+s) + mass (breadth s r) ∧
    deg r + deg s = deg (r+s) + mass (breadth r s) + mass (breadth s r) := by
  simp only [deg,← massAdd]
  refine ⟨congrArg mass ?_,congrArg mass ?_,congrArg mass ?_⟩ <;>
    funext i <;> simp only [join,breadth,low,vadd,vneg] <;> omega

theorem cornerSum (h : Int) (r s : V) :
    count (points h) (fun x => corner x r s) =
      box (h-deg (r+s)) (mass (breadth r s)) (mass (breadth s r)) := by
  have e (l : List V) :
      count l (fun x => corner x r s) =
      count l (fun x => step x (r+s)) -
      count l (fun x => step x (r+s) ∧ step x r) -
      count l (fun x => step x (r+s) ∧ step x s) +
      count l (fun x => square x r s) := by
    induction l with
    | nil => rfl
    | cons x xs ih =>
      simp only [count,total,List.map_cons,List.sum_cons] at ih ⊢
      by_cases a : step x r <;> by_cases b : step x s <;> by_cases c : step x (r+s) <;>
        simp [corner,square,bit,a,b,c] at ih ⊢ <;> omega
  obtain ⟨a,b,c⟩ := shifts r s
  rw [e,one,two,two,four,a,b]
  simp only [box,Int.sub_sub,c,Int.add_assoc]

end Quad

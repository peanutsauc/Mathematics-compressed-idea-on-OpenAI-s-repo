import Spectrum.Inverse

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

theorem tneg {n : Int} (hn : n < 0) : tetra n = 0 := by
  have e : points n = [] := by
    cases h : points n with
    | nil => rfl
    | cons x xs =>
      obtain ⟨m,p⟩ := (inX (h:=n) (x:=x)).mp (by rw [h]; simp)
      have := p 0; have := p 1; have := p 2; have := p 3
      unfold mass at m; omega
  simp [tetra,e]

theorem boxZero {h : Int} (e : h < 0) (r s : V) :
    box h (mass (breadth r s)) (mass (breadth s r)) = 0 := by
  have p (u v : V) : 0 ≤ mass (breadth u v) := by
    unfold mass breadth low; omega
  have := p r s; have := p s r
  unfold box
  rw [tneg e,tneg (by omega),tneg (by omega),tneg (by omega)]
  decide

theorem midpoint (r s : V) : 2*deg (r+s) ≤ deg (r+(r+s)) + deg s := by
  have e : sm 2 (r+s) = (r+(r+s))+s := by funext i; simp only [vsm,vadd]; omega
  rw [← degSm 2 (by decide),e]
  exact degLe _ _

theorem corrShort (n : Nat) (h : Int) (r s : V) (hr : deg r ≤ deg (r+s))
    (hs : deg s ≤ deg (r+s)) (e : h < deg (r+s)) : corr n h r s = 0 := by
  induction n generalizing r s with
  | zero => rfl
  | succ n ih =>
    rw [corr]; split
    · have l := midpoint r s
      have b := midpoint s r
      rw [show s+r = r+s by funext i; simp only [vadd]; omega,
        show s+(r+s) = r+s+s by funext i; simp only [vadd]; omega] at b
      rw [boxZero (by omega), ih r (r+s) (by omega) (by omega) (by omega),
          ih (r+s) s (by omega) (by omega) (by omega)]
      decide
    · rfl

theorem sparse {h : Int} {u v : V} (mv : mass v = 0)
    (p : deg u ≤ deg v) (q : h < deg v)
    (a : deg v ≤ deg (u+v)) (b : deg v ≤ deg (u-v)) :
    formula h u v = tetra h - tetra (h-deg u) := by
  have := degNonneg u
  have k := degNeg v mv
  rw [show u-v = u+(-v) by funext i; simp only [vsub,vadd,vneg]; omega] at b
  unfold formula box full
  rw [corrShort _ h u v (by omega) a (by omega),
      corrShort _ h u (-v) (by omega) (by omega) (by omega),
      tneg (show h-deg v < 0 by omega), tneg (show h-deg u-deg v < 0 by omega)]
  omega

def ruler (h p : Int) := vec 0 1 p (h*p+1)
def ru (p : Int) := vec (p-1) (-p) 1 0
def rv (h : Int) := vec h (-1) (-h) 1

theorem rulerDistinct {h p : Int} (a : 1 ≤ h) (b : 2 ≤ p) : distinct (ruler h p) := by
  have := Int.mul_le_mul_of_nonneg_right a (show 0 ≤ p by omega)
  change 0 ≠ (1:Int) ∧ 0 ≠ p ∧ 0 ≠ h*p+1 ∧ 1 ≠ p ∧ 1 ≠ h*p+1 ∧ p ≠ h*p+1
  omega

theorem rulerSize {h p : Int} (a : 1 ≤ h) (b : 2 ≤ p) (c : p ≤ h+1) :
    size h (ruler h p) = tetra h - tetra (h-p) := by
  have normalEq : normal (ru p) (rv h) = ruler h p := by
    apply ext
    · rfl
    · change 1*1-0*(-h) = (1:Int); grind
    · change 0*(-1)-(-p)*1=p; grind
    · change (-p)*(-h)-1*(-1)=h*p+1; grind
  have pr : content (ruler h p) = 1 := by
    change Int.gcd (Int.gcd 1 p) (h*p+1) = 1
    simp
  have m : mass (ru p) = 0 := by change p-1+-p+1+0=0; omega
  have n : mass (rv h) = 0 := by change h + -1 + -h + 1=0; omega
  have basis : Basis (ruler h p) (ru p) (rv h) :=
    normalEq ▸ fromNormal m n (normalEq.symm ▸ rulerDistinct a b) (normalEq.symm ▸ pr)
  have u : deg (ru p) = p := by
    change max 0 (-(p-1)) + max 0 (-(-p)) + max 0 (-1) + max 0 (-0) = p
    omega
  have v : deg (rv h) = h+1 := by
    change max 0 (-h) + max 0 (-(-1)) + max 0 (-(-h)) + max 0 (-1) = h+1
    omega
  have g : deg (rv h) ≤ deg (ru p+rv h) := by
    rw [v]
    change h+1 ≤ max 0 (-(p-1+h)) + max 0 (-(-p + -1)) + max 0 (-(1 + -h)) + max 0 (-(0+1))
    omega
  have k : deg (rv h) ≤ deg (ru p-rv h) := by
    rw [v]
    change h+1 ≤ max 0 (-(p-1-h)) + max 0 (-(-p - -1)) + max 0 (-(1 - -h)) + max 0 (-(0-1))
    omega
  rw [byBasis basis, sparse n (by omega) (by omega) g k,u]

end Quad

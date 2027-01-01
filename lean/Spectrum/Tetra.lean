import Spectrum.Space

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def unit (i : Fin 4) : V := fun j => if j = i then 1 else 0

theorem unitMass (i : Fin 4) : mass (unit i) = 1 := by
  revert i; apply indices <;> decide

theorem unitDot (A : V) (i : Fin 4) : dot A (unit i) = A i := by
  revert i; apply indices <;> simp [unit,dot]

theorem unitPos (i : Fin 4) : pos (unit i) := by
  intro j; unfold unit; split <;> decide

def face (m : Nat) (x : V) := ∀ i : Fin 4, i.val < m → x i = 0
noncomputable def F (m : Nat) (n : Int) := count (points n) (face m)

theorem faces (n : Int) (i : Fin 4) :
    F i.val (n+1) = F i.val n + F (i.val+1) (n+1) := by
  let P := fun x => face i.val x ∧ 0 < x i
  have bij : F i.val n = count (points (n+1)) P := by
    refine counting _ _ (pointsClean _) (pointsClean _) (fun x => x+unit i)
      (fun x => x-unit i) ?_ ?_
    · intro x hx t
      obtain ⟨m,p⟩ := inX.mp hx
      refine ⟨inX.mpr ⟨by simp [m,unitMass],?_⟩,⟨?_,?_⟩,?_⟩
      · intro j; have := p j; have := unitPos i j; simp only [vadd]; omega
      · intro j lt
        have ne : j ≠ i := by intro e; subst j; omega
        simp [unit,ne,t j lt]
      · have := p i; simp [unit]; omega
      · funext j; simp
    · intro x hx t
      obtain ⟨m,p⟩ := inX.mp hx
      refine ⟨inX.mpr ⟨by simp [m,unitMass],?_⟩,?_,?_⟩
      · intro j
        by_cases e : j = i
        · subst j; have := t.2; simp [unit]; omega
        · simpa [unit,e] using p j
      · intro j lt
        have ne : j ≠ i := by intro e; subst j; omega
        simp [unit,ne,t.1 j lt]
      · funext j; simp
  rw [bij]
  suffices ∀ l : List V, (∀ x ∈ l, pos x) →
      count l (face i.val) = count l P + count l (face (i.val+1)) from
    this _ (fun _ h => (inX.mp h).2)
  intro l
  induction l with
  | nil => intro; rfl
  | cons x xs ih =>
    intro h
    have eq := ih (fun y hy => h y (by simp [hy]))
    have hp := h x (by simp) i
    have t : face (i.val+1) x ↔ face i.val x ∧ x i = 0 := by
      constructor
      · intro a; exact ⟨fun j l => a j (by omega),a i (by omega)⟩
      · rintro ⟨a,b⟩ j l
        by_cases e : j = i
        · subst j; exact b
        · exact a j (by omega)
    simp only [count,total,List.map_cons,List.sum_cons] at eq ⊢
    have hb : bit (face i.val x) = bit (P x) + bit (face (i.val+1) x) := by
      rw [t]; unfold P
      by_cases k : x i = 0
      · simp [k]
      · simp [k,show 0 < x i by omega]
    omega

theorem topFace (n : Int) (hn : 0 ≤ n) : F 3 n = 1 := by
  let y := vec 0 0 0 n
  have t : (select (points n) (face 3)).Perm [y] := by
    refine same _ _ (subClean (pointsClean _) _) (by simp) ?_
    intro x; rw [inSel,inX,List.mem_singleton]
    constructor
    · rintro ⟨⟨m,_⟩,f⟩
      have a := f 0 (by decide); have b := f 1 (by decide); have c := f 2 (by decide)
      refine ext a b c ?_
      unfold mass at m; change x 3 = n; omega
    · rintro rfl
      refine ⟨⟨?_,?_⟩,?_⟩
      · change 0+0+0+n=n; omega
      · unfold pos; apply indices <;> first | exact hn | exact (Int.le_refl 0)
      · unfold face; apply indices <;> intro g <;> first | rfl | exact False.elim ((by decide : ¬(3 : Fin 4).val < 3) g)
  unfold F; rw [countEq,t.length_eq]; rfl

theorem Fneg (m : Nat) : F m (-1) = 0 := by
  apply zeroCount
  intro x hx _
  obtain ⟨e,p⟩ := inX.mp hx
  have := p 0; have := p 1; have := p 2; have := p 3
  unfold mass at e; omega

theorem layers (n : Nat) :
    let k : Int := n
    F 2 k = k+1 ∧ 2*F 1 k = (k+1)*(k+2) ∧ 6*F 0 k = (k+1)*(k+2)*(k+3) := by
  induction n with
  | zero =>
    have a : F 0 0 = F 0 (-1) + F 1 0 := by simpa only [show (-1:Int)+1=0 by decide] using faces (-1) 0
    have b : F 1 0 = F 1 (-1) + F 2 0 := by simpa only [show (-1:Int)+1=0 by decide] using faces (-1) 1
    have c : F 2 0 = F 2 (-1) + F 3 0 := by simpa only [show (-1:Int)+1=0 by decide] using faces (-1) 2
    rw [Fneg] at a b c; rw [topFace 0 (by decide)] at c
    dsimp; omega
  | succ n ih =>
    have a : F 0 (n+1) = F 0 n + F 1 (n+1) := faces n 0
    have b : F 1 (n+1) = F 1 n + F 2 (n+1) := faces n 1
    have c : F 2 (n+1) = F 2 n + F 3 (n+1) := faces n 2
    rw [topFace _ (by omega)] at c
    simp only [Int.natCast_succ]
    obtain ⟨f,g,h⟩ := ih
    refine ⟨by omega,?_,?_⟩ <;> grind

def tetraCalc (n : Int) := if n < 0 then 0 else (n+1)*(n+2)*(n+3)/6

theorem tetraClosed (n : Int) : tetra n = tetraCalc n := by
  have e : face 0 = (fun _ => True) := by funext x; simp [face]
  have q : F 0 n = tetra n := by unfold F tetra; rw [e,allCount]
  unfold tetraCalc; split
  next k =>
    rw [← q]; apply zeroCount
    intro x hx _
    obtain ⟨m,p⟩ := inX.mp hx
    have := p 0; have := p 1; have := p 2; have := p 3
    unfold mass at m; omega
  next k =>
    have t := (layers n.toNat).2.2
    rw [show (n.toNat:Int) = n by omega] at t
    omega

@[csimp] theorem tetraImpl : @tetra = @tetraCalc := funext tetraClosed

end Quad

import Spectrum.Sweep

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def span (u v z : V) := ∃ i j : Int, z = sm i u + sm j v
def free (u v : V) := ∀ i j : Int, sm i u + sm j v = 0 → i = 0 ∧ j = 0
structure Basis (A u v : V) : Prop where
  fst : rel A u
  snd : rel A v
  indep : free u v
  spans : ∀ z, rel A z → span u v z

def lex (a b : Int) := 0 < a ∨ a = 0 ∧ 0 < b
def ahead (u v x y : V) :=
  ∃ i j : Int, lex i j ∧ y = x + (sm i u + sm j v)

theorem aheadTrans {u v x y z : V} (a : ahead u v x y) (b : ahead u v y z) :
    ahead u v x z := by
  obtain ⟨i,j,l,rfl⟩ := a
  obtain ⟨k,t,m,rfl⟩ := b
  refine ⟨i+k,j+t,?_,?_⟩
  · unfold lex at *; omega
  · funext w; simp only [vadd,vsm,Int.add_mul]; omega

theorem aheadIrrefl {u v : V} (hu : free u v) (x : V) : ¬ahead u v x x := by
  rintro ⟨i,j,t,e⟩
  have r := hu i j (by
    funext k; have d := congrFun e k; simp only [vadd,vzero] at d ⊢; omega)
  unfold lex at t; omega

theorem sameFiber {A u v x y : V} {h : Int} (b : Basis A u v)
    (px : onX h x) (py : onX h y) (e : dot A x = dot A y) :
    x = y ∨ ahead u v x y ∨ ahead u v y x := by
  have r : rel A (y-x) := ⟨by simp [px.1,py.1],by simp [e]⟩
  obtain ⟨i,j,t⟩ := b.spans _ r
  by_cases p : lex i j
  · right; left; refine ⟨i,j,p,?_⟩
    rw [← t]; funext k; simp only [vadd,vsub]; omega
  by_cases n : lex (-i) (-j)
  · right; right; refine ⟨-i,-j,n,?_⟩
    funext k; have d := congrFun t k
    simp only [vadd,vsub,vsm,Int.neg_mul] at d ⊢; omega
  unfold lex at p n
  have := show i = 0 by omega
  have := show j = 0 by omega
  left; funext k; have d := congrFun t k
  simp only [vadd,vsub,vsm,show i = 0 by omega,show j = 0 by omega,Int.zero_mul] at d
  omega

theorem forward {u v x y : V} (px : pos x) (py : pos y)
    (a : ahead u v x y) : further x u v := by
  obtain ⟨i,j,l,rfl⟩ := a
  unfold lex at l
  by_cases e : i = 0
  · left
    apply Classical.byContradiction
    intro n; obtain ⟨k,hk⟩ := bad n
    have := repeatBad (px k) hk (show 0 < j by omega)
    have h := py k; simp [e] at h; omega
  have hi : 0 < i := by omega
  right
  by_cases t : j = 0
  · left
    apply Classical.byContradiction
    intro n; obtain ⟨k,hk⟩ := bad n
    have := repeatBad (px k) hk hi
    have h := py k; simp [t] at h; omega
  right
  by_cases b : 0 < j
  · exact .inl ⟨i,j,hi,b,py⟩
  · right; refine ⟨i,-j,hi,by omega,?_⟩
    intro k; simpa [Int.neg_mul,Int.mul_neg] using py k

theorem backward {A u v x : V} {h : Int} (b : Basis A u v) (px : onX h x)
    (t : further x u v) :
    ∃ y ∈ points h, dot A y = dot A x ∧ ahead u v x y := by
  have action (i j : Int) (l : lex i j) (p : pos (x+(sm i u+sm j v))) :
      ∃ y ∈ points h, dot A y = dot A x ∧ ahead u v x y := by
    refine ⟨_,inX.mpr ⟨?_,p⟩,?_,i,j,l,rfl⟩
    · simp [px.1,b.fst.1,b.snd.1]
    · simp [b.fst.2,b.snd.2]
  rcases t with t|t|⟨i,j,a,c,t⟩|⟨i,j,a,c,t⟩
  · apply action 0 1 (by unfold lex; omega)
    intro k; simpa using t k
  · apply action 1 0 (by unfold lex; omega)
    intro k; simpa using t k
  · exact action i j (.inl a) t
  · apply action i (-j) (.inl a)
    intro k; simpa [Int.neg_mul,Int.mul_neg] using t k

theorem maximal (u v : V) (f : free u v) (l : List V) (x : V) (hx : x ∈ l) :
    ∃ y ∈ l, ∀ z ∈ l, ¬ ahead u v y z := by
  induction l generalizing x with
  | nil => simp at hx
  | cons a l ih =>
    by_cases h : ∃ w, w ∈ l
    · obtain ⟨w,hw⟩ := h
      obtain ⟨y,hy,t⟩ := ih w hw
      by_cases r : ahead u v y a
      · refine ⟨a,by simp,?_⟩
        intro z hz
        rcases List.mem_cons.mp hz with e|e
        · subst z; exact aheadIrrefl f _
        · exact fun m => t z e (aheadTrans r m)
      · refine ⟨y,by simp [hy],?_⟩
        intro z hz
        rcases List.mem_cons.mp hz with e|e
        · subst z; exact r
        · exact t z e
    · refine ⟨a,by simp,?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with e|e
      · subst z; exact aheadIrrefl f _
      · exact False.elim (h ⟨z,e⟩)

theorem byBasis {A u v : V} (b : Basis A u v) (h : Int) :
    size h A = formula h u v := by
  let P := fun x => ¬further x u v
  let l := select (points h) P
  have hl : l.Nodup := subClean (pointsClean h) P
  have a : (l.map (dot A)).Nodup := by
    refine inject _ _ hl ?_
    intro x hx y hy e
    obtain ⟨px,nx⟩ := inSel.mp hx
    obtain ⟨py,ny⟩ := inSel.mp hy
    have xp := inX.mp px
    have yp := inX.mp py
    rcases sameFiber b xp yp e with k|k|k
    · exact k
    · exact False.elim (nx (forward xp.2 yp.2 k))
    · exact False.elim (ny (forward yp.2 xp.2 k))
  have perm : (sums h A).Perm (l.map (dot A)) := by
    refine same _ _ (clean _) a ?_
    intro n; rw [memSums,List.mem_map]
    constructor
    · rintro ⟨x,p,e⟩
      let q := fun z => dot A z = n
      have m : x ∈ select (points h) q := inSel.mpr ⟨inX.mpr p,e⟩
      obtain ⟨y,hy,t⟩ := maximal u v b.indep _ x m
      obtain ⟨py,ey⟩ := inSel.mp hy
      refine ⟨y,inSel.mpr ⟨py,?_⟩,ey⟩
      intro k
      obtain ⟨z,pz,ez,r⟩ := backward b (inX.mp py) k
      exact t z (inSel.mpr ⟨pz,ez.trans ey⟩) r
    · rintro ⟨x,hx,e⟩; exact ⟨x,inX.mp (inSel.mp hx).1,e⟩
  have c (xs : List V) :
      count xs P + count xs (fun x => further x u v) = xs.length := by
    induction xs with
    | nil => rfl
    | cons x xs ih =>
      simp only [count,total,List.map_cons,List.sum_cons,List.length_cons] at ih ⊢
      by_cases t : further x u v <;> simp only [P,t,bit] at * <;> simp at * <;> omega
  have ce := c (points h)
  rw [countEq] at ce
  unfold size
  rw [perm.length_eq,List.length_map,← lost h u v b.snd.1]
  unfold l tetra; omega

end Quad

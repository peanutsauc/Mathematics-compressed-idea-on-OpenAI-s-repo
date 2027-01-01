import Spectrum.Sparse

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

def test (h : Int) (u v : V) :=
  mass u = 0 ∧ mass v = 0 ∧ 2 ≤ deg u ∧ deg u ≤ deg v ∧ deg v ≤ h ∧
  deg v ≤ deg (u+v) ∧ deg v ≤ deg (u-v) ∧
  distinct (normal u v) ∧ content (normal u v) = 1

instance (h : Int) (u v : V) : Decidable (test h u v) := by
  unfold test distinct
  infer_instance

def lines (h : Int) : List V :=
  (grid h).flatMap fun a =>
    (grid h).flatMap fun b => (grid h).map fun c => seed a b c

theorem inLines {h : Int} {u : V} (m : mass u = 0) (p : deg u ≤ h) :
    u ∈ lines h := by
  have k (i : Fin 4) : u i ∈ grid h := by
    rw [gridMem]; have := boundEntry u m i; omega
  simp only [lines,List.mem_flatMap,List.mem_map]
  refine ⟨u 1,k 1,u 2,k 2,u 3,k 3,ext ?_ rfl rfl rfl⟩
  change -(u 1+u 2+u 3) = u 0
  unfold mass at m; omega

def pairs (h : Int) : List (V × V) :=
  (lines h).flatMap fun u => ((lines h).filter fun v => decide (test h u v)).map
    fun v => (u,v)

theorem pairTest {h : Int} {u v : V} : (u,v) ∈ pairs h ↔ test h u v := by
  simp only [pairs,List.mem_flatMap,List.mem_map,List.mem_filter,decide_eq_true_eq,
    Prod.mk.injEq]
  constructor
  · rintro ⟨_,_,_,⟨_,a⟩,rfl,rfl⟩; exact a
  · intro t
    have ⟨a,b,_,e,f,_⟩ := t
    exact ⟨u,inLines a (by omega),v,⟨inLines b f,t⟩,rfl,rfl⟩

/-- The first h exponents include the maximum at p = h + 1. -/
def exponents (h : Int) : List Int :=
  ((List.range h.toNat).map (fun (k : Nat) => tetra h - tetra (h-((k:Int)+2)))) ++
  (pairs h).map (fun t => formula h t.1 t.2)

def spectrum (h : Int) := unique (exponents h)
def number (h : Int) := (spectrum h).length

theorem rangeForm (h n : Int) :
    n ∈ spectrum h ↔
    (∃ p : Int, 2 ≤ p ∧ p ≤ h+1 ∧ tetra h - tetra (h-p) = n) ∨
    ∃ u v, test h u v ∧ formula h u v = n := by
  simp only [spectrum,inUnique,exponents,List.mem_append,List.mem_map,List.mem_range]
  constructor
  · rintro (⟨k,e,f⟩|⟨⟨u,v⟩,a,b⟩)
    · exact .inl ⟨(k:Int)+2,by omega,by omega,f⟩
    · exact .inr ⟨u,v,pairTest.mp a,b⟩
  · rintro (⟨p,a,b,e⟩|⟨u,v,a,b⟩)
    · left
      refine ⟨(p-2).toNat,by omega,?_⟩
      rw [show ((p-2).toNat:Int)+2 = p by omega]; exact e
    · exact .inr ⟨(u,v),pairTest.mpr a,b⟩

theorem complete {h : Int} (hh : 1 ≤ h) (A : V) (a : distinct A) :
    size h A ∈ spectrum h := by
  obtain ⟨u,v,b⟩ := reduction a
  have m := hasBasis a b
  have f := twoLe a b.fst b.nz
  have g := sortedDeg b
  obtain ⟨i,j⟩ := reducedTests b
  rw [rangeForm,byBasis m]
  by_cases t : deg v ≤ h
  · exact .inr ⟨u,v,⟨b.fst.1,b.snd.1,f,g,t,i,j,normalDistinct a b,primitive a m⟩,rfl⟩
  left
  rw [sparse b.snd.1 g (by omega) i j]
  by_cases k : deg u ≤ h
  · exact ⟨deg u,f,by omega,rfl⟩
  · refine ⟨h+1,by omega,by omega,?_⟩
    rw [tneg (show h-(h+1) < 0 by omega),tneg (show h-deg u < 0 by omega)]

theorem sound {h n : Int} (hh : 1 ≤ h) (e : n ∈ spectrum h) :
    ∃ A, distinct A ∧ size h A = n := by
  rcases (rangeForm h n).mp e with ⟨p,a,b,f⟩ | ⟨u,v,t,f⟩
  · exact ⟨ruler h p,rulerDistinct hh a,(rulerSize hh a b).trans f⟩
  · obtain ⟨p,q,_,_,_,_,_,d,g⟩ := t
    exact ⟨normal u v,d,(byBasis (fromNormal p q d g) h).trans f⟩

theorem spectrum_iff {h n : Int} (hh : 1 ≤ h) :
    n ∈ spectrum h ↔ ∃ A, distinct A ∧ size h A = n := by
  refine ⟨sound hh,?_⟩
  rintro ⟨A,a,rfl⟩
  exact complete hh A a

end Quad

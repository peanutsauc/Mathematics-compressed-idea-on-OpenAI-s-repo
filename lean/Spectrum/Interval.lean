import Spectrum.Problem

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

/-- A nonempty list has both extremal elements. -/
theorem ends (l : List Int) (n : 0 < l.length) :
    (∃ a ∈ l, ∀ x ∈ l, a ≤ x) ∧ (∃ b ∈ l, ∀ x ∈ l, x ≤ b) := by
  induction l with
  | nil => simp at n
  | cons x l ih =>
    by_cases e : 0 < l.length
    · obtain ⟨⟨a,m,h⟩,⟨b,r,k⟩⟩ := ih e
      constructor
      · by_cases ha : x ≤ a
        · refine ⟨x,by simp,?_⟩
          intro y hy; rcases List.mem_cons.mp hy with f|f
          · omega
          · have := h y f; omega
        · refine ⟨a,by simp [m],?_⟩
          intro y hy; rcases List.mem_cons.mp hy with f|f
          · omega
          · exact h y f
      · by_cases hb : b ≤ x
        · refine ⟨x,by simp,?_⟩
          intro y hy; rcases List.mem_cons.mp hy with f|f
          · omega
          · have := k y f; omega
        · refine ⟨b,by simp [r],?_⟩
          intro y hy; rcases List.mem_cons.mp hy with f|f
          · omega
          · exact k y f
    · have q : l = [] := List.length_eq_zero_iff.mp (by omega)
      simp [q]

theorem subsetLength (l r : List Int) (a : l.Nodup) (b : r.Nodup)
    (h : ∀ x ∈ l, x ∈ r) : l.length ≤ r.length := by
  let f := fun x => decide (x ∈ l)
  have t : l.Perm (r.filter f) := by
    refine same _ _ a (b.sublist List.filter_sublist) ?_
    intro x
    simp only [f,List.mem_filter,decide_eq_true_eq]
    exact ⟨fun e => ⟨h x e,e⟩,fun e => e.2⟩
  rw [t.length_eq]; exact List.length_filter_le _ _

theorem lowerBound (A : List Int) (nd : A.Nodup) (len : A.length = 4) (h : Nat) :
    3*h+1 ≤ (hfold A h).length := by
  induction h with
  | zero => simp [hfold]
  | succ n ih =>
    let l := hfold A n
    obtain ⟨a,m,k⟩ := (ends A (by omega)).1
    obtain ⟨b,t,f⟩ := (ends l (by unfold l; omega)).2
    let lowPart := l.map (fun x => x+a)
    let highPart := (A.erase a).map (fun x => b+x)
    have p : (lowPart ++ highPart).Nodup := by
      refine List.nodup_append.mpr ⟨inject _ _ (hfoldClean A n) ?_,
        inject _ _ (nd.erase a) ?_,?_⟩
      · intro x _ y _ eq; omega
      · intro x _ y _ eq; omega
      · intro x hx y hy
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hx
        obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hy
        have ne : v ≠ a := by intro e; subst v; exact nd.not_mem_erase hv
        have := f u hu
        have := k v (List.mem_of_mem_erase hv)
        omega
    have z : (lowPart++highPart).length ≤ (hfold A (n+1)).length := by
      refine subsetLength _ _ p (hfoldClean _ _) ?_
      intro x hx
      rw [hfold,inUnique,List.mem_flatMap]
      rcases List.mem_append.mp hx with e|e
      · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp e
        exact ⟨y,hy,List.mem_map.mpr ⟨a,m,rfl⟩⟩
      · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp e
        exact ⟨b,t,List.mem_map.mpr ⟨y,List.mem_of_mem_erase hy,rfl⟩⟩
    simp only [lowPart,highPart,l,List.length_append,List.length_map,
      List.length_erase_of_mem m,len] at z
    omega

theorem upperBound {α : Type} [DecidableEq α] (l : List α) :
    (unique l).length ≤ l.length := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons x l ih =>
    rw [unique]; split <;> simp only [List.length_cons] <;> omega

theorem sizeBounds {h : Nat} (hh : 0 < h) {n : Int} (m : n ∈ spectrum h) :
    3*(h:Int)+1 ≤ n ∧ n ≤ tetra h := by
  constructor
  · obtain ⟨A,nd,len,rfl⟩ := (problem10 h hh n).mp m
    have := lowerBound A nd len h
    omega
  · obtain ⟨A,_,rfl⟩ := sound (by omega : (1:Int) ≤ h) m
    have p := upperBound ((points h).map (dot A))
    rw [List.length_map] at p
    unfold size sums tetra; omega

end Quad

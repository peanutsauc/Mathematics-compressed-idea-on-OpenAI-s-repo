import Std

/-!
# Newton cuts and the last finite inequalities in Chapter 9
The cylinder lemma uses arbitrary labels. The estimates use rational
scores, and the proof of the limiting height theorem is in the text.
-/
set_option warningAsError true

namespace Newton

section Cylinders
variable {α : Type} (marks : List (List α))

-- An earlier hit means a larger set of leaves.
def Top (u : List α) : Prop :=
  u ∈ marks ∧ ∀ v ∈ marks, v <+: u → u.length ≤ v.length

theorem shortest (x : List α)
    (hit : ∃ v ∈ marks, v <+: x) :
    ∃ u ∈ marks, u <+: x ∧
      ∀ v ∈ marks, v <+: x → u.length ≤ v.length := by
  induction marks with
  | nil => simp at hit
  | cons a rest ih =>
    by_cases good : a <+: x ∧ ∀ v ∈ rest, v <+: x → a.length ≤ v.length
    · refine ⟨a, by simp, good.1, ?_⟩
      intro v hv vx
      rcases List.mem_cons.mp hv with rfl | hv
      · exact Nat.le_refl _
      · exact good.2 v hv vx
    have tail : ∃ v ∈ rest, v <+: x := by
      apply Classical.byContradiction
      intro h
      obtain ⟨v,hv,vx⟩ := hit
      rcases List.mem_cons.mp hv with rfl | hv
      · exact good ⟨vx, fun b hb bx => False.elim (h ⟨b,hb,bx⟩)⟩
      · exact h ⟨v,hv,vx⟩
    obtain ⟨u,hu,ux,minimal⟩ := ih tail
    refine ⟨u, by simp [hu], ux, ?_⟩
    intro v hv vx
    rcases List.mem_cons.mp hv with rfl | hv
    · apply Nat.le_of_not_gt
      intro lt
      exact good ⟨vx, fun b hb bx => Nat.le_trans (Nat.le_of_lt lt)
        (minimal b hb bx)⟩
    · exact minimal v hv vx

theorem disjoint (x u v : List α) (hu : Top marks u) (hv : Top marks v)
    (ux : u <+: x) (vx : v <+: x) : u = v := by
  rcases Nat.le_total u.length v.length with a | a
  · have uv := List.prefix_of_prefix_length_le ux vx a
    exact uv.eq_of_length_le (hv.2 u hu.1 uv)
  · have vu := List.prefix_of_prefix_length_le vx ux a
    exact (vu.eq_of_length_le (hu.2 v hv.1 vu)).symm

theorem uniqueCover (x : List α) (hit : ∃ v ∈ marks, v <+: x) :
    ∃ u, Top marks u ∧ u <+: x ∧
      ∀ v, Top marks v → v <+: x → v = u := by
  obtain ⟨u,hu,ux,lower⟩ := shortest marks x hit
  have top : Top marks u :=
    ⟨hu, fun v hv vu => lower v hv (vu.trans ux)⟩
  exact ⟨u,top,ux,fun v hv vx => disjoint marks x v u hv top vx ux⟩

end Cylinders

structure State where
  mass : Rat
  offset : Rat
  shift : Rat

def payment (xs : List State) : Rat :=
  (xs.map (fun i => i.mass*i.offset)).sum

def charge (xs : List State) : Rat :=
  (xs.map (fun i => i.mass*i.shift)).sum

def mass (xs : List State) : Rat := (xs.map State.mass).sum

-- offset = C_i - C, shift = w_i · e/n. A survivor lies above each cut.
theorem reverseCuts (xs : List State) (δ : Rat)
    (pass : ∀ i ∈ xs, 0 ≤ i.mass ∧ -δ ≤ i.offset+i.shift) :
    -charge xs ≤ payment xs + δ*mass xs := by
  induction xs with
  | nil => simp [payment,charge,mass]; grind
  | cons i xs ih =>
    obtain ⟨m,h⟩ := pass i (by simp)
    have tail := ih (fun j hj => pass j (by simp [hj]))
    have one : 0 ≤ i.mass*(i.offset+i.shift+δ) := by
      have e : 0 ≤ i.offset+i.shift+δ := by grind
      exact Rat.mul_nonneg m e
    unfold charge payment mass at *
    simp only [List.map_cons, List.sum_cons]
    grind

theorem survivor (xs : List State) (δ norm baseline : Rat)
    (pass : ∀ i ∈ xs, 0 ≤ i.mass ∧ -δ ≤ i.offset+i.shift)
    (radius : norm ≤ baseline - charge xs) :
    norm ≤ baseline + payment xs + δ*mass xs := by
  have := reverseCuts xs δ pass
  grind

-- A bound in each direction is needed to control the retained value.
theorem preserve (a b c l err δ : Rat)
    (small : 3*err < δ) (lo : c-err ≤ a) (hi : a ≤ c+err)
    (drop : l ≤ c-δ+err)
    (fwd : b ≤ a+err ∨ b ≤ l+err)
    (rev : a ≤ b+err ∨ a ≤ l+err) :
    c-2*err ≤ b ∧ b ≤ c+2*err := by
  grind

-- Aggregate variables have already been weighted by the local degrees.
theorem ledger (target observed bad aux rest arch finite err : Rat)
    (goal : target ≤ observed+err)
    (finiteBound : -finite ≤ bad)
    (auxBound : -err ≤ aux)
    (integral : 0 ≤ rest)
    (globalBound : observed + bad + aux + rest ≤ arch) :
    target ≤ arch + finite + 2*err := by
  grind

theorem closeBound (x y k : Rat) (hk : 0 ≤ k)
    (test : ∀ δ : Rat, 0 < δ → x ≤ y + δ*k) : x ≤ y := by
  by_cases h : x ≤ y
  · exact h
  have hp : 0 < x-y := by grind
  have hd : 0 < k+1 := by grind
  have pos : 0 < (x-y)/(k+1) := by
    rw [Rat.div_def]
    exact Rat.mul_pos hp (Rat.inv_pos.mpr hd)
  have bound := test _ pos
  have cancel : (x-y)/(k+1)*(k+1) = x-y := by
    exact Rat.div_mul_cancel (by grind)
  grind

-- Reconstruction for each fixed finite set of target places.
-- err bounds all aggregate errors for this choice of δ and n.
theorem finiteTarget (target budget k : Rat) (hk : 0 ≤ k)
    (estimates : ∀ δ : Rat, 0 < δ →
      ∀ err : Rat, 0 < err →
      ∃ observed bad aux rest arch finite : Rat,
        target ≤ observed+err ∧ -finite ≤ bad ∧ -err ≤ aux ∧
        0 ≤ rest ∧ observed+bad+aux+rest ≤ arch ∧
        arch+finite ≤ budget+δ*k+err) :
    target ≤ budget := by
  apply closeBound target budget k hk
  intro δ hd
  apply closeBound target (budget+δ*k) 3 (by grind)
  intro err he
  obtain ⟨o,b,a,r,i,f,go,fb,ab,nonneg,g,up⟩ := estimates δ hd err he
  have := ledger target o b a r i f err go fb ab nonneg g
  grind

end Newton

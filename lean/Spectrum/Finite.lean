import Std

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

/-! Elementary finite counting on lists, using only the Lean standard library. -/

variable {α β : Type}

def unique [DecidableEq α] : List α → List α
  | [] => []
  | x :: xs => if x ∈ xs then unique xs else x :: unique xs

@[simp] theorem inUnique [DecidableEq α] (a : α) (l : List α) :
    a ∈ unique l ↔ a ∈ l := by
  induction l with
  | nil => simp [unique]
  | cons x xs ih =>
    rw [unique]
    split <;> simp [ih] <;> grind

theorem clean [DecidableEq α] (l : List α) : (unique l).Nodup := by
  induction l with
  | nil => exact .nil
  | cons x xs ih =>
    rw [unique]
    split <;> simp_all

theorem same (l k : List α) (hl : l.Nodup) (hk : k.Nodup)
    (h : ∀ x, x ∈ l ↔ x ∈ k) : l.Perm k := by
  induction l generalizing k with
  | nil =>
    cases k with
    | nil => exact .refl _
    | cons x xs => have := h x; simp at this
  | cons x xs ih =>
    obtain ⟨a,b,rfl⟩ := List.mem_iff_append.mp ((h x).mp (by simp))
    have p : (x :: (a ++ b)).Perm (a ++ x :: b) := List.perm_cons_append_cons x (.refl _)
    obtain ⟨ha,hb⟩ := List.nodup_cons.mp (p.nodup_iff.mpr hk)
    obtain ⟨hc,hd⟩ := List.nodup_cons.mp hl
    refine (List.Perm.cons x (ih _ hd hb ?_)).trans p
    intro z
    have hz := (h z).trans p.mem_iff.symm
    by_cases e : z = x
    · subst z; simp [hc,ha]
    · simpa [e] using hz

theorem inject (l : List α) (f : α → β) (hl : l.Nodup)
    (hf : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) : (l.map f).Nodup := by
  induction l with
  | nil => exact .nil
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hl
    refine List.nodup_cons.mpr ⟨?_,ih ht (fun a ha b hb => hf a (by simp [ha]) b (by simp [hb]))⟩
    intro h
    obtain ⟨y,hy,he⟩ := List.mem_map.mp h
    have eq := hf y (by simp [hy]) x (by simp) he
    exact hx (eq ▸ hy)

def total (l : List α) (f : α → Int) := (l.map f).sum

open Classical in
noncomputable def bit (P : Prop) : Int := if P then 1 else 0

@[simp] theorem yes {P : Prop} (h : P) : bit P = 1 := by simp [bit,h]
@[simp] theorem no {P : Prop} (h : ¬ P) : bit P = 0 := by simp [bit,h]

open Classical in
noncomputable def select (l : List α) (P : α → Prop) :=
  l.filter (fun x => decide (P x))

@[simp] theorem inSel {a : α} {l : List α} {P : α → Prop} :
    a ∈ select l P ↔ a ∈ l ∧ P a := by simp [select]

theorem subClean {l : List α} (hl : l.Nodup) (P : α → Prop) :
    (select l P).Nodup := hl.sublist List.filter_sublist

noncomputable def count (l : List α) (P : α → Prop) : Int :=
  total l (fun x => bit (P x))

theorem countEq (l : List α) (P : α → Prop) :
    count l P = (select l P).length := by
  induction l with
  | nil => simp [count,total,select]
  | cons a l ih =>
    unfold count total select at *
    by_cases h : P a <;> simp [h,ih] <;> omega

theorem counting {l : List α} {k : List β} (P : α → Prop) (Q : β → Prop)
    (hl : l.Nodup) (hk : k.Nodup) (f : α → β) (g : β → α)
    (go : ∀ x ∈ l, P x → f x ∈ k ∧ Q (f x) ∧ g (f x) = x)
    (back : ∀ y ∈ k, Q y → g y ∈ l ∧ P (g y) ∧ f (g y) = y) :
    count l P = count k Q := by
  rw [countEq,countEq,← List.length_map (as := select l P) f]
  have h : ((select l P).map f).Perm (select k Q) := by
    refine same _ _ (inject _ _ (subClean hl P) ?_) (subClean hk Q) ?_
    · simp only [inSel]
      intro x hx y hy he
      exact (go x hx.1 hx.2).2.2.symm.trans
        ((congrArg g he).trans (go y hy.1 hy.2).2.2)
    · intro y
      simp only [List.mem_map,inSel]
      constructor
      · rintro ⟨x,⟨hx,hp⟩,rfl⟩
        have t := go x hx hp
        exact ⟨t.1,t.2.1⟩
      · rintro ⟨hy,hq⟩
        obtain ⟨a,b,c⟩ := back y hy hq
        exact ⟨g y,⟨a,b⟩,c⟩
  rw [h.length_eq]

theorem allCount (l : List α) : count l (fun _ => True) = l.length := by
  rw [countEq]
  induction l <;> simp_all [select]

theorem zeroCount (l : List α) (P : α → Prop) (h : ∀ x ∈ l, ¬ P x) :
    count l P = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    have t := h x (by simp)
    have e := ih (by grind)
    simp [count,total] at e ⊢
    simp [t,e]

end Quad

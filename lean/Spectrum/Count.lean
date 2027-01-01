import Spectrum.Interval

set_option warningAsError true
set_option maxHeartbeats 2000000
namespace Quad

/-- Every exponent is repeated at most K times. -/
def K (h : Nat) := h + (2*h+1)^6

theorem flatBound {α β : Type} (l : List α) (f : α → List β)
    (b : Nat) (p : ∀ x, (f x).length ≤ b) :
    (l.flatMap f).length ≤ l.length*b := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.flatMap_cons,List.length_append,List.length_cons,Nat.add_mul,Nat.one_mul]
    have := p x; omega

theorem expBound (h : Nat) : (exponents h).length ≤ K h := by
  have g : (grid h).length = 2*h+1 := by
    rw [grid,List.length_map,List.length_range]; omega
  have l : (lines h).length ≤ (2*h+1)^3 := by
    unfold lines
    have e : (2*h+1)^3 = (grid h).length * ((grid h).length * (grid h).length) := by
      rw [g]; simp [Nat.pow_succ,Nat.mul_assoc]
    rw [e]
    apply flatBound
    intro a; apply flatBound
    intro b; rw [List.length_map]; exact Nat.le_refl _
  have p : (pairs h).length ≤ (lines h).length * (lines h).length := by
    unfold pairs; apply flatBound
    intro u; rw [List.length_map]; exact List.length_filter_le _ _
  have k := Nat.mul_le_mul l l
  rw [← Nat.pow_add] at k
  unfold exponents K
  rw [List.length_append,List.length_map,List.length_map,List.length_range]
  have w : (pairs h).length ≤ (2*h+1)^6 := Nat.le_trans p k
  omega

def indicesFor (h : Nat) : List Int :=
  (List.range (tetra h-3*(h:Int)).toNat).map (fun (i : Nat) => 3*(h:Int)+1+i)

theorem inInterval {h : Nat} (hh : 0 < h) {n : Int} (m : n ∈ spectrum h) :
    n ∈ indicesFor h := by
  obtain ⟨a,b⟩ := sizeBounds hh m
  simp only [indicesFor,List.mem_map,List.mem_range]
  exact ⟨(n-3*(h:Int)-1).toNat,by omega,by omega⟩

/-- Integer ceiling of the multiplicity of an exponent divided by K. -/
def present (h : Nat) (n : Int) :=
  ((exponents h).count n + K h - 1) / K h

theorem ceiling (h : Nat) (hh : 0 < h) (n : Int) :
    present h n = if n ∈ spectrum h then 1 else 0 := by
  have hp : 0 < K h := by unfold K; omega
  have m : (exponents h).count n ≤ K h :=
    Nat.le_trans List.count_le_length (expBound h)
  unfold present
  simp only [spectrum,inUnique]
  split
  next e =>
    have := List.count_pos_iff.mpr e
    apply Nat.div_eq_of_lt_le <;> omega
  next e =>
    rw [List.count_eq_zero.mpr e]
    apply Nat.div_eq_of_lt; omega

/-- Equation (3) of the manuscript, using the list of monomial exponents. -/
def countFormula (h : Nat) := ((indicesFor h).map (present h)).sum

theorem equationThree (h : Nat) (hh : 0 < h) : countFormula h = number h := by
  let f := fun n => decide (n ∈ spectrum h)
  have aux (l : List Int) : (l.map (present h)).sum = (l.filter f).length := by
    induction l with
    | nil => rfl
    | cons x xs ih =>
      rw [List.map_cons,List.sum_cons,ceiling h hh,List.filter_cons,ih]
      by_cases e : x ∈ spectrum h <;> simp [e,f,Nat.add_comm]
  have nd : (indicesFor h).Nodup := by
    refine inject _ _ List.nodup_range ?_
    intro x _ y _ t; omega
  have perm : ((indicesFor h).filter f).Perm (spectrum h) := by
    refine same _ _ (nd.sublist List.filter_sublist) (clean _) ?_
    intro x
    simp only [List.mem_filter,f,decide_eq_true_eq]
    exact ⟨fun e => e.2,fun e => ⟨inInterval hh e,e⟩⟩
  rw [countFormula,aux,perm.length_eq]; rfl

/-- Combined statement of both parts of Problem 10, with the arithmetic count. -/
theorem range_and_count (h : Nat) (hh : 0 < h) :
    (∀ n, n ∈ spectrum h ↔
      ∃ A : List Int, A.Nodup ∧ A.length = 4 ∧ ((hfold A h).length : Int) = n) ∧
    (spectrum h).Nodup ∧ (spectrum h).length = countFormula h :=
  ⟨problem10 h hh,clean _,(equationThree h hh).symm⟩

end Quad

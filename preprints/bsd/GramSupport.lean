import Std

/-!
# A finite support inequality for the Gram determinant

Use one nonnegative integer per equiprobable outcome, after clearing
denominators. The list may contain zeros. This is the Cauchy–Schwarz step
in the proof of the basis probability bound, independent of the source
of the weights. No matrix or arithmetic geometry claims are assumed.
-/

namespace Ideas.BSD

private theorem twiceProduct (a b : Nat) : a*b + a*b ≤ a*a + b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨t, rfl⟩ := Nat.le.dest h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm t a]
    omega
  · obtain ⟨t, rfl⟩ := Nat.le.dest h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm t b]
    omega

private theorem crossTerms (a : Nat) (xs : List Nat) :
    a*xs.sum + a*xs.sum ≤ xs.length * (a*a) + (xs.map (fun x => x*x)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := twiceProduct a x
    simp only [List.sum_cons, List.map_cons, List.length_cons, Nat.mul_add,
      Nat.add_mul, Nat.one_mul]
    omega

private theorem listMoment (xs : List Nat) :
    xs.sum * xs.sum ≤ xs.length * (xs.map (fun x => x*x)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := crossTerms x xs
    simp only [List.sum_cons, List.map_cons, List.length_cons, Nat.mul_add,
      Nat.add_mul, Nat.one_mul, Nat.mul_comm xs.sum x]
    omega

theorem gramSupport (xs : List Nat) :
    xs.sum * xs.sum ≤ (xs.filter (· != 0)).length * (xs.map (fun x => x*x)).sum := by
  have keep : (xs.filter (· != 0)).sum = xs.sum ∧
      ((xs.filter (· != 0)).map (fun x => x*x)).sum = (xs.map (fun x => x*x)).sum := by
    induction xs with
    | nil => simp
    | cons x xs ih =>
      by_cases h : x = 0
      · simp [h, ih.1, ih.2]
      · simp [h, ih.1, ih.2]
  have bound := listMoment (xs.filter (· != 0))
  rw [keep.1, keep.2] at bound
  exact bound

-- Three of the four outcomes have weight 5. The support bound is tight.
example : ([5, 0, 5, 5] : List Nat).sum ^ 2 =
    (([5, 0, 5, 5] : List Nat).filter (· != 0)).length *
      (([5, 0, 5, 5] : List Nat).map (fun x => x*x)).sum := by decide

end Ideas.BSD

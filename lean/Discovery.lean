import Std

/-!
# What a relative formula can determine
The labels and ranks are abstract and all scores are rational. No
elliptic curve or analytic comparison theorem is postulated here.
-/
set_option warningAsError true

namespace Discovery

variable {E I : Type}

def total (f : E → Rat) (xs : List E) : Rat := (xs.map f).sum

def Balanced (tag : E → I) (r : E → Nat) (f : E → Rat) :=
  ∀ xs ys : List E, (xs.map tag).Perm (ys.map tag) →
    (xs.map r).sum = (ys.map r).sum → total f xs = total f ys

def affine (tag : E → I) (r : E → Nat) (c : I → Rat)
    (b : Rat) (x : E) := c (tag x) + (r x : Rat)*b

theorem permTotal {xs ys : List I} (c : I → Rat) (p : xs.Perm ys) :
    total c xs = total c ys := by
  induction p with
  | nil => rfl
  | cons x _ ih =>
    unfold total at *
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
  | swap x y xs =>
    unfold total
    simp only [List.map_cons, List.sum_cons]
    grind
  | trans _ _ h k => exact h.trans k

theorem affineSum (tag : E → I) (r : E → Nat) (c : I → Rat)
    (b : Rat) (xs : List E) :
    total (affine tag r c b) xs =
      total c (xs.map tag) + ((xs.map r).sum : Rat)*b := by
  induction xs with
  | nil =>
    simp [total]
    grind
  | cons x xs ih =>
    unfold total at *
    simp only [List.map_cons, List.sum_cons, Rat.natCast_add, ih]
    unfold affine
    grind

theorem invisible (tag : E → I) (r : E → Nat) (c : I → Rat) (b : Rat) :
    Balanced tag r (affine tag r c b) := by
  intro xs ys shape ranks
  rw [affineSum, affineSum, permTotal c shape, ranks]

theorem many (f : E → Rat) (x : E) (n : Nat) :
    total f (List.replicate n x) = (n : Rat)*f x := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [List.replicate_succ]
    unfold total at *
    rw [List.map_cons, List.sum_cons, ih, Rat.natCast_add]
    grind

theorem rankCopies (r : E → Nat) (z o : E) (hz : r z = 0)
    (ho : r o = 1) (n : Nat) :
    ((List.replicate n z).map r).sum = 0 ∧
    ((List.replicate n o).map r).sum = n := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    simp only [List.replicate_succ, List.map_cons, List.sum_cons,
      hz, ho, ih.1, ih.2]
    exact ⟨True.intro, Nat.add_comm 1 n⟩

-- One reference pair controls every rank. No division by the rank.
theorem oneTwist (tag : E → I) (r : E → Nat) (f : E → Rat)
    (balanced : Balanced tag r f) (x t z o : E)
    (tw : tag x = tag t) (same : tag z = tag o)
    (ht : r t = 0) (hz : r z = 0) (ho : r o = 1) :
    f x = f t + (r x : Rat)*(f o-f z) := by
  let left := List.replicate (r x) z
  let right := List.replicate (r x) o
  have tags : ((x::left).map tag).Perm ((t::right).map tag) := by
    simp [left, right, List.map_replicate, tw, same]
  obtain ⟨a,b⟩ := rankCopies r z o hz ho (r x)
  have ranks : ((x::left).map r).sum = ((t::right).map r).sum := by
    simp only [List.map_cons, List.sum_cons, left, right, ht, a, b]
    omega
  have h := balanced _ _ tags ranks
  change f x + total f left = f t + total f right at h
  unfold left right at h
  rw [many, many] at h
  grind

theorem classification (tag : E → I) (r : E → Nat)
    (base : I → E) (shape : ∀ i, tag (base i) = i)
    (zero : ∀ i, r (base i) = 0) (o : E) (one : r o = 1)
    (f : E → Rat) :
    Balanced tag r f ↔ ∃ c b, f = affine tag r c b := by
  constructor
  · intro h
    refine ⟨fun i => f (base i), f o-f (base (tag o)), ?_⟩
    funext x
    exact oneTwist tag r f h x (base (tag x)) (base (tag o)) o
      (shape _).symm (shape _) (zero _) (zero _) one
  · rintro ⟨c,b,rfl⟩
    exact invisible tag r c b

theorem calibrated (tag : E → I) (r : E → Nat) (f : E → Rat)
    (balanced : Balanced tag r f) (x t z o : E)
    (tw : tag x = tag t) (same : tag z = tag o)
    (ht : r t = 0) (hz : r z = 0) (ho : r o = 1)
    (base : f t = 0) (pair : f o = f z) : f x = 0 := by
  rw [oneTwist tag r f balanced x t z o tw same ht hz ho, base, pair]
  grind

end Discovery

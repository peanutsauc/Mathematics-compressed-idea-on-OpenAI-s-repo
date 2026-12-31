import Std

/-! The coordinate part of semisimple gluing. Fibres may have different types.
    Linearity, the splitting, the permutation of constituents and the individual
    intertwiners must be supplied separately. No group axioms are needed. -/
set_option warningAsError true
namespace Gln.SumTransport

structure Pair (X Y : Type) where
  to : X → Y
  back : Y → X
  left : ∀ x, back (to x) = x
  right : ∀ y, to (back y) = y

variable {I J G X Y : Type} {U : I → Type} {V : J → Type}

structure Split (X : Type) (U : I → Type) (act : G → X → X)
    (blocks : (i : I) → G → U i → U i) extends Pair X ((i : I) → U i) where
  coordinates : ∀ g x i, to (act g x) i = blocks i g (to x i)

variable {act : G → X → X} {act' : G → Y → Y}
  {u : (i : I) → G → U i → U i} {v : (j : J) → G → V j → V j}
  (A : Split X U act u) (B : Split Y V act' v) (p : Pair I J)
  (f : ∀ i, Pair (U i) (V (p.to i)))

theorem reorder (W : J → Type) (p : Pair I J) (a : ∀ i, W (p.to i)) :
    ∃ b : ∀ j, W j, ∀ i, b (p.to i) = a i := by
  refine ⟨fun j => (p.right j) ▸ a (p.back j), fun i => ?_⟩
  have aux (k : I) (e : k = i) (h : p.to k = p.to i) :
      (h ▸ a k : W (p.to i)) = a i := by
    subst k
    rfl
  exact aux _ (p.left i) (p.right (p.to i))

theorem glue
    (equiv : ∀ i g x, (f i).to (u i g x) = v (p.to i) g ((f i).to x)) :
    ∃ T : Pair X Y, (∀ x i, B.to (T.to x) (p.to i) = (f i).to (A.to x i)) ∧
      ∀ g x, T.to (act g x) = act' g (T.to x) := by
  have separate (z w : Y) (e : ∀ i, B.to z (p.to i) = B.to w (p.to i)) : z = w := by
    have h : B.to z = B.to w := funext fun j => by
      have t := e (p.back j)
      rwa [p.right] at t
    exact (B.left z).symm.trans ((congrArg B.back h).trans (B.left w))
  have one (x : X) : ∃ y, ∀ i, B.to y (p.to i) = (f i).to (A.to x i) := by
    obtain ⟨b, e⟩ := reorder V p (fun i => (f i).to (A.to x i))
    exact ⟨B.back b, fun i => by rw [B.right]; exact e i⟩
  let T := fun x => Classical.choose (one x)
  have h (x : X) (i : I) : B.to (T x) (p.to i) = (f i).to (A.to x i) :=
    Classical.choose_spec (one x) i
  let S := fun y => A.back (fun i => (f i).back (B.to y (p.to i)))
  have left (x) : S (T x) = x := by
    have e : (fun i => (f i).back (B.to (T x) (p.to i))) = A.to x := by
      funext i
      rw [h, (f i).left]
    unfold S
    rw [e, A.left]
  have right (y) : T (S y) = y := by
    apply separate
    intro i
    rw [h]
    unfold S
    rw [A.right, (f i).right]
  refine ⟨⟨T, S, left, right⟩, h, fun g x => ?_⟩
  apply separate
  intro i
  change B.to (T (act g x)) (p.to i) = B.to (act' g (T x)) (p.to i)
  rw [h, A.coordinates, equiv, B.coordinates, h]

end Gln.SumTransport

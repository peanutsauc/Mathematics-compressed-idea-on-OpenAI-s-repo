import Std

/-!
# A rank-one integral pencil
The polynomial expansion and the pairing on two explicit null vectors
are algebraic identities. The sampling argument is separate.
-/
set_option warningAsError true

namespace MatrixLab

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

/-- Perturb a times the outer product of (1,x,y) by z times diag(p,q,r). -/
def pencil (a x y p q r z : Int) : Int :=
  det3 (a+z*p) (a*x) (a*y)
    (a*x) (a*x*x+z*q) (a*x*y)
    (a*y) (a*x*y) (a*y*y+z*r)

/-- The restricted pairing on (-x,1,0), (-y,0,1), scaling the first by j. -/
def gram (x y p q r j : Int) : Int :=
  (j*j*(p*x*x+q))*(p*y*y+r) - (j*p*x*y)*(j*p*x*y)

theorem nullBasis (x y u v w : Int) :
    u + x*v + y*w = 0 ↔ u = (-x)*v + (-y)*w := by
  grind

theorem squareIndex (x y p q r j : Int) :
    gram x y p q r j = j*j * gram x y p q r 1 := by
  unfold gram
  grind

theorem gramValue (x y p q r : Int) :
    gram x y p q r 1 = q*r + p*x*x*r + p*q*y*y := by
  unfold gram
  grind

theorem expansion (a x y p q r z : Int) :
    pencil a x y p q r z =
      z^2 * (a * gram x y p q r 1 + z*p*q*r) := by
  unfold pencil det3
  rw [gramValue]
  grind

theorem concrete (z : Int) :
    pencil 6 2 (-1) 2 3 5 z = 366*z^2 + 30*z^3 := by
  rw [expansion, gramValue]
  grind

theorem indexThree :
    6 * gram 2 (-1) 2 3 5 3 = 3294 ∧
    6 * gram 2 (-1) 2 3 5 1 = 366 := by
  decide

end MatrixLab
